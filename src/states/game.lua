local Base = require('lib.knife.base')
local Ball = require('src.entities.ball')
local Paddle = require('src.entities.paddle')

---@class Game: Base
---@field entities Entity[]
local Game = Base:extend()

function Game:constructor()
	self.entities = {
		Ball(32, 32),
		Paddle(32, 60),
	}
end

function Game:update(dt)
	for _, entity in ipairs(self.entities) do
		entity:update(dt)
	end
end

function Game:draw()
	love.graphics.scale(SCALE)
	love.graphics.clear(25 / 255, 61 / 255, 63 / 255)
	for _, entity in ipairs(self.entities) do
		entity:draw()
	end
end

return Game
