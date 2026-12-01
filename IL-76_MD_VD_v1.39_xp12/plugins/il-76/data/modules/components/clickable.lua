-- Невидимая кликабельная зона; рамка видна, когда X-Plane показывает
-- интерактивные области. SASL3: правильный флаг — globalShowInteractiveAreas
-- (в SASL2 назывался showClickableAreas; на 3.23.3 старое имя — неопределённый
-- глобал, из-за чего SASL каждый кадр пытался грузить его как компонент).
function draw(self)
    if globalShowInteractiveAreas then
        drawFrame(0, 0, size[1], size[2])
    end
end
