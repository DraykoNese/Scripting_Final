

--game is space rush
--Player must pilot a ship and avoid asteroids for as long as possible
--if the player takes too much damage from asteroids, they lose
--Score will be based on how long the player survives

--Set up player 
local player = {}
local lives = 3
local invulnerableTimer = 0
local gameOver = false
local survivalTime = 0
--Set up asteroids
local asteroids = {}
local asteroidSpeed = 120
local asteroidSpawnInterval = 1.5
local asteroidSpawnTimer = 0
-----LOAD THE THINGS
function love.load()
    PlayerShip = love.graphics.newImage("playerShip1_green.png")
    Asteroid = love.graphics.newImage("Asteroid Huge.png")
    
    --Set up the life system
    --Each run gives the player 3 lives
    lives = 3
    gameOver = false
    --Every time the player is hit, they will be invulnerable for 2 seconds
    invulnerableTimer = 0
    survivalTime = 0
    player.speed = 300
    player.x = (love.graphics.getWidth() - PlayerShip:getWidth()) / 2
    player.y = love.graphics.getHeight() - PlayerShip:getHeight() - 30
end
--Collision for when the player is hit by an asteroid
local function asteroidHitsPlayer(asteroid, previousY)
    local overlapsHorizontally = player.x < asteroid.x + Asteroid:getWidth()
        and asteroid.x < player.x + PlayerShip:getWidth()
    local crossedVertically = previousY < player.y + PlayerShip:getHeight()
        and asteroid.y + Asteroid:getHeight() > player.y

    return overlapsHorizontally and crossedVertically
end
--Reset the player when they lose a life
local function resetPlayer()
    player.x = (love.graphics.getWidth() - PlayerShip:getWidth()) / 2
    player.y = love.graphics.getHeight() - PlayerShip:getHeight() - 30
    invulnerableTimer = 2
end

local function loseLife()
    lives = lives - 1
    --If the player loses all their lives, the game is over
    if lives <= 0 then
        lives = 0
        gameOver = true
        return
    end

    resetPlayer()
end
--Reset the game when the player presses R after a game over
local function resetGame()
    lives = 3
    gameOver = false
    invulnerableTimer = 0
    survivalTime = 0
    asteroidSpawnTimer = 0
    asteroids = {}
    resetPlayer()
end

--MOVE THE PLAYER
function love.update(dt)
    if gameOver then
        if love.keyboard.isDown("r") then
            resetGame()
        end
        return
    end

    survivalTime = survivalTime + dt
    invulnerableTimer = math.max(0, invulnerableTimer - dt)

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
        local previousY = asteroids[i].y
        asteroids[i].y = asteroids[i].y + asteroidSpeed * dt
        --When the player is hit by an asteroid, they lose a life and the asteroid is removed
        if invulnerableTimer <= 0
            and asteroidHitsPlayer(asteroids[i], previousY) then
            table.remove(asteroids, i)
            loseLife()
            break
        elseif asteroids[i].y > love.graphics.getHeight() then
            table.remove(asteroids, i)
        end
    end
end
----DRAW THINGS
function love.draw()
    if not gameOver and (invulnerableTimer <= 0 or math.floor(invulnerableTimer * 10) % 2 == 0) then
        love.graphics.draw(PlayerShip, player.x, player.y)
    end

    for _, asteroid in ipairs(asteroids) do
        love.graphics.draw(Asteroid, asteroid.x, asteroid.y)
    end

    love.graphics.print("Lives: " .. lives, 10, 10)
    love.graphics.printf("Score: " .. math.floor(survivalTime), 0, 10,
        love.graphics.getWidth() - 10, "right")
    
    --LOAD GAMEOVER
    --If player loses all their lives, display GAME OVER
    --Give the player the option to restart by pressing R
    if gameOver then
        love.graphics.printf("Game Over\nPress R to restart", 0, love.graphics.getHeight() / 2 - 20,
            love.graphics.getWidth(), "center")
    end
end































