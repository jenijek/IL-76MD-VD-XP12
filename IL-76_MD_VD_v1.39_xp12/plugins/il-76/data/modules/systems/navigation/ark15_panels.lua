-- Connect the two ARK-15 controls to the native ADF receivers.
local receivers = {}
local cockpitLighting = globalPropertyfae("sim/cockpit2/switches/instrument_brightness_ratio", 2)

local function createDiscs(prefix, side)
    return {
        hundreds = createGlobalPropertyi(prefix .. "hundr_" .. side, 3),
        tens = createGlobalPropertyi(prefix .. "tens_" .. side, 10),
        units = createGlobalPropertyi(prefix .. "ones_" .. side, 0),
    }
end

local function setDiscs(discs, frequency)
    frequency = math.max(100, math.min(1799, math.floor(frequency)))
    local tens = math.floor(frequency / 10) % 10
    set(discs.hundreds, math.floor(frequency / 100))
    set(discs.tens, tens == 0 and 10 or tens)
    set(discs.units, frequency % 10)
end

local function readDiscs(discs)
    local hundreds = (get(discs.hundreds) - 1) % 17 + 1
    local units = get(discs.units) % 10
    local tens = math.max(1, math.min(10, get(discs.tens)))
    set(discs.hundreds, hundreds)
    set(discs.tens, tens)
    set(discs.units, units)
    return hundreds * 100 + (tens % 10) * 10 + units
end

for i = 1, 2 do
    local panel = "il76/ark15/" .. i .. "/"
    local sim = "sim/cockpit2/radios/actuators/adf" .. i .. "_"
    local left = globalPropertyi(sim .. "left_frequency_hz")
    local right = globalPropertyi(sim .. "right_frequency_hz")
    local select = globalPropertyi(sim .. "right_is_selected")
    local leftDiscs = createDiscs(panel, "left")
    local rightDiscs = createDiscs(panel, "right")
    setDiscs(leftDiscs, get(left) or 300)
    setDiscs(rightDiscs, get(right) or 350)
    receivers[i] = {
        left = left, right = right, select = select,
        leftDiscs = leftDiscs, rightDiscs = rightDiscs,
        mode = createGlobalPropertyi(panel .. "mode", 0),
        channel = createGlobalPropertyi(panel .. "channel", get(select) == 1 and 1 or 0),
        frame = createGlobalPropertyi(panel .. "ramka", 0),
        backlight = createGlobalPropertyf(panel .. "backlight", 0),
        lampPower = createGlobalPropertyf(panel .. "lamp_power", 0),
        voltage = globalPropertyfae("sim/cockpit2/electrical/bus_volts", i),
        failed = globalPropertyi("sim/operation/failures/rel_adf" .. i),
        power = globalPropertyi(sim .. "power"),
    }
end

function update()
    local brightness = math.max(0, math.min(1, get(cockpitLighting) or 0))
    for _, r in ipairs(receivers) do
        local mode = get(r.mode)
        local powered = mode > 0 and (get(r.voltage) or 0) > 22 and (get(r.failed) or 0) < 6
        local radioMode = 0
        if powered then
            if mode == 1 then
                radioMode = 2  -- ADF compass
            elseif mode == 3 and get(r.frame) == 1 then
                radioMode = 4  -- Native receiver test while RAMKA is held
            else
                radioMode = 1  -- Antenna
            end
        end
        set(r.power, radioMode)
        set(r.left, readDiscs(r.leftDiscs))
        set(r.right, readDiscs(r.rightDiscs))
        set(r.select, get(r.channel))
        local backlight = powered and brightness or 0
        set(r.backlight, backlight)
        set(r.lampPower, powered and 1 or 0)
    end
end
