@echo off
chcp 65001 >nul
title YouTube 萬能高畫質下載器 (PO Token 破防版)
echo ===================================================
echo                 YouTube 萬能高畫質下載器
echo ===================================================
echo.

echo 正在檢查並更新 yt-dlp 主程式...
"C:\yt-dlp\yt-dlp.exe" -U
echo.

echo 正在清理舊快取 (清除被鎖定的舊 Token 紀錄)...
"C:\yt-dlp\yt-dlp.exe" --rm-cache-dir
echo.

set /p url="請貼上 YouTube 影片網址，然後按下 Enter: "
echo.
echo 正在強制繞過 PO Token 限制並抓取最高畫質...
echo.

"C:\yt-dlp\yt-dlp.exe" -i --download-archive "G:\MMD\__MMD__\archive.txt" -f "bv*+ba/b" --merge-output-format mp4 --cookies "C:\yt-dlp\cookies.txt" --no-check-certificates --ffmpeg-location "C:\yt-dlp\ffmpeg.exe" --extractor-args "youtube:player-client=android_music" -P "G:\MMD\__MMD__" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已儲存至 G:\MMD\__MMD__
echo ===================================================
pause