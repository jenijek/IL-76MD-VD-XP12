-- this is light logic
size = {2048, 2048}
-- define property table


defineProperty("lan_light_sw", globalPropertyi("il76/custom/xap/misc/lan_light_sw")) -- landing lights switch крыло
defineProperty("lan_light_sw2", globalPropertyi("il76/custom/xap/misc/lan_light_sw2")) -- landing lights switch фюзеляж
defineProperty("lan_light_open_sw", globalPropertyi("il76/custom/xap/misc/lan_light_open_sw")) -- landing lights switch выпуск уборка тумблер крыло
defineProperty("lan_light_open_sw1", globalPropertyi("il76/custom/xap/misc/lan_light_open_sw1")) -- landing lights switch выпуск уборка тумблер фюзеляж


defineProperty("hide_left_lamp", globalPropertyi("il76/custom/xap/misc/hide_left_lamp")) -- hide lamp on 3D object
defineProperty("hide_right_lamp", globalPropertyi("il76/custom/xap/misc/hide_right_lamp")) -- hide lamp on 3D object


-- AZS
defineProperty("lan_light1", globalPropertyi("il76/custom/xap/azs/AZS_lan1_sw")) -- AZS left
defineProperty("lan_light2", globalPropertyi("il76/custom/xap/azs/AZS_lan2_sw")) -- AZS right
defineProperty("taxi_light1", globalPropertyi("il76/custom/xap/azs/AZS_taxi1_sw")) -- AZS left
defineProperty("taxi_light2", globalPropertyi("il76/custom/xap/azs/AZS_taxi2_sw")) -- AZS right

-- sim variables
defineProperty("sim_lan_light_angle", globalPropertyf("il76/custom/lights/lan_light_angle")) -- angle of OpenGL light (SASL2: sim/aircraft/view/acf_lanlite_the, кастомный -> перенесён в il76/custom/)
defineProperty("sim_taxi_light_sw", globalPropertyf("sim/cockpit/electrical/taxi_light_on")) -- sim landing light switcher
defineProperty("sim_lan_light_sw", globalPropertyf("sim/cockpit/electrical/landing_lights_on")) -- sim landing light switcher
defineProperty("sim_lan_light_ratio", globalPropertyf("sim/cockpit2/switches/landing_lights_switch[0]")) -- landing lights switch
defineProperty("sim_lan_light_ratio1", globalPropertyf("sim/cockpit2/switches/landing_lights_switch[1]")) -- landing lights switch
defineProperty("sim_lan_light_slider", globalPropertyf("sim/flightmodel2/misc/custom_slider_ratio[5]")) -- landing lights position анимация выпуска+ фюзеляж
defineProperty("sim_lan_light_slider1", globalPropertyf("sim/flightmodel2/misc/custom_slider_ratio[4]")) -- landing lights position анимация выпуска+ крыло
defineProperty("sim_lan_light_open", globalPropertyf("sim/cockpit2/switches/custom_slider_on[5]")) -- landing lights open/close тумблер выпуска+фюзеляж тублер анимации
defineProperty("sim_lan_light_open1", globalPropertyf("sim/cockpit2/switches/custom_slider_on[4]")) -- landing lights open/close тумблер выпуска+крыло

defineProperty("N1", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[1]"))   
defineProperty("N2", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[0]"))
defineProperty("N3", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[2]"))


-- power

defineProperty("lan_light_cc", globalPropertyf("il76/custom/xap/misc/lan_light_cc")) -- light current consumption

defineProperty("DC_27_volt", globalPropertyf("pnv/button/akb1")) -- 27 volt


-- time from simulator start
-- ИСПРАВЛЕНО (08.07.2026): il76/custom/xap/time/frame_time — тот же
-- баг, что и в ark2.lua (см. подробный комментарий там). Путь никто
-- не создаёт в проекте, get() мог возвращать nil, строки 112/115
-- (сравнение и накопление passed) падали бы с ошибкой каждый кадр.
-- Заменено на гарантированно существующий стандартный датареф.
defineProperty("frame_time", globalPropertyf("sim/operation/misc/frame_rate_period")) -- time for frames
defineProperty("sim_time", globalPropertyf("sim/time/total_running_time_sec")) -- sim time


-- initial switchers values
defineProperty("N1", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[1]"))
defineProperty("N2", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[0]"))
defineProperty("N3", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[2]"))


local switch_sound = loadSample('sounds/metal_switch.wav')
local rotary_sound = loadSample('sounds/rot_click.wav')

-- commands
-- switch landing light
lan_light_command = findCommand("sim/lights/landing_lights_toggle")
function lan_light_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then 
		if get(lan_light_sw) == 0 then
			set(lan_light_sw, 1)
			set(lan_light_sw2, 1)
			set(lan_light_open_sw, 1)
			set(lan_light_open_sw1, 1)
		else
			set(lan_light_sw, 0)
			set(lan_light_sw2, 0)
			set(lan_light_open_sw, 0)	
			set(lan_light_open_sw1, 0)
		end
    end
return 0
end
registerCommandHandler(lan_light_command, 0, lan_light_handler)

-- switch taxi light
taxi_light_command = findCommand("sim/lights/taxi_lights_toggle")
function taxi_light_handler(phase)  -- for all commands phase equals: 0 on press; 1 while holding; 2 on release
	if 0 == phase then 
		if get(lan_light_sw) == 0 then
			set(lan_light_sw, -1)
			set(lan_light_sw2, -1)
			set(lan_light_open_sw, 1)
			set(lan_light_open_sw1, 1)
		else
			set(lan_light_sw, 0)
			set(lan_light_sw2, 0)
			set(lan_light_open_sw, 0)
			set(lan_light_open_sw1, 0)
		end
    end
return 0
end
registerCommandHandler(taxi_light_command, 0, taxi_light_handler)

local time_counter = 0
local not_loaded = true


-- local variables
local now = get(sim_time)
local angle = -8

function update()
      -- time variables
	now = get(sim_time)
	local passed = get(frame_time)
if passed > 0 and passed < 0.1 then

        -- initial switchers values
	time_counter = time_counter + passed
	if (get(N1) or 0) < 40 and (get(N2) or 0) < 40 and (get(N3) or 0) < 40 and time_counter > 0.3 and time_counter < 0.4 and not_loaded then
		set(sim_taxi_light_sw, 0)
		set(sim_lan_light_sw, 0)
		set(sim_lan_light_ratio, 0)	
		set(sim_lan_light_ratio1, 0)
		not_loaded = false
	end

	-- power calculations
	local power = get(DC_27_volt) 
	
	-- landing light logic
	local lan_sw = get(lan_light_sw)
	local lan_sw2 = get(lan_light_sw2)
	local lan_brt = 0 
	local lan_brt2 = 0


	
	-- left lamp
	if power > 0.1 and lan_sw == 1 and get(lan_light1) == 1 then
		lan_brt = 1
	elseif power > 0.1 and lan_sw == -1 and get(taxi_light1) == 1 then 
		lan_brt = 0.4
	else 
		lan_brt = 0
	end

	-- right lamp
	if power > 0.1 and lan_sw2 == 1 and get(lan_light2) == 1 then
		lan_brt2 = 1
	elseif power > 0.1 and lan_sw2 == -1 and get(taxi_light2) == 1 then 
		lan_brt2 = 0.4
	else 
		lan_brt2 = 0
	end
	
	-- open landing light
	if power > 0.1 then set(sim_lan_light_open, get(lan_light_open_sw)) end	

	if power > 0.1 then set(sim_lan_light_open1, get(lan_light_open_sw1)) end	
	
		-- set angle for light
	angle = -7 - 90 * (-(get(sim_lan_light_slider) or 0) + 1) + (lan_sw + lan_sw2) * 1.5 * 0.5   --фюз
	angle2 = -7 - 90 * (-(get(sim_lan_light_slider1) or 0) + 1) + (lan_sw + lan_sw2) * 1.5 * 0.5  --крыло
	
	if angle < -30 then 
		lan_brt2 = 0 --ф
	end
	
	if angle2 < -30 then 
		lan_brt = 0
	end
	
	if lan_brt + lan_brt2 > 0 then 
		set(sim_lan_light_sw, 1) 
	else 
		set(sim_lan_light_sw, 0) 
	end
	set(sim_taxi_light_sw, 0)

	-- set results
	set(sim_lan_light_angle, angle)
	set(sim_lan_light_ratio, lan_brt )	--крыло
	set(sim_lan_light_ratio1, lan_brt2 )
	set(lan_light_cc, 22 * (lan_brt + lan_brt2))

	-- hide lamps
	if lan_sw == 1 and get(lan_light1) == 0 or lan_sw == -1 and get(taxi_light1) == 0 then 
		set(hide_left_lamp, 1)
	else set(hide_left_lamp, 0) end
	
	if lan_sw == 1 and get(lan_light2) == 0 or lan_sw == -1 and get(taxi_light2) == 0 then 
		set(hide_right_lamp, 1)
	else set(hide_right_lamp, 0) end	
	
end


end