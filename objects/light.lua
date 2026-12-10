light = Object.extend(Object)
love.graphics.setDefaultFilter("nearest", "nearest")
anim8 = require 'libraries/anim8'
light.spriteSheet = love.graphics.newImage('sprites/finish.png')

function light:new(x, y)
    self.collider = world:newRectangleCollider(x, y, 20, 20)
    self.collider:setFixedRotation(true)
    self.collider:setType('static')
    self.x = x
    self.y = y
    self.collider:setCollisionClass('light')
    self.collider:setObject(self)

    self.grid = anim8.newGrid( 32, 32, self.spriteSheet:getWidth(), self.spriteSheet:getHeight())
    self.anim = anim8.newAnimation( self.grid('1-4', 1), 0.3 )
end

function light:update(dt)
    self.x = self.collider:getX()
    self.y = self.collider:getY()
    light.anim:update(dt)
end

function light.draw()
    light.anim:draw(light.spriteSheet, light.x, light.y, nil, 1.5, nil, 32, 32)
end

function light:set(x, y)
    self.collider:setPosition(x, y)
    self.x = x
    self.y = y
 end