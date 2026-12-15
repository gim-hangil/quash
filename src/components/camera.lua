local Vector = require('lib.vector')

local SCREEN_HALF_WIDTH = math.floor(WIDTH / 2)
local SCREEN_HALF_HEIGHT = math.floor(HEIGHT / 2)

---@class Camera
---@field target Entity
---@field offset Vector
local Camera = {}
Camera.__index = Camera

---@param target Entity
---@return Camera
function Camera:new(target)
	local instance = setmetatable({
		offset = Vector(0, 0),
		target = target,
	}, { __index = self })
	return instance
end

function Camera:update()
	local position = self.target.position
	local sprite = self.target.sprite

	local x = math.floor(position.x - sprite.size.x / 2)
	local y = math.floor(position.y - sprite.size.y / 2)
	local w_half = math.floor(sprite.size.x / 2)
	local h_half = math.floor(sprite.size.y / 2)

	self.offset = Vector(
		SCREEN_HALF_WIDTH - x - w_half,
		SCREEN_HALF_HEIGHT - y - h_half
	)
end

---@param callback fun()
function Camera:draw(callback)
	love.graphics.push()
	love.graphics.translate(self.offset.x, self.offset.y)
	callback()
	love.graphics.pop()
end

return Camera
