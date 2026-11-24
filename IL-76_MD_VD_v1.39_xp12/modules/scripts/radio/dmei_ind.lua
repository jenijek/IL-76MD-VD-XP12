size = {120, 120}

dr_f("dme1_power_sim", "sim/cockpit2/radios/actuators/dme_power")

dr_f("dme1_dist_sel", "il-76/radio/dmeI/dist_sel")
dr_f("dme1_r_dist", "il-76/radio/dmeI/r_dist")
Cdref("dme1_ds_brightnes", "il-76/radio/dmeI/ds_brightnes")

local mile_img = sasl.gl.loadImage("dme_lamps.png", 2, 14, 35, 16)
local km_img = sasl.gl.loadImage("dme_lamps.png", 2, 1, 36, 13)

dme1_ds_bright_up = sasl.createCommand ( "il-76/radio/dmeI/ds_brightnes_up" , "dme1_ds_bright_up" )
dme1_ds_bright_dn = sasl.createCommand ( "il-76/radio/dmeI/ds_brightnes_dn" , "dme1_ds_bright_dn" )

local brightnes = 1

local digital = sasl.gl.loadFont('DigitalNumbers-Regular.ttf')
local clRed = {1.0 , 0.0 , 0.0 , 1.0 }
local clRed_a = {1.0 , 0.0 , 0.0 , 0.05 }

function draw()
    drawAll(components)
    sasl.gl.drawText(digital, 5, 1, "000.0", 9, false, false, TEXT_ALIGN_LEFT, clRed_a)
    if get(dme1_power_sim) == 1 then
        sasl.gl.drawText(digital, 5, 1, string.format("%05.1f", get(dme1_r_dist)), 9, false, false, TEXT_ALIGN_LEFT, clRed)
        if get(dme1_dist_sel) > 0.5 then 
            sasl.gl.drawTexture ( km_img , 3, -32, 35, 14)
        else
            sasl.gl.drawTexture ( mile_img , 0, -20, 37, 16)        
        end
    end
end

function update()
    set(dme1_ds_brightnes, brightnes * 100) 
end

function dme1_ds_bright_up_up_CommandHandler ( phase )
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

function dme1_ds_bright_dn_CommandHandler ( phase )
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

sasl.registerCommandHandler ( dme1_ds_bright_up , 0 , dme1_ds_bright_up_up_CommandHandler )
sasl.registerCommandHandler ( dme1_ds_bright_dn , 0 , dme1_ds_bright_dn_CommandHandler )


