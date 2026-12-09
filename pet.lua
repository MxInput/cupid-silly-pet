local Pet = {}
Pet.__index = Pet

local img = love.graphics.newImage("sprites/pet.png")

local POTTY_DEC = -0.0005
local HEALTH_DEC = -0.0005
local HUNGER_DEC = -0.0005
local PLAY_DEC = -0.0005

local actions = {STAND = 0, WALK_LEFT = 1, WALK_RIGHT = 2}
local current_action = actions.STAND

function Pet.new()
  return setmetatable({
      x = 60,
      y = 200,
      mood = 100,
      hunger = 100,
      health = 100,
      bath = 100
  }, Pet)
end

local function chooseAction()
  print(current_action)
end

function Pet:draw()
  chooseAction()
  love.graphics.draw(img, self.x, self.y, scaleX, scaleY)
end

function Pet:feed(amt)
  self.hunger = self.hunger + amt

  if (self.hunger > 100) then
    self.hunger = 100
  elseif (self.hunger < 0) then
    self.hunger = 0
  end
end

function Pet:play(amt)
  self.mood = self.mood + amt

  if (self.mood > 100) then
    self.mood = 100
  elseif (self.mood < 0) then
    self.mood = 0
  end
end

function Pet:potty(amt)
  self.bath = self.bath + amt

  if (self.bath > 100) then
    self.bath = 100
  elseif (self.bath < 0) then
    self.bath = 0
  end
end

function Pet:heal(amt)
  self.health = self.health + amt

  if (self.health > 100) then
    self.health = 100
  elseif (self.health < 0) then
    self.health = 0
  end
end

function Pet:update()
  self:feed(HUNGER_DEC)
  self:play(PLAY_DEC)
  self:heal(HEALTH_DEC)
  self:potty(POTTY_DEC)
end

return Pet
