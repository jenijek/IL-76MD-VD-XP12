
-- default angle
defineProperty("angle", 0)

-- no image
defineProperty("image")

function draw(self)
    local texture = get(image)
    if not texture then return end

    local width, height = getTextureSize(texture)
    if not width or not height or width <= 0 or height <= 0 then return end

    local scale = math.min(size[1] / width, size[2] / height)
    local drawWidth, drawHeight = width * scale, height * scale
    drawRotatedTexture(texture, get(angle),
        (size[1] - drawWidth) / 2, (size[2] - drawHeight) / 2,
        drawWidth, drawHeight)
end
