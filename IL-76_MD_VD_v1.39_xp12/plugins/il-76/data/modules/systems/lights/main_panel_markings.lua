local markings = loadImage("main_panel_markings.png")
local left = globalPropertyf("il76/custom/lights/left_panel_int")
local right = globalPropertyf("il76/custom/lights/right_panel_int")
local color = {1, 1, 1, 0}

function draw()
    if not markings or not sasl.gl.isLitStage() then
        return
    end
    color[4] = math.max(get(left) or 0, get(right) or 0)
    if color[4] > 0 then
        sasl.gl.drawTexture(markings, 0, 0, 2048, 2048, color)
    end
end
