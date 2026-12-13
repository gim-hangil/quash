local Base = require('lib.knife.base')
local Vector = require('lib.hump.vector')

---@class Sprite: Base
---@field position Vector
---@field image love.Image
---@overload fun(filename: string, x: number, y: number): Sprite
local Sprite = Base:extend({
	position = Vector(),
	image = nil,
})

function Sprite:constructor(filename, x, y)
	self.position = Vector(x, y)
	self.image = love.graphics.newImage(filename)
end

return Sprite
