local args = { ... }
local apt = require("/system/apis/apt")

local function printUsage() 
    print("Ussage:")
    print("apt <install/remove> <package name>")
    print("apt <list>")
    return
end

if args[1] == nil or args[2] == nil then
    printUsage()
    return
end

if args[1] == "install" then
    if apt.checkPackage(args[2]) == true then 
        printError("Package "..args[2].." aredy exists!")
        return
    end
    local result, reason = apt.install(args[2])
    if result == false then
        if reason == "no exist" then
            printError("Package "..args[2].."douse not exsit")
        end
    end
    return
end

if args[1] == "remove" then
    if apt.checkPackage(args[2]) == false then 
        printError("Package "..args[2].." douse not exist or is not installed!")
        return
    end
    print(apt.deletePackage(args[2]))
    return
end

printUsage()