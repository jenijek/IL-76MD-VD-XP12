-- Independent displays for the left and right Baklan radio panels.
local lowerRadios = {}
for i=1,2 do
    local prefix = "il76/overhead/com" .. i .. "_panel/"
    local native = "sim/cockpit2/radios/actuators/com" .. i .. "_"
    local radio = {
        frequency = globalPropertyi(native .. "frequency_hz_833"),
        legacyFrequency = globalPropertyi(native .. "frequency_hz"),
        power = globalPropertyi(native .. "power"),
        screen = createGlobalPropertyf(prefix .. "screen", 0),
        digits = {},
    }
    for digit=1,6 do
        radio.digits[digit] = createGlobalPropertyi(prefix .. "digit" .. digit, 0)
    end
    createGlobalPropertyf(prefix .. "squelch", 0)
    createGlobalPropertyf(prefix .. "emergency", 0)
    lowerRadios[i] = radio
end

-- The stock Il-76 COM1 indication takes power from the AKB1 27 V feed.
-- Native radio power is kept as a separate input, also used by X-Plane.
local com1 = lowerRadios[1]
local overheadFeed = globalPropertyf("pnv/button/akb1")
local overheadSelected
local lastOverheadStatus

local function overheadIsPowered(nativePower, feed)
    return overheadSelected ~= false and (nativePower or feed)
end

local overheadPower = sasl.createCommand("il76/overhead/com1_panel/power_toggle", "COM1 overhead power")
sasl.registerCommandHandler(overheadPower, 0, function(phase)
    if phase == SASL_COMMAND_BEGIN then
        local nativePower = (get(com1.power) or 0) > 0
        local feed = (get(overheadFeed) or 0) >= 0.5
        overheadSelected = not overheadIsPowered(nativePower, feed)
        set(com1.power, overheadSelected and 1 or 0)
        logInfo("[IL76 COM1] panel power command: " .. (overheadSelected and "ON" or "OFF"))
    end
    return 0
end)

logInfo("[IL76] COM radio panels ready (overhead COM1, side COM2)")

function update()
    for _, radio in ipairs(lowerRadios) do
        local frequency = math.floor(get(radio.frequency) or 0)
        if frequency >= 118000000 and frequency <= 136995000 then
            frequency = math.floor(frequency / 1000)
        end
        if frequency < 118000 or frequency > 136995 then
            frequency = math.floor(get(radio.legacyFrequency) or 0) * 10
        end
        local nativePower = (get(radio.power) or 0) > 0
        local powered = nativePower
        if radio == com1 then
            local feed = (get(overheadFeed) or 0) >= 0.5
            powered = overheadIsPowered(nativePower, feed)
            local state = string.format("AKB1=%d native=%d active=%d display=%d",
                feed and 1 or 0, nativePower and 1 or 0, frequency,
                (powered and frequency >= 118000 and frequency <= 136995) and 1 or 0)
            if lastOverheadStatus ~= state then
                lastOverheadStatus = state
                logInfo("[IL76 COM1] " .. state)
            end
        end
        set(radio.screen, (powered and frequency >= 118000 and frequency <= 136995) and 1 or 0)
        for digit=6,1,-1 do
            set(radio.digits[digit], frequency % 10)
            frequency = math.floor(frequency / 10)
        end
    end
end
