-- ===================================================================
-- bustery.lua — ЛОГИКА БУСТЕРНОЙ СИСТЕМЫ Ил-76 по РЛЭ
-- ===================================================================
-- Автор проекта: Гимаев Евгений (июнь 2026)
--
-- ВНИМАНИЕ — ИСПРАВЛЕНО 14.06.2026:
--   Убрана работа с pk1-4 и pk*_lit потому что эти датарефы создаются
--   в avionics.lua (ОТДЕЛЬНОМ SASL-проекте — верхняя 2D-панель), и в
--   момент загрузки главного кокпита их ЕЩЁ нет.
--   Используем только то что точно создано в главном SASL (modules/).
--
-- ИСТОЧНИК: РЛЭ Ил-76 и Практическая аэродинамика Ил-76Т
--
-- АРХИТЕКТУРА БУСТЕРНОЙ СИСТЕМЫ Ил-76:
--   • РВ — 3 АРМ (kk1-3 в нашей модели)
--
-- ВСЕ ДАТАРЕФЫ ПРОВЕРЕНЫ — существуют в главном SASL:
--   adb/switcher/kk1-3      → fuel_pumps.lua (Cdref) — глав. SASL ✓
--   sim/cockpit2/electrical/bus_volts → стандартный X-Plane ✓
--   il76/autopilot/relay/ap_on → main.lua (Cdr_i) ✓ (перенесено сюда, было sau_1t_logic.lua - circular dependency после обновления ядра SASL 3.22.5)
--   il76/hydrosystem/main_press → main.lua (Cdref) ✓ (перенесено сюда, было ap_mechanic.lua - та же причина)
--
-- НЕ берём (создаются в avionics.lua — другой SASL):
--   adb/switcher/pk1-4
--   adb/switcher/pk1-4_lit
-- ===================================================================

size = {1, 1}

-- =========================================================================
-- 1. ЧТЕНИЕ существующих датарефов (всё в главном SASL)
-- =========================================================================

-- ВАЖНО: SASL 3 требует объявить каждый используемый датареф в КАЖДОМ
-- компоненте отдельно. frame_time не исключение — без него get(frame_time) = nil.
defineProperty("frame_time", globalPropertyf("il76/time/frame_time"))

-- Тумблеры бустеров РВ (kk1-3): из fuel_pumps.lua
defineProperty("kk1", globalPropertyf("adb/switcher/kk1"))
defineProperty("kk2", globalPropertyf("adb/switcher/kk2"))
defineProperty("kk3", globalPropertyf("adb/switcher/kk3"))

-- Шины 27В (как в flight_controls.lua)
defineProperty("bus_27v_l", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 1))
defineProperty("bus_27v_r", globalPropertyfae("sim/cockpit2/electrical/bus_volts", 2))

-- АП (из sau_1t_logic.lua)
defineProperty("ap_on_dref", globalPropertyi("il76/autopilot/relay/ap_on"))

-- ДАВЛЕНИЕ В ГИДРОСИСТЕМЕ (из ap_mechanic.lua)
-- Прибор "ДАВЛЕНИЕ В БАКЕ" на бустерной панели
defineProperty("main_press", globalPropertyf("il76/hydrosystem/main_press"))


-- =========================================================================
-- 2. СОЗДАНИЕ датарефов состояния бустерной системы
-- =========================================================================

defineProperty("sau_allowed", createGlobalPropertyi("il76/bustery/sau_allowed", 1))
defineProperty("arms_rv_active", createGlobalPropertyi("il76/bustery/arms_rv_active", 0))
defineProperty("bustery_status", createGlobalPropertyi("il76/bustery/status", 0))

-- НОВЫЙ ДАТАРЕФ: температура гидрожидкости бустеров (°C)
defineProperty("bust_temp", createGlobalPropertyf("il76/hydrosystem/bust_temp", 15))


-- =========================================================================
-- 3. ЛОГИКА БУСТЕРНОЙ СИСТЕМЫ
-- =========================================================================

local diag_timer = 0
local last_main_press = 120
local prev_status = 0 -- предыдущий статус (для детекта ухудшения = разовый сигнал)
local alarm_repeat_timer = 0 -- таймер повторения тревоги, пока статус критический
local bustery_alarm_sound = loadSample('autopilot_disco.wav') -- звук тревоги (altitude_alert.wav не найден в проекте, заменён на существующий)

-- Активность тумблера kk (инвертированный): значение 0 = ВКЛ
local function kk_is_on(v)
	return v < 0.5
end

-- Питание шин 27В достаточно для работы АРМ?
local function power_available()
	local v_l = get(bus_27v_l) or 0
	local v_r = get(bus_27v_r) or 0
	return v_l > 22 or v_r > 22
end

function update()
	local kk1_v = get(kk1) or 0
	local kk2_v = get(kk2) or 0
	local kk3_v = get(kk3) or 0
	local dt = get(frame_time) or 0.025

	local power_ok = power_available()

	-- ПОДСЧЁТ АРМ РВ
	local rv_arms = 0
	if kk_is_on(kk1_v) and power_ok then rv_arms = rv_arms + 1 end
	if kk_is_on(kk2_v) and power_ok then rv_arms = rv_arms + 1 end
	if kk_is_on(kk3_v) and power_ok then rv_arms = rv_arms + 1 end

	-- СТАТУС
	local status
	if rv_arms >= 2 then
		status = 0  -- норма
	elseif rv_arms == 1 then
		status = 2  -- критически
	else
		status = 3  -- безбустерный
	end
	set(bustery_status, status)
	set(arms_rv_active, rv_arms)

	-- ФЛАГ для САУ
	if rv_arms >= 2 then
		set(sau_allowed, 1)
	else
		set(sau_allowed, 0)
	end

	-- ЛОГИКА ПРИБОРА "ДАВЛЕНИЕ В БАКЕ" (main_press)
	-- Норма 120 кг/см². Если все АРМ выключены — давление падает.
	local target_press
	if power_ok and rv_arms >= 1 then
		target_press = 120
	else
		target_press = 0
	end
	last_main_press = last_main_press + (target_press - last_main_press) * dt * 2
	set(main_press, last_main_press)

	-- ЛОГИКА ПРИБОРА "ТЕМПЕРАТУРА БУСТЕРА" (bust_temp)
	local cur_temp = get(bust_temp) or 15
	local target_temp = 15

	if rv_arms > 0 and power_ok then
		if get(ap_on_dref) == 1 then
			target_temp = 18 + math.random() * 2
		else
			target_temp = 15 + math.random()
		end
	else
		target_temp = 10
	end
	cur_temp = cur_temp + (target_temp - cur_temp) * dt * 0.033
	set(bust_temp, cur_temp)

	-- ДИАГНОСТИКА
	diag_timer = diag_timer + dt
	if diag_timer >= 5.0 then
		local status_text = {[0]="норма", [1]="отказ_1", [2]="критич", [3]="безбустерный"}
		print(string.format(
		"[BUSTERY] АРМ РВ:%d/3 | 27В:%s | Статус:%s | САУ:%d | Давл:%.0f Темп:%.1f°C",
		rv_arms, tostring(power_ok), status_text[status], get(sau_allowed),
		last_main_press, cur_temp))
		diag_timer = 0
	end
end
