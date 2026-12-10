player = Object.extend(Object)

anim8 =  require 'libraries/anim8'

function player:new(x, y)
    -- self.collider = world:newBSGRectangleCollider(70, 750, 20, 48, 14)
    startX = x
    startY = y
    player.collider = world:newBSGRectangleCollider(x, y, 20, 48, 14)
    player.collider:setCollisionClass('player')
    player.collider:setObject(player)
    player.collider:setFixedRotation(true)
    player.collider:setObject(player)
    player.x = 200
    player.y = 700
    player.speed = 225
    player.spriteSheet = love.graphics.newImage('sprites/imp_spritesheet.png')
    player.grid = anim8.newGrid( 32, 32, player.spriteSheet:getWidth(), player.spriteSheet:getHeight())
    player.lives = 3
    player.isInvincible = false

    player.animations = {}
    player.animations.right = anim8.newAnimation( player.grid('1-4', 1), 0.2 )
    player.animations.left = anim8.newAnimation( player.grid('1-4', 2), 0.2 )

    player.anim = player.animations.right
end

function player:update(dt)
    local isMoving = false

    local vx = 0
    local vy = 0

    player.x = player.collider:getX()
    player.y = player.collider:getY()
    
    if love.keyboard.isDown("right") then
        vx = player.speed * 0.65
        player.anim = player.animations.right
        isMoving = true
    end

    if love.keyboard.isDown("left") then
        vx = player.speed * -0.65
        player.anim = player.animations.left
        isMoving = true
    end

    if love.keyboard.isDown("up") then
        vy = player.speed * -1.25
        player.anim:gotoFrame(1)
        isMoving = true
    end 

    player.collider:setLinearVelocity(vx, vy)


    if isMoving == false then
        player.anim:gotoFrame(2)
    end

    --  Add death invicibility timer
    if player.isInvincible == false then
        if player.collider:enter('slime') then
            sounds.heartloss:play()
            player.lives = player.lives - 1
            player.isInvincible = true
            Timer.after(1, function() player.isInvincible = false end)
        end

        if player.collider:enter('lava') then
            sounds.heartloss:play()
            player.lives = player.lives - 1
            player.isInvincible = true
            Timer.after(1, function() player.isInvincible = false end)
        end
    end

    if player.collider:enter('light') then
        player.lives = 3
        gamestate = 'menu'
    end

    -- if touches lava
    if player.lives == 0 then
        gamestate = 'lose'
    end

    player.anim:update(dt)
end

function player.draw()
    player.anim:draw(player.spriteSheet, player.x, player.y, nil, 1.5, nil, 16, 16)
end

function player:resetPosition(x, y)
    player.lives = 3
    player.collider:setPosition(x, y)
 end