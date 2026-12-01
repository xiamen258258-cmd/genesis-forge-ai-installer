# 系统警告点击指引 / Where to Click When Your System Warns You

**为什么会有警告？** 本安装包没有购买付费的代码签名证书（每年数百美元，暂不在服务范围内），所以 Windows 和 macOS 第一次运行时都会弹出安全警告。这是正常现象，不代表文件有毒。安装包只调用 Nous Research 官方安装器（hermes-agent.nousresearch.com），不含任何自有程序。

**Why the warnings?** This package is not code-signed. Signing certificates cost money (hundreds of USD per year) and are out of scope for now, so Windows and macOS show a security warning on first run. This is normal and does not mean the files are harmful. The package only calls the official Nous Research installer (hermes-agent.nousresearch.com); it contains no programs of our own.

---

## 一、Windows：SmartScreen 蓝色警告

双击 `install-windows.bat` 时，可能弹出蓝色窗口"Windows 已保护你的电脑"：

1. 点击窗口里的 **"更多信息"**（More info）——不点它看不到放行按钮
2. 点击出现的 **"仍要运行"**（Run anyway）
3. 之后按提示操作即可；这个警告每个文件只弹一次

如果杀毒软件拦截：在杀毒软件里选择"允许/信任"此文件，或改用 README 里的 WSL2 路径。

## Windows: the blue SmartScreen warning

When you double-click `install-windows.bat`, a blue "Windows protected your PC" window may appear:

1. Click **"More info"** in the window — the allow button is hidden until you do
2. Click **"Run anyway"**
3. Follow the prompts; the warning appears only once per file

If antivirus blocks it: choose "allow / trust" in your antivirus, or use the WSL2 path in README.md.

---

## 二、Mac：Gatekeeper "无法打开" 警告

第一次运行 `install-mac.command` 时，可能弹出"无法打开，因为无法验证开发者"或"来自身份不明的开发者"：

**方法一（推荐，最快）：**
1. 在 Finder 里 **右键点击** `install-mac.command`（或按住 Control 点它）
2. 选择菜单第一项 **"打开"**（Open）
3. 在弹出的对话框里再点一次 **"打开"**
4. 之后双击就能直接运行，不再弹警告

**方法二（系统设置）：**
1. 先双击一次让它被拦
2. 打开 **系统设置 → 隐私与安全性**（System Settings → Privacy & Security）
3. 往下滚，找到"已阻止 install-mac.command…"一行，点旁边的 **"仍要打开"**（Open Anyway）
4. 输入开机密码确认，再点 **"打开"**

**关于"已损坏"提示：** 如果提示文件"已损坏"，通常是从某些聊天软件转发导致；请用原始 zip 解压重试。

## Mac: the Gatekeeper "cannot be opened" warning

The first time you run `install-mac.command`, macOS may say it "cannot be opened because the developer cannot be verified":

**Method 1 (recommended, fastest):**
1. In Finder, **right-click** `install-mac.command` (or Control-click)
2. Choose **"Open"** from the menu
3. Click **"Open"** again in the dialog
4. After that, double-clicking works without warnings

**Method 2 (System Settings):**
1. Double-click once and let it get blocked
2. Open **System Settings → Privacy & Security**
3. Scroll down to "install-mac.command was blocked…", click **"Open Anyway"**
4. Confirm with your password, then click **"Open"**

**"File is damaged"?** This usually means the file was altered in transit (some chat apps modify downloads). Re-extract from the original zip and retry.

---

支持 / Support: Kala · Genesis Forge Studio · grok19980420@gmail.com
