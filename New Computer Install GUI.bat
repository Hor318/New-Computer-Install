@echo off
setlocal EnableExtensions DisableDelayedExpansion
"%SystemRoot%\System32\WindowsPowerShell\v1.0\powershell.exe" -NoProfile -ExecutionPolicy Bypass -Command ^
  "$run={ $ErrorActionPreference='Stop'; $ProgressPreference='SilentlyContinue'; $path=Join-Path $env:TEMP ('NCI-Downloader-'+[guid]::NewGuid().ToString('N')+'.ps1'); try { Invoke-WebRequest 'https://raw.githubusercontent.com/Hor318/New-Computer-Install/main/New%%20Computer%%20Install%%20Downloader.ps1' -OutFile $path -UseBasicParsing -ErrorAction Stop; & $path -Gui; exit $LASTEXITCODE } finally { Remove-Item -LiteralPath $path -Force -ErrorAction SilentlyContinue } };" ^
  "if (([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) { & $run; exit $LASTEXITCODE };" ^
  "try { $encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($run.ToString())); $child=Start-Process -FilePath (Join-Path $PSHOME 'powershell.exe') -ArgumentList @('-NoProfile','-ExecutionPolicy','Bypass','-EncodedCommand',$encoded) -Verb RunAs -Wait -PassThru -ErrorAction Stop; exit $child.ExitCode } catch { [Console]::Error.WriteLine($_.Exception.Message); exit 1 }"
exit /b %errorlevel%
