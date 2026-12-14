local Base = require('lib.knife.base')
local Vector = require('lib.hump.vector')

local SCREEN_HALF_WIDTH = math.floor(WIDTH / 2)
local SCREEN_HALF_HEIGHT = math.floor(HEIGHT / 2)

---@class Camera: Base
---@field target Entity
---@field offset Vector
local Camera = Base:extend()

---@param target Entity
function Camera:constructor(target)
	self.offset = Vector(0, 0)
	self.target = target
end

function Camera:update()
	local position = self.target.position
	local sprite = self.target.sprite

	local x = math.floor(position.x - sprite.w / 2)
	local y = math.floor(position.y - sprite.h / 2)
	local w_half = math.floor(sprite.w / 2)
	local h_half = math.floor(sprite.h / 2)

	self.offset = Vector(
		SCREEN_HALF_WIDTH - x - w_half,
		SCREEN_HALF_HEIGHT - y - h_half
	)
end

---@param entities Entity[]
function Camera:draw(entities)
	love.graphics.push()
	love.graphics.translate(self.offset.x, self.offset.y)
	for _, entity in ipairs(entities) do
		entity:draw()
	end
	love.graphics.pop()
end

return Camera
