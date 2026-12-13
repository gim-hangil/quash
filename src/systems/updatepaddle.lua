local System = require('lib.knife.system')

---@type fun(entity: table, dt: number)
return System(
	{ '=position', 'velocity', '-isPaddle' },
	---@param position Vector
	---@param velocity Vector
	---@param dt number
	---@return Vector
	function (position, velocity, dt)
		return position + dt * velocity
	end
)
