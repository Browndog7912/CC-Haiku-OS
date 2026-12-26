local auth = require("/system/apis/auth")

args = {...}

function printUsage()
    print("Ussage: ")
    print("passwd <Username> <Password to change>")
end

local username = args[1]
local password = args[2]
if password == nil then printUsage() return false end -- Check is password is nil
local result = auth.changepass(username,password) 
print(result)

return false
