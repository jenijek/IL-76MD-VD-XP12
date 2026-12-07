-- ============================================================================
-- NOSE STEER SMOOTH — плавное руление носовой стойкой (для мыши)
-- ============================================================================
-- Проблема: при управлении МЫШЬЮ руль направления прыгает за курсором,
-- носовая стойка следует резко. Встроенный deflection_time помогает слабо,
-- т.к. мышь задаёт положение напрямую.
--
-- Решение (офиц. метод X-Plane): override_wheel_steer + запись сглаженного
-- угла в tire_steer_cmd. Скрипт берёт целевой угол (от руля/мыши) и плавно
-- подводит к нему фактический угол стойки с ограниченной скоростью.
--
-- Датарефы (офиц. X-Plane Developer):
--   sim/operation/override/override_wheel_steer - взять управление стойкой
--   sim/flightmodel/parts/tire_steer_cmd[0] - командный угол носовой стойки
-- ============================================================================

-- целевой угол от руля направления (-1..1) и параметры стойки
defineProperty("ns_heading_ratio", globalPropertyf("sim/flightmodel2/controls/heading_ratio")) -- положение руля -1..1
defineProperty("ns_gs_kt",         globalPropertyf("sim/flightmodel/position/groundspeed"))    -- путевая, м/с
defineProperty("ns_on_ground",     globalPropertyiae("sim/flightmodel2/gear/on_ground", 1, true)) -- носовая стойка на земле (int массив)
defineProperty("ns_on_ground2",    globalPropertyiae("sim/flightmodel2/gear/on_ground", 2, true)) -- основная стойка
defineProperty("ns_frame_time",    globalPropertyf("il76/time/frame_time"))                    -- время кадра

-- override и командный угол стойки (индекс 1 = носовая, первая в списке)
defineProperty("ns_override",      globalPropertyi("sim/operation/override/override_wheel_steer"))
defineProperty("ns_steer_cmd",     globalPropertyfae("sim/flightmodel/parts/tire_steer_cmd", 1))

-- углы поворота стойки (из .acf): рулёжка 50°, скоростной 7°
local STEER_LO_DEG = 50.0   -- макс угол на малой скорости (= _steerdeg_lospeed)
local STEER_HI_DEG = 7.0    -- макс угол на большой скорости (= _steerdeg_hispeed)
local HI_SPEED_MS  = 40 * 0.514444  -- 40 узлов -> м/с (переход на скоростной режим)

-- СКОРОСТЬ сглаживания: за сколько секунд стойка доходит до цели
local SMOOTH_TIME_S = 1.5   -- время полного доворота (плавность для мыши)

local current_deg = 0.0     -- текущий сглаженный угол стойки

function update()
    -- работаем только на земле (любая стойка обжата)
    local on_gnd = (get(ns_on_ground) or 0) > 0 or (get(ns_on_ground2) or 0) > 0
    if not on_gnd then
        set(ns_override, 0)   -- отдать управление X-Plane в воздухе
        current_deg = 0.0
        return
    end

    -- взять управление стойкой
    set(ns_override, 1)

    -- макс угол зависит от скорости (как в .acf: 50 на рулёжке, 7 на скорости)
    local gs = math.abs(get(ns_gs_kt) or 0)
    local max_deg
    if gs <= HI_SPEED_MS then
        max_deg = STEER_LO_DEG
    else
        max_deg = STEER_HI_DEG
    end

    -- целевой угол от руля направления
    local ratio = get(ns_heading_ratio) or 0
    local target_deg = ratio * max_deg

    -- ПЛАВНОЕ подведение current к target с ограниченной скоростью
    local dt = get(ns_frame_time) or 0.02
    if dt <= 0 then dt = 0.02 end
    -- скорость доворота: полный диапазон (2*max) за SMOOTH_TIME_S секунд
    local max_step = (2 * max_deg) * (dt / SMOOTH_TIME_S)
    local diff = target_deg - current_deg
    if math.abs(diff) <= max_step then
        current_deg = target_deg
    else
        current_deg = current_deg + (diff > 0 and max_step or -max_step)
    end

    -- записать сглаженный угол в командный датареф стойки
    set(ns_steer_cmd, current_deg)

    -- ДИАГНОСТИКА отключена: обращение к необъявленной глобали ns_diag_timer
    -- перехватывалось SASL __index -> "can't load component ns_diag_timer"
    -- (ошибка в логе гибрида). Отладочный print также засорял лог.
    -- ns_diag_timer = (ns_diag_timer or 0) + dt
    -- if ns_diag_timer >= 2.0 then
    --     ns_diag_timer = 0
    --     print(string.format("[NOSE_STEER] ovr=%d ratio=%.2f target=%.1f current=%.1f max=%.0f gs=%.0f",
    --         get(ns_override) or -1, ratio, target_deg, current_deg, max_deg, gs))
    -- end
end

function onAvionicsDone()
    set(ns_override, 0)   -- вернуть управление X-Plane при выгрузке
end
