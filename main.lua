size={4096,4096}

panel2d = false
panelWidth3d = 4096
panelHeight3d = 4096

scaleMP = 0.8
scaleMPconfig = 0.5
scale_offset = 0.05
x,y,width,height = sasl.windows.getScreenBoundsGlobal()

sasl.options.set3DRendering(false)
sasl.options.setAircraftPanelRendering(true)
sasl.options.setInteractivity(true)
sasl.options.setRenderingMode2D(SASL_RENDER_2D_MULTIPASS)

gns_pixels = sasl.gl.loadImage("images/pixels.png")


components = {

	GTX330 {
		position={1627,0,1600,264},
		fbo = true,
		fpsLimit = 15,
		}
}  
---------




---------
--units
function ft2m(a)
	return (a/3.28084)
end

--
function flip(p) 
	set(p, 1-get(p))
end
function flipa(p,pa) 
	set(p, 1-get(p,pa),pa)
end
function add(a,b)
	set(a,get(a)+b)
end
function adda(a,b,c)
	set(a,get(a,c)+b,c)
end
function clamprot(a)
	set(a,get(a)%360)
end
function clampvar(a,b,c)
	if a < b then
		return b
	elseif a > c then
		return c
	else
		return a
	end
end

function clamp(a,b,c)
	if get(a) < b then
		set(a,b)
	elseif get(a) > c then
		set(a,c)
	end
end
function clampa(a,i,b,c)
	if get(a,i) < b then
		set(a,b,i)
	elseif get(a,i) > c then
		set(a,c,i)
	end
end
function round(a)
	if get(a) % 1 >= 0.5 then
		set(a,math.ceil(get(a)))
	else
		set(a,math.floor(get(a)))
	end
end

function roundb(a)
	if a % 1 >= 0.5 then
		return math.ceil(a)
	else
		return math.floor(a)
	end
end

function isInArray(array,value)
	for i, v in ipairs(array) do
		if v == value then
			return true
		end
	end
	return false
end





