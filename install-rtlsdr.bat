@echo off

echo Downloading rtlsdr.dll from GitHub...
curl -L -o rtlsdr.dll "https://github.com/seba99317/sdr-rtl/raw/main/rtlsdr.dll"

echo.
echo Downloading latest Zadig...
powershell -Command "& {$r = Invoke-RestMethod 'https://api.github.com/repos/pbatard/libwdi/releases/latest'; $url = ($r.assets | Where-Object {$_.name -like 'zadig*.exe' -and $_.name -notlike '*xp*'} | Select-Object -First 1).browser_download_url; Write-Host \"Downloading: $url\"; Invoke-WebRequest $url -OutFile 'zadig.exe'}"

echo.
echo Done!
pause