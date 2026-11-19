-- ============================================================================
-- CARGO PANEL — содержимое панели загрузчика (одна центральная точка)
-- ============================================================================
-- Одна точка загрузки "Cargo" (Z=64.5 ft, ~24% САХ, до 48т). Кнопки +/-
-- задают вес, LOAD применяет в самолёт. Показ веса и центровки (% САХ).
-- draw() и onMouseDown() - глобальные функции-callbacks (мануал SASL).
-- ============================================================================

size = { 300, 200 }

local PANEL_W, PANEL_H = 300, 200
local STEP_T = 2
local MAX_T = 48                 -- макс груз (одна точка, Ил-76МД)
local CARGO_Z = 64.5             -- позиция точки (футы, = .acf _fixed_ref/0)
local FT = 0.3048
local SAH = 6.346
local MAC_START = 18.141
local CG_EMPTY = 66.6
local M_EMPTY = 88.5

-- Датареф загрузки: m_stations[] (вход), станция 0 = наша точка Cargo.
-- Чтение/запись через индексированное свойство (без range-warning).
defineProperty("m_st0", globalPropertyfae("sim/flightmodel/weight/m_stations", 1, true))

local uiFont = sasl.gl.loadFont("SourceCodePro.ttf")
if not uiFont then uiFont = sasl.gl.loadFont("DigitalNumbers-Regular.ttf") end

local cargo_t = 0                -- текущий заданный вес (тонн)
local dirty = false

-- геометрия кнопок
local MINUS_X, PLUS_X = 60, 210
local ROW_Y = 130
local BTN_W, BTN_H = 34, 28
local LOAD_X, LOAD_Y, LOAD_W, LOAD_H = 85, 20, 130, 30

local function compute_cg()
    local total_m = M_EMPTY + cargo_t
    local total_moment = M_EMPTY * CG_EMPTY + cargo_t * CARGO_Z
    local cg_ft = total_moment / total_m
    return total_m, (cg_ft * FT - MAC_START) / SAH * 100
end

local function apply_weight()
    set(m_st0, cargo_t * 1000)   -- в кг, в станцию 0
    dirty = false
end

local function sync_from_sim()
    cargo_t = math.floor((get(m_st0) or 0) / 1000 + 0.5)
    dirty = false
end
sync_from_sim()

-- callback отрисовки
function draw()
    if not uiFont then return end
    -- заголовок
    sasl.gl.drawText(uiFont, PANEL_W/2, PANEL_H - 26, "CARGO LOADER", 16,
        false, false, TEXT_ALIGN_CENTER, {1,1,1,1})

    -- кнопка "-"
    sasl.gl.drawRectangle(MINUS_X, ROW_Y, BTN_W, BTN_H, {0.30,0.30,0.35,1})
    sasl.gl.drawText(uiFont, MINUS_X + BTN_W/2, ROW_Y + 7, "-", 22,
        false, false, TEXT_ALIGN_CENTER, {1,1,1,1})
    -- значение веса
    sasl.gl.drawText(uiFont, PANEL_W/2, ROW_Y + 6, string.format("%d t", cargo_t),
        20, false, false, TEXT_ALIGN_CENTER, {1,1,0.6,1})
    -- кнопка "+"
    sasl.gl.drawRectangle(PLUS_X, ROW_Y, BTN_W, BTN_H, {0.30,0.35,0.30,1})
    sasl.gl.drawText(uiFont, PLUS_X + BTN_W/2, ROW_Y + 7, "+", 22,
        false, false, TEXT_ALIGN_CENTER, {1,1,1,1})

    -- вес и центровка
    local total_m, cg_pct = compute_cg()
    local cg_color = {0.6, 1, 0.6, 1}
    if cg_pct < 20 or cg_pct > 40 then cg_color = {1, 0.5, 0.5, 1} end
    sasl.gl.drawText(uiFont, 18, 92, string.format("Total: %.1f t", total_m),
        13, false, false, TEXT_ALIGN_LEFT, {1,1,1,1})
    sasl.gl.drawText(uiFont, 18, 72, string.format("CG: %.0f%% MAC", cg_pct),
        13, false, false, TEXT_ALIGN_LEFT, cg_color)

    -- кнопка LOAD
    local btn_color = dirty and {0.20,0.45,0.20,1} or {0.25,0.25,0.28,1}
    sasl.gl.drawRectangle(LOAD_X, LOAD_Y, LOAD_W, LOAD_H, btn_color)
    local label = dirty and "LOAD  >>" or "LOADED"
    local lbl_color = dirty and {0.7,1,0.7,1} or {0.6,0.6,0.6,1}
    sasl.gl.drawText(uiFont, LOAD_X + LOAD_W/2, LOAD_Y + 9, label, 15,
        false, false, TEXT_ALIGN_CENTER, lbl_color)
end

-- callback клика
function onMouseDown(component, x, y, button, parentX, parentY)
    -- LOAD
    if x >= LOAD_X and x <= LOAD_X + LOAD_W
       and y >= LOAD_Y and y <= LOAD_Y + LOAD_H then
        apply_weight(); return true
    end
    -- +/- (в строке кнопок)
    if y >= ROW_Y and y <= ROW_Y + BTN_H then
        if x >= MINUS_X and x <= MINUS_X + BTN_W then
            cargo_t = math.max(0, cargo_t - STEP_T)
            dirty = true; return true
        elseif x >= PLUS_X and x <= PLUS_X + BTN_W then
            cargo_t = math.min(MAX_T, cargo_t + STEP_T)
            dirty = true; return true
        end
    end
    return false
end
