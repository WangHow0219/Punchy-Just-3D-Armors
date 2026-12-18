@echo off
setlocal
pushd "%~dp0.." || exit /b 1
set "version=1.0.0"
set "base=dist\[Punchy] Just 3D Armors v%version%.zip"
set "trim=dist\[Punchy] Just 3D Armors Trim add-on v%version%.zip"
if not exist dist mkdir dist
if exist "%base%" goto exists
if exist "%trim%" goto exists
tar.exe -a -cf "%base%" -C src\Base-Pack pack.mcmeta pack.png assets || goto fail
tar.exe -a -cf "%trim%" -C src\Trim-Addon pack.mcmeta pack.png assets || goto fail
popd
exit /b 0
:exists
echo Move existing ZIPs out of dist before rebuilding.
:fail
popd
exit /b 1