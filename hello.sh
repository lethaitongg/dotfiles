#!/usr/bin/bash

# install official apps
APPS=(base-devel git neovim ghostty mako rofi clang \
	zsh uwsm hyprland hyprpolkitagent hyprsunset hyprpaper hyprshutdown \
	grim slurp swappy wl-clipboard cliphist \
	fcitx5 fcitx5-configtool fcitx5-unikey)
sudo pacman -Syu --noconfirm --needed ${APPS[@]}

# install yay
if ! command -v yay &> /dev/null; then 
rm -rf /tmp/yay
git clone https://aur.archlinux.org/yay.git /tmp/yay
(cd /tmp/yay && makepkg -si --noconfirm)
rm -rf /tmp/yay
fi

# install aur apps
APPS1=(wayscriber-bin)
yay -S --noconfirm --needed ${APPS1[@]}

# delete old config
cd $HOME
rm -rf .zshrc .zprofile .gitconfig hello.sh README.md wallpaper
CONFIGS=(git nvim ghostty mako rofi clangd hypr wayscriber fcitx5)
mkdir -p "${XDG_CONFIG_HOME:-$HOME/.config}"
cd "${XDG_CONFIG_HOME:-$HOME/.config}"
rm -rf ${CONFIGS[@]}

# clone dotfiles
DOTFILES=$HOME/.dotfiles
rm -rf $DOTFILES
git clone --bare https://github.com/lethaitongg/dotfiles.git $DOTFILES
git --git-dir=$DOTFILES --work-tree=$HOME checkout

# enable services
systemctl --user enable hyprpolkitagent.service hyprpaper.service hyprsunset.service wayscriber.service
chsh -s /usr/bin/zsh

# poss process
git --git-dir=$DOTFILES --work-tree=$HOME config --local status.showUntrackedFiles false
git --git-dir=$DOTFILES --work-tree=$HOME config --local user.email lethaitongg@gmail.com
git --git-dir=$DOTFILES --work-tree=$HOME config --local user.name tongle
git --git-dir=$DOTFILES --work-tree=$HOME config --local core.sshCommand "ssh -i $HOME/.ssh/id_ed25519_lethaitongg -o IdentitiesOnly=yes"
git --git-dir=$DOTFILES --work-tree=$HOME remote set-url origin git@github.com:lethaitongg/dotfiles.git
git --git-dir=$DOTFILES --work-tree=$HOME config --local push.autoSetupRemote true
git --git-dir=$DOTFILES --work-tree=$HOME update-index --skip-worktree $HOME/hello.sh $HOME/README.md
rm -f $HOME/hello.sh $HOME/README.md

# reload hyprland
hyprctl reload
