-- Authentification API

defaultRootPassword = "root"

authapi = {}

function authapi.login(username, password)
    local file = fs.open("/system/config/users.config", "r")
    if not file then return end
    local content = textutils.unserialise(file.readAll())
    file.close()

    if content["auth"]["users"][username] == nil then 
		if username == "root" then
			if password == defaultRootPassword then
				_G.loginusername = "root"
            	_G.loginuserDirectory = "/home/" .. username .. "/"
            	return true
			else
				return "incroect password"
			end
		end
		return "no user" 
	end
    if not(content["auth"]["users"][username] == nil) then
        if content["auth"]["users"][username]["password"] == password then
			_G.loginusername = content["auth"]["users"][username]
            _G.loginuserDirectory = "/home/" .. username .. "/"
            return true
        else
            return "incroect password"
        end
    end
end

function authapi.useradd(username, password)
    local file = fs.open("/system/config/users.config", "r")
    if not file then return end
    local content = textutils.unserialise(file.readAll())
    file.close()

    content["auth"]["users"][username] = {
		["username"] = username,
		["displayName"] = username,
		["password"] = password,
	}

	local file = fs.open("/system/config/users.config", "w")
    file.write(textutils.serialise(content))
    file.close()
end

function authapi.userdel(username)
    local file = fs.open("/system/config/users.config", "r")
    if not file then return end
    local content = textutils.unserialise(file.readAll())
    file.close()
	local usernameUsers = content["auth"]["users"]
	if usernameUsers[username] == nil then return "no user" end

	usernameUsers[username] = nil

	local file = fs.open("/system/config/users.config", "w")
    file.write(textutils.serialise(content))
    file.close()

	return true 
end

function authapi.changepass(username, password)
    local file = fs.open("/system/config/users.config", "r")
    if not file then return end
    local content = textutils.unserialise(file.readAll())
    file.close()
	if content["auth"]["users"][username] == nil then return "no user" end

    content["auth"]["users"][username]["password"] = password

	local file = fs.open("/system/config/users.config", "w")
    file.write(textutils.serialise(content))
    file.close()
end



return authapi
--[[
    function login(username, password)
	if _G.loginMode == false then
		return true
	end
	if fs.exists(_G.userData..username..".db") then
		local userfile = fs.open(_G.userData.."/"..username..".db", "r")
		userdata = userfile.readLine()
		userfile.close()
		if password == userdata then
			_G.oslogin = username
			_G.ospass = password
			_G.osisallowed = true
			_G.osisadmin = true

			_G.loginuserDirectory = _G.userHomeData .. username .. "/"

			return true
		end
	end
	return false
end

-- make user
function useradd(username, password)
	if fs.exists(_G.userData..username..".db") then return "user aredy exists" end
	local userfile = fs.open(_G.userData.."/"..username..".db","w")
	userfile.writeLine(password)
	userfile.close()
	return "user was added!"
end
-- delete user
function userdel(username)
	if fs.exists(_G.userData.."/"..username..".db") ~= true then
		return "user douse not exist"
	end

	fs.delete(_G.userData.."/"..username..".db") return "user was deleted!"
end
-- change password
function passwd(username, password)
	if fs.exists(_G.userData.."/"..username..".db") ~= true then
		return "user douse not exist"
	end

	fs.delete(_G.userData.."/"..username..".db")
	local tf = fs.open(_G.userData.."/"..username..".db","w")
	tf.writeLine(password)
	tf.close()
	return "user password was changed"
end]]