-- Pane navigation
rex.bind("option+h", "pane.focus.left")
rex.bind("option+j", "pane.focus.down")
rex.bind("option+k", "pane.focus.up")
rex.bind("option+l", "pane.focus.right")

-- Pane resizing
rex.bind("option+shift+h", "pane.resize", { direction = "left", amount = 15 })
rex.bind("option+shift+j", "pane.resize", { direction = "down", amount = 15 })
rex.bind("option+shift+k", "pane.resize", { direction = "up", amount = 15 })
rex.bind("option+shift+l", "pane.resize", { direction = "right", amount = 15 })
