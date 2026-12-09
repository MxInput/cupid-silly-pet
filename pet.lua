local Pet = {}
Pet.__index = Pet

local img = love.graphics.newImage("sprites/pet.png")

local POTTY_DEC = -0.0005
local HEALTH_DEC = -0.0005
local HUNGER_DEC = -0.0005
local PLAY_DEC = -0.0005

local actions = {STAND = 0, WALK_LEFT = 1, WALK_RIGHT = 2, JUMP = 3, SPIN = 4}
local num_actions = 5
local current_action = actions.STAND
local done_action = true

local MIN_WAIT = 5
local WAIT_RANGE = 7

local rand_time

local speed = 4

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

local function getRandomWaitTime()
  local randomFloat = math.random()
  return (randomFloat * WAIT_RANGE) + MIN_WAIT
end

local function chooseAction(dt)
  if (done_action) then
    rand_time = getRandomWaitTime()

    local count = math.random(num_actions)

    if (count == 1) then
      current_action = actions.STAND
    elseif (count == 2) then
      current_action = actions.WALK_LEFT
    elseif (count == 3) then
      current_action = actions.WALK_RIGHT
    elseif (count == 4) then
      current_action = actions.JUMP
    elseif (count == 5) then
      current_action = actions.SPIN
    end

    done_action = false
  else
    rand_time = rand_time - dt

    if (rand_time <= 0) then
      done_action = true
    end
  end
end

function Pet:draw()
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

function Pet:update(dt)
  chooseAction(dt)

  if (current_action == actions.WALK_LEFT) then
    self.x = self.x - 1
  elseif (current_action == actions.WALK_RIGHT) then
    self.x = self.x + 1
  end

  self:feed(HUNGER_DEC)
  self:play(PLAY_DEC)
  self:heal(HEALTH_DEC)
  self:potty(POTTY_DEC)
end

return Pet
