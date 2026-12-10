defineProperty("image")
defineProperty("value", 0)
defineProperty("step", 1)
defineProperty("autoRepeat", true)

local simTime = globalPropertyf("sim/time/total_running_time_sec")
local repeatAt

local function turn(direction)
    local current = get(value)
    if current == nil then return false end
    local nextValue = current + direction * get(step)
    local adjust = rawget(_C, "adjuster")
    if adjust then nextValue = adjust(nextValue) end
    set(value, nextValue)
    return true
end

local function clickArea(x, direction, cursorImage)
    return clickable {
        position = { x, 0, size[1] / 2, size[2] },
        cursor = { x = 10, y = 28, width = 16, height = 16, shape = loadImage(cursorImage) },
        onMouseDown = function(_, _, _, button)
            repeatAt = nil
            if button ~= MB_LEFT or not turn(direction) then return false end
            repeatAt = (get(simTime) or 0) + 0.4
            return true
        end,
        onMouseHold = function(_, _, _, button)
            if button ~= MB_LEFT or not repeatAt or not get(autoRepeat) then return false end
            local now = get(simTime) or 0
            if now >= repeatAt then
                turn(direction)
                repeatAt = now + 0.12
            end
            return true
        end,
        onMouseUp = function()
            local wasPressed = repeatAt ~= nil
            repeatAt = nil
            return wasPressed
        end,
    }
end

components = {
    texture { position = { 0, 0, size[1], size[2] }, image = image },
    clickArea(0, -1, "rotateleft.png"),
    clickArea(size[1] / 2, 1, "rotateright.png"),
}
