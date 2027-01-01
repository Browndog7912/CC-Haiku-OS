local aptApi = {}

local aptUrl = "https://raw.githubusercontent.com/Browndog7912/CC-Haiku-Packages/refs/heads/main/"

function aptApi.init()
    if fs.exists("/system/apt/packages.cfg") == false then
        local file = fs.open("/system/apt/packages.cfg", "w")
        file.write(textutils.serialise({}))
        file.close()
    end
end


function aptApi.getPackage(packageId)
    local request = http.get(aptUrl .. "packages/"..packageId.."/package.cfg")
    content = textutils.unserialize(request.readAll())
    request.close()
    return content
end

function download(file, location)
    shell.run("/rom/programs/http/wget " .. file .. " ".. location)
end

function fileCheck()
    if fs.exists("/system/apt/packages.cfg") == false then
        local file = fs.open("/system/apt/packages.cfg", "w")
        file.write(textutils.serialise({}))
        file.close()
    end
end
function aptApi.install(packageId)
    if fs.exists("/system/apt/packages.cfg") == false then
        local file = fs.open("/system/apt/packages.cfg", "w")
        file.write(textutils.serialise({}))
        file.close()
    end
    local request = http.get(aptUrl .. "packages/"..packageId.."/package.cfg")
    if request == nil then
        return false, "no exist"
    end
    content = textutils.unserialize(request.readAll())
    if content.dependancy == true then 
        configFilePath = "/system/apt/installed/" .. packageId .. "/package.cfg"
    elseif content.customPath == true then 
        configFilePath = "/system/apt/installed/" .. packageId .. "/package.cfg"
    elseif content.binExecutable == true then 
        configFilePath = "/system/apt/installed/" .. packageId .. "/package.cfg"
    elseif content.haikuService == true then 
        configFilePath = "/system/apt/installed/" .. packageId .. "/package.cfg"
    else
        configFilePath = "/programs/" .. packageId .. "/package.cfg"
    end

    local file = fs.open(configFilePath, "w")
    file.write(textutils.serialise(content))
    file.close()

    local file = fs.open("/system/apt/packages.cfg", "r")
    local text = file.readAll()
    local data = textutils.unserialise(tostring(text))
    file.close()

    table.insert(data, configFilePath)

    local file = fs.open("/system/apt/packages.cfg", "w")
    file.write(textutils.serialise(data))
    file.close()

    binPath = "/system/bin/"
    apisPath = "/apis/"

    if content.dependancy == true then 
        programLocation = apisPath
    elseif content.customPath == true then 
        programLocation = content.locationPath
    elseif content.binExecutable == true then 
        programLocation = binPath
    elseif content.haikuService == true then 
        programLocation = "/system/apis/"
    else
        programLocation = "/programs/" .. packageId
    end
    for index, perf in pairs(content.files) do
        if fs.exists("/" .. fs.combine(programLocation, content.files[index][1])) then
            fs.delete("/" .. fs.combine(programLocation, content.files[index][1]))
        end
        download(content.files[index][2], "/" .. fs.combine(programLocation, content.files[index][1]))
        sleep(0.1)
    end
    errors = 0
    for index, perf in pairs(content.files) do
        if fs.exists("/" .. fs.combine(programLocation, content.files[index][1])) == false then
            errors = errors + 1 
        end
    end
    print(errors .. " error(s)")
end

function aptApi.checkPackage(packageId)
    fileCheck()
    local file = fs.open("/system/apt/packages.cfg", "r")
    local text = file.readAll()
    local data = textutils.unserialise(tostring(text))
    file.close()

    for index, perf in pairs(data) do
        if fs.exists(data[index]) then
            local path = data[index]
            local file = fs.open(data[index], "r")
            local text = file.readAll()
            local data = textutils.unserialise(tostring(text))
            file.close()
            if data.id == packageId then
                return true, path
            end
        end
    end         
    return false, nil 
end

function aptApi.deletePackage(packageId)
    fileCheck()
    local exists, location = aptApi.checkPackage(packageId)
    if exists then
        if fs.exists(location) then
            local file = fs.open(location, "r")
            local text = file.readAll()
            local data = textutils.unserialise(tostring(text))

            if data.dependancy == true then 
                programLocation = "/apis/"
            elseif data.customPath == true then 
                programLocation = data.locationPath
            elseif content.binExecutable == true then 
                programLocation = "/system/bin/"
            elseif content.haikuService == true then 
                programLocation = "/system/apis/"
            else
                haikuApp = true
                programLocation = "/programs/" .. packageId
            end
            file.close()
            errors = 0
            for index, perf in pairs(data.files) do
                local file = fs.combine(programLocation, data.files[index][1])
                if fs.exists(file) then
                    fs.delete(file)
                    print("Deleteing: "..file)
                else
                    errors = errors + 1
                    printError("Could not delete "..tostring(file))
                end
            end
            if data.dependancy then elseif data.customPath then elseif haikuApp == true then fs.delete(location); print("Deleteing: "..location) end
            fs.delete(programLocation)
            print("Deleteing: "..programLocation)

            local file = fs.open("/system/apt/packages.cfg", "r")
            local text = file.readAll()
            local data = textutils.unserialise(tostring(text))
            file.close()

            for index, perf in pairs(data) do
                if data[index] == location then
                    data[index] = nil
                    break
                end
            end         

            local file = fs.open("/system/apt/packages.cfg", "w")
            file.write(textutils.serialise(data))
            file.close()


            print(errors .. " error(s)")
            return true
        end
    end
    return false
end


return aptApi