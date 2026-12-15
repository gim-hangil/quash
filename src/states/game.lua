local Vector = require('lib.vector')
local Camera = require('src.components.camera')
local Sprite = require('src.components.sprite')
local Ball = require('src.entities.ball')
local Paddle = require('src.entities.paddle')

---@class Game
---@field entities Entity[]
---@field camera Camera
---@field bg_pattern Sprite
local Game = {}
Game.__index = Game

function Game:new()
	local ball = Ball:new(0, 0)
	local paddle = Paddle:new(0, HEIGHT - 5, ball)
	local instance = setmetatable({
		entities = {
			ball,
			paddle,
		},
		camera = Camera:new(ball),
		bg_pattern = Sprite:new('assets/pattern.png'),
	}, self)
	return instance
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
