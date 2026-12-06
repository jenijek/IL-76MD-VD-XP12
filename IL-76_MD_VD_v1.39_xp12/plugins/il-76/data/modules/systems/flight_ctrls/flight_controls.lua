-- this is the animation calculations

-- enviroment
dr_f("frame_time", "il76/time/frame_time") -- time for frames
dr_f("airspeed", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")
dr_f("overr", "sim/operation/override/override_control_surfaces") -- override controls

-- controls
dr_f("head_ratio", "sim/flightmodel2/controls/heading_ratio")
dr_f("pitch_ratio", "sim/flightmodel2/controls/pitch_ratio")
dr_f("roll_ratio", "sim/flightmodel2/controls/roll_ratio")

-- ПЕРЕНЕСЕНО в scripts/controls/stabilizer_logic.lua (04.07.2026):
-- elevator_trim, elevator_trim_lit, elevator_trim_value, elevator_trim_sim
dr_f("aileron_trim", "sim/cockpit2/controls/aileron_trim") -- sim roll trimmer
Cdref("aileron_trim_lit", "il76/controls/aileron_trim_light")
dr_f("rudder_trim", "sim/cockpit2/controls/rudder_trim") -- sim yaw trimmer
Cdref("rudder_trim_lit", "il76/controls/rudder_trim_light")

-- wings
dr_f("ail_set_L", "sim/flightmodel/controls/wing1l_ail1def") -- inner aileron left Degrees, positive is trailing-edge down.
dr_f("ail_set_R", "sim/flightmodel/controls/wing1r_ail1def") -- right Degrees, positive is trailing-edge down.
dr_f("spoil_set_L", "sim/flightmodel/controls/wing1l_spo1def") -- left spoiler
dr_f("spoil_set_R", "sim/flightmodel/controls/wing1r_spo1def")
dr_f("spoil2_set_L", "sim/flightmodel/controls/wing2l_spo1def") -- left spoiler
dr_f("spoil2_set_R", "sim/flightmodel/controls/wing2r_spo1def")

-- tail
defineProperty("elevator_L", globalPropertyf("sim/flightmodel/controls/hstab1_elv1def")) -- Degrees, positive is trailing-edge down.
defineProperty("elevator_R", globalPropertyf("sim/flightmodel/controls/hstab2_elv1def")) -- Degrees, positive is trailing-edge down.
defineProperty("rudder", globalPropertyf("sim/flightmodel/controls/vstab1_rud1def"))

-- ПЕРЕНЕСЕНО в scripts/controls/stabilizer_logic.lua (04.07.2026):
-- stab_L, stab_R, stab_position, stab_valve, xp_stab_actual, xp_elevator_trim

-- spoilers
defineProperty("spoil_1", globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 3))
defineProperty("spoil_2", globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 4))
dr_f("speedbrake_ratio","sim/flightmodel2/controls/speedbrake_ratio")
-- АВТОВЫПУСК СПОЙЛЕРОВ при касании (по РЛЭ Ил-76: гасители подъёмной силы
-- и тормозные щитки выпускаются автоматически после приземления).
-- Обжатие стоек шасси (вес на колёсах) - индикатор касания:
-- on_ground - массив int по стойкам (globalPropertyiae, индекс с 1). Носовая=1
defineProperty("gear_on_ground", globalPropertyiae("sim/flightmodel2/gear/on_ground", 1, true))
defineProperty("gear_on_ground2", globalPropertyiae("sim/flightmodel2/gear/on_ground", 2, true))

-- AP mechs
Cdref("ap_roll_comm", "il76/autopilot/ap_roll_comm")
Cdref("ap_pitch_comm", "il76/autopilot/ap_pitch_comm")
dr_i("ap_on_fc", "il76/autopilot/relay/ap_on") -- состояние АП (для отсечения команды АП от штурвала при выключенном АП)
dr_f("flap_status_fc", "il76/flaps/flaps") -- угол закрылков (для ускоренного дотриммирования после изменения конфигурации)
Cdref("ap_yaw_comm", "il76/autopilot/ap_yaw_comm")

-- create and define controls datarefs
Cdref("yoke_pitch", "il76/controls/yoke_pitch")
Cdref("yoke_roll", "il76/controls/yoke_roll")
Cdref("yoke_yaw", "il76/controls/yoke_yaw")
Cdref("hide_yokes", "il76/misc/hide_yokes") -- show/hide yokes

-- electrosystems
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

local power_on_27v = false

set(overr, 0)

local ail_actual_L = 0
local ail_actual_R = 0
local spoil_actual_L = 0
local spoil_actual_R = 0
local elevator_actual = 0
local rudder_actual = 0
local sync_counter = 0
local IAS = (get(airspeed) or 0)
local trimm_infuence = 0;

local passed = (get(frame_time) or 0)

-- ПЕРЕНЕСЕНО в scripts/controls/stabilizer_logic.lua (04.07.2026):
-- stab_SPEED, stab_pos, stab_direction, stab_diag_timer,
-- elevator_trim_direction, elevator_trim_SPEED, elevator_trim_pos,
-- FLAP_BOOST_*, prev_flap_status_fc, stab_command_up/down,
-- stab_up_handler/stab_down_handler, trim_command_up/down,
-- trim_up_handler/trim_down_handler, trimS_command_up/down,
-- trimS_up_handler/trimS_down_handler

toggle_yoke_command = findCommand("sim/operation/toggle_yoke")
function toggle_yoke_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then
		set(hide_yokes, math.abs((get(hide_yokes) or 0) - 1))
	end
return 0
end
registerCommandHandler(toggle_yoke_command, 0, toggle_yoke_handler)

rud_stop_command = findCommand("sim/flight_controls/tail_wheel_lock_toggle")
function rud_stop_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then
		set(rud_stopor, math.abs((get(rud_stopor) or 0) - 1))
	end
return 0
end
registerCommandHandler(rud_stop_command, 0, rud_stop_handler)

-- флаги автоспойлеров (объявлены ДО команд, чтобы команды их видели):
local spoilers_auto_done = false  -- спойлеры уже выпущены/убраны при этом касании
local was_airborne = false        -- самолёт был в воздухе (различие взлёт/посадка)

-- ═══ КОМАНДЫ СПОЙЛЕРОВ (назначаются на клавиши в настройках X-Plane) ═══
-- il76/controls/spoilers_extend  - выпустить, spoilers_retract - убрать,
-- spoilers_toggle - переключить. speedbrake_ratio объявлен выше (стр.39).
spoilers_extend_cmd = sasl.createCommand("il76/controls/spoilers_extend", "Spoilers extend (deploy)")
spoilers_retract_cmd = sasl.createCommand("il76/controls/spoilers_retract", "Spoilers retract (stow)")
spoilers_toggle_cmd = sasl.createCommand("il76/controls/spoilers_toggle", "Spoilers toggle")

function spoilers_extend_handler(phase)
	if phase == 0 then set(speedbrake_ratio, 1.0) end
	return 0
end
function spoilers_retract_handler(phase)
	if phase == 0 then
		set(speedbrake_ratio, 0.0)
		spoilers_auto_done = true  -- пилот убрал вручную - не выпускать авто снова
	end
	return 0
end
function spoilers_toggle_handler(phase)
	if phase == 0 then
		if (get(speedbrake_ratio) or 0) > 0.5 then
			set(speedbrake_ratio, 0.0)
			spoilers_auto_done = true
		else
			set(speedbrake_ratio, 1.0)
		end
	end
	return 0
end
registerCommandHandler(spoilers_extend_cmd, 0, spoilers_extend_handler)
registerCommandHandler(spoilers_retract_cmd, 0, spoilers_retract_handler)
registerCommandHandler(spoilers_toggle_cmd, 0, spoilers_toggle_handler)


function update()
	-- initialise
	set(overr, 0)
    
    if ((get(bus_27v_r) or 0) > 22 or (get(bus_27v_l) or 0) > 22) then 
        power_on_27v = true
    end
    
    passed = get(frame_time)
    
	IAS = get(airspeed)	
	trimm_infuence = math.min(1, math.abs(IAS) / 100)
	
	-- stab_control() и elevator_trim_control() перенесены в
	-- scripts/controls/stabilizer_logic.lua (04.07.2026)
    ailerons_control()
    elevator_control()    
	rudder_control()

	-- АВТОВЫПУСК СПОЙЛЕРОВ при ПОСАДКЕ (по РЛЭ, без ARM).
	-- Спойлеры выходят ТОЛЬКО если самолёт был в воздухе и коснулся земли
	-- на скорости (посадка), а НЕ на стоянке/рулении/разбеге.
	local on_gnd = (get(gear_on_ground) or 0) > 0 or (get(gear_on_ground2) or 0) > 0
	local spd_kmh = (get(airspeed) or 0) * 1.852  -- узлы -> км/ч
	if not on_gnd then
		-- в воздухе: запоминаем что летели, сбрасываем флаг выпуска
		if spd_kmh > 150 then was_airborne = true end
		spoilers_auto_done = false
	else
		-- на земле: выпускаем спойлеры ТОЛЬКО если был полёт (посадка)
		if was_airborne and spd_kmh > 100 and not spoilers_auto_done then
			if (get(speedbrake_ratio) or 0) < 0.99 then
				set(speedbrake_ratio, 1.0)  -- полный выпуск при касании
			end
			spoilers_auto_done = true
		end
		-- сброс флага полёта когда остановились (руление после посадки)
		if spd_kmh < 50 then was_airborne = false end
	end

	set(spoil_1, (get(speedbrake_ratio) or 0) * 40)
	set(spoil_2, (get(speedbrake_ratio) or 0) * 40)	
end

function onAvionicsDone()
	set(overr, 0)
	-- print("flight controls released")
end

-- stab_control() и elevator_trim_control() ПЕРЕНЕСЕНЫ 04.07.2026 в
-- scripts/controls/stabilizer_logic.lua — см. подробное объяснение там
-- (устранение гонки между файлами, из-за которой триммер мог
-- "замерзать" на десятки секунд, пока АП честно командовал коррекцию).


-- ailerons control
function ailerons_control()
	local ail_coef = math.abs(get(roll_ratio)) ^ (1 + math.max(0, IAS - 150) / 50) -- wind dependency
	local roll_wheel = (get(roll_ratio) or 0) * ail_coef -- yoke roll by pilots hands
	-- При выключенном АП команда ap_roll_comm НЕ учитывается (см. pitch)
	local ap_roll_contribution = 0
	if get(ap_on_fc) == 1 then
		ap_roll_contribution = get(ap_roll_comm)
	end
	local roll_comm = roll_wheel + (get(aileron_trim) or 0) * 0.5 * trimm_infuence + ap_roll_contribution -- add wheel ratio and trimmers. add AP here
	
	if roll_comm > 1 then roll_comm = 1
	elseif roll_comm < -1 then roll_comm = -1 end
	
	-- ВАЖНО: штурвал в 3D показывает ТОЛЬКО команду пилота (без АП).
	-- В реальном Ил-76 АРМ управляет элеронами через серво-канал САУ,
	-- а штурвал остаётся в нейтрали при работе АП. Это реализм.
	set(yoke_roll, roll_wheel)
	
	local left_ail_deg = 0
    local right_ail_deg = 0
    local left_spoil_deg = 0
    local right_spoil_deg = 0
	if roll_comm > 0.001 then -- roll right
        left_ail_deg = math.min(roll_comm * 15, 15) 
        right_ail_deg = -math.min(roll_comm * 20, 20)
        right_spoil_deg = math.max(roll_comm * 20, 20) 
	elseif roll_comm < -0.001 then -- roll left
        right_ail_deg = -math.max(roll_comm * 15, -15)
        left_spoil_deg = math.max(roll_comm * 20, 20) 
		left_ail_deg = math.max(roll_comm * 20, -20)
	else
		left_ail_deg = 0
        right_ail_deg = 0
        left_spoil_deg = 0
        right_spoil_deg = 0
    end
      
	-- add smooth movements
	--ail_actual_L = ail_actual_L + (left_ail_deg - ail_actual_L) * passed * 5
    --ail_actual_R = ail_actual_R + (right_ail_deg - ail_actual_R) * passed * 5
    --spoil_actual_L = spoil_actual_L + (left_spoil_deg - spoil_actual_L) * passed * 2
	--spoil_actual_R = spoil_actual_R + (right_spoil_deg - spoil_actual_R) * passed * 2

	-- set results
	--set(ail_set_L, ail_actual_L)
    --set(ail_set_R, ail_actual_R)	
    --set(spoil_set_L, spoil_actual_L)
	--set(spoil_set_R, spoil_actual_R)	
	--set(spoil2_set_L, spoil_actual_L)
	--set(spoil2_set_R, spoil_actual_R)

	if (get(aileron_trim) or 0) > 0.05 or (get(aileron_trim) or 0) < -0.05 then
		set(aileron_trim_lit, 0)
	else
		set(aileron_trim_lit, 1)
	end
end

-- elevator control
function elevator_control()    	
		
	local elev_coef = (math.abs(get(pitch_ratio)) ^ (1 + math.max(0, IAS - 150) / 150))
	local pitch_wheel = (get(pitch_ratio) or 0) * elev_coef -- pitch commanded by pilot
	-- При выключенном АП команда ap_pitch_comm НЕ учитывается вообще -
	-- штурвал не должен двигаться сам по себе от остаточной/затухающей
	-- команды АП, только пилот управляет (через pitch_wheel).
	local ap_pitch_contribution = 0
	if get(ap_on_fc) == 1 then
		ap_pitch_contribution = get(ap_pitch_comm)
	end
	local pitch_comm = (pitch_wheel * 0.5 * trimm_infuence) + ap_pitch_contribution -- commanded pitch + trimmer
	local yoke_pitch_comm = pitch_wheel
	if pitch_comm > 1 then pitch_comm = 1
	elseif pitch_comm < -1 then pitch_comm = -1 end

	if pitch_wheel > 1 then pitch_wheel = 1
	elseif pitch_wheel < -1 then pitch_wheel = -1 end
	
	set(yoke_pitch, yoke_pitch_comm)
	
	local elevator_deg = 0
	-- math.abs(pitch_comm)^(1 + IAS / 100)
	if pitch_comm < -0.001 then 
		elevator_deg = -pitch_comm * 15
	elseif pitch_comm > 0.001 then 
		elevator_deg = -pitch_comm * 15
	else 
		elevator_deg = 0
	end


	-- smooth move and add hydraulic
	elevator_actual = elevator_actual + (elevator_deg - elevator_actual) * passed * 2
	
	--set(elevator_trim, 0)
	--set(elevator_L, elevator_actual)
	--set(elevator_R, elevator_actual)
end

    -- rudder control
function rudder_control()
	local yaw_coef = (math.abs(get(head_ratio)) ^ (1 + math.max(0, IAS - 150) / 100))
	local yaw_wheel = (get(head_ratio) or 0) * yaw_coef -- yaw by pilots
	-- При выключенном АП команда ap_yaw_comm НЕ учитывается (см. pitch/roll)
	local ap_yaw_contribution = 0
	if get(ap_on_fc) == 1 then
		ap_yaw_contribution = get(ap_yaw_comm)
	end
	local yaw_comm = yaw_wheel + (get(rudder_trim) or 0) * 0.5 * trimm_infuence + ap_yaw_contribution -- commaded yaw + trimmers + AP
	
	if yaw_comm > 1 then yaw_comm = 1
	elseif yaw_comm < -1 then yaw_comm = -1 end
	
	set(yoke_yaw, yaw_comm)
	
	local yav_deg = yaw_comm * 25

	-- smooth moves and add hydraulics speed
	rudder_actual = rudder_actual + (yav_deg - rudder_actual) * passed * 5
	
	set(rudder, rudder_actual)

	if (get(rudder_trim) or 0) > 0.05 or (get(rudder_trim) or 0) < -0.05 then
		set(rudder_trim_lit, 0)
	else
		set(rudder_trim_lit, 1)
	end
end