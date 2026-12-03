@echo off
setlocal enabledelayedexpansion

:: 設定你的影片資料夾路徑
set "source_dir=G:\MMD\__MMD__"

echo 正在整理 G:\MMD\__MMD__ 底下的影片...
cd /d "%source_dir%"

:: 讀取檔案名稱並分類
for %%f in (*.mp4) do (
    set "filename=%%f"
    
    :: 簡單的邏輯：提取檔案名稱中的 [ ] 括號內容作為作者代碼
    :: 為了確保安全，我們直接將整個檔案名稱中的作者標籤取出
    :: 如果你想更精確，建議將影片檔名中的 [代碼] 作為分類基準
    for /f "tokens=2 delims=[]" %%a in ("%%f") do (
        set "uploader=%%a"
        if not "!uploader!"=="" (
            if not exist "!uploader!" mkdir "!uploader!"
            echo 移動: %%f 到 !uploader!
            move "%%f" "!uploader!\"
        )
    )
)

echo.
echo 所有影片已分類完成！
pause