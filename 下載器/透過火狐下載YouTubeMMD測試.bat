@echo off
chcp 65001 >nul
title YouTube 最高畫質下載器 (403 Cookie 權限修正版)
echo ===================================================
echo             YouTube 最高畫質下載器
echo ===================================================
echo.

REM ----------------------------------------------------
REM 填入明文 Token（使用 == 結尾即可）
set "PO_TOKEN=CMb01OLVjfnSCRCu2oHN1ZGVAxjh-Yf57vCWAw=="
REM ----------------------------------------------------

REM 自動檢查並更新 yt-dlp 核心
"C:\yt-dlp\yt-dlp.exe" -U >nul 2>&1

REM 清理暫存檔
if exist "G:\MMD\__MMD__\*.part" del /f /q "G:\MMD\__MMD__\*.part" >nul 2>&1
if exist "G:\MMD\__MMD__\*.ytdl" del /f /q "G:\MMD\__MMD__\*.ytdl" >nul 2>&1
if exist "G:\MMD\__MMD__\*.f*.mp4" del /f /q "G:\MMD\__MMD__\*.f*.mp4" >nul 2>&1

set /p url="請貼上 YouTube 網址，然後按下 Enter: "
echo.
echo 正在解析最高畫質 (無上限)...
echo.

REM 移除衝突的 ios/android 宣告，將 PO Token 正確注入桌面網頁與行動網頁驗證機制
"C:\yt-dlp\yt-dlp.exe" -i --download-archive "G:\MMD\__MMD__\archive.txt" -f "bv*+ba/b" --merge-output-format mp4 --no-continue --cookies-from-browser firefox --extractor-args "youtube:po_token=web.gvs+%PO_TOKEN%+mweb.gvs+%PO_TOKEN%" --no-check-certificates --ffmpeg-location "C:\yt-dlp\ffmpeg.exe" -P "G:\MMD\__MMD__" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已儲存至 G:\MMD\__MMD__
echo ===================================================
pause