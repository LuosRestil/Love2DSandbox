local Point = require("point")

local points = {}

function love.load()
  love.window.setTitle("Love2D Sandbox")
  love.window.setMode(1920, 1080)

  table.insert(points, Point.new(100, 100))
  table.insert(points, Point.new(300, 300))
  table.insert(points, Point.new(500, 250))
end

function love.update(dt)
  for _, point in ipairs(points) do
    point:update(dt)
  end
end

function love.draw()
  for _, point in ipairs(points) do
    Drawpt(point, {0.8, 0.1, 0.1}, 10)
  end
end

function Drawpt(pt, clr, r)
  love.graphics.setColor(clr)
  love.graphics.circle("fill", pt.pos.x, pt.pos.y, r)
end

