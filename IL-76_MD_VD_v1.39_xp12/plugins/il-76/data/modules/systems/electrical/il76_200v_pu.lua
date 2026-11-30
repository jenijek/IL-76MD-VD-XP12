Cdref("gen1_200v_sw", "pnv/button/gen1")
Cdref("gen2_200v_sw", "pnv/button/gen2")
Cdref("gen3_200v_sw", "pnv/button/gen3")
Cdref("gen4_200v_sw", "pnv/button/gen4")

Cdref("gen1_lit", "pnv/gen1_lit")
Cdref("gen2_lit", "pnv/gen2_lit")
Cdref("gen3_lit", "pnv/gen3_lit")
Cdref("gen4_lit", "pnv/gen4_lit")

Cdref("gen1_amps", "pnv/gen1_amps")
Cdref("gen2_amps", "pnv/gen2_amps")
Cdref("gen3_amps", "pnv/gen3_amps")
Cdref("gen4_amps", "pnv/gen4_amps")

Cdref("vsu_200_amps" ,"pnv/vsu200_amps")
Cdref("vsu_200_sw" ,"pnv/vsu2")
Cdref("rap_200_sw" ,"pnv/rap2")
dr_f("vsu_apu_run", "sim/cockpit/engine/APU_running")
dr_f("vsu_sim_amp", "sim/cockpit2/electrical/APU_generator_amps")
Cdref("vsu_200_lit", "pnv/vsu2_lit")

dr_i("startup_running", "sim/operation/prefs/startup_running")

defineProperty("gen1_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 1))
defineProperty("gen2_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 2))
defineProperty("gen3_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 3))
defineProperty("gen4_200v_amps", globalPropertyfae("sim/cockpit2/electrical/generator_amps", 4))

defineProperty("gen1_200v_sim", globalPropertyfae("sim/cockpit2/electrical/generator_on", 1))
defineProperty("gen2_200v_sim", globalPropertyfae("sim/cockpit2/electrical/generator_on", 2))
defineProperty("gen3_200v_sim", globalPropertyfae("sim/cockpit2/electrical/generator_on", 3))
defineProperty("gen4_200v_sim", globalPropertyfae("sim/cockpit2/electrical/generator_on", 4))

defineProperty("gen1_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 1))
defineProperty("gen2_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 2))
defineProperty("gen3_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 3))
defineProperty("gen4_200v_off", globalPropertyfae("sim/cockpit2/annunciators/generator_off", 4))

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

local vsu_state = 0
local vsu_amp = 0
local vsu_amp_cv = 0

if get(startup_running) == 1 then
    set(gen1_200v_sw, 1) 
    set(gen2_200v_sw, 1) 
    set(gen3_200v_sw, 1) 
    set(gen4_200v_sw, 1) 
else
    set(gen1_200v_sw, 0) 
    set(gen2_200v_sw, 0) 
    set(gen3_200v_sw, 0) 
    set(gen4_200v_sw, 0) 
end

function update()
    
    set(gen1_amps, get(gen1_200v_amps))
    set(gen2_amps, get(gen2_200v_amps))
    set(gen3_amps, get(gen3_200v_amps))
    set(gen4_amps, get(gen4_200v_amps))

    if get(gen1_200v_sw) > 0.5 then
        set(gen1_200v_sim, 1)
    else
        set(gen1_200v_sim, 0)
    end

    if get(gen2_200v_sw) > 0.5 then
        set(gen2_200v_sim, 1)
    else
        set(gen2_200v_sim, 0)
    end

    if get(gen3_200v_sw) > 0.5 then
        set(gen3_200v_sim, 1)
    else
        set(gen3_200v_sim, 0)
    end

    if get(gen4_200v_sw) > 0.5 then
        set(gen4_200v_sim, 1)
    else
        set(gen4_200v_sim, 0)
    end

    if get(gen1_200v_off) == 1 then
        set(gen1_lit, 1)
    else
        set(gen1_lit, 0)
    end

    if get(gen2_200v_off) == 1 then
        set(gen2_lit, 1)
    else
        set(gen2_lit, 0)
    end

    if get(gen3_200v_off) == 1 then
        set(gen3_lit, 1)
    else
        set(gen3_lit, 0)
    end

    if get(gen4_200v_off) == 1 then
        set(gen4_lit, 1)
    else
        set(gen4_lit, 0)
    end

    vsu_work()
    vsu_200_amp_get()

    fittings_sound_function(gen1_200v_sw, 23, switch_sound)
    fittings_sound_function(gen2_200v_sw, 24, switch_sound)
    fittings_sound_function(gen3_200v_sw, 25, switch_sound)
    fittings_sound_function(gen4_200v_sw, 26, switch_sound)
    fittings_sound_function(vsu_200_sw, 27, switch_sound)
    fittings_sound_function(rap_200_sw, 28, switch_sound)
end

function vsu_work()
    if (get(vsu_200_sw) > 0.5 and vsu_state == 0) then
        vsu_state = 1
    end
    if (get(vsu_200_sw) < 0.5 and vsu_state == 1) then
        vsu_state = 0
    end

    if vsu_state == 1 then
        set(vsu_200_lit, 1)
        vsu_amp = get(vsu_sim_amp) / 3
    else
        set(vsu_200_lit, 0)
        vsu_amp = 0
    end
end

function vsu_200_amp_get()
    if vsu_amp_cv < vsu_amp then
        vsu_amp_cv = vsu_amp_cv + 1
        set(vsu_200_amps, vsu_amp_cv)
    else
        vsu_amp_cv = vsu_amp_cv - 1
        set(vsu_200_amps, vsu_amp_cv)
    end
    local vnh = vsu_amp - vsu_amp_cv
    if ((vnh <= 1 and vnh >= 0) or (vnh >= -1 and vnh <= 0)) then 
        set(vsu_200_amps, vsu_amp)
    end
end