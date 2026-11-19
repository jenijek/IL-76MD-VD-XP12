-- this is time logic for all scripts

-- sim time
dr_f("sim_run_time", "sim/time/total_running_time_sec")
Cdref("frame_time", "il76/time/frame_time")

local time_last = get(sim_run_time)  -- time for previous frame

function update()
	-- time calculations
	local time_now = get(sim_run_time)
	local passed = math.abs(time_now - time_last)
	if passed > 0.1 then passed = 0.1 end
	
	set(frame_time, passed)
	
	-- last variables
	time_last = time_now
	--last_m = curent_m
	
end