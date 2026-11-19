Cdref("akb1_k", "pnv/button/akb1k")
Cdref("akb1", "pnv/button/akb1")

defineProperty("sim_bat1", globalPropertyfae("sim/cockpit2/electrical/battery_on", 1))

dr_i("startup_running", "sim/operation/prefs/startup_running")

local acc1_statement = 0

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

if get(startup_running) == 1 then
	set(akb1_k, 1)
else
	set(akb1_k, 0)
end

function update()
	if get(akb1_k) > 0.5 then	
		if get(akb1) < 0.5 then
			set(akb1, 1)
		end
	end
		
	if get(akb1) > 0.5 then		
		acc1_work(1)
	else 
		acc1_work(0)		
	end
	
	if get(sim_bat1) == 1 then 
		set(akb1, 1)
	else 
		set(akb1, 0)
		if get(akb1_k) > 0.5 then
			set(akb1_k, 0)
		end
	end

	fittings_sound_function(akb1, 1, switch_sound)
	fittings_sound_function(akb1_k, 2, cap_sound)
end

function acc1_work(state)	
	if state == 1 then
		if acc1_statement == 0 then			
			acc1_statement = 1	
			set(sim_bat1, 1)
		end
	else 
		if acc1_statement == 1  then
			acc1_statement = 0	
			set(sim_bat1, 0)		
		end
	end
end