slime = Object.extend(Object)    
love.graphics.setDefaultFilter("nearest", "nearest")
anim8 =  require 'libraries/anim8'
slime.spriteSheet = love.graphics.newImage('sprites/slime1.png')

function slime:new(x, y, r, sens, placement, min, max)
    self.collider = world:newRectangleCollider(x, y, 20, 20)
    --self.collider = world:newRectangleCollider(130, 750, 20, 20)
    self.collider:setFixedRotation(true)
    self.collider:setType('kinematic')
    self.x = 200
    self.y = 700
    self.r = r
    self.speed = 60
    self.way = sens
    self.place = placement
    self.min = min
    self.max = max

    self.collider:setCollisionClass('slime')
    self.collider:setObject(self)
    
    self.grid = anim8.newGrid( 18, 18, slime.spriteSheet:getWidth(), slime.spriteSheet:getHeight())
    self.animations = {}
    self.animations.left = anim8.newAnimation( self.grid('1-5', 1), 0.3 )
    self.animations.right = anim8.newAnimation( self.grid('1-5', 2), 0.3 )
    self.dir = 1
    self.anim = self.animations.right
end

function slime:update(dt)
    local vx = 0
    local vy = 0
    -- Tell to go right

    self.x = self.collider:getX()
    self.y = self.collider:getY()

    -- Go right

    if self.way == 'horizontal' then
        if self.x >= self.max then
             self.dir = -1
        elseif self.x <= self.min then
             self.dir = 1
        end

        if  self.dir == 1 then
            if self.place == 'top' then
                self.anim = self.animations.right
            else
                self.anim = self.animations.left
            end
        elseif  self.dir == -1 then
            if self.place == 'top' then
                self.anim = self.animations.left
            else 
                self.anim = self.animations.right
            end
        end

        vx = self.speed *  self.dir
    else
        if self.y >= self.max then
             self.dir = -1
        elseif self.y <= self.min then
             self.dir = 1
        end

        if  self.dir == 1 then
            if self.place == 'right' then
                self.anim = self.animations.left 
            else self.anim = self.animations.right
            end
        elseif  self.dir == -1 then
            if self.place == 'right' then
                self.anim = self.animations.right 
            else self.anim = self.animations.left
            end
        end

        vy = self.speed * self.dir
    end
    

    self.collider:setLinearVelocity(vx, vy)

    self.anim:update(dt)
end

function slime:draw()
    self.anim:draw(slime.spriteSheet, self.x, self.y, self.r, 1.5, nil, 9, 9)
end

function slime:set(x, y, r, sens, placement, min, max)
    self.collider:setPosition(x,y)
    self.r = r
    self.way = sens
    self.place = placement
    self.min = min
    self.max = max
end