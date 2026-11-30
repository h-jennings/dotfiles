-- Rex config, migrated from tmux, Herdr and Ghostty.
-- Conflicts between tmux and Herdr: Herdr's bindings win.

-- Prefix passthrough
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- Herdr (~/.config/herdr/config.toml)
rex.bind("ctrl+a>r", "client.config.reload")
rex.bind("ctrl+a>g", "pane.go_to")

rex.mode("resize", { exclusive = true })
rex.bind("resize/enter", "client.mode.exit")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("ctrl+a>shift+r", "client.mode.enter", { name = "resize" })
rex.bind("resize/left", "pane.resize", { direction = "left" })
rex.bind("resize/down", "pane.resize", { direction = "down" })
rex.bind("resize/up", "pane.resize", { direction = "up" })
rex.bind("resize/right", "pane.resize", { direction = "right" })

rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("shift+right", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("shift+left", "client.tab.previous")
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>shift+t", "client.tab.rename")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>w", "session.switch")
rex.bind("ctrl+a>ctrl+s", "session.switch")
rex.bind("ctrl+a>shift+n", "session.new")
rex.bind("ctrl+a>shift+s", "session.new")
rex.bind("ctrl+a>shift+w", "session.rename")
rex.bind("ctrl+a>shift+4", "session.rename")
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>shift+\\", "pane.split", { direction = "right" })

-- Pane focus and splits that Herdr and tmux-pain-control gave you by default
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>shift+-", "pane.split", { direction = "down" })
rex.bind("ctrl+a>\\", "pane.split", { direction = "right" })

-- Resize mode: hjkl alongside the arrows
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })

-- Zoom (expand) the focused pane
rex.bind("ctrl+a>z", "pane.zoom")

-- Swap the focused pane with its neighbour
rex.bind("ctrl+a>shift+h", "pane.move.left")
rex.bind("ctrl+a>shift+j", "pane.move.down")
rex.bind("ctrl+a>shift+k", "pane.move.up")
rex.bind("ctrl+a>shift+l", "pane.move.right")

-- Copy mode
rex.bind("ctrl+a>[", "pane.copy_mode.enter")

-- Hunk review, opened as a tab in the focused pane's directory
local hunk_targets = {
	worktree = "exec hunk diff",
	stack = "b=$(git merge-base origin/HEAD HEAD 2>/dev/null"
		.. " || git merge-base develop HEAD 2>/dev/null"
		.. " || git merge-base main HEAD)"
		.. ' && exec hunk diff "$b"',
}

rex.action({
	name = "hunk_review",
	title = "Review in Hunk",
	args = { target = "string?" },
	run = function(ctx, args)
		local command = hunk_targets[args.target or "worktree"]
		if command == nil then
			error("unknown target: " .. args.target, 0)
		end
		local dir
		local r = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
		if r and r.pwd then
			dir = r.pwd:gsub("^file://[^/]*", ""):gsub("%%(%x%x)", function(h)
				return string.char(tonumber(h, 16))
			end)
		end
		local w, err = rex.session.new_window({
			window_label = "Review",
			layout = rex.layout.block({
				flavor = "com.superlogical.terminal.shell",
				options = { cwd = dir, command = { "sh", "-c", command } },
			}),
		})
		if err ~= nil then
			error(err, 0)
		end
		return { window_id = w.window_id }
	end,
})

rex.bind("ctrl+a>d", "hunk_review")
rex.bind("ctrl+a>ctrl+d", "hunk_review", { target = "stack" })
