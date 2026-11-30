Cdref("akb3_k", "pnv/button/akb3k")
Cdref("akb3", "pnv/button/akb3")

defineProperty("sim_bat3", globalPropertyfae("sim/cockpit2/electrical/battery_on", 3))

dr_i("startup_running", "sim/operation/prefs/startup_running")

local acc3_statement = 0

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

if get(startup_running) == 1 then
	set(akb3_k, 1)
else
	set(akb3_k, 0)
end

function update()
	if get(akb3_k) > 0.5 then	
		if get(akb3) < 0.5 then
			set(akb3, 1)
		end
	end
		
	if get(akb3) > 0.5 then		
		acc3_work(1)
	else 
		acc3_work(0)
	end

	if get(sim_bat3) == 1 then 
		set(akb3, 1)
	else 
		set(akb3, 0)
		if get(akb3_k) > 0.5 then
			set(akb3_k, 0)
		end
	end

		
	fittings_sound_function(akb3, 5, switch_sound)
	fittings_sound_function(akb3_k, 6, cap_sound)
end

function acc3_work(state)
	if state == 1 then
		if acc3_statement == 0 then			
			acc3_statement = 1	
			set(sim_bat3, 1)	
		end
	else 
		if acc3_statement == 1  then
			acc3_statement = 0		
			set(sim_bat3, 0)
		end
	end
end