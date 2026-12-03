@echo off
chcp 65001 >nul
title MMD 最高畫質自動分類下載器
echo ===================================================
echo        Iwara / YouTube MMD 最高畫質自動分類下載器
echo ===================================================
echo.
set /p url="請貼上影片網址，然後按下 Enter: "
echo.
echo 正在完美偽裝並透過黃金 Token 請求最高畫質，請稍候...
echo.

:: 重新戴上 --impersonate chrome 面具，配合你的合體 Cookie 檔
"C:\yt-dlp\yt-dlp.exe" --impersonate chrome --cookies-from-browser firefox -o "G:\MMD\%%(uploader)s\%%(title)s.%%(ext)s" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已自動分類存至 G:\MMD\作者名稱\
echo ===================================================
pause