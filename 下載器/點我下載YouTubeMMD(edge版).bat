@echo off
chcp 65001 >nul
title YouTube 萬能高畫質下載器 (Edge 全自動解鎖版)
echo ===================================================
echo                 YouTube 萬能高畫質下載器
echo ===================================================
echo.

:: 【新增核心功能】全自動強制釋放 Edge 的背景鎖定
echo 正在自動強制清理 Edge 背景殘留程序 (確保資料庫未被鎖定)...
taskkill /f /im msedge.exe >nul 2>&1
echo.

echo 正在檢查並更新 yt-dlp 主程式...
"C:\yt-dlp\yt-dlp.exe" -U
echo.

echo 正在清理舊快取...
"C:\yt-dlp\yt-dlp.exe" --rm-cache-dir
echo.

set /p url="請貼上 YouTube 影片網址，然後按下 Enter: "
echo.
echo 正在直接連動 Edge 憑證以解鎖最高畫質...
echo.

"C:\yt-dlp\yt-dlp.exe" -i --download-archive "G:\MMD\__MMD__\archive.txt" -f "bv*+ba/b" --merge-output-format mp4 --cookies-from-browser edge --no-check-certificates --ffmpeg-location "C:\yt-dlp\ffmpeg.exe" -P "G:\MMD\__MMD__" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已儲存至 G:\MMD\__MMD__
echo ===================================================
pause