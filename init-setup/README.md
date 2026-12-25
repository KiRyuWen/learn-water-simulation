# 新電腦環境設置

給剛還原過的 Windows 電腦（例如網咖）使用。不需要先安裝 Git 或任何工具。

## 1. 安裝

按 `Win + R`，貼上這行後按 Enter（貼在 PowerShell 或命令提示字元也可以）：

```
cmd /k "curl -sSfLo %TEMP%\water.ps1 https://raw.githubusercontent.com/KiRyuWen/learn-water-simulation/main/init-setup/bootstrap.ps1 && powershell -NoProfile -ExecutionPolicy Bypass -File %TEMP%\water.ps1"
```

看到 `Ready:` 就完成了。專案會在桌面的 `learn-water-simulation`。

會下載這些工具到專案內的 `.tools/`，不會安裝到系統：

| 工具 | 用途 |
|---|---|
| Git | 版本控制、推送到 GitHub |
| CMake、Ninja | 建置專案 |
| w64devkit | C++ 編譯器（g++）與除錯器（gdb） |

版本和 SHA-256 都固定寫在 `setup.ps1`，檔案不符就不會使用。

## 2. 開始工作

1. 雙擊 `dev.cmd`，會開啟可以使用上述工具的終端機。
2. 改完後存到 GitHub：

   ```
   git add -A
   git commit -m "說明這次改了什麼"
   git push
   ```

3. 第一次 `git push` 會開啟瀏覽器，請登入 GitHub 並授權。

## 3. 離開前

- [ ] 已經 `git push`，沒有 push 的內容會在電腦還原後消失
- [ ] 執行 `logout.cmd`，刪除這個專案存下的 GitHub 登入
- [ ] 在瀏覽器登出 GitHub

## 檔案說明

| 檔案 | 用途 |
|---|---|
| `bootstrap.ps1` | 全新電腦用：下載 Git、clone 專案，再執行安裝 |
| `setup.cmd` | 補齊缺少的工具，已安裝的會略過 |
| `setup.ps1` | 實際的安裝腳本，由 `setup.cmd` 執行 |
| `dev.cmd` | 開啟開發用終端機 |
| `logout.cmd` | 離開前清除 GitHub 登入 |

## 遇到問題

| 狀況 | 處理方式 |
|---|---|
| 顯示 `already exists` | 專案已經在桌面，改成執行 `setup.cmd` |
| 下載到一半失敗 | 執行 `setup.cmd`。桌面沒有專案的話，重貼一次安裝指令 |
| 顯示 `SHA-256 mismatch` | 先重試一次，仍然失敗就不要繼續 |
| 找不到 `git` | 要從 `dev.cmd` 開啟的視窗執行，一般的終端機沒有 git |
