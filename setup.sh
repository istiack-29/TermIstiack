#!/bin/bash

# --- Premium UI Header ---
clear
SECONDS=0
echo
pkg install pv -y >/dev/null 2>&1

echo -e "\033[32m\033[1m{───────────────────────────────────────────────────}"
echo -e "\033[33m\033[1m   TERMISTIACK" | pv -qL 15
echo -e "\033[32m\033[1m{───────────────────────────────────────────────────}"
echo -e "\033[1;36m[i] Estimated setup time: 3-8 minutes (depends on your internet speed & device)\033[0m"
echo -e "\033[1;36m[i] Everything (Zsh, plugins, languages, AI assistant) installs automatically — nothing else to configure.\033[0m"
echo

# ফাংশন: প্রতিটি কাজের স্ট্যাটাস দেখানোর জন্য
install_step() {
    local task=$1
    local cmd=$2
    echo -ne "\e[1;34m[*] $task... \e[0m"
    if eval "$cmd" >/dev/null 2>&1; then
        echo -e "\e[1;32m[DONE]\e[0m"
    else
        echo -e "\e[1;31m[ERROR]\e[0m"
    fi
}

# ০. প্যাকেজ ম্যানেজার শনাক্তকরণ (Termux vs Debian/Ubuntu/Kali)
IS_TERMUX=0
if command -v pkg >/dev/null 2>&1; then
    IS_TERMUX=1
    PM_UPDATE="pkg update -y && pkg upgrade -y -o Dpkg::Options::='--force-confold'"
    PM_INSTALL="pkg install -y"
elif command -v apt >/dev/null 2>&1; then
    SUDO=""
    [ "$(id -u)" -ne 0 ] && command -v sudo >/dev/null 2>&1 && SUDO="sudo"
    PM_UPDATE="$SUDO apt update -y && $SUDO apt upgrade -y -o Dpkg::Options::='--force-confold'"
    PM_INSTALL="$SUDO apt install -y"
else
    echo -e "\e[1;31m[!] No supported package manager (pkg/apt) found. Aborting.\e[0m"
    exit 1
fi

# ১. রিপোজিটরি সিঙ্ক
install_step "Synchronizing System Repositories" "$PM_UPDATE"

# ২. মূল প্যাকেজগুলো ইনস্টল (mpv অডিওর জন্য মাস্ট)
echo -e "\e[1;34m[*] Injecting Power Tools & Languages...\e[0m"
packages=(python git php bash nano nodejs ruby mpv ncurses-utils wget curl cmatrix pv figlet zsh ripgrep fzf bat jq tree htop unzip neofetch zoxide)
[ "$IS_TERMUX" -eq 1 ] && packages+=(termux-api)
for pkg in "${packages[@]}"; do
    install_step "Installing $pkg" "$PM_INSTALL $pkg"
done

# ৩. পাইথন এনভায়রনমেন্ট সেটআপ
install_step "Upgrading Pip Manager" "pip install --upgrade pip"
install_step "Installing Python Matrix" "pip install rich requests mechanize lolcat bs4 httpx virtualenv ipython --quiet"

# ৩.৫. Node.js / npm গ্লোবাল টুলস
if command -v npm >/dev/null 2>&1; then
    echo -e "\e[1;34m[*] Installing Global npm Power Tools...\e[0m"
    npm_tools=(yarn pnpm nodemon http-server typescript ts-node npm-check-updates)
    for tool in "${npm_tools[@]}"; do
        install_step "npm install -g $tool" "npm install -g $tool"
    done
fi

# ৪. Zsh রূপান্তর ও প্লাগইন সেটআপ
install_step "Transforming Shell (Bash -> Zsh)" "rm -rf ~/.oh-my-zsh && git clone https://github.com/ohmyzsh/ohmyzsh.git ~/.oh-my-zsh --depth 1"
install_step "Installing AI Auto-Suggestions" "git clone https://github.com/zsh-users/zsh-autosuggestions ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions"
install_step "Installing Syntax Highlighting" "git clone https://github.com/zsh-users/zsh-syntax-highlighting.git ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting"

# ৫. ডিফল্ট সেল পরিবর্তন
if [ "$IS_TERMUX" -eq 1 ]; then
    install_step "Reconfiguring Terminal Entry Point" "chsh -s zsh"
else
    install_step "Reconfiguring Terminal Entry Point" "$SUDO chsh -s $(command -v zsh) $(whoami)"
fi

# ৬. স্টোরেজ পারমিশন (শুধুমাত্র Termux)
if [ "$IS_TERMUX" -eq 1 ]; then
    echo -ne "\e[1;34m[*] Requesting Storage Access... \e[0m"
    termux-setup-storage
    echo -e "\e[1;32m[DONE]\e[0m"
fi

# ৭. পারমিশন এবং ক্লিনআপ (এখানে ফাইল মুভ করা বন্ধ করা হয়েছে)
echo -e "\e[1;34m[*] Organizing Assets & Permissions...\e[0m"
chmod +x *
if [ "$IS_TERMUX" -eq 1 ] && [ -n "$PREFIX" ]; then
    rm -rf "$PREFIX/etc/motd" "$PREFIX/etc/bash.bashrc" 2>/dev/null
fi

echo -e "\n\033[31m\033[1m        [✓] CORE SYSTEM DEPLOYED SUCCESSFULLY \033[32m" | pv -qL 12
echo -e "\033[33m\033[1m]────────────────────────────────────────────["

# ৮. মোট সময় দেখানো
duration=$SECONDS
echo -e "\033[1;33m[i] Total setup time: $((duration / 60))m $((duration % 60))s\033[0m"
echo

# ৯. সরাসরি নতুন ফিক্সড করা লগইন প্রসেস শুরু
bash login.sh
