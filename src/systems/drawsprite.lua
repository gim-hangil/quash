local System = require('lib.knife.system')

return System(
	{ 'image', 'position' },
	function (image, position)
		local x, y = position:unpack()
		local w, h = image:getDimensions()
		love.graphics.draw(image, math.floor(x - w / 2), math.floor(y - h / 2))
	end
)
