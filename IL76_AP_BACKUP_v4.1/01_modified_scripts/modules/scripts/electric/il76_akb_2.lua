Cdref("akb2_k", "pnv/button/akb2k")
Cdref("akb2", "pnv/button/akb2")

defineProperty("sim_bat2", globalPropertyfae("sim/cockpit2/electrical/battery_on", 2))

dr_i("startup_running", "sim/operation/prefs/startup_running")

local acc2_statement = 0

local switch_sound = loadSample('metal_switch.wav')
local cap_sound = loadSample('cap.wav')

if get(startup_running) == 1 then
	set(akb2_k, 1)
else
	set(akb2_k, 0)
end

function update()
	if get(akb2_k) > 0.5 then	
		if get(akb2) < 0.5 then
			set(akb2, 1)
		end
	end
		
	if get(akb2) > 0.5 then		
		acc2_work(1)
	else 
		acc2_work(0)
	end

	if get(sim_bat2) == 1 then 
		set(akb2, 1)
	else 
		set(akb2, 0)
		if get(akb2_k) > 0.5 then
			set(akb2_k, 0)
		end
	end

		
	fittings_sound_function(akb2, 3, switch_sound)
	fittings_sound_function(akb2_k, 4, cap_sound)
end

function acc2_work(state)
	local ftime = get(flight_time)
	if state == 1 then
		if acc2_statement == 0 then			
			acc2_statement = 1	
			set(sim_bat2, 1)	
		end
	else 
		if acc2_statement == 1  then
			acc2_statement = 0		
			set(sim_bat2, 0)
		end
	end
end