-- Independent ceiling lamp in the lower navigator cabin.
local navigatorDome = createGlobalPropertyi("il76/lights/navigator_dome/switch", 1)
local navigatorToggle = sasl.createCommand("il76/lights/navigator_dome/toggle", "Toggle navigator cabin ceiling light")
sasl.registerCommandHandler(navigatorToggle, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then
        set(navigatorDome, get(navigatorDome) == 1 and 0 or 1)
    end
    return 0
end)

local rheostat = "sim/cockpit2/electrical/instrument_brightness_ratio_manual"
local leftOuter = globalPropertyfae(rheostat, 4)
local leftInner = globalPropertyfae(rheostat, 5)
local rightInner = globalPropertyfae(rheostat, 8)
local rightOuter = globalPropertyfae(rheostat, 9)

-- The left reference is registered by main.lua for existing OBJ groups.
local leftInstruments = globalPropertyf("il76/custom/lights/left_panel_int")
local rightInstruments = createGlobalPropertyf("il76/custom/lights/right_panel_int", 0)

local centerInstruments = createGlobalPropertyf("il76/custom/lights/center_panel_int", 0)

local readingLamps = {}
for i, side in ipairs({"left", "right"}) do
    local prefix = "il76/lights/side_reading/" .. side .. "/"
    readingLamps[i] = {
        switch = createGlobalPropertyi(prefix .. "switch", 0),
        active = createGlobalPropertyi(prefix .. "active", 0),
        voltage = globalPropertyfae("sim/cockpit2/electrical/bus_volts", i),
    }
end

local centerLights = {
    { spill = createGlobalPropertyfa("il76/lights/center/attitude_left", { 1.00000000, 0.72000000, 0.44000000, 0.00000000, 0.52000000, 0.31684003, -0.55975073, -0.76569675, 0.77000000 }), dimmer = leftInner, scale = 0.32 },
    { spill = createGlobalPropertyfa("il76/lights/center/attitude_right", { 1.00000000, 0.72000000, 0.44000000, 0.00000000, 0.52000000, -0.46838396, -0.53247861, -0.70504113, 0.77000000 }), dimmer = rightInner, scale = 0.32 },
    { spill = createGlobalPropertyfa("il76/lights/center/brakes", { 1.00000000, 0.72000000, 0.44000000, 0.00000000, 0.52000000, 0.17757786, -0.65908705, -0.73080118, 0.84000000 }), dimmer = leftInner, scale = 0.32 },
    { spill = createGlobalPropertyfa("il76/lights/center/lower_engines", { 1.00000000, 0.72000000, 0.44000000, 0.00000000, 0.73000000, 0.00000000, -0.52046283, -0.85388433, 0.78000000 }), dimmer = false, scale = 0.38 },
    { spill = createGlobalPropertyfa("il76/lights/center/engine_left", { 1.00000000, 0.48000000, 0.25000000, 0.0000000, 0.7400000, 0.0359300, -0.7711126, -0.6356842, 0.7400000 }),
      dimmer = leftInner, scale = 0.32 },
    { spill = createGlobalPropertyfa("il76/lights/center/engine_right", { 1.00000000, 0.48000000, 0.25000000, 0.0000000, 0.7400000, -0.0469638, -0.7707594, -0.6353931, 0.7400000 }),
      dimmer = rightInner, scale = 0.32 },
    { spill = createGlobalPropertyfa("il76/lights/center/sau_left", { 1.00000000, 0.43000000, 0.22000000, 0.0000000, 0.5200000, 0.3740215, -0.6362221, -0.6747810, 0.8400000 }),
      dimmer = leftInner, scale = 0.48 },
    { spill = createGlobalPropertyfa("il76/lights/center/sau_right", { 1.00000000, 0.43000000, 0.22000000, 0.0000000, 0.5200000, -0.4000907, -0.6287140, -0.6668179, 0.8400000 }),
      dimmer = rightInner, scale = 0.48 },
    { spill = createGlobalPropertyfa("il76/lights/center/console_left", { 1.00000000, 0.39000000, 0.20000000, 0.0000000, 0.5400000, 0.5424147, -0.7097884, -0.4494293, 0.8500000 }),
      dimmer = leftInner, scale = 0.35 },
    { spill = createGlobalPropertyfa("il76/lights/center/console_right", { 1.00000000, 0.39000000, 0.20000000, 0.0000000, 0.5400000, -0.5424147, -0.7097884, -0.4494293, 0.8500000 }),
      dimmer = rightInner, scale = 0.35 },
}

local instrumentSpots = {
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/engine", { 1.0000000, 0.7200000, 0.4600000, 0.0000000, 0.2400000, 0.0000000, -0.2382215, -0.9712108, 0.9135455 }), dimmer = false, scale = 0.38 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/pilot", { 1.0000000, 0.7600000, 0.5200000, 0.0000000, 0.2700000, 0.0000000, -0.3047757, -0.9524241, 0.8910065 }), dimmer = leftInner, scale = 0.49 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/copilot", { 1.0000000, 0.7600000, 0.5200000, 0.0000000, 0.2700000, 0.0000000, -0.3047757, -0.9524241, 0.8910065 }), dimmer = rightInner, scale = 0.49 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/small_pilot", { 1.0000000, 0.7200000, 0.4600000, 0.0000000, 0.2100000, 0.0000000, -0.2425356, -0.9701425, 0.9135455 }), dimmer = leftInner, scale = 0.27 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/small_copilot", { 1.0000000, 0.7200000, 0.4600000, 0.0000000, 0.2100000, 0.0000000, -0.2425356, -0.9701425, 0.9135455 }), dimmer = rightInner, scale = 0.27 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/pedestal_left", { 1.0000000, 0.5700000, 0.3300000, 0.0000000, 0.3400000, 0.0000000, -0.9092668, -0.4162137, 0.9063078 }), dimmer = leftInner, scale = 0.48 },
    { spill = createGlobalPropertyfa("il76/lights/instrument_spot/pedestal_right", { 1.0000000, 0.5700000, 0.3300000, 0.0000000, 0.3400000, 0.0000000, -0.9092668, -0.4162137, 0.9063078 }), dimmer = rightInner, scale = 0.48 },
}

local function updateSpills(lamps, center)
    for _, lamp in ipairs(lamps) do
        local selected = lamp.dimmer == false and center or (get(lamp.dimmer) or 0)
        local dim = math.min(1, math.max(0, selected or 0))
        set(lamp.spill, dim ^ 0.88 * lamp.scale, 4)
    end
end


-- Separate controls for the two navigator panel lamps.
local navigatorSpotlights = {}
for _, side in ipairs({"left", "right"}) do
    local prefix = "il76/lights/navigator_spot/" .. side .. "/"
    local lamp = {
        brightness = createGlobalPropertyf(prefix .. "bright", 0.80),
        beam = createGlobalPropertyi(prefix .. "beam", 14),
        glow = createGlobalPropertyf(prefix .. "glow", 0.80),
        mode = 2,
    }
    createGlobalPropertyf(prefix .. "rot_around", 0)
    createGlobalPropertyf(prefix .. "rot_updown", 34.38)
    local command = sasl.createCommand(prefix .. "cycle", "Cycle " .. side .. " navigator panel light")
    sasl.registerCommandHandler(command, 0, function(phase)
        if phase == SASL_COMMAND_BEGIN then
            lamp.mode = (lamp.mode + 1) % 3
        end
        return 0
    end)
    navigatorSpotlights[#navigatorSpotlights + 1] = lamp
end

local function updateNavigatorSpotlights()
    for _, lamp in ipairs(navigatorSpotlights) do
        local level = math.min(1, math.max(0, get(lamp.brightness)))
        local step = math.floor(level * 8 + 0.5)
        local on = lamp.mode > 0 and step > 0
        set(lamp.beam, on and (lamp.mode - 1) * 8 + step or 0)
        set(lamp.glow, on and level or 0)
    end
end

function update()
    updateNavigatorSpotlights()
    for _, lamp in ipairs(readingLamps) do
        local on = get(lamp.switch) == 1 and (get(lamp.voltage) or 0) > 22
        set(lamp.active, on and 1 or 0)
    end
    local left = math.max(0, get(leftOuter) or 0, get(leftInner) or 0)
    local right = math.max(0, get(rightInner) or 0, get(rightOuter) or 0)
    local center = math.max(0, get(leftInner) or 0, get(rightInner) or 0)
    updateSpills(centerLights, center)
    updateSpills(instrumentSpots, center)
    set(centerInstruments, math.min(1, center) ^ 0.80)
    set(leftInstruments, math.min(1, left) ^ 0.81)
    set(rightInstruments, math.min(1, right) ^ 0.81)
end
