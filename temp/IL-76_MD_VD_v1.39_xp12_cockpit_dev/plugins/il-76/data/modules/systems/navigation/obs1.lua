size = {170, 70}

-- define property table
defineProperty("obs", globalPropertyf("sim/cockpit2/radios/actuators/nav1_obs_deg_mag_pilot"))  -- set the course

-- images table
defineProperty("digitsImage", loadImage("white_digit_strip.png", 3, 60, 10, 196)) 
defineProperty("glass_img", loadImage("gmk_panel.png", 0, 0, 68, 32)) 
local rotary_sound = loadSample('sounds/rot_click.wav')

components = {

    
    -----------------
    -- images --
    -----------------

	-- glass
	texture {
		position = {-1, 10, 97, 70},
		image = get(glass_img)
	},

    -- Draw the selected NAV1 course over the glass in the panel aperture.
    digitstape {
        pixelAtlas = true,
        position = {15, 20, 60, 40},
        image = digitsImage,
        digits = 3,
        showLeadingZeros = true,
        value = function()
            return math.floor((get(obs) or 0) + 0.5) % 360
        end,
    },

    ---------------------
    -- click zones --
    ---------------------
    
    -- rotary for curse set
    rotary {
        -- image = rotaryImage;
        value = obs;
        step = 1;
        position = { 110, 0, 55, 70 };
        adjuster = function(v)
            playSample(rotary_sound, false)
			v = math.floor(v + 0.5)
			if v > 359 then v = v - 360
			elseif v < 0 then v = v + 360 end
			return v
        end;
    };
	
--[[
	-- position gauge
	rectangle {
		position = {0, 0, size[1], size[2]},
	}, 
--]]
	
}
