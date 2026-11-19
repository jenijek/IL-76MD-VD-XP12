dr_f("frame_time", "il76/time/frame_time") -- time for frames
-- flaps
Cdref("flaps_valve", "il76/hydrosystem/flaps_valve")
-- ИСПРАВЛЕНО (18.07.2026): sim/cockpit2/controls/flap_ratio устарел в
-- X-Plane 12.4.3. Официальная замена (указана в самом справочнике
-- X-Plane): flap_handle_request_ratio - та же семантика (положение
-- рычага закрылков, 0=убраны/1=выпущены), читается и пишется так же.
dr_f("flap_ratio", "sim/cockpit2/controls/flap_handle_request_ratio") -- 0 = retracted, 1 = extended
defineProperty("flap_1", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 1))
defineProperty("flap_2", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 2))
defineProperty("flap_3", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 3))
defineProperty("flap_4", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 4))
defineProperty("flap_5", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 5))
defineProperty("flap_6", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 6))
defineProperty("flap_9", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 9))
defineProperty("flap_10", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 10))
defineProperty("flap_11", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 11))
defineProperty("flap_12", globalPropertyfae("sim/flightmodel2/wing/flap1_deg", 12))

dr_f("flap_1_DR", "sim/flightmodel2/controls/flap1_deploy_ratio")
dr_f("flap_2_DR", "sim/flightmodel2/controls/flap2_deploy_ratio")

Cdr_i("flaps_set_position", "il76/flaps/flaps_set_position")

defineProperty("sim_flap_time", globalPropertyf("sim/aircraft/controls/acf_flap_deftime")) -- time to make flaps full cycle

-- ИСПРАВЛЕНО: Вместо Cdref используем dr_f, так как датареф уже создан в main.lua
dr_f("flap_status", "il76/flaps/flaps")

-- slats
Cdref("slats_valve", "il76/hydrosystem/slats_valve")
dr_f("slat_1", "sim/flightmodel2/controls/slat1_deploy_ratio")
dr_f("slat_2", "sim/flightmodel2/controls/slat2_deploy_ratio")

Cdr_i("slats_set_position", "il76/flaps/slats_set_position")
Cdref("slats_status", "il76/flaps/slats")
Cdref("slats_ratio", "il76/flaps/slats_ratio")

-- electrosystems
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

-- comands
flaps_command_up = findCommand("sim/flight_controls/flaps_up")
flaps_command_down = findCommand("sim/flight_controls/flaps_down")

function flaps_up_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
    if phase == SASL_COMMAND_BEGIN then
        if get(flaps_set_position) > 0 then
            set(flaps_set_position, get(flaps_set_position) - 1)
        end
        if get(slats_set_position) > 0 then
            set(slats_set_position, get(slats_set_position) - 1)
        end
    end
return 1
end

function flaps_down_handler(phase)
	if phase == SASL_COMMAND_BEGIN then
        if get(flaps_set_position) < 4 then
            set(flaps_set_position, get(flaps_set_position) + 1)
        end
        if get(slats_set_position) < 4 then
            set(slats_set_position, get(slats_set_position) + 1)
        end
    end
return 1
end

registerCommandHandler(flaps_command_up, 0, flaps_up_handler)
registerCommandHandler(flaps_command_down, 0, flaps_down_handler)

local power_on_27v = false
local flaps_direction = 0
local slats_direction = 0
local FLAP_SPEED = 0.008 / 14
local flap_pos = get(flap_ratio)
local slat_SPEED = 0.008 / 14
local slat_pos = get(slats_ratio)
local passed = get(frame_time)

function update()
    if (get(bus_27v_r) > 22 or get(bus_27v_l) > 22) then 
        power_on_27v = true
    end

    passed = get(frame_time)

    flaps_set()
    flaps_control()

    slats_set()
    slats_control()
end

-- slats control
function slats_control()
    if power_on_27v then
        slats_direction = get(slats_valve)
    end

    slat_pos = slat_pos + slats_direction * passed * slat_SPEED * 75

    set(slats_ratio, slat_pos)
    set(slats_status, slat_pos * 25)

    set(slat_1, slat_pos)
    set(slat_2, slat_pos)
end

function slats_set()
    local pos = get(slats_set_position)
    local status = get(slats_status)

    if pos == 0 then
        if status > 0 then
            set(slats_valve, -1)
        else
            set(slats_valve, 0)
        end      
    elseif pos == 1 then  
        if status > 5.01 then
            set(slats_valve, -1)
        elseif status < 4.98 then
            set(slats_valve, 1)
        else
            set(slats_valve, 0)
        end   
    elseif pos == 2 then  
        if status > 10.01 then
            set(slats_valve, -1)
        elseif status < 9.98 then
            set(slats_valve, 1)
        else
            set(slats_valve, 0)
        end      
    elseif pos == 3 then  
        if status > 14.01 then
            set(slats_valve, -1)
        elseif status < 13.98 then
            set(slats_valve, 1)
        else
            set(slats_valve, 0)
        end   
    elseif pos == 4 then  
        if status < 25 then
            set(slats_valve, 1)
        else
            set(slats_valve, 0)
        end   
    end    
end

-- flaps control
function flaps_control()
    if power_on_27v then
        flaps_direction = get(flaps_valve)
    end
        
    flap_pos = flap_pos + flaps_direction * passed * FLAP_SPEED * 75

    -- set limits
	if flap_pos > 1 then flap_pos = 1
	elseif flap_pos < 0 then flap_pos = 0
    end
    
    set(flap_ratio, flap_pos)
    set(flap_status, flap_pos * 43)

    set(flap_1, get(flap_status))
    set(flap_2, get(flap_status))
    set(flap_3, get(flap_status))
    set(flap_4, get(flap_status))
    set(flap_5, get(flap_status))
    set(flap_6, get(flap_status))

    set(flap_9, get(flap_status))
    set(flap_10, get(flap_status))
    set(flap_11, get(flap_status))
    set(flap_12, get(flap_status))

    set(flap_1_DR, flap_pos)
    set(flap_2_DR, flap_pos)
end

function flaps_set()
    local pos = get(flaps_set_position)
    local status = get(flap_status)

    if pos == 0 then
        if status > 0 then
            set(flaps_valve, -1)
        else
            set(flaps_valve, 0)
        end      
    elseif pos == 1 then  
        if status > 10.01 then
            set(flaps_valve, -1)
        elseif status < 9.98 then
            set(flaps_valve, 1)
        else
            set(flaps_valve, 0)
        end   
    elseif pos == 2 then  
        if status > 20.01 then
            set(flaps_valve, -1)
        elseif status < 19.98 then
            set(flaps_valve, 1)
        else
            set(flaps_valve, 0)
        end      
    elseif pos == 3 then  
        if status > 30.01 then
            set(flaps_valve, -1)
        elseif status < 29.98 then
            set(flaps_valve, 1)
        else
            set(flaps_valve, 0)
        end   
    elseif pos == 4 then  
        if status < 43 then
            set(flaps_valve, 1)
        else
            set(flaps_valve, 0)
        end   
    end    
end
