size = {120, 120}

defineProperty("dme2_power_sim", globalPropertyfae("sim/cockpit2/radios/actuators/nav_power", 4))

dr_f("dme2_dist_sel", "il-76/radio/dmeII/dist_sel")
dr_f("dme2_r_dist", "il-76/radio/dmeII/r_dist")
Cdref("dme2_ds_brightnes", "il-76/radio/dmeII/ds_brightnes")

local mile_img = sasl.gl.loadImage("dme_lamps.png", 2, 14, 35, 16)
local km_img = sasl.gl.loadImage("dme_lamps.png", 2, 1, 36, 13)

dme2_ds_bright_up = sasl.createCommand ( "il-76/radio/dmeII/ds_brightnes_up" , "dme2_ds_bright_up" )
dme2_ds_bright_dn = sasl.createCommand ( "il-76/radio/dmeII/ds_brightnes_dn" , "dme2_ds_bright_dn" )

local brightnes = 1

local digital = sasl.gl.loadFont('DigitalNumbers-Regular.ttf')
local clRed = {1.0 , 0.0 , 0.0 , 1.0 }
local clRed_a = {1.0 , 0.0 , 0.0 , 0.05 }

function draw()
    drawAll(components)
    sasl.gl.drawText(digital, 5, 1, "000.0", 9, false, false, TEXT_ALIGN_LEFT, clRed_a)
    if get(dme2_power_sim) == 1 then
        sasl.gl.drawText(digital, 5, 1, string.format("%05.1f", get(dme2_r_dist)), 9, false, false, TEXT_ALIGN_LEFT, clRed)
        if get(dme2_dist_sel) > 0.5 then 
            sasl.gl.drawTexture ( km_img , 3, -32, 35, 14)
        else
            sasl.gl.drawTexture ( mile_img , 0, -20, 37, 16)        
        end
    end
end

function update()
    set(dme2_ds_brightnes, brightnes * 100) 
end

function dme2_ds_bright_up_up_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes < 1 then
            brightnes = brightnes + 0.02
        else
            brightnes = 1
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
    end
    return 1
end

function dme2_ds_bright_dn_CommandHandler ( phase )
    if phase == SASL_COMMAND_BEGIN then
        if brightnes > 0.05 then
            brightnes = brightnes - 0.02
        else
            brightnes = 0.05
        end  
        clRed = {1.0 , 0.0 , 0.0 , brightnes }
    end
    return 1
end

sasl.registerCommandHandler ( dme2_ds_bright_up , 0 , dme2_ds_bright_up_up_CommandHandler )
sasl.registerCommandHandler ( dme2_ds_bright_dn , 0 , dme2_ds_bright_dn_CommandHandler )


