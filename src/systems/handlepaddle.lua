local System = require('lib.knife.system')
local Vector = require('lib.hump.vector')

---@type fun(entity: table, dt: number)
return System(
	{ '=velocity', '-isPaddle' },
	---@param velocity Vector
	---@param dt number
	---@return Vector
	function (velocity, dt)
		if love.keyboard.isDown('left') then
			local v = velocity - Vector(dt, 0) * 192  ---@type Vector
			return v:trimmed(48)
		elseif love.keyboard.isDown('right') then
			local v = velocity + Vector(dt, 0) * 192  ---@type Vector
			return v:trimmed(48)
		else
			return velocity:trimmed(velocity:len() - dt * 128)
		end
	end
)
