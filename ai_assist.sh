#!/bin/bash
# =====================================================================
#  TermIstiack AI Code Assistant
#  Supports Anthropic Claude and OpenAI GPT.
#  Your API key is requested fresh every single run and is NEVER
#  written to disk, logged, or stored anywhere — it only lives in
#  memory for this one request and is unset immediately after use.
# =====================================================================

clear
echo -e "\e[1;36m=========================================\e[0m"
echo -e "\e[1;33m        TermIstiack AI Code Assistant     \e[0m"
echo -e "\e[1;36m=========================================\e[0m"
echo -e "\e[1;32m[1] Claude (Anthropic)\e[0m"
echo -e "\e[1;34m[2] GPT (OpenAI)\e[0m"
echo -e "\e[1;33m[0] Cancel\e[0m"
echo

read -p $'\e[1;36mChoose provider (0-2): \e[0m' provider

if [ "$provider" != "1" ] && [ "$provider" != "2" ]; then
    echo -e "\e[1;31m[!] Cancelled.\e[0m"
    exit 0
fi

echo -e "\e[1;33m[i] Your key is used only for this request and is never saved.\e[0m"
read -s -p $'\e[1;36mEnter your API key (hidden input): \e[0m' api_key
echo
echo

read -p $'\e[1;36mWhat do you need help with (code, bug, explanation, etc.)? \e[0m' prompt
echo

if ! command -v python3 >/dev/null 2>&1; then
    echo -e "\e[1;31m[!] python3 is required for this feature. Run setup.sh first.\e[0m"
    unset api_key
    exit 1
fi

json_payload=$(python3 - "$prompt" <<'PYEOF'
import json, sys
print(json.dumps(sys.argv[1]))
PYEOF
)

case "$provider" in
    1)
        echo -e "\e[1;33m[*] Contacting Claude...\e[0m"
        response=$(curl -s https://api.anthropic.com/v1/messages \
            -H "x-api-key: $api_key" \
            -H "anthropic-version: 2023-06-01" \
            -H "content-type: application/json" \
            -d "{\"model\":\"claude-sonnet-4-5\",\"max_tokens\":1024,\"messages\":[{\"role\":\"user\",\"content\":${json_payload}}]}")
        echo "$response" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
    print(data["content"][0]["text"])
except Exception:
    print("\033[1;31m[!] Could not parse Claude response. Raw output:\033[0m")
    print(sys.stdin)
'
        ;;
    2)
        echo -e "\e[1;33m[*] Contacting GPT...\e[0m"
        response=$(curl -s https://api.openai.com/v1/chat/completions \
            -H "Authorization: Bearer $api_key" \
            -H "Content-Type: application/json" \
            -d "{\"model\":\"gpt-4o\",\"messages\":[{\"role\":\"user\",\"content\":${json_payload}}]}")
        echo "$response" | python3 -c '
import json, sys
try:
    data = json.load(sys.stdin)
    print(data["choices"][0]["message"]["content"])
except Exception:
    print("\033[1;31m[!] Could not parse GPT response. Raw output:\033[0m")
    print(sys.stdin)
'
        ;;
esac

# Wipe the key from memory immediately
unset api_key
unset response
echo
echo -e "\e[1;32m[+] Done. Your API key was not stored.\e[0m"
