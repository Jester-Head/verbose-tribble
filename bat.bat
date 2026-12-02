@echo off
setlocal
set "AUTORUNSC=C:\Program Files\SysinternalsSuite\autorunsc.exe"
if exist "%~dp0config.ini" (
    for /f "usebackq eol=; tokens=1,* delims==" %%A in ("%~dp0config.ini") do set "%%A=%%B"
)

if not exist "%AUTORUNSC%" (
    echo autorunsc.exe not found at "%AUTORUNSC%". Set AUTORUNSC in config.ini. 1>&2
    exit /b 1
)

"%AUTORUNSC%" -a * -c -u -vt -accepteula -nobanner > "%~dp0output.txt"
echo %date% %time% > "%~dp0done.txt"
