size = { 2048, 2048 }

-- 3D panel issue workaround
fixedPanelWidth = 2048
fixedPanelHeight = 2048

function fittings_sound_function(var_name, i, sample_name)
	if get(var_name) == -2 then
		if switch_sound_flags[i] ~= -2 then
			playSample(sample_name)
			switch_sound_flags[i] = -2
		end
	end
	if get(var_name) == -1 then
		if switch_sound_flags[i] ~= -1 then
			playSample(sample_name)
			switch_sound_flags[i] = -1
		end
	end

	if get(var_name) == 2 then
		if switch_sound_flags[i] ~= 2 then
			playSample(sample_name)
			switch_sound_flags[i] = 2
		end
	end
	if get(var_name) == 1 then
		if switch_sound_flags[i] ~= 1 then
			playSample(sample_name)
			switch_sound_flags[i] = 1
		end
	end
	if get(var_name) == 0 then
		if switch_sound_flags[i] ~= 0 then
			playSample(sample_name)
			switch_sound_flags[i] = 0
		end
	end
end

function systems_sound_function(var_name, i, sample_name)
	if get(var_name) == 2 then
		if switch_sound_flags[i] ~= 2 then
			playSample(sample_name)
			switch_sound_flags[i] = 2
		end
	end
	if get(var_name) == 1 then
		if switch_sound_flags[i] ~= 1 then
			playSample(sample_name)
			switch_sound_flags[i] = 1
		end
	end
	if get(var_name) == 0 then
		if switch_sound_flags[i] ~= 0 then
			playSample(sample_name)
			switch_sound_flags[i] = 0
		end
	end
end

function cap_sound_function(aa,ii)
	if get(aa)==2 then
		if sound_check_cap[ii]==1 then
			playSample(cap_sound, 0)
			sound_check_cap[ii]=2
		end
	end
	if get(aa)==1 then
		if sound_check_cap[ii]==0 then
			playSample(cap_sound, 0)
			sound_check_cap[ii]=1
		end
	end
	if get(aa)==0 then
		if sound_check_cap[ii]==1 or sound_check_cap[ii]==2 then
			playSample(cap_sound, 0)
			sound_check_cap[ii]=0
		end
	end
end

function button_sound_function(aaa,iii, sample_name)
	if get(aaa)==5 then
		if sound_check_button[iii]~=5 then
			playSample(sample_name, 0)
			sound_check_button[iii]=5
		end
	end
	if get(aaa)==4 then
		if sound_check_button[iii]~=4 then
			playSample(sample_name, 0)
			sound_check_button[iii]=4
		end
	end
	if get(aaa)==3 then
		if sound_check_button[iii]~=3 then
			playSample(sample_name, 0)
			sound_check_button[iii]=3
		end
	end
	if get(aaa)==2 then
		if sound_check_button[iii]~=2 then
			playSample(sample_name, 0)
			sound_check_button[iii]=2
		end
	end
	if get(aaa)==1 then
		if sound_check_button[iii]~=1 then
			playSample(sample_name, 0)
			sound_check_button[iii]=1
		end
	end
	if get(aaa)==0  then
		if sound_check_button[iii]~=0 then
			playSample(sample_name, 0)
			sound_check_button[iii]=0
		end
	end
end
----------------------------------------------------------------
function dr_f(drefNamef, drefLocalf)
    defineProperty(drefNamef, globalPropertyf(drefLocalf))
end

function dr_i(drefNamef, drefLocalf)
    defineProperty(drefNamef, globalPropertyi(drefLocalf))
end

function dr_s(drefNames, drefLocalf)
    defineProperty(drefNames, globalPropertys(drefLocalf))
end

function Cdref(drefNamec, drefLocalc)
    defineProperty(drefNamec, createGlobalPropertyf(drefLocalc))
end

function Cdr_i(drefNameI, drefLocalI)
    defineProperty(drefNameI, createGlobalPropertyi(drefLocalI))
end

function CCom(Comref)
    createCommand(Comref, "No decription given")
    return findCommand(Comref)
end

function regCom(CommandName,FuncName)
    registerCommandHandler(CommandName, 1, FuncName);
end

switch_sound_flags = {0, 0, 0, 0, 0, 0, 0}
sound_check_button = {0, 0}


-- modes
createProp("pnv/button/mz", "float", 0);
createProp("pnv/button/uvkl", "float", 0);
createProp("pnv/button/uvkp", "float", 0);
createProp("pnv/button/okmk", "float", 0);
createProp("pnv/rotate", "float", 0);
createProp("pnv/button/pump1", "float", 0);
createProp("pnv/button/ausk", "float", 0);
createProp("pnv/button/aussw", "float", 0);
createProp("pnv/rotate/gr", "float", 0);
createProp("adb/GNS430/onoff", "float", 0);
createProp("adb/GNS430/pageupdown", "float", 0);
createProp("adb/GNS430/finetune", "float", 0);
createProp("adb/button/fpk", "float", 0);
createProp("adb/button/fpf", "float", 0);
createProp("adb/button/rlslsht", "float", 0);
createProp("adb/button/am", "float", 0);
createProp("adb/button/ukvi", "float", 0);
createProp("adb/button/ukvii", "float", 0);
createProp("adb/button/ikui", "float", 0);
createProp("adb/button/ikui2", "float", 0);
createProp("adb/button/ikui3", "float", 0);
createProp("adb/button/ikui4", "float", 0);
createProp("adb/button/ri", "float", 0);
createProp("adb/button/rsbnp", "float", 0);
createProp("adb/button/rsbno", "float", 0);
createProp("adb/button/kursmpi", "float", 0);
createProp("adb/button/kursmpii", "float", 0);
createProp("adb/button/kursmpmpm", "float", 0);
createProp("pnv/tvs_lit", "float", 0);
createProp("adb/switcher/pk1", "float", 0);
createProp("adb/switcher/pk2", "float", 0);
createProp("adb/switcher/pk3", "float", 0);
createProp("adb/switcher/pk4", "float", 0);
createProp("adb/switcher/pk1_lit", "float", 0);
createProp("adb/switcher/pk2_lit", "float", 0);
createProp("adb/switcher/pk3_lit", "float", 0);
createProp("adb/switcher/pk4_lit", "float", 0);
createProp("pnv/kontrolT1_lit", "float", 0);
createProp("pnv/kontrolT2_lit", "float", 0);
createProp("pnv/kontrolT6_lit", "float", 0);
createProp("pnv/kontrolT7_lit", "float", 0);
createProp("pnv/kontrolT8_lit", "float", 0);
createProp("adb/rud0_lit", "float", 0);
createProp("adb/rud1_lit", "float", 0);
createProp("adb/rud2_lit", "float", 0);
createProp("adb/rud3_lit", "float", 0);
createProp("adb/pv0_lit", "float", 0);
createProp("adb/pv1_lit", "float", 0);
createProp("adb/pv2_lit", "float", 0);
createProp("adb/pv3_lit", "float", 0);
createProp("adb/flap_lit", "float", 0);
createProp("adb/sk0_lit", "float", 0);
createProp("adb/sk1_lit", "float", 0);
createProp("adb/sk2_lit", "float", 0);
createProp("adb/sk3_lit", "float", 0);
createProp("adb/start_switch1", "float", 0);
createProp("adb/ruk", "float", 0);
createProp("adb/ru", "float", 0);
createProp("adb/lr", "float", 0);
createProp("adb/ud", "float", 0);
createProp("adb/around", "float", 0);
createProp("adb/lampvsu", "float", 0);
createProp("adb/button/tablo1", "float", 0);
createProp("adb/kontrolT1_lit", "float", 0);
createProp("adb/nav", "float", 0);
createProp("adb/hdg", "float", 0);
createProp("adb/aton", "float", 0);
createProp("adb/zpmax", "float", 0);
createProp("adb/akb1", "float", 0);
createProp("adb/rudpv0_lit", "float", 0);
createProp("adb/rudpv1_lit", "float", 0);
createProp("adb/rudpv2_lit", "float", 0);
createProp("adb/rudpv3_lit", "float", 0);
createProp("adb/ap_sel", "float", 0);
createProp("pnv/button/avc1", "float", 0);
createProp("adb/st1_lit", "float", 0);
createProp("adb/stap_lit", "float", 0);
createProp("adb/stape_lit", "float", 0);
-- ИСПРАВЛЕНО (19.07.2026): pnv/button/gen2/3/4, pnv/vsu2, pnv/rap2
-- убраны отсюда - дублировали создание тех же датарефов, что уже
-- создаёт modules/scripts/electric/il76_200v_pu.lua (реальная логика
-- генераторов/ВСУ там). Давало WARN "already registered" в логе.
-- Эти свойства нигде больше в этом файле не читались - удаление
-- безопасно, значения по-прежнему доступны через модули.
createProp("pnv/zz", "float", 0);
createProp("pnv/zz1", "float", 0);
createProp("pnv/zz2", "float", 0);
createProp("pnv/zz3", "float", 0);
createProp("pnv/button/ob", "float", 0);
createProp("pnv/button/obk", "float", 0);
createProp("pnv/button/pso", "float", 0);
-- ИСПРАВЛЕНО (19.07.2026): pnv/gen1-4_lit убраны отсюда - та же причина,
-- см. комментарий выше по gen2/3/4.
createProp("pnv/pso_lit", "float", 0);
createProp("pnv/avc1_lit", "float", 0);
createProp("adb/stvapu", "float", 0);
createProp("adb/stvapu_lit", "float", 0);
createProp("adb/zaslopen", "float", 0);
createProp("adb/zaslopen_lit", "float", 0);
createProp("adb/kropen", "float", 0);
createProp("adb/kropen_lit", "float", 0);
createProp("adb/pi", "float", 0);
createProp("adb/pi_lit", "float", 0);
createProp("adb/startapu", "float", 0);
createProp("adb/mainapu", "float", 0);
createProp("adb/ksapu", "float", 0);
createProp("adb/obograpu", "float", 0);
createProp("adb/ksapu_lit", "float", 0);
createProp("adb/otb1_lit", "float", 0);
createProp("adb/otb2_lit", "float", 0);
createProp("adb/otb3_lit", "float", 0);
createProp("adb/otb4_lit", "float", 0);
createProp("adb/oos", "float", 0);
createProp("adb/std301", "float", 0);
createProp("adb/std302", "float", 0);
createProp("adb/std303", "float", 0);
createProp("adb/std304", "float", 0);
createProp("adb/oos1", "float", 0);
createProp("adb/std301_lit", "float", 0);
createProp("adb/std302_lit", "float", 0);
createProp("adb/std303_lit", "float", 0);
createProp("adb/std304_lit", "float", 0);
createProp("adb/trsh", "float", 0);
createProp("adb/tcholl4", "float", 0);
createProp("adb/zv1", "float", 0);
createProp("adb/zv2", "float", 0);
createProp("adb/zv3", "float", 0);
createProp("adb/fthide", "float", 0);
createProp("il76/custom/gauges/alt/vbe_alt_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_press_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_brt_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_press_knob_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_fl_knob_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_mode_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_flightlevel_left", "float", 0);
createProp("il76/custom/gauges/alt/vbe_mode_but_left", "float", 0);
createProp("il76/custom/elec/bus115_1_volt", "float", 0);
createProp("il76/custom/switchers/ovhd/vbe_1_on", "float", 0);
createProp("il76/custom/gauges/alt/vbe_std_left", "float", 0);
createProp("il76/custom/anim/sensors_caps", "float", 0);
createProp("scp/api/ismaster", "float", 0);
createProp("scp/api/hascontrol_1", "float", 0);
createProp("adb/ipad", "float", 0);
createProp("adb/appitch", "float", 0);
createProp("adb/whitelite", "float", 0);
createProp("adb/r5", "float", 0);
createProp("adb/gsh", "float", 0);
createProp("adb/appitchupdown", "float", 0);
createProp("adb/aprollleftright", "float", 0);
createProp("adb/roll_comm", "float", 0);
createProp("adb/ap_need_roll", "float", 0);
createProp("adb/vs_lit", "float", 0);
createProp("adb/apon", "float", 0);
createProp("adb/pbprl", "float", 0);
createProp("adb/pbprl_lit", "float", 0);
createProp("adb/pbor1", "float", 0);
createProp("adb/pbor2", "float", 0);
createProp("adb/pbprl2_lit", "float", 0);
createProp("adb/pbor3", "float", 0);
createProp("adb/pbprl3_lit", "float", 0);
createProp("adb/pbor4", "float", 0);
createProp("adb/pbprl4_lit", "float", 0);
createProp("adb/pbor5", "float", 0);
createProp("adb/pbprl5_lit", "float", 0);
createProp("adb/pbor6", "float", 0);
createProp("adb/pbprl6_lit", "float", 0);
createProp("adb/pborp", "float", 0);
createProp("adb/pbprlp_lit", "float", 0);
createProp("km/ols", "float", 0);
createProp("km/ops", "float", 0);
createProp("km/olsops", "float", 0);
createProp("km/ols_lit", "float", 0);
createProp("km/obs_lit", "float", 0);
createProp("il76/custom/xap/misc/lan_light_sw", "float", 0)
createProp("il76/custom/xap/misc/lan_light_sw2", "float", 0)
createProp("il76/custom/xap/misc/lan_light_open_sw", "float", 0)
createProp("il76/custom/xap/misc/lan_light_open_sw1", "float", 0)
createProp("il76/custom/xap/misc/hide_left_lamp", "float", 0)
createProp("il76/custom/xap/misc/hide_right_lamp", "float", 0)
createProp("il76/custom/xap/azs/AZS_lan1_sw", "float", 1)
createProp("il76/custom/xap/azs/AZS_lan2_sw", "float", 1)
createProp("il76/custom/xap/azs/AZS_taxi1_sw", "float", 1)
createProp("il76/custom/xap/azs/AZS_taxi2_sw", "float", 1)
createProp("sim/aircraft/view/acf_lanlite_the", "float", 0)
createProp("il76/custom/xap/misc/lan_light_cc", "float", 0)
createProp("62", "float", 0)
createProp("62k", "float", 0)
createProp("pnv/ri65", "float", 0)

-- time --
createProp("il76/custom/xap/time/frame_time", "float", 0.01); -- time between frames

dr_f("flight_time", "sim/time/total_flight_time_sec")
local elapsed = math.floor(get(flight_time))

function updateTimed(cb, tresholdSec)
	if math.floor(get(flight_time)) > elapsed then
		cb()
		elapsed = math.floor(get(flight_time))
	end
end


components = {
obs1 {position={63,2220,170,70} },
com_1 {position={50,2100,300,200} },
com_2 {position={50,2000,300,200} },
vbe_altimeter {position={63,1690,424,424} },
ip44 {position={850,1630,352,385} },
ip43 {position={480,1690,360,525} },
sph51 {position={850,2100,422,424} },
var75k {position={53,240,256,256} },
vvi {position={1125,490,240,240} },
vd_10 {position={400,100,240,240} },
achs_1 {position={615,2220,512,512} },
dme {position={520,1500,86,86} },
il76stuff  {},
lit {},
lamp_eng_R {},
il76skv  {},
il76ru28  {},
ark1 {position = {60, 2260, 500, 364 }},
ark1_set {},
ark2 {position = {60, 2290, 500, 364 }},
ark2_set {},
il76light{},
}













