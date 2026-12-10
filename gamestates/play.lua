require 'levels/level1'
require 'levels/level2'
require 'levels/level3'
require 'levels/level4'
require 'levels/level5'
require 'map'

function playload()
level1load()
level2load()
level3load()
level4load()
level5load()
end

function playupdate(dt)
    world:update(dt)
    player:update(dt) 
    light:update(dt)
    camupdate()    
    if level == 1 then
        level1update(dt)
    end
    slime1:update(dt)
    slime2:update(dt)
    slime3:update(dt)
end

function playdraw()
    
    cam:attach()
        mapdraw()
        -- world:draw()
        player:draw()
        light:draw()
        slime1:draw()
        slime2:draw()
        slime3:draw()
    cam:detach()

    -- HUD
    love.graphics.print("Level " .. level, 50, 30, 0, 1.5)
    for i= 1, player.lives do
        love.graphics.draw(heart, 50 * i, 70, 0, 2)
    end
end

function leveldestroy()
    destroymap()
end