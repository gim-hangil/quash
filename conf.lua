TITLE = "Untitled"
WIDTH = 64
HEIGHT = 64
SCALE = 5

function love.conf(t)
	t.identity = nil
	t.version = "11.5"

	t.window.title = TITLE
	t.window.icon = nil
	t.window.width = WIDTH * SCALE
	t.window.height = HEIGHT * SCALE
	t.window.resizable = true
	t.window.minwidth = WIDTH
	t.window.minheight = HEIGHT
	t.window.fullscreen = false
	t.window.fullscreentype = "desktop"
	t.window.highdpi = true
end
