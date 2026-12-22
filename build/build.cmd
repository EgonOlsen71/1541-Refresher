@echo off
setlocal
call mospeed.cmd /platform=c64 /tolower=true "/target=%~dp0refresher.prg" "%~dp0..\src\refresher.bas"
exit /b %errorlevel%
