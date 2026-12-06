size = { 256, 256 }

-- initialize component property table
defineProperty("vvi_fpm", globalPropertyf("sim/cockpit2/gauges/indicators/vvi_fpm_pilot"))

-- background image
defineProperty("background", loadImage("var75k.png", size[1], size[2]))

-- meters needle image
defineProperty("needleImage", loadImage("needle.tga"))

components = {

    -- background image
    texture { 
        position = { 0, 0, size[1], size[2] },
        image = get(background)
    },

    -- vvi needle
    needle {
        position = { 30, 30, size[1]-60, size[2]-60 },
        image = get(needleImage),
        angle = function() 
            local v = (get(vvi_fpm) or 0) * 0.00508
            if 75 < v then
                v = 75
            elseif -75 > v then
                v = -75
            end
            return v * 2.4 - 90
        end
    },
}

