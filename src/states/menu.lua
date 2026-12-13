local Base = require('lib.knife.base')
local Sprite = require('src.components.sprite')
local drawSprite = require('src.systems.drawsprite')
local applyVelocity = require('src.systems.applyvelocity')

---@class Menu: Base
---@field entities Base[]
local Menu = Base:extend({
	entities = {
		Sprite('assets/menu_bg.png', WIDTH / 2, HEIGHT / 2),
	},
})

function Menu:draw()
	love.graphics.scale(SCALE)
	for _, e in ipairs(self.entities) do
		drawSprite(e)
	end
end

function Menu:update(dt)
	for _, e in ipairs(self.entities) do
		applyVelocity(e, dt)
	end
end

return Menu
