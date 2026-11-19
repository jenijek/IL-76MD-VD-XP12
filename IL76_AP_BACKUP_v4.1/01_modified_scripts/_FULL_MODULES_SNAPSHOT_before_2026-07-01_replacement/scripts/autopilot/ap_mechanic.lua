-- this is autopilot logic

-- enviroment
dr_f("frame_time", "il76/time/frame_time")
dr_f("flight_time", "sim/time/total_running_time_sec") -- sim time
dr_i("override_ap", "sim/operation/override/override_autopilot")
dr_f("msl_alt", "sim/flightmodel/position/elevation")  -- barometric alt. maybe in feet, maybe in meters.
dr_f("baro_press", "sim/weather/barometer_sealevel_inhg")  -- pressure at sea level in.Hg

-- controls
dr_f("ad_fdir", "sim/cockpit2/autopilot/flight_director_pitch_deg") --FD
dr_f("ap_pitch_reach", "il76/autopilot/ap_pitch_reach") -- pitch needed
dr_f("ap_roll_reach", "il76/autopilot/ap_roll_reach") -- roll needed
Cdref("ap_pitch_diff", "il76/autopilot/ap_pitch_diff")  -- difference between needed and current pitch
Cdref("prev_pitch_error", "il76/autopilot/prev_pitch_error") -- prev pitch error
Cdref("ap_pitch_diff_min", "il76/autopilot/ap_pitch_diff_min")  -- difference between needed and current pitch min
dr_i("ap_pitch_power", "il76/autopilot/ap_pitch_power")  -- power for elevator mechanic
dr_i("ap_pitch_FDM", "il76/autopilot/ap_pitch_FDM")  -- pitch only to FD
dr_f("sim_pitch_now", "sim/flightmodel/position/theta") -- real pitch

-- бустерная система РВ (считается в bustery.lua) — АП реально использует
-- гидроусилители АРМ, поэтому при их отказе АП теряет способность
-- управлять тангажом (как в реальности, см. AP_BUSTERY_LINK.md)
dr_i("rv_arms_active", "il76/bustery/arms_rv_active") -- сколько АРМ РВ исправно (0-3)
dr_f("ap_prev_roll", "il76/autopilot/ap_prev_roll") -- prev frame roll
dr_f("ap_prev_pitch", "il76/autopilot/ap_prev_pitch") -- prev frame pitch
dr_f("needed_msl_alt", "il76/autopilot/needed_msl_alt") -- needed barometric alt
dr_f("prev_msl_alt", "il76/autopilot/prev_msl_alt") -- prev barometric alt
dr_f("pitch_balance", "il76/autopilot/pitch_balance") -- тангаж в момент включения режима H
dr_f("needed_speed", "il76/autopilot/needed_speed") -- необходимая скорость для автомата тяги
dr_f("needed_speed_pitch", "il76/autopilot/needed_speed_pitch") -- необходимая скорость для стабилизации через тангаж
dr_f("needed_mah_speed_pitch", "il76/autopilot/needed_mah_speed_pitch") -- необходимая число Маха для стабилизации через тангаж
dr_i("aps_mode", "il76/autopilot/relay/aps_mode") -- aps mode 0 = off, 1 = main, 2 = altn
dr_i("aps_on_lit", "il76/autopilot/light/aps_on") -- лампа Осн АПС
dr_i("aps_on_dubl_lit", "il76/autopilot/light/aps_on_dubl") -- лампа Резерв АПС
dr_i("aps_off_lit", "il76/autopilot/light/aps_off") -- лампа Откл АПС
dr_i("autothrottle_mode", "il76/autopilot/relay/autothrotte_mode") -- autothrottle mode 0 = off, 1 = main, 2 = altn

Cdref("Kp_pitch", "il76/autopilot/Kp_pitch")
Cdref("Ki_pitch", "il76/autopilot/Ki_pitch")
Cdref("Kd_pitch", "il76/autopilot/Kd_pitch")

dr_f("sim_roll_now", "sim/flightmodel/position/phi") -- real roll
dr_f("hdg_now", "sim/flightmodel/position/magpsi") -- текущий магнитный курс (для диагностики [HORZ])

dr_i("ap_trim", "il76/autopilot/switch/ap_trim")  -- use trimmer of AP
dr_f("elevator_trim", "sim/cockpit2/controls/elevator_trim") -- sim pitch trimmer
dr_f("xp_stab_actual_diag", "sim/flightmodel2/controls/stabilizer_deflection_degrees") -- реальный физ. угол стабилизатора (для диагностики [TRIM])

dr_f("roll_spd", "sim/flightmodel/position/P") -- current roll speed deg/sec
dr_f("roll_acc", "sim/flightmodel/position/P_dot") -- угловое ускорение крена (для roll_holder_v2)
dr_f("pitch_spd", "sim/flightmodel/position/Q") -- current pitch speed deg/sec
dr_f("yaw_spd", "sim/flightmodel/position/R") -- current yaw speed deg/sec
dr_f("slip", "sim/cockpit2/gauges/indicators/slip_deg")

dr_f("main_press", "il76/hydrosystem/main_press") -- pressure in main system. initial 120 kg per square sm. maximum 160. (СОЗДАЁТСЯ в main.lua, здесь только чтение - избегаем circular dependency)

-- ФЛАГ ВЫБОРА pitch-логики (закреплено 16.06.2026)
-- 1 = pitch_holder_v2 (Felis Tu-154) - ОСНОВНОЙ (по умолчанию)
-- 0 = штатный pitch_logic автора - ЗАПАСНОЙ (через DataRefTool)
-- Датареф: il76/autopilot/use_pitch_holder_v2
Cdref("use_pitch_holder_v2", "il76/autopilot/use_pitch_holder_v2")

-- ФЛАГ ВЫБОРА roll-логики (закреплено 16.06.2026)
-- 1 = roll_holder_v2 (Felis с плавным нарастанием) - ОСНОВНОЙ (по умолчанию)
-- 0 = штатный roll_logic автора - ЗАПАСНОЙ
-- Датареф: il76/autopilot/use_roll_holder_v2
Cdref("use_roll_holder_v2", "il76/autopilot/use_roll_holder_v2")

-- ФЛАГ ВЫБОРА yaw-логики (новое 16.06.2026, сессия 17)
-- 1 = yaw_holder_v2 (Felis - демпфер рысканья) - ОСНОВНОЙ (по умолчанию)
-- 0 = штатный yaw_logic автора - ЗАПАСНОЙ
-- Датареф: il76/autopilot/use_yaw_holder_v2
Cdref("use_yaw_holder_v2", "il76/autopilot/use_yaw_holder_v2")

-- AP mechs
dr_f("ap_roll_comm", "il76/autopilot/ap_roll_comm")
dr_f("ap_pitch_comm", "il76/autopilot/ap_pitch_comm")
dr_f("ap_yaw_comm", "il76/autopilot/ap_yaw_comm")

-- датарефы триммера элеронов/РН для авто-триммера (по аналогии с РВ)
dr_f("aileron_trim_at", "sim/cockpit2/controls/aileron_trim") -- стандартный X-Plane, читает/пишет триммер элеронов
dr_f("rudder_trim_at", "sim/cockpit2/controls/rudder_trim") -- стандартный X-Plane, читает/пишет триммер РН

-- AP state

dr_i("ap_on", "il76/autopilot/relay/ap_on") -- 0 = off, 1 = on
dr_i("ap_horizontal_ch", "il76/autopilot/relay/horizontal") -- 0 = off, 1 = on
dr_i("ap_vertical_ch", "il76/autopilot/relay/vertical") -- 0 = off, 1 = on
dr_f("ap_mode_selected", "il76/autopilot/ap_mode_selected")
dr_f("ap_v_mode_selected", "il76/autopilot/ap_v_mode_selected")
dr_i("roll_mode", "il76/autopilot/relay/roll_mode") -- roll mode 0 = off, 1 = main, 2 = altn
dr_i("pitch_mode", "il76/autopilot/relay/pitch_mode") -- pitch mode 0 = off, 1 = main, 2 = altn
dr_i("curse_mode", "il76/autopilot/relay/curse_mode") -- course mode 0 = off, 1 = main, 2 = altn
dr_i("horizontal_lit", "il76/autopilot/light/horizontal")

-- Landing Gears

defineProperty("gear1_deploy", globalPropertyfae("sim/aircraft/parts/acf_gear_deploy", 1))
defineProperty("gear2_deploy", globalPropertyfae("sim/aircraft/parts/acf_gear_deploy", 2))
defineProperty("gear3_deploy", globalPropertyfae("sim/aircraft/parts/acf_gear_deploy", 3))

-- Положение стоек шасси (0 убрано, 1 выпущено) — нужны для блокировки АПС на посадке
defineProperty("gear1def", globalPropertyf("sim/flightmodel/movingparts/gear1def"))
defineProperty("gear2def", globalPropertyf("sim/flightmodel/movingparts/gear2def"))

-- horizontal state

dr_f("current_hdg", "sim/cockpit2/gauges/indicators/heading_AHARS_deg_mag_pilot") -- current course
dr_f("needed_hdg", "sim/cockpit2/autopilot/heading_dial_deg_mag_pilot") -- needed course

defineProperty("gps_dir_degt", globalPropertyf("sim/cockpit/radios/gps_course_degtm")) -- gps course
defineProperty("gps_hdef_dot", globalPropertyf("sim/cockpit/radios/gps_hdef_dot")) -- gps course deviation

defineProperty("obs1", globalPropertyf("sim/cockpit2/radios/actuators/nav1_obs_deg_mag_pilot")) -- OBS course
defineProperty("nav1_hdef_dot", globalPropertyf("sim/cockpit2/radios/indicators/nav1_hdef_dots_pilot")) -- ILS/VOR course deviation
defineProperty("nav1_vdef_dot", globalPropertyf("sim/cockpit2/radios/indicators/nav1_vdef_dots_pilot")) -- ILS glideslope deviation

defineProperty("vertical_speed", globalPropertyf("sim/flightmodel/position/vh_ind_fpm")) -- ILS/VOR course deviation
defineProperty("ias", globalPropertyf("sim/cockpit2/gauges/indicators/airspeed_kts_pilot")) -- indicated airspeed in KTS
defineProperty("mach", globalPropertyf("sim/flightmodel/misc/machno")) -- mach number
defineProperty("cr_flag", globalPropertyf("sim/cockpit2/radios/indicators/nav1_flag_from_to_pilot")) -- Nav-To-From indication, nav1, pilot, 0 is flag, 1 is to, 2 is from.

defineProperty("engine_throttle_lever_1", globalPropertyfae("sim/flightmodel/engine/ENGN_thro", 1))
defineProperty("engine_throttle_lever_2", globalPropertyfae("sim/flightmodel/engine/ENGN_thro", 2))
defineProperty("engine_throttle_lever_3", globalPropertyfae("sim/flightmodel/engine/ENGN_thro", 3))
defineProperty("engine_throttle_lever_4", globalPropertyfae("sim/flightmodel/engine/ENGN_thro", 4))

dr_f("flap_status", "il76/flaps/flaps") -- угол выпуска закрылков
dr_f("local_ax", "sim/flightmodel/position/local_ax") -- продольное ускорение
defineProperty("elevator_L", globalPropertyf("sim/flightmodel/controls/hstab1_elv1def")) -- Degrees, positive is trailing-edge down.
dr_f("stab_valve", "il76/hydrosystem/stab_valve") -- включение перекладки стабилизатора
dr_f("elevator_trim_valve", "il76/hydrosystem/elevator_trim_valve") -- управление триммером РВ (как кнопки [ и ] пилота)

-- ВЫХОД АП НА УПРАВЛЕНИЕ САМОЛЁТОМ
-- Используем штатный механизм X-Plane для кастомных автопилотов:
-- override_joystick_pitch/roll/heading (по осям) + запись в yoke_*_ratio.
-- Когда АП включён — мы включаем override для трёх осей и пишем команды.
-- Когда АП выключен — выключаем override, X-Plane возвращает управление пилоту.
-- НОТА: 3D-штурвал в кабине анимируется через il76/controls/yoke_pitch/roll/yaw,
-- которые в flight_controls.lua пишутся ТОЛЬКО командой пилота (не АП).
-- Это позволяет штурвалу оставаться неподвижным при работе АП — как АРМ в реале.
dr_f("xp_ap_pitch_out", "sim/joystick/yoke_pitch_ratio")
dr_f("xp_ap_roll_out",  "sim/joystick/yoke_roll_ratio")
dr_f("xp_ap_yaw_out",   "sim/joystick/yoke_heading_ratio")

-- Override-флаги по осям. ВАЖНО: это датарефы int.
dr_i("override_joystick_pitch",   "sim/operation/override/override_joystick_pitch")
dr_i("override_joystick_roll",    "sim/operation/override/override_joystick_roll")
dr_i("override_joystick_heading", "sim/operation/override/override_joystick_heading")

local pitch_spd_lim = 5 -- 5
local pitch_norm_diff = 10  -- 10 -- how far AP starts to slow down rotation
local elev_pos_need = 0 -- needed elevator position
local elev_lim = 0.4

local pitch_diff = 0
local pitch_diff_min = 0
local pitch_need_min = 0
local pitch_clar = 0.0005 -- clarity the pitch change speed
local pitch_step = 0.17
local alt_diff_last = 0

local passed = get(frame_time)
local press = get(main_press) > 30

local Kp = 0.03           			-- чувствительность по крену
local Kd = 0.015          			-- демпфирование
local max_yoke_rate = 0.3 			-- макс. скорость штурвала в сек (ед/сек)

local loc_max_diff_course = 45 		-- диапазон курсов, которые может использовать САУ для выхода на ЛЗП(GPS, VOR, ILS)

local Kp_alt = 0.1
local Kd_alt = 0.2
local max_pitch_cmd = 0.5
local prev_speed = 0
local prev_mach = 0
local speed_int = 0
local pitch_act = 0

set(Kp_pitch, 0.02)
set(Ki_pitch, 0.015)
set(Kd_pitch, 0.10)

local Kp_speed = 0.02
local Kd_speed = 0.1
local Ki_speed = 0.04
local Kff_speed = 0.08

local airspeed = get(ias) * 1.852
local prev_airspeed = get(ias) * 1.852

local pitch_elev_tbl = {
{0, 0.5},
{0.2, 0.5},
{0.3, 0.3},
{0.4, 0.2},
{0.6, 0.1},
{0.8, 0.05},
{1, 0.02}

}

local v_stab_pitch_tbl = {
{0, 1},
{0.2, 1},
{0.3, 1},
{0.4, 1},
{0.6, 1},
{0.8, 1},
{1, 1}

}

local h_stab_pitch_tbl = {
{0, 0.9},
{0.2, 0.8},
{0.3, 0.7},
{0.4, 0.6},
{0.6, 0.5},
{0.8, 0.4},
{1, 0.3}

}

local V_stab = get(ias) * 1.852
local V_smth = V_stab
local V_last = V_stab
local I_V = 0
local PU_pitch = get(sim_pitch_now)

local Kp_stab_mach = 15.0      -- градусы тангажа на 1 Mach
local Ki_stab_mach = 2.0
local mach_int = 0

local prev_gs = 0
local gs_int = 0

local Kp_glide = 2.5      -- градусов тангажа на 1 dot
local Kd_glide = 0.8
local Ki_glide = 0.2

local prev_loc = 0
local crs_deviation_last = 0 -- последнее отклонение от ЛЗП (для сброса при включении режима)

local Kp_loc = 8.0     -- градусов курса на 1 dot
local Kd_loc = 4.0
local Ki_loc = 0.08    -- было 0.5 - слишком агрессивно, копился до потолка (windup),
                        -- давал рысканье ~192 сек период (см. AP_LOC_WINDUP_FIX.md)
local loc_int = 0

local gs_error = 0

local at_int = 0
local at_Kp = 0.0015
local at_Kd = 0.0004
local at_Ki = 0.001
local at_max_rate = 0.04   -- в секунду
local ax_int = 0
local Kias = 0.002
local prev_cur_throttle = 0

local aps_timer = 0 -- таймер срабатывания АПС
local aps_was_active = false -- флаг: АПС сейчас активно двигает стабилизатор
local aps_last_cmd = 0 -- последняя команда stab_valve от АПС (для детекции ручного вмешательства)
local aps_diag_was_on = false -- флаг для одноразовой диагностики включения

-- Флаг инициализации holder_v2 как основных (выполняется один раз)
local holders_initialized = false

function update()
    set(main_press, 120)
	
	-- =====================================================================
	-- ИНИЦИАЛИЗАЦИЯ holder_v2 как основных (закреплено 16.06.2026)
	-- =====================================================================
	-- При первой загрузке устанавливаем флаги в 1 (holder_v2 ОСНОВНОЙ).
	-- Выполняется только ОДИН РАЗ при старте симулятора.
	-- В дальнейшем пилот может через DataRefTool переключить на 0
	-- (запасной режим - старая логика автора), и значение сохранится
	-- до следующего перезапуска.
	if not holders_initialized then
		set(use_pitch_holder_v2, 1)
		set(use_roll_holder_v2, 1)
		set(use_yaw_holder_v2, 1)
		holders_initialized = true
		-- print("[AP] holder_v2 ВКЛЮЧЕНЫ как основные (pitch + roll + yaw)")
	end

	passed = get(frame_time)
	press = get(main_press) > 30
	airspeed = get(ias) * 1.852

	V_stab = airspeed

	-- base SAU logic

	-- =====================================================================
	-- ВЫБОР PITCH-ЛОГИКИ (закреплено 16.06.2026):
	-- =====================================================================
	-- ПО УМОЛЧАНИЮ работает pitch_holder_v2 (Felis Ту-154 адаптированный)
	-- Доказал стабильность в тестах:
	--   - Плавное удержание тангажа
	--   - Без раскачки
	--   - K_P=0.12, K_D=0.14 (см. функцию pitch_holder_v2)
	--
	-- ЗАПАСНОЙ ВАРИАНТ (если v2 будет работать плохо): 
	--   через DataRefTool il76/autopilot/use_pitch_holder_v2 = 0
	--   тогда используется штатный pitch_logic автора
	-- =====================================================================
	if get(use_pitch_holder_v2) == 0 then
		pitch_logic()  -- запасной вариант (старая логика автора)
	else
		pitch_holder_v2()  -- основной режим
	end

	-- =====================================================================
	-- ВЫБОР ROLL-ЛОГИКИ (закреплено 16.06.2026):
	-- =====================================================================
	-- ПО УМОЛЧАНИЮ работает roll_holder_v2 (Felis с плавным нарастанием 3°/сек)
	-- Доказал стабильность:
	--   - Плавные развороты
	--   - K_P=0.05, D_base=0.10
	--   - Лимит ±50° по РЛЭ
	--
	-- ЗАПАСНОЙ ВАРИАНТ: il76/autopilot/use_roll_holder_v2 = 0
	-- =====================================================================
	if get(use_roll_holder_v2) == 0 then
		roll_logic()  -- запасной вариант
	else
		roll_holder_v2()  -- основной режим
	end

	-- =====================================================================
	-- ВЫБОР YAW-ЛОГИКИ (новое 16.06.2026, сессия 17):
	-- =====================================================================
	-- ПО УМОЛЧАНИЮ работает yaw_holder_v2 (Felis - демпфер рысканья)
	--   - Гасит качания по рысканью
	--   - Помогает в координированных разворотах
	--   - Управляет педалями (РН) через ap_yaw_comm
	--
	-- ЗАПАСНОЙ ВАРИАНТ: il76/autopilot/use_yaw_holder_v2 = 0
	-- =====================================================================
	if get(use_yaw_holder_v2) == 0 then
		yaw_logic()  -- запасной вариант (старая логика автора)
	else
		yaw_holder_v2()  -- основной режим (демпфер рысканья Felis)
	end

	-- horizontal modes logic
	horizontal_logic()

	-- vertical modes logic
	vertical_logic()

	-- autothrottle logic
	at_logic()

	-- APS logic

	aps_logic()

	-- AUTO-TRIM: постоянная разгрузка РВ через триммер/стабилизатор пока АП работает
	auto_trim()
	-- AUTO-TRIM: разгрузка элеронов/РН через триммер пока АП работает
	auto_trim_roll_yaw()

	-- ВЫХОД АП НА УПРАВЛЕНИЕ
	-- Подмешиваем команды АП к пилотскому джойстику и пишем результат
	-- в стандартные датарефы X-Plane. Действует только когда АП включён.
	apply_ap_to_controls()

end


	---------------------
	-- Pitch logic
	---------------------
function pitch_logic()

	if(get(ap_on) == 1 and get(pitch_mode) ~= 0) then
		pitch_now = get(sim_pitch_now)
		pitch_need = get(ap_pitch_reach)
		if(pitch_need == 999) then
			set(ap_pitch_reach, pitch_now)
			pitch_need = pitch_now
		end

		current_mach = get(mach)

		pitch_coef = 0

		if current_mach < 1 then
			pitch_coef = interpolate(pitch_elev_tbl, current_mach)
		else pitch_coef = -0.2 end
		
		pitch_diff = (pitch_need - pitch_now) / pitch_norm_diff
		if pitch_diff > 1 then pitch_diff = 1
		elseif pitch_diff < -1 then pitch_diff = -1 end

		pitch_spd_need = pitch_diff * pitch_spd_lim + math.abs(get(sim_roll_now)) * 0.035
		pitch_spd_now = get(pitch_spd)

		elev_pos_now = get(ap_pitch_comm)
		elev_step = math.min(0.3, math.abs(pitch_spd_now - pitch_spd_need))

		if pitch_spd_need > pitch_spd_now + pitch_clar then elev_pos_need = elev_pos_now + (elev_step * passed * pitch_coef)
		elseif pitch_spd_need < pitch_spd_now - pitch_clar then elev_pos_need = elev_pos_now - (elev_step * passed * pitch_coef)
		end

		if elev_pos_need > 0.7 then elev_pos_need = 0.7
		elseif elev_pos_need < -0.7 then elev_pos_need = -0.7 end

		set(ap_pitch_comm, elev_pos_need)
	else
		set(ap_pitch_reach, 999)
		set(ap_pitch_comm, 0)
	end
end


-- =========================================================================
-- pitch_holder_v2() — НОВАЯ ФУНКЦИЯ из АБСУ Felis Ту-154 (15.06.2026)
-- =========================================================================
-- АДАПТИРОВАНО под Ил-76:
--   - PD-регулятор (без I-составляющей, как в Felis)
--   - Коэффициенты подобраны меньше чем у Ту-154 (Ил-76 в 1.7 раза тяжелее)
--   - Компенсация при крене (в развороте теряется высота)
--   - Сглаживание команды (нет дёрганий)
--   - ВНИМАНИЕ: триммированием занимается auto_trim() — НЕ дублируем
--   - ЛИМИТЫ ПО РЛЭ ИЛ-76:
--     • Максимальный крен при САУ: ±50° (РЛЭ ч1 стр 392)
--     • Максимальное число М: 0.74 (РЛЭ ч1)
--     • Перегрузки: -0.3...+2.0 до 170т, -0.3...+1.8 более 170т
--
-- АКТИВАЦИЯ: датареф il76/autopilot/use_pitch_holder_v2 = 1
-- По умолчанию = 0 (используется штатный pitch_logic автора)
-- =========================================================================

-- Таблица коэффициентов по скорости (IAS в км/ч)
-- Чем выше скорость — тем меньше нужен ход РВ (он эффективнее)
local pitch_coeff_table_ilyushin = {
	{200,  1.20},   -- малая скорость — увеличенный отклик
	{300,  1.00},   -- основной полётный диапазон
	{400,  0.85},
	{500,  0.70},
	{600,  0.55},
	{700,  0.45}
}

-- Простая линейная интерполяция (используем нашу существующую interpolate)
-- которая уже определена в скриптах автора

local pitch_holder_diag_timer = 0

function pitch_holder_v2()
	-- ===== Защиты =====
	-- АП должен быть включён
	if get(ap_on) ~= 1 then
		-- ПЛАВНОЕ ОТКЛЮЧЕНИЕ: раньше команда обрывалась МГНОВЕННО (=0),
		-- из-за чего штурвал визуально дёргался на пикирование в момент
		-- отключения АП (если до этого ap_pitch_comm держал ненулевое
		-- значение, например компенсируя балансировку - резкое снятие
		-- этой компенсации даёт рывок носом вниз). Теперь команда плавно
		-- сводится к 0 за ~1 сек, симметрично "бесударному включению".
		local dt_off = get(frame_time) or 0.025
		pitch_act = pitch_act + (0 - pitch_act) * dt_off * 3
		set(ap_pitch_comm, pitch_act)
		set(ap_pitch_reach, get(sim_pitch_now))
		return
	end

	-- Pitch mode должен быть активным
	if get(pitch_mode) == 0 then
		local dt_off2 = get(frame_time) or 0.025
		pitch_act = pitch_act + (0 - pitch_act) * dt_off2 * 3
		set(ap_pitch_comm, pitch_act)
		set(ap_pitch_reach, get(sim_pitch_now))
		return
	end

	-- ЛИМИТ ПО КРЕНУ (РЛЭ ±50° для САУ)
	local roll_now = get(sim_roll_now) or 0
	if math.abs(roll_now) > 50 then
		-- Крен превышает допуск САУ — не вмешиваемся, пилот пусть исправит
		set(ap_pitch_comm, 0)
		return
	end

	-- ===== Целевой тангаж (от существующих режимов) =====
	local pitch_now_val = get(sim_pitch_now)
	local pitch_target = get(ap_pitch_reach)
	if pitch_target == 999 then
		set(ap_pitch_reach, pitch_now_val)
		pitch_target = pitch_now_val
	end

	-- ===== PD регулятор (формула Felis, адаптированные коэф.) =====
	local P_error = pitch_target - pitch_now_val          -- ошибка тангажа (град)
	local D_term = get(pitch_spd) or 0                    -- скорость тангажа (град/сек)

	-- Коэффициент по скорости
	local ias_kmh = get(ias) * 1.852                      -- из KIAS в км/ч
	local speed_coef = interpolate(pitch_coeff_table_ilyushin, ias_kmh)
	if not speed_coef or speed_coef <= 0 then speed_coef = 1.0 end

	-- БАЗОВЫЕ КОЭФФИЦИЕНТЫ ДЛЯ ИЛ-76 (подобраны по тесту 15.06.2026):
	-- Первая попытка (P=0.06, D=0.08) — слабовато:
	--   err стабилизировался на +2.7° (не достигал цели)
	--   elev=+0.12 (12% РВ) — мало для тяжёлого Ил-76 на +3° нужного тангажа
	-- Увеличиваем до значений Felis (Ту-154 тоже тяжёлый по скорости реакции).
	local K_P = 0.12   -- было 0.06 — увеличено в 2 раза
	local K_D = 0.14   -- было 0.08 — увеличено в 1.75 раза

	local PID_part = (P_error * K_P - D_term * K_D) * speed_coef

	-- ===== Компенсация при крене =====
	-- В развороте подъёмная сила уменьшается (cos(roll)) — нужно "на себя"
	-- Базовый коэффициент 0.004, корректировка по скорости
	local roll_compensation = math.abs(roll_now) * 0.004 * speed_coef

	-- ===== Итоговое положение РВ =====
	local elev_pos = PID_part + roll_compensation

	-- ОГРАНИЧЕНИЕ хода РВ от АП
	-- 0.7 как у автора — оставляем
	local ELEV_LIMIT = 0.7
	if elev_pos > ELEV_LIMIT then elev_pos = ELEV_LIMIT
	elseif elev_pos < -ELEV_LIMIT then elev_pos = -ELEV_LIMIT end

	-- ===== Сглаживание команды (фильтр от дёрганий) =====
	-- Felis: pitch_act += (elev_pos - pitch_act) * passed * 5
	-- После теста 15.06: ускорено до Felis значения (было 3, теперь 5)
	-- Иначе АП не успевает корректировать тангаж
	local dt = get(frame_time) or 0.025
	pitch_act = pitch_act + (elev_pos - pitch_act) * dt * 5

	-- БУСТЕРНАЯ СИСТЕМА РВ: АП управляет рулём высоты через АРМ
	-- (гидроусилители). При недостатке исправных АРМ АП реально теряет
	-- способность управлять тангажом - команда ограничивается/обнуляется,
	-- как в реальности (см. AP_BUSTERY_LINK.md).
	local rv_arms = get(rv_arms_active) or 3
	if rv_arms <= 0 then
		pitch_act = 0  -- безбустерный режим - АП физически отключён от РВ
	elseif rv_arms == 1 then
		pitch_act = pitch_act * 0.5  -- критическое состояние - команда вдвое слабее
	end

	-- Записываем команду РВ
	set(ap_pitch_comm, pitch_act)

	-- ===== Диагностика [PITCH] раз в 2 сек =====
	pitch_holder_diag_timer = pitch_holder_diag_timer + dt
	if pitch_holder_diag_timer >= 2.0 then
		-- print(string.format(
		-- "[PITCH] need=%+.2f° now=%+.2f° err=%+.2f° rate=%+.2f°/s P=%+.3f D=%+.3f roll_c=%+.3f elev=%+.3f speed_c=%.2f",
		-- pitch_target, pitch_now_val, P_error, D_term,
		-- P_error * K_P * speed_coef, -D_term * K_D * speed_coef,
		-- roll_compensation, pitch_act, speed_coef))
		pitch_holder_diag_timer = 0
	end
end


-- =========================================================================
-- roll_holder_v2() — НОВАЯ ФУНКЦИЯ из АБСУ Felis Ту-154 (15.06.2026)
-- =========================================================================
-- АДАПТИРОВАНО под Ил-76:
--   - PD-регулятор с дополнительным учётом углового ускорения (как Felis)
--   - Динамический D-фактор (умное гашение колебаний)
--   - Коэффициенты по Маху (при малой скорости K_P больше)
--   - Сглаживание команды (× 5 как у Felis)
--   - ЛИМИТЫ ПО РЛЭ ИЛ-76:
--     • Максимальный крен при САУ: ±50° (РЛЭ ч1 стр 392)
--     • Лимит хода элеронов ±0.7 (как у автора)
--
-- АКТИВАЦИЯ: датареф il76/autopilot/use_roll_holder_v2 = 1
-- По умолчанию = 0 (используется штатный roll_logic автора)
-- =========================================================================

local roll_holder_diag_timer = 0
local roll_act_v2 = 0
local roll_target_smoothed = 0  -- плавно нарастающий целевой крен (не сразу прыгает)

function roll_holder_v2()
	-- ===== Защиты =====
	-- АП должен быть включён
	if get(ap_on) ~= 1 then
		set(ap_roll_comm, 0)
		roll_target_smoothed = get(sim_roll_now) or 0  -- сброс на текущий крен
		return
	end

	-- Roll mode должен быть активным
	if get(roll_mode) == 0 then
		set(ap_roll_comm, 0)
		roll_target_smoothed = get(sim_roll_now) or 0
		return
	end

	-- ===== Целевой крен (от существующей логики горизонтальных режимов) =====
	local roll_now = get(sim_roll_now) or 0
	local roll_target_raw = get(ap_roll_reach) or 0

	-- ЛИМИТ ПО КРЕНУ (РЛЭ ±50° для САУ)
	if roll_target_raw > 50 then roll_target_raw = 50
	elseif roll_target_raw < -50 then roll_target_raw = -50 end

	-- =====================================================================
	-- ПЛАВНОЕ НАРАСТАНИЕ ЦЕЛЕВОГО КРЕНА (после теста 15.06.2026)
	-- =====================================================================
	-- В прошлом тесте обнаружено: при задании крена -30°
	-- (из horizontal_logic для разворота) элероны мгновенно уходили в упор
	-- (-0.7), потому что err = -22° и K_P=0.085 даёт большую команду.
	--
	-- РЕШЕНИЕ: целевой крен НАРАЩИВАЕТСЯ постепенно — со скоростью 3°/сек.
	-- Это даёт время самолёту реагировать без резких движений.
	-- По РЛЭ Ил-76 нормальная угловая скорость крена в развороте: 2-3°/сек.
	local dt = get(frame_time) or 0.025
	local TARGET_RATE = 3.0  -- град/сек — скорость изменения целевого крена
	local target_diff = roll_target_raw - roll_target_smoothed
	if math.abs(target_diff) > TARGET_RATE * dt then
		roll_target_smoothed = roll_target_smoothed +
			(target_diff > 0 and 1 or -1) * TARGET_RATE * dt
	else
		roll_target_smoothed = roll_target_raw
	end

	-- ===== PD регулятор с динамическим D (формула Felis) =====
	local P_error = roll_target_smoothed - roll_now    -- ошибка крена (град)
	local W = get(roll_spd) or 0                       -- угловая скорость (град/сек)
	local W2 = get(roll_acc) or 0                      -- угловое ускорение

	-- ЗАЩИТА ОТ NaN (критично!):
	-- Датареф P_dot (угловое ускорение) в некоторых условиях XP12 возвращает
	-- nan. "or 0" от nan НЕ защищает (nan это число, не nil). Без этой проверки
	-- nan заражает PID -> roll_act_v2 -> элероны (ail=nan), и крен не работает,
	-- самолёт не идёт по маршруту. Проверка x~=x ловит nan.
	if W ~= W then W = 0 end
	if W2 ~= W2 then W2 = 0 end
	if P_error ~= P_error then P_error = 0 end

	-- БАЗОВЫЕ КОЭФФИЦИЕНТЫ ДЛЯ ИЛ-76
	-- После теста 15.06.2026: K_P уменьшен с 0.08 до 0.05 (меньше резкости)
	-- D_base увеличен с 0.06 до 0.10 (сильнее гасит скорость крена)
	local K_P = 0.05
	local D_base = 0.10

	-- Зависимость K_P от Маха (при малой скорости больше реакция)
	local current_mach = get(mach) or 0.3
	if current_mach < 0.5 then
		-- На малых M (взлёт/посадка) — K_P увеличивается
		K_P = K_P + (0.5 - current_mach) * 0.04
	end

	-- ДИНАМИЧЕСКИЙ D-ФАКТОР
	-- При большем ускорении D становится сильнее (агрессивнее гасит)
	local W2_abs = math.abs(W2)
	local D_factor = D_base * (0.5 + 0.01 * W2_abs / (0.01 * W2_abs + 1))

	-- Итоговый PD
	local PID = P_error * K_P - W * D_factor

	-- ===== Сглаживание команды (Felis: passed * 5) =====
	roll_act_v2 = roll_act_v2 + (PID - roll_act_v2) * dt * 5

	-- ФИНАЛЬНАЯ ЗАЩИТА ОТ NaN: если команда стала nan - сброс в 0.
	-- Иначе nan "залипает" навсегда (roll_act_v2 в следующем кадре = nan+...=nan)
	if roll_act_v2 ~= roll_act_v2 then roll_act_v2 = 0 end

	-- ===== Лимит хода элеронов =====
	local AIL_LIMIT = 0.7
	if roll_act_v2 > AIL_LIMIT then roll_act_v2 = AIL_LIMIT
	elseif roll_act_v2 < -AIL_LIMIT then roll_act_v2 = -AIL_LIMIT end

	-- Записываем команду элеронов
	set(ap_roll_comm, roll_act_v2)

	-- ===== Диагностика [ROLL] раз в 2 сек =====
	roll_holder_diag_timer = roll_holder_diag_timer + dt
	if roll_holder_diag_timer >= 2.0 then
		-- print(string.format(
		-- "[ROLL] tgt_raw=%+.1f° tgt_sm=%+.2f° now=%+.2f° err=%+.2f° W=%+.2f°/s ail=%+.3f K_P=%.3f",
		-- roll_target_raw, roll_target_smoothed, roll_now, P_error, W,
		-- roll_act_v2, K_P))
		roll_holder_diag_timer = 0
	end
end


-- =====================================================================
-- YAW_HOLDER_V2 — Демпфер рысканья (yaw damper) по логике АБСУ Felis Ту-154
-- =====================================================================
-- Дата: 16.06.2026
-- Сессия: 17 (закрепление АП)
-- 
-- НАЗНАЧЕНИЕ:
-- Гашение качаний по рысканью (yaw oscillations). Это отдельная функция
-- от управления курсом. Yaw damper:
--   - При раскачке самолёта по рысканью → даёт компенсирующий ввод РН
--   - Стабилизирует полёт в турбулентности
--   - Помогает в координированных разворотах
--
-- ЛОГИКА (из absu_controls.lua строки 1733-1744):
--   local yaw_W = get(yaw_rate)
--   absu_yaw_damp = сглаженная производная yaw_W (фильтр τ=2.5)
--   yaw_act = -2.5/25 * absu_yaw_damp - 4.5/25 * yaw_W * (спец режим)
--   Лимит: ±0.4 (40% хода РН)
--
-- АДАПТАЦИЯ ДЛЯ ИЛ-76:
--   - K_damp = 0.10 (2.5/25 = 0.10) — коэффициент демпфирования
--   - K_rate = 0.05 (мягче чем у Ту-154 — Ил-76 тяжелее и инертнее)
--   - Лимит ±0.3 (30% хода РН) — мягче чем у Ту-154
--
-- АКТИВАЦИЯ: датареф il76/autopilot/use_yaw_holder_v2 = 1 (по умолчанию)
-- =====================================================================

-- Переменные состояния yaw_holder_v2 (модульный scope)
local yaw_damp_smoothed = 0   -- сглаженная производная yaw_rate
local yaw_rate_prev = 0       -- предыдущая угловая скорость рысканья
local yaw_diag_timer = 0      -- таймер для диагностики

function yaw_holder_v2()
	-- АП выключен — не управляем РН через v2
	if get(ap_on) ~= 1 then
		-- Возвращаем управление штатной логике автора
		yaw_logic()
		return
	end

	local dt = get(frame_time) or 0.025
	local yaw_W = get(yaw_spd) or 0   -- угловая скорость рысканья (deg/sec)

	-- =====================================================================
	-- ЛОГИКА FELIS: сглаженная производная угловой скорости рысканья
	-- =====================================================================
	-- Это устраняет колебания yaw_rate, оставляя только истинные движения
	-- Фильтр: y_new = y_old * τ/(τ+dt) + (input - prev) * τ/(τ+dt)
	local tau = 2.5  -- постоянная времени фильтра (Felis значение)
	yaw_damp_smoothed = (tau/(tau+dt)) * yaw_damp_smoothed + (tau/(tau+dt)) * (yaw_W - yaw_rate_prev)
	yaw_rate_prev = yaw_W

	-- =====================================================================
	-- РАСЧЁТ ВЫХОДНОЙ КОМАНДЫ РН (yaw_act)
	-- =====================================================================
	-- Адаптировано для Ил-76 (мягче чем Ту-154 — тяжелее и инертнее):
	local K_damp = 0.10  -- демпфирование (производной)
	local K_rate = 0.05  -- учёт текущей yaw_rate (мягче)

	local yaw_act = -K_damp * yaw_damp_smoothed - K_rate * yaw_W

	-- =====================================================================
	-- ОГРАНИЧЕНИЕ команды (защита от резких отклонений РН)
	-- =====================================================================
	local YAW_LIMIT = 0.3  -- максимум 30% хода РН
	if yaw_act > YAW_LIMIT then yaw_act = YAW_LIMIT
	elseif yaw_act < -YAW_LIMIT then yaw_act = -YAW_LIMIT end

	-- Записываем в датареф управления РН
	set(ap_yaw_comm, yaw_act)

	-- =====================================================================
	-- ДИАГНОСТИКА раз в 2 сек
	-- =====================================================================
	yaw_diag_timer = yaw_diag_timer + dt
	if yaw_diag_timer >= 2.0 then
		-- print(string.format(
		-- "[YAW] yaw_rate=%+.3f deg/s damp=%+.4f yaw_act=%+.3f slip=%+.2f",
		-- yaw_W, yaw_damp_smoothed, yaw_act, get(slip) or 0))
		yaw_diag_timer = 0
	end
end


local vh_diag_timer = 0 -- таймер диагностики vertical/horizontal_logic (Стаб V/Mach/ЛАНД-V, ЗК/ЛАНД-H/Маршрут)

function vertical_logic()

	current_speed = get(ias) * 1.852

	if(get(ap_on) == 1 and get(pitch_mode) ~= 0 and get(ap_vertical_ch) == 1) then
		
		if get(ap_v_mode_selected) == 0 then -- удержание барометрической высоты H

			msl = get(msl_alt) * 3.28083
			real_alt = (msl + (29.92 - get(baro_press)) * 1000) * 0.3048

			alt_diff = real_alt - get(needed_msl_alt)
			spd_coef = math.min(1, math.abs(alt_diff / 100)) * 5

			pitch_need = 0

			pitch_coef = 0
			current_mach = get(mach)

			if current_mach < 1 then
				pitch_coef = interpolate(h_stab_pitch_tbl, current_mach)
			else pitch_coef = 1 end

			if math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff > 25 then
				pitch_need = get(ap_pitch_reach) - (pitch_step * 2 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff > 25 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed > -spd_coef then 
						pitch_need = get(ap_pitch_reach) - (pitch_step * 1 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed < -spd_coef then
						pitch_need = get(ap_pitch_reach) + (pitch_step * 1 * passed * pitch_coef)
					end
				end
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff < -25 then
				pitch_need = get(ap_pitch_reach) + (pitch_step * 2 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff < -25 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed < spd_coef then 
						pitch_need = get(ap_pitch_reach) + (pitch_step * 1 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed > spd_coef then
						pitch_need = get(ap_pitch_reach) - (pitch_step * 1 * passed * pitch_coef)
					end
				end	
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff > 10 then
				pitch_need = get(ap_pitch_reach) - (pitch_step * 1 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff > 10 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed > -spd_coef then 
						pitch_need = get(ap_pitch_reach) - (pitch_step * 0.5 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed < -spd_coef then
						pitch_need = get(ap_pitch_reach) + (pitch_step * 0.5 * passed * pitch_coef)
					end
				end
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff < -10 then
				pitch_need = get(ap_pitch_reach) + (pitch_step * 1 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff < -10 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed < spd_coef then 
						pitch_need = get(ap_pitch_reach) + (pitch_step * 0.5 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed > spd_coef then
						pitch_need = get(ap_pitch_reach) - (pitch_step * 0.5 * passed * pitch_coef)
					end
				end	
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff > 0 then
				pitch_need = get(ap_pitch_reach) - (pitch_step * 0.2 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff > 0 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed > -spd_coef then 
						pitch_need = get(ap_pitch_reach) - (pitch_step * 0.1 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed < -spd_coef then
						pitch_need = get(ap_pitch_reach) + (pitch_step * 0.1 * passed * pitch_coef)
					end
				end
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) > 0 and alt_diff < 0 then
				pitch_need = get(ap_pitch_reach) + (pitch_step * 0.2 * passed * pitch_coef)
			elseif math.abs(alt_diff) - math.abs(alt_diff_last) < 0 and alt_diff < 0 then
				if passed > 0 then 
					if (alt_diff - alt_diff_last) / passed < spd_coef then 
						pitch_need = get(ap_pitch_reach) + (pitch_step * 0.1 * passed * pitch_coef)
					elseif (alt_diff - alt_diff_last) / passed > spd_coef then
						pitch_need = get(ap_pitch_reach) - (pitch_step * 0.1 * passed * pitch_coef)
					end
				end				
			else
				pitch_need = get(ap_pitch_reach)
			end

			V_smth = V_stab

			alt_diff_last = alt_diff
			set(ap_pitch_reach, pitch_need)
			gs_error = 0

		elseif get(ap_v_mode_selected) == 1 then -- удержание приборной скорости через тангаж

			if(get(autothrottle_mode) ~= 0) then
				set(ap_vertical_ch, 0)
				return
			end
			
			pitch_coef = 0

			current_mach = get(mach)

			if current_mach < 1 then
				pitch_coef = interpolate(v_stab_pitch_tbl, current_mach)
			else pitch_coef = 1 end

			needed_speed = get(needed_speed_pitch)

			speed_error = needed_speed - current_speed
			speed_rate = (current_speed - prev_speed) / get(frame_time)

			if math.abs(speed_error) < 5 and math.abs(speed_rate) < 1 then
				speed_int = speed_int + speed_error * get(frame_time)
			else
				speed_int = speed_int * 0.995
			end

			speed_int = clamp(speed_int, -3, 3)

			speed_error = clamp(speed_error, -50, 50)

			if math.abs(speed_error) < 2 then
				speed_error = 0
			end

			needed_pitch = get(pitch_balance) - ((Kff_speed * (needed_speed - current_speed) - Kp_speed * speed_error - Kd_speed * speed_rate - Ki_speed * speed_int) * pitch_coef)
			set(ap_pitch_reach, needed_pitch)
			gs_error = 0

		elseif get(ap_v_mode_selected) == 2 then -- удержание числа Маха через тангаж

			if(get(autothrottle_mode) ~= 0) then
				set(ap_vertical_ch, 0)
				return
			end

			needed_mach = get(needed_mah_speed_pitch)
			current_mach = get(mach)
			mach_error = needed_mach - current_mach

			if math.abs(mach_error) < 0.002 then
				mach_error = 0
			end

			mach_int = mach_int + mach_error * Ki_stab_mach * get(frame_time)
    		mach_int = clamp(mach_int, -3.0, 3.0)

			pitch_cmd = mach_error * Kp_stab_mach + mach_int
			pitch_cmd = clamp(pitch_cmd, -8.0, 8.0)

			needed_pitch = get(pitch_balance) - pitch_cmd
			set(ap_pitch_reach, needed_pitch)

			V_smth = V_stab
			gs_error = 0

		elseif get(ap_v_mode_selected) == 3 then -- полёт по глиссаде

			gs_error = gs_error + (get(nav1_vdef_dot) - gs_error) * passed * 5

			gs_rate = (gs_error - prev_gs) / get(frame_time)
    		prev_gs = gs_error

			if math.abs(gs_error) < 0.7 then
				gs_int = gs_int + gs_error * Ki_glide * get(frame_time)
			else
				gs_int = gs_int * 0.98
			end

			gs_int = clamp(gs_int, -2, 2)

			pitch_cmd = -Kp_glide * gs_error - Kd_glide * gs_rate - gs_int

			needed_pitch = get(pitch_balance) + pitch_cmd
			needed_pitch = clamp(needed_pitch, -10, 10)
			set(ap_pitch_reach, needed_pitch)

		end

		vh_diag_timer = vh_diag_timer + get(frame_time)
		if vh_diag_timer >= 2.0 then
			print(string.format(
				"[VERT] v_mode=%d pitch_reach=%+.2f° pitch_now=%+.2f° gs_err=%+.3f V=%.1f alt_diff=%+.1fft roll=%+.1f°",
				get(ap_v_mode_selected), get(ap_pitch_reach), get(sim_pitch_now), gs_error, current_speed,
				alt_diff or 0, get(sim_roll_now) or 0))
			vh_diag_timer = 0
		end


	else
		V_smth = V_stab
	end

	prev_speed = current_speed
	prev_mach = get(mach)
	V_last = V_smth

end

	---------------------
	-- Roll logic
	---------------------

function roll_logic()
	if(get(ap_on) == 1 and get(roll_mode) ~= 0) then
		current_roll = get(sim_roll_now)
		roll_rate = (current_roll - get(ap_prev_roll)) / get(frame_time)
		set(ap_prev_roll, current_roll)

		needed_roll = get(ap_roll_reach)

		roll_error = needed_roll - current_roll

		target_yoke = Kp * roll_error - Kd * roll_rate
		target_yoke = math.max(-1, math.min(1, target_yoke))

		current_ap_roll_com = get(ap_roll_comm)

		delta = target_yoke - current_ap_roll_com
		max_delta = max_yoke_rate * get(frame_time)

		if delta > max_delta then
			delta = max_delta
		elseif delta < -max_delta then
			delta = -max_delta
		end

		yoke_roll_ratio = current_ap_roll_com + delta
		set(ap_roll_comm, math.max(-1, math.min(1, yoke_roll_ratio)))
	else
		set(ap_roll_reach, 0)
		set(ap_roll_comm, 0)
	end
end

local hz_diag_timer = 0 -- таймер диагностики horizontal_logic (ЗК/ЛАНД-H/Маршрут)
local horizontal_ch_was_active = false -- флаг: ap_horizontal_ch был активен в прошлом кадре (детект включения)

function horizontal_logic()
	if(get(ap_on) == 1 and get(roll_mode) ~= 0 and get(ap_horizontal_ch) == 1) then

		-- ===== ПРИ ВКЛЮЧЕНИИ горизонтального канала: сброс накопленных =====
		-- значений loc_int/prev_loc (захват линии ЛЗП), иначе они хранят
		-- "старое" состояние с прошлого использования режима и при включении
		-- дают резкий скачок производной (loc_rate) -> излишний крен.
		if not horizontal_ch_was_active then
			loc_int = 0
			prev_loc = crs_deviation_last or 0
			horizontal_ch_was_active = true
		end
		
		if get(ap_mode_selected) == 0 then -- захват ILS/VOR

			if(get(cr_flag) == 0) then
				set(ap_horizontal_ch, 0)
				return
			end

			roll_command = hold_line(get(obs1), get(nav1_hdef_dot))
			set(ap_roll_reach, roll_command)

		elseif get(ap_mode_selected) == 1 then -- удержание заданного курса

			roll_command = hdg_hold(get(needed_hdg))
			set(ap_roll_reach, roll_command)

		elseif get(ap_mode_selected) == 2 then -- полёт по навигационному вычислителю. В модели кроме GNS430 ничего нет, поэтому данные берём от неё

			roll_command = hold_line(get(gps_dir_degt), get(gps_hdef_dot))
			set(ap_roll_reach, roll_command)

		end


		hz_diag_timer = hz_diag_timer + get(frame_time)
		if hz_diag_timer >= 2.0 then
			-- целевой курс зависит от активного режима:
			-- h_mode=0 (ЛАНД-H) -> obs1 (курс ILS/VOR), h_mode=1 (ЗК) -> needed_hdg (диск АП),
			-- h_mode=2 (Маршрут) -> gps_dir_degt (линия пути по GPS)
			local target_crs = get(needed_hdg)
			if get(ap_mode_selected) == 0 then target_crs = get(obs1)
			elseif get(ap_mode_selected) == 2 then target_crs = get(gps_dir_degt) end
			print(string.format(
				"[HORZ] h_mode=%d roll_reach=%+.2f° roll_now=%+.2f° hdg_now=%.1f° target_crs=%.1f° loc_err=%+.3f loc_int=%+.3f",
				get(ap_mode_selected), get(ap_roll_reach), get(sim_roll_now), get(hdg_now), target_crs, loc_error or 0, loc_int or 0))
			hz_diag_timer = 0
		end


	else
		set(horizontal_lit, 0)
		horizontal_ch_was_active = false
	end
end

function hdg_hold(heading)

	if heading >= 360 then
		heading = heading - 360
	elseif heading < 0 then
		heading = heading + 360
	end

	current_heading = get(current_hdg)

	course_diff = heading - current_heading
	if course_diff > 180 then course_diff = course_diff - 360
	elseif course_diff < -180 then course_diff = course_diff + 360 end

	-- ===== ДЕМПФИРОВАНИЕ по скорости рыскания (устранение раскачки) =====
	-- Без D-члена самолёт гонится за курсом, проскакивает его (overshoot)
	-- и качается влево-вправо. Тяжёлый Ил-76 после ↑тяги/элеронов раскачивало.
	-- yaw_spd (sim/.../R) = скорость рыскания град/сек. Вычитаем её из ошибки:
	-- когда самолёт быстро доворачивает к курсу, команда крена гасится заранее.
	local yaw_rate_now = get(yaw_spd) or 0
	if yaw_rate_now ~= yaw_rate_now then yaw_rate_now = 0 end  -- защита от nan
	local K_hdg_D = 3.0   -- коэффициент демпфирования (подбираемый)

	-- Целевой крен = пропорциональная ошибка курса минус демпфер по рысканию
	course_diff = course_diff - yaw_rate_now * K_hdg_D

	if course_diff > 30 then
		course_diff = 30
	elseif course_diff < -30 then
		course_diff = -30
	end

	return course_diff
end

function hold_line(crs, crs_deviation)

	crs_deviation_last = crs_deviation
	loc_error = crs_deviation
	loc_rate = (loc_error - prev_loc) / get(frame_time)
	prev_loc = loc_error

	-- ANTI-WINDUP: не копим интегратор, если регулятор уже упёрся в
	-- ограничение по курсу (loc_max_diff_course). Раньше loc_int мог
	-- "залипать" на потолке (+-5) и держать самолёт в стороне от линии
	-- на десятки секунд, создавая незатухающее рысканье (период ~190с).
	local pre_offset = -Kp_loc * loc_error - Kd_loc * loc_rate - loc_int
	local saturated = math.abs(pre_offset) >= loc_max_diff_course

	if math.abs(loc_error) < 0.7 and not saturated then
        loc_int = loc_int + loc_error * Ki_loc * get(frame_time)
    else
        loc_int = loc_int * 0.98
    end

	
	loc_int = clamp(loc_int, -2, 2)
	hdg_offset = -Kp_loc * loc_error - Kd_loc * loc_rate - loc_int

	hdg_offset = clamp(hdg_offset, -loc_max_diff_course, loc_max_diff_course)
	target_hdg = crs - hdg_offset

	roll_command = hdg_hold(target_hdg)
	return roll_command

end

function yaw_logic()
	if(get(ap_on) == 1 and get(curse_mode) ~= 0) then
		yaw_now = get(yaw_spd)
		needed_yaw = 0.01
		
		yaw_abs_speed = math.abs(yaw_now)

		if yaw_abs_speed < 1.0 then
			needed_yaw = yaw_abs_speed * 0.005
		elseif yaw_abs_speed < 0.5 then
			needed_yaw = yaw_abs_speed * 0.001
		elseif yaw_abs_speed < 0.25 then
			needed_yaw = yaw_abs_speed * 0.0001
		elseif yaw_abs_speed < 0.1 then
			needed_yaw = yaw_abs_speed * 0.00001
		end
		if yaw_now < 0 then
			set(ap_yaw_comm, needed_yaw)
		elseif yaw_now > 0 then
			set(ap_yaw_comm, -needed_yaw)
		else
			set(ap_yaw_comm, 0.0)
		end
	else
		set(ap_yaw_comm, 0)
	end
end

-- Таблица коэффициентов gain по IAS (км/ч). Адаптировано из Felis АБСУ Ту-154.
-- На малой скорости АТ менее агрессивен (gain меньше), на крейсере полный.
local AT_gain_tbl = {
	{ 0,   0.33 },
	{ 300, 0.33 },
	{ 330, 0.5 },
	{ 400, 1.0 },
	{ 1000, 1.0 },
}

-- Линейная интерполяция по таблице {{x1,y1}, {x2,y2}, ...}
local function at_interp(tbl, x)
	if x <= tbl[1][1] then return tbl[1][2] end
	for i = 2, #tbl do
		if x <= tbl[i][1] then
			local x1, y1 = tbl[i-1][1], tbl[i-1][2]
			local x2, y2 = tbl[i][1], tbl[i][2]
			return y1 + (y2 - y1) * (x - x1) / (x2 - x1)
		end
	end
	return tbl[#tbl][2]
end

local prev_airspeed_at = 0  -- для расчёта производной скорости
local at_diag_timer = 0     -- таймер для диагностического вывода в SASL-лог
local auto_trim_diag_timer = 0  -- таймер для диагностики auto_trim
local auto_trim_diag2_timer = 0  -- таймер для диагностики [TRIM2] (работает всегда, даже при ap_on=0)

-- ВАЖНО: эти переменные ДОЛЖНЫ быть local на уровне модуля!
-- В SASL 3 любое неизвестное глобальное имя проверяется через __index
-- и попадает в логи как ERROR "can't load component <name>".
local auto_trim_avg = 0       -- усреднённая команда АП по тангажу
local auto_trim_active = false -- состояние гистерезиса триммирования

function at_logic()

	cur_throttle = (get(engine_throttle_lever_1) + get(engine_throttle_lever_2) + get(engine_throttle_lever_3) + get(engine_throttle_lever_4)) * 0.25

	if(get(ap_on) == 1 and get(autothrottle_mode) ~= 0) then

		if cur_throttle ~= prev_cur_throttle then
			set(autothrottle_mode, 0)
			-- print(string.format("[AT] ОТКЛ! cur=%.4f prev=%.4f (пилотский ввод РУД?)", cur_throttle, prev_cur_throttle))
			return
		end

		local dt = get(frame_time)
		if dt <= 0 then dt = 0.025 end  -- защита от деления на 0

		-- Алгоритм АТ адаптирован из Felis АБСУ Ту-154 (absu_at.lua, AT_mode == 3):
		-- P = ошибка скорости, D = производная IAS (а НЕ local_ax!)
		-- К_D отрицательный — гасит разгон.

		-- P: ошибка скорости (нужная - текущая)
		local P = get(needed_speed) - airspeed

		-- D: производная скорости (продольное ускорение из самой IAS)
		-- Это КОРРЕКТНОЕ продольное ускорение, не зависит от крена.
		local D = (airspeed - prev_airspeed_at) / dt
		prev_airspeed_at = airspeed

		-- Коэффициенты как у Felis
		local K_P = 0.003
		local K_D = -0.05  -- отрицательный: если ускоряется (D>0) → команда меньше

		-- Gain по скорости (на малых скоростях АТ мягче)
		local gain = at_interp(AT_gain_tbl, airspeed)

		-- Команда — это СКОРОСТЬ изменения позиции РУД, не сама позиция
		local thr_rate = (P * K_P + D * K_D) * gain

		-- Ограничение скорости изменения РУД (как у Felis — ±0.3)
		if thr_rate > 0.3 then thr_rate = 0.3
		elseif thr_rate < -0.3 then thr_rate = -0.3 end

		-- Применяем команду как ИНКРЕМЕНТ к текущей позиции
		target = cur_throttle + thr_rate * dt

		-- Клампим в физический диапазон
		if target > 1.0 then target = 1.0
		elseif target < 0.0 then target = 0.0 end

		set(engine_throttle_lever_1, target)
		set(engine_throttle_lever_2, target)
		set(engine_throttle_lever_3, target)
		set(engine_throttle_lever_4, target)

		-- Диагностика: раз в 0.5 сек печать состояния
		at_diag_timer = at_diag_timer + dt
		if at_diag_timer >= 0.5 then
			-- print(string.format("[AT] V=%.1f need=%.1f P=%.2f D=%.3f gain=%.2f roll=%.1f° thro=%.3f target=%.3f",
			-- airspeed, get(needed_speed), P, D, gain, get(sim_roll_now), cur_throttle, target))
			at_diag_timer = 0
		end


	else
		prev_airspeed = airspeed
		prev_airspeed_at = airspeed  -- держим в синхроне когда АТ выключен
	end

	prev_cur_throttle = (get(engine_throttle_lever_1) + get(engine_throttle_lever_2) + get(engine_throttle_lever_3) + get(engine_throttle_lever_4)) * 0.25

end

-- Глобально (вне функции) хранятся:
--   aps_timer — таймер до срабатывания
--   aps_was_active — флаг что АПС сейчас командует мотором
--   aps_last_cmd — последнее значение stab_valve, которое выставил АПС
function aps_logic()

	-- Диагностика: первый раз когда АПС активирован
	if get(aps_mode) ~= 0 and not aps_diag_was_on then
		-- print(string.format("[APS] АПС активен: режим=%d, ap_on=%d, alt=%.0fм", 
		-- get(aps_mode), get(ap_on), get(msl_alt)))
		aps_diag_was_on = true
	elseif get(aps_mode) == 0 and aps_diag_was_on then
		aps_diag_was_on = false
	end

	-- Проверка вмешательства пилота: если stab_valve отличается от того,
	-- что мы установили в прошлом кадре — кто-то нажал ручную кнопку.
	-- Отключаем АПС для безопасности (как АТ отключается от движения РУД).
	if aps_was_active and get(stab_valve) ~= aps_last_cmd then
		set(aps_mode, 0)
		set(aps_on_lit, 0)
		set(aps_on_dubl_lit, 0)
		set(aps_off_lit, 1)
		aps_was_active = false
		aps_timer = 0
		return
	end

	-- АПС работает только при включённом АП и активном канале АПС
	if(get(ap_on) == 1 and get(aps_mode) ~= 0) then

		-- Запрет автоматической перестановки при выпущенных шасси в воздухе
		-- (по РЛЭ Ил-76 — ограничение для предотвращения дисбаланса на посадке).
		-- Ниже 50 м (на земле и при посадке) АПС снова разрешён.
		if(get(gear1def) == 1 and get(gear2def) == 1 and get(msl_alt) > 50) then
			aps_timer = 0
			if aps_was_active then
				set(stab_valve, 0)
				aps_last_cmd = 0
				aps_was_active = false
			end
			return
		end

		-- ВРЕМЕННАЯ БЛОКИРОВКА АПС В ПОЛЁТЕ (12.06.2026):
		-- АПС автора и наш auto_trim конфликтуют — оба пытаются разгружать РВ
		-- разными датарефами (stab_valve vs elevator_trim_value), что приводит
		-- к "залипанию" стабилизатора в крайнем положении.
		-- Auto_trim в полёте работает через триммер РВ — этого достаточно
		-- для балансировки. АПС оставляем работать только на земле (msl_alt < 50)
		-- для предпосадочной балансировки.
		if get(msl_alt) > 50 then
			aps_timer = 0
			if aps_was_active then
				set(stab_valve, 0)
				aps_last_cmd = 0
				aps_was_active = false
			end
			return
		end

		-- Порог чувствительности по РВ: меньше на больших скоростях
		local elev_threshold = 2  -- по умолчанию (закрылки убраны, V < 400)
		if get(flap_status) > 0 then
			elev_threshold = 5    -- с механизацией реагируем позже
		elseif airspeed > 400 then
			elev_threshold = 1.5  -- на крейсере малое отклонение РВ = большой момент
		end

		if math.abs(get(elevator_L)) >= elev_threshold then
			aps_timer = aps_timer + passed

			if aps_timer >= 5 then
				local cmd
				if get(elevator_L) > 0 then
					cmd = 1   -- РВ задней кромкой вниз → нос идёт вверх → стабилизатор в ПИК (+2°) для разгрузки
				else
					cmd = -1  -- РВ задней кромкой вверх → нос идёт вниз → стабилизатор в КАБР (-9°) для разгрузки
				end

				-- ЗАЩИТА ОТ УПОРОВ:
				-- Не двигаем стабилизатор за пределы безопасного диапазона.
				-- Это предотвращает залипание в крайнем положении при долгой команде АП.
				local current_stab = get(stab_position)
				if cmd > 0 and current_stab >= 1.5 then
					cmd = 0  -- уже в зоне ПИК, не двигаем дальше
				elseif cmd < 0 and current_stab <= -8.5 then
					cmd = 0  -- уже в зоне КАБР, не двигаем дальше
				end

				if cmd ~= aps_last_cmd then
					-- print(string.format("[APS] Активация: РВ=%.2f° → stab_valve=%d (stab_pos=%.2f°)",
					-- get(elevator_L), cmd, current_stab))
				end
				set(stab_valve, cmd)
				aps_last_cmd = cmd
				aps_was_active = true
			end
		else
			aps_timer = 0
			if aps_was_active then
				set(stab_valve, 0)
				aps_last_cmd = 0
				aps_was_active = false
			end
		end

	else
		-- Канал АПС выключен — снять команду движения, если её ставил АПС
		aps_timer = 0
		if aps_was_active then
			set(stab_valve, 0)
			aps_last_cmd = 0
			aps_was_active = false
		end
	end

end

-- ===================================================================
-- AUTO-TRIM: автоматическое управление триммером/стабилизатором для разгрузки РВ
-- ===================================================================
-- Пока АП включён и РВ отклонён больше порога — крутим elevator_trim_valve
-- в том же направлении что и кнопки пилота [ и ]. Это разгружает РВ к нейтрали.
-- elevator_trim_control() в flight_controls.lua сам обрабатывает значение и
-- двигает физический стабилизатор + прибор СТАБ + связанные датарефы.
-- =========================================================================
-- AUTO-TRIM по архитектуре АБСУ Felis Ту-154 (13.06.2026)
-- =========================================================================
-- Принципы (как в АБСУ-154):
--   1. Усреднение РВ за окно (3 сек) — не дёргать на болтанку
--   2. Запуск только если |avg_elev| > 2° дольше 2 сек (по РЛЭ Ил-76)
--   3. САМООБУЧЕНИЕ ЗНАКА:
--      - При первом запуске направление крутим по умолчанию
--      - Через 1.5 сек проверяем РВ: ушёл к нулю или дальше?
--      - Если дальше — знак неправильный, переворачиваем и запоминаем
--      - Запомненный знак сохраняем до перезапуска самолёта
--   4. Защита от упоров триммера
--   5. По РЛЭ — гистерезис: запуск ±2°, остановка ±0.5°

local trim_sign = 1            -- текущий знак команды (обучаемый): +1 или -1
local trim_sign_learned = false -- знак уже подтверждён?
local elev_window = {}          -- кольцевой буфер усреднения РВ
local elev_window_size = 12     -- ~3 сек при 4 Гц обновлении update()
local elev_window_idx = 1
local trim_active = false       -- сейчас крутим триммер?
local trim_above_threshold_time = 0  -- сколько РВ выше порога подряд
local sign_test_started_time = 0     -- когда начался тест знака
local sign_test_initial_elev = 0     -- РВ в момент начала теста

-- =========================================================================
-- Усреднение РВ — кольцевой буфер
-- =========================================================================
local function elev_average_update(new_elev)
	elev_window[elev_window_idx] = new_elev
	elev_window_idx = elev_window_idx % elev_window_size + 1

	local sum = 0
	local count = 0
	for i = 1, elev_window_size do
		if elev_window[i] ~= nil then
			sum = sum + elev_window[i]
			count = count + 1
		end
	end
	if count == 0 then return new_elev end
	return sum / count
end

function auto_trim()

	-- ДИАГНОСТИКА [TRIM2] раз в 1 сек - работает ВСЕГДА (даже при ap_on=0),
	-- чтобы видеть момент отключения АП и что происходит с триммером/
	-- тангажом сразу после (для разбора жалобы "после отключения АП
	-- стаб показывает кабр, а самолёт пикирует")
	auto_trim_diag2_timer = (auto_trim_diag2_timer or 0) + (get(frame_time) or 0.025)
	if auto_trim_diag2_timer >= 1.0 then
		print(string.format(
		"[TRIM2] ap_on=%d ap_pitch_comm=%+.3f elev_trim=%+.3f stab_visual=%+.2f° stab_real=%+.2f° pitch_now=%+.2f° vs=%+.1f",
		get(ap_on), get(ap_pitch_comm), get(elevator_trim), get(stab_position), get(xp_stab_actual_diag),
		get(sim_pitch_now), get(vertical_speed) or 0))
		auto_trim_diag2_timer = 0
	end

	-- АПС в полёте отключён (моя прошлая правка), но на всякий случай:
	if aps_was_active then
		set(elevator_trim_valve, 0)
		return
	end

	-- АП выключен — не трогаем триммер
	if get(ap_on) ~= 1 then
		set(elevator_trim_valve, 0)
		return
	end

	-- =====================================================================
	-- ПРЯМОЕ УПРАВЛЕНИЕ — ЛОГИКА FELIS ТУ-154 (упрощено 15.06.2026)
	-- =====================================================================
	-- Раньше у нас было сложно: усреднение avg за 8 сек + гистерезис + force_start.
	-- Это давало РАСКАЧКУ — триммер останавливался, потом колебался.
	--
	-- В Felis Ту-154 (absu_controls.lua строки 1662-1665) логика ПРОСТАЯ:
	--   if pitch_act > 0.01 then trimm = +1
	--   elseif pitch_act < -0.01 then trimm = -1
	--   else trimm = 0
	--
	-- БЕЗ усреднения, БЕЗ гистерезиса. Команда триммеру = знак команды РВ.
	--
	-- Физическая логика:
	--   1. АП даёт команду РВ +0.30 (нос вверх) → триммер крутит +1
	--   2. Стабилизатор делает кабр — самолёт идёт вверх
	--   3. АП "отпускает" команду РВ к 0 → триммер останавливается
	--   4. Стабилизатор остаётся на новой позиции
	--   5. Никаких колебаний — система естественным образом приходит в баланс
	-- =====================================================================
	local ap_pitch = get(ap_pitch_comm) or 0
	local dt = get(frame_time) or 0.025

	-- УЗКАЯ МЁРТВАЯ ЗОНА — чтобы не дёргать триммер при микро-отклонениях РВ
	-- 0.03 = 3% хода РВ (≈ 0.7° РВ при максимальном ±25°). По РЛЭ при отклонении
	-- РВ более чем на ±2° требуется балансировка стабилизатором.
	local DEADZONE = 0.03

	local cmd = 0

	-- ЗНАКИ ПРОВЕРЕНЫ ПОЛЁТНЫМ ТЕСТОМ 14.06.2026:
	--   AP тянет нос вверх (ap_pitch > 0) → нужен КАБР момент стабилизатора
	--     → elevator_trim в ПЛЮС → stab_def в МИНУС (физически КАБР)
	--     → cmd = +1
	--   AP давит нос вниз (ap_pitch < 0) → нужен ПИК момент
	--     → elevator_trim в МИНУС → stab_def в ПЛЮС (физически ПИК)
	--     → cmd = -1
	if ap_pitch > DEADZONE then
		cmd = 1
	elseif ap_pitch < -DEADZONE then
		cmd = -1
	else
		cmd = 0
	end

	-- =====================================================================
	-- ЗАЩИТА ОТ УПОРОВ ТРИММЕРА — ДИНАМИЧЕСКИЙ ЛИМИТ ПО ЗАКРЫЛКАМ
	-- =====================================================================
	-- Обновлено 15.06.2026 после полёта:
	-- Прежний лимит 0.5 был СЛИШКОМ узким — триммер упирался и не помогал
	-- АП балансировать. AP_pitch держался +0.30 (большая нагрузка на РВ),
	-- но триммер блокировался на 0.5. Это противоречит логике Felis Ту-154.
	--
	-- РЕШЕНИЕ: даём триммеру почти полный ход, только защита от физических
	-- упоров (±1.0). По РЛЭ Ил-76 диапазон стабилизатора достаточен для
	-- балансировки во всех режимах:
	--   - Чистая конфигурация: 2-4 КАБР (но может быть 5-7 при тяжёлом весе)
	--   - Закрылки 15-30°: 4-6 КАБР
	--   - Закрылки 43°: 6-7 КАБР
	local cur_trim = get(elevator_trim) or 0
	local flap_now = get(flap_status) or 0
	local TRIM_LIMIT
	if flap_now < 5 then
		TRIM_LIMIT = 0.85   -- было 0.5 — теперь почти полный ход
	elseif flap_now < 30 then
		TRIM_LIMIT = 0.92   -- было 0.7
	else
		TRIM_LIMIT = 0.95   -- было 0.9 — защита от физического упора 1.0
	end

	if cmd > 0 and cur_trim >= TRIM_LIMIT then
		cmd = 0
	elseif cmd < 0 and cur_trim <= -TRIM_LIMIT then
		cmd = 0
	end

	set(elevator_trim_valve, cmd)

	-- =====================================================================
	-- ДИАГНОСТИКА [TRIM] раз в 2 сек
	-- =====================================================================
	auto_trim_diag_timer = (auto_trim_diag_timer or 0) + dt
	if auto_trim_diag_timer >= 2.0 then
		print(string.format(
		"[TRIM] ap_on=%d AP_pitch=%+.3f elev_trim=%+.3f stab_visual=%+.2f° stab_real=%+.2f° pitch_now=%+.2f° cmd=%+d",
		get(ap_on), ap_pitch, cur_trim, get(stab_position), get(xp_stab_actual_diag), get(sim_pitch_now), cmd))
		auto_trim_diag_timer = 0
	end
end

-- =====================================================================
-- АВТО-ТРИММЕР ЭЛЕРОНОВ И РН (по аналогии с auto_trim() для РВ,
-- та же Felis-логика: знак команды АП -> знак движения триммера,
-- без усреднения и гистерезиса)
-- =====================================================================
local roll_trim_diag_timer = 0
local ROLL_TRIM_SPEED = 0.15 -- скорость движения триммера элеронов, ед/сек
local YAW_TRIM_SPEED = 0.15  -- скорость движения триммера РН, ед/сек
local ROLL_YAW_TRIM_DEADZONE = 0.05 -- мёртвая зона (5% команды АП)

function auto_trim_roll_yaw()
	-- АП выключен — триммер не двигаем (как и auto_trim для РВ)
	if get(ap_on) ~= 1 then
		return
	end

	local dt2 = get(frame_time) or 0.025

	-- ЭЛЕРОНЫ: АП тянет крен в одну сторону длительное время -> триммер
	-- элеронов постепенно разгружает команду АП (как РВ разгружается
	-- стабилизатором).
	local ap_roll = get(ap_roll_comm) or 0
	local roll_cmd = 0
	if ap_roll > ROLL_YAW_TRIM_DEADZONE then
		roll_cmd = 1
	elseif ap_roll < -ROLL_YAW_TRIM_DEADZONE then
		roll_cmd = -1
	end
	local cur_aileron_trim = get(aileron_trim_at) or 0
	local new_aileron_trim = cur_aileron_trim + roll_cmd * ROLL_TRIM_SPEED * dt2
	if new_aileron_trim > 1 then new_aileron_trim = 1
	elseif new_aileron_trim < -1 then new_aileron_trim = -1 end
	set(aileron_trim_at, new_aileron_trim)

	-- РН: АП тянет рыскание в одну сторону длительное время -> триммер РН
	-- постепенно разгружает команду АП.
	local ap_yaw = get(ap_yaw_comm) or 0
	local yaw_cmd = 0
	if ap_yaw > ROLL_YAW_TRIM_DEADZONE then
		yaw_cmd = 1
	elseif ap_yaw < -ROLL_YAW_TRIM_DEADZONE then
		yaw_cmd = -1
	end
	local cur_rudder_trim = get(rudder_trim_at) or 0
	local new_rudder_trim = cur_rudder_trim + yaw_cmd * YAW_TRIM_SPEED * dt2
	if new_rudder_trim > 1 then new_rudder_trim = 1
	elseif new_rudder_trim < -1 then new_rudder_trim = -1 end
	set(rudder_trim_at, new_rudder_trim)

	-- ДИАГНОСТИКА [TRIM_RY] раз в 2 сек
	roll_trim_diag_timer = roll_trim_diag_timer + dt2
	if roll_trim_diag_timer >= 2.0 then
		print(string.format(
		"[TRIM_RY] ap_roll=%+.3f aileron_trim=%+.3f roll_cmd=%+d | ap_yaw=%+.3f rudder_trim=%+.3f yaw_cmd=%+d",
		ap_roll, new_aileron_trim, roll_cmd, ap_yaw, new_rudder_trim, yaw_cmd))
		roll_trim_diag_timer = 0
	end
end

function clamp(value, min, max)
    if value < min then
        return min
    elseif value > max then
        return max
    else
        return value
    end
end

function interpolate(tbl, value)
    local lastActual = 0
    local lastReference = 0
    for _k, v in pairs(tbl) do
        if value == v[1] then
            return v[2]
        end
        if value < v[1] then
            local a = value - lastActual
            local m = v[2] - lastReference
            return lastReference + a / (v[1] - lastActual) * m
        end
        lastActual = v[1]
        lastReference = v[2]
    end
    return value - lastActual + lastReference
end

function line(x, x1, y1, x2, y2)  
	if x2 - x1 ~= 0 then 
		return (x - x1)*(y2 - y1)/(x2 - x1) + y1
	else return 0 
	end
end

function sign(x)
	if x >= 0 then return 1 else return -1 end
end

-- =====================================================================
-- apply_ap_to_controls() — выход АП на управление самолётом.
--
-- Принцип: команды АП записываются в "виртуальные триммеры" X-Plane
-- (sim/flightmodel2/controls/pitch_trim, roll_trim, yaw_trim).
-- X-Plane сам прокидывает их через FDM как добавку к команде пилота.
-- Override НЕ нужен — это штатный механизм.
--
-- Когда АП выключен — обнуляем виртуальные триммеры,
-- X-Plane работает как обычно от пилотского джойстика.
--
-- Внимание: эти датарефы НЕ совпадают со стандартным триммером РВ
-- (sim/cockpit2/controls/elevator_trim), который управляет переставным
-- стабилизатором в этой модели. Это отдельные системы.
-- =====================================================================
function apply_ap_to_controls()

	if get(ap_on) == 1 then
		-- АП включён.
		-- Включаем override джойстика по трём осям. Делаем каждый кадр на случай сброса.
		set(override_joystick_pitch, 1)
		set(override_joystick_roll, 1)
		set(override_joystick_heading, 1)

		-- Записываем команды АП (диапазон -1...+1).
		-- Внимание: пока АП включён, пилотский джойстик не действует.
		-- Чтобы вернуть управление — отключить АП.
		local ap_pitch = math.max(-1, math.min(1, get(ap_pitch_comm)))
		local ap_roll  = math.max(-1, math.min(1, get(ap_roll_comm)))
		local ap_yaw   = math.max(-1, math.min(1, get(ap_yaw_comm)))

		set(xp_ap_pitch_out, ap_pitch)
		set(xp_ap_roll_out,  ap_roll)
		set(xp_ap_yaw_out,   ap_yaw)
	else
		-- АП выключен — снимаем override, X-Plane возвращает управление пилоту.
		set(override_joystick_pitch, 0)
		set(override_joystick_roll, 0)
		set(override_joystick_heading, 0)
	end

end