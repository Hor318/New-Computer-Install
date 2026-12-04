@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "NCI_BUILD_DIR=%~dp0"
set "NCI_BUILD_VERSION=2.0.2"
set "PSHOST=%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe"

echo ============================================================
echo  Building Aar318's New Computer Install v%NCI_BUILD_VERSION%
echo  To run setup, open New Computer Install Launch.bat.
echo  The finished EXE will request administrator access at launch.
echo ============================================================
echo.

"%PSHOST%" -NoLogo -NoProfile -ExecutionPolicy Bypass -Command ^
  "$ErrorActionPreference='Stop'; $env:PSModulePath=$PSHOME+'\Modules;'+$env:PSModulePath;" ^
  "$source=Join-Path $env:NCI_BUILD_DIR 'New Computer Install.ps1'; $icon=Join-Path $env:NCI_BUILD_DIR 'Assets\New-Computer-Install.ico'; $output=Join-Path $env:NCI_BUILD_DIR 'New Computer Install.exe';" ^
  "Write-Host '[1/3] Validating the PowerShell source...' -ForegroundColor Cyan;" ^
  "foreach ($file in $source,$icon) { if (!(Test-Path -LiteralPath $file -PathType Leaf)) { throw ('Missing build file: {0}. Keep the batch, installer source, and Assets folder together in the extracted project.' -f $file) } };" ^
  "& $source -SelfTest;" ^
  "Write-Host '[2/3] Loading the PS2EXE build module...' -ForegroundColor Cyan;" ^
  "try { Import-Module ps2exe -Force -ErrorAction Stop } catch { Write-Host 'Installing PS2EXE for the current user...' -ForegroundColor Yellow; Install-Module ps2exe -Scope CurrentUser -Force -AllowClobber; Import-Module ps2exe -Force -ErrorAction Stop };" ^
  "Write-Host '[3/3] Compiling the administrator manifest, icon, and version metadata...' -ForegroundColor Cyan;" ^
  "$version=$env:NCI_BUILD_VERSION+'.0'; $stage=[IO.Directory]::CreateDirectory((Join-Path ([IO.Path]::GetTempPath()) ('NCI-build-'+[guid]::NewGuid().ToString('N'))));" ^
  "try { $candidate=Join-Path $stage.FullName 'New Computer Install.exe';" ^
  "Invoke-ps2exe -inputFile $source -outputFile $candidate -iconFile $icon -STA -DPIAware -supportOS -requireAdmin -title 'Aar318s New Computer Install' -description 'Selectable Windows setup, repair, and optimization tool' -company 'Hor318' -product 'Aar318s New Computer Install' -copyright 'Aaron Horan' -version $version;" ^
  "$built=Get-Item -LiteralPath $candidate; if ($built.VersionInfo.ProductVersion -ne $version) { throw 'The compiled EXE has incorrect version metadata.' }; [IO.File]::Copy($candidate,$output,$true); Write-Host ('Built {0:N0} bytes at {1}' -f $built.Length,$output) -ForegroundColor Green" ^
  "} finally { if ([IO.File]::Exists($candidate)) { [IO.File]::Delete($candidate) }; [IO.Directory]::Delete($stage.FullName) }"

if errorlevel 1 (
  echo.
  echo Build failed. Review the error above.
  pause
  exit /b 1
)

echo.
echo Build complete. The EXE includes a requireAdministrator manifest.
pause
exit /b 0
