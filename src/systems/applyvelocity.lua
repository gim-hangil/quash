local System = require('lib.knife.system')

---@type fun(entity: table, dt: number)
return System(
	{ '=position', 'velocity' },
	function (position, velocity, dt)
		return position + velocity * dt
	end
)
