size = {50, 15}

dr_i("avionics_on", "sim/cockpit/electrical/avionics_on")

defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

Cdref("dme2_power", "il-76/radio/dmeII/power")
Cdref("dme2_dist_sel", "il-76/radio/dmeII/dist_sel")

Cdref("dme2_r_dist", "il-76/radio/dmeII/r_dist")

defineProperty("dme2_power_sim", globalPropertyfae("sim/cockpit2/radios/actuators/nav_power", 4))
defineProperty("dme2_dist_nm", globalPropertyfae("sim/cockpit2/radios/indicators/nav_dme_distance_nm", 4))
defineProperty("dme2_frequency_hz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_hz", 4))
defineProperty("dme2_frequency_mhz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_Mhz", 4))
defineProperty("dme2_frequency_khz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_khz", 4))

dme2_fr_mhz_up = sasl.createCommand ( "il-76/radio/dmeII/fr_mhz_left" , "dme2_fr_mhz_left" )
dme2_fr_mhz_dn = sasl.createCommand ( "il-76/radio/dmeII/fr_mhz_right" , "dme2_fr_mhz_right" )
Cdref("dme2_fr_mhz_knob", "il-76/radio/dmeII/fr_mhz_knob")

dme2_fr_khz_up = sasl.createCommand ( "il-76/radio/dmeII/fr_khz_left" , "dme2_fr_khz_left" )
dme2_fr_khz_dn = sasl.createCommand ( "il-76/radio/dmeII/fr_khz_right" , "dme2_fr_khz_right" )
Cdref("dme2_fr_khz_knob", "il-76/radio/dmeII/fr_khz_knob")

dme2_bright_up = sasl.createCommand ( "il-76/radio/dmeII/bright_up" , "dme2_bright_up" )
dme2_bright_dn = sasl.createCommand ( "il-76/radio/dmeII/bright_dn" , "dme2_bright_dn" )
Cdref("dme2_bright_knob", "il-76/radio/dmeII/bright_knob")

dme2_vol_up = sasl.createCommand ( "il-76/radio/dmeII/vol_up" , "dme2_vol_up" )
dme2_vol_dn = sasl.createCommand ( "il-76/radio/dmeII/vol_dn" , "dme2_vol_dn" )
Cdref("dme2_vol_knob", "il-76/radio/dmeII/vol_knob")

set(dme2_power_sim, 0)

local khz = get(dme2_frequency_khz)
local mhz = get(dme2_frequency_mhz)

local vol = 0
local brightnes = 1
local power_on = false
local dme2_p = false

local digital = sasl.gl.loadFont('DigitalNumbers-Regular.ttf')
local clRed = {1.0 , 0.0 , 0.0 , 1.0 }
local clRed_a = {1.0 , 0.0 , 0.0 , 0.05 }

function draw()
    drawAll(components)
    sasl.gl.drawText(digital, -3, 4, "000.00", 14, false, false, TEXT_ALIGN_LEFT, clRed_a)
    if dme2_p then
        sasl.gl.drawText(digital, -3, 4, string.format("%d.%.2d", get(dme2_frequency_mhz), get(dme2_frequency_khz)), 14, false, false, TEXT_ALIGN_LEFT, clRed)
    end
end

function update()     
    if get(dme2_dist_sel) > 0.5 then 
        set(dme2_r_dist, get(dme2_dist_nm) * 1.852)
    else
        set(dme2_r_dist, get(dme2_dist_nm))
    end

    if (get(bus_27v_r) > 0 or get(bus_27v_l) > 0) then 
        power_on = true
    end

    if (get(avionics_on) == 1 and power_on == true) then
        if get(dme2_power) > 0.5 then
            dme2_p = true
            set(dme2_power_sim, 1)
        else
            dme2_p = false
            set(dme2_power_sim, 0)
        end
    else 
        dme2_p = false
        set(dme2_power_sim, 0)
    end
end

function dme2_fr_mhz_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if mhz < 119 then
            mhz = mhz + 1
        else 
            mhz = 108
        end
        set(dme2_frequency_mhz, mhz)
        if get(dme2_fr_mhz_knob) <= 360 then
            set(dme2_fr_mhz_knob, get(dme2_fr_mhz_knob) + 5)
        else
            set(dme2_fr_mhz_knob, 0)
        end
    end
    return 1
end
    
function dme2_fr_mhz_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if mhz > 107 then
            mhz = mhz - 1
        else 
            mhz = 118
        end
        set(dme2_frequency_mhz, mhz)
        if get(dme2_fr_mhz_knob) >= 0 then
            set(dme2_fr_mhz_knob, get(dme2_fr_mhz_knob) - 5)
        else
            set(dme2_fr_mhz_knob, 360)
        end
    end
    return 1
end

function dme2_fr_khz_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if khz < 95 then
            khz = khz + 5
        else 
            khz = 0
        end
        set(dme2_frequency_khz, khz)
        if get(dme2_fr_khz_knob) < 360 then
            set(dme2_fr_khz_knob, get(dme2_fr_khz_knob) + 5)
        else
            set(dme2_fr_khz_knob, 0)
        end
    end
    return 1
end
    
function dme2_fr_khz_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if khz > 0 then
            khz = khz - 5
        else 
            khz = 95
        end
        set(dme2_frequency_khz, khz)
        if get(dme2_fr_khz_knob) > 0 then
            set(dme2_fr_khz_knob, get(dme2_fr_khz_knob) - 5)
        else
            set(dme2_fr_khz_knob, 360)
        end
    end
    return 1
end

function dme2_vol_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if vol < 100 then
            vol = vol + 1
        else
            vol = 100
        end    
        if get(dme2_vol_knob) < 360 then
            set(dme2_vol_knob, get(dme2_vol_knob) + 5)
        else
            set(dme2_vol_knob, 0)
        end
    end
    return 1
end

function dme2_vol_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if vol >= 0 then
            vol = vol - 1
        end    
        if get(dme2_vol_knob) > 0 then
            set(dme2_vol_knob, get(dme2_vol_knob) - 5)
        else
            set(dme2_vol_knob, 360)
        end
    end
    return 1
end

function dme2_bright_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes < 1 then
            brightnes = brightnes + 0.02
        else
            brightnes = 1
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
        if get(dme2_bright_knob) <= 360 then
            set(dme2_bright_knob, get(dme2_bright_knob) + 5)
        else
            set(dme2_bright_knob, 0)
        end
    end
    return 1
end

function dme2_bright_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes > 0.05 then
            brightnes = brightnes - 0.02
        else
            brightnes = 0.05
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
        if get(dme2_bright_knob) >= 0 then
            set(dme2_bright_knob, get(dme2_bright_knob) - 5)
        else
            set(dme2_bright_knob, 360)
        end
    end
    return 1
end

sasl.registerCommandHandler ( dme2_fr_khz_up , 0 , dme2_fr_khz_up_CommandHandler )
sasl.registerCommandHandler ( dme2_fr_khz_dn , 0 , dme2_fr_khz_dn_CommandHandler )

sasl.registerCommandHandler ( dme2_fr_mhz_up , 0 , dme2_fr_mhz_up_CommandHandler )
sasl.registerCommandHandler ( dme2_fr_mhz_dn , 0 , dme2_fr_mhz_dn_CommandHandler )

sasl.registerCommandHandler ( dme2_vol_up , 0 , dme2_vol_up_CommandHandler )
sasl.registerCommandHandler ( dme2_vol_dn , 0 , dme2_vol_dn_CommandHandler )

sasl.registerCommandHandler ( dme2_bright_up , 0 , dme2_bright_up_CommandHandler )
sasl.registerCommandHandler ( dme2_bright_dn , 0 , dme2_bright_dn_CommandHandler )