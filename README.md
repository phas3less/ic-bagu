# 数字 IC 验证实习 · 随手刷八股题库

## 文件说明
- `dv_bagu.html`：**核心刷题网页（单文件、零依赖、完全离线可用）**，直接双击用浏览器打开即可刷题。
- `data/`：按 5 大模块拆分的 JSON 源题库（共 140 题：SV 35 + UVM 35 + 数电/Verilog 35 + APB/AXI 20 + Linux/EDA 15）。
- `template.html` & `build.ps1`：网页模板与 Windows 一键打包脚本（如果你批量修改了 `data/*.json`，运行 `powershell -ExecutionPolicy Bypass -File .\build.ps1` 即可重新生成 `dv_bagu.html`）。

## iPhone 免费随手刷的 2 种推荐用法

### 用法 1：免费托管到 GitHub Pages（最爽，像原生 App 一样用）
1. 在 GitHub 新建一个公开仓库（比如 `ic-bagu`），把 `dv_bagu.html` 改名为 `index.html` 上传进去；
2. 仓库 `Settings -> Pages -> Source` 选择 `main` 分支根目录，保存后 1 分钟会生成一个专属网址 `https://<你的用户名>.github.io/ic-bagu/`；
3. iPhone 打开 **Safari** 访问该网址，点底部「分享 → 添加到主屏幕」即可！进度保存在 Safari 本地，随时随地秒开刷题。

### 用法 2：离线直接放手机本地打开
- 通过微信“文件传输助手” / AirDrop / iCloud Drive 把 `dv_bagu.html` 发到 iPhone，存到“文件”App 里，用支持本地 HTML 的浏览器打开即可（注：iOS 微信内置预览和文件 App 快速预览可能会在关闭后清空 `localStorage` 进度，长期刷推荐用法 1）。

## 快捷键（电脑端）
- `空格`：翻转卡片查看/隐藏答案
- `1` / `2` / `3`：标记「忘了重刷」/「模糊」/「已掌握」
- `←` / `→`：切换上一题 / 下一题
