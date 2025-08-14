@REM Luu data moi nhat va in truong vua build gan nhat(Da bo qua internal)
@echo off
set count=0
for /f "tokens=1-3 delims=/ " %%a in ('date /t') do set "currentDate=%%c/%%b/" 

set mySchoolId=Build a branch

timeout /nobreak /t 10 >nul
curl "http://sp.aqtech.edu.vn:9999/api/updater/getdesc" > data.json
powershell -Command "(Get-Content data.json | ConvertFrom-Json) | Where-Object {$_.desc -match '%mySchoolId%' -and $_.desc -match '%currentDate%'} | Select-Object -First 1"
pause