size = {1600,264} --size = {132,800}

--load datarefs


local replay_mode = globalProperty ("sim/operation/prefs/replay_mode")
local transponder_mode = globalProperty("sim/cockpit2/radios/actuators/transponder_mode")
local transponder_mode2 = globalProperty("sim/cockpit/radios/transponder_mode")
local transponder_code = globalProperty("sim/cockpit2/radios/actuators/transponder_code")
local bus_volts = globalProperty("sim/cockpit2/electrical/bus_volts")
local transponder_light = globalProperty("sim/cockpit/radios/transponder_light")
local instrument_brightness = globalProperty("sim/cockpit/electrical/instrument_brightness")
local rel_xpndr = globalProperty("sim/operation/failures/rel_xpndr")
local transponder_id = globalProperty("sim/cockpit2/radios/indicators/transponder_id")
local on_ground = globalProperty("sim/flightmodel2/gear/on_ground")
local temperature_ambient_c = globalProperty("sim/weather/temperature_ambient_c")
local cabin_altitude_ft = globalProperty("sim/cockpit2/pressurization/indicators/cabin_altitude_ft")
local barometer_current_inhg = globalProperty("sim/weather/barometer_current_inhg")
local altitude_ft_pilot = globalProperty("sim/cockpit2/gauges/indicators/altitude_ft_pilot")
local total_running_time_sec = globalProperty("sim/time/total_running_time_sec")
local is_in_replay = globalProperty("sim/time/is_in_replay")
local cockpit_light_level_r = globalProperty("sim/graphics/misc/cockpit_light_level_r")
local cockpit_light_level_g = globalProperty("sim/graphics/misc/cockpit_light_level_g")
local cockpit_light_level_b = globalProperty("sim/graphics/misc/cockpit_light_level_b")

-- YOUR DATAREFS HERE!!!!!
local weight_on_wheel = globalProperty("YOURWOWSENSORHERE")  -- YOUR WOW SENSOR OF CHOICE
local bus_v = globalProperty("YOURBUSVOLTAGEHERE",0) -- YOUR BUS VOLTAGE
local pressure_alt = globalProperty("YOURPRESSUREALT") -- PRESSURE ALT SOURCE OF CHOICE

-- create datarefs for standalone version
local time_delta = createGlobalPropertyd("pom/standalone/GTX330/time_delta",0) --time between sim updates
local cockpit_light_level_total = createGlobalPropertyf("pom/standalone/GTX330/cockpit_light_level_total",0)
local light_att = createGlobalPropertyf("pom/standalone/GTX330/light_att",0)
local transponder_has_power = createGlobalPropertyi("pom/standalone/GTX330/transponder_has_power",0)
local panel_changed = createGlobalPropertyi("pom/standalone/GTX330/panel_changed",0)
local gtx330_kill = createGlobalPropertyi("pom/standalone/GTX330/gtx330_kill",0)


-- create datarefs
local gnd_delay_time = createGlobalPropertyi("pom/standalone/GTX330/gnd_delay_time",24) --24 TODO
local is_screen_dark = createGlobalPropertyi("pom/standalone/GTX330/is_screen_dark",0)
local brightness = createGlobalPropertyi("pom/standalone/GTX330/brightness",0)
local boot_sequence = createGlobalPropertyi("pom/standalone/GTX330/boot_sequence",0) -- 0 off, 1 screen dark but booting, 2 boot screen, 3 on
local displayed_code = createGlobalPropertys("pom/standalone/GTX330/displayed_code","")
local transponder_code_backup = createGlobalPropertyi("pom/standalone/GTX330/transponder_code_backup",0)
local selected_func = createGlobalPropertyi("pom/standalone/GTX330/selected_func",1) --1none,2FlID,3PressAlt,4FlTi,5AltMo,6Oat,7CoUp,8CoDn

local is_alt_monitor_on = createGlobalPropertyi("pom/standalone/GTX330/is_alt_monitor_on",0)
local is_vfr_on = createGlobalPropertyi("pom/standalone/GTX330/is_vfr_on",0)
local vfr_code_backup = createGlobalPropertyi("pom/standalone/GTX330/vfr_code_backup",0)

--code entry datarefs
local code_entry_mode = createGlobalPropertyi("pom/standalone/GTX330/code_entry_mode",0) -- 0 just showing active code, 1 code is being entered
local code_thats_being_entered = createGlobalPropertyi("pom/standalone/GTX330/code_thats_being_entered",0)
local code_cursor_pos = createGlobalPropertyi("pom/standalone/GTX330/code_cursor_pos",0) -- position of the cursor for code entry, 0 = code is not being entered, 5 code is entered but still can be reverted 
--count down timer time entry datarefs
local cd_timer_entry_mode = createGlobalPropertyi("pom/standalone/GTX330/cd_timer_entry_mode",0) -- 0 off,1entering,2entered,
local cd_timer_time_entered = createGlobalPropertyi("pom/standalone/GTX330/cd_timer_time_entered",0)
local cd_timer_cursor_pos = createGlobalPropertyi("pom/standalone/GTX330/cd_timer_cursor_pos",0)
--timers
local flt_timer_mode = createGlobalPropertyi("pom/standalone/GTX330/flt_timer_mode",3) -- 1 MAN 2 CLEAR 3 ACCUM 
local flt_timer = createGlobalPropertyd("pom/standalone/GTX330/flt_timer",0)
local flt_timer_on = createGlobalPropertyi("pom/standalone/GTX330/flt_timer_on",0)
local down_timer = createGlobalPropertyd("pom/standalone/GTX330/down_timer",0)
local down_timer_on = createGlobalPropertyi("pom/standalone/GTX330/down_timer_on",0)
local up_timer = createGlobalPropertyd("pom/standalone/GTX330/up_timer",0)
local up_timer_on = createGlobalPropertyi("pom/standalone/GTX330/up_timer_on",0)
--settings
local vs_rate = createGlobalPropertyi("pom/standalone/GTX330/vs_rate",300) --100-9999
local alt_alert_dev = createGlobalPropertyi("pom/standalone/GTX330/alt_alert_dev",200) --
local press_alt_unit = createGlobalPropertyi("pom/standalone/GTX330/press_alt_unit",1) -- 1 FL, 2 ft, 3 m
local temperature_unit = createGlobalPropertyi("pom/standalone/GTX330/temperature_unit",1) -- 1 C, 2 F
local vfr_code = createGlobalPropertyi("pom/standalone/GTX330/vfr_code",7000)
--functions
local alt_monitor_on = createGlobalPropertyi("pom/standalone/GTX330/alt_monitor_on",0)
local alt_monitor_val = createGlobalPropertyi("pom/standalone/GTX330/alt_monitor_val",0)

--load commands
local transponder_ident = sasl.findCommand("sim/transponder/transponder_ident")

--create commands
--round
local onbutton = sasl.createCommand("pom/standalone/GTX330/onbutton", 'GTX 330 "ON" button')
local stbybutton = sasl.createCommand("pom/standalone/GTX330/stbybutton", 'GTX 330 "STBY" button')
local offbutton = sasl.createCommand("pom/standalone/GTX330/offbutton", 'GTX 330 "OFF" button')
local altbutton = sasl.createCommand("pom/standalone/GTX330/altbutton", 'GTX 330 "ALT" button')
--square
local identbutton = sasl.createCommand("pom/standalone/GTX330/identbutton", 'GTX 330 "IDENT" button')
local vfrbutton = sasl.createCommand("pom/standalone/GTX330/vfrbutton", 'GTX 330 "VFR" button')
local funcbutton = sasl.createCommand("pom/standalone/GTX330/funcbutton", 'GTX 330 "FUNC" button')
local startbutton = sasl.createCommand("pom/standalone/GTX330/startbutton", 'GTX 330 "START/STOP" button')
local crsrbutton = sasl.createCommand("pom/standalone/GTX330/crsrbutton", 'GTX 330 "CRSR" button')
local clrbutton = sasl.createCommand("pom/standalone/GTX330/clrbutton", 'GTX 330 "CLR" button')
--num
local zerobutton = sasl.createCommand("pom/standalone/GTX330/zerobutton", 'GTX 330 "0" button')
local onebutton = sasl.createCommand("pom/standalone/GTX330/onebutton", 'GTX 330 "1" button')
local twobutton = sasl.createCommand("pom/standalone/GTX330/twobutton", 'GTX 330 "2" button')
local threebutton = sasl.createCommand("pom/standalone/GTX330/threebutton", 'GTX 330 "3" button')
local fourbutton = sasl.createCommand("pom/standalone/GTX330/fourbutton", 'GTX 330 "4" button')
local fivebutton = sasl.createCommand("pom/standalone/GTX330/fivebutton", 'GTX 330 "5" button')
local sixbutton = sasl.createCommand("pom/standalone/GTX330/sixbutton", 'GTX 330 "6" button')
local sevenbutton = sasl.createCommand("pom/standalone/GTX330/sevenbutton", 'GTX 330 "7" button')
local eightbutton = sasl.createCommand("pom/standalone/GTX330/eightbutton", 'GTX 330 "8" button')
local ninebutton = sasl.createCommand("pom/standalone/GTX330/ninebutton", 'GTX 330 "9" button')


--BS
local vs = 0
local wow_old = get(weight_on_wheel)
local old_pressure_alt = 0
local alt_in = 0
local temp_in = 0

local mode_preselect = 0
local is_offbutton_pressed = 0
local code_numbers = {0,0,0,0}
local hr = "00"
local mins = "00"
local sec = "00"
local timersec = 0
local previous_on_ground = 3
local flight_timer_paused = 1
local count_up_timer_paused = 1
local is_plane_really_on_ground = 0
local flight_time_var = 0
local isa_temp = 0
local reg = 0

--Colours
local clYellow={0.753,0.824,0.302,1}
local clGrey={0.204,0.22,0.224,1}
local clBlack={0,0,0,1}
local clBg ={0,0,0,0}
local clLetters = {0,0,0,0}

--annaunciators
local mode_ann = {"","STBY","ON","GND","","GND","ALT"}
local ident_ann = ""
local func_name_array = {"","FLIGHT ID","PRESSURE ALT","FLIGHT TIME","ALT MONITOR","","COUNT UP",""}
local draw_timer = ""
local bottom_func_y = 24
--oat
local rounded_oat = 0
local oat_f = 0
local rounded_oat_f = 0
local oat_ann = "" 
local oat_ann_unit = {"C","F"}
local oat_ann_value = ""
local dalt_ann = ""
local dalt_ann_unit = "ft"
local dalt_ann_value = ""
local rounded_dalt = 0
local dalt = 0
--press alt
local rounded_press_alt = 0
local press_alt_x = {1464,1424,1424}
local press_unit_x = {1240,1472,1472}
local press_alt_ann_value = "___"
local press_alt_ann_unit = {"$","Á","Ó"}
local press_alt_arrow = ""
local rounded_fl = 0
local not_rounded_fl = 0
local press_alt_ann_value_m = ""
local rounded_press_alt_m =0
--alt monitor
 above_or_below_ann = ""
 alt_diff_rounded = 0
 alt_monitor_set_alt = 0
 alt_diff = 0
 alt_diff_draw = ""
 alt_blinking = 0

--ann pos
local func_namex = 1300
local func_namey = 160

-- Font sizes
local fontsize_smol = 64
local fontsize_big = 96
local fontsize_code = 216
local fontsize_bold = 56

-- Font Pos
local font_codex = 920

-- CD timer
cd_timer_numbers = {0,0,0,0,0,0}
cd_entry = 0

--flight timer


timerx = 1536

--load fonts
font_big = sasl.gl.loadFont("fonts/gtx330-big.ttf")
font_smol = sasl.gl.loadFont("fonts/gtx330-smol.ttf")
font_code = sasl.gl.loadFont("fonts/gtx330-code.ttf")
font_bold = sasl.gl.loadFont("fonts/gtx330-bold.ttf")

-- things to draw
local r = ""

--timers
boot_timer = 0
off_timer = 0
counter = 0
onwheeltime = 0
offwheeltime = 0
alt_monitor_blink = 0
cd_blinking = 0
code_timer = 0
--
cur_t = 0
old_t = 0

time1 = 1
time2 = 6
offtime = 1
---------------------------
--------------------------
function set_the_transponder_code()
	sasl.startTimer(backup_code_timer)
	set(transponder_code,code_numbers[1]*1000+code_numbers[2]*100+code_numbers[3]*10+code_numbers[4])
end


function update()
	Delta()
	if get(panel_changed) == 1 then
		if get(gtx330_kill) == 0 then
			register()
		else
			unregister()
		end
	end
if get(gtx330_kill) ~= 1 then
	Alt_input()
	Lightsensor()
	Bootsequence(get(boot_sequence))
	Poweroff()
end
end

function Delta()

	cur_t = get(total_running_time_sec)
	if old_r == 1 and get(is_in_replay) == 0 then
	else
		set(time_delta,math.abs(cur_t-old_t))
	end
	old_r = get(is_in_replay)
	old_t = cur_t
end

function LightAtt()
	set(cockpit_light_level_total,(get(cockpit_light_level_r)+get(cockpit_light_level_g)+get(cockpit_light_level_b))/3)
	set(light_att, get(cockpit_light_level_total)+(1-get(cockpit_light_level_total))*0.4+0.1)
	clamp(light_att,0,1)
end

function Boot(mode)
	if get(boot_sequence) == 3 then
		set(transponder_mode,mode)
		if get(weight_on_wheel) == 0 and get(transponder_mode) == 5 then
			set(transponder_mode,6)
		end	
		
	elseif get(transponder_has_power) == 1 and get(bus_v) > 11 and get(boot_sequence) == 0 then	
		set(boot_sequence,1)
		boot_timer = 0
		mode_preselect = mode
	end
end

function Bootsequence(sequence)
	if sequence == 3 then
		if get(transponder_light) == 1 and get(transponder_id) == 0 and get(transponder_mode) ~= 1 then
			r = "®"
		else
			r = ""
		end
		if get(weight_on_wheel) == 1 then
			offwheeltime = 0
			onwheeltime = onwheeltime + get(time_delta)
		else
			onwheeltime = 0
			offwheeltime = onwheeltime + get(time_delta)
		end
		
		Vertical_speed()
		Modes(get(transponder_mode))
		Function(get(selected_func))
		Codeendtrymode()
		
	elseif sequence == 2 then
		boot_timer = boot_timer+get(time_delta)
		if boot_timer > time2 + time1 then
			set(boot_sequence,3)
			set(transponder_mode,mode_preselect)
			counter = 100
			set(flt_timer,0)
			set(up_timer,0)
			set(down_timer,get(cd_timer_time_entered))
			set(selected_func,3)
			set(vfr_code_backup,get(transponder_code))
		end
	elseif sequence == 1 then
		boot_timer = boot_timer+get(time_delta)
		if boot_timer > time1 then
			set(boot_sequence,2)
		end
	end
end

function Modes(mode)
	if mode == 6 then
		if onwheeltime > get(gnd_delay_time) then
			set(transponder_mode,5)
		end
	elseif mode == 5 or mode == 3 then
		if vs > get(vs_rate) and get(weight_on_wheel)== 0 then
			set(transponder_mode,6)
		end
	end
	if mode > 1 and get(transponder_id) == 1 then
		ident_ann = "IDENT"
	else
		ident_ann = ""
	end

end

function Lightsensor()
	if get(instrument_brightness) < 0.72 then
		clBg = clGrey
		clLetters = clYellow
		clGrey[4] = get(instrument_brightness)*0.7
		clYellow[4] = get(instrument_brightness)
	elseif get(instrument_brightness) > 0.74 then
		clBg = clYellow
		clLetters = clGrey
		clGrey[4] = 1
		clYellow[4] = 1
	end
end
function Poweroff()
	if off_timer > offtime or get(bus_v) < 11 or get(transponder_has_power) == 0 then
		set(boot_sequence,0)
		set(transponder_mode,0)
		set(flt_timer_on,0)
		set(up_timer_on,0)
		set(down_timer_on,0)
		set(alt_monitor_on,0)
		ident_ann = ""
		set(code_entry_mode,0)
		code_timer = 5
	end
end
function Function(index)
	
	if index == 3 then -- PRESSURE ALT
		counter = counter + get(time_delta)
		if counter > 0.1 then
			counter = 0
			Pressure_alt(get(press_alt_unit))
		end
	elseif index == 4 then
		hr = string.format("%02.f", math.floor(get(flt_timer)/3600))
		mins = string.format("%02.f", math.floor(get(flt_timer)/60 - (hr*60)))
		sec = string.format("%02.f", math.floor(get(flt_timer) - hr*3600 - mins *60))
		draw_timer = hr..":"..mins..":"..sec
	elseif index == 5 then
		Alt_monitor()
	elseif index == 6 then
		counter = counter + get(time_delta)
		if counter > 0.1 then
			counter = 0
			Oat_Dalt()
		end
	elseif index == 7 then
		hr = string.format("%02.f", math.floor(get(up_timer)/3600))
		mins = string.format("%02.f", math.floor(get(up_timer)/60 - (hr*60)))
		sec = string.format("%02.f", math.floor(get(up_timer) - hr*3600 - mins *60))
		draw_timer = hr..":"..mins..":"..sec
	elseif index == 8 then
		if get(cd_timer_entry_mode) == 0 then
			hr = string.format("%02.f", math.floor(math.abs(get(down_timer))/3600))
			mins = string.format("%02.f", math.floor(math.abs(get(down_timer))/60 - (hr*60)))
			sec = string.format("%02.f", math.floor(math.abs(get(down_timer)) - hr*3600 - mins *60))
			draw_timer = hr..":"..mins..":"..sec
		else
			if get(cd_timer_cursor_pos) == 1 then
				draw_timer = "@".."_:__:__"
			elseif get(cd_timer_cursor_pos) == 2 then
				draw_timer = string.sub(hr,-2,-2).."@:__:__"
			elseif get(cd_timer_cursor_pos) == 3 then
				draw_timer = hr..":@_:__"
			elseif get(cd_timer_cursor_pos) == 4 then
				draw_timer = hr..":"..string.sub(mins,-2,-2).."@:__"
			elseif get(cd_timer_cursor_pos) == 5 then
				draw_timer = hr..":"..mins..":@_"
			elseif get(cd_timer_cursor_pos) == 6 then
				draw_timer = hr..":"..mins..":"..string.sub(sec,-2,-2).."@"
			end
		end
	end
	Flight_time()
	Count_up()
	Count_down()

end
function Pressure_alt (unit)
	if unit == 1 then
		press_alt_ann_value = tostring(string.format("%03d", alt_in/100))	
	elseif unit == 2 then
		press_alt_ann_value = tostring(alt_in)
	else
		local value = math.floor(alt_in/3.281)
		local value = math.floor(value/10)
		press_alt_ann_value = tostring(value*10)
	end
	if math.abs(vs) > get(vs_rate) then
		if vs > 0 then
			press_alt_arrow = ">"
		else
			press_alt_arrow = "<"
		end
	else
		press_alt_arrow = ""
	end
end

function Flight_time()
	if get(flt_timer_on) == 1 and get(replay_mode) == 0 then
		add(flt_timer,get(time_delta))
	end
	if get(flt_timer_mode) > 0 then
		if get(flt_timer_on) == 0 then
			if vs > get(vs_rate) and get(weight_on_wheel) == 0 then
				set(flt_timer_on,1)
				if get(flt_timer_mode) == 2 then
					set(flt_timer,0)
				end
			end
		else
			if get(weight_on_wheel) == 1 then
				set(flt_timer_on,0)
			end
		end
	end
end

function Alt_monitor()
	if get(alt_monitor_on) == 1 then
		local diff = alt_in-get(alt_monitor_val)
		if math.abs(diff) < 1000 then
			alt_diff_draw = tostring(math.abs(alt_in-get(alt_monitor_val))).."Á"
		else
			alt_diff_draw = "999Á"
		end
		if diff > 0 then 
			above_or_below_ann = "ABOVE"
		elseif diff < 0 then
			above_or_below_ann = "BELOW"
		end
		if math.abs(diff) >= get(alt_alert_dev) then
			alt_blinking= alt_blinking + get(time_delta)
			if alt_blinking%1 > 0.5 then
				above_or_below_ann = ""
			end
		else
			alt_blinking = 0
		end
	else
		alt_diff_draw = ""
		above_or_below_ann = ""
	end
end

function Oat_Dalt()
	Temp_input()
	local temp = roundb(temp_in)
	if get(temperature_unit) == 2 then
		temp = (temp*9/5)+32
	end
	temp = roundb(temp)
	if temp == -0 then
		temp = 0
	end
	oat_ann_value = tostring(temp).."°"
	local isa = 15-(alt_in/1000)
	dalt_ann_value = roundb(alt_in+(120*(temp_in-isa))).."Á"
end

function Count_up()
	if get(up_timer_on) == 1 and get(replay_mode) == 0 then
		add(up_timer,get(time_delta))
	end
end

function Count_down()
	if get(down_timer_on) == 1 and get(replay_mode) == 0 then
		add(down_timer,-get(time_delta))
	end
	if get(down_timer) < 0 then
		if get(down_timer) > -1 then
			set(down_timer,-1)
		end
		cd_blinking= cd_blinking + get(time_delta)
		if cd_blinking%1 > 0.5 then
			func_name_array[8] = ""
		else
			func_name_array[8] = "EXPIRED"
		end
	else
		cd_blinking = 0
		func_name_array[8] = "COUNT DOWN"
	end
end

function Alt_input()
	if (get(pressure_alt)/25)%1 > 0.5 then
		alt_in = math.ceil(get(pressure_alt)/25)*25
	else
		alt_in = math.floor(get(pressure_alt)/25)*25
	end
end
function Temp_input()
	temp_in = get(temperature_ambient_c) -- TODO simulate GTX330 temp sensor
end

function Vertical_speed()
	if get(time_delta) ~= 0 then
		vs =((get(pressure_alt)-old_pressure_alt)/get(time_delta))*60
	end
	old_pressure_alt = get(pressure_alt)
end

function Cd_entry(num)
	if get(cd_timer_cursor_pos) == 3 or get(cd_timer_cursor_pos) == 5 then
		if num < 6 then
			cd_timer_numbers[get(cd_timer_cursor_pos)] = num
			add(cd_timer_cursor_pos,1)
		else
			return 0
		end
	else
		cd_timer_numbers[get(cd_timer_cursor_pos)] = num
		add(cd_timer_cursor_pos,1)
	end
	cd_entry = cd_timer_numbers[1]*36000+cd_timer_numbers[2]*3600+cd_timer_numbers[3]*600+cd_timer_numbers[4]*60+cd_timer_numbers[5]*10+cd_timer_numbers[6]
	hr = string.format("%02.f", math.floor(cd_entry/3600))
	mins = string.format("%02.f", math.floor(cd_entry/60 - (hr*60)))
	sec = string.format("%02.f", math.floor(cd_entry - hr*3600 - mins *60))
	if get(cd_timer_cursor_pos) == 7 then
		set(down_timer,cd_entry)
		set(cd_timer_time_entered, get(down_timer))
		set(cd_timer_entry_mode,0)
	end
end

function Codeendtrymode()
	if get(code_entry_mode) == 1 then
		if get(code_cursor_pos) == 1 then
			set(displayed_code,"A".."---")		
		elseif get(code_cursor_pos) == 2 then
			set(displayed_code,code_numbers[1].."A".."--")
		elseif get(code_cursor_pos) == 3 then
			set(displayed_code,code_numbers[1]..code_numbers[2].."A".."-")
		elseif get(code_cursor_pos) == 4 then
			set(displayed_code,tostring(code_numbers[1])..tostring(code_numbers[2])..tostring(code_numbers[3]).."A")
		end
		font_codex = 912
	else
		font_codex = 920
		set(displayed_code,get(transponder_code))
		code_timer = code_timer + get(time_delta)
	end
end

function Code_entry(num)
	if get(code_entry_mode) == 0 then
		set(code_entry_mode,1)
		code_numbers[1] = num
		set(code_cursor_pos,2)
	else
		code_numbers[get(code_cursor_pos)] = num
		add(code_cursor_pos,1)
		if get(code_cursor_pos) == 5 then
			set(code_entry_mode,0)
			code_timer = 0
			set(transponder_code_backup,get(transponder_code))
			set(transponder_code,code_numbers[1]*1000+code_numbers[2]*100+code_numbers[3]*10+code_numbers[4])
		end
	end
	
end
-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------
function draw()
if get(gtx330_kill) == 0  then
	
	if get(boot_sequence) == 3 then
		sasl.gl.drawRectangle(0,0,1600,264,clBg) -- background
		sasl.gl.drawText(font_code,font_codex,40, get(displayed_code) , fontsize_code, false, false, TEXT_ALIGN_RIGHT, clLetters) -- CODE
		sasl.gl.drawText(font_bold,0,104, mode_ann[get(transponder_mode)+1] ,fontsize_bold, false, false, TEXT_ALIGN_LEFT, clLetters) -- mode
		sasl.gl.drawText(font_bold,8,0, r ,fontsize_bold, false, false, TEXT_ALIGN_LEFT, clLetters) -- R
		sasl.gl.drawText(font_smol,0,192, ident_ann , fontsize_smol, false, false, TEXT_ALIGN_LEFT, clLetters) -- ident
		--function box
		if off_timer > 0 then
			sasl.gl.drawText(font_smol,1496,184, "Powering",fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
			sasl.gl.drawText(font_smol,1600,104, "down; release",fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
			sasl.gl.drawText(font_smol,1544,bottom_func_y, "to restore",fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
		else
			sasl.gl.drawText(font_smol,func_namex,func_namey, func_name_array[get(selected_func)] ,fontsize_smol, false, false, TEXT_ALIGN_CENTER, clLetters) --NAME
			if get(selected_func) == 3 then -- PRESSURE ALT
				sasl.gl.drawText(font_big,press_alt_x[get(press_alt_unit)],bottom_func_y, press_alt_ann_value , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_big,press_unit_x[get(press_alt_unit)],bottom_func_y, press_alt_ann_unit[get(press_alt_unit)] , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_big,1576,bottom_func_y, press_alt_arrow , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
			elseif get(selected_func) == 4 or get(selected_func) == 7 or get(selected_func) == 8 then -- TIMERS
				sasl.gl.drawText(font_big,timerx,bottom_func_y, draw_timer , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
			elseif get(selected_func) == 5 then
				sasl.gl.drawText(font_smol,1568,bottom_func_y+8, above_or_below_ann ,fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_big, 1296,bottom_func_y, alt_diff_draw , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)	
			elseif get(selected_func) == 6 then
				sasl.gl.drawText(font_smol,1184,152, "OAT" ,fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_smol,1600,152, oat_ann_unit[get(temperature_unit)] ,fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_big,1568,152, oat_ann_value , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_smol,1184,bottom_func_y, "DALT" ,fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
				sasl.gl.drawText(font_big,1600,bottom_func_y, dalt_ann_value , fontsize_big, false, false, TEXT_ALIGN_RIGHT, clLetters)
			end
		end	
	elseif get(boot_sequence) == 2 then--boot screen
		sasl.gl.drawRectangle(0,0,1600,264,clBg) -- background
		sasl.gl.drawText(font_big,48,160, "Garmin GTX 330ES" , fontsize_big, false, false, TEXT_ALIGN_LEFT, clLetters)
		sasl.gl.drawText(font_smol,8,80, "SW Version 8. 03" , fontsize_smol, false, false, TEXT_ALIGN_LEFT, clLetters)
		sasl.gl.drawText(font_smol,336,8, "SELF TEST IN PROGRESS" , fontsize_smol, false, false, TEXT_ALIGN_LEFT, clLetters)
		sasl.gl.drawText(font_smol,1600,80, "Garmin Ltd or subs" , fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
		sasl.gl.drawText(font_smol,1600,160, "©1999-2018" , fontsize_smol, false, false, TEXT_ALIGN_RIGHT, clLetters)
	else
		sasl.gl.drawRectangle(0,0,1600,264,clBlack) -- background
	end
	sasl.gl.drawTexturePart(gns_pixels,0.5,0.5,1600,264,0,1475,1600,264,{0.1,0.1,0.1,0.5}) --pixels
end
end
---------------------------
---------------------------
--round buttons
function stby_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		Boot(1)
	end
end

function on_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		Boot(2)
	end
end

function alt_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		Boot(5)--TODO switch to 5
	end
end

function off_button(phase)
	if phase == SASL_COMMAND_CONTINUE then
		off_timer = off_timer + get(time_delta)
	end
	if phase == SASL_COMMAND_END then
		off_timer = 0
	end
end

---------------
--sqare buttons
---------------
function vfr_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(boot_sequence) == 3 and get(code_entry_mode) == 0 then
			code_timer = 6
			if get(transponder_code) ~= get(vfr_code) then
				set(vfr_code_backup,get(transponder_code))
				set(transponder_code,get(vfr_code))
			else
				set(transponder_code,get(vfr_code_backup))
			end
		end		
	end
end

function ident_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		sasl.commandOnce(transponder_ident)
	end
end

function func_button(phase)
	if phase == SASL_COMMAND_BEGIN then
		if get(boot_sequence) == 3 then
			counter = 100
			if	get(selected_func) < 8 then
				add(selected_func,1)
			else
				set(selected_func,3)
			end
			if get(selected_func) == 8 and get(cd_timer_entry_mode) == 1 then
				set(cd_timer_entry_mode,0)
			end
		end
	end
end

function clr_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(code_entry_mode) == 0 and code_timer > 5 then
			if get(selected_func)==4 then
				set(flt_timer,0)
			elseif get(selected_func) == 7 then
				set(up_timer,0)
			elseif get(selected_func) == 8 then
				if get(cd_timer_entry_mode) == 1 then
					if get(cd_timer_cursor_pos) == 1 then
						set(cd_timer_entry_mode,0)
					else
						add(cd_timer_cursor_pos,-1)
					end
				else
					if get(down_timer) < 1 then
						set(down_timer,get(cd_timer_time_entered))
						set(down_timer_on,0)
					end
				end
			end
		else
			if get(code_entry_mode) == 1 then
				if get(code_cursor_pos) > 1 then
					add(code_cursor_pos,-1)
				else
					set(code_entry_mode,0)
					code_timer = 0
				end
			else
				set(code_entry_mode,1)
				set(code_cursor_pos,4)
			end
		end
	end
end

function crsr_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(code_entry_mode) == 0 then
			if get(selected_func)==	8 then
				if get(cd_timer_entry_mode) == 0 then
					set(down_timer_on,0)
					set(cd_timer_entry_mode,1)
					set(cd_timer_cursor_pos,1)
				else
					set(cd_timer_entry_mode,0)
				end
			end
		else
			set(code_entry_mode,0)
		end
	end
end

function start_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(selected_func) == 4 then
			if get(flt_timer_mode) == 0 then
			flip(flt_timer_on)
			end
		elseif get(selected_func) == 5 then
			if get(alt_monitor_on) == 0 then
				set(alt_monitor_val,alt_in)
				set(alt_monitor_on,1)
			else
				set(alt_monitor_on,0)
			end
		elseif get(selected_func) == 7 then
			flip(up_timer_on)
		elseif get(selected_func) == 8 then
			flip(down_timer_on)
		end
	end
end
	
----------------
--number buttons
----------------
function zero_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(0)
		else
			Code_entry(0)
		end
	end
end

function one_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(1)
		else
			Code_entry(1)
		end
	end
end

function two_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(2)
		else
			Code_entry(2)
		end
	end
end

function three_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(3)
		else
			Code_entry(3)
		end
	end
end

function four_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(4)
		else
			Code_entry(4)
		end
	end
end

function five_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(5)
		else
			Code_entry(5)
		end
	end
end

function six_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(6)
		else
			Code_entry(6)
		end
	end
end

function seven_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(7)
		else
			Code_entry(7)
		end
	end
end

function eight_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(8)
		end
	end
end

function nine_button(phase)
	if phase == SASL_COMMAND_BEGIN and get(boot_sequence) == 3 then
		if get(cd_timer_entry_mode) == 1 then
			Cd_entry(9)
		end
	end
end

-----------------------------------------------------------------------------------
-----------------------------------------------------------------------------------



--register command handlers
function register()
	if reg == 0 then
		--round
		sasl.registerCommandHandler(onbutton, 0, on_button)
		sasl.registerCommandHandler(offbutton, 0, off_button)
		sasl.registerCommandHandler(altbutton,0, alt_button)
		sasl.registerCommandHandler(stbybutton,0,stby_button)
		--square
		sasl.registerCommandHandler(vfrbutton,0,vfr_button)
		sasl.registerCommandHandler(identbutton,0,ident_button)
		sasl.registerCommandHandler(funcbutton,0,func_button)
		sasl.registerCommandHandler(clrbutton,0,clr_button)
		sasl.registerCommandHandler(crsrbutton,0,crsr_button)
		sasl.registerCommandHandler(startbutton,0,start_button)
		-- numbers
		sasl.registerCommandHandler(zerobutton,0,zero_button)
		sasl.registerCommandHandler(onebutton,0,one_button)
		sasl.registerCommandHandler(twobutton,0,two_button)
		sasl.registerCommandHandler(threebutton,0,three_button)
		sasl.registerCommandHandler(fourbutton,0,four_button)
		sasl.registerCommandHandler(fivebutton,0,five_button)
		sasl.registerCommandHandler(sixbutton,0,six_button)
		sasl.registerCommandHandler(sevenbutton,0,seven_button)
		sasl.registerCommandHandler(eightbutton,0,eight_button)
		sasl.registerCommandHandler(ninebutton,0,nine_button)
	end
	reg = 1
end

function unregister()
	if reg == 1 then
		--round
		sasl.unregisterCommandHandler(onbutton, 0)
		sasl.unregisterCommandHandler(offbutton, 0)
		sasl.unregisterCommandHandler(altbutton,0)
		sasl.unregisterCommandHandler(stbybutton,0)
		--square
		sasl.unregisterCommandHandler(vfrbutton,0)
		sasl.unregisterCommandHandler(identbutton,0)
		sasl.unregisterCommandHandler(funcbutton,0)
		sasl.unregisterCommandHandler(clrbutton,0)
		sasl.unregisterCommandHandler(crsrbutton,0)
		sasl.unregisterCommandHandler(startbutton,0)
		-- numbers
		sasl.unregisterCommandHandler(zerobutton,0)
		sasl.unregisterCommandHandler(onebutton,0)
		sasl.unregisterCommandHandler(twobutton,0)
		sasl.unregisterCommandHandler(threebutton,0)
		sasl.unregisterCommandHandler(fourbutton,0)
		sasl.unregisterCommandHandler(fivebutton,0)
		sasl.unregisterCommandHandler(sixbutton,0)
		sasl.unregisterCommandHandler(sevenbutton,0)
		sasl.unregisterCommandHandler(eightbutton,0)
		sasl.unregisterCommandHandler(ninebutton,0)
	end
	reg = 0	
end