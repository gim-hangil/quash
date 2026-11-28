local System = require('lib.knife.system')

return System(
	{ '=position', 'velocity' },
	function (position, velocity, dt)
		return position + velocity * dt
	end
)
