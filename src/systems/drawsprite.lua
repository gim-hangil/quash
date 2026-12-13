local System = require('lib.knife.system')

---@type fun(entity: table)
return System(
	{ 'sprite', 'position' },
	---@param sprite Sprite
	---@param position Vector
	function (sprite, position)
		local x, y = position:unpack()
		local w, h = sprite.w, sprite.h
		local cx, cy = math.floor(x - w / 2), math.floor(y - h / 2)
		love.graphics.draw(sprite.image, sprite.quads[sprite.currentQuad], cx, cy)
		print('draw sprite at ' .. cx .. ', ' .. cy)
	end
)
