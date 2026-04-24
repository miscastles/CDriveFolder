@echo off
title MIS CASTLES DATABASE BACKUP
echo Please wait...Database backup on progress.
For /f "tokens=2-4 delims=/ " %%a in ('date /t') do (set mydate=%%b-%%a)
REM For /f "tokens=1-2 delims=/:" %%a in ('time /t') do (set mytime=%%a-%%b)
mysqldump --routines -umiscastles -pmiscastles miscastlesdb > "C:\CASTLESTECH_MIS\DUMP\miscastlesdump_%mydate%.sql"
pause...