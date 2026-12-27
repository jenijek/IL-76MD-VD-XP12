-- The screen-space drag increases toward the top of the screen.
-- Models use a separate normalized lowering value.
local yokeViewFrameTime = globalPropertyf("sim/operation/misc/frame_rate_period")
local yokeViews = {}
for _, seat in ipairs({ "captain", "first_officer" }) do
    local prefix = "il76/view/yokes/" .. seat .. "/"
    local view = {
        position = createGlobalPropertyf(prefix .. "lowered", 0),
        mouseHeight = createGlobalPropertyf(prefix .. "mouse_height", 1, false, false, false),
        lastMouseHeight = 1,
    }
    yokeViews[#yokeViews + 1] = view
    local command = sasl.createCommand(prefix .. "toggle", "Lower or raise " .. seat .. " yoke")
    sasl.registerCommandHandler(command, 0, function(phase)
        if phase == SASL_COMMAND_BEGIN then
            local current = get(view.position)
            local target = view.move and 1 - view.move.target or (current < 0.5 and 1 or 0)
            view.move = { from = current, target = target, progress = 0, last = current }
        end
        return 0
    end)
end

local function updateYokeViews()
    local dt = math.max(0, math.min(0.1, get(yokeViewFrameTime) or 0))
    for _, view in ipairs(yokeViews) do
        local mouseHeight = math.max(0, math.min(1, get(view.mouseHeight) or 1))
        if math.abs(mouseHeight - view.lastMouseHeight) > 0.000001 then
            view.move = nil
            view.lastMouseHeight = mouseHeight
            set(view.position, 1 - mouseHeight)
        end
        local move = view.move
        if move then
            if math.abs(get(view.position) - move.last) > 0.000001 then
                view.move = nil
            else
                move.progress = math.min(1, move.progress + dt * 2.4)
                local x = move.progress
                local eased = x * x * (3 - 2 * x)
                set(view.position, move.from + (move.target - move.from) * eased)
                move.last = get(view.position)
                set(view.mouseHeight, 1 - move.last)
                view.lastMouseHeight = get(view.mouseHeight)
                if x == 1 then view.move = nil end
            end
        end
    end
end

-- Momentary grip controls, local to each pilot.
for _, seat in ipairs({ "captain", "first_officer" }) do
    local prefix = "il76/view/yokes/" .. seat .. "/"
    local function registerGripButton(name, description, onPress)
        local pressed = createGlobalPropertyf(prefix .. name .. "_pressed", 0)
        local command = sasl.createCommand(prefix .. name, description)
        sasl.registerCommandHandler(command, 0, function(phase)
            if phase == SASL_COMMAND_BEGIN then
                if get(pressed) == 0 then
                    set(pressed, 1)
                    if onPress then onPress() end
                end
            elseif phase == SASL_COMMAND_END then
                set(pressed, 0)
            end
            return 0
        end)
    end
    registerGripButton("ap_disconnect", "Disconnect autopilot from the grip", function()
        local command = sasl.findCommand("il76/autopilot/ap_off_button")
        if command then sasl.commandOnce(command) end
    end)
    registerGripButton("grip_paddle", "Hold the spring-loaded grip paddle")
end

logInfo("[IL76] Mouse yoke view controls ready for both seats")

function update()
    updateYokeViews()
end
