Timer = require 'libraries/timer'

function loseupdate()
    icon = love.graphics.newImage('sprites/icon.png')
    if love.keyboard.isDown("return") then
         if gamestate == 'lose' then
            gamestate = 'menu'

            menuFrozen = true
            Timer.after(1, function()
                menuFrozen = false
            end)
        end
    end
end

function losedraw()
    love.graphics.draw(icon, 200, 200, 0, 10)
    love.graphics.print("You lost!", 600, 300, 0, 10)
    love.graphics.print("Press enter to try again!", 300, 600, 0, 4)
end
