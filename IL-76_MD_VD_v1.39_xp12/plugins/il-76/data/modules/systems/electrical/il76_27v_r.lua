defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))
defineProperty("bus_27v_r_current", globalPropertyfae("sim/cockpit2/electrical/bus_load_amps", 2))
defineProperty("pl_bus_27v_r_current", globalPropertyfae("sim/cockpit2/electrical/plugin_bus_load_amps", 2))

Cdref("sh27_34_volts","km/sh27_34_volts");
Cdref("sh27_34","km/sh27_34");

defineProperty("akb3_voltage", globalPropertyfae("sim/cockpit2/electrical/battery_voltage_indicated_volts", 3))
defineProperty("akb4_voltage", globalPropertyfae("sim/cockpit2/electrical/battery_voltage_indicated_volts", 4))
defineProperty("sim_bat3", globalPropertyfae("sim/cockpit2/electrical/battery_on", 3))
defineProperty("sim_bat4", globalPropertyfae("sim/cockpit2/electrical/battery_on", 4))


sh27_34_up = sasl.createCommand ( "km/sh27_34_up" , "sh27_34_up" )
sh27_34_down = sasl.createCommand ( "km/sh27_34_down" , "sh27_34_down" )

Cdref("rap_27v_switch", "pnv/button/rap_27v_switch")
Cdref("rap_27v_lit", "pnv/rap")
Cdref("rap_27v_aviable", "il76/elec/rap_27v_aviable")
defineProperty("rap_27v_st_b", globalPropertyfae("sim/cockpit2/electrical/battery_on", 5))
defineProperty("rap_27v_voltage", globalPropertyfae("sim/cockpit2/electrical/battery_voltage_indicated_volts", 5))

local akb_r_voltage = 0

local rap_27v_status = 0
local rap_27v_n_curr = math.random(136, 158)

local switch_sound = loadSample('metal_switch.wav')
local rot_sound = loadSample('rot_click.wav')

local sh_27_34_sel = 0

local sh_27_34_cv = 0
local sh_27_34_tv = 0

set(rap_27v_aviable, 1)
set(rap_27v_st_b, 0)

function update()
    rap27Switch()
    sh27_select()
    sh27_get_volts()
    fittings_sound_function(rap_27v_switch, 17, switch_sound)
    wrap_sound_function(sh27_34, 18, rot_sound)
end

function rap27Switch()
    if (get(rap_27v_switch) > 0.5 and get(rap_27v_aviable) == 1) then
        if rap_27v_status == 0 then
            set(pl_bus_27v_r_current, get(pl_bus_27v_r_current) - rap_27v_n_curr)
            set(rap_27v_lit, 1)
            set(rap_27v_st_b, 1)
            rap_27v_status = 1            
        end
    else
        if rap_27v_status == 1 then
            set(rap_27v_lit, 0)
            set(pl_bus_27v_r_current, get(pl_bus_27v_r_current) + rap_27v_n_curr)
            set(rap_27v_st_b, 0)
            rap_27v_status = 0
        end
    end            
end

function sh27_select()
    
    if sh_27_34_sel == 9 then 
        sh_27_34_tv = get(bus_27v_r)
    elseif sh_27_34_sel == 11 then 
        if get(rap_27v_st_b) == 1 then 
            sh_27_34_tv = get(rap_27v_voltage)
        else
            sh_27_34_tv = 0
        end
    else
        sh_27_34_tv = 0
    end
end

function sh27_get_volts()
    if sh_27_34_cv < sh_27_34_tv then
        sh_27_34_cv = sh_27_34_cv + 1
        set(sh27_34_volts, sh_27_34_cv)
    else
        sh_27_34_cv = sh_27_34_cv - 1
        set(sh27_34_volts, sh_27_34_cv)
    end
    local nh = sh_27_34_tv - sh_27_34_cv
    if ((nh <= 1 and nh >= 0) or (nh >= -1 and nh <= 0)) then 
        set(sh27_34_volts, sh_27_34_tv)
    end
end

function sh27_34_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if (sh_27_34_sel >= 0 and sh_27_34_sel < 11) then 
            sh_27_34_sel = sh_27_34_sel + 1        
        else 
            sh_27_34_sel = 0
        end
        set(sh27_34, sh_27_34_sel)
    end
    return 1
end
    
function sh27_34_down_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if (sh_27_34_sel > 0 and sh_27_34_sel <= 11) then 
            sh_27_34_sel = sh_27_34_sel - 1        
        else 
            sh_27_34_sel = 11
        end
        set(sh27_34, sh_27_34_sel)
    end
    return 1
end

sasl.registerCommandHandler ( sh27_34_up , 0 , sh27_34_up_CommandHandler )
sasl.registerCommandHandler ( sh27_34_down , 0 , sh27_34_down_CommandHandler )