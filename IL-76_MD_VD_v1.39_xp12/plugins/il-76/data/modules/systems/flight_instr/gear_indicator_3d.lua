local root = "il76/gear_indicator/"
local voltage = globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2, true)
local panel = globalPropertyf("il76/custom/lights/right_panel_int")
local night = createGlobalPropertyi(root .. "night", 0)
local legend = createGlobalPropertyf(root .. "legend", 0)
local pressed = createGlobalPropertyi(root .. "test_pressed", 0)
local gears = {}

for i = 1, 5 do
    gears[i] = {
        position = globalPropertyf("sim/flightmodel/movingparts/gear" .. i .. "def"),
        up = createGlobalPropertyf(root .. "up_" .. i, 0),
        down = createGlobalPropertyf(root .. "down_" .. i, 0),
    }
end

local function register(name, title, action)
    sasl.registerCommandHandler(sasl.createCommand(root .. name, title), 0, action)
end

register("day_night", "Gear indicator day/night", function(phase)
    if phase == SASL_COMMAND_BEGIN then
        set(night, 1 - get(night))
    end
    return 0
end)

register("test", "Gear lamp test", function(phase)
    if phase == SASL_COMMAND_BEGIN then
        set(pressed, 1)
    elseif phase == SASL_COMMAND_END then
        set(pressed, 0)
    end
    return 0
end)

function update()
    local powered = (get(voltage) or 0) > 22
    local level = get(night) == 1 and 0.48 or 1
    local testing = get(pressed) == 1

    set(legend, powered and (get(panel) or 0) or 0)
    for _, gear in ipairs(gears) do
        local position = get(gear.position)
        local up = position ~= nil and position <= 0.005
        local down = position ~= nil and position >= 0.995
        set(gear.up, powered and (testing or up) and level or 0)
        set(gear.down, powered and (testing or down) and level or 0)
    end
end
