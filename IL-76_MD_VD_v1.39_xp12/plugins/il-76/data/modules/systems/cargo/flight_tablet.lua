-- IL-76 PS90 / 14 December 2026 base. Aircraft simulator only.
size={600,516}
local gl=sasl.gl
local pic=gl.loadImage("il76_right.png")
local front=gl.loadImage("il76_fuel_front.png")
local sidePic=gl.loadImage("il76_cargo_side.png")
local reg=gl.loadFont("il76_efb_font.ttf")
local bold=gl.loadFont("il76_efb_bold.ttf") or reg
local root="il76/tablet/"
local pageRef=createGlobalPropertyi(root.."page",0)
local aviRef=createGlobalPropertyi(root.."avi_visible",0)
local page=0
local units={}
local bootSeconds=18.5
local function active()
    for _,u in ipairs(units) do
        if get(u.state)==2 and get(u.visible)==1 then return true end
    end
    return false
end
local function cmd(key,fn)
    local c=sasl.createCommand(root..key,"Il-76 EFB: "..key)
    sasl.registerCommandHandler(c,0,function(p)
        if p==SASL_COMMAND_BEGIN and (key:match("/charger$") or key:match("/power$") or key:match("/toggle$") or active()) then fn() end
        return 0
    end)
end
local function bind(fn,...)
    local ok,r=pcall(fn,...)
    if ok then return r end
end
local function num(r)
    if not r then return nil end
    local ok,n=pcall(get,r)
    if ok and type(n)=="number" and math.abs(n)<1e8 then return n end
end
local function f(n) return bind(globalPropertyf,n) end
local function int(n) return bind(globalPropertyi,n) end
local function clamp(n,a,b) return math.max(a,math.min(n,b)) end
local function fmt(n,pattern) return n and string.format(pattern or "%.1f",n) or "—" end
local function ton(n) return n and fmt(n/1000) or "—" end
local file=string.lower(bind(sasl.getAircraft) or "")
local md=file:match("ilyushin_il%-76_md%.acf$")~=nil
local known=md or file:match("ilyushin_il%-76_vd%.acf$")~=nil
local variant=known and (md and "МД" or "ВД") or "?"
local arms=md and {60,65,65,60} or {68,62,62,68}
local emptyArm=md and 68 or 66.6
local capacity=md and 84990 or 86180
local total=f("sim/flightmodel/weight/m_total")
local fuel=f("sim/flightmodel/weight/m_fuel_total")
local payload
if md then payload=f("sim/flightmodel/weight/m_fixed")
else payload=bind(globalPropertyfae,"sim/flightmodel/weight/m_stations",1) end
local tanks,engines={},{}
for i=1,4 do
    tanks[i]=bind(globalPropertyfae,"sim/flightmodel/weight/m_fuel",i)
    engines[i]=bind(globalPropertyiae,"sim/flightmodel/engine/ENGN_running",i)
end
local ground=int("sim/flightmodel/failures/onground_any")
local brake=f("sim/cockpit2/controls/parking_brake_ratio")
local speed=f("sim/flightmodel/position/groundspeed")
local ias=f("sim/flightmodel/position/indicated_airspeed")
local dt=f("sim/operation/misc/frame_rate_period")
local pause=int("sim/time/paused")
local rho=f("sim/weather/rho")
local wx=f("sim/weather/wind_now_x_msc")
local wz=f("sim/weather/wind_now_z_msc")
local heading=f("sim/flightmodel/position/true_psi")
local message,plan,base="",nil,nil
local tank,draft=0,nil
local runway=3000
local target=0
local rollout,previousSpeed,armed,lift=0,0,false,nil
local enabled,powered,window
local function panel(name)
    return bind(globalProperty,"avitab/"..name) or int("avitab/"..name)
end
local function avi()
    enabled=panel("panel_enabled")
    powered=panel("panel_powered")
    window=bind(sasl.findCommand,"AviTab/toggle_tablet")
    local ok=num(enabled)==1 and num(powered)==1
    for key,value in pairs({left=640,bottom=800,width=700,height=560}) do
        local n=num(panel("panel_"..key))
        if n and n~=value then ok=false end
    end
    set(aviRef,ok and 1 or 0)
end
local called=createGlobalPropertyi("il76/ground/tanker",0)
local visibleTZ=createGlobalPropertyi("il76/ground/tanker_visible",0)
local travel=createGlobalPropertyf("il76/ground/tanker_travel",0)
local hose=createGlobalPropertyi("il76/ground/tanker_flow",0)
local pos,pumping,clock=0,false,0
local function stopPump()
    pumping=false
    clock=0
    set(hose,0)
end
local function selectPage(n)
    stopPump()
    page=n
    set(pageRef,n)
    set(aviRef,0)
    message="";plan=nil;base=nil;tank=0;draft=nil
    if n==4 then avi() end
end
local titles={"Обзор","Груз","Топливо","Взлёт","AviTab","Стоянка"}
for i,key in ipairs({"home","load","fuel","takeoff","avitab","ground"}) do
    local id=i-1
    cmd("menu/"..key,function() selectPage(id) end)
end
local serviceNotice=0
local services={
    {"apa","АПА-5Д","На стоянке","Нет","Вызвать","Убрать"},
    {"power","Питание РАП 27 В","Включено","Отключено","Подключить","Отключить"},
    {"chocks","Колодки шасси","Установлены","Сняты","Установить","Снять"},
    {"plugs","Заглушки двигателей","Установлены","Сняты","Установить","Снять"},
    {"covers","Защитные чехлы","Установлены","Сняты","Установить","Снять"},
    {"tanker","Топливозаправщик","На месте","Нет","Вызвать","Отправить"}
}
local park=int("il76/ground/parked")
local quiet=int("il76/ground/engines_stopped")
local rapLamp=f("pnv/rap")
local equipment={power=f("pnv/button/rap_27v_switch")}
local function present(key) return (num(equipment[key]) or 0)>0.5 end
local function serviceLock(key)
    if not known or num(equipment[key])==nil or num(park)==nil or num(quiet)==nil or num(rapLamp)==nil then
        return "Проверьте модуль сети 27 В и модель самолёта"
    end
    if num(ground)~=1 or math.abs(num(speed) or 999)>.1 then return "Только на стоянке" end
    if key=="apa" and present(key) and (present("power") or num(rapLamp)>0.5) then
        return "Сначала отключите РАП 27 В"
    end
    if present(key) then return end
    if num(park)~=1 or (num(brake) or 0)<.5 then return "Включите стояночный тормоз" end
    if key=="power" and not present("apa") then return "Сначала вызовите АПА-5Д" end
    if (key=="plugs" or key=="covers" or key=="tanker") and num(quiet)~=1 then return "Дождитесь остановки всех двигателей" end
end
for _,row in ipairs(services) do
    local key=row[1]
    if key~="power" then equipment[key]=key=="tanker" and called or int("il76/ground/"..key) end
    cmd("service/"..key,function()
        if page~=5 or not active() then return end
        serviceNotice=4
        message=serviceLock(key) or ""
        if message~="" then return end
        local goal=present(key) and 0 or 1
        if not pcall(set,equipment[key],goal) or num(equipment[key])~=goal then
            message="Проверьте состояние оборудования"
        end
    end)
end

-- Simulator tuning. The charger supplies the running tablet first.
-- Two alternating snapshots. Keep the last good record if a write is interrupted.
local folder=bind(sasl.getProjectPath)
local prefix=known and type(folder)=="string" and #folder>0 and
    (folder.."/il76_efb_"..(md and "md" or "vd").."_") or nil
local seq,age,savedChargeKey=0,0,""
local saved={80,80} -- Preserve the legacy second field for rollback only.
local statusRef=createGlobalPropertyi(root.."storage_ok",0)
local function digest(n,a,b)
    return (n*17+a*31+b*43)%1000000007
end
local function readSlot(slot)
    if not prefix then return end
    local h=io.open(prefix..slot..".dat","r")
    if not h then return end
    local line=h:read("*l") or ""
    h:close()
    local n,a,b,c=line:match("^EFB1 (%d+) (%d+) (%d+) (%d+)%s*$")
    n,a,b,c=tonumber(n),tonumber(a),tonumber(b),tonumber(c)
    if n and n>seq and n<1e10 and n%2==slot and a<=100000000 and b<=100000000 and digest(n,a,b)==c then
        seq=n
        saved={a/1000000,b/1000000}
        set(statusRef,1)
    end
end
pcall(readSlot,0)
pcall(readSlot,1)
local function storeCharge()
    if not prefix or #units~=1 then return false end
    local a,b=math.floor(units[1].q*1000000+0.5),math.floor(saved[2]*1000000+0.5)
    local key=a.." "..b
    if key==savedChargeKey then return true end
    local n=seq+1
    local h=io.open(prefix..(n%2)..".dat","w")
    if not h then return false end
    local ok=h:write(string.format("EFB1 %d %d %d %d\n",n,a,b,digest(n,a,b)))
    local closed=h:close()
    if not ok or not closed then return false end
    seq=n
    savedChargeKey=key
    return true
end
local warned=false
local function saveCharge()
    age=0
    local ok,done=pcall(storeCharge)
    set(statusRef,ok and done and 1 or 0)
    if not (ok and done) and not warned then
        warned=true
        print("IL-76 EFB: cannot save battery state in SASL project folder")
    end
end
function onModuleDone() saveCharge() end
function onPlaneUnloaded() saveCharge() end
function onModuleShutdown() saveCharge() end

local function shutdown(u)
    local wasVisible=get(u.visible)==1
    set(u.state,0)
    u.time=0
    set(u.mode,2)
    if wasVisible and not active() then
        selectPage(0)
        armed=false
    end
end
local backupBus=bind(globalPropertyfae,"sim/cockpit2/electrical/bus_volts",2)
local function battery(u,seconds)
    local v=math.max(num(units[1].bus) or 0,num(backupBus) or 0)
    local docked=get(u.visible)==1
    local connected=docked and get(u.cable)==1
    u.supply=connected and v>=(u.supply and 20 or 22)
    local state=get(u.state)
    local hours=state~=2 and 240 or (get(u.mode)==1 and 4 or 2)
    local rate=u.supply and 25 or -100/hours
    u.q=clamp(u.q+seconds*rate/3600,0,100)
    if u.q<0.000001 then
        u.q=0

    elseif u.q>99.999999 then u.q=100 end
    if u.q<1 and state==2 then shutdown(u) end
    set(u.brightness,get(u.state)==0 and 0 or (get(u.mode)==1 and 0.6 or 1))
    set(u.percent,u.q)
    set(u.charging,u.supply and u.q<100 and 1 or 0)
    set(u.warning,u.q<=15 and 1 or 0)
end
for i,side in ipairs({"left"}) do
    local path=root..side.."/"
    local r=createGlobalPropertyi(path.."visible",0)
    local u={visible=r,state=createGlobalPropertyi(path.."power_state",saved[i]<1 and 0 or 2),time=0,
        bus=bind(globalPropertyfae,"sim/cockpit2/electrical/bus_volts",i),
        q=saved[i],percent=createGlobalPropertyf(path.."battery_pct",saved[i]),
        mode=createGlobalPropertyi(path.."power_mode",2),
        brightness=createGlobalPropertyf(path.."brightness",1),
        charging=createGlobalPropertyi(path.."charging",0),
        cable=createGlobalPropertyi(path.."charger_enabled",0),
        warning=createGlobalPropertyi(path.."battery_low",0)}
    units[i]=u
    cmd(side.."/toggle",function()
        if pumping then selectPage(2) end
        set(r,get(r)==1 and 0 or 1)
        set(u.cable,0)
        battery(u,0)
    end)
    cmd(side.."/charger",function()
        if get(r)==1 then
            set(u.cable,get(u.cable)==1 and 0 or 1)
            battery(u,0)
        end
    end)
    cmd(side.."/mode",function()
        if get(u.state)==2 and get(r)==1 then
            set(u.mode,get(u.mode)==1 and 2 or 1)
            battery(u,0)
        end
    end)
    cmd(side.."/power",function()
        u.time=0
        if get(u.state)==0 then
            u.flat=u.q<=1
            u.notice=0
            set(u.state,1)
        else
            shutdown(u)
        end
    end)
end
local function snapshot()
    local s={m=num(total),c=num(payload),f=num(fuel),t={}}
    if not known or not s.m or not s.c or not s.f or s.c<0 or s.f<0 or s.c>48001 or s.f>capacity+20 then return s end
    local sum=0
    for i=1,4 do
        local v=num(tanks[i])
        if not v or v<0 or v>capacity/4+10 then return s end
        s.t[i]=v;sum=sum+v
    end
    s.valid=math.abs(sum-s.f)<5 and math.abs(s.m-s.c-s.f-88500)<50
    return s
end
local function calc(s)
    if not s.valid then return end
    local c=page==1 and plan or s.c
    local w=page==2 and plan or s.f
    local moment=88500*emptyArm+c*(md and emptyArm or 64.5)
    local function mac(d,m) return (d*0.3048/m-18.141)*100/6.346 end
    local dry=mac(moment,88500+c)
    for i=1,4 do moment=moment+arms[i]*(draft and draft[i] or s.t[i]) end
    return s.m+(c-s.c)+(w-s.f),mac(moment,88500+c+w),dry
end
local function reason(s)
    if not known then return "Неизвестная модификация самолёта" end
    if not s.valid then return "Проверьте массу, груз и четыре бака в X-Plane" end
    if num(ground)~=1 or math.abs(num(speed) or 999)>.1 or (num(brake) or 0)<.5 then return "Остановитесь и включите стояночный тормоз" end
    if page==2 then
        for i=1,4 do if num(engines[i])~=0 then return "Для заправки остановите все двигатели" end end
    end
    if base then
        if math.abs(s.c-base.c)>.5 or math.abs(s.f-base.f)>2 then return "Масса изменилась. Нажмите «Сброс»" end
        for i=1,4 do if math.abs(s.t[i]-base.t[i])>1 then return "Баки изменились. Нажмите «Сброс»" end end
    end
    if calc(s)>195000 then return "Масса по плану превышает 195 т" end
end
local function adjust(p,delta)
    if pumping then return end
    if page~=p then selectPage(p) end
    local s=snapshot()
    if not s.valid then message=reason(s);return end
    if not base then base=s end
    if p==1 then
        plan=clamp((plan or s.c)+delta,0,48000)
    else
        if not draft then draft={s.t[1],s.t[2],s.t[3],s.t[4]} end
        if tank==0 then
            local each=clamp((plan or s.f)+delta,0,capacity)/4
            for i=1,4 do draft[i]=each end
        else
            draft[tank]=clamp(draft[tank]+delta,0,capacity/4)
        end
        plan=draft[1]+draft[2]+draft[3]+draft[4]
    end
    message=""
end
local function write(r,v)
    local ok=pcall(set,r,v)
    return ok and math.abs((num(r) or -100)-v)<.5
end
local function allowedTZ()
    return known and num(park)==1 and num(quiet)==1 and num(ground)==1
        and (num(brake) or 0)>=.5 and math.abs(num(speed) or 999)<=.1
end
local function apply(p,step)
    if pumping and not step then
        selectPage(page)
        message="Подача остановлена"
        return
    end
    if page~=p or not plan then return end
    local s=snapshot()
    message=reason(s) or ""
    if message~="" then stopPump();return end
    local fraction=1
    if p==2 and (present("tanker") or pos>0 or step) then
        if not present("tanker") or pos<1 or not allowedTZ() then
            stopPump()
            message="Дождитесь остановки машины"
            return
        end
        local remaining=0
        for i=1,4 do
            if draft[i]<s.t[i]-.01 then
                stopPump()
                message="ТЗ только доливает. Сбросьте план и выберите бак"
                return
            end
            remaining=remaining+math.max(0,draft[i]-s.t[i])
        end
        if remaining<.02 then selectPage(2);message="План выполнен";return end
        if not step then
            pumping=true
            set(hose,1)
            message="Идёт заправка • 20 кг/с"
            return
        end
        fraction=math.min(1,step/remaining)
    end
    local count=p==1 and 1 or 4
    local refs=p==1 and {payload} or tanks
    local prior=p==1 and {s.c} or s.t
    for i=1,count do
        local goal=p==1 and plan or draft[i]
        if step then goal=prior[i]+math.max(0,goal-prior[i])*fraction end
        if math.abs(goal-prior[i])>.01 and not write(refs[i],goal) then
            local ok=true
            for k=i,1,-1 do
                if not write(refs[k],prior[k]) then ok=false end
            end
            stopPump()
            message=ok and "Запись отменена. Проверьте X-Plane" or "Ошибка отката! Проверьте массу в X-Plane"
            return
        end
    end
    if fraction<1 then
        base.f=0
        for i=1,4 do
            base.t[i]=num(tanks[i])
            if not base.t[i] then stopPump();message="Нет данных";return end
            base.f=base.f+base.t[i]
        end
        message=string.format("Заправка • 20 кг/с • осталось %.0f кг",plan-base.f)
        return
    end
    selectPage(p)
    message=p==1 and "Груз применён" or "Заправка применена"
end
for p,name in ipairs({"cargo","fuel"}) do
    local id,step=p,p==1 and 2000 or 1000
    cmd(name.."/plus",function() adjust(id,step) end)
    cmd(name.."/minus",function() adjust(id,-step) end)
    cmd(name.."/fineplus",function() adjust(id,100) end)
    cmd(name.."/fineminus",function() adjust(id,-100) end)
    cmd(name.."/apply",function() apply(id) end)
end
for i=0,4 do
    local id=i
    cmd("fuel/tank"..id,function()
        if page==2 and not pumping then tank=id;message="" end
    end)
end
cmd("reset",function() selectPage(page) end)
cmd("runway/plus",function() runway=math.min(6000,runway+100) end)
cmd("runway/minus",function() runway=math.max(500,runway-100) end)
cmd("target/plus",function() target=math.min(450,target+10) end)
cmd("target/minus",function() target=math.max(0,target-10) end)
cmd("target/fine",function() target=math.min(450,target+1) end)
cmd("runway/arm",function()
    if num(ground)==1 and math.abs(num(speed) or 99)<.5 then
        rollout,previousSpeed,armed,lift=0,0,true,nil;message=""
    else message="Начните замер с полной остановки" end
end)
cmd("avi/window",function()
    if page~=4 then return end
    avi()
    if not window or window==0 or not pcall(sasl.commandOnce,window) then message="AviTab недоступен" end
end)
-- Truck coordinates are in the ACF frame. SASL model coordinates use the aircraft centre.
local ty=createGlobalPropertyf("il76/ground/tanker_y",-3.87)
local tx=createGlobalPropertyf("il76/ground/tanker_pitch",0)
local tz=createGlobalPropertyf("il76/ground/tanker_roll",0)
local suspension=bind(globalPropertyfae,"sim/flightmodel/parts/tire_vrt_def_veh",2)
local cy,cz=(md and .65 or .64)*.3048,emptyArm*.3048
-- Sample each axle on both sides. Retain the actual hit coordinates:
-- the terrain probe follows world vertical, not the aircraft Y axis.
local axles={6.384,2.21538,.98579,-3.23567,-4.46527}
local samples={}
for i=1,10 do samples[i]={} end
local function footprint(z)
    local n,sx,sz,sy=0,0,0,0
    for i,offset in ipairs(axles) do
        for side=-1,1,2 do
            local x=-14+.017+side*(i==1 and .983 or 1.10)
            local lx,ly,lz=sasl.modelToLocal(x,-2.4-cy,z+offset-cz)
            local hit,hx,hy,hz=sasl.probeTerrain(lx,ly,lz)
            if hit==(PROBE_HIT_TERRAIN or 0) and hx and hy and hz then
                local u,v,w=sasl.localToModel(hx,hy,hz)
                u,v,w=u+14,v+cy,w+cz-z
                if v>-5.5 and v< -2.6 and math.abs(u)<2 and math.abs(w-offset)<.6 then
                    n=n+1
                    local t=samples[n]
                    t.x,t.z,t.h=u,w,v
                    sx,sz,sy=sx+u,sz+w,sy+v
                end
            end
        end
    end
    if n<5 then return end
    sx,sz,sy=sx/n,sz/n,sy/n
    local xx,zz,xz,xy,zy=0,0,0,0,0
    for i=1,n do
        local t=samples[i]
        local x,w,h=t.x-sx,t.z-sz,t.h-sy
        xx,zz,xz,xy,zy=xx+x*x,zz+w*w,xz+x*w,xy+x*h,zy+w*h
    end
    local det=xx*zz-xz*xz
    if det<1 then return end
    local a,b=(xy*zz-zy*xz)/det,(zy*xx-xy*xz)/det
    if math.abs(a)>.12 or math.abs(b)>.12 then return end
    -- Raise the rigid chassis to clear the highest contact point.
    local h=sy-a*sx-b*sz
    for i=1,n do
        local t=samples[i]
        h=math.max(h,t.h-a*t.x-b*t.z)
    end
    return h,a,b
end
local lastHeight,clockRoad,lastTravel,lastZ,lastA,lastB=nil,0,nil,nil,0,0
local function alignTruck(seconds)
    if pos<=0 then lastHeight=nil;lastTravel=nil;clockRoad=0;return end
    clockRoad=clockRoad+seconds
    if pos==lastTravel and clockRoad<.1 then return end
    clockRoad=0;lastTravel=pos
    local z=18.9-32*(1-pos)
    local ok,h,a,b=pcall(footprint,z)
    if ok and h then
        lastHeight,lastZ,lastA,lastB=h,z,a,b
    elseif lastHeight then
        a,b=lastA,lastB
        h=lastHeight+b*clamp(z-lastZ,-2,2)
    else
        h=-(md and 12.8 or 13.38983)*.3048+clamp(num(suspension) or .18,0,.65)
        a,b=0,0
    end
    -- Maximum rotating tyre radius .555583 m, axle centre .5470505 m.
    set(ty,h+.009*math.sqrt(1+a*a+b*b))
    set(tx,-math.deg(math.atan(b/math.sqrt(1+a*a))))
    set(tz,math.deg(math.atan(a)))
end
-- 32 m in 20 s, with 2 s ramps at both ends.
local phase=0
local function distanceRatio(t)
    if t<2 then return t*t/72 end
    if t>18 then return 1-(20-t)^2/72 end
    return (t-1)/18
end

function update()
    local elapsed=num(pause)==1 and 0 or clamp(num(dt) or 0,0,1)
    for _,u in ipairs(units) do
        battery(u,elapsed)
        u.notice=math.max(0,(u.notice or 0)-elapsed)
        if get(u.state)==1 then
            u.time=u.time+elapsed
            if u.flat and u.time>=5 then
                shutdown(u)
                u.notice=4
            elseif u.time>=bootSeconds-0.00001 then
                if not active() then selectPage(0) end
                set(u.state,2)
            end
        end
    end
    if not allowedTZ() then
        phase=0
        if pos>0 or present("tanker") or pumping then
            set(called,0)
            pos=0
            if page==2 then selectPage(2);message="ТЗ убран. Проверьте условия стоянки" end
        end
    else
        phase=clamp(phase+(present("tanker") and elapsed or -elapsed),0,20)
        if phase<.000001 then phase=0 elseif phase>19.999999 then phase=20 end
        pos=distanceRatio(phase)
    end
    alignTruck(elapsed)
    set(travel,pos)
    set(visibleTZ,pos>0 and 1 or 0)
    if pumping then
        if not active() or not present("tanker") or pos<1 then
            selectPage(page)
        else
            clock=clock+elapsed
            if clock>=.499999 then
                local step=20*clock
                clock=0
                apply(2,step)
            end
        end
    end
    serviceNotice=math.max(0,serviceNotice-elapsed)
    age=age+elapsed
    if age>=30 then saveCharge() end
    if page==4 and get(aviRef)==1 and (num(enabled)~=1 or num(powered)~=1) then set(aviRef,0) end
    if not armed or num(pause)==1 then return end
    local v,t,g=num(speed),num(dt),num(ground)
    if not v or not t or not g or t<0 or t>1 then armed=false;rollout=0;message="Замер прерван";return end
    rollout=rollout+(previousSpeed+v)*.5*t;previousSpeed=v
    if g==0 then armed=false;lift=num(ias) end
end
local function col(h)
    return {tonumber(h:sub(1,2),16)/255,tonumber(h:sub(3,4),16)/255,tonumber(h:sub(5),16)/255,1}
end
local bg,card,block,ink,muted,teal,amber,line=col("091827"),col("112B40"),col("1B3B50"),col("F3F8FC"),col("A8C4D8"),col("58E3C4"),col("FFBD73"),col("25485E")
local function rect(x,y,w,h,c) gl.drawRectangle(x,y,w,h,c) end
local function txt(x,y,v,h,c,b,center)
    local font=b and bold or reg
    if font then gl.drawText(font,x,y,v,h,false,false,center and TEXT_ALIGN_CENTER or TEXT_ALIGN_LEFT,c or ink) end
end
local function btn(x,y,w,label,active)
    rect(x,y,w,34,active and teal or block)
    txt(x+w/2,y+11,label,14,active and bg or ink,true,true)
end
local function tile(x,y,w,k,v,accent)
    rect(x,y,w,68,card)
    txt(x+12,y+45,k,11,muted,true)
    txt(x+12,y+12,v,22,accent or ink,true)
end
local function status(str,bad)
    txt(18,61,str,13,bad and amber or teal)
end
local function indicators()
    for i,u in ipairs(units) do
        local x=379
        local label="КВС"
        local c=u.supply and teal or (u.q<=15 and amber or muted)
        local pct=math.floor(u.q)
        rect(x,440,107,34,block)
        txt(324,451,label,14,muted,true)
        rect(x+13,449,34,15,c)
        rect(x+47,453,3,7,c)
        rect(x+15,451,30,11,bg)
        if pct>0 then rect(x+15,451,30*pct/100,11,c) end
        txt(x+57,451,pct.."%",13,c,true)
        if get(u.mode)==1 then rect(x+6,469,95,2,teal) end
        if u.supply then
            rect(x+33,455,9,3,bg);rect(x+36,452,3,9,bg)
            rect(x+34,456,7,1,ink);rect(x+37,453,1,7,ink)
        elseif get(u.cable)==1 then rect(x+6,443,95,2,amber) end
    end
end
local function drawMenu()
    rect(0,0,600,48,card)
    for i,name in ipairs(titles) do
        local x=(i-1)*100
        if page==i-1 then rect(x,0,100,48,block);rect(x+9,45,82,3,teal) end
        txt(x+50,16,name,15,page==i-1 and teal or muted,true,true)
    end
end
function draw()
    -- Spare strip above the screen in the existing SASL panel texture.
    rect(112,480,8,36,{0,0,0,1})
    for i,u in ipairs(units) do
        local x=120+(i-1)*232
        if get(u.state)==0 then
            rect(x,480,232,36,{0,0,0,1})
            if (u.notice or 0)>0 or (u.supply and u.q<100) then
                txt(x+20,493,u.supply and "Зарядка" or "Нет питания",14,u.supply and teal or amber,true)
                txt(x+163,493,math.floor(u.q).."%",14,ink,true)
            end
        elseif get(u.state)==1 then
            rect(x,480,232,36,bg)
            txt(x+22,495,"ИЛ-76",16,ink,true)
            txt(x+94,496,u.flat and "Разряжен" or "Загрузка",12,u.flat and amber or muted)
            txt(x+173,496,(u.flat and 0 or math.floor(100*u.time/bootSeconds)).."%",12,teal,true)
            rect(x+22,486,188,3,line)
            if not u.flat and u.time>0 then rect(x+22,486,188*u.time/bootSeconds,3,teal) end
        end
    end
    if page==4 and get(aviRef)==1 then drawMenu();return end
    local s=snapshot()
    local m,cg,dry=calc(s)
    rect(0,0,600,480,bg)
    rect(0,434,600,46,card)
    rect(15,445,4,23,teal)
    txt(29,449,"Ил-76"..variant,19,ink,true)
    txt(153,450,titles[page+1],16,teal,true)
    indicators()
    btn(497,440,90,"Убрать")
    drawMenu()
    if page==0 then
        for i=0,23 do rect(24+24*i,188,1,160,card) end
        for i=0,6 do rect(24,192+24*i,552,1,card) end
        if pic then gl.drawTexture(pic,19,178,562,183,{1,1,1,1}) end
        txt(20,399,"ПС-90А   /   ПРАВЫЙ БОРТ",13,muted,true)
        txt(20,373,num(ground)==1 and "НА ЗЕМЛЕ" or (num(ground)==0 and "В ПОЛЁТЕ" or "НЕТ ДАННЫХ"),14,teal,true)
        txt(362,399,"МАССА  /  Т",13,muted,true)
        txt(470,386,ton(s.m),30,ink,true)
        rect(19,163,562,6,block)
        rect(19,163,562*clamp((s.m or 0)/195000,0,1),6,(s.m or 0)>195000 and amber or teal)
        txt(19,139,"Предел массы 195 т",14,muted)
        txt(365,139,"Запас   "..ton(s.m and 195000-s.m).." т",14,muted)
        tile(15,59,184,"ГРУЗ  /  Т",ton(s.c))
        tile(207,59,184,"ТОПЛИВО  /  Т",ton(s.f))
        tile(399,59,186,"ЦЕНТРОВКА  /  САХ",fmt(cg).." %",teal)
    elseif page==1 or page==2 then
        local load=page==1
        local amount=(pumping and s.f) or plan or (load and s.c or s.f)
        local why=reason(s)
        local photo=load and sidePic or front
        if photo then
            local w=load and 364 or 432
            gl.drawTexture(photo,(600-w)/2,279,w,145,{1,1,1,1})
        end
        tile(15,202,184,load and "ГРУЗ  /  Т" or (pumping and "НА БОРТУ  /  Т" or "ТОПЛИВО  /  Т"),ton(amount),teal)
        tile(207,202,184,"МАССА ПО ПЛАНУ  /  Т",ton(m),m and m>195000 and amber or ink)
        tile(399,202,186,pumping and "ПЛАН  /  % САХ" or "ЦЕНТРОВКА  /  САХ",fmt(cg).." %")
        if load then
            txt(18,176,md and "МД  /  Полезная нагрузка" or "ВД  /  Станция Cargo",15,ink,true)
            txt(305,176,"Без топлива   "..fmt(dry).." % САХ",15,muted)
            txt(18,153,"На борту   "..ton(s.c).." т",14,muted)
            txt(435,153,"Лимит   48 т",14,muted)
            rect(18,138,564,6,block);rect(18,138,564*clamp((amount or 0)/48000,0,1),6,teal)
        else
            btn(15,150,84,"Все",tank==0)
            for i=1,4 do
                local x=105+(i-1)*121
                local n=not pumping and draft and draft[i] or s.t[i]
                rect(x,134,116,60,tank==i and block or card)
                txt(x+9,175,"БАК  "..i,12,tank==i and teal or muted,true)
                txt(x+9,151,fmt(n,"%.0f").." кг",15,ink,true)
                rect(x,134,116,4,block);rect(x,134,116*clamp((n or 0)*4/capacity,0,1),4,teal)
            end
        end
        btn(15,89,80,load and "− 2 т" or "− 1 т")
        btn(100,89,80,"− 0,1")
        btn(185,89,80,"+ 0,1")
        btn(270,89,80,load and "+ 2 т" or "+ 1 т")
        btn(355,89,88,"Сброс")
        local tz=not load and (present("tanker") or pos>0)
        btn(448,89,137,pumping and "Стоп" or (tz and "Заправить" or "Применить"),pumping or (plan and not why and (not tz or pos==1)))
        local hint=load and "Шаг 100 кг или 2 т" or (tank==0 and "Все • регулировка делит топливо поровну" or "Выбран бак "..tank.."  •  шаг 100 кг или 1 т")
        status(message~="" and message or why or ((plan and "План  /  " or "")..hint),why or message:find("отмен") or message:find("Ошибка"))
    elseif page==3 then
        local density=num(rho)
        local da=density and density>0 and 44330*(1-(density/1.225)^(1/4.25588)) or nil
        local x,h,z=num(wx),num(heading),num(wz)
        local angle=x and z and h and math.rad(h)
        local head=angle and (z*math.cos(angle)-x*math.sin(angle))
        local cross=angle and (-x*math.cos(angle)-z*math.sin(angle))
        local gs=da and head and target>0 and math.max(0,target/3.6*math.sqrt(1.225/density)-head) or nil
        local acc=gs and gs*gs/(2*runway)
        tile(15,348,184,"ДО 195 т  /  Т",ton(s.m and 195000-s.m))
        tile(207,348,184,"ВЫС. ПО ПЛОТН.  /  М",fmt(da,"%.0f"))
        tile(399,348,186,"МАССА ВС  /  Т",ton(s.m))
        txt(17,307,"Ветер по оси ВС   "..fmt(head,"%+.1f").." м/с",14,ink,true)
        txt(307,307,"Боковой   "..fmt(cross,"%+.1f").." м/с",14,ink,true)
        txt(17,256,"Цель IAS   "..(target>0 and target or "—").." км/ч",14,teal,true)
        btn(218,244,84,"− 10");btn(310,244,84,"+ 10");btn(402,244,64,"+ 1")
        txt(17,204,"GS ≈ "..fmt(gs and gs*3.6,"%.0f").." км/ч     •     Ускорение на всю ВПП ≈ "..fmt(acc,"%.2f").." м/с²",13,muted)
        txt(17,160,"ВПП "..runway.." м",15,ink,true)
        txt(207,160,"Разбег   "..fmt(rollout,"%.0f").." м",14,ink,true)
        txt(401,160,"Ост.   "..fmt(runway-rollout,"%.0f").." м",14,runway<rollout and amber or ink,true)
        btn(15,95,95,"− 100 м");btn(117,95,95,"+ 100 м")
        btn(221,95,364,armed and "Идёт замер разбега" or "Начать замер разбега",not armed)
        status(message~="" and message or (lift and "Отрыв по прибору   "..fmt(lift*1.852,"%.0f").." км/ч" or "Задайте IAS сами • замер с остановки на оси ВПП"))
    elseif page==5 then
        local ready=num(park)==1
        txt(17,402,"Наземное обслуживание",20,ink,true)
        txt(470,403,ready and "СТОЯНКА" or "ОГРАНИЧЕНО",12,ready and teal or amber,true,false)
        for i,row in ipairs(services) do
            local key=row[1]
            local y=345-(i-1)*51
            local on=present(key)
            local lock=serviceLock(key)
            local label=on and row[3] or row[4]
            if key=="tanker" and on and pos<1 then label="Подъезжает" end
            if key=="tanker" and not on and pos>0 then label="Уезжает" end
            if key=="power" and on~=((num(rapLamp) or 0)>.5) then label="Переход" end
            if num(equipment[key])==nil then label="Нет данных" end
            rect(15,y-8,570,50,card)
            rect(15,y-8,4,50,on and teal or block)
            txt(30,y+11,row[2],15,ink,true)
            txt(250,y+11,label,14,on and teal or muted)
            rect(414,y,160,34,lock and bg or (on and block or teal))
            txt(494,y+11,on and row[6] or row[5],14,lock and muted or (on and ink or bg),true,true)
        end
        local note=serviceNotice>0 and message or ""
        if note=="" then
            if not ready then note="Остановитесь и включите стояночный тормоз"
            elseif num(quiet)~=1 then note="Для защиты дождитесь остановки двигателей"
            elseif present("tanker") then note=pos==1 and "Выберите «Топливо» и задайте массу" or "Дождитесь прибытия заправщика"
            elseif present("plugs") or present("covers") then note="Перед запуском снимите заглушки и чехлы"
            elseif not present("apa") then note="Для питания 27 В сначала вызовите АПА-5Д"
            else note="Перед рулением уберите оборудование" end
        end
        status(note,(serviceNotice>0 and message~="") or not ready or present("plugs") or present("covers"))
    else
        if num(aviRef)~=1 then
            txt(18,327,"AviTab",28,ink,true)
            txt(18,286,"Встроенная панель недоступна",17,muted)
            txt(18,248,"Проверьте плагин и AviTab.json",15,muted)
            txt(18,219,"Затем повторно нажмите вкладку AviTab.",14,muted)
            status(message)
        end
        btn(520,215,76,"Окно")
    end
end
