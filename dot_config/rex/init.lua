-- Rex config, migrated from tmux, Herdr and Ghostty.
-- Conflicts between tmux and Herdr: Herdr's bindings win.

-- Prefix passthrough
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })

-- tmux (~/.tmux.conf)
rex.bind("ctrl+a>b", "pane.balance")
rex.bind("alt+left", "pane.resize", { amount = 5, direction = "left" })
rex.bind("alt+right", "pane.resize", { amount = 5, direction = "right" })
rex.bind("alt+up", "pane.resize", { amount = 5, direction = "up" })
rex.bind("alt+down", "pane.resize", { amount = 5, direction = "down" })
rex.bind("ctrl+a>g", "pane.split", { direction = "right" })

-- Herdr (~/.config/herdr/config.toml)
rex.bind("ctrl+a>r", "client.config.reload")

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
