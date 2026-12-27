-- Retain the calibration and sources of the original Il-76 indications.
local stabilizer = globalPropertyf("sim/flightmodel2/controls/stabilizer_deflection_degrees")
local elevatorLeft = globalPropertyfae("sim/flightmodel/controls/elv1_def", 9)
local elevatorRight = globalPropertyfae("sim/flightmodel/controls/elv1_def", 17)
local spoilerSources = {
    globalPropertyfae("sim/flightmodel/controls/splr_def", 9),
    globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 3),
    globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 4),
    globalPropertyfae("sim/flightmodel/controls/splr_def", 10),
}
local flapLeft = globalPropertyf("sim/flightmodel/controls/wing1l_fla1def")
local flapRight = globalPropertyf("sim/flightmodel/controls/wing1r_fla1def")
local slats = globalPropertyf("sim/flightmodel/controls/slatrat")

Cdref("stab_up", "cust/il76/controls/stab_up")
Cdref("stab_down", "cust/il76/controls/stab_down")

local function output(instrument, name, initial)
    return createGlobalPropertyf("il76/" .. instrument .. "/" .. name, initial)
end

local spoiler = {}
for i=1,4 do
    spoiler[i] = output("ip43","spoiler_"..i,100)
end
local elLeft = output("ip43","elevator_left",380)
local elRight = output("ip43","elevator_right",380)
local stab = output("ip43","stabilizer",380)
local flLeft = output("ip44","flap_left",275)
local flRight = output("ip44","flap_right",275)
local slat = output("ip44","slats",275)

local function elevator(input)
    local angle = get(input) or 0
    return 380 - angle * (angle < 0 and 3.0 or 2.3)
end

function update()
    local angle = math.max(-2, math.min(8, -(get(stabilizer) or 0)))
    set(stab, 380 + angle * (angle < 0 and 10 or 16.25))
    set(elLeft, elevator(elevatorLeft))
    set(elRight, elevator(elevatorRight))
    for i, indicator in ipairs(spoiler) do
        set(indicator, (get(spoilerSources[i]) or 0) * 1.75 + 100)
    end
    set(flLeft, 275 - (get(flapLeft) or 0) * 3.372)
    set(flRight, 275 - (get(flapRight) or 0) * 3.372)
    set(slat, 275 - (get(slats) or 0) * 145)
end
