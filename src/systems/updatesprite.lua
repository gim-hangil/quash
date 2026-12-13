local System = require('lib.knife.system')

---@type fun(entity: table, dt: number)
return System(
	{ 'sprite' },
	---@param sprite Sprite
	---@param dt number
	function (sprite, dt)
		sprite.timer = sprite.timer + dt
		if sprite.timer >= 1 / sprite.fps then
			sprite.timer = sprite.timer - 1 / sprite.fps
			sprite.currentQuad = sprite.currentQuad % #sprite.quads + 1
		end
	end
)
