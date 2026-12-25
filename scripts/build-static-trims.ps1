param(
    [Parameter(Mandatory)]
    [string]$MinecraftJar,

    [Parameter(Mandatory)]
    [string]$OutputZip
)

$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.Drawing
Add-Type -AssemblyName System.IO.Compression.FileSystem

function Read-VanillaBitmap($archive, $path) {
    $entry = $archive.GetEntry("assets/minecraft/textures/palettes/$path.png")
    if (-not $entry) { throw "Missing palette: $path" }
    $stream = $entry.Open()
    try {
        $image = [Drawing.Bitmap]::new($stream)
        try { return [Drawing.Bitmap]::new($image) } finally { $image.Dispose() }
    } finally { $stream.Dispose() }
}

function Read-VanillaJson($archive, $path) {
    $entry = $archive.GetEntry($path)
    if (-not $entry) { throw "Missing game data: $path" }
    $reader = [IO.StreamReader]::new($entry.Open())
    try { return $reader.ReadToEnd() | ConvertFrom-Json } finally { $reader.Dispose() }
}

function Get-ColorMap($basePalette, $colorPalette) {
    if ($basePalette.Size -ne $colorPalette.Size) { throw 'Palette dimensions differ.' }
    $colors = @{}
    for ($row = 0; $row -lt $basePalette.Height; $row++) {
        for ($column = 0; $column -lt $basePalette.Width; $column++) {
            $baseColor = $basePalette.GetPixel($column, $row)
            if ($baseColor.A -eq 0) { continue }
            $colors[$baseColor.ToArgb() -band 0xffffff] = $colorPalette.GetPixel($column, $row)
        }
    }
    return $colors
}

function Write-TrimTextures($sourceFile, $target, $maps) {
    $original = [Drawing.Bitmap]::new($sourceFile.FullName)
    $specular = [Drawing.Bitmap]::new($original.Width, $original.Height, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
    try {
        $emissive = [Drawing.Color]::FromArgb(191, 0, 10, 0)
        $pixels = @(for ($row = 0; $row -lt $original.Height; $row++) {
            for ($column = 0; $column -lt $original.Width; $column++) {
                $pixel = $original.GetPixel($column, $row)
                if ($pixel.A -eq 252) { $specular.SetPixel($column, $row, $emissive) }
                if ($pixel.A -gt 0) { , @($column, $row, $pixel.A, ($pixel.ToArgb() -band 0xffffff)) }
            }
        })
        if (-not $pixels.Count) { throw "Empty trim texture: $($sourceFile.FullName)" }

        foreach ($palette in $maps.Keys) {
            $image = [Drawing.Bitmap]::new($original.Width, $original.Height, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
            $emissiveImage = [Drawing.Bitmap]::new($original.Width, $original.Height, [Drawing.Imaging.PixelFormat]::Format32bppArgb)
            try {
                $colors = $maps[$palette]
                foreach ($pixel in $pixels) {
                    $color = $colors[$pixel[3]]
                    if ($null -eq $color) { throw "Unknown base palette color in $($sourceFile.FullName)" }
                    $image.SetPixel($pixel[0], $pixel[1], [Drawing.Color]::FromArgb($pixel[2], $color.R, $color.G, $color.B))
                    if ($pixel[2] -eq 252) {
                        $emissiveImage.SetPixel($pixel[0], $pixel[1], [Drawing.Color]::FromArgb(255, $color.R, $color.G, $color.B))
                    }
                }
                $image.Save((Join-Path $target "$($sourceFile.BaseName)_$palette.png"), [Drawing.Imaging.ImageFormat]::Png)
                $specular.Save((Join-Path $target "$($sourceFile.BaseName)_${palette}_s.png"), [Drawing.Imaging.ImageFormat]::Png)
                $emissiveImage.Save((Join-Path $target "$($sourceFile.BaseName)_${palette}_e.png"), [Drawing.Imaging.ImageFormat]::Png)
            } finally { $emissiveImage.Dispose(); $image.Dispose() }
        }
    } finally { $specular.Dispose(); $original.Dispose() }
}

$output = [IO.Path]::GetFullPath($OutputZip)
if (Test-Path -LiteralPath $output) { throw "Output already exists: $output" }
$repo = Split-Path -Parent $PSScriptRoot
$source = Join-Path $repo 'src/Trim-Addon'
$stage = Join-Path ([IO.Path]::GetTempPath()) ('punchy-static-trim-' + [guid]::NewGuid().ToString('N'))
$null = New-Item -ItemType Directory -Path $stage
$jar = [IO.Compression.ZipFile]::OpenRead((Resolve-Path -LiteralPath $MinecraftJar).Path)
try {
    Copy-Item -LiteralPath (Join-Path $source 'assets'), (Join-Path $source 'pack.png'), (Join-Path $source 'pack.mcmeta') -Destination $stage -Recurse
    $textureRoot = 'assets/minecraft/textures/trims/entity'
    $patterns = @(Get-ChildItem -LiteralPath (Join-Path $source "$textureRoot/humanoid") -Filter '*.png' -File | Sort-Object Name | Select-Object -ExpandProperty BaseName)
    $materials = [ordered]@{}
    foreach ($entry in ($jar.Entries | Where-Object FullName -Match '^data/minecraft/trim_material/[^/]+\.json$' | Sort-Object FullName)) {
        $material = [IO.Path]::GetFileNameWithoutExtension($entry.Name)
        $materials[$material] = (Read-VanillaJson $jar $entry.FullName).palette_id
    }
    if (-not $patterns.Count -or -not $materials.Count) { throw 'Missing patterns or material definitions.' }

    $palettes = [ordered]@{}
    $equipmentDir = Join-Path $stage 'assets/minecraft/equipment'
    $null = New-Item -ItemType Directory -Path $equipmentDir -Force
    foreach ($armor in 'leather', 'chainmail', 'iron', 'gold', 'copper', 'diamond', 'netherite', 'turtle_scute') {
        $equipment = Read-VanillaJson $jar "assets/minecraft/equipment/$armor.json"
        $existing = @($equipment.trim_overrides | Where-Object { $null -ne $_ })
        $overrides = foreach ($pattern in $patterns) {
            foreach ($material in $materials.Keys) {
                $match = $existing | Where-Object {
                    (-not $_.when.pattern -or $_.when.pattern -ceq "minecraft:$pattern") -and
                    (-not $_.when.material -or $_.when.material -ceq "minecraft:$material")
                } | Select-Object -First 1
                if ($match -and ($match.texture -or -not $match.palette)) { continue }
                $paletteId = if ($match) { $match.palette } else { $materials[$material] }
                if ($paletteId -notmatch '^minecraft:(trim/([a-z0-9_]+))$') { throw "Unsupported palette: $paletteId" }
                $palettePath = $Matches[1]
                $palette = $Matches[2]
                $palettes[$palette] = $palettePath
                [ordered]@{
                    when = [ordered]@{ pattern = "minecraft:$pattern"; material = "minecraft:$material" }
                    texture = "minecraft:punchy_static/${pattern}_$palette"
                }
            }
        }
        $equipment | Add-Member -NotePropertyName trim_overrides -NotePropertyValue (@($overrides) + $existing) -Force
        [IO.File]::WriteAllText((Join-Path $equipmentDir "$armor.json"), ($equipment | ConvertTo-Json -Depth 20))
    }

    $basePalette = Read-VanillaBitmap $jar 'trim_base'
    try {
        $maps = @{}
        foreach ($palette in $palettes.Keys) {
            $colorPalette = Read-VanillaBitmap $jar $palettes[$palette]
            try { $maps[$palette] = Get-ColorMap $basePalette $colorPalette } finally { $colorPalette.Dispose() }
        }
    } finally { $basePalette.Dispose() }

    foreach ($layer in 'humanoid', 'humanoid_leggings') {
        $relative = "$textureRoot/$layer"
        $target = Join-Path (Join-Path $stage $relative) 'punchy_static'
        $null = New-Item -ItemType Directory -Path $target -Force
        foreach ($pattern in $patterns) {
            $texture = Get-Item -LiteralPath (Join-Path $source "$relative/$pattern.png")
            Write-TrimTextures $texture $target $maps
        }
    }

    tar.exe -a -cf $output -C $stage pack.mcmeta pack.png assets
    if ($LASTEXITCODE -ne 0) { throw 'Could not package the test resource pack.' }
    Write-Output $output
} finally {
    $jar.Dispose()
    Remove-Item -LiteralPath $stage -Recurse
}