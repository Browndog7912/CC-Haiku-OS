-- Initlise OS
local sizex, sizey = term.getSize()

local args = { ... }
--[[if _G.initloaded == true then
	return -- Checks if os has not fully loaded and will not load if it is aredy loaded
end
]]
_G.initloaded = true
_G.termsizex = sizex
_G.termsizey = sizey

local productName = "Hakiu OS"
local version = "0"

function _G.os.version() 
    return "HaikuOS 1.0"
end


local function errorHandler(err)
    term.clear()
    term.setCursorPos(1, 1)
    term.setTextColor(colors.red)
    print("=== KERNEL PANIC ===")
    term.setTextColor(colors.white)
    print("\nError: " .. tostring(err))
    print("\nStack trace:")
    print("Unknown")
    term.setTextColor(colors.yellow)
    print("\nError logged to: nowhere!")
    print("\nPress any key to reboot...")
    os.pullEvent("key")
    os.reboot()
end

function printStatus(text, type, color)
    term.setTextColor(colors.white)
    local cursorx, cursory = term.getCursorPos()
    term.setCursorPos(8, cursory)
    term.write(text)
    term.setCursorPos(1, cursory)
    term.write("[    ]")
    term.setCursorPos(2, cursory)
    term.setTextColor(color)
    term.write(type)

    term.setCursorPos(1, cursory+1)
end


-- Clear the Screen
function clearScreen() 
	term.setBackgroundColor(colors.black)
	term.clear()
	term.setCursorPos(1,1)
end

function crashOS(error) 
	term.setBackgroundColor(colors.blue)
	term.clear()
	term.setCursorPos(1,1)
	print("Kernel panic - Critical error")
	print("Please restart your computer")
	print(error)
	while true do 
		sleep(1) -- Loop forever so it
	end
	os.shutdown()
end



-- Load Shell Alias
-- Will be put into modifyable lua file
--[[shell.setAlias("passwd","/system/passwd.lua")

shell.setAlias("bash","/system/shell.lua")
shell.setAlias("shell","/system/shell.lua")

shell.setAlias("newtab","/system/newtab.lua")
shell.setAlias("login","/system/login.lua")
shell.setAlias("su","/system/login.lua")
shell.setAlias("useradd","/system/useradd.lua")
shell.setAlias("userdel","/system/userdel.lua")
shell.setAlias("halt" , "/system/shutdown.lua")
shell.setAlias("restart" , "/system/restart.lua")
shell.setAlias("power" , "/system/shutdown.lua")
shell.setAlias("shutdown" , "/system/shutdown.lua")
shell.setAlias("reboot" , "/system/restart.lua")
shell.setAlias("config","/system/config.lua")
shell.setAlias("sudo","/system/sudo.lua")
shell.setAlias("calc","/system/calc.lua")
shell.setAlias("clock","/system/clock.lua")
shell.setAlias("apt","/system/bin/apt.lua")
shell.setAlias("music","/system/music.lua")]]


function init()
    clearScreen()
    local main = require("/system/apis-register")
    if args[1] == "--recovery" then
        os.reboot()
    end

    main.printStatus("Loading " .. "Config", " OK ", colors.green)
    local config = require("/system/apis/config")
    config.initCfg()
    main.registerApis()
    term.setTextColor(colors.white)
    if args[1] == "--shell" then
        _G.firstLogin = true
        print(" ")
        print(os.version())
        print(" ")
        shell.run("/system/login.lua")
        sleep(1)
        os.reboot()
    end
    if fs.exists("/apis/basalt.lua") == false then
        errorHandler("Basalt API is Missing, system cannot continue!")
    end
    sleep(1)
    shell.run(_G.os_authsys)
end

local ok, err = xpcall(function()
    init()
end, errorHandler)

while true do
    sleep(1)
    shell.run(_G.os_authsys)
end
print("Goodbye")
sleep(1)
os.reboot()
