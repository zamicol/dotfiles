# Portable env for a tidy $HOME.
# Sourced from bashrc, profile, and (via profile) xsession.
# Safe to source more than once. Creates dirs as needed.

mkdir -p "$HOME/.local/state/bash" \
	"$HOME/.local/state/vim" \
	"$HOME/.config/gtk-2.0" \
	"$HOME/.cache/npm" \
	"$HOME/.cache"

export HISTFILE="$HOME/.local/state/bash/history"
export LESSHISTFILE="$HOME/.local/state/lesshst"
export WGET_HSTS_FILE="$HOME/.local/state/wget-hsts"
export NODE_REPL_HISTORY="$HOME/.local/state/node_repl_history"
export MAGEFILE_CACHE="$HOME/.cache/magefile"
export GTK2_RC_FILES="$HOME/.config/gtk-2.0/gtkrc"
export npm_config_cache="$HOME/.cache/npm"
