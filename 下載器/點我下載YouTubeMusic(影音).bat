@echo off
chcp 65001 >nul
title YouTube 萬能高畫質下載器 (單一客戶端完美解鎖版)
echo ===================================================
echo             YouTube 萬能高畫質下載器
echo ===================================================
echo.

REM ----------------------------------------------------
REM 填入你的 PO Token
set "PO_TOKEN=CMb01OLVjfnSCRCu2oHN1ZGVAxjh-Yf57vCWAw=="
REM ----------------------------------------------------

REM 自動檢查並更新 yt-dlp 核心
"C:\yt-dlp\yt-dlp.exe" -U >nul 2>&1

REM 清理暫存檔
if exist "G:\__YouTubeMusic__\*.part" del /f /q "G:\__YouTubeMusic__\*.part" >nul 2>&1
if exist "G:\__YouTubeMusic__\*.ytdl" del /f /q "G:\__YouTubeMusic__\*.ytdl" >nul 2>&1
if exist "G:\__YouTubeMusic__\*.f*.mp4" del /f /q "G:\__YouTubeMusic__\*.f*.mp4" >nul 2>&1

set /p url="請貼上 YouTube 影片網址，然後按下 Enter: "
echo.
echo 正在解析 4K 最高畫質與年齡認證影片，請稍候...
echo.

REM 透過單一 web 客戶端精準帶入 Token，完美繞過多重客戶端解析衝突
"C:\yt-dlp\yt-dlp.exe" -i --download-archive "G:\__YouTubeMusic__\archive.txt" -f "bv*+ba/b" --merge-output-format mp4 --no-continue --force-ipv4 --cookies-from-browser firefox --http-chunk-size 2M --extractor-args "youtube:player_client=web;po_token=web.gvs+%PO_TOKEN%" --no-check-certificates --ffmpeg-location "C:\yt-dlp\ffmpeg.exe" -P "G:\__YouTubeMusic__" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已儲存至 G:\__YouTubeMusic__
echo ===================================================
pause