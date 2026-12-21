local M = {}

function M.setup(config)
	local terminal = config.terminal
	hl.on("hyprland.start", function ()
        hl.exec_cmd(terminal)
        hl.exec_cmd("fcitx5 -d")
        hl.exec_cmd("wl-paste --type text --watch cliphist store")
        hl.exec_cmd(" wl-paste --type image --watch cliphist store")
    end)
end

return M
