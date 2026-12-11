local Toilet = require("toilet")

local Pet = require("pet")
local pet

local camera = {x = 0, y = 0}
local mouse = {x = 0, y = 0}

local GRAVITY = 10
local ground = 300

local function setRandomSeed()
  math.randomseed(os.time())
end

function love.load()
  -- Runs once when the game starts.
  setRandomSeed()
  pet = Pet.new()
  pet:load()
end

function love.update(dt)
  -- Runs every frame. dt is the time since the last frame, in seconds.
  checkToiletPlacement(pet, camera.x, camera.y)

  pet:update(dt)
  mouse.x, mouse.y = love.mouse.getPosition( )

  local img_h, img_w = pet:getFrameSize()

  if (pet:isHeld()) then
    pet.x = -camera.x + love.mouse.getX() - img_w/2
    pet.y = -camera.y + love.mouse.getY() - img_h/2

    if (pet.y > ground) then
      pet.y = ground
    end
  elseif (pet.y < ground and not pet:onObject()) then
    pet.y = pet.y + GRAVITY

    if (pet.y > ground) then
      pet:ground()
      pet.y = ground
    end
  end

  if (mouse.x <= 100) then
    camera.x = camera.x + 4
  elseif (mouse.x >= 700) then
    camera.x = camera.x - 4
  end
end

function love.draw()
  -- Runs every frame after update. Draw everything here.
  love.graphics.translate(camera.x, camera.y)

  drawToilet(0,-40)
  pet:draw()
  love.graphics.print("Mood: " .. tostring(pet.mood), -camera.x + 10, 10)
  love.graphics.print("Hunger: " .. tostring(pet.hunger), -camera.x + 10, 40)
  love.graphics.print("Health: " .. tostring(pet.health), -camera.x + 10, 70)
  love.graphics.print("Bladder: " .. tostring(pet.bath), -camera.x + 10, 100)

  love.graphics.setBackgroundColor( 0.686, 0.871, 0.949, 1 )
end

function love.mousereleased(x, y, button, istouch, presses)
  if button == 1 then
    pet:mouseReleased()
    if (pet.y >= ground) then
      pet:ground()
    end
  end
end

function love.mousepressed(mx, my, mbutton)
  if mbutton == 1 then
    pet:mouseConnected(mx, my, camera.x, camera.y)
    clicked_toilet(mx, my, camera.x, camera.y)
  end
end

