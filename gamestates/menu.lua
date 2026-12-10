require 'map'

menuFrozen = false

function menuload()
    setcolliders()
    playheart = {}  
    playheart.x = 504.5
    playheart.y = collider1:getY()
    playheart.sprite = love.graphics.newImage('sprites/heart2.png')
    

end

function menuupdate()
    if menuFrozen then
        return
    end
    love.keyreleased(key)
end

function menudraw()
    titledraws()
    love.graphics.draw(playheart.sprite, playheart.x, playheart.y - 18, 0, 2)
end

function love.keyreleased(key)
    if menuFrozen then
        return
    end
    if key == "up" and playheart.y == collider6:getY() then
        playheart.y = collider5:getY()
    elseif key == "up" and playheart.y == collider5:getY() then
        playheart.y = collider4:getY()
    elseif key == "up" and playheart.y == collider4:getY() then
        playheart.y = collider3:getY()
    elseif key == "up" and playheart.y == collider3:getY() then
        playheart.y = collider2:getY()
    elseif key == "up" and playheart.y == collider2:getY() then
        playheart.y = collider1:getY()
    end
    
    if key =='down' and playheart.y == collider1:getY() then
        playheart.y = collider2:getY()
    elseif key =='down' and playheart.y == collider2:getY() then
        playheart.y = collider3:getY()
    elseif key =='down' and playheart.y == collider3:getY() then
        playheart.y = collider4:getY()
    elseif key =='down' and playheart.y == collider4:getY() then
        playheart.y = collider5:getY()
    elseif key =='down' and playheart.y == collider5:getY() then
        playheart.y = collider6:getY()
    end

    if key =='return' and playheart.y == collider1:getY() then
        level = 1
        leveldestroy()
        mapload(1)
        player:resetPosition(70, 750)
        level1reload()
        gamestate = 'play'
    elseif key =='return' and playheart.y == collider2:getY() then
        level = 2
        leveldestroy()
        mapload(2)
        player:resetPosition(315, 797)
        level2load()
        gamestate = 'play'
    elseif key =='return' and playheart.y == collider3:getY() then
        level = 3
        leveldestroy()
        mapload(3)
        player:resetPosition(88, 720)
        level3load()
        gamestate = 'play'
    elseif key =='return' and playheart.y == collider4:getY() then
        level = 4
        leveldestroy()
        mapload(4)
        player:resetPosition(137, 755)
        level4load()
        gamestate = 'play'
    elseif key =='return' and playheart.y == collider5:getY() then
        level = 5
        leveldestroy()
        mapload(5)
        player:resetPosition(30, 760)
        level5load()
        gamestate = 'play'
    end

    if key == 'return' and playheart.y == collider6:getY() then 
        love.event.quit()
    end
end

function titledraws()
    love.graphics.print("Level 1", 550, 300, 0, 2)
    love.graphics.print("Level 2", 550, 350, 0, 2)
    love.graphics.print("Level 3", 550, 400, 0, 2)
    love.graphics.print("Level 4", 550, 450, 0, 2)
    love.graphics.print("Level 5", 550, 500, 0, 2)
    love.graphics.print("Quit", 550, 550, 0, 2)
end

function setcolliders()
    collider1 = world:newRectangleCollider(500, 295, 40, 40)
    collider1:setFixedRotation(true)
    collider1:setType('static') 

    collider2 = world:newRectangleCollider(500, 345, 40, 40)
    collider2:setFixedRotation(true)
    collider2:setType('static')

    collider3 = world:newRectangleCollider(500, 395, 40, 40)
    collider3:setFixedRotation(true)
    collider3:setType('static') 

    collider4 = world:newRectangleCollider(500, 445, 40, 40)
    collider4:setFixedRotation(true)
    collider4:setType('static')

    collider5 = world:newRectangleCollider(500, 495, 40, 40)
    collider5:setFixedRotation(true)
    collider5:setType('static')

    collider6 = world:newRectangleCollider(500, 545, 40, 40)
    collider6:setFixedRotation(true)
    collider6:setType('static')
end