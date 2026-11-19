-- this is the animation calculations

-- enviroment
dr_f("frame_time", "il76/time/frame_time") -- time for frames
dr_f("airspeed", "sim/cockpit2/gauges/indicators/airspeed_kts_pilot")
dr_f("overr", "sim/operation/override/override_control_surfaces") -- override controls

-- controls
dr_f("head_ratio", "sim/flightmodel2/controls/heading_ratio")
dr_f("pitch_ratio", "sim/flightmodel2/controls/pitch_ratio")
dr_f("roll_ratio", "sim/flightmodel2/controls/roll_ratio")

Cdref("elevator_trim", "il76/controls/elevator_trim")
Cdref("elevator_trim_lit", "il76/controls/elevator_trim_light")
Cdref("elevator_trim_value", "il76/hydrosystem/elevator_trim_valve")
dr_f("elevator_trim_sim", "sim/cockpit2/controls/elevator_trim") -- sim pitch trimmer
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

defineProperty("stab_L", globalPropertyf("sim/flightmodel/controls/hstab1_elv2def")) -- Degrees, positive is trailing-edge down.
defineProperty("stab_R", globalPropertyf("sim/flightmodel/controls/hstab2_elv2def")) -- Degrees, positive is trailing-edge down.

-- spoilers
defineProperty("spoil_1", globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 3))
defineProperty("spoil_2", globalPropertyfae("sim/flightmodel2/wing/speedbrake1_deg", 4))
dr_f("speedbrake_ratio","sim/flightmodel2/controls/speedbrake_ratio")

Cdref("stab_position", "il76/controls/stab_pos")
Cdref("stab_valve", "il76/hydrosystem/stab_valve")

-- НАЙДЕНО ЧЕРЕЗ DATAREFTOOL: writable float, в градусах.
-- Управляет физикой и читается прибором СТАБ (через ip43.lua elem_incw).
defineProperty("xp_stab_actual", globalPropertyf("sim/flightmodel2/controls/stabilizer_deflection_degrees"))

-- Также пишем в elevator_trim — возможно ИП-43 использует его параллельно.
-- В .acf флаг _using_new_v12_flying_stab_trim=1 → elevator_trim управляет стабилизатором.
-- Диапазон elevator_trim: -1 (полный кабр) до +1 (полный пик).
defineProperty("xp_elevator_trim", globalPropertyf("sim/cockpit2/controls/elevator_trim"))

-- AP mechs
Cdref("ap_roll_comm", "il76/autopilot/ap_roll_comm")
Cdref("ap_pitch_comm", "il76/autopilot/ap_pitch_comm")
dr_i("ap_on_fc", "il76/autopilot/relay/ap_on") -- состояние АП (для отсечения команды АП от штурвала при выключенном АП)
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
local IAS = get(airspeed)
local trimm_infuence = 0;

local stab_SPEED = 0.008 / 14
local stab_pos = get(stab_position)
local stab_direction = 0
local stab_diag_timer = 0

local elevator_trim_direction = 0
local elevator_trim_SPEED = 0.008 / 14
local elevator_trim_pos = get(elevator_trim_sim)

local passed = get(frame_time)

stab_command_up = findCommand("sim/flight_controls/pitch_trimA_up")
stab_command_down = findCommand("sim/flight_controls/pitch_trimA_down")

function stab_up_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 1 == phase then
		set(stab_valve, -1)
	else
		set(stab_valve, 0)
    end
return 0
end

function stab_down_handler(phase)
	if 1 == phase then
		set(stab_valve, 1)
	else
		set(stab_valve, 0)
    end
return 0
end

registerCommandHandler(stab_command_up, 0, stab_up_handler)
registerCommandHandler(stab_command_down, 0, stab_down_handler)

trim_command_up = findCommand("sim/flight_controls/pitch_trimB_up")
trim_command_down = findCommand("sim/flight_controls/pitch_trimB_down")

function trim_up_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 1 == phase then
		set(elevator_trim_value, -1)
	else
		set(elevator_trim_value, 0)
    end
return 0
end

function trim_down_handler(phase)
	if 1 == phase then
		set(elevator_trim_value, 1)
	else
		set(elevator_trim_value, 0)
    end
return 0
end

registerCommandHandler(trim_command_up, 0, trim_up_handler)
registerCommandHandler(trim_command_down, 0, trim_down_handler)

trimS_command_up = findCommand("sim/flight_controls/pitch_trim_up")
trimS_command_down = findCommand("sim/flight_controls/pitch_trim_down")

function trimS_up_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 1 == phase then
		set(elevator_trim_value, -1)
	else
		set(elevator_trim_value, 0)
    end
return 0
end

function trimS_down_handler(phase)
	if 1 == phase then
		set(elevator_trim_value, 1)
	else
		set(elevator_trim_value, 0)
    end
return 0
end

registerCommandHandler(trimS_command_up, 0, trimS_up_handler)
registerCommandHandler(trimS_command_down, 0, trimS_down_handler)

toggle_yoke_command = findCommand("sim/operation/toggle_yoke")
function toggle_yoke_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then
		set(hide_yokes, math.abs(get(hide_yokes) - 1))
	end
return 0
end
registerCommandHandler(toggle_yoke_command, 0, toggle_yoke_handler)

rud_stop_command = findCommand("sim/flight_controls/tail_wheel_lock_toggle")
function rud_stop_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then
		set(rud_stopor, math.abs(get(rud_stopor) - 1))
	end
return 0
end
registerCommandHandler(rud_stop_command, 0, rud_stop_handler)

function update()
	-- initialise
	set(overr, 0)
    
    if (get(bus_27v_r) > 22 or get(bus_27v_l) > 22) then 
        power_on_27v = true
    end
    
    passed = get(frame_time)
    
	IAS = get(airspeed)	
	trimm_infuence = math.min(1, math.abs(IAS) / 100)
	
	stab_control()
    ailerons_control()
    elevator_control()    
	rudder_control()
	elevator_trim_control()

	set(spoil_1, get(speedbrake_ratio) * 40)
	set(spoil_2, get(speedbrake_ratio) * 40)	
end

function onAvionicsDone()
	set(overr, 0)
	-- print("flight controls released")
end

-- stabiliser control
function stab_control()
	if power_on_27v then
        stab_direction = get(stab_valve)
	end
	
	-- Накопление позиции стабилизатора по команде АПС/кнопок
	-- stab_SPEED = 0.000571, * 1080 = 0.617 °/сек (полный ход ~18 сек)
	local delta = stab_direction * passed * stab_SPEED * 1080
	stab_pos = stab_pos + delta

	if stab_pos < -9 then stab_pos = -9
	elseif stab_pos > 2 then stab_pos = 2 end

	-- =====================================================================
	-- СИНХРОНИЗАЦИЯ С ФИЗИЧЕСКИМ СТАБИЛИЗАТОРОМ (добавлено 15.06.2026)
	-- =====================================================================
	-- Наш auto_trim из ap_mechanic.lua двигает elevator_trim_valve,
	-- который меняет elevator_trim в X-Plane → FDM пересчитывает физический
	-- угол стабилизатора (stabilizer_deflection_degrees).
	--
	-- НО! 3D-меш стабилизатора на хвосте (gstab.obj) привязан к датарефу
	-- il76/controls/stab_pos, который обновлялся ТОЛЬКО старой логикой АПС.
	-- Поэтому при работе auto_trim визуально стабилизатор НЕ ДВИГАЛСЯ.
	--
	-- РЕШЕНИЕ: если stab_direction = 0 (АПС не активен), синхронизируем
	-- stab_pos с реальным углом стабилизатора (xp_stab_actual).
	-- ВНИМАНИЕ: знак инвертирован — на gstab.obj КАБР это отрицательные углы
	--   (anim_rotate_key от -8 до +2), а в stabilizer_deflection_degrees
	--   КАБР это положительные углы (по нашим замерам через DataRefTool).
	if stab_direction == 0 and get(ap_on_fc) == 1 then
		-- АПС не активен, НО АП включён (значит работает auto_trim) —
		-- синхронизируем визуальный с физическим. Если АП выключен,
		-- elevator_trim не двигается автоматически, значит и синхронизация
		-- не нужна — иначе она "съедает" ручной ввод триммера с клавиатуры
		-- (см. жалобу "триммер не управляется с клавиатуры").
		local xp_stab_real = get(xp_stab_actual) or 0
		-- xp_stab_actual: + это КАБР (по замерам), макс ~+7.5°
		-- stab_pos:       - это КАБР (по таблице gstab.obj от -8 до +2)
		-- ЗНАК ИНВЕРТИРУЕМ
		--
		-- ВИЗУАЛЬНОЕ МАСШТАБИРОВАНИЕ (добавлено 15.06.2026):
		-- По фото видно, что при stab_pos = -8 (полный визуальный КАБР по таблице
		-- gstab.obj) передняя кромка стабилизатора УХОДИТ ПОД ФЮЗЕЛЯЖ - визуально
		-- появляется коллизия (видно кусок передней кромки внизу хвоста).
		--
		-- В реальном Ил-76 максимальный визуальный отклон стабилизатора намного
		-- меньше чем диапазон физических углов в шкале от -8 до +2.
		-- На фото реальных самолётов стабилизатор отклоняется максимум на 2-3°
		-- визуально, даже когда физика говорит -7°.
		--
		-- РЕШЕНИЕ: уменьшаем визуальный диапазон в 3 раза.
		-- xp_stab_real = +7.5° (макс КАБР физика) → stab_pos = -2.5° (визуально)
		-- xp_stab_real = -2° (макс ПИК физика)   → stab_pos = +0.67° (визуально)
		local VISUAL_SCALE = 1.0 / 3.0
		local target_stab_pos = -xp_stab_real * VISUAL_SCALE

		-- Дополнительные ВИЗУАЛЬНЫЕ ЛИМИТЫ для безопасности
		-- (не дать в любом случае уйти за разумные пределы):
		local VISUAL_MAX_KABR = -2.5  -- максимум визуального КАБР (минус)
		local VISUAL_MAX_PIK  = 0.7   -- максимум визуального ПИК (плюс)
		if target_stab_pos < VISUAL_MAX_KABR then target_stab_pos = VISUAL_MAX_KABR
		elseif target_stab_pos > VISUAL_MAX_PIK then target_stab_pos = VISUAL_MAX_PIK end

		-- Плавный переход (без скачков)
		stab_pos = stab_pos + (target_stab_pos - stab_pos) * passed * 5
	end

	-- 3D-модель снаружи привязана к il76/controls/stab_pos
	set(stab_position, stab_pos)
	set(stab_L, stab_pos)
	set(stab_R, stab_pos)

	-- ПРИБОР СТАБ в кабине читает stabilizer_deflection_degrees, которое
	-- X-Plane обновляет из elevator_trim (поскольку в .acf флаг
	-- _using_new_v12_flying_stab_trim=1). Чтобы прибор тоже двигался —
	-- двигаем elevator_trim_pos в ту же сторону что и stab_pos.
	-- elevator_trim_control() сам запишет это в датарефы X-Plane.
	-- Маппинг: stab_pos -9° (КАБР) → elevator_trim_pos +1, stab_pos +2° (ПИК) → -1
	if stab_direction ~= 0 then
		if stab_pos >= 0 then
			elevator_trim_pos = -stab_pos / 2.0
		else
			elevator_trim_pos = -stab_pos / 9.0
		end
		if elevator_trim_pos > 1 then elevator_trim_pos = 1
		elseif elevator_trim_pos < -1 then elevator_trim_pos = -1 end
	elseif get(ap_on_fc) == 1 then
		-- ИСПРАВЛЕНИЕ РАССИНХРОНИЗАЦИИ (добавлено после теста 27.06.2026):
		-- Раньше здесь elevator_trim_pos НЕ обновлялся, пока работает
		-- auto_trim() (АПС неактивен), хотя сам визуальный меш стабилизатора
		-- (stab_pos) ВЫШЕ в этой же функции уже синхронизировался с реальным
		-- физическим углом (xp_stab_actual). В результате ПРИБОР СТАБ в
		-- кабине показывал старое застывшее значение, а реальный физический
		-- угол (и, соответственно, поведение самолёта) был другим -
		-- подтверждено логом [TRIM2]: stab_visual=+0.54° vs stab_real=-1.61°.
		-- Теперь elevator_trim_pos синхронизируется с РЕАЛЬНЫМ углом так же,
		-- как уже делает визуальный меш выше - пилот видит правду на приборе.
		local xp_stab_real_trim = get(xp_stab_actual) or 0
		local target_trim_pos
		if xp_stab_real_trim >= 0 then
			target_trim_pos = xp_stab_real_trim / 7.5
		else
			target_trim_pos = xp_stab_real_trim / 2.0
		end
		if target_trim_pos > 1 then target_trim_pos = 1
		elseif target_trim_pos < -1 then target_trim_pos = -1 end
		elevator_trim_pos = elevator_trim_pos + (target_trim_pos - elevator_trim_pos) * passed * 5
	end
	-- Три случая:
	-- 1) АПС активен (stab_direction~=0) - elevator_trim_pos синхронизирован с stab_pos
	-- 2) АП включён, АПС неактивен (auto_trim работает) - синхронизирован с реальным углом
	-- 3) АП выключен И АПС неактивен - elevator_trim_pos НЕ трогаем здесь вообще,
	--    им управляет только ручной ввод через elevator_trim_control() (кнопки [ и ]).
	--    ИСПРАВЛЕНО 28.06.2026: раньше синхронизация (случай 2) срабатывала
	--    ВСЕГДА при stab_direction==0, включая случай 3 - это "съедало"
	--    ручной ввод триммера с клавиатуры (триммер не реагировал на кнопки).

	-- Диагностика раз в 1 сек
	stab_diag_timer = stab_diag_timer + passed
	if stab_diag_timer >= 1.0 then
		-- print(string.format("[STAB] valve=%d dir=%d stab_pos=%.2f° xp_stab=%.2f° trim_pos=%.3f",
		-- get(stab_valve), stab_direction, stab_pos, get(xp_stab_actual) or 0, elevator_trim_pos))
		stab_diag_timer = 0
	end
end

-- elevator trim control
function elevator_trim_control()	
	if power_on_27v then
        elevator_trim_direction = get(elevator_trim_value)
	end
	
	elevator_trim_pos = elevator_trim_pos + elevator_trim_direction * passed * elevator_trim_SPEED * 120

	if elevator_trim_pos < -1 then elevator_trim_pos = -1
	elseif elevator_trim_pos > 1 then elevator_trim_pos = 1 end

	if elevator_trim_pos > 0.05 or elevator_trim_pos < -0.05 then
		set(elevator_trim_lit, 0)
	else
		set(elevator_trim_lit, 1)
	end

	set(elevator_trim, elevator_trim_pos)
	set(elevator_trim_sim, get(elevator_trim))
end


-- ailerons control
function ailerons_control()
	local ail_coef = math.abs(get(roll_ratio)) ^ (1 + math.max(0, IAS - 150) / 50) -- wind dependency
	local roll_wheel = get(roll_ratio) * ail_coef -- yoke roll by pilots hands
	-- При выключенном АП команда ap_roll_comm НЕ учитывается (см. pitch)
	local ap_roll_contribution = 0
	if get(ap_on_fc) == 1 then
		ap_roll_contribution = get(ap_roll_comm)
	end
	local roll_comm = roll_wheel + get(aileron_trim) * 0.5 * trimm_infuence + ap_roll_contribution -- add wheel ratio and trimmers. add AP here
	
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

	if get(aileron_trim) > 0.05 or get(aileron_trim) < -0.05 then
		set(aileron_trim_lit, 0)
	else
		set(aileron_trim_lit, 1)
	end
end

-- elevator control
function elevator_control()    	
		
	local elev_coef = (math.abs(get(pitch_ratio)) ^ (1 + math.max(0, IAS - 150) / 150))
	local pitch_wheel = get(pitch_ratio) * elev_coef -- pitch commanded by pilot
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
	local yaw_wheel = get(head_ratio) * yaw_coef -- yaw by pilots
	-- При выключенном АП команда ap_yaw_comm НЕ учитывается (см. pitch/roll)
	local ap_yaw_contribution = 0
	if get(ap_on_fc) == 1 then
		ap_yaw_contribution = get(ap_yaw_comm)
	end
	local yaw_comm = yaw_wheel + get(rudder_trim) * 0.5 * trimm_infuence + ap_yaw_contribution -- commaded yaw + trimmers + AP
	
	if yaw_comm > 1 then yaw_comm = 1
	elseif yaw_comm < -1 then yaw_comm = -1 end
	
	set(yoke_yaw, yaw_comm)
	
	local yav_deg = yaw_comm * 25

	-- smooth moves and add hydraulics speed
	rudder_actual = rudder_actual + (yav_deg - rudder_actual) * passed * 5
	
	set(rudder, rudder_actual)

	if get(rudder_trim) > 0.05 or get(rudder_trim) < -0.05 then
		set(rudder_trim_lit, 0)
	else
		set(rudder_trim_lit, 1)
	end
end