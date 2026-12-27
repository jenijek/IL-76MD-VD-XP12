-- IL-76 four local fans. Settings approximate, for X-Plane only.
local dt=globalPropertyf("sim/operation/misc/frame_rate_period")
local paused=globalPropertyi("sim/time/paused")
local bus={globalPropertyfae("sim/cockpit2/electrical/bus_volts",1),
           globalPropertyfae("sim/cockpit2/electrical/bus_volts",2)}
local fans={}
for j,b in ipairs({1,2,2,1}) do
    local prefix="il76/cabin/fan_"..j.."/"
    local fan={power=bus[b],on=createGlobalPropertyi(prefix.."switch",0),
        angle=createGlobalPropertyf(prefix.."angle",0),rpm=createGlobalPropertyf(prefix.."rpm",0),
        speed=0,phase=0,live=false}
    fans[j]=fan
    local command=sasl.createCommand(prefix.."toggle","IL-76: toggle cabin fan "..j)
    sasl.registerCommandHandler(command,0,function(phase)
        if phase==SASL_COMMAND_BEGIN then set(fan.on,get(fan.on)==1 and 0 or 1) end
        return 0
    end)
end
function update()
    if get(paused)==1 then return end
    local seconds=math.min(.25,math.max(0,get(dt) or 0))
    for _,fan in ipairs(fans) do
        local voltage=get(fan.power) or 0
        fan.live=get(fan.on)==1 and voltage>=(fan.live and 18 or 21)
        local goal=fan.live and math.min(810,780*voltage/27) or 0
        local before=fan.speed
        if goal>before then fan.speed=math.min(goal,before+390*seconds)
        else fan.speed=math.max(goal,before-195*seconds) end
        fan.phase=(fan.phase+3*(before+fan.speed)*seconds)%360
        set(fan.angle,fan.phase)
        set(fan.rpm,fan.speed)
    end
end
