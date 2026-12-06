
defineProperty("color", { 0.15, 0.15, 0.15})
defineProperty("brt2")

function draw(self)
    local c = (get(color) or 0)
    drawRectangle(0, 0, 100, 100, c[1], c[2], c[3], get(brt2))
end

