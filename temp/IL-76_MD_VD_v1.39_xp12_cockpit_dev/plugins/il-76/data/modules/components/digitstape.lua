-- no image by default
defineProperty("image")

-- image to display over digits (for 3d effect)
defineProperty("overlayImage")

-- default value
defineProperty("value", 0)

-- maximum digits
defineProperty("digits", 1)

-- maximum digits
defineProperty("fractional", 0)

-- allow non-round values
defineProperty("allowNonRound", false)

-- enable of disable value display
defineProperty("valueEnabler", true)

-- show leading zeros
defineProperty("showLeadingZeros", false)

-- show sign instead of first digit
defineProperty("showSign", false)

-- SASL 3 pixel sampling for strips cropped to the 14-row instrument atlas.
defineProperty("pixelAtlas", false)

local white = {1, 1, 1, 1}

local function drawPixelAtlas(img, digitWidth, digitsNum, frac, sign, leading)
    if not img then return end

    local textureWidth, textureHeight = sasl.gl.getTextureSize(img)
    if not textureWidth or not textureHeight or textureHeight == 0 then return end

    local rowHeight = textureHeight / 14
    local pos = size[1] - digitWidth
    if frac > 0 then
        sasl.gl.drawTexturePart(img, pos - digitWidth * frac, 0, digitWidth, size[2],
            0, 0, textureWidth, rowHeight, white)
    end
    if not get(valueEnabler) then return end

    local number = get(value) or 0
    local magnitude = math.abs(number) * (10 ^ frac)
    local rounding = get(allowNonRound) and 0.5 or 0
    magnitude = math.floor(magnitude + rounding)
    local digitCount = sign and digitsNum - 1 or digitsNum
    for i = 1, digitCount do
        local digit = magnitude % 10
        -- Bottom rows are decimal point, duplicate 9, then 0 through 9.
        sasl.gl.drawTexturePart(img, pos, 0, digitWidth, size[2],
            0, (2 + digit) * rowHeight, textureWidth, rowHeight, white)
        magnitude = math.floor(magnitude / 10)
        pos = pos - digitWidth
        if frac == i then
            pos = pos - digitWidth
        end
        if i > frac and not leading and magnitude == 0 then break end
    end

    if sign and number < 0 then
        -- Draw the centre segment of the eight as a minus sign.
        sasl.gl.drawTexturePart(img, pos, size[2] * 0.4, digitWidth, size[2] * 0.2,
            0, rowHeight * 10.4, textureWidth, rowHeight * 0.2, white)
    end
end


function draw(self)
    local sign = get(showSign)
    local leading = get(showLeadingZeros)
    local digitsNum = get(digits)
    local frac = get(fractional)
    local symbolsNum = digitsNum
    if 0 < frac then
        symbolsNum = symbolsNum + 1
    end
    local digitWidth = size[1] / symbolsNum

    if get(pixelAtlas) then
        drawPixelAtlas(get(image), digitWidth, digitsNum, frac, sign, leading)
        local overlayImg = get(overlayImage)
        if overlayImg then
            sasl.gl.drawTexture(overlayImg, 0, 0, size[1], size[2], white)
        end
        return
    end

    local v = math.abs(get(value)) * (10 ^ frac)
    if get(allowNonRound) then
        v = math.floor(v + 0.5)
    end
    local pos = size[1] - digitWidth
    local digitHeight = 0.0714285714286
    local img = get(image)
    local overlayImg = get(overlayImage)

    if 0 < frac then
        local y = (12 + 1) * digitHeight
        drawTexturePart(img, pos - digitWidth * frac, 0, digitWidth, size[2], 
                0, y, 1, digitHeight) 
    end

    if get(valueEnabler) then
        local prevDigit = 0
        if sign then
            digitsNum = digitsNum - 1
        end
        for i = 1, digitsNum do
            local digit = v % 10
            if 9.5 < prevDigit then
                digit = digit + 1
            end
            prevDigit = digit
            v = math.floor(v / 10)
            local y = (10 - digit + 1) * digitHeight
            drawTexturePart(img, pos, 0, digitWidth, size[2], 0, y, 1, digitHeight) 
            pos = pos - digitWidth
            if frac == i then
                pos = pos - digitWidth
            end
            if (i > frac) and (not leading) and (0 == v) then
                break;
            end
        end
        if sign and (0 > get(value)) then
            local y = (13 + 1) * digitHeight
            drawTexturePart(img, pos, 0, digitWidth, size[2], 0, y, 1, digitHeight) 
        end
    end
        
    if overlayImg then
        drawTexture(overlayImg, 0, 0, size[1], size[2]) 
    end
end

