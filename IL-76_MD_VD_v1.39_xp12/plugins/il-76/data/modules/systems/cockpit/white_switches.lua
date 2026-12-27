-- Animate the visible white side-panel handles around their own pivots.
local frameTime = globalPropertyf("il76/time/frame_time", true)
local root = "il76/cockpit/white_switches/"
local handles = {}
local travelSeconds = 0.19

local leftInitial = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0 }
local rightInitial = { 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 0, 0, 1, 1, 1, 0, 1, 1, 1 }

for _, group in ipairs({{"left", leftInitial}, {"right", rightInitial}}) do
    for i, initial in ipairs(group[2]) do
        local path = root .. string.format("%s/%02d", group[1], i)
        handles[#handles + 1] = {
            on = createGlobalPropertyi(path .. "/on", initial),
            position = createGlobalPropertyf(path .. "/position", initial),
        }
    end
end

function update()
    local dt = math.max(0, math.min(0.10, get(frameTime) or 0))
    local step = dt / travelSeconds
    for _, handle in ipairs(handles) do
        local target = get(handle.on) == 1 and 1 or 0
        local position = get(handle.position)
        if position ~= target then
            set(handle.position, position + math.max(-step, math.min(step, target - position)))
        end
    end
end
