local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.vector')

---@class Ball: Entity
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
---@field trail_sprite Sprite
---@field trail_position Vector[]
---@field trail_timer number
local Ball = Entity:new()

---@param x number
---@param y number
---@return Ball
function Ball:new(x, y)
	local instance = setmetatable({
		sprite = Sprite:new('assets/ball.png', 5, 5, 16),
		position = Vector(x, y),
		trail_sprite = Sprite:new('assets/ball-trail.png', 5, 5),
		trail_position = {},
		trail_timer = 0,
		velocity = Vector(0, 32),
	}, { __index = self })
	return instance
end

---@param dt number
function Ball:update(dt)
	self.trail_timer = self.trail_timer + dt
	if self.trail_timer >= 0.03 then
		table.insert(self.trail_position, 1, self.position:clone())
		self.trail_timer = 0
	end
	if #self.trail_position > 5 then
		table.remove(self.trail_position, #self.trail_position)
	end
	self.sprite:update(dt)
	self.position = self.position + self.velocity * dt
end

function Ball:draw()
	for i = 1, #self.trail_position do
		self.trail_sprite:draw(self.trail_position[i], i)
	end
	self.sprite:draw(self.position)
end

return Ball
