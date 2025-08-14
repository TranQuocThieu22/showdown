@REM Lưu data mới nhất và in trường vừa build gần nhất (Đã bỏ qua internal)
@echo off
setlocal enabledelayedexpansion

REM === Config ===
set "mySchoolId=internal"

REM === Get current datetime (WMIC replaced with PowerShell) ===
for /f %%a in ('powershell -NoProfile -Command "Get-Date -Format yyyyMMddHHmmss"') do set "datetime=%%a"

REM Extract month, day, year
set "month=!datetime:~4,2!"
set "day=!datetime:~6,2!"
set "year=!datetime:~0,4!"

REM Remove leading zeros
if "!month:~0,1!"=="0" set "month=!month:~1!"
if "!day:~0,1!"=="0" set "day=!day:~1!"

set "formatted_date=!month!/!day!/!year!"

REM === Wait 10 seconds before download ===
timeout /nobreak /t 10 >nul

REM === Download JSON data ===
curl "http://sp.aqtech.edu.vn:9999/api/updater/getdesc" > data.json

REM === Filter JSON by School ID and today's date ===
powershell -NoProfile -Command ^
    "(Get-Content 'data.json' | ConvertFrom-Json) |" ^
    "Where-Object { $_.desc -match '%mySchoolId%' -and $_.desc -match '!formatted_date!' } |" ^
    "Select-Object -First 1 | Format-List"

endlocal
pause
