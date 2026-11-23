local config = {}

config.apps = {}
config.commands = {}
config.rice = {}
config.path = {}
config.func = {}

---------------------
---- MY PROGRAMS ----
---------------------
config.apps.terminal = "ghostty"
config.apps.fastFetch = 'ghostty -e "fastfetch ; exec $SHELL"'
config.apps.todo = 'ghostty -e "cat tday.txt ; exec $SHELL"'
config.apps.goddess = 'ghostty -e "~/scripts/goddess/goddess.sh ; exec $SHELL"'

config.apps.tmuxTerminal = 'ghostty -e "tmux ; exec $SHELL"'
config.apps.fileManager = config.apps.terminal .. " -e nemo"

config.apps.browser = "zen-browser"
config.apps.schoolBrowser = 'zen-browser -p "uni"'

config.commands.standaloneLauncher = "chromium --app="

config.apps.whatsapp = config.commands.standaloneLauncher .. "https://web.whatsapp.com"
config.apps.linkedin = config.commands.standaloneLauncher .. "https://www.linkedin.com"
config.apps.music = config.commands.standaloneLauncher .. "https://music.youtube.com"
config.apps.nvim = config.apps.terminal .. " -e nvim"
config.apps.learnin = config.apps.nvim .. " ~/Learnin/ "

config.apps.vsCode = "code"

config.apps.menu = "rofi"
config.apps.appMenu = config.apps.menu .. " -show drun -show-iscons"
config.apps.cmdMenu = config.apps.menu .. " -show run"

-- Desantize from hardcoded name at some point
config.path.hyprConfig = " /home/gumusbulut/.config/hypr"
config.path.qsConfig = " /home/gumusbulut/.config/quickshell/"
config.path.ghosttyConfig = " /home/gumusbulut/.config/ghostty/config.ghostty"
config.path.appHistoryList = "/home/gumusbulut/.config/quickshell/apphistory/app-history.txt"

config.commands.screenshot =
	[[sh -c 'g=$(slurp) || exit; grim -g "$g" - | tee ~/Pictures/grim/$(date +%Y-%m-%d_%H-%M-%S).png | wl-copy']]

config.apps.authagent = "systemctl --user start hyprpolkitagent"

---------------------
--------RICE--------=
---------------------

config.rice.topbar = "qs -c topbar"
config.rice.apphistory = "qs -c apphistory"
config.rice.copyhistory = "qs -c copyhistory"
config.rice.idle = "hypridle"
config.rice.wallpaper = "hyprpaper"
config.rice.cursorType = "Bibata-Modern-Classic"
config.rice.cursorSize = "24"

config.rice.cursor = "hyprctl setcursor " .. config.rice.cursorType .. " " .. config.rice.cursorSize

---------------------
--------FUNC--------=
---------------------

-- Close window
config.func.store_delete = function()
	local p = hl.get_active_window()

	if not p then
		return
	end

	local f = io.open(config.path.appHistoryList, "a")

	hl.dispatch(hl.dsp.window.close())

	if not f then
		return
	end

	f:write(
		table.concat({ os.date("%Y-%m-%d_%H:%M:%S"), p.title, p.class, p.initial_title, p.initial_class }, "|"),
		"\n"
	)
	f:close()
end

-- fullscreen while swapping function
config.func.swap_screen = function(func)
	return function()
		local before = hl.get_active_window()
		local is_fs = before and before.fullscreen or 0

		hl.dispatch(func)

		if is_fs ~= 0 then
			local after = hl.get_active_window()

			if after then
				local mode = (is_fs == 1 or is_fs == 3) and "maximized" or "fullscreen"

				hl.dispatch(hl.dsp.window.fullscreen({ mode = mode }))
			end
		end
	end
end

return config
