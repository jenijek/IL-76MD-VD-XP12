Cdref("ppd_k", "pnv/ppdk")
Cdref("ppd_sw", "pnv/ppd")
dr_f("ppd_1", "sim/cockpit/switches/static_heat_on")
dr_f("ppd_2", "sim/cockpit/switches/static_heat_on2")
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

function update()
    ppd_switch()

    fittings_sound_function(ppd_sw, 21, switch_sound)
    fittings_sound_function(ppd_k, 22, cap_sound)
end

function ppd_switch()
    if (get(ppd_k) or 0) < 0.5 then	
		if (get(ppd_sw) or 0) > 0.5 then
			set(ppd_sw, 0)
		end
    end
    if (get(ppd_sw) or 0) > 0.5 then
        if ((get(bus_27v_r) or 0) > 0 or (get(bus_27v_l) or 0) > 0) then 
            set(ppd_1, 1)
            set(ppd_2, 1)
        else
            set(ppd_1, 0)
            set(ppd_2, 0)
        end        
    else
        set(ppd_1, 0)
        set(ppd_2, 0)
    end
end