# Mac shell file
# Put mac specific things in here.

mkdir -p "$HOME/.ssh"
chmod 700 "$HOME/.ssh"

if [ ! -f "$HOME/.ssh/id_ed25519" ]; then
	ssh-keygen -t ed25519 -N "" -f "$HOME/.ssh/id_ed25519"
fi

ln -sfn "$HOME/.dotfiles/bashrc" "$HOME/.bashrc"
ln -sfn "$HOME/.dotfiles/profile" "$HOME/.profile"
ln -sfn "$HOME/.dotfiles/bash_aliases" "$HOME/.bash_aliases"
ln -sfn "$HOME/.dotfiles/bash_logout" "$HOME/.bash_logout"
ln -sfn "$HOME/.dotfiles/gitconfig" "$HOME/.gitconfig"
if [ -f "$HOME/.dotfiles/home_README.md" ]; then
	ln -sfn "$HOME/.dotfiles/home_README.md" "$HOME/README.md"
fi

# macOS bash pwd can resolve symlinks. bash_aliases sets:
# alias pwd="/bin/pwd"
