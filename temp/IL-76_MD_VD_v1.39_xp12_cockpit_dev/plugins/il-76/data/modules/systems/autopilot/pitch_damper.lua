-- ════════════════════════════════════════════════════════════════════════════
-- ДЕМПФЕР ТАНГАЖА (SAS — Stability Augmentation System)
-- ════════════════════════════════════════════════════════════════════════════
-- Добавлено 04.07.2026 по итогам теста: после ПОЛНОГО отключения АП самолёт
-- уходил в нарастающую раскачку по тангажу (фугоид) — тангаж от +3° до -26°
-- и обратно, при том что пилот НИЧЕГО не трогал на джойстике/клавиатуре
-- (подтверждено). Точную причину в аэродинамике .acf (демпфирование,
-- центровка/фокус, стабилизатор) через простой просмотр файла найти
-- невозможно — нужен полный анализ геометрии, это риск сломать другое.
--
-- РЕШЕНИЕ: как на многих реальных транспортных самолётах — отдельный
-- демпфер тангажа, НЕ являющийся частью основного АП. Работает ВСЕГДА
-- (и при включённом, и при выключенном АП), гасит именно СКОРОСТЬ
-- изменения тангажа (не сам угол) — то есть не мешает пилоту выполнять
-- намеренные манёвры, только гасит нежелательную быструю раскачку.
--
-- ПРИНЦИП РАБОТЫ:
-- Пока АП НЕ управляет тангажом (ap_on=0 ИЛИ pitch_mode=0 — именно
-- тогда apply_ap_to_controls() в ap_mechanic.lua отпускает override
-- пилоту), этот модуль сам ненадолго берёт override на себя, ЧИТАЕТ
-- реальное текущее положение джойстика пилота (sim/joystick/
-- yoke_pitch_ratio — этот датареф остаётся "живым" от реального
-- железа даже под override, это уже используется в sau_1t_logic.lua
-- для детекции ручного вмешательства), и записывает обратно ТО ЖЕ
-- значение ПЛЮС небольшую поправку от скорости тангажа. Пилот при
-- этом управляет как обычно — поправка мала и заметна только как
-- лёгкое "подруливание" против раскачки.
--
-- Пока АП САМ управляет тангажом — этот модуль ничего не делает и не
-- вмешивается в его override (нет конфликта).
-- ════════════════════════════════════════════════════════════════════════════

defineProperty("pd_ap_on",     globalPropertyi("il76/autopilot/relay/ap_on"))
defineProperty("pd_pitch_mode",globalPropertyi("il76/autopilot/relay/pitch_mode"))
defineProperty("pd_pitch_rate",globalPropertyf("sim/flightmodel/position/Q"))          -- град/сек
defineProperty("pd_yoke_pitch",globalPropertyf("sim/joystick/yoke_pitch_ratio"))       -- -1..+1, живой от железа
defineProperty("pd_override",  globalPropertyi("sim/operation/override/override_joystick_pitch"))

-- ===== Коэффициент демпфирования =====
-- Небольшой, чтобы не мешать пилоту. Первая итерация — подбирать по тесту.
local DAMPER_KP = 0.012        -- доля хода штурвала на 1 град/сек скорости тангажа
local DAMPER_MAX_CORRECTION = 0.15  -- максимальная поправка (не более 15% хода)

function update()
	local ap_has_pitch = (get(pd_ap_on) == 1) and (get(pd_pitch_mode) ~= 0)

	if ap_has_pitch then
		-- АП сам управляет тангажом — не вмешиваемся вообще.
		return
	end

	-- АП не управляет тангажом (выключен целиком или канал сброшен) —
	-- берём override на себя и подмешиваем демпфирование к реальному
	-- положению джойстика пилота.
	-- ВАЖНО: читаем сырое положение ДО включения override — на случай,
	-- если сама запись override влияет на чтение в этом же кадре.
	local raw_yoke = get(pd_yoke_pitch) or 0
	local pitch_rate = get(pd_pitch_rate) or 0

	set(pd_override, 1)

	local correction = -pitch_rate * DAMPER_KP
	if correction > DAMPER_MAX_CORRECTION then correction = DAMPER_MAX_CORRECTION end
	if correction < -DAMPER_MAX_CORRECTION then correction = -DAMPER_MAX_CORRECTION end

	local output = raw_yoke + correction
	if output > 1 then output = 1 end
	if output < -1 then output = -1 end

	set(pd_yoke_pitch, output)
end
