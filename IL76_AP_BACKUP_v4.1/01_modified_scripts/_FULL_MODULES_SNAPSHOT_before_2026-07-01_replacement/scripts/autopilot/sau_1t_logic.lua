-- this is logic of whole autopilot SAU-1t-2b.

-- property table
-- enviroment
dr_f("frame_time", "il76/time/frame_time") -- time for frames
dr_f("flight_time", "sim/time/total_running_time_sec") -- sim time
dr_f("msl_alt", "sim/flightmodel/position/elevation")  -- barometric alt. maybe in feet, maybe in meters.
dr_f("agl_alt", "sim/flightmodel/position/y_agl") -- высота над земной поверхностью, метры (для защиты ниже 400м)
dr_f("baro_press", "sim/weather/barometer_sealevel_inhg")  -- pressire at sea level in.Hg

-- sources
dr_f("trim", "sim/cockpit2/controls/elevator_trim")
Cdref("indicated_roll", "il76/autopilot/indicated_roll")  -- roll from AHZ
Cdref("indicated_pitch", "il76/autopilot/indicated_pitch")  -- pitch from AHZ

defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

defineProperty("obs1", globalPropertyf("sim/cockpit2/radios/actuators/nav1_obs_deg_mag_pilot")) -- OBS course
defineProperty("ias", globalPropertyf("sim/cockpit2/gauges/indicators/airspeed_kts_pilot")) -- indicated airspeed in KTS
defineProperty("mach", globalPropertyf("sim/flightmodel/misc/machno")) -- mach number

dr_f("altitude", "sim/cockpit2/gauges/indicators/altitude_ft_pilot")
dr_f("vvi", "sim/flightmodel/position/vh_ind_fpm")
dr_f("slip", "sim/cockpit2/gauges/indicators/slip_deg")
dr_f("pitch_force", "il76/autopilot/ap_pitch_comm")
dr_f("sim_ap_mode", "sim/cockpit/autopilot/autopilot_mode")

dr_f("joy_pitch", "sim/joystick/yoke_pitch_ratio")
dr_f("joy_roll", "sim/joystick/yoke_roll_ratio")
dr_f("joy_yaw", "sim/joystick/yoke_heading_ratio")

Cdr_i("ap_power", "il76/autopilot/ap_power")

-- switchers
Cdr_i("ap_power_sw", "il76/autopilot/switch/ap_power")  -- power of AP
Cdr_i("ap_power_k", "il76/autopilot/switch/power_k")
Cdr_i("boltanka_on", "il76/autopilot/switch/boltanka_on")  -- power of AP
Cdr_i("boltanka_k", "il76/autopilot/switch/boltanka_k")

-- lights
Cdr_i("aps_on_lit","il76/autopilot/light/aps_on") 
Cdr_i("aps_on_dubl_lit","il76/autopilot/light/aps_on_dubl")
Cdr_i("aps_off_lit","il76/autopilot/light/aps_off")

Cdr_i("vertical_stab_lit","il76/autopilot/light/vertical_stab")
Cdr_i("speed_mah_stab_lit","il76/autopilot/light/speed_mah_stab")
Cdr_i("speed_stab_lit","il76/autopilot/light/speed_stab")

Cdr_i("autothrottle_on_lit","il76/autopilot/light/autothrotte_on")
Cdr_i("autothrottle_on_dubl_lit","il76/autopilot/light/autothrotte_dubl_on")
Cdr_i("autothrottle_off_lit","il76/autopilot/light/autothrotte_off")

Cdr_i("curse_on_lit","il76/autopilot/light/curse_on")
Cdr_i("curse_on_dubl_lit","il76/autopilot/light/curse_dubl_on")
Cdr_i("curse_off_lit","il76/autopilot/light/curse_off")

Cdr_i("roll_on_lit","il76/autopilot/light/roll_on")
Cdr_i("roll_on_dubl_lit","il76/autopilot/light/roll_dubl_on")
Cdr_i("roll_off_lit","il76/autopilot/light/roll_off")

Cdr_i("pitch_on_lit","il76/autopilot/light/pitch_on")
Cdr_i("pitch_on_dubl_lit","il76/autopilot/light/pitch_dubl_on")
Cdr_i("pitch_off_lit","il76/autopilot/light/pitch_off")

Cdr_i("ap_on_lit","il76/autopilot/light/ap_on")
Cdr_i("horizontal_lit","il76/autopilot/light/horizontal")
Cdr_i("vertical_lit","il76/autopilot/light/vertical")

Cdr_i("course_lit","il76/autopilot/light/course")

-- animations
Cdref("aps_on_anim", "il76/autopilot/animation/aps_on")
Cdref("aps_on_dubl_anim", "il76/autopilot/animation/aps_on_dubl")
Cdr_i("aps_off_anim","il76/autopilot/animation/aps_off")

Cdref("autothrottle_on_anim","il76/autopilot/animation/autothrotte_on")
Cdref("autothrottle_on_dubl_anim","il76/autopilot/animation/autothrotte_dubl_on")
Cdref("autothrottle_off_anim", "il76/autopilot/animation/autothrotte_off")

Cdref("curse_on_anim","il76/autopilot/animation/curse_on")
Cdref("curse_on_dubl_anim","il76/autopilot/animation/curse_dubl_on")
Cdref("curse_off_anim","il76/autopilot/animation/curse_off")

Cdref("roll_on_anim","il76/autopilot/animation/roll_on")
Cdref("roll_on_dubl_anim","il76/autopilot/animation/roll_dubl_on")
Cdref("roll_off_anim","il76/autopilot/animation/roll_off")

Cdref("pitch_on_anim","il76/autopilot/animation/pitch_on")
Cdref("pitch_on_dubl_anim","il76/autopilot/animation/pitch_dubl_on")
Cdref("pitch_off_anim","il76/autopilot/animation/pitch_off")

Cdref("ap_on_anim","il76/autopilot/animation/ap_on")
Cdref("horizontal_anim","il76/autopilot/animation/horizontal")
Cdref("vertical_anim","il76/autopilot/animation/vertical")

Cdr_i("vertical_stab_anim","il76/autopilot/animation/vertical_stab")
Cdr_i("speed_mah_stab_anim","il76/autopilot/animation/speed_mah_stab")
Cdr_i("speed_stab_anim","il76/autopilot/animation/speed_stab")

Cdr_i("mode_knob", "il76/autopilot/mode_knob")
Cdr_i("pitch_knob", "il76/autopilot/pitch_knob")
Cdr_i("roll_knob", "il76/autopilot/roll_knob")

-- mode relays
Cdr_i("aps_mode", "il76/autopilot/relay/aps_mode") -- aps mode 0 = off, 1 = main, 2 = altn
Cdr_i("autothrottle_mode", "il76/autopilot/relay/autothrotte_mode") -- autothrottle mode 0 = off, 1 = main, 2 = altn
Cdr_i("curse_mode", "il76/autopilot/relay/curse_mode") -- course mode 0 = off, 1 = main, 2 = altn
Cdr_i("roll_mode", "il76/autopilot/relay/roll_mode") -- roll mode 0 = off, 1 = main, 2 = altn
Cdr_i("pitch_mode", "il76/autopilot/relay/pitch_mode") -- pitch mode 0 = off, 1 = main, 2 = altn

Cdr_i("vertical_stab_mode", "il76/autopilot/relay/vertical_stab_mode") -- 0 = off, 1 = on
Cdr_i("speed_mah_stab_mode", "il76/autopilot/relay/speed_mah_stab_mode") -- 0 = off, 1 = on
Cdr_i("speed_stab_mode", "il76/autopilot/relay/speed_stab_mode") -- 0 = off, 1 = on

dr_i("ap_on", "il76/autopilot/relay/ap_on") -- 0 = off, 1 = on (СОЗДАЁТСЯ в main.lua, здесь только чтение - избегаем circular dependency)
Cdr_i("ap_horizontal_ch", "il76/autopilot/relay/horizontal") -- 0 = off, 1 = on
Cdr_i("ap_vertical_ch", "il76/autopilot/relay/vertical") -- 0 = off, 1 = on

Cdref("ap_mode_selected", "il76/autopilot/ap_mode_selected") -- ap mode selected. 0 = land, 1 = course, 2 = LNAV
Cdref("ap_v_mode_selected", "il76/autopilot/ap_v_mode_selected") -- ap vert mode selected. 0 = stab H, 1 = stab speed, 2 = stab M, 3 = glideslope

-- mode restrictions
Cdr_i("aps_mode_dis", "il76/autopilot/restriction/aps_mode") -- aps mode 0 = passed, 1 = restricted all, 2 = restricted main, 3 = restricted altn
Cdr_i("autothrottle_mode_dis", "il76/autopilot/restriction/autothrotte_mode") -- autothrottle mode 0 = passed,  1 = restricted all, 2 = restricted main, 3 = restricted altn
Cdr_i("curse_mode_dis", "il76/autopilot/restriction/curse_mode") -- course mode 0 = passed,  1 = restricted all, 2 = restricted main, 3 = restricted altn
Cdr_i("roll_mode_dis", "il76/autopilot/restriction/roll_mode") -- roll mode 0 = passed,  1 = restricted all, 2 = restricted main, 3 = restricted altn
Cdr_i("pitch_mode_dis", "il76/autopilot/restriction/pitch_mode") -- pitch mode 0 = passed,  1 = restricted all, 2 = restricted main, 3 = restricted altn

-- controls
Cdref("ap_pitch_reach", "il76/autopilot/ap_pitch_reach") -- pitch needed
Cdref("ap_roll_reach", "il76/autopilot/ap_roll_reach") -- roll needed
Cdref("ap_prev_roll", "il76/autopilot/ap_prev_roll") -- prev frame roll
Cdref("ap_prev_pitch", "il76/autopilot/ap_prev_pitch") -- prev frame pitch
Cdref("needed_msl_alt", "il76/autopilot/needed_msl_alt") -- needed barometric alt
Cdref("prev_msl_alt", "il76/autopilot/prev_msl_alt") -- prev barometric alt
Cdref("pitch_balance", "il76/autopilot/pitch_balance") -- тангаж в момент включения режима H
Cdref("needed_speed", "il76/autopilot/needed_speed") -- необходимая скорость для автомата тяги
Cdref("needed_speed_pitch", "il76/autopilot/needed_speed_pitch") -- необходимая скорость для стабилизации через тангаж
Cdref("needed_mah_speed_pitch", "il76/autopilot/needed_mah_speed_pitch") -- необходимая число Маха для стабилизации через тангаж
Cdr_i("ap_roll_power", "il76/autopilot/ap_roll_power")  -- power for aileron mechanic
Cdr_i("ap_pitch_power", "il76/autopilot/ap_pitch_power")  -- power for elevator mechanic
Cdr_i("ap_pitch_FDM", "il76/autopilot/ap_pitch_FDM")  -- pitch only to FD
Cdr_i("ap_hdg_power", "il76/autopilot/ap_hdg_power")  -- power for rudder mechanic
Cdref("yaw_spd", "il76/autopilot/ap_yaw_spd") -- current yaw speed deg/sec
dr_i("altitude_mode_sim", "sim/cockpit2/autopilot/altitude_mode") -- 0 off 2 on not writable
dr_i("VS_hold_sim", "sim/cockpit2/autopilot/vvi_status") -- 0 off 2 on not writable
dr_i("ALT_hold_sim", "sim/cockpit2/autopilot/altitude_hold_status") -- 0 off 2 on not writable
dr_i("pitch_hold_sim", "sim/cockpit2/autopilot/pitch_status") -- 0 off 2 on not writable
dr_i("roll_hold_sim", "sim/cockpit2/autopilot/roll_status") -- 0 off 2 on not writable
dr_i("GS_hold_sim", "sim/cockpit2/autopilot/glideslope_status") -- 0 off 2 on not writable
dr_i("bank_angle_mode", "sim/cockpit2/autopilot/bank_angle_mode") -- 5 for nav mode, 4 for approach mode
Cdr_i("ap_trim", "il76/autopilot/switch/ap_trim") -- use trimmer of AP
dr_f("sim_pitch_now", "sim/flightmodel/position/theta") -- real pitch

-- датарефы для защит АП (отключение по РЛЭ САУ-1Т-2Б)
dr_f("ap_prot_roll", "sim/flightmodel/position/phi") -- текущий крен, для защиты ±30±5°
dr_i("ap_prot_rv_arms", "il76/bustery/arms_rv_active") -- АРМ РВ исправно (0-3), для защиты по бустерам
dr_f("ap_prot_ias", "sim/flightmodel/position/indicated_airspeed") -- приборная скорость км/ч, для защиты 600+20/-10
dr_f("ap_prot_ny", "sim/flightmodel/forces/g_nrml") -- вертикальная перегрузка (g), для защиты по перегрузке
dr_f("ap_prot_alpha", "sim/flightmodel/position/alpha") -- угол атаки, град, для защиты по АУАСП
dr_f("ap_prot_alpha_crit", "sim/aircraft/overflow/acf_stall_warn_alpha") -- критический угол атаки (акр) модели

-- other states

dr_f("flap_status", "il76/flaps/flaps") -- угол выпуска закрылков

defineProperty("gear1def", globalPropertyf("sim/flightmodel/movingparts/gear1def")) -- положение шасси. 0 - убрано, 1 - выпущено
defineProperty("gear2def", globalPropertyf("sim/flightmodel/movingparts/gear2def"))
defineProperty("gear3def", globalPropertyf("sim/flightmodel/movingparts/gear3def"))
defineProperty("gear4def", globalPropertyf("sim/flightmodel/movingparts/gear4def"))
defineProperty("gear5def", globalPropertyf("sim/flightmodel/movingparts/gear5def"))

defineProperty("nav1_vdef_dot", globalPropertyf("sim/cockpit2/radios/indicators/nav1_vdef_dots_pilot")) -- ILS glideslope deviation
defineProperty("gs_flag", globalPropertyf("sim/cockpit/radios/nav1_CDI"))  -- glideslope flag. 0 - flag is shown

-- failures
dr_i("ail_fail", "sim/operation/failures/rel_trim_ail")  -- aileron trim fail
dr_i("elev_fail", "sim/operation/failures/rel_trim_elv")  -- elevator trim fail

dr_i("ail_servo", "sim/operation/failures/rel_servo_ailn")  -- aileron trim fail
dr_i("elev_servo", "sim/operation/failures/rel_servo_elev")  -- elevator trim fail
dr_i("rudd_serv", "sim/operation/failures/rel_servo_rudd")  -- rudder trim fail
dr_i("thro_serv", "sim/operation/failures/rel_servo_thro")  -- throttle fail

Cdref("PF_ApbuttonState", "il76/autopilot_state_PF_ApbuttonState")
Cdref("FO_ApbuttonState", "il76/autopilot_state_FO_ApbuttonState")

-- local variables
local power_on_27v = false

-- and_vars
local aps_mode_temp = 0
local aps_mode_rest = 0

local autothrottle_mode_temp = 0
local autothrottle_mode_rest = 0

local curse_mode_temp = 0
local curse_mode_rest = 0

local roll_mode_temp = 0
local roll_mode_rest = 0

local pitch_mode_temp = 0
local pitch_mode_rest = 0

local max_roll_angle = 30 -- ограничение по крену от рукоятки управления креном

-- sounds
    local switch_sound = loadSample('metal_switch.wav')
    local cap_sound = loadSample('cap.wav')
    local autopilot_disconnect_sound = loadSample('autopilot_disco.wav')

-- comands

    -- aps
aps_on_button_com = sasl.createCommand ( "il76/autopilot/aps_on_button" , "APS on button" )
aps_on_dubl_button_com = sasl.createCommand ( "il76/autopilot/aps_on_dubl_button" , "APS alternate on button" )
aps_off_button_com = sasl.createCommand ( "il76/autopilot/aps_off_button" , "APS off button" )

-- НОВАЯ КОМАНДА: аварийное отключение АП главным тумблером (ap_power_sw),
-- для назначения на клавиатуру/джойстик (Settings -> Keyboard/Joystick
-- в X-Plane, искать "APS off / autopilot main switch off").
-- Срабатывает на нажатие, выключает тумблер ap_power_sw -> ap_power=0 ->
-- power_off() полностью отключит АП (как кнопкой на панели САУ-1Т-2).
ap_main_off_button_com = sasl.createCommand ( "il76/autopilot/ap_main_off_button" , "Autopilot main switch off (disconnect)" )
function ap_main_off_button_com_handler(phase)
    if phase == SASL_COMMAND_BEGIN then
        set(ap_power_sw, 0)
    end
    return 1
end
registerCommandHandler(ap_main_off_button_com, 0, ap_main_off_button_com_handler)

function aps_on_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
    if phase == SASL_COMMAND_BEGIN then
        set(aps_on_anim, 1)
        aps_mode_rest = 1
        aps_switch(1)
    elseif phase == SASL_COMMAND_END then        
        set(aps_on_anim, 0)
        aps_mode_temp = 1 
    end
return 0
end

function aps_on_dubl_button_com_handler(phase)
    if phase == SASL_COMMAND_BEGIN then   
        set(aps_on_dubl_anim, 1)    
        aps_mode_rest = 1     
        aps_switch(2)
    elseif phase == SASL_COMMAND_END then        
        set(aps_on_dubl_anim, 0)
        aps_mode_temp = 2 
    end
return 0
end

function aps_off_button_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then
            set(aps_off_anim, 1)
            aps_mode_rest = 1
            aps_switch(0)            
        elseif phase == SASL_COMMAND_END then      
            set(aps_off_anim, 0)         
            aps_mode_temp = 0
            if  get(aps_off_lit) == 1 then set(aps_off_lit, 0) end
        end
return 0
end

registerCommandHandler(aps_on_button_com, 0, aps_on_button_com_handler)
registerCommandHandler(aps_on_dubl_button_com, 0, aps_on_dubl_button_com_handler)
registerCommandHandler(aps_off_button_com, 0, aps_off_button_com_handler)

    -- autothrottle
    autothrottle_on_button_com = sasl.createCommand ( "il76/autopilot/autothrotte_on_button" , "autothrottle on button" )
    autothrottle_on_dubl_button_com = sasl.createCommand ( "il76/autopilot/autothrotte_dubl_on_button" , "autothrottle alternate on button" )
    autothrottle_off_button_com = sasl.createCommand ( "il76/autopilot/autothrotte_off_button" , "autothrottle off button" )
    
    function autothrottle_on_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(autothrottle_on_anim, 1)
            autothrottle_mode_rest = 1
            autothrottle_switch(1)
        elseif phase == SASL_COMMAND_END then        
            set(autothrottle_on_anim, 0)
            autothrottle_mode_temp = 1 
        end
    return 0
    end
    
    function autothrottle_on_dubl_button_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then   
            set(autothrottle_on_dubl_anim, 1)    
            autothrottle_mode_rest = 1     
            autothrottle_switch(2)
        elseif phase == SASL_COMMAND_END then        
            set(autothrottle_on_dubl_anim, 0)
            autothrottle_mode_temp = 2 
        end
    return 0
    end
    
    function autothrottle_off_button_com_handler(phase)
            if phase == SASL_COMMAND_BEGIN then                
                set(autothrottle_off_anim, 1)
                autothrottle_mode_rest = 1
                autothrottle_switch(0)                
            elseif phase == SASL_COMMAND_END then      
                set(autothrottle_off_anim, 0)         
                autothrottle_mode_temp = 0
                if  get(autothrottle_off_lit) == 1 then set(autothrottle_off_lit, 0) end
            end
    return 0
    end

registerCommandHandler(autothrottle_on_button_com, 0, autothrottle_on_button_com_handler)
registerCommandHandler(autothrottle_on_dubl_button_com, 0, autothrottle_on_dubl_button_com_handler)
registerCommandHandler(autothrottle_off_button_com, 0, autothrottle_off_button_com_handler)

    -- curse
    curse_on_button_com = sasl.createCommand ( "il76/autopilot/curse_on_button" , "curse on button" )
    curse_on_dubl_button_com = sasl.createCommand ( "il76/autopilot/curse_dubl_on_button" , "curse alternate on button" )
    curse_off_button_com = sasl.createCommand ( "il76/autopilot/curse_off_button" , "curse off button" )
    
    function curse_on_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(curse_on_anim, 1)
            curse_mode_rest = 1
            curse_switch(1)
        elseif phase == SASL_COMMAND_END then        
            set(curse_on_anim, 0)
            curse_mode_temp = 1 
        end
    return 0
    end
    
    function curse_on_dubl_button_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then   
            set(curse_on_dubl_anim, 1)    
            curse_mode_rest = 1     
            curse_switch(2)
        elseif phase == SASL_COMMAND_END then        
            set(curse_on_dubl_anim, 0)
            curse_mode_temp = 2 
        end
    return 0
    end
    
    function curse_off_button_com_handler(phase)
            if phase == SASL_COMMAND_BEGIN then
                set(curse_off_anim, 1)
                curse_mode_rest = 1
                curse_switch(0)                
            elseif phase == SASL_COMMAND_END then      
                set(curse_off_anim, 0)         
                curse_mode_temp = 0
                if  get(curse_off_lit) == 1 then set(curse_off_lit, 0) end
            end
    return 0
    end
    
    registerCommandHandler(curse_on_button_com, 0, curse_on_button_com_handler)
    registerCommandHandler(curse_on_dubl_button_com, 0, curse_on_dubl_button_com_handler)
    registerCommandHandler(curse_off_button_com, 0, curse_off_button_com_handler)

        -- roll
roll_on_button_com = sasl.createCommand ( "il76/autopilot/roll_on_button" , "roll on button" )
roll_on_dubl_button_com = sasl.createCommand ( "il76/autopilot/roll_dubl_on_button" , "roll alternate on button" )
roll_off_button_com = sasl.createCommand ( "il76/autopilot/roll_off_button" , "roll off button" )

function roll_on_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
    if phase == SASL_COMMAND_BEGIN then
        set(roll_on_anim, 1)
        roll_mode_rest = 1
        roll_switch(1)
    elseif phase == SASL_COMMAND_END then        
        set(roll_on_anim, 0)
        roll_mode_temp = 1 
    end
return 0
end

function roll_on_dubl_button_com_handler(phase)
    if phase == SASL_COMMAND_BEGIN then   
        set(roll_on_dubl_anim, 1)    
        roll_mode_rest = 1     
        roll_switch(2)
    elseif phase == SASL_COMMAND_END then        
        set(roll_on_dubl_anim, 0)
        roll_mode_temp = 2 
    end
return 0
end

function roll_off_button_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then
            set(roll_off_anim, 1)
            roll_mode_rest = 1
            roll_switch(0)            
        elseif phase == SASL_COMMAND_END then      
            set(roll_off_anim, 0)         
            roll_mode_temp = 0
            if  get(roll_off_lit) == 1 then set(roll_off_lit, 0) end
        end
return 0
end

registerCommandHandler(roll_on_button_com, 0, roll_on_button_com_handler)
registerCommandHandler(roll_on_dubl_button_com, 0, roll_on_dubl_button_com_handler)
registerCommandHandler(roll_off_button_com, 0, roll_off_button_com_handler)

    -- pitch
    pitch_on_button_com = sasl.createCommand ( "il76/autopilot/pitch_on_button" , "pitch on button" )
    pitch_on_dubl_button_com = sasl.createCommand ( "il76/autopilot/pitch_dubl_on_button" , "pitch alternate on button" )
    pitch_off_button_com = sasl.createCommand ( "il76/autopilot/pitch_off_button" , "pitch off button" )
    
    function pitch_on_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(pitch_on_anim, 1)
            pitch_mode_rest = 1
            pitch_switch(1)
        elseif phase == SASL_COMMAND_END then        
            set(pitch_on_anim, 0)
            pitch_mode_temp = 1 
        end
    return 0
    end
    
    function pitch_on_dubl_button_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then   
            set(pitch_on_dubl_anim, 1)    
            pitch_mode_rest = 1     
            pitch_switch(2)
        elseif phase == SASL_COMMAND_END then        
            set(pitch_on_dubl_anim, 0)
            pitch_mode_temp = 2 
        end
    return 0
    end
    
    function pitch_off_button_com_handler(phase)
            if phase == SASL_COMMAND_BEGIN then
                set(pitch_off_anim, 1)
                pitch_switch(0)                
            elseif phase == SASL_COMMAND_END then      
                set(pitch_off_anim, 0)         
                pitch_mode_temp = 0
                if  get(pitch_off_lit) == 1 then set(pitch_off_lit, 0) end
            end
    return 0
    end
    
    registerCommandHandler(pitch_on_button_com, 0, pitch_on_button_com_handler)
    registerCommandHandler(pitch_on_dubl_button_com, 0, pitch_on_dubl_button_com_handler)
    registerCommandHandler(pitch_off_button_com, 0, pitch_off_button_com_handler)


    --- autopilot engage

    autopilot_on_com = sasl.createCommand ("il76/autopilot/ap_on_button" , "autopilot engage")

    function autopilot_on_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(ap_on_anim, 1)
            ap_on_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(ap_on_anim, 0)
        end
    return 0
    end

    registerCommandHandler(autopilot_on_com, 0, autopilot_on_com_handler)

    -- autopilot disengage (НОВАЯ команда - для назначения на клавиатуру/
    -- джойстик, по запросу пилота: "назначить кнопку на отключение АП")
    -- Вызывает ту же power_off(), что и все защиты АП - полное штатное
    -- отключение (лампы гаснут, звук, штурвал/педали не "доигрывают").

    autopilot_off_com = sasl.createCommand ("il76/autopilot/ap_off_button" , "autopilot disengage")

    function autopilot_off_com_handler(phase)
        if phase == SASL_COMMAND_BEGIN then
            power_off()
        end
    return 0
    end

    registerCommandHandler(autopilot_off_com, 0, autopilot_off_com_handler)

    -- roll_knob_dn

    roll_left_com = sasl.createCommand ("il76/autopilot/roll_knob_dn" , "roll left")
    roll_right_com = sasl.createCommand ("il76/autopilot/roll_knob_up" , "roll right")
    roll_center_com = sasl.createCommand ("il76/autopilot/pitch_center", "roll center")

    function roll_left_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN and get(ap_roll_reach) > -max_roll_angle then
            set(ap_roll_reach, get(roll_knob) - 1)
            set(horizontal_lit, 0)
            set(ap_horizontal_ch, 0)
            set(roll_knob, get(ap_roll_reach))
        end
    return 0
    end
    function roll_right_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN and get(ap_roll_reach) < max_roll_angle then
            set(ap_roll_reach, get(roll_knob) + 1)
            set(horizontal_lit, 0)
            set(ap_horizontal_ch, 0)
            set(roll_knob, get(ap_roll_reach))
        end
    return 0
    end
    function roll_center_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(ap_roll_reach, 0)
            set(horizontal_lit, 0)
            set(ap_horizontal_ch, 0)
            set(roll_knob, get(ap_roll_reach))
        end
    return 0
    end

    registerCommandHandler(roll_left_com, 0,roll_left_com_handler)
    registerCommandHandler(roll_right_com, 0, roll_right_com_handler)
    registerCommandHandler(roll_center_com, 0, roll_center_com_handler)

    course_left_com = sasl.createCommand ("il76/autopilot/course_knob_dn" , "course left")
    course_right_com = sasl.createCommand ("il76/autopilot/course_knob_up" , "course right")

    function course_left_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN and get(ap_roll_reach) > -max_roll_angle then
            current_land_crs = get(obs1)
            if(current_land_crs == 0) then
                current_land_crs = 360
            end
            set(obs1, current_land_crs - 1)
        end
    return 0
    end
    function course_right_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN and get(ap_roll_reach) < max_roll_angle then
            current_land_crs = get(obs1)
            if(current_land_crs == 359) then
                current_land_crs = -1
            end
            set(obs1, current_land_crs + 1)
        end
    return 0
    end

    registerCommandHandler(course_left_com, 0, course_left_com_handler)
    registerCommandHandler(course_right_com, 0, course_right_com_handler)

    pitch_up_com = sasl.createCommand ("il76/autopilot/pitch_up" , "pitch up")
    pitch_dn_com = sasl.createCommand ("il76/autopilot/pitch_dn" , "pitch down")

    function pitch_up_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(ap_pitch_reach, get(ap_pitch_reach) + 0.25)
            set(vertical_stab_lit, 0)
            set(speed_stab_lit, 0)
            set(speed_mah_stab_lit, 0)
            set(vertical_lit, 0)
            set(ap_vertical_ch, 0)
            set(pitch_knob, get(pitch_knob) + 1)
        end
    return 0
    end
    function pitch_dn_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(ap_pitch_reach, get(ap_pitch_reach) - 0.25)
            set(vertical_stab_lit, 0)
            set(speed_stab_lit, 0)
            set(speed_mah_stab_lit, 0)
            set(vertical_lit, 0)
            set(ap_vertical_ch, 0)
            set(pitch_knob, get(pitch_knob) - 1)
        end
    return 0
    end

    registerCommandHandler(pitch_up_com, 0, pitch_up_com_handler)
    registerCommandHandler(pitch_dn_com, 0, pitch_dn_com_handler)

    mode_select_up_com = sasl.createCommand ("il76/autopilot/mode_select_dn" , "mode left")
    mode_select_dn_com = sasl.createCommand ("il76/autopilot/mode_select_up" , "mode right")

    function mode_select_up_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            current_mode = get(ap_mode_selected)
            if current_mode > 0 then
                set(ap_mode_selected, current_mode - 1)
                if get(horizontal_lit) > 0 then
                    set(ap_roll_reach, 0)
                end
                set(horizontal_lit, 0)
                set(ap_horizontal_ch, 0)
                set(mode_knob, get(ap_mode_selected))
            end
        end
    return 0
    end
    function mode_select_dn_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            current_mode = get(ap_mode_selected)
            if current_mode < 2 then
                set(ap_mode_selected, current_mode + 1)
                if get(horizontal_lit) > 0 then
                    set(ap_roll_reach, 0)
                end
                set(horizontal_lit, 0)
                set(ap_horizontal_ch, 0)
                set(mode_knob, get(ap_mode_selected))
            end
        end
    return 0
    end
    
    registerCommandHandler(mode_select_up_com, 0, mode_select_up_com_handler)
    registerCommandHandler(mode_select_dn_com, 0, mode_select_dn_com_handler)

    horizontal_button_com = sasl.createCommand ("il76/autopilot/horizontal_button", "horizontal mode engage")

    function horizontal_button_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then

            if(get(roll_knob) ~= 0) then
                return
            end

            set(horizontal_anim, 1)
            horizontal_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(horizontal_anim, 0)
        end
    return 0
    end

    registerCommandHandler(horizontal_button_com, 0, horizontal_button_com_handler)

    h_stab_com = sasl.createCommand ("il76/autopilot/vertical_stab_button", "stab h")

    function h_stab_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(vertical_stab_anim, 1)
            h_stab_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(vertical_stab_anim, 0)
        end
    return 0
    end

    registerCommandHandler(h_stab_com, 0, h_stab_com_handler)

    speed_stab_com = sasl.createCommand ("il76/autopilot/speed_stab_button", "stab speed(pitch)")

    function speed_stab_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(speed_stab_anim, 1)
            speed_stab_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(speed_stab_anim, 0)
        end
    return 0
    end

    registerCommandHandler(speed_stab_com, 0, speed_stab_com_handler)

    speed_mah_stab_com = sasl.createCommand ("il76/autopilot/speed_mah_stab_button", "stab mah(pitch)")

    function speed_mah_stab_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(speed_mah_stab_anim, 1)
            speed_mah_stab_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(speed_mah_stab_anim, 0)
        end
    return 0
    end

    registerCommandHandler(speed_mah_stab_com, 0, speed_mah_stab_com_handler)

    -- il76/autopilot/vertical_button 

    glideslope_com = sasl.createCommand ("il76/autopilot/vertical_button", "glideslope")

    function glideslope_com_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
        if phase == SASL_COMMAND_BEGIN then
            set(vertical_anim, 1)
            vertical_switch(1)
        elseif phase == SASL_COMMAND_END then      
            set(vertical_anim, 0)
        end
    return 0
    end

    registerCommandHandler(glideslope_com, 0, glideslope_com_handler)

set(ap_pitch_FDM, 1)

function update()
	if (get(bus_27v_r) > 22 or get(bus_27v_l) > 22) then 
        power_on_27v = true
    else
        power_on_27v = false
    end

    if power_on_27v then
        pitch_hold_status()
    end

    kns_logic()

    if get(ap_power) == 1 and power_on_27v then 
        aps_control()   
        autothrottle_control() 
        curse_control()
        roll_control()
        pitch_control()
        autopilot_control()
        check_ap_protections()
    else 
        power_off()
    end
end

function pitch_hold_status()    
    if get(ALT_hold_sim) > 0 or get(VS_hold_sim) > 0 or get(GS_hold_sim) > 0 then
        set(ap_pitch_power, 1)
    else
        set(ap_pitch_power, 0)
    end
end

-- cap and switches function
function kns_logic()
    -- caps autowork
    if get(ap_power_k) == 1 then
        set(ap_power_sw, 1)
    end
    if get(boltanka_k) == 0 then
        set(boltanka_on, 0)
    end

    -- power
    if (power_on_27v and get(ap_power_sw) == 1) then
        set(ap_power, 1)
    else
        set(ap_power, 0)
    end

    -- sounds
    fittings_sound_function(ap_power_sw, 701, switch_sound)
    fittings_sound_function(ap_power_k, 702, cap_sound)
    fittings_sound_function(boltanka_on, 703, switch_sound)
	fittings_sound_function(boltanka_k, 704, cap_sound)
end

-- power off
function power_off()
    if get(aps_mode) > 0 then set(aps_mode, 0) end
    if get(autothrottle_mode) > 0 then set(autothrottle_mode, 0) end
    if get(curse_mode) > 0 then set(curse_mode, 0) end
    if get(roll_mode) > 0 then set(roll_mode, 0) end
    if get(pitch_mode) > 0 then set(pitch_mode, 0) end

    if get(aps_on_lit) > 0 then set(aps_on_lit, 0) end
    if get(aps_on_dubl_lit) > 0 then set(aps_on_dubl_lit, 0) end
    if get(aps_off_lit) > 0 then set(aps_off_lit, 0) end
    if get(autothrottle_on_lit) > 0 then set(autothrottle_on_lit, 0) end
    if get(autothrottle_on_dubl_lit) > 0 then set(autothrottle_on_dubl_lit, 0) end
    if get(autothrottle_off_lit) > 0 then set(autothrottle_off_lit, 0) end
    if get(curse_on_lit) > 0 then set(curse_on_lit, 0) end
    if get(curse_on_dubl_lit) > 0 then set(curse_on_dubl_lit, 0) end
    if get(curse_off_lit) > 0 then set(curse_off_lit, 0) end
    if get(roll_on_lit) > 0 then set(roll_on_lit, 0) end
    if get(roll_on_dubl_lit) > 0 then set(roll_on_dubl_lit, 0) end
    if get(roll_off_lit) > 0 then set(roll_off_lit, 0) end
    if get(pitch_on_lit) > 0 then set(pitch_on_lit, 0) end
    if get(pitch_on_dubl_lit) > 0 then set(pitch_on_dubl_lit, 0) end
    if get(pitch_off_lit) > 0 then set(pitch_off_lit, 0) end

    if get(ap_on_lit) > 0 then 
        set(ap_on_lit, 0)
        set(course_lit, 0)
        playSample(autopilot_disconnect_sound)
    end

end

-- ===== ЗАЩИТЫ АП (по РЛЭ САУ-1Т-2Б, см. AP_PROTECTIONS_RLE.md) =====
-- При срабатывании любого порога - полное отключение АП (power_off),
-- как в реальности. Проверяется каждый кадр, только пока АП включён.
local ap_prot_diag_timer = 0

function check_ap_protections()

    -- ===== ОТКЛЮЧЕНО ПО ЗАПРОСУ ПОЛЬЗОВАТЕЛЯ (01.07.2026) =====
    -- Все 5 защит АП (скорость/тангаж/перегрузка/угол атаки/крен) +
    -- защита по бустерам РВ отключены явно, независимо от того, как
    -- включён АП (через панель или напрямую командой ap_on).
    -- Код защит ниже сохранён нетронутым на случай, если понадобится
    -- включить обратно — для этого просто удалить/закомментировать
    -- строку "return" сразу под этим комментарием.
    return

    if get(ap_on) ~= 1 then return end

    -- 0. БУСТЕРНАЯ СИСТЕМА: безбустерный режим РВ (0 исправных АРМ) -
    --    АП физически не может управлять рулём высоты без гидроусилителей,
    --    отключается полностью (как и остальные защиты).
    if (get(ap_prot_rv_arms) or 3) <= 0 then
        print("[PROT] СРАБОТАЛА защита: безбустерный режим РВ -> отключение АП")
        power_off()
        return
    end

    ap_prot_diag_timer = ap_prot_diag_timer + get(frame_time)
    if ap_prot_diag_timer >= 2.0 then
        print(string.format(
            "[PROT] IAS=%.0f pitch=%+.1f° ny=%.2f alpha=%.1f° alpha_crit=%.1f° roll=%+.1f° agl=%.0fм",
            get(ap_prot_ias), get(sim_pitch_now), get(ap_prot_ny), get(ap_prot_alpha),
            get(ap_prot_alpha_crit) or -1, get(ap_prot_roll), get(agl_alt)))
        ap_prot_diag_timer = 0
    end

    -- 1. Скорость: ограничение 600 +20/-10 км/ч -> берём нижнюю границу
    --    диапазона (590 км/ч) как порог срабатывания защиты
    if get(ap_prot_ias) > 590 then
        print("[PROT] СРАБОТАЛА защита по скорости -> отключение АП")
        power_off()
        return
    end

    -- 2. Угол тangажа: >20° кабрирование, >10° пикирование
    local pitch_now = get(sim_pitch_now)
    if pitch_now > 20 or pitch_now < -10 then
        print(string.format("[PROT] СРАБОТАЛА защита по тангажу (%.1f°) -> отключение АП", pitch_now))
        power_off()
        return
    end

    -- 3. Вертикальная перегрузка: разные пороги для маршрута и захода
    --    (с высоты 200м по радиовысотомеру - используем agl_alt)
    local ny = get(ap_prot_ny)
    if get(agl_alt) < 200 then
        -- заход на посадку
        if ny < 0.65 or ny > 1.35 then
            print(string.format("[PROT] СРАБОТАЛА защита по перегрузке заход (ny=%.2f) -> отключение АП", ny))
            power_off()
            return
        end
    else
        -- маршрутный полёт
        if ny < 0.5 or ny > 1.5 then
            print(string.format("[PROT] СРАБОТАЛА защита по перегрузке маршрут (ny=%.2f) -> отключение АП", ny))
            power_off()
            return
        end
    end

    -- 4. Угол атаки: критический минус 0.5° (по сигналу АУАСП)
    local alpha_crit = get(ap_prot_alpha_crit)
    if alpha_crit and alpha_crit > 0 and get(ap_prot_alpha) >= (alpha_crit - 0.5) then
        print(string.format("[PROT] СРАБОТАЛА защита по углу атаки (%.1f°) -> отключение АП", get(ap_prot_alpha)))
        power_off()
        return
    end

    -- 5. Крен: ограничение ±30±5° (берём середину диапазона - 32.5°)
    if math.abs(get(ap_prot_roll)) > 32.5 then
        print(string.format("[PROT] СРАБОТАЛА защита по крену (%.1f°) -> отключение АП", get(ap_prot_roll)))
        power_off()
        return
    end

end

-- APS functions
function aps_control()
    if aps_mode_rest == 1 then 
        if aps_mode_temp == 1 then
            if get(aps_mode_dis) == 1 then
                aps_mode_temp = 0
                aps_switch(0)
                set(aps_off_lit, 1)
                aps_mode_rest = 0
            elseif get(aps_mode_dis) == 2 then
                aps_mode_temp = 2
                aps_switch(2)
                aps_mode_rest = 0
            end
        end
        if aps_mode_temp == 2 then
            if get(aps_mode_dis) == 1 then
                aps_mode_temp = 0 
                aps_switch(0)
                set(aps_off_lit, 1)
                aps_mode_rest = 0
            elseif get(aps_mode_dis) == 3 then
                aps_mode_temp = 1
                aps_switch(1)    
                aps_mode_rest = 0        
            end
        end
    else
        set(aps_mode, aps_mode_temp)
    end
end

function aps_switch(mode)
    local on_light = get(aps_on_lit)
    local on_altn_light = get(aps_on_dubl_lit)
    local off_light = get(aps_off_lit)
    if get(ap_power) == 1 then 
        if mode == 1 then
            if on_altn_light == 1 then set(aps_on_dubl_lit, 0) end
            if off_light == 1 then set(aps_off_lit, 0) end
            set(aps_on_lit, 1)        
        elseif mode == 2 then
            if on_light == 1 then set(aps_on_lit, 0) end
            if off_light == 1 then set(aps_off_lit, 0) end
            set(aps_on_dubl_lit, 1) 
        elseif mode == 0 then
            if on_light == 1 then set(aps_on_lit, 0) end
            if on_altn_light == 1 then set(aps_on_dubl_lit, 0) end
            if  off_light == 0 then set(aps_off_lit, 1) end
        end

        set(aps_mode, mode)

    end
end

-- autothrottle functions
function autothrottle_control()

    current_autothrottle_mode = get(autothrottle_mode)
    if(current_autothrottle_mode ~= 1) then
        set(autothrottle_on_lit, 0)
    end
    if(current_autothrottle_mode ~= 2) then
        set(autothrottle_on_dubl_lit, 0)
    end

    if autothrottle_mode_rest == 1 then 
        if autothrottle_mode_temp == 1 then
            if get(autothrottle_mode_dis) == 1 then
                autothrottle_mode_temp = 0
                autothrottle_switch(0)
                set(autothrottle_off_lit, 1)
                autothrottle_mode_rest = 0
            elseif get(autothrottle_mode_dis) == 2 then
                autothrottle_mode_temp = 2
                autothrottle_switch(2)
                autothrottle_mode_rest = 0
            end
        end
        if autothrottle_mode_temp == 2 then
            if get(autothrottle_mode_dis) == 1 then
                autothrottle_mode_temp = 0 
                autothrottle_switch(0)
                set(autothrottle_off_lit, 1)
                autothrottle_mode_rest = 0
            elseif get(autothrottle_mode_dis) == 3 then
                autothrottle_mode_temp = 1
                autothrottle_switch(1)    
                autothrottle_mode_rest = 0        
            end
        end
    else
        set(autothrottle_mode, autothrottle_mode_temp)
    end
end

function autothrottle_switch(mode)
    local on_light = get(autothrottle_on_lit)
    local on_altn_light = get(autothrottle_on_dubl_lit)
    local off_light = get(autothrottle_off_lit)

    set(needed_speed, get(ias) * 1.852)

    if get(ap_power) == 1 then 
        if mode == 1 then
            if on_altn_light == 1 then set(autothrottle_on_dubl_lit, 0) end
            if off_light == 1 then set(autothrottle_off_lit, 0) end
            set(autothrottle_on_lit, 1)        
        elseif mode == 2 then
            if on_light == 1 then set(autothrottle_on_lit, 0) end
            if off_light == 1 then set(autothrottle_off_lit, 0) end
            set(autothrottle_on_dubl_lit, 1) 
        elseif mode == 0 then
            if on_light == 1 then set(autothrottle_on_lit, 0) end
            if on_altn_light == 1 then set(autothrottle_on_dubl_lit, 0) end
            if off_light == 0 then set(autothrottle_off_lit, 1) end
        end

        set(autothrottle_mode, mode)

    end
end

-- curse functions
function curse_control()
    if curse_mode_rest == 1 then 
        if curse_mode_temp == 1 then
            if get(curse_mode_dis) == 1 then
                curse_mode_temp = 0
                curse_switch(0)
                set(curse_off_lit, 1)
                curse_mode_rest = 0
            elseif get(curse_mode_dis) == 2 then
                curse_mode_temp = 2
                curse_switch(2)
                curse_mode_rest = 0
            end
        end
        if curse_mode_temp == 2 then
            if get(curse_mode_dis) == 1 then
                curse_mode_temp = 0 
                curse_switch(0)
                set(curse_off_lit, 1)
                curse_mode_rest = 0
            elseif get(curse_mode_dis) == 3 then
                curse_mode_temp = 1
                curse_switch(1)    
                curse_mode_rest = 0        
            end
        end
    else
        set(curse_mode, curse_mode_temp)
    end
end

function curse_switch(mode)
    local on_light = get(curse_on_lit)
    local on_altn_light = get(curse_on_dubl_lit)
    local off_light = get(curse_off_lit)
    if get(ap_power) == 1 then 
        if mode == 1 then
            if on_altn_light == 1 then set(curse_on_dubl_lit, 0) end
            if off_light == 1 then set(curse_off_lit, 0) end
            set(curse_on_lit, 1)        
        elseif mode == 2 then
            if on_light == 1 then set(curse_on_lit, 0) end
            if off_light == 1 then set(curse_off_lit, 0) end
            set(curse_on_dubl_lit, 1) 
        elseif mode == 0 then
            if on_light == 1 then set(curse_on_lit, 0) end
            if on_altn_light == 1 then set(curse_on_dubl_lit, 0) end
            if off_light == 0 then set(curse_off_lit, 1) end
        end

        set(curse_mode, mode)

    end
end

-- roll functions
function roll_control()
    if roll_mode_rest == 1 then 
        if roll_mode_temp == 1 then
            if get(roll_mode_dis) == 1 then
                roll_mode_temp = 0
                roll_switch(0)
                set(roll_off_lit, 1)
                roll_mode_rest = 0
            elseif get(roll_mode_dis) == 2 then
                roll_mode_temp = 2
                roll_switch(2)
                roll_mode_rest = 0
            end
        end
        if roll_mode_temp == 2 then
            if get(roll_mode_dis) == 1 then
                roll_mode_temp = 0 
                roll_switch(0)
                set(roll_off_lit, 1)
                roll_mode_rest = 0
            elseif get(roll_mode_dis) == 3 then
                roll_mode_temp = 1
                roll_switch(1)    
                roll_mode_rest = 0        
            end
        end
    else
        set(roll_mode, roll_mode_temp)
    end
end

function roll_switch(mode)
    local on_light = get(roll_on_lit)
    local on_altn_light = get(roll_on_dubl_lit)
    local off_light = get(roll_off_lit)
    if get(ap_power) == 1 then 
        if mode == 1 then
            if on_altn_light == 1 then set(roll_on_dubl_lit, 0) end
            if off_light == 1 then set(roll_off_lit, 0) end
            set(roll_on_lit, 1)        
        elseif mode == 2 then
            if on_light == 1 then set(roll_on_lit, 0) end
            if off_light == 1 then set(roll_off_lit, 0) end
            set(roll_on_dubl_lit, 1) 
        elseif mode == 0 then
            if on_light == 1 then set(roll_on_lit, 0) end
            if on_altn_light == 1 then set(roll_on_dubl_lit, 0) end
            if off_light == 0 then set(roll_off_lit, 1) end
        end

        set(roll_mode, mode)

    end

end

-- pitch functions
function pitch_control()
    if pitch_mode_rest == 1 then 
        if pitch_mode_temp == 1 then
            if get(pitch_mode_dis) == 1 then
                pitch_mode_temp = 0
                pitch_switch(0)
                set(pitch_off_lit, 1)
                pitch_mode_rest = 0
            elseif get(pitch_mode_dis) == 2 then
                pitch_mode_temp = 2
                pitch_switch(2)
                pitch_mode_rest = 0
            end
        end
        if pitch_mode_temp == 2 then
            if get(pitch_mode_dis) == 1 then
                pitch_mode_temp = 0 
                pitch_switch(0)
                set(pitch_off_lit, 1)
                pitch_mode_rest = 0
            elseif get(pitch_mode_dis) == 3 then
                pitch_mode_temp = 1
                pitch_switch(1)    
                pitch_mode_rest = 0        
            end
        end
    else
        set(pitch_mode, pitch_mode_temp)
    end
end

function pitch_switch(mode)
    local on_light = get(pitch_on_lit)
    local on_altn_light = get(pitch_on_dubl_lit)
    local off_light = get(pitch_off_lit)
    if get(ap_power) == 1 then 
        if mode == 1 then
            if on_altn_light == 1 then set(pitch_on_dubl_lit, 0) end
            if off_light == 1 then set(pitch_off_lit, 0) end
            set(pitch_on_lit, 1)        
        elseif mode == 2 then
            if on_light == 1 then set(pitch_on_lit, 0) end
            if off_light == 1 then set(pitch_off_lit, 0) end
            set(pitch_on_dubl_lit, 1) 
        elseif mode == 0 then
            if on_light == 1 then set(pitch_on_lit, 0) end
            if on_altn_light == 1 then set(pitch_on_dubl_lit, 0) end
            if off_light == 0 then set(pitch_off_lit, 1) end
        end

        set(pitch_mode, mode)

    end
end

--autopilot control

function autopilot_control()

    if(get(roll_mode) ~= 0 or get(curse_mode) ~= 0 or get(pitch_mode) ~= 0 or get(autothrottle_mode) ~= 0 or get(aps_mode) ~= 0) then
        set(ap_on_lit, 1)
        set(ap_on, 1)
    else
        set(ap_on_lit, 0)   
        set(ap_on, 0)
        set(course_lit, 0)
    end

    if get(ap_v_mode_selected) ~= 0 or get(ap_vertical_ch) == 0 or get(pitch_mode) == 0 then
        set(vertical_stab_lit, 0)
    end
    if get(ap_v_mode_selected) ~= 1 or get(ap_vertical_ch) == 0 or get(pitch_mode) == 0 then
        set(speed_stab_lit, 0)
    end
    if get(ap_v_mode_selected) ~= 2 or get(ap_vertical_ch) == 0 or get(pitch_mode) == 0 then
        set(speed_mah_stab_lit, 0)
    end
    if get(ap_v_mode_selected) ~= 3 or get(ap_vertical_ch) == 0 or get(pitch_mode) == 0 then
        set(vertical_lit, 0)
    end

    if(get(roll_mode) == 0) then
        set(roll_on_lit, 0)
        set(roll_on_dubl_lit, 0)
    end

    if(get(pitch_mode) == 0) then
        set(pitch_on_lit, 0)
        set(pitch_on_dubl_lit, 0)
    end

    if(get(curse_mode) == 0) then
        set(curse_on_lit, 0)
        set(curse_on_dubl_lit, 0)
    end

    if get(ap_on) == 1 then

        if(get(ap_horizontal_ch) == 0 and get(roll_mode) ~= 0) then
            set(course_lit, 1)
        else
            set(course_lit, 0)
        end

        -- ВАЖНО: порог поднят с 0.1 до 0.95 потому что АП теперь сам пишет
        -- в sim/joystick/yoke_*_ratio через override_joystick. Низкий порог
        -- вызывал самоотключение каналов сразу после включения.
        -- 0.95 ≈ почти полное отклонение штурвала = реальное вмешательство пилота.
        if math.abs(get(joy_yaw)) >= 0.95 and get(curse_mode) ~= 0 then
            set(curse_mode, 0)
            playSample(autopilot_disconnect_sound)
        end

        if math.abs(get(joy_pitch)) >= 0.95 and get(pitch_mode) ~= 0 then
            set(vertical_stab_lit, 0)
            set(speed_stab_lit, 0)
            set(speed_mah_stab_lit, 0)
            set(vertical_lit, 0)
            set(ap_vertical_ch, 0)
            set(pitch_mode, 0)
            playSample(autopilot_disconnect_sound)
        end

        if math.abs(get(joy_roll)) >= 0.95 and get(roll_mode) ~= 0 then
            set(horizontal_lit, 0)
            set(ap_horizontal_ch, 0)
            set(roll_mode, 0)
            playSample(autopilot_disconnect_sound)
        end

        if(get(ap_v_mode_selected) == 0 and get(ap_vertical_ch) == 1 and get(ap_horizontal_ch) == 1 and get(ap_mode_selected) == 0) then -- если включена стабилизация высоты и захвачен курс ILS...


            if(get(flap_status) >= 42 and get(gear1def) == 1 and get(gear2def) == 1 and get(gear3def) == 1 and get(gear4def) == 1 and get(gear5def) == 1) then -- и если закрылки выпущены полностью (>=42°), и все шасси выпущены...


                if math.abs(get(nav1_vdef_dot)) < 0.7 and get(gs_flag) == 1 then -- и мы можем захватить глиссаду...

                    vertical_switch(1) -- захватываем глиссаду.

                end


            end

        end


    end
end

function ap_on_switch(mode)
    if get(ap_power) == 1 then

        -- ЗАЩИТА: запрет включения АП ниже 400м над земной поверхностью.
        -- Если высота меньше порога - АП не включается вообще (каналы
        -- не активируются), как требует РЛЭ для безопасного применения АП.
        if mode == 1 and get(agl_alt) < 400 then
            return
        end

        if get(pitch_mode) == 0 then 
            pitch_switch(1)
            pitch_mode_rest = 1
        end
        if get(roll_mode) == 0 then 
            roll_switch(1)
            roll_mode_rest = 1
        end
        if get(curse_mode) == 0 then
            curse_switch(1)
            curse_mode_rest = 1
        end
    end
end

function horizontal_switch(mode)
    if get(ap_power) == 1 and get(ap_on) == 1 then 
        set(horizontal_lit, 1)
        set(ap_horizontal_ch, 1)
    end
end

function h_stab_switch(mode)
    if get(ap_power) == 1 and get(ap_on) == 1 then
        set(vertical_stab_lit, 1)
        set(needed_msl_alt, ((get(msl_alt) * 3.28083) + (29.92 - get(baro_press)) * 1000) * 0.3048)
        set(ap_vertical_ch, 1)
        set(ap_v_mode_selected, 0)
    end
end

function speed_stab_switch(mode)
    if get(ap_power) == 1 and get(ap_on) == 1 then
        set(speed_stab_lit, 1)
        set(needed_speed_pitch, get(ias) * 1.852)
        set(pitch_balance, get(sim_pitch_now))
        set(ap_vertical_ch, 1)
        set(ap_v_mode_selected, 1)
    end
end

function speed_mah_stab_switch(mode)
    if get(ap_power) == 1 and get(ap_on) == 1 then
        set(speed_mah_stab_lit, 1)
        set(needed_mah_speed_pitch, get(mach))
        set(pitch_balance, get(sim_pitch_now))
        set(ap_vertical_ch, 1)
        set(ap_v_mode_selected, 2)
    end
end

function vertical_switch(mode)
    if get(ap_power) == 1 and get(ap_on) == 1 then

        if(get(gs_flag) == 0) then
            return
        end

        set(vertical_lit, 1)
        set(pitch_balance, get(sim_pitch_now))
        set(ap_vertical_ch, 1)
        set(ap_v_mode_selected, 3)
    end
end