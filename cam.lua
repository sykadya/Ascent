camera = require 'libraries/camera'

function camload()
    -- CAMERA
    zoom = 3
    cam.scale = cam.scale * zoom
end

function camupdate()
    -- Camera
    cam:lookAt(player.x, player.y)

    local w = love.graphics.getWidth()
    local h = love.graphics.getHeight()

    if cam.x < w/2/cam.scale then
        cam.x = w/2/cam.scale
    end

    if cam.y < h/2/cam.scale then
        cam.y = h/2/cam.scale
    end


    local mapW = gameMap.width * gameMap.tilewidth
    local mapH = gameMap.height * gameMap.tileheight

    -- Right border
    if cam.x > (mapW - w/2/cam.scale) then
        cam.x = (mapW - w/2/cam.scale)
    end

    -- Bottom border
    if cam.y > (mapH - h/2/cam.scale) then
        cam.y = (mapH - h/2/cam.scale)
    end
end