@echo off
setlocal EnableExtensions DisableDelayedExpansion
set "NCI_LOCAL_DIR=%~dp0"
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -Command ^
  "$ErrorActionPreference='Stop'; try {" ^
  "$exe=Join-Path $env:NCI_LOCAL_DIR 'New Computer Install.exe'; $script=Join-Path $env:NCI_LOCAL_DIR 'New Computer Install.ps1';" ^
  "if ([IO.File]::Exists($exe)) { $target=$exe; $arguments='-Gui' } elseif ([IO.File]::Exists($script)) { $target=Join-Path $PSHOME 'powershell.exe'; $arguments='-NoProfile -ExecutionPolicy Bypass -STA -File '+[char]34+$script+[char]34+' -Gui' } else { throw ('Local installer files are missing from '+$env:NCI_LOCAL_DIR) };" ^
  "$child=Start-Process -FilePath $target -ArgumentList $arguments -Verb RunAs -Wait -PassThru; exit $child.ExitCode" ^
  "} catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
exit /b %errorlevel%
