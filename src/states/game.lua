local Base = require('lib.knife.base')
local Vector = require('lib.hump.vector')
local Camera = require('src.components.camera')
local Sprite = require('src.components.sprite')
local Ball = require('src.entities.ball')
local Paddle = require('src.entities.paddle')

---@class Game: Base
---@field entities Entity[]
---@field camera Camera
---@field bg_pattern Sprite
local Game = Base:extend()

function Game:constructor()
	local ball = Ball(0, 0)
	local paddle = Paddle(0, HEIGHT - 5, ball)
	self.bg_pattern = Sprite('assets/pattern.png')
	self.entities = {
		ball,
		paddle,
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
	self.camera:draw(function()
		for x = -WIDTH * 2, WIDTH * 2, 32 do
			for y = -HEIGHT * 2, HEIGHT * 2, 32 do
				self.bg_pattern:draw(Vector(x, y))
			end
		end
		for _, entity in ipairs(self.entities) do
			entity:draw()
		end
	end)
end

return Game
