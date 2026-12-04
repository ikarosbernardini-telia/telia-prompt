#!/usr/bin/env bash
# Installs the Telia prompt for bash or zsh (auto-detected from $SHELL).
#   ./install.sh [bash|zsh]      install (optionally force a shell)
#   ./install.sh --uninstall     remove (from both bash and zsh setups)
set -euo pipefail

SRC_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
MARK='# telia-prompt'

# rc file for each shell; macOS bash (Terminal.app) reads .bash_profile, not .bashrc
bash_rc="$HOME/.bashrc"
[[ $(uname -s) == "Darwin" ]] && bash_rc="$HOME/.bash_profile"
zsh_rc="${ZDOTDIR:-$HOME}/.zshrc"

remove_line() { # portable replacement for `sed -i` (differs on macOS/BSD)
    local rc=$1 tmp
    [[ -f $rc ]] || return 0
    tmp=$(mktemp)
    grep -v "$MARK\$" "$rc" > "$tmp" || true
    cat "$tmp" > "$rc"
    rm -f "$tmp"
}

if [[ ${1:-} == "--uninstall" ]]; then
    rm -f "$HOME/.telia_prompt.sh" "$HOME/.telia_prompt.zsh"
    remove_line "$bash_rc"
    remove_line "$HOME/.bashrc"
    remove_line "$zsh_rc"
    echo "Removed Telia prompt. Open a new terminal."
    exit 0
fi

shell_name=${1:-$(basename "${SHELL:-bash}")}
case $shell_name in
    zsh)  ext=zsh;  rc=$zsh_rc ;;
    bash) ext=sh;   rc=$bash_rc ;;
    *) echo "Unsupported shell '$shell_name' (use bash or zsh)." >&2; exit 1 ;;
esac

dest="$HOME/.telia_prompt.$ext"
cp "$SRC_DIR/telia_prompt.$ext" "$dest"
touch "$rc"
if ! grep -qF "$MARK" "$rc"; then
    printf '\n[ -f "%s" ] && source "%s"  %s\n' "$dest" "$dest" "$MARK" >> "$rc"
fi
echo "Installed for $shell_name. Run: source $rc  (or open a new terminal)"
echo "Tip: use a Nerd Font / Powerline font so the arrows render."
