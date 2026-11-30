size = {245, 110}

-- define property table
defineProperty("frequency", globalPropertyf("sim/cockpit2/radios/actuators/com2_frequency_hz"))  -- set the frequency

defineProperty("DC_27_volt", globalPropertyf("pnv/button/akb1")) -- 27 volt
defineProperty("AC_36_volt", globalPropertyf("pnv/button/avc1")) -- 36 volt
defineProperty("AC_115_volt", globalPropertyf("pnv/button/avc1")) -- 115 volt
defineProperty("ri65", globalPropertyf("pnv/ri65"))
defineProperty("com_cc", globalPropertyf("pnv/button/akb1")) -- cc

dr_f("needed_speed", "il76/autopilot/needed_speed") -- необходимая скорость для автомата тяги

--defineProperty("digitsImage", loadImage("white_digit_strip.png", 3, 0, 10, 196)) 
defineProperty("digitsImage", loadImage("green_digit_strip.png", 6, 0, 20, 392))
local rotary_sound = loadSample('Custom Sounds/rot_click.wav')
local ri65_sound = loadSample('Custom Sounds/device_RI-65_is_without_fail.wav')



-- variables for separate manipulations
local freq_100 = 0  -- digits before period
local freq_10 = 0  -- digits after period

local freq_10_show = 0
local power = false

function update()
   local freq = get(frequency)
	power = get(DC_27_volt)  == 1 
   -- calculate separate digits
   freq_100 = math.floor(freq / 100)  -- cut off last two digits
   freq_10 = freq - freq_100 * 100  -- cut off first digits 
   
   local freq_last = freq_10 - math.floor(freq_10 / 10) * 10 

   if freq_last == 2 or freq_last == 5 or freq_last == 7
      then freq_last = 5
      else freq_last = 0
   end

   freq_10_show = freq_10 * 10 + freq_last

   if power then set(com_cc, 1) else set(com_cc, 0) end
   
   
   if get(ri65) == 1 then
		playSample(ri65_sound, 0)
	end

end


-- device consist of several components

components = {

    
    -----------------
    -- images --
    -----------------

    -- hundreds digits
    digitstapeLit {
        position = { 85, 70, 40, 25},
        image = digitsImage,
        digits = 3,
        showLeadingZeros = false,
        value = function()
           return freq_100 
        end,
		visible = function()
			return power
		end
    }; 
   
    -- decimals digits
    digitstapeLit {
        position = { 140, 70, 40, 25},
        image = digitsImage,
        digits = 3,
        showLeadingZeros = true,
        value = function()
           return freq_10_show 
        end,
		visible = function()
			return power
		end
    }; 
 
--[[
    -- left knob
    needle {
        position = { 17, 49, 43, 43 },
        image = get(small_knob),    
        angle = function()
           return (freq_100 - 118) * 40
        end,
    
    },
 
    -- right knob
    needle {
        position = { 139, 49, 43, 43 },
        image = get(small_knob),    
        angle = function()
           return freq_10 * 36 / 5
        end,
    
    },

--]]
    ---------------------
    -- click zones --
    ---------------------
    
    -- click zones for left knob
    clickable {
       position = {  3, 0, 30, 45 },
        
       cursor = { 
            x = 16, 
            y = 32,  
            width = 16, 
            height = 16, 
            shape = loadImage("rotateleft2.png")
        },  
        
        onMouseClick = function(x, y, button) 
            playSample(rotary_sound, 0)
			-- calculate new frequency
            freq_100 = freq_100 - 1
            if freq_100 < 118 then freq_100 = 136 end
            
            local fr = freq_100 * 100 + freq_10
            set(frequency, fr)
            
            return true
        end
    },
    
    clickable {
       position = {  33, 0, 30, 45 },
        
       cursor = { 
            x = 16, 
            y = 32, 
            width = 16, 
            height = 16, 
            shape = loadImage("rotateright2.png")
        },  
        
        onMouseClick = function(x, y, button) 
            playSample(rotary_sound, 0)
			-- calculate new frequency
            freq_100 = freq_100 + 1
            if freq_100 > 136 then freq_100 = 118 end
            
            local fr = freq_100 * 100 + freq_10
            set(frequency, fr)
            
            return true
        end
    },    

    
    -- ТУТ КОСТЫЛЬ. Это меняет заданную скорость. Не спрашивайте. Но оно ведь над УС, так что...

    -- click zones for right knob
    clickable {
       position = {  178, 0, 30, 45 },
        
       cursor = { 
            x = 16, 
            y = 32,  
            width = 16, 
            height = 16, 
            shape = loadImage("rotateleft2.png")
        },  
        
        onMouseClick = function(x, y, button) 
            playSample(rotary_sound, 0)
            set(needed_speed, get(needed_speed) - 1)
            
            return true
        end
    },
    
    clickable {
       position = { 208, 0, 30, 45 },
        
       cursor = { 
            x = 16, 
            y = 32, 
            width = 16, 
            height = 16, 
            shape = loadImage("rotateright2.png")
        },  
        
        onMouseClick = function(x, y, button) 
            playSample(rotary_sound, 0)
            set(needed_speed, get(needed_speed) + 1)
            
            return true
        end
    },  
	
--[[	
	rectangle {
		position = {0, 0, size[1], size[2]},
		color = {1,0,0,1},
	
	},  --]]

}

