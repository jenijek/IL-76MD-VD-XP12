size = { 86, 86 }

-- background image
defineProperty("background", loadImage('dme-bg.png'))
defineProperty("background_lit", loadImage("dme-bg_LIT.png"))

-- distance to dme
defineProperty("distance", globalPropertyf("sim/cockpit2/radios/indicators/nav1_dme_distance_nm"))

-- has dme or not
defineProperty("hasDistance", globalPropertyi("sim/cockpit/radios/nav1_has_dme"))

-- digits images
defineProperty("digitsImage", loadImage("white-digits.png", 3, 60, 10, 196))

-- components
components = {

    -- background image
    texture { 
        position = { 0, 0, size[1], size[2] },
        image = function() return get(sasl.gl.isLitStage() and background_lit or background) end
    },

    -- DME digits
    digitstape { 
        position = { 18, 35, 50, 16 };
        image = digitsImage;
        digits = 4;
        fractional = 1;

        value = function()
            return (get(distance) or 0) * 1.852;
        end;

        visible = function()
            return get(hasDistance) == 1 and (get(distance) or 0) > 0;
        end;
    },
}

