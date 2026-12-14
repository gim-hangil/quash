local Base = require('lib.knife.base')
local Camera = require('src.components.camera')
local Ball = require('src.entities.ball')
local Paddle = require('src.entities.paddle')

---@class Game: Base
---@field entities Entity[]
---@field camera Camera
local Game = Base:extend()

function Game:constructor()
	local ball = Ball(0, -32)
	self.entities = {
		ball,
		Paddle(0, -64),
	}
	self.camera = Camera(ball)
end

function Game:update(dt)
	for _, entity in ipairs(self.entities) do
		entity:update(dt)
	end
	self.camera:update()
end

function Game:draw()
	love.graphics.scale(SCALE)
	love.graphics.clear(25 / 255, 61 / 255, 63 / 255)
	self.camera:draw(self.entities)
end

return Game
