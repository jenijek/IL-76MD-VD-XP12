size = { 256, 256 }

-- define component property table.


defineProperty("rud0", globalPropertyf("sim/cockpit2/engine/actuators/throttle_ratio[0]"))
defineProperty("rud1", globalPropertyf("sim/cockpit2/engine/actuators/throttle_ratio[1]"))
defineProperty("rud2", globalPropertyf("sim/cockpit2/engine/actuators/throttle_ratio[2]"))
defineProperty("rud3", globalPropertyf("sim/cockpit2/engine/actuators/throttle_ratio[3]"))
defineProperty("n2_0", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[0]"))
defineProperty("n2_1", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[1]"))
defineProperty("n2_2", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[2]"))
defineProperty("n2_3", globalPropertyf("sim/flightmodel/engine/ENGN_N2_[3]"))


defineProperty("pv0_lit", globalPropertyf("adb/pv0_lit"))
defineProperty("rud0_lit", globalPropertyf("adb/rud0_lit"))
defineProperty("rudpv0_lit", globalPropertyf("adb/rudpv0_lit"))
defineProperty("pv1_lit", globalPropertyf("adb/pv1_lit"))
defineProperty("rud1_lit", globalPropertyf("adb/rud1_lit"))
defineProperty("rudpv1_lit", globalPropertyf("adb/rudpv1_lit"))
-- ИСПРАВЛЕНО (08.07.2026): sim/cockpit2/controls/flap_ratio устарел в
-- X-Plane 12 (WARN "has been replaced" в логе). Официальная замена
-- указана в самом описании датарефа X-Plane: flap_handle_request_ratio.
-- Используется в строке ниже (проверка "закрылки не убраны") - логика
-- не меняется, только источник данных.
defineProperty("flap", globalPropertyf("sim/cockpit2/controls/flap_handle_request_ratio"))
defineProperty("flap_lit", globalPropertyf("adb/flap_lit"))
defineProperty("sk0", globalPropertyf("sim/cockpit2/engine/actuators/mixture_ratio[0]"))
defineProperty("sk0_lit", globalPropertyf("adb/sk0_lit"))
defineProperty("sk1", globalPropertyf("sim/cockpit2/engine/actuators/mixture_ratio[1]"))
defineProperty("sk1_lit", globalPropertyf("adb/sk1_lit"))
defineProperty("sk2", globalPropertyf("sim/cockpit2/engine/actuators/mixture_ratio[2]"))
defineProperty("sk2_lit", globalPropertyf("adb/sk2_lit"))
defineProperty("sk3", globalPropertyf("sim/cockpit2/engine/actuators/mixture_ratio[3]"))
defineProperty("sk3_lit", globalPropertyf("adb/sk3_lit"))
defineProperty("rudpv2_lit", globalPropertyf("adb/rudpv2_lit"))
defineProperty("rudpv3_lit", globalPropertyf("adb/rudpv3_lit"))
defineProperty("pv2_lit", globalPropertyf("adb/pv2_lit"))
defineProperty("rud2_lit", globalPropertyf("adb/rud2_lit"))
defineProperty("pv3_lit", globalPropertyf("adb/pv3_lit"))
defineProperty("rud3_lit", globalPropertyf("adb/rud3_lit"))
defineProperty("akb1", globalPropertyf("pnv/button/akb1"))
















function update()
if  get(flap) > 0.05   then
       set(flap_lit,1)
    else 
       set(flap_lit,0)
	   end	   
if  get(sk0) > 0.1 or get(akb1) ==0  then
       set(sk0_lit,0)
    else 
       set(sk0_lit,1)
	   end	   	   
if  get(sk3) > 0.1 or get(akb1) ==0  then
       set(sk3_lit,0)
    else 
       set(sk3_lit,1)
	   end	   	   
if  get(sk2) > 0.1 or get(akb1) ==0 then
       set(sk2_lit,0)
    else 
       set(sk2_lit,1)
	   end	   	   
if  get(sk1) > 0.1 or get(akb1) ==0 then
       set(sk1_lit,0)
    else 
       set(sk1_lit,1)
	   end	   	   
  

--перепуск воздуха открыт на 1м
if  get(n2_0) < 14  or get(n2_0)   > 80.10 or get(akb1) ==0 then
       set(rudpv0_lit,0)
    else 
       set(rudpv0_lit,1)
	   end
--перепуск воздуха открыт на 2м
if  get(n2_1) < 14  or get(n2_1)   > 78.50 or get(akb1) ==0 then
       set(rudpv1_lit,0)
    else 
       set(rudpv1_lit,1)
	   end   
--перепуск воздуха открыт на 3м
if  get(n2_2) < 14  or get(n2_2)   > 79.50 or get(akb1) ==0 then
       set(rudpv2_lit,0)
    else 
       set(rudpv2_lit,1)
	   end
--перепуск воздуха открыт на 4м
if  get(n2_3) < 14  or get(n2_3)   > 80.50 or get(akb1) ==0 then
       set(rudpv3_lit,0)
    else 
       set(rudpv3_lit,1)
	   end
--вна на -35 на 1м  
if  get(n2_0) > 74.50 or get(akb1) ==0 then
       set(rud0_lit,0)
    else 
       set(rud0_lit,1)
	   end 
--вна на -35 на 2м	   
if  get(n2_1) > 73.50 or get(akb1) ==0 then
       set(rud1_lit,0)
    else 
       set(rud1_lit,1)
	   end
--вна на -35 на 3м
if  get(n2_2) > 75.90 or get(akb1) ==0 then
       set(rud2_lit,0)
    else
       set(rud2_lit,1)
	   end
--вна на -35 на 4м
if  get(n2_3) > 74.90 or get(akb1) ==0 then
       set(rud3_lit,0)
    else 
       set(rud3_lit,1)
	   end 
--вна на -5 на 1м
if  get(n2_0) > 91.50 or get(akb1) ==0 then
       set(pv0_lit,0)
    else 
       set(pv0_lit,1)
	   end
--вна на -5 на 2м	   
if  get(n2_1) > 90.50 or get(akb1) ==0 then
       set(pv1_lit,0)
    else 
       set(pv1_lit,1)
	   end
--вна на -5 на 3м   
if  get(n2_2) > 89.50 or get(akb1) ==0 then
       set(pv2_lit,0)
    else 
       set(pv2_lit,1)
	   end
--вна на -5 на 4м	   
if  get(n2_3) > 90.10 or get(akb1) ==0 then
       set(pv3_lit,0)
    else 
       set(pv3_lit,1)
	   end



	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
	   
end