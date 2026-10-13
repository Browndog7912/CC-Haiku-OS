
local auth = require("/system/apis/auth")
args = {...}
local username = args[1]
if username == nil then print("Invalid Input") return false end
local result = auth.userdel(username)
print(result)
return false
