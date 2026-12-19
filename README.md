# ❄ 哈基米 · 冬日雪夜（Hakimi Winter Night）

> 一款以 **「冬日雪夜 · 极光 · 浪漫」** 为视觉灵感的 Electron 双模式 AI 桌面客户端，支持 **Antigravity Pro (`agy` CLI)** 与 **自带 Gemini API Key** 双引擎切换，内置 **本地工作区 + Gemini 官方网页版** 无缝切换。

![冬日雪夜概念效果图](./winter-night-concept.jpg)

## 📥 一键下载安装（普通用户推荐，无需 Node.js）

直接前往 [**Releases 最新版本页面**](https://github.com/innocence-Cyang/hakimi-winter-night/releases/latest) 下载对应安装包（支持 Windows 10 / 11 64 位）：

- **安装版（推荐）**：下载 `Hakimi-Winter-Night-Setup-x.x.x.exe`，双击一路下一步即可自动创建桌面快捷方式。
- **绿色便携版**：下载 `Hakimi-Winter-Night-x.x.x-Portable.exe`，无需安装，双击直接打开。

> 安装完成后，点击左下角 **「设置与额度 → AI 对话引擎」** 填入免费的 [Gemini API Key](https://aistudio.google.com/apikey) 即可马上聊天；如有 Antigravity Pro 订阅，安装并登录 `agy` CLI 即可解锁全部 Pro 模型。

---

## ✨ 核心亮点

- **❄ 冬日雪夜浪漫美学**
  - 通顶无边框深邃极光雪夜背景 + 清透分层微雾毛玻璃（底板极清透，文字载体稳重清晰）
  - 实时六角冰晶雪花 + Bokeh 景深前景飘雪 + 偶发/指尖双击许愿流星
  - VisionOS 级跟随鼠标冰晶镜面高光 + AI 思考极光流光边框
  - 纯 Web Audio API 零依赖实时合成 **「冬夜微音」** 落雪微风白噪音
  - 一键 **「☾ 沉浸赏雪」** 模式，隐去窗口纯粹看雪
- **⚡ 双模式 + 双引擎自由切换**
  - **左上角双模式切换**：在 **本地工作区**（`Ctrl+1`）与 **Gemini 官方网页版**（`Ctrl+2`，独立持久化登录态、切走保活）之间秒切
  - **引擎 1 · Antigravity Pro (`agy` CLI)**：通过官方 `agy` 非交互流式模式复用你自己的 Google AI Pro 订阅，支持全部 20+ 模型切换、执行模式切换（自动/规划/自动编辑/完全放行）、工作区项目切换、本机历史对话续聊与一键删除
  - **引擎 2 · Gemini API Key（无需 Pro 订阅）**：在左下角「设置与额度 → AI 对话引擎」填入免费申请的 [Google AI Studio API Key](https://aistudio.google.com/apikey) 即可流式聊天与看图分析，支持自定义 Base URL
- **🔒 隐私与数据安全**
  - **程序与个人数据完全分离**：对话记录、偏好设置与粘贴图片均保存在当前用户的系统目录（`%APPDATA%\hakimi-winter-night\`），不写入程序安装目录，升级不丢数据、打包不泄隐私
  - 本地桥接服务仅监听 `127.0.0.1:3888`，自动读取 Windows 系统代理，仅限本机个人使用

---

## 🚀 快速开始（开发 / 源码运行）

### 环境要求
- Windows 10 / 11
- [Node.js](https://nodejs.org/) 20+

### 1. 克隆并安装依赖
```bash
git clone https://github.com/innocence-Cyang/hakimi-winter-night.git
cd hakimi-winter-night
npm install
```

### 2. 启动客户端
```bash
npm start
```
或者直接双击项目目录中的 `启动冬日雪夜客户端.bat`（无黑框静默启动）。

### 3. 配置 AI 引擎（二选一）

#### 方式 A：使用自己的 Antigravity Pro 订阅（`agy` CLI）
1. 在 PowerShell 中安装官方 Antigravity CLI：
   ```powershell
   irm https://antigravity.google/cli/install.ps1 | iex
   ```
2. 登录你的账号（或双击 `登录Pro账号.bat`）：
   ```powershell
   agy login
   ```
3. 启动客户端后，底部即可自由选择账号下全部模型。

#### 方式 B：使用免费 Gemini API Key（无需安装 `agy`）
1. 前往 [Google AI Studio](https://aistudio.google.com/apikey) 免费创建一个 API Key。
2. 打开客户端左下角 **「设置与额度」 → 「AI 对话引擎」**，切换为 **Gemini API Key** 并粘贴保存即可直接对话与粘贴截图分析。

---

## 📦 打包成独立 Windows `.exe`

项目已内置 `electron-builder` 配置，会自动排除个人数据文件（`client-data.json`、`uploads/` 等）：

```bash
# 同时打包 NSIS 安装版 + 绿色便携版（输出到 dist/ 目录）
npm run build

# 仅打包安装版 (Setup.exe)
npm run build:nsis

# 仅打包免安装便携版 (Portable.exe)
npm run build:portable
```

> 打包后的 `.exe` 内置 Electron 运行时，**其他人的电脑无需安装 Node.js** 即可直接运行。

---

## ⌨️ 常用快捷键

| 快捷键 | 功能 |
| :--- | :--- |
| `Ctrl + 1` | 切换到本地工作区 |
| `Ctrl + 2` | 切换到 Gemini 官方网页版 |
| `Ctrl + V` | 在输入框快捷粘贴截图/图片 |
| `Enter` / `Shift + Enter` | 发送消息 / 换行 |
| `双击空白夜空` | 放一颗冬夜许愿流星 |
| `F5` / `Ctrl + R` | 刷新当前视图 |

---

## 👤 作者信息

- **作者**：[innocence-Cyang](https://github.com/innocence-Cyang)
- **项目主页**：[github.com/innocence-Cyang/hakimi-winter-night](https://github.com/innocence-Cyang/hakimi-winter-night)
- **交流反馈**：欢迎在 [Issues](https://github.com/innocence-Cyang/hakimi-winter-night/issues) 提交建议或点亮 ⭐ Star 支持！

---

## 📄 开源协议

本项目基于 [GNU General Public License v3.0 (GPL-3.0)](./LICENSE) 开源。任何修改或衍生版本对外分发时，必须同样以 GPL-3.0 开源并保留原作者署名。

> 免责声明：本项目为个人本地桌面界面客户端，不内置任何账号凭证或 API Key，使用者需自行登录个人合法账号或配置个人 API Key，并遵守对应服务商的使用条款。
