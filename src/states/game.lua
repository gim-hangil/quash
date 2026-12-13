local Base = require('lib.knife.base')
local Ball = require('src.entities.ball')
local drawSprite = require('src.systems.drawsprite')
local updateSprite = require('src.systems.updatesprite')

---@class Game: Base
---@field entities table[]
local Game = Base:extend({
	entities = {
		Ball(32, 32),
	},
})

function Game:update(dt)
	for _, entity in ipairs(self.entities) do
		updateSprite(entity, dt)
	end
end

function Game:draw()
	love.graphics.scale(SCALE)
	for _, entity in ipairs(self.entities) do
		drawSprite(entity)
	end
end

return Game
