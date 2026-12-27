-- AA1 and KP-3A physical control positions.
local radioPanelControls = {}
local radioPanelFrameTime = globalPropertyf("sim/operation/misc/frame_rate_period")

local function addRadioPanelControl(path, default, minimum, maximum, detented)
    local position = createGlobalPropertyf(path, default)
    local visual = createGlobalPropertyf(path .. "/visual", default)
    radioPanelControls[#radioPanelControls + 1] = { position, visual, minimum, maximum, detented }
    return position
end

addRadioPanelControl("il76/panels/spu/radio_volume", 0.5, 0, 1, false)
addRadioPanelControl("il76/panels/spu/intercom_volume", 0.5, 0, 1, false)
addRadioPanelControl("il76/panels/spu/monitor_volume", 0.5, 0, 1, false)
addRadioPanelControl("il76/panels/spu/network", 0, 0, 1, true)
addRadioPanelControl("il76/panels/spu/priority", 0, 0, 1, true)
addRadioPanelControl("il76/panels/spu/monitor_source", 0, 0, 9, true)
addRadioPanelControl("il76/panels/spu/radio_source", 0, 0, 8, true)
local radioPanelCall = addRadioPanelControl("il76/panels/spu/call", 0, 0, 1, true)
local callCommand = sasl.createCommand("il76/panels/spu/call/press", "SPU-8 central call")
sasl.registerCommandHandler(callCommand, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then set(radioPanelCall, 1) end
    if phase == SASL_COMMAND_END then set(radioPanelCall, 0) end
    return 0
end)
addRadioPanelControl("il76/panels/radar/drift", 0, -20, 20, false)
addRadioPanelControl("il76/panels/radar/tilt", 0, -10, 10, false)
addRadioPanelControl("il76/panels/radar/mode", 3, 0, 6, true)
addRadioPanelControl("il76/panels/radar/range", 2, 0, 4, true)
addRadioPanelControl("il76/panels/radar/highlight", 0.5, 0, 1, false)
addRadioPanelControl("il76/panels/radar/background", 0.5, 0, 1, false)
addRadioPanelControl("il76/panels/radar/microplan", 0, 0, 1, true)
addRadioPanelControl("il76/panels/radar/high_voltage", 0, 0, 1, true)

local function updateRadioPanelControls()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local alpha = 1 - math.exp(-28 * dt)
    for _, control in ipairs(radioPanelControls) do
        local value = math.max(control[3], math.min(control[4], get(control[1])))
        if control[5] then value = math.floor(value + 0.5) end
        local current = get(control[2])
        local delta = value - current
        set(control[2], math.abs(delta) < 0.001 and value or current + alpha * delta)
    end
end

local cockpitLighting = globalPropertyfae("sim/cockpit2/switches/instrument_brightness_ratio", 2)
local sunElevation = globalPropertyf("sim/graphics/scenery/sun_pitch_degrees")
local navLighting = createGlobalPropertyf("il76/overhead/nav_lighting", 0)
local panelLighting = createGlobalPropertyf("il76/overhead/lighting", 0)

local nightMode = createGlobalPropertyi("il76/overhead/navigation/night", 0)

-- These switches retain their own positions without driving the flight director.
createGlobalPropertyi("il76/overhead/navigation/route", 0)

local receivers = {}
for index = 1, 2 do
    local prefix = "il76/overhead/kurs/" .. index .. "/"
    local native = "sim/cockpit2/radios/indicators/nav" .. index .. "_display_"
    createGlobalPropertyi(prefix .. "capture", 0)
    createGlobalPropertyi(prefix .. "manual", 0)
    createGlobalPropertyi(prefix .. "units", 0)
    receivers[index] = {
        power = globalPropertyi("sim/cockpit2/radios/actuators/nav" .. index .. "_power"),
        courseValid = globalPropertyi(native .. "horizontal"),
        glideValid = globalPropertyi(native .. "vertical"),
        courseTest = createGlobalPropertyi(prefix .. "test_1", 0),
        allTest = createGlobalPropertyi(prefix .. "test_2", 0),
        glideTest = createGlobalPropertyi(prefix .. "test_3", 0),
        courseLamp = createGlobalPropertyf(prefix .. "lamp_course", 0),
        glideLamp = createGlobalPropertyf(prefix .. "lamp_glide", 0),
    }
end

-- ShPKP. This panel owns its mechanical positions only.
local landingChannel = createGlobalPropertyf("il76/overhead/landing/channel", 29)
local landingMode = createGlobalPropertyf("il76/overhead/landing/mode", 1)
local landingModeVisual = createGlobalPropertyf("il76/overhead/landing/mode_visual", 1)
local landingChannelVisual = createGlobalPropertyf("il76/overhead/landing/channel_visual", 29)
local landingTens = createGlobalPropertyi("il76/overhead/landing/tens", 2)
local landingUnits = createGlobalPropertyi("il76/overhead/landing/units", 9)

local function updateLandingPanel()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local alpha = 1 - math.exp(-26 * dt)
    local mode = math.max(0, math.min(2, math.floor(get(landingMode) + 0.5)))
    local channel = math.max(1, math.min(40, math.floor(get(landingChannel) + 0.5)))
    local degrees = get(landingModeVisual)
    local wheel = get(landingChannelVisual)
    set(landingModeVisual, degrees + (mode - degrees) * alpha)
    set(landingChannelVisual, wheel + (channel - wheel) * alpha)
    local displayed = math.floor(get(landingChannelVisual) + 0.5)
    set(landingTens, math.floor(displayed / 10))
    set(landingUnits, displayed % 10)
end

-- ARK-U2 overhead head. The detents are local to the instrument.
local vhfCompassPrefix = "il76/overhead/ark_u2/"
local vhfCompassLoop = createGlobalPropertyf(vhfCompassPrefix .. "loop", 0)
local vhfCompassPower = createGlobalPropertyf(vhfCompassPrefix .. "power", 0)
local vhfCompassSensitivity = createGlobalPropertyf(vhfCompassPrefix .. "sensitivity", 1)
local vhfCompassControls = {
    { position=vhfCompassLoop, visual=createGlobalPropertyf(vhfCompassPrefix .. "loop_visual", 0) },
    { position=vhfCompassPower, visual=createGlobalPropertyf(vhfCompassPrefix .. "power_visual", 0) },
    { position=vhfCompassSensitivity, visual=createGlobalPropertyf(vhfCompassPrefix .. "sensitivity_visual", 1) },
}
local vhfLoopLeftHeld, vhfLoopRightHeld = false, false
local vhfLoopLeft = sasl.createCommand(vhfCompassPrefix .. "loop_left", "Hold ARK-U2 loop left")
local vhfLoopRight = sasl.createCommand(vhfCompassPrefix .. "loop_right", "Hold ARK-U2 loop right")
local function setVhfLoopDirection()
    set(vhfCompassLoop, (vhfLoopRightHeld and 1 or 0) - (vhfLoopLeftHeld and 1 or 0))
end
sasl.registerCommandHandler(vhfLoopLeft, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN or phase == SASL_COMMAND_END then
        vhfLoopLeftHeld = phase == SASL_COMMAND_BEGIN
        setVhfLoopDirection()
    end
    return 0
end)
sasl.registerCommandHandler(vhfLoopRight, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN or phase == SASL_COMMAND_END then
        vhfLoopRightHeld = phase == SASL_COMMAND_BEGIN
        setVhfLoopDirection()
    end
    return 0
end)

local function updateVhfCompassPanel()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local fraction = 1 - math.exp(-32 * dt)
    for _, control in ipairs(vhfCompassControls) do
        local target = get(control.position)
        local current = get(control.visual)
        local delta = target - current
        set(control.visual, math.abs(delta) < 0.001 and target or current + fraction * delta)
    end
end

-- KP1-10B selector and dimmer mechanics.
local kpPrefix = "il76/overhead/kp1_10b/"
local kpControls = {}
local function kpControl(name, default, minimum, maximum, stepped)
    kpControls[#kpControls + 1] = {
        input = createGlobalPropertyf(kpPrefix .. name, default),
        visual = createGlobalPropertyf(kpPrefix .. name .. "_visual", default),
        min = minimum, max = maximum, stepped = stepped,
    }
end
kpControl("display_mode", 0, 0, 3, true)
kpControl("maneuver", 0, 0, 1, true)
kpControl("distance_units", 0, 0, 1, true)
kpControl("brightness", 0.6, 0, 1, false)

local function updateKpSelector()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local fraction = 1 - math.exp(-28 * dt)
    for _, control in ipairs(kpControls) do
        local target = math.max(control.min, math.min(control.max, get(control.input)))
        if control.stepped then target = math.floor(target + 0.5) end
        local current = get(control.visual)
        local delta = target - current
        set(control.visual, math.abs(delta) < 0.001 and target or current + fraction * delta)
    end
end

-- Overhead RI-65 repeat lever. The installed model supplies a single test recording.
local ri65RepeatTravel = createGlobalPropertyf("il76/overhead/ri65/repeat_visual", 0)
local ri65RepeatSample
local ri65SoundTried = false
local function playRi65Repeat()
    local audio = sasl.al
    if not audio then return end
    if not ri65SoundTried then
        ri65SoundTried = true
        local ok, sample = pcall(audio.loadSample, "sounds/device_RI-65_is_without_fail.wav")
        if ok and type(sample) == "number" and sample >= 0 then
            ri65RepeatSample = sample
        end
    end
    if ri65RepeatSample and not audio.isSamplePlaying(ri65RepeatSample) then
        audio.playSample(ri65RepeatSample, false)
    end
end
local ri65RepeatHeld = false
local ri65RepeatCommand = sasl.createCommand("il76/overhead/ri65/repeat", "Hold and release the RI-65 repeat lever")
sasl.registerCommandHandler(ri65RepeatCommand, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then
        ri65RepeatHeld = true
    elseif phase == SASL_COMMAND_END and ri65RepeatHeld then
        ri65RepeatHeld = false
        local ok, err = pcall(playRi65Repeat)
        if not ok then
            ri65RepeatSample = nil
            logInfo("[IL76] RI-65 sound unavailable: " .. tostring(err))
        end
    end
    return 0
end)

-- Retain access to the legacy distance-unit setting as its own command.
local legacyDmeUnits = globalPropertyf("adb/button/ri")
local legacyDmeUnitsCommand = sasl.createCommand("il76/radio/dme/toggle_units", "Toggle legacy DME distance units (km / miles)")
sasl.registerCommandHandler(legacyDmeUnitsCommand, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then set(legacyDmeUnits, get(legacyDmeUnits) >= 0.5 and 0 or 1) end
    return 0
end)

local function updateRi65RepeatLever()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local fraction = 1 - math.exp(-30 * dt)
    local target = ri65RepeatHeld and 1 or 0
    local current = get(ri65RepeatTravel)
    local delta = target - current
    set(ri65RepeatTravel, math.abs(delta) < 0.001 and target or current + fraction * delta)
end

-- Local positions for the physical controls on the left radar panel.
local kp3Prefix = "il76/overhead/kp3_10/"
local kp3Controls = {}
local function kp3Control(name, default, minimum, maximum)
    kp3Controls[#kp3Controls+1] = {
        input = createGlobalPropertyf(kp3Prefix .. name, default),
        visual = createGlobalPropertyf(kp3Prefix .. name .. "_visual", default),
        min = minimum, max = maximum,
    }
end
kp3Control("angle", 0, -60, 60)
kp3Control("distance", 14, 4, 26)
kp3Control("search", 0, 0, 1)
kp3Control("track", 0, 0, 1)

local function updateKp3Panel()
    local dt = math.max(0, math.min(0.1, get(radioPanelFrameTime) or 0))
    local fraction = 1 - math.exp(-32 * dt)
    for _, control in ipairs(kp3Controls) do
        local target = math.max(control.min, math.min(control.max, get(control.input)))
        local past = get(control.visual)
        local movement = target - past
        set(control.visual, math.abs(movement) < 0.001 and target or past + movement * fraction)
    end
end

local firePrefix = "il76/overhead/fire/"
local fireZones = {}
local fireBusA = globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1)
local fireBusB = globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2)
local fireLampTest = createGlobalPropertyf(firePrefix .. "lamp_test", 0)

local function fireHasPower()
    return math.max(get(fireBusA) or 0, get(fireBusB) or 0) > 18
end

local function registerOverheadCommand(path, description, handler)
    local command = sasl.createCommand(path, description)
    sasl.registerCommandHandler(command, 0, handler)
end

local function createFireZone(name, engine)
    local prefix = firePrefix .. name .. "/"
    local zone = {
        guard = createGlobalPropertyf(prefix .. "guard", 0),
        lever = createGlobalPropertyf(prefix .. "lever", 0),
        lamp = createGlobalPropertyf(prefix .. "lamp", 0),
        guardOpen = false, leverHeld = false,
    }
    if engine then
        zone.signal = globalPropertyi("sim/operation/failures/rel_engfir" .. (engine - 1))
        zone.overheatSignal = createGlobalPropertyi(prefix .. "overheat_input", 0)
        zone.overheat = createGlobalPropertyf(prefix .. "overheat", 0)
        zone.command = sasl.findCommand("sim/engines/fire_ext_" .. engine .. "_on")
    else
        zone.signal = createGlobalPropertyi(prefix .. "fire_input", 0)
    end
    zone.engine = engine
    fireZones[#fireZones+1] = zone
    registerOverheadCommand(prefix .. "toggle_guard", "Fire panel guard " .. name, function(phase)
        if phase == SASL_COMMAND_BEGIN then
            zone.guardOpen = not zone.guardOpen
            if not zone.guardOpen then zone.leverHeld = false end
        end
        return 0
    end)
    registerOverheadCommand(prefix .. "press", "Fire panel switch " .. name, function(phase)
        if phase == SASL_COMMAND_BEGIN and zone.guardOpen and get(zone.guard) >= 0.8 and not zone.leverHeld then
            zone.leverHeld = true
            if zone.command and fireHasPower() and get(fireLampTest) < 0.5 then
                sasl.commandOnce(zone.command)
            end
        elseif phase == SASL_COMMAND_END then
            zone.leverHeld = false
        end
        return 0
    end)
end
createFireZone("wing_left")
createFireZone("wing_right")
createFireZone("engine1", 1)
createFireZone("engine2", 2)
createFireZone("engine3", 3)
createFireZone("engine4", 4)
createFireZone("apu")
createFireZone("gng")

local function overheadApproach(ref, target, alpha)
    local current = get(ref)
    local delta = target - current
    set(ref, math.abs(delta) < .001 and target or current + delta * alpha)
end

local radioPresets = {}
for i=1,2 do
    local prefix = "il76/overhead/r863/" .. i .. "/"
    local radio = {channel = createGlobalPropertyf(prefix .. "channel",7),
                   digit = createGlobalPropertyi(prefix .. "digit",7),
                   wheel = createGlobalPropertyf(prefix .. "channel_visual",7), switches={}}
    for _, name in ipairs({"am_fm","emergency","squelch","control"}) do
        radio.switches[#radio.switches+1]={
            input=createGlobalPropertyf(prefix..name,0),
            visual=createGlobalPropertyf(prefix..name.."_visual",0),
        }
    end
    radioPresets[i] = radio
end

local function updateFireAndR863Panels()
    local dt = math.max(0, math.min(.1, get(radioPanelFrameTime) or 0))
    local fraction = 1 - math.exp(-28 * dt)
    local powered = fireHasPower()
    local test = powered and get(fireLampTest) >= .5
    for _, zone in ipairs(fireZones) do
        overheadApproach(zone.guard, zone.guardOpen and 1 or 0, fraction)
        overheadApproach(zone.lever, zone.leverHeld and 1 or 0, fraction)
        local fireLevel = get(zone.signal) or 0
        local active = zone.engine and fireLevel == 6 or not zone.engine and fireLevel ~= 0
        set(zone.lamp, (test or (powered and active)) and 1 or 0)
        if zone.overheat then
            set(zone.overheat, (test or (powered and get(zone.overheatSignal) ~= 0)) and 1 or 0)
        end
    end
    for _, radio in ipairs(radioPresets) do
        local channel = math.max(0,math.min(9,math.floor(get(radio.channel)+.5)))
        set(radio.digit,channel)
        overheadApproach(radio.wheel,channel,fraction)
        for _, switch in ipairs(radio.switches) do
            overheadApproach(switch.visual,get(switch.input)>=.5 and 1 or 0,fraction)
        end
    end
end

local function updateOverhead()
    updateFireAndR863Panels()
    updateKp3Panel()
    updateRi65RepeatLever()
    updateKpSelector()
    updateVhfCompassPanel()
    updateLandingPanel()
    updateRadioPanelControls()
    local brightness = math.min(1, math.max(0, get(cockpitLighting) or 0))
    local dim = get(nightMode) == 1 and 0.45 or 1
    -- Fade the Kurs-MP legends in during civil twilight.
    local darkness = math.min(1, math.max(0, -(get(sunElevation) or 0) / 6))
    set(panelLighting, brightness * darkness)
    set(navLighting, brightness * dim)

    for _, receiver in ipairs(receivers) do
        local testing = (get(receiver.power) or 0) > 0.5
        local both = testing and get(receiver.allTest) == 1
        local course = (get(receiver.courseValid) or 0) > 0
            or both or (testing and get(receiver.courseTest) == 1)
        local glide = (get(receiver.glideValid) or 0) > 0
            or both or (testing and get(receiver.glideTest) == 1)
        set(receiver.courseLamp, course and dim or 0)
        set(receiver.glideLamp, glide and dim or 0)
    end
end

-- A failing optional instrument must not abort the aircraft update cycle.
local overheadUpdateError
function update()
    local ok, err = pcall(updateOverhead)
    if ok then
        overheadUpdateError = nil
    elseif overheadUpdateError ~= err then
        overheadUpdateError = err
        logInfo("[IL76] Overhead navigation update: " .. tostring(err))
    end
end


-- The UM drums show the selected frequency even with the receiver switched off.
-- Read the same two array elements as the existing frequency tuning commands.
local kursDrums = {}
for channel = 1, 2 do
    local prefix = "il76/overhead/kurs_mp2/" .. channel .. "/digit"
    local drums = {}
    local defaults = {1, 1, 0, 3, 0}
    for digit = 1, 5 do
        drums[digit] = createGlobalPropertyi(prefix .. digit, defaults[digit])
    end
    kursDrums[channel] = {
        mhz = globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_Mhz", channel),
        frac = globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_khz", channel),
        drums = drums,
    }
end

-- Shared SP-50 balance instrument. States drive its controls locally.
-- This aircraft does not model an electrical SP-50 balance input.
for channel = 1, 2 do
    local prefix = "il76/overhead/ubm/" .. channel .. "/"
    local pressed = createGlobalPropertyf(prefix .. "pressed", 0)
    local angle = createGlobalPropertyf(prefix .. "angle", 0.5)
    local press = sasl.createCommand(prefix .. "press", "Hold SP-50 zero check")
    sasl.registerCommandHandler(press, 0, function(phase)
        if phase == SASL_COMMAND_BEGIN then set(pressed, 1) end
        if phase == SASL_COMMAND_END then set(pressed, 0) end
        return 0
    end)
    local function registerAdjustment(name, delta)
        local command = sasl.createCommand(prefix .. name, "Adjust SP-50 balance")
        sasl.registerCommandHandler(command, 0, function(phase)
            if phase == SASL_COMMAND_BEGIN then
                set(angle, math.max(0, math.min(1, get(angle) + delta)))
            end
            return 0
        end)
    end
    registerAdjustment("left", -0.05)
    registerAdjustment("right", 0.05)
end

local updateOriginalOverhead = update
function update()
    updateOriginalOverhead()
    for _, receiver in ipairs(kursDrums) do
        local mhz = math.floor((get(receiver.mhz) or 0) + 0.5)
        local frac = math.floor((get(receiver.frac) or 0) + 0.5)
        if mhz >= 108 and mhz <= 117 and frac >= 0 and frac <= 99 then
            local frequency = mhz * 100 + frac
            for i = 5, 1, -1 do
                local digit = frequency % 10
                if get(receiver.drums[i]) ~= digit then set(receiver.drums[i], digit) end
                frequency = math.floor(frequency / 10)
            end
        end
    end
end
