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
				_G.os_session = {
					username = content["auth"]["users"][username],
					userdir = "/system/root/",
					configPth = "/system/config",
					activedir = false,
					root = true,
				}
				_G.os_session_username = username
				_G.os_login = true
            	return "login"
			else
				return "incroect password"
			end
		end
		return "no user" 
	end
    if not(content["auth"]["users"][username] == nil) then
        if content["auth"]["users"][username]["password"] == password then
			if username == "root" then
				_G.os_session = {
					username = content["auth"]["users"][username],
					userdir = "/system/root/",
					configPth = "/system/config",
					activedir = false,
					root = true,
				}
				_G.os_session_username = username
				_G.os_login = true
            	return "login"
			end
			
			_G.os_session = {
				username = content["auth"]["users"][username],
				userdir = "/home/" .. username .. "/",
				configPth = "/home/" .. username .. "/config/",
				activedir = false,
			}
			_G.os_session_username = username
			_G.os_login = true
            return "login"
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
	if content["auth"]["users"][username] == nil then else return "Aredy existing user" end
    content["auth"]["users"][username] = {
		["username"] = username,
		["displayName"] = username,
		["password"] = password,
	}

	local file = fs.open("/system/config/users.config", "w")
    file.write(textutils.serialise(content))
    file.close()
	return "Added User"
end

function authapi.userdel(username)
	if username == "root" then
		return "Can't delete root account"
	end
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

	return "deleted user" 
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
	return "Password Changed!"
end

function authapi.logout()
    _G.os_login = false
	_G.os_session = nil
end

function authapi.getSessionUsername()
	if _G.os_session == nil then return nil end
	if _G.os_session.username == nil then return nil end
	return _G.os_session.username
end

function authapi.getCurentUserDir()
	if _G.os_session == nil then return nil end
	if _G.os_session.userdir == nil then return nil end
	return _G.os_session.userdir
end


function authapi.getCurentUserCfgPth()
	if _G.os_session == "/errorcfg/" then return nil end
	if _G.os_session.configPth == "/errorcfg/" then return nil end
	return _G.os_session.configPth
end



return authapi