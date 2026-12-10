function soundload()
sounds = {}
    sounds.levels = love.audio.newSource('audio/levels.wav', 'stream')
    sounds.heartloss = love.audio.newSource('audio/heartloss.wav', 'static')
    sounds.walls = love.audio.newSource('audio/wallhit.wav', 'static')

    sounds.loss = love.audio.newSource('audio/loss.wav', 'static')
    sounds.win = love.audio.newSource('audio/win.wav', 'static')

    sounds.menu = love.audio.newSource('audio/menu.wav', 'static')
end
function soundupdate()
            
    if love.keyboard.isDown('h') then
            sounds.heartloss:play()
    end
    if gamestate == 'menu' then
        sounds.levels:stop()
        sounds.win:play()
        if love.keyboard.isDown('down') then
            sounds.menu:play()
        elseif love.keyboard.isDown('up') then
            sounds.menu:play()
        end
    elseif gamestate == 'play' then
        sounds.levels:play()
        if player.collider:enter('wall') then
            sounds.walls:play()
        end
    elseif gamestate == 'lose' then
        sounds.levels:stop()
        sounds.loss:play()
    end
end