-- Haiku OS Login Script
local auth = require("/system/apis/auth")

local login = nil
local password = nil


-- When Infomation is provided to the command
args = {...}
local username = args[1]
local password = args[2]
local flags = args[3]

-- If nothing was provided 
if args[1] == nil then
	write("Username:")
	username = read()
end
if args[2] == nil then
	write("Password:")
	password = read("*")
end

-- if they still did not provide valid credentials, we give up
if username == nil or username == "" or password == nil or password == "" then
	print("Inavlid Data!")
	read()
	return false
end

-- Now Login
local newLogin = _G.firstLogin -- if this is a new login, (if shell is not running) aka if it was ran when system was booted up
local userData = {} -- This is the data for the user

if _G.login == nil then
	print("Checking Credentials") 
end

local result = auth.login(username, password)
if result == "login" then
	-- The pasword is correct
	print("Access Granted")
	if newLogin then
		_G.firstLogin = false
		shell.run("/system/shell.lua")
	end
else 
	-- The password is incorrect
	print("Access Denied")
end
return result
