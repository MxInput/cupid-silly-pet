local cupid = require("cupid")

local toilet_frames = cupid.sprite("sprites/toilet.png")
local closed_frame = 1
local open_frame = 2

local status = {CLOSED = 0, OPEN = 1}
local current_status = status.CLOSED

local pos_x, pos_y

local base_y = toilet_frames.height/2

function getFrameSize()
  return toilet_frames.width, toilet_frames.height
end

function checkToiletPlacement(pet, cam_x, cam_y)
  local sw, sh = getFrameSize()

  if (pet:isFalling() and pet.x >= pos_x-cam_x and pet.x < pos_x+sw+cam_x and pet.y >= pos_y-cam_y and pet.y < pos_y+sh+cam_y) then
    print(pet.x, pos_x-cam_x)
    pet:placeOnToilet()
    pet.y = pos_y+sh/4
    if (current_status == status.CLOSED) then
      current_status = status.OPEN
    else
      current_status = status.CLOSED
    end
  end
end

function drawToilet(x, y)
  pos_x = x
  pos_y = y

  if (current_status == status.CLOSED) then
    love.graphics.draw(toilet_frames.image, toilet_frames.quads[closed_frame], x, y, scaleX, scaleY)
  else
    love.graphics.draw(toilet_frames.image, toilet_frames.quads[open_frame], x, y, scaleX, scaleY)
  end
end

function clicked_toilet(mx, my, cam_x, cam_y)
  local sw, sh = getFrameSize()
  if (mx >= pos_x+cam_x and mx < pos_x+sw+cam_x and my >= pos_y+cam_y and my < pos_y+sh+cam_y) then
    if (current_status == status.CLOSED) then
      current_status = status.OPEN
    else
      current_status = status.CLOSED
    end
  end
end
