-- Migrated from ~/.tmux.conf (prefix ctrl+b)
rex.bind("ctrl+b>ctrl+b", "pane.send_key", { key = "ctrl+b" })

rex.bind("ctrl+b>c", "client.tab.new")
rex.bind("ctrl+b>shift+\\", "pane.split", { direction = "right" })
rex.bind("ctrl+b>-", "pane.split", { direction = "down" })

rex.bind("ctrl+b>shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("ctrl+b>shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("ctrl+b>shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("ctrl+b>shift+l", "pane.resize", { amount = 10, direction = "right" })

-- tmux bind -r: repeat mode stands in for tmux's repeat timer
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+b>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")
rex.bind("repeat/shift+h", "pane.resize", { amount = 10, direction = "left" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 10, direction = "down" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 10, direction = "up" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 10, direction = "right" })
