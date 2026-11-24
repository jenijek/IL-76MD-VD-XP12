Cdref("akb4_k", "pnv/button/akb4k")
Cdref("akb4", "pnv/button/akb4")

defineProperty("sim_bat4", globalPropertyfae("sim/cockpit2/electrical/battery_on", 4))

dr_i("startup_running", "sim/operation/prefs/startup_running")

local acc4_statement = 0

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

if get(startup_running) == 1 then
	set(akb4_k, 1)
else
	set(akb4_k, 0)
end

function update()
	if get(akb4_k) > 0.5 then	
		if get(akb4) < 0.5 then
			set(akb4, 1)
		end
	end
		
	if get(akb4) > 0.5 then		
		acc4_work(1)
	else 
		acc4_work(0)
	end

	if get(sim_bat4) == 1 then 
		set(akb4, 1)
	else 
		set(akb4, 0)
		if get(akb4_k) > 0.5 then
			set(akb4_k, 0)
		end
	end

		
	fittings_sound_function(akb4, 7, switch_sound)
	fittings_sound_function(akb4_k, 8, cap_sound)
end

function acc4_work(state)
	if state == 1 then
		if acc4_statement == 0 then			
			acc4_statement = 1	
			set(sim_bat4, 1)	
		end
	else 
		if acc4_statement == 1  then
			acc4_statement = 0		
			set(sim_bat4, 0)
		end
	end
end