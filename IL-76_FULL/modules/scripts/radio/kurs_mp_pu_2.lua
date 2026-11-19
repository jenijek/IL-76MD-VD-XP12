size = {50, 15}

dr_i("avionics_on", "sim/cockpit/electrical/avionics_on")

defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

Cdref("kurs_mp_2_power", "il-76/radio/kurs_mp/2/power")
Cdref("kurs_mp_2_dist_sel", "il-76/radio/kurs_mp/2/dist_sel")

dr_f("kurs_mp_2_vol", "sim/cockpit2/radios/actuators/audio_volume_nav2")

defineProperty("kurs_mp_2_power_sim", globalPropertyfae("sim/cockpit2/radios/actuators/nav_power", 2))
defineProperty("kurs_mp_2_dist_nm", globalPropertyfae("sim/cockpit2/radios/indicators/nav_dme_distance_nm", 2))
defineProperty("kurs_mp_2_frequency_hz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_hz", 2))
defineProperty("kurs_mp_2_frequency_mhz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_Mhz", 2))
defineProperty("kurs_mp_2_frequency_khz", globalPropertyfae("sim/cockpit2/radios/actuators/nav_frequency_khz", 2))

kurs_mp_2_fr_mhz_up = sasl.createCommand ( "il-76/radio/kurs_mp/2/fr_mhz_left" , "kurs_mp_2_fr_mhz_left" )
kurs_mp_2_fr_mhz_dn = sasl.createCommand ( "il-76/radio/kurs_mp/2/fr_mhz_right" , "kurs_mp_2_fr_mhz_right" )
Cdref("kurs_mp_2_fr_mhz_knob", "il-76/radio/kurs_mp/2/fr_mhz_knob")

kurs_mp_2_fr_khz_up = sasl.createCommand ( "il-76/radio/kurs_mp/2/fr_khz_left" , "kurs_mp_2_fr_khz_left" )
kurs_mp_2_fr_khz_dn = sasl.createCommand ( "il-76/radio/kurs_mp/2/fr_khz_right" , "kurs_mp_2_fr_khz_right" )
Cdref("kurs_mp_2_fr_khz_knob", "il-76/radio/kurs_mp/2/fr_khz_knob")

kurs_mp_2_bright_up = sasl.createCommand ( "il-76/radio/kurs_mp/2/bright_up" , "kurs_mp_2_bright_up" )
kurs_mp_2_bright_dn = sasl.createCommand ( "il-76/radio/kurs_mp/2/bright_dn" , "kurs_mp_2_bright_dn" )
Cdref("kurs_mp_2_bright_knob", "il-76/radio/kurs_mp/2/bright_knob")

kurs_mp_2_vol_up = sasl.createCommand ( "il-76/radio/kurs_mp/2/vol_up" , "kurs_mp_2_vol_up" )
kurs_mp_2_vol_dn = sasl.createCommand ( "il-76/radio/kurs_mp/2/vol_dn" , "kurs_mp_2_vol_dn" )
Cdref("kurs_mp_2_vol_knob", "il-76/radio/kurs_mp/2/vol_knob")

set(kurs_mp_2_power_sim, 0)

local khz = get(kurs_mp_2_frequency_khz)
local mhz = get(kurs_mp_2_frequency_mhz)

local vol = 0
local brightnes = 1
local power_on = false
local kurs_mp_2_p = false

local digital = sasl.gl.loadFont('DigitalNumbers-Regular.ttf')
local clRed = {1.0 , 0.0 , 0.0 , 1.0 }
local clRed_a = {1.0 , 0.0 , 0.0 , 0.05 }

function draw()
    drawAll(components)
    sasl.gl.drawText(digital, -3, 4, "000.00", 13, false, false, TEXT_ALIGN_LEFT, clRed_a)
    if kurs_mp_2_p then
        sasl.gl.drawText(digital, -3, 4, string.format("%d.%.2d", get(kurs_mp_2_frequency_mhz), get(kurs_mp_2_frequency_khz)), 13, false, false, TEXT_ALIGN_LEFT, clRed)
    end
end

function update()     

    if (get(bus_27v_r) > 0 or get(bus_27v_l) > 0) then 
        power_on = true
    end

    if (get(avionics_on) == 1 and power_on == true) then
        if get(kurs_mp_2_power) > 0.5 then
            kurs_mp_2_p = true
            set(kurs_mp_2_power_sim, 1)
        else
            kurs_mp_2_p = false
            set(kurs_mp_2_power_sim, 0)
        end
    else 
        kurs_mp_2_p = false
        set(kurs_mp_2_power_sim, 0)
    end
end

function kurs_mp_2_fr_mhz_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if mhz < 119 then
            mhz = mhz + 1
        else 
            mhz = 108
        end
        set(kurs_mp_2_frequency_mhz, mhz)
        if get(kurs_mp_2_fr_mhz_knob) <= 360 then
            set(kurs_mp_2_fr_mhz_knob, get(kurs_mp_2_fr_mhz_knob) + 5)
        else
            set(kurs_mp_2_fr_mhz_knob, 0)
        end
    end
    return 1
end
    
function kurs_mp_2_fr_mhz_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if mhz > 107 then
            mhz = mhz - 1
        else 
            mhz = 118
        end
        set(kurs_mp_2_frequency_mhz, mhz)
        if get(kurs_mp_2_fr_mhz_knob) >= 0 then
            set(kurs_mp_2_fr_mhz_knob, get(kurs_mp_2_fr_mhz_knob) - 5)
        else
            set(kurs_mp_2_fr_mhz_knob, 360)
        end
    end
    return 1
end

function kurs_mp_2_fr_khz_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if khz < 95 then
            khz = khz + 5
        else 
            khz = 0
        end
        set(kurs_mp_2_frequency_khz, khz)
        if get(kurs_mp_2_fr_khz_knob) <= 360 then
            set(kurs_mp_2_fr_khz_knob, get(kurs_mp_2_fr_khz_knob) + 5)
        else
            set(kurs_mp_2_fr_khz_knob, 0)
        end
    end
    return 1
end
    
function kurs_mp_2_fr_khz_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if khz > 0 then
            khz = khz - 5
        else 
            khz = 95
        end
        set(kurs_mp_2_frequency_khz, khz)
        if get(kurs_mp_2_fr_khz_knob) >= 0 then
            set(kurs_mp_2_fr_khz_knob, get(kurs_mp_2_fr_khz_knob) - 5)
        else
            set(kurs_mp_2_fr_khz_knob, 360)
        end
    end
    return 1
end

function kurs_mp_2_vol_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if vol < 100 then
            vol = vol + 1
        else
            vol = 100
        end    
        set(kurs_mp_2_vol, vol / 100)
        if get(kurs_mp_2_vol_knob) <= 360 then
            set(kurs_mp_2_vol_knob, get(kurs_mp_2_vol_knob) + 5)
        else
            set(kurs_mp_2_vol_knob, 0)
        end
    end
    return 1
end

function kurs_mp_2_vol_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if vol >= 0 then
            vol = vol - 1
        end    
        set(kurs_mp_2_vol, vol / 100)
        if get(kurs_mp_2_vol_knob) >= 0 then
            set(kurs_mp_2_vol_knob, get(kurs_mp_2_vol_knob) - 5)
        else
            set(kurs_mp_2_vol_knob, 360)
        end
    end
    return 1
end

function kurs_mp_2_bright_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes < 1 then
            brightnes = brightnes + 0.02
        else
            brightnes = 1
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
        if get(kurs_mp_2_bright_knob) <= 360 then
            set(kurs_mp_2_bright_knob, get(kurs_mp_2_bright_knob) + 5)
        else
            set(kurs_mp_2_bright_knob, 0)
        end
    end
    return 1
end

function kurs_mp_2_bright_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes > 0.05 then
            brightnes = brightnes - 0.02
        else
            brightnes = 0.05
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
        if get(kurs_mp_2_bright_knob) >= 0 then
            set(kurs_mp_2_bright_knob, get(kurs_mp_2_bright_knob) - 5)
        else
            set(kurs_mp_2_bright_knob, 360)
        end
    end
    return 1
end

sasl.registerCommandHandler ( kurs_mp_2_fr_khz_up , 0 , kurs_mp_2_fr_khz_up_CommandHandler )
sasl.registerCommandHandler ( kurs_mp_2_fr_khz_dn , 0 , kurs_mp_2_fr_khz_dn_CommandHandler )

sasl.registerCommandHandler ( kurs_mp_2_fr_mhz_up , 0 , kurs_mp_2_fr_mhz_up_CommandHandler )
sasl.registerCommandHandler ( kurs_mp_2_fr_mhz_dn , 0 , kurs_mp_2_fr_mhz_dn_CommandHandler )

sasl.registerCommandHandler ( kurs_mp_2_vol_up , 0 , kurs_mp_2_vol_up_CommandHandler )
sasl.registerCommandHandler ( kurs_mp_2_vol_dn , 0 , kurs_mp_2_vol_dn_CommandHandler )

sasl.registerCommandHandler ( kurs_mp_2_bright_up , 0 , kurs_mp_2_bright_up_CommandHandler )
sasl.registerCommandHandler ( kurs_mp_2_bright_dn , 0 , kurs_mp_2_bright_dn_CommandHandler )