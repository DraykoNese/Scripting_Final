

--game is space invaders-inspired
--Player must pilot a ship and shoot aliens to win
--if the player takes too much damage from aliens, they lose


--Set up player 
local player = {}

function love.load()
    PlayerShip = love.graphics.newImage("playerShip1_green.png")
    player.speed = 300
    player.x = (love.graphics.getWidth() - PlayerShip:getWidth()) / 2
    player.y = love.graphics.getHeight() - PlayerShip:getHeight() - 30
end
--MOVE THE PLAYER
function love.update(dt)
    local direction = 0
    --PLayer moves left with the left arrow key
    if love.keyboard.isDown("left") then
        direction = direction - 1
    end
    --player moves right with the right arrow key
    if love.keyboard.isDown("right") then
        direction = direction + 1
    end
    --Make sure the player doesn't go off the screen
    local maxX = love.graphics.getWidth() - PlayerShip:getWidth()
    player.x = math.max(0, math.min(maxX, player.x + direction * player.speed * dt))
end

function love.draw()
    love.graphics.draw(PlayerShip, player.x, player.y)
end































