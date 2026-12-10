-- Main start script (SASL 3)
size = {2048, 2048}
panel2d = false
panelWidth3d = 2048
panelHeight3d = 2048
sasl.options.setAircraftPanelRendering(true)
sasl.options.setInteractivity(true)
sasl.options.set3DRendering(true)
sasl.options.setRenderingMode2D(SASL_RENDER_2D_DEFAULT) -- было MULTIPASS. По офиц.манулу SASL3 (3.3.3.1): MULTIPASS требует самостоятельной обработки isLitStage/isNonLitStage (draw() вызывается ДВАЖДЫ - lit/non-lit), наш код этого не делает - панель рисовалась вдвое без пользы. DEFAULT = один проход.
sasl.options.setPanelRenderingMode(SASL_RENDER_PANEL_DEFAULT)

switch_sound_flags = {0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}
sound_check_button = {0, 0, 0, 0, 0, 0, 0, 0}
sound_check_cap    = {0, 0, 0, 0, 0, 0, 0, 0}

function wrap_sound_function(var_name, i, sample_name)
	if not var_name or not i or not sample_name then return end
	if switch_sound_flags[i] == nil then switch_sound_flags[i] = 0 end
	local val = get(var_name)
	if val == 13 then
		if switch_sound_flags[i] ~= 13 then
			playSample(sample_name)
			switch_sound_flags[i] = 13
		end
	end
	if val == 12 then
		if switch_sound_flags[i] ~= 12 then
			playSample(sample_name)
			switch_sound_flags[i] = 12
		end
	end
	if val == 11 then
		if switch_sound_flags[i] ~= 11 then
			playSample(sample_name)
			switch_sound_flags[i] = 11
		end
	end
	if val == 10 then
		if switch_sound_flags[i] ~= 10 then
			playSample(sample_name)
			switch_sound_flags[i] = 10
		end
	end
	if val == 9 then
		if switch_sound_flags[i] ~= 9 then
			playSample(sample_name)
			switch_sound_flags[i] = 9
		end
	end
	if val == 8 then
		if switch_sound_flags[i] ~= 8 then
			playSample(sample_name)
			switch_sound_flags[i] = 8
		end
	end
	if val == 7 then
		if switch_sound_flags[i] ~= 7 then
			playSample(sample_name)
			switch_sound_flags[i] = 7
		end
	end
	if val == 6 then
		if switch_sound_flags[i] ~= 6 then
			playSample(sample_name)
			switch_sound_flags[i] = 6
		end
	end
	if val == 5 then
		if switch_sound_flags[i] ~= 5 then
			playSample(sample_name)
			switch_sound_flags[i] = 5
		end
	end
	if val == 4 then
		if switch_sound_flags[i] ~= 4 then
			playSample(sample_name)
			switch_sound_flags[i] = 4
		end
	end
	if val == 3 then
		if switch_sound_flags[i] ~= 3 then
			playSample(sample_name)
			switch_sound_flags[i] = 3
		end
	end
	if val == 2 then
		if switch_sound_flags[i] ~= 2 then
			playSample(sample_name)
			switch_sound_flags[i] = 2
		end
	end
	if val == 1 then
		if switch_sound_flags[i] ~= 1 then
			playSample(sample_name)
			switch_sound_flags[i] = 1
		end
	end
	if val == 0 then
		if switch_sound_flags[i] ~= 0 then
			playSample(sample_name)
			switch_sound_flags[i] = 0
		end
	end
end

function fittings_sound_function(var_name, i, sample_name)
	if not var_name or not i or not sample_name then return end
	if switch_sound_flags[i] == nil then switch_sound_flags[i] = 0 end
	local val = get(var_name)
	if val == -2 then
		if switch_sound_flags[i] ~= -2 then
			playSample(sample_name)
			switch_sound_flags[i] = -2
		end
	end
	if val == -1 then
		if switch_sound_flags[i] ~= -1 then
			playSample(sample_name)
			switch_sound_flags[i] = -1
		end
	end

	if val == 2 then
		if switch_sound_flags[i] ~= 2 then
			playSample(sample_name)
			switch_sound_flags[i] = 2
		end
	end
	if val == 1 then
		if switch_sound_flags[i] ~= 1 then
			playSample(sample_name)
			switch_sound_flags[i] = 1
		end
	end
	if val == 0 then
		if switch_sound_flags[i] ~= 0 then
			playSample(sample_name)
			switch_sound_flags[i] = 0
		end
	end
end

function systems_sound_function(var_name, i, sample_name)
	if not var_name or not i or not sample_name then return end
	if switch_sound_flags[i] == nil then switch_sound_flags[i] = 0 end
	local val = get(var_name)
	if val == 2 then
		if switch_sound_flags[i] ~= 2 then
			playSample(sample_name)
			switch_sound_flags[i] = 2
		end
	end
	if val == 1 then
		if switch_sound_flags[i] ~= 1 then
			playSample(sample_name)
			switch_sound_flags[i] = 1
		end
	end
	if val == 0 then
		if switch_sound_flags[i] ~= 0 then
			playSample(sample_name)
			switch_sound_flags[i] = 0
		end
	end
end

function cap_sound_function(aa, ii)
	if not aa or not ii or not cap_sound then return end
	if sound_check_cap[ii] == nil then sound_check_cap[ii] = 0 end
	local val = get(aa)
	if val == 2 then
		if sound_check_cap[ii] == 1 then
			playSample(cap_sound, false)
			sound_check_cap[ii] = 2
		end
	end
	if val == 1 then
		if sound_check_cap[ii] == 0 then
			playSample(cap_sound, false)
			sound_check_cap[ii] = 1
		end
	end
	if val == 0 then
		if sound_check_cap[ii] == 1 or sound_check_cap[ii] == 2 then
			playSample(cap_sound, false)
			sound_check_cap[ii] = 0
		end
	end
end

function button_sound_function(aaa, iii, sample_name)
	if not aaa or not iii or not sample_name then return end
	if sound_check_button[iii] == nil then sound_check_button[iii] = 0 end
	local val = get(aaa)
	if val == 5 then
		if sound_check_button[iii] ~= 5 then
			playSample(sample_name, false)
			sound_check_button[iii] = 5
		end
	end
	if val == 4 then
		if sound_check_button[iii] ~= 4 then
			playSample(sample_name, false)
			sound_check_button[iii] = 4
		end
	end
	if val == 3 then
		if sound_check_button[iii] ~= 3 then
			playSample(sample_name, false)
			sound_check_button[iii] = 3
		end
	end
	if val == 2 then
		if sound_check_button[iii] ~= 2 then
			playSample(sample_name, false)
			sound_check_button[iii] = 2
		end
	end
	if val == 1 then
		if sound_check_button[iii] ~= 1 then
			playSample(sample_name, false)
			sound_check_button[iii] = 1
		end
	end
	if val == 0 then
		if sound_check_button[iii] ~= 0 then
			playSample(sample_name, false)
			sound_check_button[iii] = 0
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
    -- Publish to X-Plane and allow the cockpit OBJ to write the dataref.
    -- Arguments after the default are isNotPublished, isShared, isReadOnly.
    local ok, handle = pcall(ctor, drefName, drefDefault, false, false, false)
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
-- Each ADF receiver has its own controls, lamps and angle.
for receiver = 1, 2 do
    local prefix = "il76/custom/xap/ark/ark_" .. receiver .. "_"
    for _, name in ipairs({ "ant_sw", "backlit", "mode" }) do
        createProp(prefix .. name, "int", 0)
    end
    for _, name in ipairs({
        "angle", "cc", "signal", "left_1", "left_10", "left_100",
        "right_1", "right_10", "right_100",
    }) do
        createProp(prefix .. name, "float", 0)
    end
end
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

-- Координаты по развёртке 3D-кабины 2048×2048. Начало отсчёта снизу слева.
-- Позиции приборов из Custom Avionics приведены к этому масштабу.
-- Индикатор ДМЕ привязан к круглой UV-площадке модели кабины.
local PANEL_POSITIONS_2048 = {
	dmeI_pu       = { 382,  809,  50,  15  },
	dmeI_ind      = { 272,  827,  120, 120 },
	dmeII_pu      = { 368,  790,  50,  15  },
	dmeII_ind     = { 323,  827,  120, 120 },
	kurs_mp_pu_1  = { 347,  765,  50,  15  },
	kurs_mp_pu_2  = { 347,  740,  50,  15  },

	obs1          = { 31.5, 1110, 85, 35 },
	com_1         = { 25, 1050, 150, 100 },
	com_2         = { 25, 1000, 150, 100 },
	vbe_altimeter = { 31.5, 845, 212, 212 },
	ip44          = { 425, 815, 176, 192.5 },
	ip43          = { 240, 844, 180, 263.5 },
	sph51         = { 425, 1050, 211, 212 },
	var75k        = { 26.5, 120, 128, 128 },
	vvi           = { 562.5, 245, 120, 120 },
	vd_10         = { 200, 50, 120, 120 },
	achs_1        = { 307.5, 1110, 256, 256 },
	dme           = { 262, 750, 38, 41 },
	ark1          = { 30, 1130, 250, 182 },
	ark2          = { 30, 1145, 250, 182 },
}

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
	dmeI_pu       { position = PANEL_POSITIONS_2048.dmeI_pu },
	dmeI_ind      { position = PANEL_POSITIONS_2048.dmeI_ind },
	dmeII_pu      { position = PANEL_POSITIONS_2048.dmeII_pu },
	dmeII_ind     { position = PANEL_POSITIONS_2048.dmeII_ind },
	kurs_mp_pu_1  { position = PANEL_POSITIONS_2048.kurs_mp_pu_1 },
	kurs_mp_pu_2  { position = PANEL_POSITIONS_2048.kurs_mp_pu_2 },
	bustery {},
	sau_1t_logic {},
	ap_mechanic {},
	lighting {},
	cd_thrust_tables {},
	fuse_cd_logic {},
	-- ===== Custom Avionics (перенесено из SASL2-плагина sasl) =====
	obs1          { position = PANEL_POSITIONS_2048.obs1 },
	com_1         { position = PANEL_POSITIONS_2048.com_1 },
	com_2         { position = PANEL_POSITIONS_2048.com_2 },
	vbe_altimeter { position = PANEL_POSITIONS_2048.vbe_altimeter },
	ip44          { position = PANEL_POSITIONS_2048.ip44 },
	ip43          { position = PANEL_POSITIONS_2048.ip43 },
	sph51         { position = PANEL_POSITIONS_2048.sph51 },
	var75k        { position = PANEL_POSITIONS_2048.var75k },
	vvi           { position = PANEL_POSITIONS_2048.vvi },
	vd_10         { position = PANEL_POSITIONS_2048.vd_10 },
	achs_1        { position = PANEL_POSITIONS_2048.achs_1 },
	dme           { position = PANEL_POSITIONS_2048.dme },
	il76stuff {},
	lit {},
	lamp_eng_R {},
	il76skv {},
	il76ru28 {},
	ark1          { position = PANEL_POSITIONS_2048.ark1 },
	ark1_set {},
	ark2          { position = PANEL_POSITIONS_2048.ark2 },
	ark2_set {},
	il76light {}
}

function draw()
  drawAll(components)
end

logInfo("[IL76] Cockpit v3: VBE digits, NAV1 course and spoiler click zone")
