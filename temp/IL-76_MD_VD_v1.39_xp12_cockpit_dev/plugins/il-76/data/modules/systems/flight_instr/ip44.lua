size = { 352, 385 }

-- initialize component property table
defineProperty("wing1l_fla1def", globalPropertyf("sim/flightmodel/controls/wing1l_fla1def"))
defineProperty("wing1r_fla1def", globalPropertyf("sim/flightmodel/controls/wing1r_fla1def"))
defineProperty("slatrat", globalPropertyf("sim/flightmodel/controls/slatrat"))



-- images
defineProperty("background", loadImage("ip44.png"))
defineProperty("left_s", loadImage("strelka.png", 0, 0, 22, 14))
defineProperty("right_s", loadImage("strelka.png", 23, 0, 22, 14))


components = {

    -- background image
    texture { 
        position = { 0, 0, size[1], size[2] },
        image = get(background)
    },
    
    --------------------- 2 left flap
       free_texture {
        image = get(left_s),         
        position_x = 40,
        ---- nul=275 43g=130
        position_y = function()
            return (get(wing1l_fla1def) or 0) *-3.372 +275
          end,  
        width = 20,
        height = 15,
       },
  -------------------------- 1 right flap
       free_texture {
        image = get(right_s),         
        position_x = 150,
        position_y =function()
           return (get(wing1r_fla1def) or 0) *-3.372 +275
         end,  
        width = 20,
        height = 15,
      }, 
      
  -------------------------- 1 left slat
       free_texture {
        image = get(left_s),         
        position_x = 185,
        position_y =function()
           return (get(slatrat) or 0) *-145 +275
         end,  
        width = 20,
        height = 15,
      },       

  -------------------------- 2 right slat
       free_texture {
        image = get(right_s),         
        position_x = 290,
        position_y =function()
           return (get(slatrat) or 0) *-145 +275
         end,  
        width = 20,
        height = 15,
      },     
      
}

