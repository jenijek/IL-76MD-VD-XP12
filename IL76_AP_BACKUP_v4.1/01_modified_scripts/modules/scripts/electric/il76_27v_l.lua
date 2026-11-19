defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_l_current", globalPropertyfae("sim/cockpit2/electrical/bus_load_amps", 1))

Cdref("sh27_12","km/sh27_12");
Cdref("sh27_12_volts","km/sh27_12_volts");

defineProperty("akb1_voltage", globalPropertyfae("sim/cockpit2/electrical/battery_voltage_indicated_volts", 1))
defineProperty("akb2_voltage", globalPropertyfae("sim/cockpit2/electrical/battery_voltage_indicated_volts", 2))
defineProperty("sim_bat1", globalPropertyfae("sim/cockpit2/electrical/battery_on", 1))
defineProperty("sim_bat2", globalPropertyfae("sim/cockpit2/electrical/battery_on", 2))

sh27_12_up = sasl.createCommand ( "km/sh27_12_up" , "sh27_12_up" )
sh27_12_down = sasl.createCommand ( "km/sh27_12_down" , "sh27_12_down" )

Cdref("vsu27v_switch", "pnv/button/vsu27v_switch")
dr_f("vsu27v_sim", "sim/cockpit2/electrical/APU_generator_on")
Cdref("vsu27v_lit", "pnv/vsu")
dr_f("vsu27v_apu_run", "sim/cockpit/engine/APU_running")
Cdref("vsu27v_current", "pnv/vsu27v_amps")
dr_f("vsu27v_sim_amp", "sim/cockpit2/electrical/APU_generator_amps")

local vsu_amp = 0
local vsu_amp_cv = 0
local vsu_state = 0

local akb_l_voltage = 0

local switch_sound = loadSample('metal_switch.wav')
local rot_sound = loadSample('rot_click.wav')

local sh_27_12_cv = 0;
local sh_27_12_tv = 0;

local sh_27_12_sel = 0

function update()
    sh27_select()
    sh27_get_volts()
    vsu_work()
    vsu_lamp()
    vsu_amp_get()

    fittings_sound_function(vsu27v_switch, 15, switch_sound)
    wrap_sound_function(sh27_12, 16, rot_sound)
end

function vsu_lamp()
    if (get(vsu27v_apu_run) == 1 and vsu_state == 1) then
        set(vsu27v_lit, 1)
    else
        set(vsu27v_lit, 0)
    end    
end

function vsu_work()
    if (get(vsu27v_switch) > 0.5 and vsu_state == 0) then
        set(vsu27v_sim, 1)
        vsu_state = 1
    end
    if (get(vsu27v_switch) < 0.5 and vsu_state == 1) then
        set(vsu27v_sim, 0)
        vsu_state = 0
    end

    if (get(vsu27v_sim) == 1 and vsu_state == 0) then
        set(vsu27v_switch, 1)
        vsu_state = 1
    end

    if vsu_state == 1 then
        vsu_amp = get(vsu27v_sim_amp)
    else
        vsu_amp = 0
    end
end

function vsu_amp_get()
    if vsu_amp_cv < vsu_amp then
        vsu_amp_cv = vsu_amp_cv + 1
        set(vsu27v_current, vsu_amp_cv)
    else
        vsu_amp_cv = vsu_amp_cv - 1
        set(vsu27v_current, vsu_amp_cv)
    end
    local vnh = vsu_amp - vsu_amp_cv
    if ((vnh <= 1 and vnh >= 0) or (vnh >= -1 and vnh <= 0)) then 
        set(vsu27v_current, vsu_amp)
    end
end

function sh27_select()
    if get(sh27_12) == 9 then 
        sh_27_12_tv = get(bus_27v_l)
    elseif get(sh27_12) == 11 then 
        if vsu_state == 1 then
            sh_27_12_tv = 27.3
        else
            sh_27_12_tv = 0 
        end
    else
        sh_27_12_tv = 0
    end
end

function sh27_get_volts()
    if sh_27_12_cv < sh_27_12_tv then
        sh_27_12_cv = sh_27_12_cv + 1
        set(sh27_12_volts, sh_27_12_cv)
    else
        sh_27_12_cv = sh_27_12_cv - 1
        set(sh27_12_volts, sh_27_12_cv)
    end
    local nh = sh_27_12_tv - sh_27_12_cv
    if ((nh <= 1 and nh >= 0) or (nh >= -1 and nh <= 0)) then 
        set(sh27_12_volts, sh_27_12_tv)
    end
end

function sh27_12_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if (sh_27_12_sel >= 0 and sh_27_12_sel < 11) then 
            sh_27_12_sel = sh_27_12_sel + 1        
        else 
            sh_27_12_sel = 0
        end
        set(sh27_12, sh_27_12_sel)
    end
    return 1
end
    
function sh27_12_down_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if (sh_27_12_sel > 0 and sh_27_12_sel <= 11) then 
            sh_27_12_sel = sh_27_12_sel - 1        
        else 
            sh_27_12_sel = 11
        end
        set(sh27_12, sh_27_12_sel)
    end
    return 1
end

sasl.registerCommandHandler ( sh27_12_up , 0 , sh27_12_up_CommandHandler )
sasl.registerCommandHandler ( sh27_12_down , 0 , sh27_12_down_CommandHandler )