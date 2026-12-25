# 水面模擬（C++20 + OpenGL）

學習用專案：從底層開始寫的互動水面。目前只有開發環境，還沒有模擬程式。

## 在一台新的（還原過的）電腦上

按 `Win + R`，貼上這行後按 Enter（貼在 PowerShell 或命令提示字元也可以）：

```
cmd /k "curl -sSfLo %TEMP%\water.ps1 https://raw.githubusercontent.com/KiRyuWen/learn-water-simulation/main/bootstrap.ps1 && powershell -NoProfile -ExecutionPolicy Bypass -File %TEMP%\water.ps1"
```

它會把專案 clone 到桌面，並下載所有工具到專案內的 `.tools/`，不會安裝到系統。

## 指令

| 檔案 | 用途 |
|---|---|
| `setup.cmd` | 補齊缺少的工具，已安裝的會略過 |
| `dev.cmd` | 開啟可以使用 git、cmake、g++ 的終端機 |
| `logout.cmd` | **離開網咖前執行**，刪除這個專案存下的 GitHub 登入 |

## 離開前

1. `git add -A`、`git commit -m "說明"`、`git push`
2. 執行 `logout.cmd`
3. 在瀏覽器登出 github.com

沒有 push 的內容，電腦還原後就會消失。
