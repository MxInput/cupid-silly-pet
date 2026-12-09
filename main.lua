local Pet = require("pet")
local pet

function love.load()
  -- Runs once when the game starts.
  x, y = 400, 300

  pet = Pet.new()
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  local speed = 200
  if love.keyboard.isDown("left") then x = x - speed * dt end
  if love.keyboard.isDown("right") then x = x + speed * dt end
  if love.keyboard.isDown("up") then y = y - speed * dt end
  if love.keyboard.isDown("down") then y = y + speed * dt end
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  pet.draw()
  love.graphics.print("Mood: " .. tostring(pet.mood), 10, 10)
  love.graphics.print("Hunger: " .. tostring(pet.hunger), 10, 40)
  love.graphics.print("Health: " .. tostring(pet.health), 10, 70)
  love.graphics.print("Bladder: " .. tostring(pet.bath), 10, 100)
end

function love.keypressed(key)
  if key == "escape" then
    love.event.quit()
  end
end
