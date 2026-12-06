-- this is DME gauge with simple logic of power
size = {120, 120}

-- define properties
defineProperty("distance", globalPropertyf("sim/cockpit/radios/nav2_dme_dist_m"))  -- distance in NM
defineProperty("dme_power_sw", globalPropertyf("pnv/button/pso")) -- power switcher for DME
defineProperty("dme_mode_sw", globalPropertyf("adb/button/ri")) -- mode switcher for DME, 0 = km, 1 = miles
defineProperty("DC_27_volt", globalPropertyf("pnv/button/akb1")) -- 27 volt
defineProperty("AC_36_volt", globalPropertyf("pnv/button/avc1")) -- 36 volt
defineProperty("AC_115_volt", globalPropertyf("pnv/button/avc1")) -- 115 volt



-- images
--defineProperty("digitsImage", loadImage("white_digit_strip.png", 0, 0, 16, 196)) 
defineProperty("digitsImage", loadImage("red_digit_strip.png", 6, 0, 20, 392))

defineProperty("mile_img", loadImage("lamps2.png", 0, 98, 38, 15))
defineProperty("km_img", loadImage("lamps2.png", 0, 113, 38, 15))

-- initial switchers values

defineProperty("frame_time", globalPropertyf("sim/operation/misc/frame_rate_period")) -- time for frames

local time_counter = 0
local not_loaded = true


local dist_km = 0
local dist_m = 0
local power = 0
local mode = 0
function update()
	

	power = get(DC_27_volt) == 1
	mode = 1 - (get(dme_mode_sw) or 0)
	
	local dist = (get(distance) or 0)
	dist_km = dist * (0.852 * mode + 1)
	if dist_km > 999.9 then dist_km = 999.9 end

	--print(mode, get(dme_mode_sw))
end





components = {

    -- distance digits
    digitstape {
        position = { 15, 60, 90, 25},
        image = digitsImage,
        digits = 4,
        showLeadingZeros = false,
		allowNonRound = true,
		fractional = 1,
		showSign = false,
        value = function()
           return dist_km
        end,
		visible = function()
			return power
		end,		
		
    };
	
	-- mile lamp
	textureLit {
		position = {21, 27, 38, 15},
		image = get(mile_img),
		visible = function()
			return power and mode == 0
		end
	
	},
	
	-- km lamp
	textureLit {
		position = {21, 11, 38, 15},
		image = get(km_img),
		visible = function()
			return power and mode == 1
		end
	
	},
		

	
--[[
	rectangle {
			position = {0,0,120,120},
			color = {1,0,0,1},
	}, 
--]]

}

