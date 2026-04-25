local Vec2 = require("vec2")

local Point = {}
Point.__index = Point

function Point.new(x, y, acc, vel)
  local p = { 
    pos = Vec2.new(x, y),
    acc = acc or Vec2.new(),
    vel = vel or Vec2.new()
  }
  return setmetatable(p,Point)
end

function Point:update(dt)
  self.vel:add(self.acc * dt)
  self.pos:add(self.vel * dt)
end

return Point