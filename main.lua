if arg[2] == "debug" then
    require("lldebugger").start()
end

local GameState, Game

function love.load()
	love.graphics.setDefaultFilter('nearest', 'nearest')
	math.randomseed(os.time())
	math.random()

	GameState = require('lib.hump.gamestate')

	Game = require('src.states.game')

	GameState.registerEvents()
	GameState.switch(Game())
end

function love.resize(w, h)
	SCALE = math.floor(math.min(w / WIDTH, h / HEIGHT) + 0.5)
	love.window.setMode(WIDTH * SCALE, HEIGHT * SCALE, { resizable = true })
end

local love_errorhandler = love.errorhandler

function love.errorhandler(msg)
    if lldebugger then
        error(msg, 2)
    else
        return love_errorhandler(msg)
    end
end
