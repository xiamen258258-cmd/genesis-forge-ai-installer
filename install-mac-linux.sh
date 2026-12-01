#!/usr/bin/env bash
# Genesis Forge - AI Workbench One-Click Installer (macOS / Linux / WSL2)
# Installs Hermes Agent (Nous Research, official installer) with safe defaults.
# Your API key is stored only in your own ~/.hermes/.env on this machine.
set -euo pipefail

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
say()  { printf "%b\n" "${GREEN}==>${NC} $1"; }
warn() { printf "%b\n" "${YELLOW}!!${NC} $1"; }
die()  { printf "%b\n" "${RED}ERROR:${NC} $1" >&2; exit 1; }

say "Genesis Forge AI Workbench installer (Hermes Agent, official build)"

# ---- 0. Platform check ----
OS="$(uname -s)"
case "$OS" in
  Darwin) PLATFORM="macOS" ;;
  Linux)
    PLATFORM="Linux"
    if grep -qi microsoft /proc/version 2>/dev/null; then PLATFORM="WSL2"; fi ;;
  *) die "Unsupported system: $OS. On Windows, use install-windows.bat instead." ;;
esac
say "Detected platform: $PLATFORM"

# ---- 1. Prerequisites ----
for cmd in git curl tar; do
  if ! command -v "$cmd" >/dev/null 2>&1; then
    case "$PLATFORM" in
      macOS)  die "Missing '$cmd'. Install Xcode Command Line Tools: xcode-select --install" ;;
      *)      die "Missing '$cmd'. Install it first, e.g.: sudo apt install -y git curl tar" ;;
    esac
  fi
done

# ---- 2. Run the official Hermes installer ----
OFFICIAL_URL="https://hermes-agent.nousresearch.com/install.sh"
say "Downloading and running the official installer from:"
say "  $OFFICIAL_URL"
say "This may take 5-15 minutes on first run (Python, Node, browser tools)."
curl -fsSL "$OFFICIAL_URL" | bash -s -- --non-interactive

export PATH="$HOME/.local/bin:$PATH"
command -v hermes >/dev/null 2>&1 || die "Install finished but 'hermes' is not on PATH. Open a NEW terminal window and re-run this script."

# ---- 3. Wizard: pick a model provider, paste your key ----
MODEL="${GF_MODEL:-}"
KEYVAR="${GF_KEYVAR:-}"
KEY="${GF_API_KEY:-}"

if [ -z "$MODEL" ]; then
  echo
  echo "Which AI model do you want to use?"
  echo "  1) Google Gemini 2.5 Flash  (recommended - has a free tier: aistudio.google.com/apikey)"
  echo "  2) OpenAI GPT-5 mini        (platform.openai.com/api-keys)"
  echo "  (For Anthropic, Nous Portal, local models and more: run 'hermes model' after install)"
  printf "Choose 1-2 [1]: "
  read -r choice || choice="1"
  case "${choice:-1}" in
    1|"") MODEL="gemini/gemini-2.5-flash"; KEYVAR="GOOGLE_API_KEY" ;;
    2)    MODEL="openai/gpt-5-mini";       KEYVAR="OPENAI_API_KEY" ;;
    *)    die "Invalid choice." ;;
  esac
fi

if [ -z "$KEY" ]; then
  printf "Paste your API key for %s (input hidden, stored ONLY on this machine): " "$MODEL"
  read -rs KEY
  echo
fi
[ -n "$KEY" ] || die "No API key provided. Re-run the script when you have one."

# ---- 4. Write configuration ----
say "Setting model: $MODEL"
hermes config set model "$MODEL" >/dev/null

# The key goes to ~/.hermes/.env under the provider's standard variable name.
hermes config set "$KEYVAR" "$KEY" >/dev/null
unset KEY

# Safe default: always ask before running potentially dangerous commands.
hermes config set approvals.mode manual >/dev/null
say "Safe defaults applied: Hermes asks before running risky commands (approvals.mode = manual)."

# ---- 5. Done ----
echo
say "Installation complete."
echo
echo "  Start your workbench:   hermes"
echo "  Change model later:     hermes model"
echo "  Health check:           hermes doctor"
echo
echo "Your API key lives only in ~/.hermes/.env on this machine. It is never sent"
echo "anywhere except directly to your model provider."
echo
echo "Need help? Kala - Genesis Forge Studio - grok19980420@gmail.com"
