local Vec2 = {}
Vec2.__index = Vec2

function Vec2.new(x, y)
  local v = { x = x or 0, y = y or 0 }
  return setmetatable(v, Vec2)
end

function Vec2.__add(v1, v2)
  return {v1.x + v2.x, v1.y + v2.y}
end

function Vec2.__sub(v1, v2)
  return { v1.x - v2.x, v1.y - v2.y }
end

function Vec2.__mul(vec, scalar)
  if type(vec) == "number" then
    scalar, vec = vec, scalar
  end

  return { vec.x * scalar, vec.y * scalar }
end

function Vec2:add(other)
  self.x = self.x + other.x
  self.y = self.y + other.y
end

function Vec2:sub(other)
  self.x = self.x - other.x
  self.y = self.y - other.y
end

function Vec2:scale(scalar)
  self.x = self.x * scalar
  self.y = self.y * scalar
end

function Vec2:getMag()
  return math.sqrt(self.x * self.x + self.y * self.y)
end

function Vec2:setMag(mag)
  self:normalize()
  self:scale(mag)
end

function Vec2:normalize()
  self:scale(1/self:getMag())
end

function Vec2:normalized()
  return self * 1/self:getMag()
end

return Vec2