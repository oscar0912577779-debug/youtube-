@echo off
chcp 65001 >nul
title YouTube 4K Downloader

if exist "G:\MMD\__MMD__\*.part" del /f /q "G:\MMD\__MMD__\*.part" >nul 2>&1
if exist "G:\MMD\__MMD__\*.ytdl" del /f /q "G:\MMD\__MMD__\*.ytdl" >nul 2>&1
if exist "G:\MMD\__MMD__\*.f*.mp4" del /f /q "G:\MMD\__MMD__\*.f*.mp4" >nul 2>&1
if exist "G:\MMD\__MMD__\*.f*.mkv" del /f /q "G:\MMD\__MMD__\*.f*.mkv" >nul 2>&1

set /p url="URL: "

REM 徹底分離參數：將 player_client 與 formats 分開成兩個獨立的宣告項目，確保主程式 100% 精確讀取
"C:\yt-dlp\yt-dlp.exe" -i --download-archive "G:\MMD\__MMD__\archive.txt" --format-sort "res:2160,res:1440,res:1080,proto:https" -f "bv*+ba/b" --merge-output-format mkv --no-continue --force-ipv4 --cookies-from-browser firefox --no-check-certificates --extractor-args "youtube:player_client=web" --extractor-args "youtube:formats=missing_pot" --ffmpeg-location "C:\yt-dlp" -P "G:\MMD\__MMD__" "%url%"

pause
