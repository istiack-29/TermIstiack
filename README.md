# ⚡ TERMISTIACK ⚡

### The Ultimate Terminal Experience for Termux & Linux

![Views](https://profile-counter.glitch.me/TermIstiack/count.svg)

**TermIstiack** turns a stock Termux or Linux shell into a fully themed, password-protected, AI-assisted terminal — in one copy-paste command. Zsh engine, live theme switching, background music, an intruder-lockout login screen, and a built-in AI coding assistant (Claude / GPT) that asks for your API key fresh every session instead of storing it anywhere.

---

## 💎 Features

| Feature | Description |
|---|---|
| 🛡️ Intruder Lockout Login | 3 failed login attempts triggers a Matrix-style lock screen |
| 🧠 AI Auto-Suggestions | Zsh predicts your next command from history — tap **→** to accept |
| 🌈 Live Syntax Highlighting | Valid commands turn green, invalid ones turn red, as you type |
| 🎨 Theme Engine | `theme` instantly swaps between Matrix Green, Ocean Blue, Hacker Red, Cyberpunk Purple, or Minimalist White |
| 🤖 AI Code Assistant | `ai` lets you ask Claude or GPT a coding question on demand |
| 🎧 Hidden Audio Matrix | `music` loops your own mp3s from a hidden `.music` folder |
| 🔊 Jarvis-Style Boot Sounds | Audio feedback on successful login |
| 📦 Auto-Installed Toolchain | Node.js + npm, Python + pip, Ruby, PHP all installed and ready — zero manual setup |
| 🧰 Smart Dependency Installer | `deps` detects `package.json`, `requirements.txt`, `Gemfile`, `composer.json`, `go.mod`, `Cargo.toml` in your current folder and installs everything in one go |
| 🛠️ Modern CLI Upgrades | `ripgrep`, `fzf`, `bat`, `zoxide`, `jq`, `tree`, `htop`, `neofetch` installed automatically — faster search, smarter `cd`, nicer `cat` |
| ⚡ Turbo Aliases | `up` (update everything), `cls` (clear), `istiack` (jump home), `sysinfo` (system info) |

> **Not included on purpose:** this project does not ship any bulk-messaging, SMS/account "bombing," or spam-automation tooling. That category of tool is routinely used for harassment and abuse, so it's intentionally left out of this build. Everything else requested — full automated setup, AI code assistant, professional docs — is included below.

---

## 📸 Interface Preview

| 🔐 Login Screen | 🔴 Main Terminal |
| :---: | :---: |
| ![Login](.img/login.jpg) | ![Shell](.img/main.jpg) |
| *Login Interface* | *Main Interface* |

---

## ⏱️ Setup Time

One command installs **everything** — Zsh, Oh My Zsh, plugins, Python, Node.js, Ruby, PHP, and all CLI tools. No manual steps afterward.

| Connection | Expected Time |
|---|---|
| Fast Wi-Fi | ~3 minutes |
| Average mobile data | ~5-8 minutes |
| Slow/limited data | 10+ minutes |

The installer prints its own **actual elapsed time** at the end of the run, so you always know exactly how long it took on your device.

---

## 🚀 Installation (Copy & Paste)

### 📱 Termux (Android)
```bash
apt update && apt upgrade -y -o Dpkg::Options::="--force-confold" && pkg install git -y && git clone https://github.com/istiack-29/TermIstiack && cd TermIstiack && chmod +x * && bash setup.sh
```

### 🐧 Linux (Debian / Ubuntu / Kali)
```bash
export DEBIAN_FRONTEND=noninteractive && sudo apt update && sudo apt upgrade -y -o Dpkg::Options::="--force-confold" && sudo apt install git -y && git clone https://github.com/istiack-29/TermIstiack && cd TermIstiack && chmod +x * && bash setup.sh
```

The installer will ask you to set a **login username/password** and a **display name** for your prompt on first run — nothing else to configure. It installs `pv`, `figlet`, `cmatrix`, `mpv`, Python, Node.js, Ruby, PHP, Zsh, Oh My Zsh, and the autosuggestions + syntax-highlighting plugins automatically.

---

## 🛠️ Command Manual

| Command | Action |
|---|---|
| `theme` | Open the Live Theme Manager |
| `music` | Open the Audio Matrix (play/stop background loops) |
| `ai` | Ask Claude or GPT a coding question (prompts for your API key every time — never stored) |
| `deps` | Scan the current folder and auto-install project dependencies (npm/pip/bundler/composer/go/cargo) |
| `sysinfo` | Show system info via `neofetch` |
| `up` | Update packages *and* pull the latest TermIstiack from GitHub in one step |
| `cls` | Ultra-fast screen clear |
| `istiack` | Jump to the project's core directory |

### 🛠️ What Gets Installed Automatically
`setup.sh` detects whether you're on **Termux** (`pkg`) or **Debian/Ubuntu/Kali** (`apt`) and installs the right packages either way:

- **Languages/runtimes:** Python + pip, Node.js + npm, Ruby, PHP
- **Global npm tools:** `yarn`, `pnpm`, `nodemon`, `http-server`, `typescript`, `ts-node`, `npm-check-updates`
- **Python extras:** `rich`, `requests`, `httpx`, `virtualenv`, `ipython`
- **Modern CLI tools:** `ripgrep`, `fzf`, `bat`, `zoxide`, `jq`, `tree`, `htop`, `neofetch`, `cmatrix`, `figlet`
- **Shell:** Zsh + Oh My Zsh + autosuggestions + syntax highlighting, set as your default shell

If a package isn't available on your distro, the installer logs `[ERROR]` next to it and moves on — it never stops the whole run.

> **Music:** drop your mp3 files into `~/TermIstiack/.music/` named `m1.mp3`, `m2.mp3`, etc.

---

## 🤖 Using the AI Assistant

Run `ai` from anywhere in your themed shell:

1. Pick a provider: **Claude (Anthropic)** or **GPT (OpenAI)**.
2. Paste in your own API key when prompted — input is hidden, and the key is wiped from memory the moment the request finishes. It is never written to a file, config, or log.
3. Type your coding question.

You'll need your own API key from [console.anthropic.com](https://console.anthropic.com) or [platform.openai.com](https://platform.openai.com) — standard API usage charges from that provider apply.

---

## 🗑️ Uninstalling

```bash
bash delete.sh
```
Restores the original Termux MOTD, `bash.bashrc`, and removes TermIstiack aliases.

---

## 📜 License & Credits

Authored by **Istiack**. Intended for personal and educational use.

1. Keep the original credits if you fork or modify the code.
2. The author is not responsible for any misuse of the tool.

**Coded with ❤️ by Istiack ([istiack-29](https://github.com/istiack-29))**
- 🔵 Facebook: https://fb.com/anonymous.istiack
- 🟣 Instagram: https://instagram.com/anonymous.istiack
- 🌐 Website: https://istiack-29.github.io
