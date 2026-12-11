local cupid = require("cupid")

local Pet = {}
Pet.__index = Pet

local snail_idle = cupid.sprite("sprites/pet.png")
local snail_jump = cupid.sprite("sprites/pet_jump.png")
local snail_held = cupid.sprite("sprites/pet_held.png")
local snail_walk_left = cupid.sprite("sprites/pet_walk_left.png")
local snail_walk_right = cupid.sprite("sprites/pet_walk_right.png")

local POTTY_DEC = -0.0005
local HEALTH_DEC = -0.0005
local HUNGER_DEC = -0.0005
local PLAY_DEC = -0.0005

local actions = {STAND = 0, WALK_LEFT = 1, WALK_RIGHT = 2, JUMP = 3, SPIN = 4, HELD = 5, FALLING = 6, ON_TOILET = 7}
local num_actions = 5
local current_action = actions.STAND
local done_action = true

local MIN_WAIT = 5
local WAIT_RANGE = 7

local rand_time

local speed = 4

local time = 0

function Pet.new()
  return setmetatable({
      x = 60,
      y = 300,
      mood = 100,
      hunger = 100,
      health = 100,
      bath = 100
  }, Pet)
end

function Pet:placeOnToilet()
  current_action = actions.ON_TOILET
end

function Pet:ground()
  current_action = actions.STAND
end

function Pet:isHeld()
  return (current_action == actions.HELD)
end

function Pet:isFalling()
  return (current_action == actions.FALLING)
end

function Pet:onObject()
  return (current_action == actions.ON_TOILET)
end

function Pet:getFrameSize()
  if (self:isHeld()) then
    return snail_held.width, snail_held.height
  end

  return snail_idle.width, snail_idle.height
end

local function getRandomWaitTime()
  local randomFloat = math.random()
  return (randomFloat * WAIT_RANGE) + MIN_WAIT
end

local function chooseAction(pet, dt)
  if (not pet:isHeld() and not pet:isFalling() and not pet:onObject()) then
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
end

function Pet:mouseConnected(mx, my, cam_x, cam_y)
  local sw, sh = self:getFrameSize()
  if (mx >= self.x+cam_x and mx < self.x+sw+cam_x and my >= self.y+cam_y and my < self.y+sh+cam_y) then
    current_action = actions.HELD
    done_action = false
    rand_time = getRandomWaitTime()
  end
end

function Pet:mouseReleased(mx, my)
  current_action = actions.FALLING
end

function Pet:draw()
  if (current_action == actions.HELD) then
    local frame = math.floor(time * snail_held.fps) % snail_held.frames + 1
    love.graphics.draw(snail_held.image, snail_held.quads[frame], self.x, self.y, scaleX, scaleY)
  elseif (current_action == actions.WALK_LEFT) then
    local frame = math.floor(time * snail_walk_left.fps) % snail_walk_left.frames + 1
    love.graphics.draw(snail_walk_left.image, snail_walk_left.quads[frame], self.x, self.y, scaleX, scaleY)
  elseif (current_action == actions.WALK_RIGHT) then
    local frame = math.floor(time * snail_walk_right.fps) % snail_walk_right.frames + 1
    love.graphics.draw(snail_walk_right.image, snail_walk_right.quads[frame], self.x, self.y, scaleX, scaleY)
  elseif (current_action == actions.JUMP) then
    local frame = math.floor(time * snail_jump.fps) % snail_jump.frames + 1
    love.graphics.draw(snail_jump.image, snail_jump.quads[frame], self.x, self.y, scaleX, scaleY)
  else
    local frame = math.floor(time * snail_idle.fps) % snail_idle.frames + 1
    love.graphics.draw(snail_idle.image, snail_idle.quads[frame], self.x, self.y, scaleX, scaleY)
  end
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

function Pet:load()
  for i=1, #snail_walk_right.quads, 1 do
    local quad_to_flip = snail_walk_right.quads[i]

    local vpx, vpy, vpw, vph = quad_to_flip:getViewport()
    local vpsx, vpsy = quad_to_flip:getTextureDimensions()
    vpx = -vpx - vpw
    vpsx = -vpsx

    quad_to_flip:setViewport(vpx, vpy, vpw, vph, vpsx, vpsy)
  end
end

function Pet:update(dt)
  time = time + dt

  chooseAction(self, dt)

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
