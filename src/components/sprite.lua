local Base = require('lib.knife.base')

---@class Sprite: Base
---@field image love.Image
---@field w integer
---@field h integer
---@field fps number
---@field quads love.Quad[]
---@field currentQuad integer
---@field timer number
---@overload fun(filename: string, w: integer?, h: integer?, fps: number?): Sprite
local Sprite = Base:extend()

---@param filename string
---@param w integer?
---@param h integer?
---@param fps number?
function Sprite:constructor(filename, w, h, fps)
	self.image = love.graphics.newImage(filename)
	self.w = w or self.image:getWidth()
	self.h = h or self.image:getHeight()
	self.fps = fps or 1
	self.quads = {}
	for y = 0, self.image:getHeight() - 1, self.h do
		for x = 0, self.image:getWidth() - 1, self.w do
			table.insert(self.quads, love.graphics.newQuad(x, y, self.w, self.h, self.image:getDimensions()))
		end
	end
	self.currentQuad = 1
	self.timer = 0
end

---@param dt number
function Sprite:update(dt)
	self.timer = self.timer + dt
	if self.timer >= 1 / self.fps then
		self.timer = self.timer - 1 / self.fps
		self.currentQuad = self.currentQuad % #self.quads + 1
	end
end

---@param position Vector
---@param frame integer?
function Sprite:draw(position, frame)
	local x, y = position:unpack()
	local cx, cy = math.floor(x - self.w / 2), math.floor(y - self.h / 2)
	love.graphics.draw(self.image, self.quads[frame or self.currentQuad], cx, cy)
end

return Sprite
