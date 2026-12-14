local Entity = require('src.entities.entity')
local Sprite = require('src.components.sprite')
local Vector = require('lib.hump.vector')

---@class Ball: Entity
---@field sprite Sprite
---@field position Vector
---@field velocity Vector
---@field trajectory Vector[]
---@field trajectory_image love.Image[]
---@field trajectoryTimer number
local Ball = Entity:extend()

---@param x number
---@param y number
function Ball:constructor(x, y)
	self.sprite = Sprite('assets/ball.png', 5, 5, 16)
	self.position = Vector(x, y)
	self.trajectory = {}
	self.trajectory_image = {}
	for i = 1, 5 do
		table.insert(self.trajectory_image, love.graphics.newImage('assets/ball-trajectory-' .. i .. '.png'))	
	end
	self.velocity = Vector.randomDirection(32)
	self.trajectoryTimer = 0
end

---@param dt number
function Ball:update(dt)
	self.trajectoryTimer = self.trajectoryTimer + dt
	if self.trajectoryTimer >= 0.03 then
		table.insert(self.trajectory, 1, self.position:clone())
		self.trajectoryTimer = 0
	end
	if #self.trajectory > 5 then
		table.remove(self.trajectory, #self.trajectory)
	end
	self.sprite:update(dt)
	self.position = self.position + self.velocity * dt
end

function Ball:draw()
	for i = 1, #self.trajectory do
		local image = self.trajectory_image[i]
		local x, y = self.trajectory[i].x, self.trajectory[i].y
		local w, h = image:getDimensions()
		love.graphics.draw(image, math.floor(x - w / 2), math.floor(y - h / 2))
	end
	self.sprite:draw(self.position)
end

return Ball
