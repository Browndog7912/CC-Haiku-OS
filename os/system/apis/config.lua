-- Config API
config = {}
local auth = require("/system/apis/auth")

defaultConfig = {
    ["auth"] = {
        ["users"] = {
            root = {
                ["username"] = "root",
                ["displayName"] = "root",
                ["password"] = "root",
            },
        },
    },
    
    ["apperance"] = {
        ["theme"] = "Classic",
        ["windowTitleBar"] = colors.blue,
        ["windowTitleBarText"] = colors.white,
        ["windowCloseButton"] = colors.red,
        ["windowMinimiseButton"] = colors.yellow,
        ["windowMaximizeButton"] = colors.green,
        ["windowMinimiseForground"] = colors.black,
        ["windowMaximizeForground"] = colors.white,
        ["windowCloseForground"] = colors.white,

        -- Taskbar
        ["taskbarBackground"] = colors.blue,
        ["taskbarClockBackground"] = colors.cyan,
        ["taskbarClockForground"] = colors.white,
        ["taskbarProcessBackground"] = colors.cyan,
        ["taskbarProcessForground"] = colors.white,
        ["startButtonBackground"] = colors.green,
        ["startButtonForground"] = colors.white,

        -- Applications
        --["darktheme"] = false,
        ["windowBackground"] = colors.white,
        ["windowButtonBackground"] = colors.gray,
        ["windowButtonForground"] = colors.white,
        ["windowSurfaceColor"] = colors.gray,
        ["windowSurfaceTextColor"] = colors.white,

        -- Context Menu
        ["contextBackgroundColor"] = colors.gray,
        ["contextTextColor"] = colors.white,
        ["contextInactiveColor"] = colors.lightGray,
    },
    ["desktop"] = {
        ["desktopWallpaperFile"] = "/wallpaper.nfp",
    },
    ["taskbar"] = {
        ["showClock"] = true,
        ["position"] = "bottom",
    },
    ["startmenu"] = {
        ["pinned"] = {
            "notepad",
            "terminal",
            "calculator",
            "calender",
            "cpl",
            "paint"
        }
    },
    ["filetypes"] = {
        ["defaultApp"] = "notepad",
        ["associations"] = {
            txt = "notepad",
            lua = "run",
            json = "notepad",
            md = "notepad",
            log = "notepad",
            nfp = "paint",
            flimg = "paint",
            bimg = "paint",
        },
        ["editors"] = {
            lua = "edit",
            txt = "edit",
            json = "edit",
            md = "edit",
            log = "edit",
            nfp = "paint",
        }
    },
}

kernalDefaultConfig = {
    authsys = "/system/desktop/desktop.lua /system/desktop/newauth.lua",
    logpath = "/system/log/",
    ui = "/system/desktop/desktop.lua",
    tempfolder = "/temp/",
    shell = "/system/shell.lua",
    ["system"] = {
        name = "Hakui OS",
        version = "0.0.1",
    },
}


defaultUserConfig = {
    ["apperance"] = {
        ["theme"] = "Classic",
        ["windowTitleBar"] = colors.blue,
        ["windowTitleBarText"] = colors.white,
        ["windowCloseButton"] = colors.red,
        ["windowMinimiseButton"] = colors.yellow,
        ["windowMaximizeButton"] = colors.green,
        ["windowMinimiseForground"] = colors.black,
        ["windowMaximizeForground"] = colors.white,
        ["windowCloseForground"] = colors.white,

        -- Taskbar
        ["taskbarBackground"] = colors.blue,
        ["taskbarClockBackground"] = colors.cyan,
        ["taskbarClockForground"] = colors.white,
        ["taskbarProcessBackground"] = colors.cyan,
        ["taskbarProcessForground"] = colors.white,
        ["startButtonBackground"] = colors.green,
        ["startButtonForground"] = colors.white,

        -- Start Menu

        -- Applications
        ["darktheme"] = false,
        ["windowBackground"] = colors.white,
        ["windowButtonBackground"] = colors.gray,
        ["windowButtonForground"] = colors.white,
        ["windowSurfaceColor"] = colors.gray,
        ["windowSurfaceTextColor"] = colors.white,

        -- Context Menu
        ["contextBackgroundColor"] = colors.gray,
        ["contextTextColor"] = colors.white,
        ["contextInactiveColor"] = colors.lightGray,
    },
    ["desktop"] = {
        ["desktopWallpaperFile"] = "/wallpaper.nfp",
    },
    ["taskbar"] = {
        ["showClock"] = true,
        ["position"] = "bottom",
    },
    ["startmenu"] = {
        ["pinned"] = {
            "notepad",
            "terminal",
            "calculator",
            "calender",
            "cpl",
            "paint"
        }
    },
    ["filetypes"] = {
        ["defaultApp"] = "notepad",
        ["associations"] = {
            txt = "notepad",
            lua = "run",
            json = "notepad",
            md = "notepad",
            log = "notepad",
            nfp = "paint",
            flimg = "paint",
            bimg = "paint",
        },
        ["editors"] = {
            lua = "edit",
            txt = "edit",
            json = "edit",
            md = "edit",
            log = "edit",
            nfp = "paint",
        }
    },
}


defaultAuth = {
    ["auth"] = {
        ["users"] = {
            root = {
                ["username"] = "root",
                ["displayName"] = "root",
                ["password"] = "root",
            },
        },
    },
}

fileIconConfig = {
    ["icons"] = {
        ["dfpwm"] = 15,
        ["lua"] = 42,
        ["txt"] = 20,
        ["dir"] = 143,
        ["rom"] = 143,
        ["def"] = 143,
    },
}

function config.init()
    _G.shell = "/system/shell.lua"
    if not fs.exists("/system/config/system.config") then
        local file = fs.open("/system/config/system.config", "w")
        file.write(textutils.serialise(defaultConfig))
        file.close()
    end
    if not fs.exists("/system/config/users.config") then
        local file = fs.open("/system/config/users.config", "w")
        file.write(textutils.serialise(defaultAuth))
        file.close()
    end
    if not fs.exists("/system/config/kernal.config") then
        local file = fs.open("/system/config/kernal.config", "w")
        file.write(textutils.serialise(kernalDefaultConfig))
        file.close()
    end
    if not fs.exists("/system/config/fileicons.config") then
        local file = fs.open("/system/config/fileicons.config", "w")
        file.write(textutils.serialise(fileIconConfig))
        file.close()
    end

    _G.systemConfigPath = "/system/config/system.config"
end

function config.initCfg()
    _G.shell = "/system/shell.lua"
    if not fs.exists("/system/config/system.config") then
        local file = fs.open("/system/config/system.config", "w")
        file.write(textutils.serialise(defaultConfig))
        file.close()
    end
    if not fs.exists("/system/config/users.config") then
        local file = fs.open("/system/config/users.config", "w")
        file.write(textutils.serialise(defaultAuth))
        file.close()
    end
    if not fs.exists("/system/config/kernal.config") then
        local file = fs.open("/system/config/kernal.config", "w")
        file.write(textutils.serialise(kernalDefaultConfig))
        file.close()
    end
    if not fs.exists("/system/config/fileicons.config") then
        local file = fs.open("/system/config/fileicons.config", "w")
        file.write(textutils.serialise(fileIconConfig))
        file.close()
    end
    
    _G.os_authsys = "/system/login.lua"
    _G.systemConfigPath = "/system/config/system.config"
    _G.osProductName = "Haiku OS"
    _G.os_version = "1.0.0"
    _G.os_kernalConfig = "/system/config/kernel.lua"
    _G.os_shell = "/system/shell.lua" 
    _G.os_logPath = "/system/log/"
    _G.os_ui = "/var/log/"
    _G.os_homePath = "/home/"
    _G.os_stempFolder = "/temp/"

    _G.os_authsys = config.getKernalConfigValue("authsys")
    if _G.os_authsys == nil then
        _G.os_authsys = "/system/login.lua"
    end
    _G.os_logPath = config.getKernalConfigValue("logpath")
    if _G.os_logPath == nil then
        _G.os_logPath = "/system/log/"
    end
    _G.os_ui = config.getKernalConfigValue("os_ui")
    if _G.os_ui == nil then
        _G.os_ui = "/system/shell.lua" 
    end
end

function config.getKernalConfig()
    if not fs.exists("/system/config/kernal.config") then return end
    local file = fs.open("/system/config/kernal.config", "r")
    if not file then return end
    local content = file.readAll()
    local ok, value = pcall(textutils.unserialize, content)
    file.close()
    if not ok then return end
    if not type(value) then return end
    return value
end

function config.getKernalConfigValue(value)
    local kernalCfg = config.getKernalConfig()
    if not(kernalCfg[value] == nil) then return kernalCfg[value] end
end

function config.initUsersConfig()
    if not fs.exists(auth.getCurentUserDir() .. "config/settings.config") then
        local file = fs.open(auth.getCurentUserCfgPth() .. "/settings.config", "w")
        file.write(textutils.serialise(defaultUserConfig))
        file.close()
    end

    _G.systemConfigPath = fs.combine(auth.getCurentUserCfgPth(), "system.config")
    _G.userConfigPath = auth.getCurentUserDir() .. "config/settings.config"
end

function config.getSystemConfig(rootSystem)
    --[[if rootSystem then
        local file = fs.open("/system/config/system.config", "r")
        if not file then return end
        local content = file.readAll()
        local ok, value = pcall(textutils.unserialize, content)
        if ok and type(value) == "table" then return value end
    else]]
    if not fs.exists(_G.systemConfigPath) then return nil end
    local file = fs.open(_G.systemConfigPath, "r")
    if not file then return end
    local content = file.readAll()
    local ok, value = pcall(textutils.unserialize, content)
    file.close()
    if ok and type(value) == "table" then return value end
    --end
end

function config.setSystemConfig(configData, rootSystem)
    if rootSystem then 
        local file = fs.open("/system/config/system.config", "w")
        file.write(textutils.serialise(configData))
        file.close()
    else
        local file = fs.open(_G.systemConfigPath, "w")
        file.write(textutils.serialise(configData))
        file.close()
    end
end

function config.saveUserConfig(filename, filedata)
    local file = fs.open(auth.getCurentUserDir() .. "config/" .. filename, "w")
    file.write(filedata)
    file.close()
end

function config.getUserConfig(filename)
    local file = fs.open(_G.systemConfigPath, "r")
    if not file then return end
    local content = file.readAll()
    file.close()
    return content
end

function config.getUserConfigFilePath(filename)
    if fs.exists(auth.getCurentUserDir() .. "config/" .. filename) then
        return auth.getCurentUserDir() .. "config/" .. filename
    else
        return _G.systemConfigPath
    end
end

function config.getInstalledApps()
    local file = fs.open("/system/config/programs.config", "r")
    if file == nil then return nil end
    local text = file.readAll()
    local progs = textutils.unserialise(tostring(text))
    file.close()
    return progs
end

function config.getFileTypes()
    local systemconfig = config.getSystemConfig()
    if systemconfig["filetypes"] == nil then config.configErrorFlag(); return end
    return systemconfig["filetypes"]
end

function config.getFileIcons()
    if fs.exists("/system/config/fileicons.config") == false then config.configErrorFlag("icon"); return end
    local file = fs.open("/system/config/fileicons.config", "r")
    local text = file.readAll()
    local icondata = textutils.unserialise(tostring(text))
    file.close()
    if icondata["icons"] == nil then config.configErrorFlag("icon"); return end
    return icondata["icons"]
end

function config.configErrorFlag(type)
    _G.configErrorFlag = true
end

-- ALL THEME CONFIG IS DEPERACIATED
-- GO TO THEME API
-- DO NOT USE THE CONFIG THEME API!!!
-- IT WILL BE REMOVE IN THE FURTURE
-- AND YOUR PROGRAM WILL BECOME NON FUNCTIONAL!
function config.initThemesCofnig()
    if fs.exists("/system/config/themes/") == false then
        fs.makeDir("/system/config/themes/")
    end
end

function config.getAllThemes()
    themesList = {}

    classictheme = {
    ["name"] = "Classic",
    ["primary"] = colors.blue,
    ["success"] = colors.green,
    ["danger"] = colors.red,
    ["border"] = colors.gray,
    ["windowTitleBar"] = colors.blue,
    ["windowTitleBarText"] = colors.white,
    ["windowCloseButton"] = colors.red,
    ["windowMinimiseButton"] = colors.yellow,
    ["windowMaximizeButton"] = colors.green,
    ["windowMinimiseForground"] = colors.black,
    ["windowMaximizeForground"] = colors.white,
    ["windowCloseForground"] = colors.white,

    -- Taskbar
    ["taskbarBackground"] = colors.blue,
    ["taskbarClockBackground"] = colors.cyan,
    ["taskbarClockForground"] = colors.white,
    ["taskbarProcessBackground"] = colors.cyan,
    ["taskbarProcessForground"] = colors.white,
    ["startButtonBackground"] = colors.green,
    ["startButtonForground"] = colors.white,

    -- Applications
    --["darktheme"] = false,
    ["windowBackground"] = colors.white,
    ["windowSurfaceColor"] = colors.lightGray,
    ["windowSurfaceTextColor"] = colors.black,
    ["windowTextColor"] = colors.black,
    ["windowsSecondaryText"] = colors.lightGray,

    ["windowButtonBackground"] = colors.gray,
    ["windowButtonForground"] = colors.white,

    ["desktopBackground"] = colors.cyan,

    -- Contex Menu
    ["menuBackground"] = colors.gray,
    ["menuText"] = colors.white,
    ["menuTextSecondary"] = colors.lightGray,

    ["userInputBackground"] = colors.gray,
    ["userInputTextColor"] = colors.white,
    ["userInputPlaceholder"] = colors.lightGray,
}

    themesList[1] = classictheme
    --table.insert(themesList, classictheme)

    if fs.exists("/system/config/themes/") == false then
        fs.makeDir("/system/config/themes/")
    end

    local systemConfigPath = fs.list("/system/config/themes/")
    for i = 1, #systemConfigPath do
        if not fs.exists(fs.combine("/system/config/themes/", systemConfigPath[i])) then break end
        local file = fs.open(fs.combine("/system/config/themes/", systemConfigPath[i]), "r")
        local text = file.readAll()
        local data = textutils.unserialise(tostring(text))
        file.close()
        table.insert(themesList, data)
    end
    
    return themesList
end

function config.getTheme(configItem)
    local allThemes = config.getAllThemes()
    for i = 1, #allThemes do
        if allThemes[i].name == configItem then
            return allThemes[i]
        end
    end
    return nil
end

function config.getCurrentTheme()
    configS = config.getSystemConfig()
    if configS["apperance"].theme == nil then return nil end
    local theme = config.getTheme(configS["apperance"].theme)
    return theme
end

--(config["apperance"].theme

--[[function config.setConfigSetting(rootSystem, catagory, key, value)
    local config = config.getSystemConfig(rootSystem)
    config[catagory][key] = value
    config.setSystemConfig(rootSystem)
end]]
return config