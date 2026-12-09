local Pet = {}
Pet.__index = Pet

local img = love.graphics.newImage("sprites/pet.png")

function Pet.new()
  return setmetatable({
      mood = 100,
      hunger = 100,
      health = 100,
      bath = 100
  }, Pet)
end

function Pet.draw()
  love.graphics.draw(img, 0, 0, scaleX, scaleY)
end

function Pet.feed(amt)
  self.hunger = self.hunger + amt

  if (self.hunger > 100) then
    self.hunger = 100
  elseif (self.hunger < 0) then
    self.hunger = 0
  end
end

function Pet.play(amt)
  self.mood = self.mood + amt

  if (self.mood > 100) then
    self.mood = 100
  elseif (self.mood < 0) then
    self.mood = 0
  end
end

function Pet.potty(amt)
  self.bath = self.bath + amt

  if (self.bath > 100) then
    self.bath = 100
  elseif (self.bath < 0) then
    self.bath = 0
  end
end

function Pet.heal(amt)
  self.health = self.health + amt

  if (self.health > 100) then
    self.health = 100
  elseif (self.health < 0) then
    self.health = 0
  end
end

return Pet
