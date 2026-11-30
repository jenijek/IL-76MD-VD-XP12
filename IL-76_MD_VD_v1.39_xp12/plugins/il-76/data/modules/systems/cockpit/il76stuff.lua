--
size = {520,390}

g430n1_page_up=findCommand("sim/GPS/g430n1_page_up")
g430n1_page_down=findCommand("sim/GPS/g430n1_page_dn")
g430n1_fine_down=findCommand("sim/GPS/g430n1_fine_down")
g430n1_fine_up=findCommand("sim/GPS/g430n1_fine_up")
appitch_down=findCommand("sim/autopilot/vertical_speed_down")
appitch_up=findCommand("sim/autopilot/vertical_speed_up")



defineProperty("actual_time", globalPropertyf("sim/time/total_running_time_sec"))
defineProperty("bat_on_bus", globalPropertyi("il76/custom/xap/power/bat_on_bus"))
defineProperty("gns430onoff", globalPropertyi("adb/GNS430/onoff"))
defineProperty("gns430pageupdown", globalPropertyi("adb/GNS430/pageupdown"))
defineProperty("gns430finetune", globalPropertyi("adb/GNS430/finetune"))
defineProperty("Gen_1", globalPropertyf("sim/cockpit2/electrical/generator_on[0]"))
defineProperty("avc1", globalPropertyf("pnv/button/avc1"))
defineProperty("Avc_1", globalPropertyf("sim/cockpit/electrical/avionics_on"))
defineProperty("appitchupdown", globalPropertyf("adb/appitchupdown"))
defineProperty("apsel", globalPropertyf("adb/ap_sel"))
defineProperty("apselcdi", globalPropertyf("sim/autopilot/heading"))
defineProperty("apon", globalPropertyf("adb/apon"))
defineProperty("servos", globalPropertyf("sim/cockpit2/autopilot/servos_on"))


local gns430pageupdownLOC = 0
local gns430finetuneLOC = 0
local appitchupdownLOC = 0

---rotary logic
function update()
if get(apsel) == 1 then
		set(apselcdi, 1)
        else
        set(apselcdi, 0)
        end
if get(servos) == 1 then
		set(apon, 1)
        else
        set(apon, 0)
        end

if get(avc1) == 1 then
		set(Avc_1, 1)
        else
        set(Avc_1, 0)
        end
	
	if get(gns430pageupdown)>gns430pageupdownLOC then
		commandOnce(g430n1_page_up)
		gns430pageupdownLOC=get(gns430pageupdown)
	end
	if get(gns430pageupdown)<gns430pageupdownLOC then
		commandOnce(g430n1_page_down)
		gns430pageupdownLOC=get(gns430pageupdown)
	end
        if get(gns430finetune)>gns430finetuneLOC then
		commandOnce(g430n1_fine_up)
		gns430finetuneLOC=get(gns430finetune)
	end
	if get(gns430finetune)<gns430finetuneLOC then
		commandOnce(g430n1_fine_down)
		gns430finetuneLOC=get(gns430finetune)
	end
   if get(appitchupdown)<appitchupdownLOC then
		commandOnce(appitch_down)
		appitchupdownLOC=get(appitchupdown)
	end
	if get(appitchupdown)>appitchupdownLOC then
		commandOnce(appitch_up)
		appitchupdownLOC=get(appitchupdown)
	end

end