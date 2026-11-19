-- ============================================================================
-- CARGO LOADER — pop-up панель загрузчика груза (SASL subpanel)
-- ============================================================================
-- Создаёт всплывающую панель, содержимое которой — компонент cargo_panel
-- (отдельный файл cargo_panel.lua). Команда показа il76/cargo/toggle_loader
-- создаётся автоматически полем command.
--
-- Структура по официальному мануалу SASL: subpanel с components{},
-- содержимое — отдельный компонент-файл (НЕ локальная таблица).
--
-- Защита: если subpanel API недоступен — самолёт не падает.
-- ============================================================================

size = { 1, 1 }

local PANEL_W, PANEL_H = 300, 200

components = {}
if type(subpanel) == "function" then
    local ok, err = pcall(function()
        components[1] = subpanel {
            name = "Cargo Loader",
            position = { 100, 100, PANEL_W, PANEL_H },
            visible = false,
            savePosition = true,
            noResize = true,
            command = "il76/cargo/toggle_loader",
            description = "Il-76: show/hide cargo loader panel",
            components = {
                cargo_panel {
                    position = { 0, 0, PANEL_W, PANEL_H },
                },
            },
        }
    end)
    if not ok then
        print("[CARGO_LOADER] subpanel не создан: " .. tostring(err))
        components = {}
    end
else
    print("[CARGO_LOADER] subpanel API недоступен")
end
