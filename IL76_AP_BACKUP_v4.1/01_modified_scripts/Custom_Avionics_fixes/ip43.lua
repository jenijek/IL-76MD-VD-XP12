-- ============================================================================
-- ПРИБОР ИП-43 — указатели положения органов управления (Ил-76)
-- ============================================================================
-- Отображает вертикальными указателями-ползунками положение:
--   • стабилизатора (2 указателя — левый/правый борт)
--   • руля высоты (2 указателя)
--   • спойлеров/интерцепторов (4 указателя, 2 секции × 2 борта)
--
-- КАЛИБРОВКА СТАБИЛИЗАТОРА:
--   nul(0°)=380, кабр(+8°)=510, пик(-2°)=360 (диапазон ограничений -2°..+8°)
-- ============================================================================

size = { 360, 625 }

-- ===== Датарефы =====
-- Руль высоты (реальные углы отклонения секций РВ)
defineProperty("elv1_def_8",  globalPropertyf("sim/flightmodel/controls/elv1_def[8]"))
defineProperty("elv1_def_16", globalPropertyf("sim/flightmodel/controls/elv1_def[16]"))

-- Стабилизатор (реальный физический угол в градусах)
defineProperty("elem_incw", globalPropertyf("sim/flightmodel2/controls/stabilizer_deflection_degrees"))

-- Спойлеры/интерцепторы (углы отклонения по секциям)
defineProperty("splr_def_8",  globalPropertyf("sim/flightmodel/controls/splr_def[8]"))
defineProperty("splr_def_9",  globalPropertyf("sim/flightmodel/controls/splr_def[9]"))
defineProperty("splr_def_16", globalPropertyf("sim/flightmodel2/wing/speedbrake1_deg[2]"))
defineProperty("splr_def_18", globalPropertyf("sim/flightmodel2/wing/speedbrake1_deg[3]"))

-- ===== Изображения =====
defineProperty("background", loadImage("rul.png"))
defineProperty("left_s",  loadImage("strelka.png", 0,  0, 22, 14))
defineProperty("right_s", loadImage("strelka.png", 42, 0, 22, 14))

-- ===== Ночная подсветка =====
defineProperty("instr_brightness", globalPropertyf("sim/cockpit/electrical/instrument_brightness"))

-- ===== Ручное управление перекладкой стабилизатора =====
Cdref("stab_up",   "cust/il76/controls/stab_up")
Cdref("stab_down", "cust/il76/controls/stab_down")
dr_f("incidence_ratio", "sim/cockpit2/controls/incidence_ratio") -- запрошенный угол установки, 0..1
Cdr_i("stab_set", "cust/il76/controls/stab_set")

createCommand("custcommand/il76/commands/toggle_stab_up", "Stab up")
toggle_stab_up = findCommand("custcommand/il76/commands/toggle_stab_up")
function ktoggle_stab_up(phase)
  if 1 == phase then
    set(incidence_ratio, get(incidence_ratio) - 0.00375)
    set(stab_set, -1)
  end
  return 0
end
registerCommandHandler(toggle_stab_up, 1, ktoggle_stab_up)

createCommand("custcommand/il76/commands/toggle_stab_down", "Stab down")
toggle_stab_down = findCommand("custcommand/il76/commands/toggle_stab_down")
function ktoggle_stab_down(phase)
  if 1 == phase then
    set(incidence_ratio, get(incidence_ratio) + 0.00375)
    set(stab_set, 1)
  end
  return 0
end
registerCommandHandler(toggle_stab_down, 1, ktoggle_stab_down)

-- ===== Функции калибровки указателей =====

-- Стабилизатор: кабрирование до +8°, пикирование до -2°
local function stab_needle_y()
    local raw_val = get(elem_incw) or 0.0
    local a = -raw_val  -- Инверсия знака
    
    if a > 8.0 then a = 8.0 end
    if a < -2.0 then a = -2.0 end
    
    if a > 0 then 
        return a * 16.25 + 380 
    elseif a < 0 then 
        return a * 10.0 + 380 
    end
    return 380
end

-- Руль высоты: несимметричная шкала
local function elevator_needle_y(dref)
    local a = get(dref) or 0.0
    if a < 0 then return a * -3.0 + 380 end
    if a > 0 then return a * -2.3 + 380 end
    return 380
end

-- Спойлеры: линейная шкала
local function spoiler_needle_y(dref)
    local a = get(dref) or 0.0
    return a * 1.75 + 100
end

function update()
    -- Ограничение запрошенного угла установки стабилизатора
    if get(incidence_ratio) then
        if get(incidence_ratio) < 0 then set(incidence_ratio, 0) end
        if get(incidence_ratio) > 1 then set(incidence_ratio, 1) end
    end
end

-- ============================================================================
-- ОТРИСОВКА
-- ============================================================================
components = {

    -- фон прибора
    texture {
        position = { 0, 0, size[1], size[2] },
        image = get(background)
    },

    -- ===== Спойлеры (4 указателя) =====
    free_texture {
        image = get(left_s),  position_x = 40,
        position_y = function() return spoiler_needle_y(splr_def_8) end,
        width = 20, height = 15,
    },
    free_texture {
        image = get(left_s),  position_x = 110,
        position_y = function() return spoiler_needle_y(splr_def_16) end,
        width = 20, height = 15,
    },
    free_texture {
        image = get(right_s), position_x = 230,
        position_y = function() return spoiler_needle_y(splr_def_18) end,
        width = 20, height = 15,
    },
    free_texture {
        image = get(right_s), position_x = 300,
        position_y = function() return spoiler_needle_y(splr_def_9) end,
        width = 20, height = 15,
    },

    -- ===== Руль высоты (2 указателя) =====
    free_texture {
        image = get(left_s),  position_x = 40,
        position_y = function() return elevator_needle_y(elv1_def_8) end,
        width = 20, height = 15,
    },
    free_texture {
        image = get(right_s), position_x = 300,
        position_y = function() return elevator_needle_y(elv1_def_16) end,
        width = 20, height = 15,
    },

    -- ===== Стабилизатор (2 указателя) =====
    free_texture {
        image = get(left_s),  position_x = 110,
        position_y = function() return stab_needle_y() end,
        width = 20, height = 15,
    },
    free_texture {
        image = get(right_s), position_x = 230,
        position_y = function() return stab_needle_y() end,
        width = 20, height = 15,
    },

    -- ===== Ночная подсветка =====
    rectangle_ctr {
        R = 0, G = 0, B = 0,
        A = function()
            local b = get(instr_brightness) or 0
            return (1 - b) * 0.55
        end,
        position_x = 0, position_y = 0,
        width = size[1], height = size[2],
    },
}
