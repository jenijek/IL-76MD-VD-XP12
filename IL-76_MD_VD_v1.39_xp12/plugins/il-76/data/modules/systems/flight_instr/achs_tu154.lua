-- Il-76 adaptation of the Felis TU-154M-CE ACS-1 timer and stopwatch.
-- Donor and GPL-3.0 details are in objects/achs_tu154_CREDITS.txt.
local utc = globalPropertyf("sim/time/zulu_time_sec")
local frameTime = globalPropertyf("il76/time/frame_time")
local paused = globalPropertyi("sim/time/paused")
local click = loadSample("sounds/achs_tu154_btn.wav")

local function timer(press)
    return {press = press, held = false, mode = 0, seconds = 0}
end

local clocks = {}
for index = 1, 2 do
    local base = "il76/achs_tu154/" .. index .. "/"
    clocks[index] = {
        flight = timer(createGlobalPropertyi(base .. "left_knob_press", 0)),
        chrono = timer(createGlobalPropertyi(base .. "right_knob_press", 0)),
        hours = createGlobalPropertyf(base .. "needle_hours", 0),
        minutes = createGlobalPropertyf(base .. "needle_mins", 0),
        seconds = createGlobalPropertyf(base .. "needle_secs", 0),
        flightHours = createGlobalPropertyf(base .. "flight_timer_hours", 0),
        flightMinutes = createGlobalPropertyf(base .. "flight_timer_mins", 0),
        chronoMinutes = createGlobalPropertyf(base .. "stopwatch_mins", 0),
        flag = createGlobalPropertyi(base .. "flag_pos", -1),
    }
end

local function tick(t, elapsed)
    if t.mode == 1 then
        t.seconds = t.seconds + elapsed
    end
    local pressed = get(t.press) == 1
    if pressed and not t.held then
        t.mode = (t.mode + 1) % 3
        if t.mode == 0 then t.seconds = 0 end
        if click then playSample(click, false) end
    end
    t.held = pressed
    return t.seconds
end

local flagPosition = {[0] = -1, [1] = 1, [2] = 0}

function update()
    local elapsed = get(paused) == 1 and 0 or math.max(0, get(frameTime) or 0)
    local time = get(utc) or 0
    for _, clock in ipairs(clocks) do
        local flight = tick(clock.flight, elapsed)
        local chrono = math.floor(tick(clock.chrono, elapsed) * 5) / 5
        set(clock.hours, (time % 43200) / 120)
        set(clock.minutes, (time % 3600) / 10)
        set(clock.seconds, (chrono % 60) * 6)
        set(clock.chronoMinutes, (chrono % 3600) / 10)
        set(clock.flightHours, (flight % 43200) / 120)
        set(clock.flightMinutes, (flight % 3600) / 10)
        set(clock.flag, flagPosition[clock.flight.mode])
    end
end
