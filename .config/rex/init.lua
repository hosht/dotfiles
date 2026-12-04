local P = "ctrl+a>"

-- Prefix
rex.bind(P .. "ctrl+a", "pane.send_key", { key = "ctrl+a" }) -- send C-a to the terminal
rex.bind(P .. "r", "client.config.reload")

-- Copy mode
-- Enter a "copy" key mode together with copy mode so C-c can exit it (C-c stays SIGINT elsewhere).
local function copy_action(name, client_action)
	rex.action({
		name = name,
		title = name,
		run = function(ctx, args)
			rex.client.queue(client_action)
			if name == "copy_enter" then
				rex.client.queue("client.mode.enter", { name = "copy" })
			else
				rex.client.queue("client.mode.exit")
			end
		end,
	})
end

copy_action("copy_enter", "pane.copy_mode.enter")
copy_action("copy_exit", "pane.copy_mode.exit")
copy_action("copy_yank", "pane.copy_mode.yank")
copy_action("copy_yank_eol", "pane.copy_mode.copy_to_line_end")

rex.bind(P .. "v", "copy_enter")
rex.bind("shift+cmd+c", "copy_enter")
rex.bind("copy/ctrl+c", "copy_exit")
rex.bind("copy/q", "copy_exit")
rex.bind("copy/escape", "copy_exit")
rex.bind("copy/y", "copy_yank")
rex.bind("copy/enter", "copy_yank")
rex.bind("copy/shift+d", "copy_yank_eol")

-- Tabs
rex.bind("ctrl+n", "client.tab.new")
rex.bind("ctrl+]", "client.tab.next")
rex.bind("ctrl+\\", "client.tab.previous")
rex.bind("ctrl+[", "client.tab.previous")

-- Close the focused pane, or its tab if it is the last pane (never the last tab of the session).
rex.action({
	name = "close_pane_or_tab",
	title = "Close Pane (or Tab if Last)",
	run = function(ctx, args)
		if not (ctx.session_id and ctx.block_id) then
			return
		end
		local view = rex.session.view({})
		local only_window = view and view.windows and #view.windows <= 1
		rex.call("block.close", {
			session_id = ctx.session_id,
			block_id = ctx.block_id,
			keep_last = only_window and true or false,
			undoable = true,
		})
	end,
})
rex.bind("ctrl+w", "close_pane_or_tab")

-- Panes
rex.bind(P .. "shift+\\", "pane.split", { direction = "right" })
rex.bind(P .. "-", "pane.split", { direction = "down" })

rex.bind(P .. "h", "pane.focus", { direction = "left" })
rex.bind(P .. "j", "pane.focus", { direction = "down" })
rex.bind(P .. "k", "pane.focus", { direction = "up" })
rex.bind(P .. "l", "pane.focus", { direction = "right" })

-- Resize: prefix + H/J/L resizes once and enters a "resize" mode where h/j/k/l repeat.
local RESIZE_AMOUNT = 5

for key, dir in pairs({ h = "left", j = "down", k = "up", l = "right" }) do
	rex.action({
		name = "resize_repeat_" .. dir,
		title = "Resize Pane " .. dir:gsub("^%l", string.upper) .. " (Repeat)",
		run = function(ctx, args)
			rex.client.queue("pane.resize", { direction = dir, amount = RESIZE_AMOUNT })
			rex.client.queue("client.mode.enter", { name = "resize" })
		end,
	})
	rex.bind("resize/shift+" .. key, "pane.resize", { direction = dir, amount = RESIZE_AMOUNT })
	rex.bind("resize/" .. key, "pane.resize", { direction = dir, amount = RESIZE_AMOUNT })
end

rex.mode("resize", { exclusive = true })
rex.bind(P .. "shift+h", "resize_repeat_left")
rex.bind(P .. "shift+j", "resize_repeat_down")
rex.bind(P .. "shift+l", "resize_repeat_right")
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/q", "client.mode.exit")

-- Sessions
rex.bind(P .. "s", "session.switch")
rex.bind(P .. "t", "pane.go_to")
rex.bind(P .. "w", "pane.go_to")
rex.bind(P .. "shift+c", "session.new")
rex.bind(P .. "shift+k", "session.close")
rex.bind(P .. "shift+p", "session.previous")
rex.bind(P .. "shift+n", "session.next")

-- Show/hide Rex (only while Rex is focused; set a global shortcut in Rex Settings for other apps)
rex.bind("alt+space", "client.visibility.toggle")

-- Ask for confirmation, then close the window only; the app stays in the menu bar and sessions keep running.
rex.action({
	name = "confirm_close_window",
	title = "Close Window (Confirm)",
	run = function(ctx, args)
		local answer = rex.ui.pick({
			title = "Close the Rex window? (sessions keep running)",
			items = {
				{ id = "no", title = "Cancel" },
				{ id = "yes", title = "Close window" },
			},
		})
		if answer == "yes" then
			rex.client.queue("client.window.close")
		end
	end,
})
rex.bind("cmd+q", "confirm_close_window")

-- Open the command palette with cmd+p (default is shift+cmd+p).
rex.bind("cmd+p", "client.palette.toggle")

-- Load private, machine-local settings from ~/.config/rex/local.lua if present (not tracked in dotfiles).
pcall(require, "local")

require("plannotator.annotate").setup({})
