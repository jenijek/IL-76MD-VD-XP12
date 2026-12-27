-- IL-76 overhead spotlights adapted from An-24RV CE, GPL-3.0.
local base = "il76/overhead/spot/"
local cover = createGlobalPropertyf("il76/overhead/start_cover/position", 0)
local frameTime = globalPropertyf("il76/time/frame_time", true)
local coverGoal = 0
local coverCommand = sasl.createCommand("il76/overhead/start_cover/toggle", "Open or close engine start panel cover")

sasl.registerCommandHandler(coverCommand, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then
        coverGoal = 1 - coverGoal
    end
    return 0
end)

local spotlights = {}
for index, side in ipairs({"left", "right"}) do
    local prefix = base .. side .. "/"
    local light = {
        voltage = globalPropertyfae("sim/cockpit2/electrical/bus_volts", index, true),
        brightness = createGlobalPropertyf(prefix .. "bright", 0.60),
        mode = 0,
        beam = createGlobalPropertyi(prefix .. "beam", 0),
        emission = createGlobalPropertyf(prefix .. "glow", 0),
    }
    createGlobalPropertyf(prefix .. "rot_around", side == "left" and -9 or 9)
    createGlobalPropertyf(prefix .. "rot_updown", 42)
    local command = sasl.createCommand(prefix .. "cycle", "Cycle " .. side .. " overhead spotlight (off/red/white)")
    sasl.registerCommandHandler(command, 0, function(phase)
        if phase == SASL_COMMAND_BEGIN then
            light.mode = (light.mode + 1) % 3
        end
        return 0
    end)
    spotlights[index] = light
end

function update()
    local dt = math.max(0, math.min(0.10, get(frameTime) or 0))
    local current = get(cover)
    local step = dt / 0.65
    set(cover, current + math.max(-step, math.min(step, coverGoal - current)))

    for _, light in ipairs(spotlights) do
        local brightness = math.max(0, math.min(1, get(light.brightness)))
        local powered = (get(light.voltage) or 0) > 22
        local active = powered and light.mode ~= 0 and brightness or 0
        local level = math.floor(active * 8 + 0.5)
        local beam = level > 0 and ((light.mode - 1) * 8 + level) or 0
        set(light.beam, beam)
        set(light.emission, active)
    end
end
