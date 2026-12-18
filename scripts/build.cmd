@echo off
setlocal
pushd "%~dp0.." || exit /b 1
set "base_version=1.0.0"
set "trim_version=1.1.0"
set "output_dir=releasedFile"
set "base=%output_dir%\Punchy_Just-3D-Armors_v%base_version%.zip"
set "trim=%output_dir%\Punchy_Just-3D-Armors_Trim-addon_v%trim_version%.zip"
if not exist "%output_dir%\" mkdir "%output_dir%" || goto fail
if /i "%~1"=="trim" goto trim
if not "%~1"=="" goto usage
if exist "%base%" goto exists
tar.exe -a -cf "%base%" -C src\Base-Pack pack.mcmeta pack.png assets || goto fail
goto done
:trim
if "%~2"=="" goto usage
if exist "%trim%" goto exists
powershell.exe -NoProfile -ExecutionPolicy RemoteSigned -File "%~dp0build-static-trims.ps1" -MinecraftJar "%~f2" -OutputZip "%trim%" || goto fail
:done
popd
exit /b 0
:usage
echo Usage: build.cmd [trim "path-to-Minecraft-26.3-client.jar"]
goto fail
:exists
echo Move existing ZIPs out of %output_dir% before rebuilding.
:fail
popd
exit /b 1