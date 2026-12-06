-- draw texture

-- no default texture
defineProperty("image")

function draw(self)
    local img = get(image)
    -- SASL 3.23.x: get() возвращает nil для неустановленного/непрогруженного
    -- изображения; drawTexture(nil) падает каждый кадр. Пропускаем nil.
    if img ~= nil then
        drawTexture(img, 0, 0, size[1], size[2])
    end
end
