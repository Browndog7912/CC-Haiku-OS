-- Driver Service
local event = require("/system/apis/event")
driverapi = {}


function driverapi.init()
    print("added event")
    event.on("peripheral", function(name)
        driverapi.refreshDevices()
    end)
    print("added event")
    event.on("peripheral_detach", function(name)
        driverapi.refreshDevices()
    end)

    print("added event")
    event.on("system.shutdown", function()
        driverapi.refreshDevices()
    end)

    --[[log.info("DEVICES", "Device service initialized", {
        count=driverapi.count(),
    })]]
end

function driverapi.refreshDevices()
    _G.driversdevices = {}
    _G.driversdevices["speaker"] = {}
    _G.driversdevices["modem"] = {}
    _G.driversdevices["drive"] = {}
    _G.driversdevices["printer"] = {}
    periphrals = peripheral.getNames()
    for index, perf in pairs(periphrals) do
        local perfitype = peripheral.getType(perf)
        if _G.driversdevices[perfitype] == nil then _G.driversdevices[perfitype] = {} end
        if perfitype == "modem" then
            local modem = peripheral.wrap(perf)
            table.insert(_G.driversdevices[perfitype], { ["name"] = perf, default = false, wireless = modem.isWireless()})
        else
            table.insert(_G.driversdevices[perfitype], { ["name"] = perf, default = false })
        end
    end
end

function driverapi.getDevices()
    return _G.driversdevices
end

return driverapi