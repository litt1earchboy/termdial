#!/usr/bin/env bash
#
# Installs TermDial for your user. No sudo needed.
#
#   bash install.sh              install or update
#   bash install.sh --uninstall  remove it

set -u

BIN_DIR="$HOME/.local/bin"
HERE="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
CONF_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/termdial"

die() { printf 'install: %s\n' "$*" >&2; exit 1; }
is_ours() { grep -qs 'TermDial' "$1"; }

ask() {     # question -> yes or no, no when nobody can answer
    local answer
    [ -t 0 ] || return 1
    read -r -p "$1 [y/N] " answer || return 1
    [[ "$answer" == [yY]* ]]
}

if [ "${1:-}" = "--uninstall" ]; then
    for name in apps termdial; do
        if [ -e "$BIN_DIR/$name" ] && is_ours "$BIN_DIR/$name"; then
            found=1
            targets+=("$BIN_DIR/$name")
        fi
    done
    [ -n "${found:-}" ] || die "TermDial isn't installed in $BIN_DIR"
    rm -f -- "${targets[@]}" || die "could not remove ${targets[*]}"
    echo "TermDial is gone. Your settings are still in $CONF_DIR if you want to delete them too."
    exit 0
fi
[ $# -eq 0 ] || die "I don't know \"$1\". Use: bash install.sh [--uninstall]"

[ "$(uname -s)" = Linux ] || die "TermDial is for Linux only."
[ -z "${SUDO_USER:-}" ] || die "run this without sudo: bash install.sh"
[ -f "$HERE/apps" ] || die "the file \"apps\" has to be in the same folder as install.sh"

mkdir -p "$BIN_DIR" || die "could not create $BIN_DIR"

# The first TermDial was a Python app installed with pipx. Take over from it.
if [[ "$(readlink -- "$BIN_DIR/apps")" == */venvs/termdial/* ]]; then
    rm -f -- "$BIN_DIR/apps" || die "could not replace the old version"
    echo "Replaced the old Python version. Clean up what is left of it with: pipx uninstall termdial"
fi

# Somebody else's "apps" command already there? Ask, and keep a copy.
if [ -e "$BIN_DIR/apps" ] && ! is_ours "$BIN_DIR/apps"; then
    echo "There is already a different \"apps\" in $BIN_DIR."
    ask "Replace it? The old one is kept as apps.old" || die "nothing was changed."
    mv -- "$BIN_DIR/apps" "$BIN_DIR/apps.old" || die "could not move the old one"
fi

install -m 755 "$HERE/apps" "$BIN_DIR/apps" || die "could not write $BIN_DIR/apps"
if [ ! -e "$BIN_DIR/termdial" ] || is_ours "$BIN_DIR/termdial"; then
    ln -sf apps "$BIN_DIR/termdial"
fi
echo "Installed: $BIN_DIR/apps"

# Is that folder on the PATH? Plain Arch doesn't add it.
shell_name="$(basename -- "${SHELL:-bash}")"
# shellcheck disable=SC2016  # $HOME and $PATH have to stay as text here
case "$shell_name" in
    zsh)  rc="${ZDOTDIR:-$HOME}/.zshrc";  line='export PATH="$HOME/.local/bin:$PATH"' ;;
    fish) rc="${XDG_CONFIG_HOME:-$HOME/.config}/fish/config.fish"; line='fish_add_path ~/.local/bin' ;;
    *)    rc="$HOME/.bashrc";             line='export PATH="$HOME/.local/bin:$PATH"' ;;
esac

ready=1
case ":$PATH:" in
    *":$BIN_DIR:"*) ;;
    *)
        ready=''
        if grep -qsF -- "$line" "$rc"; then
            echo "Open a new terminal, then type: apps"
        elif ask "Your shell can't see $BIN_DIR yet. Add it to $rc?"; then
            mkdir -p "$(dirname -- "$rc")"
            printf '\n# Added by TermDial\n%s\n' "$line" >>"$rc" || die "could not write $rc"
            echo "Done. Open a new terminal, then type: apps"
        else
            echo "One step left. Add this line to $rc, then open a new terminal:"
            echo "    $line"
        fi
        ;;
esac

if grep -qsE '^[[:space:]]*(alias apps[ =]|(function )?apps[[:space:]]*\(\)|function apps)' "$rc"; then
    echo "Heads up: $rc already has its own \"apps\" alias or function, and that one wins."
    echo "Delete that line to use TermDial, or type termdial instead."
fi

[ -n "$ready" ] && echo "Now type: apps"
exit 0
