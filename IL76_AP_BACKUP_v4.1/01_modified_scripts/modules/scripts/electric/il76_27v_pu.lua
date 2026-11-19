defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))
defineProperty("bus_27v_r_current", globalPropertyfae("sim/cockpit2/electrical/bus_load_amps", 2))
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_l_current", globalPropertyfae("sim/cockpit2/electrical/bus_load_amps", 1))
defineProperty("akb1_current", globalPropertyfae("sim/cockpit2/electrical/battery_amps", 1))
defineProperty("akb2_current", globalPropertyfae("sim/cockpit2/electrical/battery_amps", 2))
defineProperty("akb3_current", globalPropertyfae("sim/cockpit2/electrical/battery_amps", 3))
defineProperty("akb4_current", globalPropertyfae("sim/cockpit2/electrical/battery_amps", 4))

defineProperty("gen1_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 1))
defineProperty("gen2_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 2))
defineProperty("gen3_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 3))
defineProperty("gen4_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 4))

defineProperty("gen1_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 1))
defineProperty("gen2_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 2))
defineProperty("gen3_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 3))
defineProperty("gen4_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 4))

dr_f("crosstie_27", "sim/cockpit2/electrical/cross_tie")
Cdref("crosstie_27_sw", "pnv/button/obposk")
Cdref("crosstie_27_k", "pnv/button/obpos")
Cdref("crosstie_27_lit", "pnv/obpos_lit")

Cdref("vu_1_ann", "pnv/vu1_lit")
Cdref("vu_2_ann", "pnv/vu2_lit")
Cdref("vu_3_ann", "pnv/vu3_lit")
Cdref("vu_4_ann", "pnv/vu4_lit")
Cdref("vu_1_switch", "pnv/button/vu1_switch")
Cdref("vu_2_switch", "pnv/button/vu2_switch")
Cdref("vu_3_switch", "pnv/button/vu3_switch")
Cdref("vu_4_switch", "pnv/button/vu4_switch")
Cdref("vu_1_voltage", "il76/elec/vu1_voltage")
Cdref("vu_2_voltage", "il76/elec/vu2_voltage")
Cdref("vu_3_voltage", "il76/elec/vu3_voltage")
Cdref("vu_4_voltage", "il76/elec/vu4_voltage")
Cdref("vu_1_amps", "pnv/vu1_amps")
Cdref("vu_2_amps", "pnv/vu2_amps")
Cdref("vu_3_amps", "pnv/vu3_amps")
Cdref("vu_4_amps", "pnv/vu4_amps")

Cdref("oacc_1_ann", "pnv/oakb1")
Cdref("oacc_2_ann", "pnv/oakb2")
Cdref("oacc_1_switch", "pnv/button/oakb1_switch")
Cdref("oacc_2_switch", "pnv/button/oakb2_switch")

Cdref("akb_pos", "adb/posakb")
Cdref("akb_pos", "adb/posakb_current")

dr_i("startup_running", "sim/operation/prefs/startup_running")

local gauge_voltage

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

if get(startup_running) == 1 then
    set(vu_1_switch, 1) 
    set(vu_2_switch, 1) 
    set(vu_3_switch, 1) 
    set(vu_4_switch, 1) 
else
    set(vu_1_switch, 0) 
    set(vu_2_switch, 0) 
    set(vu_3_switch, 0) 
    set(vu_4_switch, 0) 
end

function update()

    crosstieWork()
    busSwitch()
    vu_ann()
    oacc()

    fittings_sound_function(vu_1_switch, 9, switch_sound)
    fittings_sound_function(vu_2_switch, 10, switch_sound)
    fittings_sound_function(vu_3_switch, 11, switch_sound)
    fittings_sound_function(vu_4_switch, 12, switch_sound)
    fittings_sound_function(oacc_1_switch, 13, switch_sound)
    fittings_sound_function(oacc_2_switch, 14, switch_sound)
    fittings_sound_function(crosstie_27_sw, 19, switch_sound)
    fittings_sound_function(crosstie_27_k, 20, cap_sound)

end

function crosstieWork()
    if get(crosstie_27_k) < 0.5 then	
		if get(crosstie_27_sw) > 0.5 then
			set(crosstie_27_sw, 0)
		end
    end
    if get(crosstie_27_sw) > 0.5 then
        set(crosstie_27, 1)
        if (get(bus_27v_r) > 0 or get(bus_27v_l) > 0) then 
            set(crosstie_27_lit, 1)
        else
            set(crosstie_27_lit, 0)
        end
    else
        set(crosstie_27, 0)
        set(crosstie_27_lit, 0)
    end
end

function busSwitch()
    if (get(bus_27v_r) > 0 or get(bus_27v_l) > 0) then
        if get(bus_27v_l) > get(bus_27v_r)  then
            gauge_voltage = get(bus_27v_l)
        else
            gauge_voltage = get(bus_27v_r)
        end
    else
        gauge_voltage = 0
    end
end

function oacc()
    if gauge_voltage > 0 then
        if get(oacc_1_switch) < 0 then
            set(oacc_1_ann, 1)
        else
            set(oacc_1_ann, 0)
        end        
        if get(oacc_2_switch) < 0 then
            set(oacc_2_ann, 1)
        else
            set(oacc_2_ann, 0)
        end
    else
        set(oacc_1_ann, 0)
        set(oacc_2_ann, 0)
    end
end

function vu_ann()
    if gauge_voltage > 0 then
        if (get(gen1_200v_off) == 0 and get(vu_1_switch) > 0.5) then
            set(vu_1_amps, get(gen1_200v_amps))
            set(vu_1_ann, 0)
        else
            set(vu_1_ann, 1)
        end
        if (get(gen2_200v_off) == 0 and get(vu_2_switch) > 0.5) then
            set(vu_2_amps, get(gen2_200v_amps))
            set(vu_2_ann, 0)
        else
            set(vu_2_ann, 1)
        end
        if (get(gen3_200v_off) == 0 and get(vu_3_switch) > 0.5) then
            set(vu_3_amps, get(gen3_200v_amps))
            set(vu_3_ann, 0)
        else
            set(vu_3_ann, 1)
        end
        if (get(gen4_200v_off) == 0 and get(vu_4_switch) > 0.5) then
            set(vu_4_amps, get(gen4_200v_amps))
            set(vu_4_ann, 0)
        else
            set(vu_4_ann, 1)
        end
    else
        set(vu_1_ann, 0)
        set(vu_2_ann, 0)
        set(vu_3_ann, 0)
        set(vu_4_ann, 0)
    end
end