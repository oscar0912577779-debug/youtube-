@echo off
chcp 65001 >nul
title YouTube 萬能高畫質下載器
echo ===================================================
echo               YouTube 萬能高畫質下載器
echo ===================================================
echo.
set /p url="請貼上 YouTube 影片網址，然後按下 Enter: "
echo.
echo 正在透過防卡死相容模式，全自動下載播放清單，請稍候...
echo.

:: 修改了 -f 參數，如果最高畫質被 YouTube 加密鎖死，會自動下載次高畫質，絕對不卡死中斷
"C:\yt-dlp\yt-dlp.exe" -f "bv*[ext=mp4]+ba[ext=m4a]/b[ext=mp4] / bv+ba/b" --merge-output-format mp4 --cookies "C:\yt-dlp\youtube.com_cookies.txt" --no-check-certificates -P "G:\MMD\__MMD__" "%url%"

echo.
echo ===================================================
echo 下載完成！影片已儲存至 G:\MMD\__MMD__
echo ===================================================
pause