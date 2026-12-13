local Base = require('lib.knife.base')
local Ball = require('src.entities.ball')
local Paddle = require('src.entities.paddle')
local drawSprite = require('src.systems.drawsprite')
local updateSprite = require('src.systems.updatesprite')
local handlePaddle = require('src.systems.handlepaddle')
local updatePaddle = require('src.systems.updatepaddle')

---@class Game: Base
---@field entities table[]
local Game = Base:extend({
	entities = {
		Ball(32, 32),
		Paddle(32, 60),
	},
})

function Game:update(dt)
	for _, entity in ipairs(self.entities) do
		updateSprite(entity, dt)
		handlePaddle(entity, dt)
		updatePaddle(entity, dt)
	end
end

function Game:draw()
	love.graphics.scale(SCALE)
	for _, entity in ipairs(self.entities) do
		drawSprite(entity)
	end
end

return Game
