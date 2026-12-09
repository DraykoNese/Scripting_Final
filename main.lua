

--game is space rush
--Player must pilot a ship and avoid asteroids for as long as possible
--if the player takes too much damage from asteroids, they lose
--Score will be based on how long the player survives

--Set up player 
local player = {}
--Set up asteroids
local asteroids = {}
local asteroidSpeed = 120
local asteroidSpawnInterval = 1.5
local asteroidSpawnTimer = 0
-----LOAD THE THINGS
function love.load()
    PlayerShip = love.graphics.newImage("playerShip1_green.png")
    Asteroid = love.graphics.newImage("Asteroid Huge.png")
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
    --Spawn asteroids
    asteroidSpawnTimer = asteroidSpawnTimer - dt
    if asteroidSpawnTimer <= 0 then
        table.insert(asteroids, {
            x = love.math.random(0, math.max(0, love.graphics.getWidth() - Asteroid:getWidth())),
            y = 0
        })
        asteroidSpawnTimer = asteroidSpawnInterval
    end
    --Have asteroids move down the screen and remove them if they go off the bottom
    for i = #asteroids, 1, -1 do
        asteroids[i].y = asteroids[i].y + asteroidSpeed * dt
        if asteroids[i].y > love.graphics.getHeight() then
            table.remove(asteroids, i)
        end
    end
end
----DRAW THINGS
function love.draw()
    love.graphics.draw(PlayerShip, player.x, player.y)
    for _, asteroid in ipairs(asteroids) do
        love.graphics.draw(Asteroid, asteroid.x, asteroid.y)
    end
end































