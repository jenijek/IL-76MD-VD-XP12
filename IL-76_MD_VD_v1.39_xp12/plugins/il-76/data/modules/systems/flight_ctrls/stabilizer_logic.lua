-- ════════════════════════════════════════════════════════════════════════════
-- ЛОГИКА СТАБИЛИЗАТОРА (ТРИММЕРА РВ) — Ил-76
-- ════════════════════════════════════════════════════════════════════════════
-- ВЫНЕСЕНО ОТДЕЛЬНЫМ ФАЙЛОМ 04.07.2026 по запросу пользователя после
-- разбора реального бага: раньше эта логика была разбросана по ДВУМ
-- разным файлам (ap_mechanic.lua — команда от АП; flight_controls.lua —
-- ручной ввод с клавиатуры + физическая интеграция + визуальная
-- синхронизация), каждый со своей НЕЗАВИСИМОЙ копией power_on_27v.
--
-- НАЙДЕНО ПО ЛОГУ 04.07.2026: пока АП командовал кабрирование
-- (ap_pitch_comm держался 0.33-0.57 непрерывно ~66 сек), реальный
-- триммер (elev_trim) НЕ двигался вообще — visually "замерзал". Причина
-- оказалась ДВОЙНОЙ:
--   1) power_on_27v считался отдельно в каждом файле — возможна
--      временная рассинхронизация между файлами/кадрами.
--   2) ГЛАВНАЯ ПРИЧИНА: в flight_controls.lua был код, который каждый
--      кадр ПРИНУДИТЕЛЬНО подтягивал elevator_trim_pos к текущему
--      РЕАЛЬНОМУ физическому углу стабилизатора (xp_stab_actual) —
--      "чтобы прибор СТАБ показывал правду". Но реальный угол сам
--      меняется через elevator_trim с задержкой (физика X-Plane), а
--      это принудительное подтягивание срабатывало КАЖДЫЙ кадр ДО того,
--      как накопленный шаг от auto_trim успевал повлиять на физику —
--      получалась петля, которая сама себя гасила: прибор SET
--      elevator_trim_pos = f(текущий физический угол), потом +0.002 от
--      auto_trim, на следующем кадре опять SET к тому же физическому
--      углу (который ещё не успел измениться) — прирост съедался.
--
-- РЕШЕНИЕ: вся логика (команда АП, ручной ввод, физическая интеграция,
-- визуальная синхронизация 3D-меша) теперь в ОДНОМ файле, в ОДНОМ
-- проходе update(), с ОДНИМ источником истины для elevator_trim_pos.
-- "Принудительное подтягивание к физическому углу" для ПРИБОРА убрано —
-- кабинный прибор СТАБ и так читает stabilizer_deflection_degrees
-- НАПРЯМУЮ (см. комментарий ниже), ему не нужен отдельный синхронизированный
-- elevator_trim_pos. Синхронизация с реальным углом оставлена ТОЛЬКО для
-- ВНЕШНЕЙ 3D-модели хвоста (stab_pos/stab_L/stab_R) — это чисто
-- визуальный элемент, не влияет на физику, безопасно синхронизировать
-- всегда (в т.ч. при выключенном АП — заодно чинит старый баг "хвост
-- снаружи не двигается в ручном полёте", см. PROJECT_STATUS.md).
-- ════════════════════════════════════════════════════════════════════════════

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
defineProperty("stab_L", globalPropertyf("sim/flightmodel/controls/hstab1_elv2def"))
defineProperty("stab_R", globalPropertyf("sim/flightmodel/controls/hstab2_elv2def"))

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
local passed = (get(frame_time) or 0)

-- ===== Состояние стабилизатора (визуал + кнопка АПС) =====
local stab_SPEED = 0.008 / 14
local stab_pos = (get(stab_position) or 0)
local stab_direction = 0

-- ===== Состояние триммера РВ =====
local elevator_trim_pos = (get(elevator_trim_sim) or 0)
local elevator_trim_SPEED = 0.008 / 14

-- ===== Ускоренное дотриммирование после изменения закрылков (только когда триммирует АП) =====
local prev_flap_status = nil
local flap_boost_timer = 0
local FLAP_BOOST_DURATION = 6.0
local FLAP_BOOST_MULTIPLIER = 3.0

-- ===== Диагностика =====
local trim_diag_timer = 0


-- ════════════════════════════════════════════════════════════════════════════
-- РУЧНОЙ ВВОД: команды клавиатуры/кнопок пишут ТОЛЬКО в elevator_trim_valve.
-- Это единственное место в проекте, которое пишет в этот датареф —
-- никакой гонки с АП больше нет (команда АП вычисляется отдельно ниже,
-- в этом же файле, в этом же кадре).
-- ════════════════════════════════════════════════════════════════════════════

stab_command_up = findCommand("sim/flight_controls/pitch_trimA_up")
stab_command_down = findCommand("sim/flight_controls/pitch_trimA_down")

function stab_up_handler(phase)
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

function trim_up_handler(phase)
	if 1 == phase then
		set(elevator_trim_valve, -1)
	else
		set(elevator_trim_valve, 0)
    end
return 0
end

function trim_down_handler(phase)
	if 1 == phase then
		set(elevator_trim_valve, 1)
	else
		set(elevator_trim_valve, 0)
    end
return 0
end

registerCommandHandler(trim_command_up, 0, trim_up_handler)
registerCommandHandler(trim_command_down, 0, trim_down_handler)

trimS_command_up = findCommand("sim/flight_controls/pitch_trim_up")
trimS_command_down = findCommand("sim/flight_controls/pitch_trim_down")

function trimS_up_handler(phase)
	if 1 == phase then
		set(elevator_trim_valve, -1)
	else
		set(elevator_trim_valve, 0)
    end
return 0
end

function trimS_down_handler(phase)
	if 1 == phase then
		set(elevator_trim_valve, 1)
	else
		set(elevator_trim_valve, 0)
    end
return 0
end

registerCommandHandler(trimS_command_up, 0, trimS_up_handler)
registerCommandHandler(trimS_command_down, 0, trimS_down_handler)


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

	-- ===== 1. Стабилизатор — кнопка АПС + визуальная 3D-модель =====
	if power_on_27v then
		stab_direction = get(stab_valve)
	end

	local delta = stab_direction * passed * stab_SPEED * 1080
	stab_pos = stab_pos + delta
	if stab_pos < -9 then stab_pos = -9
	elseif stab_pos > 2 then stab_pos = 2 end

	if stab_direction == 0 then
		-- ИСПРАВЛЕНО 04.07.2026: убрано условие "and ap_on==1" — визуальная
		-- модель хвоста теперь синхронизируется с реальным углом ВСЕГДА,
		-- включая ручной полёт. Раньше при выключенном АП хвост снаружи
		-- не двигался вообще, пока триммировали вручную — чисто
		-- визуальный баг, найден в сессии 01.07.2026, теперь исправлен
		-- заодно при переносе логики.
		local xp_stab_real = get(xp_stab_actual) or 0
		local VISUAL_SCALE = 1.0 / 3.0
		local target_stab_pos = -xp_stab_real * VISUAL_SCALE

		local VISUAL_MAX_KABR = -2.5
		local VISUAL_MAX_PIK  = 0.7
		if target_stab_pos < VISUAL_MAX_KABR then target_stab_pos = VISUAL_MAX_KABR
		elseif target_stab_pos > VISUAL_MAX_PIK then target_stab_pos = VISUAL_MAX_PIK end

		stab_pos = stab_pos + (target_stab_pos - stab_pos) * passed * 5
	end

	set(stab_position, stab_pos)
	set(stab_L, stab_pos)
	set(stab_R, stab_pos)

	-- ===== 2. Определяем итоговую команду триммеру на этот кадр =====
	-- ПРИОРИТЕТ 1: кнопка быстрого триммирования (АПС/ручная "СТАБ") —
	-- если она сейчас двигает stab_pos (stab_direction~=0), elevator_trim_pos
	-- ДЕРЖИТСЯ от неё напрямую (как было в исходной логике "случай 1") —
	-- обычная команда АП/ручного ввода в этот момент игнорируется, чтобы
	-- не бороться с быстрым триммированием.
	if stab_direction ~= 0 then
		if stab_pos >= 0 then
			elevator_trim_pos = -stab_pos / 2.0
		else
			elevator_trim_pos = -stab_pos / 9.0
		end
		if elevator_trim_pos > 1 then elevator_trim_pos = 1
		elseif elevator_trim_pos < -1 then elevator_trim_pos = -1 end

		set(elevator_trim, elevator_trim_pos)
		set(elevator_trim_sim, get(elevator_trim))

		trim_diag_timer = trim_diag_timer + passed
		if trim_diag_timer >= 1.0 then
			print(string.format(
				"[TRIM] (АПС/quick-trim активен) elev_trim=%+.3f stab_visual=%+.2f° stab_real=%+.2f°",
				elevator_trim_pos, stab_pos, get(xp_stab_actual) or 0))
			trim_diag_timer = 0
		end
		return
	end

	-- ПРИОРИТЕТ 2: ручной ввод с клавиатуры/кнопок — если пилот реально
	-- держит клавишу, его команда важнее команды АП.
	-- ПРИОРИТЕТ 3: если ручного ввода нет — команда АП.
	-- ВАЖНО: elevator_trim_pos больше НИКЕМ не перезаписывается
	-- принудительно "чтобы показать правду" — единственный источник
	-- изменения это накопление ниже. Прибор СТАБ в кабине читает
	-- stabilizer_deflection_degrees НАПРЯМУЮ (см. шапку файла), ему
	-- этот accumulator не нужен.
	local manual_cmd = get(elevator_trim_valve) or 0
	local ap_cmd = compute_ap_trim_command()
	local ap_is_driving = (manual_cmd == 0 and ap_cmd ~= 0)

	local final_cmd = manual_cmd
	if manual_cmd == 0 then
		final_cmd = ap_cmd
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
	elevator_trim_pos = elevator_trim_pos + final_cmd * passed * cur_trim_speed * 120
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
		local cg_offset_cm = (get(cg_offset_m) or 0) * 100

		print(string.format(
			"[TRIM] ap_on=%d ap_pitch_comm=%+.3f manual_cmd=%+d ap_cmd=%+d final_cmd=%+d elev_trim=%+.3f stab_visual=%+.2f° stab_real=%+.2f° cg_offset=%+.1fсм",
			get(ap_on), get(ap_pitch_comm) or 0, manual_cmd, ap_cmd, final_cmd,
			elevator_trim_pos, stab_pos, get(xp_stab_actual) or 0, cg_offset_cm))
		trim_diag_timer = 0
	end
end
