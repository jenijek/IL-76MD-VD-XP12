-- Pitch trim commands drive X-Plane's trimmable stabilizer.
-- The reported physical angle feeds the tail animation and the APS limit checks.

dr_f("frame_time", "il76/time/frame_time")

-- Основной триммер (физика + индикация)
Cdref("elevator_trim", "il76/controls/elevator_trim")
Cdref("elevator_trim_lit", "il76/controls/elevator_trim_light")
Cdref("elevator_trim_valve", "il76/hydrosystem/elevator_trim_valve") -- ТОЛЬКО ручной ввод (кнопки/клавиши)
dr_f("elevator_trim_sim", "sim/cockpit2/controls/elevator_trim")

-- Стабилизатор (визуальная модель + кнопка быстрого триммирования АПС)
Cdref("stab_position", "il76/controls/stab_pos")
Cdref("stab_valve", "il76/hydrosystem/stab_valve")
defineProperty("xp_stab_actual", globalPropertyf("sim/flightmodel2/controls/stabilizer_deflection_degrees"))
Cdr_i("manual_stab_direction", "cust/il76/controls/stab_set")

-- Вход от АП (читаем напрямую, НЕ через общий "valve" — исключает гонку)
-- ИСПРАВЛЕНО 06.07.2026: было Cdref (создание), но flight_controls.lua
-- УЖЕ создаёт этот датареф — двойное Cdref давало WARN "already exists".
-- Здесь нужен только поиск существующего.
dr_f("ap_pitch_comm", "il76/autopilot/ap_pitch_comm")
dr_i("ap_on", "il76/autopilot/relay/ap_on")
dr_f("flap_status", "il76/flaps/flaps")

-- Реальная центровка (для сверки с графиком РЛЭ фиг.4.1-2, где угол
-- установки стабилизатора зависит от центровки, % САХ) — 09.07.2026
-- ИСПРАВЛЕНО (18.07.2026): sim/flightmodel/misc/cgz_ref_to_default
-- устарел в X-Plane 12.4.3. В справочнике прямо указано: старый
-- учитывал ЦТ БЕЗ топлива (ZFW), новый sim/flightmodel2/misc/cg_offset_z
-- учитывает топливо/груз - то есть замена ещё и ТОЧНЕЕ для нашей
-- задачи (сверка реальной центровки в полёте с графиком РЛЭ), раз
-- топливо меняется по ходу полёта, а старый датареф этого бы не показал.
dr_f("cg_offset_m", "sim/flightmodel2/misc/cg_offset_z") -- смещение ЦТ от базовой позиции, метры (с учётом топлива)

-- Питание (ОДНА проверка на весь файл, единственный источник истины)
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

local power_on_27v = false
local passed = get(frame_time)

-- Rates are trim ratio per second. The rapid rate corresponds to about
-- 0.62 degrees/second over the VD model's configured 10-degree span.
local quick_trim_rate = 0.008 / 14 * 1080 / 5
local elevator_trim_pos = get(elevator_trim_sim) or 0
local elevator_trim_SPEED = 0.008 / 14

-- ===== Ускоренное дотриммирование после изменения закрылков (только когда триммирует АП) =====
local prev_flap_status = nil
local flap_boost_timer = 0
local FLAP_BOOST_DURATION = 6.0
local FLAP_BOOST_MULTIPLIER = 3.0

-- ===== Диагностика =====
local trim_diag_timer = 0


-- Rapid trim and the legacy STAB commands share the same input.
local function set_held_direction(property, direction, phase)
    if phase == 0 or phase == 1 then
        set(property, direction)
    elseif phase == 2 and get(property) == direction then
        set(property, 0)
    end
    return 0
end

local function stab_up_handler(phase)
    return set_held_direction(manual_stab_direction, -1, phase)
end

local function stab_down_handler(phase)
    return set_held_direction(manual_stab_direction, 1, phase)
end

registerCommandHandler(findCommand("sim/flight_controls/pitch_trimA_up"), 0, stab_up_handler)
registerCommandHandler(findCommand("sim/flight_controls/pitch_trimA_down"), 0, stab_down_handler)
registerCommandHandler(sasl.createCommand("custcommand/il76/commands/toggle_stab_up", "Stab up"), 0, stab_up_handler)
registerCommandHandler(sasl.createCommand("custcommand/il76/commands/toggle_stab_down", "Stab down"), 0, stab_down_handler)

local function trim_up_handler(phase)
    return set_held_direction(elevator_trim_valve, 1, phase)
end

local function trim_down_handler(phase)
    return set_held_direction(elevator_trim_valve, -1, phase)
end

registerCommandHandler(findCommand("sim/flight_controls/pitch_trimB_up"), 0, trim_up_handler)
registerCommandHandler(findCommand("sim/flight_controls/pitch_trimB_down"), 0, trim_down_handler)
registerCommandHandler(findCommand("sim/flight_controls/pitch_trim_up"), 0, trim_up_handler)
registerCommandHandler(findCommand("sim/flight_controls/pitch_trim_down"), 0, trim_down_handler)

-- ════════════════════════════════════════════════════════════════════════════
-- КОМАНДА ОТ АП (перенесено из ap_mechanic.lua auto_trim(), логика Felis
-- Ту-154 без изменений: знак команды РВ -> знак движения триммера,
-- без усреднения/гистерезиса — просто теперь вычисляется ЗДЕСЬ, в том
-- же файле/кадре, что и применяется, без похода через общий датареф)
-- ════════════════════════════════════════════════════════════════════════════

local function compute_ap_trim_command()
	if get(ap_on) ~= 1 then return 0 end

	local ap_pitch = get(ap_pitch_comm) or 0
	local DEADZONE = 0.10  -- 10% хода РВ (~2° при ходе 21°) по РЛЭ: балансировка РВ не более 2°. Было 0.03 (0.6°) - слишком чувствительно, стаб уходил к упору на посадке

	local cmd = 0
	if ap_pitch > DEADZONE then cmd = 1
	elseif ap_pitch < -DEADZONE then cmd = -1 end

	-- Защита от упоров — динамический лимит по закрылкам (без изменений)
	local cur_trim = get(elevator_trim) or 0
	local flap_now = get(flap_status) or 0
	local TRIM_LIMIT
	if flap_now < 5 then TRIM_LIMIT = 0.85
	elseif flap_now < 30 then TRIM_LIMIT = 0.92
	else TRIM_LIMIT = 0.95 end

	if cmd > 0 and cur_trim >= TRIM_LIMIT then cmd = 0
	elseif cmd < 0 and cur_trim <= -TRIM_LIMIT then cmd = 0 end

	return cmd
end


-- ════════════════════════════════════════════════════════════════════════════
-- ОСНОВНОЙ ЦИКЛ
-- ════════════════════════════════════════════════════════════════════════════

function update()

	if ((get(bus_27v_r) or 0) > 22 or (get(bus_27v_l) or 0) > 22) then
		power_on_27v = true
	else
		power_on_27v = false
	end

	passed = get(frame_time)
	if passed == nil or passed <= 0 then passed = 0.02 end

	local stab_pos = get(xp_stab_actual) or 0
	set(stab_position, stab_pos)

	-- Manual input takes priority over automatic trim.
	local manual_cmd = get(elevator_trim_valve) or 0
	local quick_direction = get(manual_stab_direction) or 0
	if quick_direction == 0 and manual_cmd == 0 then
		quick_direction = get(stab_valve) or 0
	end
	if not power_on_27v then quick_direction = 0 end

	local ap_cmd = compute_ap_trim_command()
	local ap_is_driving = quick_direction == 0 and manual_cmd == 0 and ap_cmd ~= 0
	local final_cmd = manual_cmd ~= 0 and manual_cmd or ap_cmd
	if quick_direction ~= 0 then
		final_cmd = -quick_direction
	end

	-- ===== 3. Ускоренное дотриммирование после изменения закрылков =====
	local cur_flap = get(flap_status) or 0
	if prev_flap_status ~= nil and math.abs(cur_flap - prev_flap_status) > 0.5 then
		flap_boost_timer = FLAP_BOOST_DURATION
	end
	prev_flap_status = cur_flap

	local cur_trim_speed = elevator_trim_SPEED
	if flap_boost_timer > 0 then
		flap_boost_timer = flap_boost_timer - passed
		if ap_is_driving then
			cur_trim_speed = elevator_trim_SPEED * FLAP_BOOST_MULTIPLIER
		end
	end

	-- ===== 4. Интеграция — ЕДИНСТВЕННОЕ место, где меняется elevator_trim_pos =====
	local trim_rate = quick_direction ~= 0 and quick_trim_rate or cur_trim_speed * 120
	elevator_trim_pos = elevator_trim_pos + final_cmd * passed * trim_rate
	if elevator_trim_pos < -1 then elevator_trim_pos = -1
	elseif elevator_trim_pos > 1 then elevator_trim_pos = 1 end

	if elevator_trim_pos > 0.05 or elevator_trim_pos < -0.05 then
		set(elevator_trim_lit, 0)
	else
		set(elevator_trim_lit, 1)
	end

	set(elevator_trim, elevator_trim_pos)
	set(elevator_trim_sim, get(elevator_trim))

	-- ===== Диагностика [TRIM] раз в 1 сек =====
	trim_diag_timer = trim_diag_timer + passed
	if trim_diag_timer >= 1.0 then
		-- ИСПРАВЛЕНО (20.07.2026): предыдущая версия считала "% диапазона
		-- Плейн-мейкера", складывая статичную базу _cgZ из .acf (66.6")
		-- со смещением от НОВОГО датарефа cg_offset_z. Тест показал явно
		-- нефизичный результат (-49%, что невозможно для нормально
		-- загруженного самолёта) — у cg_offset_z, похоже, ДРУГАЯ точка
		-- отсчёта, чем была у старого cgz_ref_to_default, и складывать их
		-- напрямую нельзя. Пока честной калибровки нет — показываем
		-- ТОЛЬКО сырое смещение (см), это достоверно в любом случае и
		-- полезно для отслеживания ТРЕНДА (растёт/падает по мере
		-- выработки топлива), просто не как абсолютный "% САХ".
		local cg_offset_cm = get(cg_offset_m) * 100

		print(string.format(
			"[TRIM] ap_on=%d ap_pitch_comm=%+.3f manual_cmd=%+d ap_cmd=%+d final_cmd=%+d elev_trim=%+.3f stab_visual=%+.2f° stab_real=%+.2f° cg_offset=%+.1fсм",
			get(ap_on), get(ap_pitch_comm) or 0, manual_cmd, ap_cmd, final_cmd,
			elevator_trim_pos, stab_pos, get(xp_stab_actual) or 0, cg_offset_cm))
		trim_diag_timer = 0
	end
end
