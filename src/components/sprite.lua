local Vector = require('lib.vector')

---@class Sprite
---@field image love.Image
---@field size Vector
---@field fps number
---@field quads love.Quad[]
---@field currentQuad integer
---@field timer number
---@overload fun(filename: string, w: integer?, h: integer?, fps: number?): Sprite
local Sprite = {}
Sprite.__index = Sprite

---@param filename string
---@param w integer?
---@param h integer?
---@param fps number?
---@return Sprite
function Sprite:new(filename, w, h, fps)
	local image = love.graphics.newImage(filename)
	local instance = setmetatable({
		image = image,
		size = Vector(w or image:getWidth(), h or image:getHeight()),
		fps = fps or 1,
		quads = {},
	}, { __index = self })
	for y = 0, instance.image:getHeight() - 1, instance.size.y do
		for x = 0, instance.image:getWidth() - 1, instance.size.x do
			table.insert(instance.quads, love.graphics.newQuad(x, y, instance.size.x, instance.size.y, instance.image:getDimensions()))
		end
	end
	instance.currentQuad = 1
	instance.timer = 0
	return instance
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
	local cx, cy = math.floor(x - self.size.x / 2), math.floor(y - self.size.y / 2)
	love.graphics.draw(self.image, self.quads[frame or self.currentQuad], cx, cy)
end

return Sprite
