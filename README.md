# Genesis Forge · AI Workbench One-Click Installer / AI 工作台一键安装包

Install a private AI agent workbench on your own computer (Hermes Agent, the official open-source build by Nous Research): it chats, browses, automates your computer, runs scheduled tasks, and your data stays on your machine.
在你自己的电脑上安装一个私有的 AI 智能体工作台（Hermes Agent，Nous Research 官方开源版本）：能聊天、能操作浏览器和电脑、能跑定时任务，数据留在本机。

---

## 1. English

### What you need
- A Mac (macOS 13+), Windows 10/11 PC, or Linux machine
- One model API key (the only thing the wizard asks for):
  - **Google Gemini (recommended, free tier)**: create one at aistudio.google.com/apikey
  - OpenAI: platform.openai.com/api-keys
  - Want Anthropic, local models or others? Run `hermes model` after install
- A stable connection (first install downloads for 5-15 minutes)

### Install

**Mac:**
First run: **right-click** `install-mac.command` → Open → Open (a normal macOS warning for unsigned files; see the SYSTEM-WARNINGS guide). After that, double-click works. Pick a model (Enter = Gemini), paste your key (input hidden), then run `hermes`.

**Windows (native, recommended):**
Extract the zip (right-click → Extract All), then double-click `install-windows.bat`. If SmartScreen warns, click "More info" → "Run anyway" (see the SYSTEM-WARNINGS guide). Follow the prompts, then open PowerShell and run `hermes`.

**Windows (alternative, WSL2):**
`wsl --install` in an admin PowerShell, reboot, open the Ubuntu app, copy this folder in, and run `bash install-mac-linux.sh`.

**Linux:**
```bash
bash install-mac-linux.sh
```

### Safe defaults (preconfigured)
- **Ask-before-command**: Hermes prompts you before running any potentially dangerous command (approvals.mode = manual)
- **Your key stays local**: the API key is written only to your own `.env` file (`~/.hermes/.env` on Mac/Linux, `%LOCALAPPDATA%\hermes\.env` on Windows) and is sent only to your chosen model provider

### Troubleshooting
| Problem | Fix |
| --- | --- |
| Missing git / curl | Mac: `xcode-select --install`. Ubuntu: `sudo apt install -y git curl tar` |
| `hermes: command not found` after install | Open a new terminal, or run `source ~/.bashrc` |
| libatomic error on Linux | `sudo apt install -y libatomic1`, then re-run |
| Key rejected | No extra spaces; the key must match the provider you picked |
| Windows script blocked | Right-click → Properties → Unblock, or use the WSL2 path |
| Change model later (incl. Anthropic) | Run `hermes model`, or re-run the installer |
| Uninstall | Delete `~/.hermes` (Windows: `%LOCALAPPDATA%\hermes`) |

### Tested status
- ✅ Linux (Ubuntu 22.04, clean environment): full install + wizard verified 2026-12-01
- ⚠️ macOS and Windows scripts not tested on real hardware; both only call the official installer plus official config commands. See the table above if anything fails.

**Note on security warnings:** this package is unsigned, so first-run warnings from SmartScreen (Windows) and Gatekeeper (Mac) are expected. Signing certificates are paid and out of scope. See 系统警告点击指引-SYSTEM-WARNINGS.md for exact click steps.

---

## 2. 中文说明

### 你需要准备什么
- 一台 Mac（macOS 13+）或 Windows 电脑（Windows 10/11）或 Linux
- 一个模型 API Key（二选一，安装时只需要这一个东西）：
  - **Google Gemini（推荐，有免费额度）**：到 aistudio.google.com/apikey 免费生成
  - OpenAI：platform.openai.com/api-keys
  - 想用 Anthropic、本地模型等其它模型？装完后运行 `hermes model` 即可
- 稳定的网络（首次安装需下载约 5-15 分钟）

### 安装步骤

**Mac：**
1. 解压本压缩包
2. 首次运行：**右键点击** `install-mac.command` → 选"打开" → 再点"打开"（这是 macOS 对未签名文件的正常警告，详见《系统警告点击指引》）
3. 之后双击 `install-mac.command` 即可直接运行
4. 按提示选模型（回车默认 Gemini），粘贴你的 API Key（输入时不显示，属正常）
5. 看到 "Installation complete" 后，输入 `hermes` 开始对话

**Windows（推荐：原生安装）：**
1. 解压本压缩包（右键 zip → 全部解压缩）
2. 双击 `install-windows.bat`
3. 如果 Windows 弹出蓝色"已保护你的电脑"，点"更多信息"→"仍要运行"（详见《系统警告点击指引》）
4. 按提示选模型、粘贴 API Key
5. 完成后打开 PowerShell 输入 `hermes` 开始对话

**Windows（备选：WSL2，适合 Win10 老版本或脚本失败时）：**
1. 管理员 PowerShell 运行 `wsl --install`，重启
2. 打开"Ubuntu"应用，把本包复制进去：
   `cp -r /mnt/c/Users/你的用户名/Downloads/genesis-forge-ai-workbench ~/`
3. `cd ~/genesis-forge-ai-workbench && bash install-mac-linux.sh`

**Linux：**
1. 解压本压缩包，在目录里打开终端
2. 运行：`bash install-mac-linux.sh`，之后同 Mac 第 4-5 步

### 安全默认（已替你配好）
- **危险命令先问你**：每次 AI 要执行可能有风险的命令，都会先弹确认（approvals.mode = manual）
- **Key 只存在本机**：你的 API Key 只写入本机的 `.env` 文件（Mac/Linux 在 `~/.hermes/.env`，Windows 在 `%LOCALAPPDATA%\hermes\.env`），不会发给任何人，只会直连你选的模型商

### 常见问题（排查清单）
| 问题 | 解决办法 |
| --- | --- |
| 提示找不到 git / curl | Mac 运行 `xcode-select --install`；Ubuntu 运行 `sudo apt install -y git curl tar` |
| 装完输入 `hermes` 提示找不到命令 | 关掉终端重新打开（PATH 需要重载），或运行 `source ~/.bashrc` |
| Linux 报 libatomic 错 | 运行 `sudo apt install -y libatomic1` 后重跑脚本 |
| Key 粘贴后验证失败 | 确认 Key 没有多空格；确认所选模型商和 Key 匹配（Gemini 的 Key 不能用于 OpenAI） |
| Windows 脚本被拦截 | 右键脚本 → 属性 → 勾选"解除锁定"；或改用 WSL2 路径；详见《系统警告点击指引》 |
| 想换模型（含 Anthropic 等）| 运行 `hermes model` 重新选择；或重跑本安装脚本 |
| 彻底卸载 | 删除 `~/.hermes`（Windows 为 `%LOCALAPPDATA%\hermes`）即可 |

### 已实测 / 未实测
- ✅ Linux（Ubuntu 22.04，干净环境）完整安装 + 配置向导，2026-12-01 实测通过
- ⚠️ macOS 与 Windows 脚本未实测（无对应机器），两者都只是调用官方安装器 + 官方配置命令，风险低；如遇到问题按上表排查或联系我们

**关于系统警告：** 本安装包未购买付费代码签名证书，所以首次运行 Windows（SmartScreen）和 Mac（Gatekeeper）都会弹安全警告，属正常现象；点击步骤见《系统警告点击指引-SYSTEM-WARNINGS.md》。

---

**Support / 支持**: Kala · Genesis Forge Studio · grok19980420@gmail.com · zaowuzhu-web.vercel.app

Hermes Agent is open-source software by Nous Research (hermes-agent.nousresearch.com). This package is an installer wrapper by Genesis Forge; the software itself is licensed by its authors.
