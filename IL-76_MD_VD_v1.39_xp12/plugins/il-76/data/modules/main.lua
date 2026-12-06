-- Main start script
print("================ IL-76 main.lua ЗАГРУЖЕН: МЕТКА FIX15 ================")
size = {2048, 2048}
panel2d = false
panelWidth3d = 2048 
panelHeight3d = 2048
sasl.options.setAircraftPanelRendering(true)
sasl.options.setInteractivity(true)
sasl.options.set3DRendering(true)
sasl.options.setRenderingMode2D(SASL_RENDER_2D_DEFAULT) -- было MULTIPASS. По офиц.манулу SASL3 (3.3.3.1): MULTIPASS требует самостоятельной обработки isLitStage/isNonLitStage (draw() вызывается ДВАЖДЫ - lit/non-lit), наш код этого не делает - панель рисовалась вдвое без пользы. DEFAULT = один проход.
sasl.options.setPanelRenderingMode(SASL_RENDER_PANEL_DEFAULT)

function wrap_sound_function(var_name, i, sample_name)
	if get(var_name) == 13 then
		if switch_sound_flags[i] ~= 13 then
			playSample(sample_name)
			switch_sound_flags[i] = 13
		end
	end
	if get(var_name) == 12 then
		if switch_sound_flags[i] ~= 12 then
			playSample(sample_name)
			switch_sound_flags[i] = 12
		end
	end
	if get(var_name) == 11 then
		if switch_sound_flags[i] ~= 11 then
			playSample(sample_name)
			switch_sound_flags[i] = 11
		end
	end
	if get(var_name) == 10 then
		if switch_sound_flags[i] ~= 10 then
			playSample(sample_name)
			switch_sound_flags[i] = 10
		end
	end
	if get(var_name) == 9 then
		if switch_sound_flags[i] ~= 9 then
			playSample(sample_name)
			switch_sound_flags[i] = 9
		end
	end
	if get(var_name) == 8 then
		if switch_sound_flags[i] ~= 8 then
			playSample(sample_name)
			switch_sound_flags[i] = 8
		end
	end
	if get(var_name) == 7 then
		if switch_sound_flags[i] ~= 7 then
			playSample(sample_name)
			switch_sound_flags[i] = 7
		end
	end
	if get(var_name) == 6 then
		if switch_sound_flags[i] ~= 6 then
			playSample(sample_name)
			switch_sound_flags[i] = 6
		end
	end
	if get(var_name) == 5 then
		if switch_sound_flags[i] ~= 5 then
			playSample(sample_name)
			switch_sound_flags[i] = 5
		end
	end
	if get(var_name) == 4 then
		if switch_sound_flags[i] ~= 4 then
			playSample(sample_name)
			switch_sound_flags[i] = 4
		end
	end
	if get(var_name) == 3 then
		if switch_sound_flags[i] ~= 3 then
			playSample(sample_name)
			switch_sound_flags[i] = 3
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
			playSample(cap_sound, false)
			sound_check_cap[ii]=2
		end
	end
	if get(aa)==1 then
		if sound_check_cap[ii]==0 then
			playSample(cap_sound, false)
			sound_check_cap[ii]=1
		end
	end
	if get(aa)==0 then
		if sound_check_cap[ii]==1 or sound_check_cap[ii]==2 then
			playSample(cap_sound, false)
			sound_check_cap[ii]=0
		end
	end
end

function button_sound_function(aaa,iii, sample_name)
	if get(aaa)==5 then
		if sound_check_button[iii]~=5 then
			playSample(sample_name, false)
			sound_check_button[iii]=5
		end
	end
	if get(aaa)==4 then
		if sound_check_button[iii]~=4 then
			playSample(sample_name, false)
			sound_check_button[iii]=4
		end
	end
	if get(aaa)==3 then
		if sound_check_button[iii]~=3 then
			playSample(sample_name, false)
			sound_check_button[iii]=3
		end
	end
	if get(aaa)==2 then
		if sound_check_button[iii]~=2 then
			playSample(sample_name, false)
			sound_check_button[iii]=2
		end
	end
	if get(aaa)==1 then
		if sound_check_button[iii]~=1 then
			playSample(sample_name, false)
			sound_check_button[iii]=1
		end
	end
	if get(aaa)==0  then
		if sound_check_button[iii]~=0 then
			playSample(sample_name, false)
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
    createCommand(Comref, 'No decription given')
    return findCommand(Comref)
end

function regCom(CommandName,FuncName)
    registerCommandHandler(CommandName, 1, FuncName)
end

-- Совместимость SASL2 -> SASL3 (il76luas 3.22.x).
-- Приборы Custom Avionics зовут SASL2-функцию createProp(name, type, default),
-- которой в il76luas нет. Создаём ПУБЛИКУЕМЫЙ пользовательский датареф через
-- createGlobalProperty* (его читает и 3D-кабина из .obj). ВАЖНО: SASL3 не даёт
-- создавать датарефы в зарезервированном пространстве sim/... — поэтому во всём
-- самолёте пространство sim/custom/ заменено на свой il76/custom/ (в скриптах и
-- в OBJ), по образцу an-24/ (Ан-24) и tu-154/ (Ту-154) от LincolnCFCruz.
-- Один и тот же датареф создаётся в нескольких приборах, поэтому кешируем:
-- создаём один раз, при повторном вызове возвращаем уже готовый дескриптор.
local _createdProps = {}
function createProp(drefName, drefType, drefDefault)
    if _createdProps[drefName] ~= nil then return _createdProps[drefName] end
    drefDefault = drefDefault or 0
    local ctor, finder = createGlobalPropertyf, globalPropertyf
    if drefType == "int" or drefType == "integer" then
        ctor, finder = createGlobalPropertyi, globalPropertyi
    elseif drefType == "string" or drefType == "str" then
        ctor, finder = createGlobalPropertys, globalPropertys
    end
    -- writable=TRUE: как SASL2-createProp. Иначе 3D-манипуляторы из .obj
    -- (ATTR_manip_drag_axis -> yarkost'/ruchki: vbe_brt_left, press_knob и т.д.)
    -- не могут писать в датареф, и ручки/яркость «не крутятся». Владелец-скрипт
    -- пишет через set() независимо от флага, поэтому логика не меняется.
    local ok, handle = pcall(ctor, drefName, drefDefault, true, false, false)
    if not ok or handle == nil then handle = finder(drefName) end
    _createdProps[drefName] = handle
    return handle
end

-- Датарефы, которые анимируются в 3D-кабине (.obj), но раньше создавались
-- отключённым SASL2-плагином, а не скриптами самолёта. Публикуем их здесь
-- (значение по умолчанию 0), чтобы анимация ссылалась на реальный датареф и
-- не было «dataref not found». Если позже появится логика — она просто пишет
-- в эти же датарефы.
createProp("il76/custom/lights/left_panel_int", "float", 0)
-- угол фары: в SASL2 его создавал createProp в avionics под именем
-- sim/aircraft/view/acf_lanlite_the (кастомный, не стоковый — его писал
-- только il76light). В SASL3 под sim/ создавать нельзя -> перенесён в
-- легальный namespace. il76light пишет/читает только его. Контракт SASL2.
createProp("il76/custom/lights/lan_light_angle", "float", 0)
createProp("il76/custom/xap/An24_sq/digit_2",   "float", 0)
createProp("il76/custom/xap/An24_sq/digit_3",   "float", 0)
createProp("il76/custom/xap/An24_sq/digit_4",   "float", 0)
createProp("il76/custom/xap/azs/AZS_msrp_on",   "float", 0)
createProp("il76/custom/xap/misc/salon_brt",    "float", 0)
-- Датарефы pnv/*, которые читает кабина/лампы, но их не создаёт ни один скрипт
-- (раньше их вёл отключённый SASL2-плагин): публикуем, чтобы не было dead-ref.
createProp("pnv/kp_mode",    "float", 0)
createProp("pnv/valve1_lit", "float", 0)
-- Датарефы, которые приборы читают, но их не создавал ни один скрипт
-- (вёл утраченный SASL2-пакет xap): публикуем, чтобы убрать 'not found' из лога.
-- Логика АРК/ADF будет построена отдельным шагом.
createProp("adb/switcher/bd1db_lit", "float", 0)
createProp("adb/switcher/bd1dp1_lit", "float", 0)
createProp("adb/switcher/bd1dp2_lit", "float", 0)
createProp("adb/switcher/bd1gp_lit", "float", 0)
createProp("adb/switcher/bd1rp1_lit", "float", 0)
createProp("adb/switcher/bd1rp2_lit", "float", 0)
createProp("adb/switcher/bd2dp1_lit", "float", 0)
createProp("adb/switcher/bd2dp2_lit", "float", 0)
createProp("adb/switcher/bd2gp_lit", "float", 0)
createProp("adb/switcher/bd2rp1_lit", "float", 0)
createProp("adb/switcher/bd2rp2_lit", "float", 0)
createProp("adb/switcher/bd3dp1_lit", "float", 0)
createProp("adb/switcher/bd3dp2_lit", "float", 0)
createProp("adb/switcher/bd3gp_lit", "float", 0)
createProp("adb/switcher/bd3rp1_lit", "float", 0)
createProp("adb/switcher/bd3rp2_lit", "float", 0)
createProp("adb/switcher/bd4db_lit", "float", 0)
createProp("adb/switcher/bd4dp1_lit", "float", 0)
createProp("adb/switcher/bd4dp2_lit", "float", 0)
createProp("adb/switcher/bd4gp_lit", "float", 0)
createProp("adb/switcher/bd4rp1_lit", "float", 0)
createProp("adb/switcher/bd4rp2_lit", "float", 0)
createProp("adb/switcher/kk1_lit", "float", 0)
createProp("adb/switcher/kk2_lit", "float", 0)
createProp("adb/switcher/kk3_lit", "float", 0)
createProp("il76/custom/xap/ark/ark_1_angle", "float", 0)
createProp("il76/custom/xap/ark/ark_1_ant_sw", "int", 0)
createProp("il76/custom/xap/ark/ark_1_backlit", "int", 0)
createProp("il76/custom/xap/ark/ark_1_cc", "float", 0)
createProp("il76/custom/xap/ark/ark_1_left_1", "float", 0)
createProp("il76/custom/xap/ark/ark_1_left_10", "float", 0)
createProp("il76/custom/xap/ark/ark_1_left_100", "float", 0)
createProp("il76/custom/xap/ark/ark_1_mode", "int", 0)
createProp("il76/custom/xap/ark/ark_1_right_1", "float", 0)
createProp("il76/custom/xap/ark/ark_1_right_10", "float", 0)
createProp("il76/custom/xap/ark/ark_1_right_100", "float", 0)
createProp("il76/custom/xap/ark/ark_1_signal", "float", 0)
createProp("il76/custom/xap/gauges/dme_cc", "float", 0)
createProp("il76/custom/xap/power/bat_on_bus", "int", 0)
createProp("pnv/button/vu1", "float", 0)
createProp("pnv/button/vu2", "float", 0)
createProp("pnv/button/vu3", "float", 0)
createProp("pnv/button/vu4", "float", 0)
createProp("pnv/valve2_lit", "float", 0)
createProp("pnv/valve3_lit", "float", 0)
createProp("pnv/valve4_lit", "float", 0)
createProp("pnv/valve5_lit", "float", 0)
createProp("pnv/valve6_lit", "float", 0)
createProp("pnv/valve7_lit", "float", 0)
createProp("pnv/valve8_lit", "float", 0)

switch_sound_flags = {0, 0, 0, 0, 0, 0, 0}
sound_check_button = {0, 0}

-- Библиотека компонентов (needle, texture, digitstape, clickable, rotary,
-- switch, lamp и др.) — перенесена из SASL2-плагина. Путь ДО остальных,
-- чтобы наши SASL2-совместимые компоненты имели приоритет над рамочными.
-- Самодостаточный плагин SASL 3.23.3 (как Ту-154/Ан-24 от LincolnCFCruz):
-- весь код и ресурсы внутри plugins/il-76/data/modules. moduleDirectory
-- указывает сюда. Пути поиска .lua — по папкам; ресурсы — images/fonts/sounds.
pluginDataDir = (moduleDirectory:match("^(.+)[/\\]modules") or moduleDirectory):gsub("[/\\]$", "")

-- Ресурсы (loadImage("x.png"), loadSample("sounds/x.wav"), loadFont(...)):
addSearchResourcesPath(moduleDirectory)
addSearchResourcesPath(moduleDirectory.."/images")
addSearchResourcesPath(moduleDirectory.."/fonts")
addSearchResourcesPath(moduleDirectory.."/sounds")
addSearchResourcesPath(moduleDirectory.."/components")

-- Папки с .lua (components ПЕРВОЙ — приоритет наших SASL2-совместимых типов):
for _, folder in ipairs({
    "components",
    "core",
    "fonts",
    "images",
    "panels",
    "systems/aero",
    "systems/airdata",
    "systems/anti_ice",
    "systems/audio",
    "systems/autopilot",
    "systems/cargo",
    "systems/cockpit",
    "systems/debug",
    "systems/electrical",
    "systems/fire",
    "systems/flight_ctrls",
    "systems/flight_instr",
    "systems/fuel",
    "systems/hydraulics",
    "systems/lights",
    "systems/navigation",
    "systems/pneumatics",
    "systems/powerplant",
    "systems/warnings",
}) do
    addSearchPath(moduleDirectory.."/"..folder)
end

dr_f("flight_time", "sim/time/total_flight_time_sec")
Cdr_i("apa", "il76/ground/apa_aviable")

-- ОБЩИЕ ДАТАРЕФЫ, создаются ЗДЕСЬ (до загрузки всех компонентов), чтобы
-- избежать круговой зависимости порядка загрузки: эти датарефы читаются
-- из НЕСКОЛЬКИХ разных компонентов (flight_controls, bustery, sau_1t_logic,
-- ap_mechanic), и независимо от того, какой из них поставить первым в
-- списке components, кто-то всё равно читал бы их раньше создания.
-- См. SASLLog: "il76/autopilot/relay/ap_on not found" и
-- "il76/hydrosystem/main_press not found" после обновления ядра SASL 3.22.5.
Cdr_i("ap_on", "il76/autopilot/relay/ap_on") -- 0 = off, 1 = on (читают: flight_controls, bustery, sau_1t_logic, ap_mechanic)
Cdref("main_press", "il76/hydrosystem/main_press") -- давление в гидробаке РВ (читают: bustery, ap_mechanic)
Cdref("flap_status", "il76/flaps/flaps") -- угол выпуска закрылков (читают: flight_controls, ap_mechanic, sau_1t_logic;
-- ранее никто не СОЗДАВАЛ этот датареф, только читали (dr_f) - давало "not found" из-за порядка загрузки)

components = {
	-- Логика авионики/щита питания: создаёт датарефы pnv/* (181 createProp),
	-- в которые пишут манипуляторы 3D-кабины (тумблеры akb/gen/ausk и т.д.).
	-- Грузится ПЕРВОЙ, чтобы датарефы существовали до чтения приборами.
	avionics {},
	time {},
	flight_controls {},
	nose_steer_smooth {},
	flaps_controls {},
	stabilizer_logic {},
	cargo_loader {},
	il76_akb_1 {},
	il76_akb_2 {},
	il76_akb_3 {},
	il76_akb_4 {},
	il76_200v_pu {},
	il76_27v_l {},
	il76_27v_r {},
	il76_27v_pu {},
	fuel_pumps {},
	ppd {},
	dmeI_pu {position = {382, 809, 50, 15 }},
	dmeI_ind {position={272,827,120,120} },
	dmeII_pu {position = {368, 790, 50, 15 }},
	dmeII_ind {position={323,827,120,120} },
	kurs_mp_pu_1 {position = {347, 765, 50, 15 }},
	kurs_mp_pu_2 {position = {347, 740, 50, 15 }},
	bustery {},
	sau_1t_logic {},
	ap_mechanic {},
	lighting {},
	cd_thrust_tables {},
	fuse_cd_logic {},

	-- ===== Custom Avionics (перенесено из SASL2-плагина sasl) =====
	obs1 {position={63,2220,170,70} },
	com_1 {position={50,2100,245,110} },   -- w/h = объявл.size 245x110 (все суб-координаты абсолютные под 245x110)
	com_2 {position={50,2000,245,110} },   -- w/h = объявл.size 245x110
	vbe_altimeter {position={63,1690,424,424} },
	ip44 {position={850,1630,352,385} },
	ip43 {position={480,1690,360,625} },   -- h = объявл.size 625 (абс.координаты указателей РВ/стаб/спойлеров ждут 625)
	sph51 {position={850,2100,422,424} },
	var75k {position={53,240,256,256} },
	vvi {position={1125,490,240,240} },
	vd_10 {position={400,100,256,256} },   -- w/h = объявл.size 256 (SASL3: size[]=w/h позиции, абс.координаты digitstape ждут 256)
	achs_1 {position={615,2220,512,512} },
	dme {position={520,1500,86,86} },
	il76stuff {},
	lit {},
	lamp_eng_R {},
	il76skv {},
	il76ru28 {},
	ark1 {position = {60, 2260, 500, 364 }},
	ark1_set {},
	ark2 {position = {60, 2290, 500, 364 }},
	ark2_set {},
	il76light {}
}

function draw()
  drawAll(components)
end



