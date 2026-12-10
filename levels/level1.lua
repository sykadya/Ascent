Object =  require 'libraries/classic'

function level1load()
    slime1 = slime(130, 172, 0, 'horizontal', 'top', 150, 270)
    slime2 = slime(397, 125, -1.5708, 'vertical', 'right', 125, 366)
    slime3 = slime(220, 351, 1.5708, 'vertical', 'left', 340, 650)
    player = player(70, 750)
    light = light(80, 120)
end

function level1reload()
    light:set(80, 120)
    slime1:set(150, 180, 0, 'horizontal', 'top', 150, 270)
    slime2:set(404, 125, -1.5708, 'vertical', 'right', 125, 366)
    slime3:set(240, 351, 1.5708, 'vertical', 'left', 340, 650)
end

function level1update(dt)
    light:set(80, 120)
end