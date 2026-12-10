anim8 =  require 'libraries/anim8'
camera = require 'libraries/camera'
Object =  require 'libraries/classic'
sti = require 'libraries/sti'
wf = require 'libraries/windfield'
love.graphics.setDefaultFilter("nearest", "nearest")
require 'gamestates/lose'
require 'gamestates/menu'
require 'gamestates/play'
require 'cam'
require 'map'
require 'objects/player'
require 'objects/slime'
require 'objects/light'
require 'sounds'
Timer = require 'libraries/timer'

function love.load()
    cam = camera()
    camload()
    world = wf.newWorld(0, 9000)
    
    soundload()

    world:addCollisionClass("lava")
    world:addCollisionClass("player")
    world:addCollisionClass("slime")
    world:addCollisionClass("light")
    world:addCollisionClass("wall")
    
    mapload()
    playload()
    
    gamestate = 'menu'
    level = 0

    menuload()
    heart = love.graphics.newImage('sprites/heart2.png') 
end

function love.update(dt)
    Timer.update(dt)
    
    if love.keyboard.isDown("escape") then
        love.event.quit()
    end

    if gamestate == 'menu' then
        menuupdate()
    end

    if gamestate== 'play' then
        playupdate(dt)
    end

    if gamestate == 'lose' then
        loseupdate()
    end
    
    soundupdate()
end

function love.draw()
    if gamestate == 'play' then
        playdraw()
    end

    if gamestate == 'lose' then
        losedraw()
    end

    if gamestate == 'menu' then
        menudraw()   
    end
    -- For debugging
    -- world:draw()
end