# aoyamashou/homebrew-tap

自用 Homebrew tap。

## 安装

```bash
brew install --cask aoyamashou/tap/gofinder      # goFinder 文件管理器
brew install --cask aoyamashou/tap/tridog        # TriDog 输入快切（仅 Apple Silicon，macOS 13+）
brew install aoyamashou/tap/gofinder-tui         # goFinder-TUI，命令名 gf
```

Homebrew 6 起，第三方 tap 需要信任。用上面的完整名安装时只信任这一项（见 [Tap Trust](https://docs.brew.sh/Tap-Trust)）。

`gofinder-tui` 与 homebrew-core 的 `gf`（GoFrame）命令同名，两者不能同时安装。

## 首次打开（goFinder、TriDog）

两个应用使用自签名证书，未经 Apple 公证，cask 也不会移除隔离属性。首次打开若被拦截，请到“系统设置 → 隐私与安全性”点击“仍要打开”。

## 版本更新

[update workflow](.github/workflows/update.yml) 每 6 小时运行 `scripts/update.py`，跟进三个项目的最新 release 并重新计算 sha256，也可手动触发。goFinder 另有应用内自更新（`auto_updates true`）。

注意：GitHub 会停用 60 天无活动仓库的定时任务，停用后到 Actions 页面重新启用即可。
