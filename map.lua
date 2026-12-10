camera = require 'libraries/camera'
sti = require 'libraries/sti'

function mapload(x)
gameMap = sti('maps/Level1.lua')
if x == 1 then 
    gameMap = sti('maps/Level1.lua')
elseif x == 2 then 
    gameMap = sti('maps/Level2.lua')
elseif x == 3 then 
    gameMap = sti('maps/Level3.lua')
elseif x == 4 then 
    gameMap = sti('maps/Level4.lua')
elseif x == 5 then 
    gameMap = sti('maps/Level5.lua')  
end
background = love.graphics.newImage("sprites/lv1bg.png")

    -- MAP
    -- Walls
walls = {}
    if gameMap.layers["walls"] then
        for i, obj in pairs(gameMap.layers["walls"].objects) do 
            local wall = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            wall:setType('static')
            wall:setCollisionClass('wall')
            wall:setObject(wall)
            table.insert(walls, wall)
        end
    end

-- Lava
    kill = {}
    if gameMap.layers["kill"] then
        for i, obj in pairs(gameMap.layers["kill"].objects) do 
            local lavawall = world:newRectangleCollider(obj.x, obj.y, obj.width, obj.height)
            lavawall:setType('static')
            lavawall:setCollisionClass('lava')
            lavawall:setObject(lava)
            table.insert(kill, lavawall)
        end
    end
end
    
function mapdraw()
    love.graphics.draw(background, 0, 0)
    gameMap:drawLayer(gameMap.layers["bricks"])
    gameMap:drawLayer(gameMap.layers["lava"])
end

function destroymap()
    if walls then
        for i, wall in ipairs(walls) do
            wall:destroy()
        end
        walls = {}
    end

    if kill then
        for i, lavawall in ipairs(kill) do
            lavawall:destroy()
        end
        kill = {}
    end

    gameMap = nil
end