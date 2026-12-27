size = { 422, 424 }

-- initialize component property table
defineProperty("gear1def", globalPropertyf("sim/flightmodel/movingparts/gear1def"))
defineProperty("gear2def", globalPropertyf("sim/flightmodel/movingparts/gear2def"))
defineProperty("gear3def", globalPropertyf("sim/flightmodel/movingparts/gear3def"))
defineProperty("gear4def", globalPropertyf("sim/flightmodel/movingparts/gear4def"))
defineProperty("gear5def", globalPropertyf("sim/flightmodel/movingparts/gear5def"))




-- images
defineProperty("background", loadImage("sph51.png"))
defineProperty("background_lit", loadImage("sph51_LIT.png"))
defineProperty("red1", loadImage("lamp.png", 24, 24, 24, 42))
defineProperty("green1", loadImage("lamp.png", 0, 24, 24, 42))
defineProperty("red2", loadImage("lamp.png", 4, 66, 44, 22))

local testbutt=0

components = {

    -- background image
    texture { 
        position = { 0, 0, size[1], size[2] },
        image = function() return get(sasl.gl.isLitStage() and background_lit or background) end
    },
    
    --------------------- 1 gear up
    texture { 
        position = { 200, 220, 28, 44 },
        image = get(red1),
        visible = function()
           if get(gear1def) == 0 or testbutt == 1 then
           return true
           end
        end,
    },
    
    --------------------- 1 gear down
    texture { 
        position = { 200, 330, 28, 44 },
        image = get(green1),
        visible = function()
           if get(gear1def) == 1 or testbutt == 1 then
           return true
           end
        end,
    },
------------------------------------------------    
     --------------------- 4 gear down
    texture { 
        position = { 70, 170, 28, 44 },
        image = get(green1),
        visible = function()
           if get(gear4def) == 1 or testbutt == 1 then
           return true
           end
        end,
    },
    
         --------------------- 4 gear up
    texture { 
        position = { 145, 155, 44, 28 },
        image = get(red2),
        visible = function()
           if get(gear4def) == 0 or testbutt == 1 then
           return true
           end
        end,
    },
-------------------------------------------------------
     --------------------- 3 gear down
    texture { 
        position = { 70, 70, 28, 44 },
        image = get(green1),
        visible = function()
           if get(gear3def) == 1 or testbutt == 1 then
           return true
           end
        end,
    },
    
         --------------------- 3 gear up
    texture { 
        position = { 140, 60, 44, 28 },
        image = get(red2),
        visible = function()
           if get(gear3def) == 0 or testbutt == 1 then
           return true
           end
        end,
    },    
------------------------------------------------    
      --------------------- 5 gear down
    texture { 
        position = { 330, 170, 28, 44 },
        image = get(green1),
        visible = function()
           if get(gear5def) == 1 or testbutt == 1 then
           return true
           end
        end,
    },
    
         --------------------- 5 gear up
    texture { 
        position = { 245, 155, 44, 28 },
        image = get(red2),
        visible = function()
           if get(gear5def) == 0 or testbutt == 1 then
           return true
           end
        end,
    }, 
--------------------------------------------------
     --------------------- 2 gear down
    texture { 
        position = { 330, 70, 28, 44 },
        image = get(green1),
        visible = function()
           if get(gear2def) == 1 or testbutt == 1 then
           return true
           end
        end,
    },
    
         --------------------- 2 gear up
    texture { 
        position = { 245, 60, 44, 28 },
        image = get(red2),
        visible = function()
           if get(gear2def) == 0 or testbutt == 1 then
           return true
           end
        end,
    }, 

---------- test butt  
    clickable {
       position = { 290, 310, 50, 50 },
        
       cursor = { 
            x = 0, 
            y = 0, 
            width = 16, 
            height = 16, 
            shape = loadImage("clickable.png")
        },  
        
        onMouseDown = function ()
              if testbutt == 0
              then testbutt= 1
              end
            return true
        end;
        
        onMouseUp = function ()
             if testbutt == 1
              then testbutt= 0  
             end
            return true
        end;
        
    },    
            
}

