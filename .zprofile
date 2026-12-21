export PATH="$HOME/.local/bin:$PATH"
export PATH="$PATH:$(go env GOBIN)"
export EDITOR=nvim
export PROMPT="%m %2~ $ "

if uwsm check may-start; then
    exec uwsm start hyprland.desktop
fi
