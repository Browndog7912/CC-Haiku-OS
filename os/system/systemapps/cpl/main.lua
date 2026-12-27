local basalt = require("/apis/basalt")
local main = basalt.getMainFrame()
local config = require("/system/apis/config")
local dialog = require("/system/apis/dialog")
local theme = require("/system/apis/theme")

colorpal = {
    windowback=theme.getColor("windowBackground", colors.white),
    windowforg=theme.getColor("windowTextColor", colors.black),
    userInputBackground=theme.getColor("userInputBackground", colors.gray),
    userInputTextColor=theme.getColor("userInputTextColor", colors.white),
    userInputPlaceholder=theme.getColor("userInputPlaceholder", colors.white),
    buttonback=theme.getColor("windowButtonBackground", colors.gray),
    buttonforg=theme.getColor("windowButtonForground", colors.white),
    surfaceback=theme.getColor("windowSurfaceColor", colors.lightGray),
    surfaceforg=theme.getColor("windowSurfaceTextColor", colors.black),
    buttonsel = theme.getColor("primary", colors.blue),
    lightText=theme.getColor("windowSecondaryText", colors.gray),
    surflightText=theme.getColor("surfaceLightText", colors.gray),
    primary=theme.getColor("primary", colors.blue),
    primaryForg=theme.getColor("primaryForg", colors.white),
}

local sidebar = main:addFrame({
    x = 1,
    y = 1,
    width = 12,
    height = "{parent.height}",
    background = colorpal.surfaceback
})

content = main:addFrame({
    x = 13,
    y = 1,
    width = "{parent.width - 12}",
    height = "{parent.height}",
    background = colors.white,
    scrollable=true,
})


function cardButton(title, desc, cx, cy, wid, heigh, callback)
    local themeButtonFrame = content:addFrame({
        x = cx,
        y = cy,
        width=wid,
        height = heigh,
        background = colorpal.surfaceback,
    })
    local themeButton = themeButtonFrame:addButton({
        text = "",
        x = 1, y = 1,
        width=basalt.fill(),
        height=basalt.fill(),
        background = colorpal.surfaceback,
        foreground = colorpal.surfaceforg,
    }):onClick(callback)
    themeButtonFrame:addLabel({
        x = 1,
        y = 1,
        text = title,
        foreground = colorpal.surfaceforg,
    })
    themeButtonFrame:addLabel({
        x = "{parent.width - 1}",
        y = 1,
        text = string.char(26),
        foreground = colorpal.surfaceforg,
    })
    themeButtonFrame:addLabel({
        x = 1,
        y = 2,
        text = desc,
        foreground = colorpal.surflightText,
    })
end

function createAppearancePage()
    cardButton("Theme", "Change the look and fell of Haiku OS", 2, 2, "{parent.width - 2}", 3, createThemePage)
    cardButton("Taskbar", "Change how the taskbar looks", 2, 6, "{parent.width - 2}", 3, createTaskbarPage)
    cardButton("Start Menu", "Change how the startmenu looks", 2, 10, "{parent.width - 2}", 3, createStartMenuPage)
    cardButton("Desktop and Wallpaper", "Change how desktop looks", 2, 14, "{parent.width - 2}", 3, createThemePage)
end


function createThemePage()

    themeColorsConfig = config.getAllThemes()

    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
    })

    themenum = 1

    content:addLabel({
        name = "",
        x = 2,
        y = 2,
        width = 17,
        height = 1,
        z = 0,
        visible = true,
        disabled = false,
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
        text = "Theme"
    })

    function drawVisual()
        visuallisation = content:addProgram({
            x = 2,
            y = 4,
            width = "{parent.width - 2}",
            height = "{parent.height - 6}",
            background = colors.blue,
            env = { allThemeColors = themeColorsConfig, currcolortheme = themeColorsConfig[themenum] },
        })

        visuallisation:execute("/system/systemapps/cpl/themevisu.lua")
    end

    -- <- -> Buttons
    content:addButton({
        x = 2,
        y = "{parent.height - 2}",
        text = string.char(17),
        width = 3,
        height = 3,
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
    }):onClick(function()
        prevTheme()
    end)

    content:addButton({
        x = "{parent.width - 3}",
        y = "{parent.height - 2}",
        text = string.char(16),
        width = 3,
        height = 3,
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
    }):onClick(function()
        nextTheme()
    end)

    -- Title
    themeNameText = content:addButton({
        x = 5,
        y = "{parent.height - 1}",
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
        width = "{parent.width - 8}",
        height = 1,
        text = "< This should have disapeard right now! >",
        disabled = true
    })

    content:addButton({
        x = "{math.floor(parent.width / 2 - 3 )}",
        y = "{parent.height}",
        text = "Apply",
        width = 7,
        height = 1,
    }):onClick(function()
        applyTheme()
    end)
    
    themeNameText:setStateStyle("disabled",{
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
    })

    drawVisual()

    themenum = 1
    themeNameText.text = themeColorsConfig[1].name

    function nextTheme()
        if themeColorsConfig[themenum + 1] == nil then return end
        themenum = themenum + 1
        visuallisation:destroy()
        drawVisual()
        themeNameText.text = themeColorsConfig[themenum].name
    end

    function prevTheme()
        if themeColorsConfig[themenum - 1] == nil then return end
        themenum = themenum - 1
        visuallisation:destroy()
        drawVisual()
        themeNameText.text = themeColorsConfig[themenum].name
    end
    
    function applyTheme()
        systemconfig = config.getSystemConfig(false) 
        systemconfig["apperance"]["theme"] = themeColorsConfig[themenum].name
        config.setSystemConfig(systemconfig, false)
        themeNameText.text = "Done"
    end

end

function createTaskbarPage()
    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
    })

    content:addLabel({
        name = "",
        x = 2,
        y = 2,
        width = 17,
        height = 1,
        z = 0,
        visible = true,
        disabled = false,
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
        text = "Taskbar"
    })
end

function createStartMenuPage()
    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
    })

    content:addLabel({
        name = "",
        x = 2,
        y = 2,
        width = 17,
        height = 1,
        z = 0,
        visible = true,
        disabled = false,
        foreground = colorpal.windowforg,
        background = colorpal.windowback,
        text = "Start Menu"
    })
end

function createAboutPage()
    content:addLabel(
        {
            x = 2,
            y = 2,
            foreground = colorpal.windowforg,
        background = colorpal.windowback,
            text = "Haiku OS"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 3,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "with Haiku Desktop Enviorment v1"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 5,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "2026 JMC Co."
        }
    )
end

function createUpdatePage()
    content:addLabel(
        {
            x = 2,
            y = 2,
            foreground = colors.red,
            text = "Unsupported"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 4,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "Update is not supported, it is not "
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 5,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "working and will be made soon and "
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 6,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "be working."
        }
    )
end

function createPeripheralsPage()
    content:addLabel(
        {
            x = 2,
            y = 3,
            foreground = colorpal.windowforg,
            background = colorpal.windowback,
            text = "Device Manager"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 4,
            foreground = colorpal.lightText,
            background = colorpal.windowback,
            text = "The device manager lets your manage"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 5,
            foreground = colorpal.lightText,
            background = colorpal.windowback,
            text = "devices connected to your computer, "
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 6,
            foreground = colorpal.lightText,
            background = colorpal.windowback,
            text = "and to change any settings of your"
        }
    )
    content:addLabel(
        {
            x = 2,
            y = 7,
            foreground = colorpal.lightText,
            background = colorpal.windowback,
            text = "devices."
        }
    )

    content:addButton({
        text = "Device Manager",
        y = 7,
        x = 21,
        width = 16,
        height = 1,
        background = colorpal.buttonback,
        foreground = colorpal.buttonforg,
    }):onClick(function()
        local process = require("/system/apis/process")
        process.startWindowProcess("devman")
    end)
    
end

function createAppsPage()
    content:addLabel(
        {
            x = 2,
            y = 2,
            foreground = colors.black,
            text = "Apps"
        }
    )

    cardButton("Installed Apps", "Uninstall or see installed apps", 2, 3, "{parent.width - 2}", 3, createInstalledAppsPage)
    cardButton("File Types", "Change default apps for files", 2, 7, "{parent.width - 2}", 3, createFileTypesMenu)
    
end

function getTableKeys(tab)
    local keyset = {}
    for k, v in pairs(tab) do
        keyset[#keyset + 1] = k
    end
    return keyset
end

function createUsersPage()
    local file = fs.open("/system/config/users.config", "r")
    if not file then return end
    local fileContent = textutils.unserialise(file.readAll())
    file.close()
    local usersList = getTableKeys(fileContent["auth"]["users"])
    content:addLabel(
        {
            x = 2,
            y = 2,
            foreground = colors.black,
            text = "Users"
        }
    )
    local list = content:addList({
        x = 2,
        y = 3,
        width = "{parent.width - 3}",
        height = 12,
        items = usersList,
        background = colorpal.surfaceback,
        foreground = colorpal.surfaceforg,
        selectionBackground = colorpal.primary,
        selectionForeground = colorpal.primaryForg,
    })
    local removeButton = content:addButton({
        x = "{parent.width - 9}",
        y = 16,
        height = 1,
        text = "Remove",
        width = 8,
    }):onClick(function()
        dialog.askPrompt(basalt, "Are you sure?", "Do you want to remove this user? User data will not be removed!", function() 
            local auth = require("/system/apis/auth")
            local result = auth.userdel(list:getSelectedItem())
            dialog.showError(basalt, "User Deleted or not", result)
        end, function() end)
    end)
    local removeButton = content:addButton({
        x = "{parent.width - 15}",
        y = 16,
        height = 1,
        text = "Add",
        width = 5,
    })
    local removeButton = content:addButton({
        x = "{parent.width - 24}",
        y = 16,
        height = 1,
        text = "Modify",
        width = 8,
    })
end


function createInstalledAppsPage()
    local installedApps = getTableKeys(config.getInstalledApps())

    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
        scrollable=true,
    })

    content:addLabel({
        x = 2,
        y = 2,
        foreground = colors.black,
        text = "Installed Apps"
    })

    local list = content:addList({
        x = 2,
        y = 3,
        width = "{parent.width - 3}",
        height = 12,
        items = installedApps,
        background = colorpal.surfaceback,
        foreground = colorpal.surfaceforg,
        selectionBackground = colorpal.primary,
        selectionForeground = colorpal.primaryForg,
    })
    local removeButton = content:addButton({
        x = "{parent.width - 12}",
        y = 16,
        height = 1,
        text = "Uninstall",
        width = 11,
    })
end

function createFileTypesMenu()
    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
    })
    content:addLabel({
        x = 2,
        y = 2,
        foreground = colors.black,
        text = "File Types"
    })
end



local categoryButtons = {}
local current_category = nil

-- Apperance Frame

function showCategory(item)
    _G.settingspage = item.id

    content = main:addFrame({
        x = 13,
        y = 1,
        width = "{parent.width - 12}",
        height = "{parent.height}",
        background = colorpal.windowback,
        scrollable=true,
    })

    if item.id == "appearance" then
        createAppearancePage()
    end
    if item.id == "theme" then
        createThemePage()
    end
    if item.id == "about" then
        createAboutPage()
    end
    if item.id == "update" then
        createUpdatePage()
    end
    if item.id == "peripherals" then
        createPeripheralsPage()
    end
    if item.id == "apps" then
        createAppsPage()
    end
    if item.id == "users" then
        createUsersPage()
    end
end

local categories = {
    {text = "System", id = "system"},
    {text = "Apperance", id = "appearance"},
    {text = "Hardware", id = "peripherals"},
    {text = "Apps", id = "apps"},
    {text = "Users", id = "users"},
    {text = "Advanced", id = "advanced"},
    {text = "Security", id = "security"},
    {text = "Update", id = "update"},
    {text = "About", id = "about"},
}

for index, category in ipairs(categories) do
    local categoryCopy = category
    local button =
        sidebar:addButton(
        {
            x = 1,
            y = index + 2,
            width = 12,
            height = 1,
            text = category.text,
            foreground = colorpal.surfaceforg,
            background = colorpal.surfaceback,
        }
    )
    button:setStateStyle("hover", {background = background, foreground = foreground})
    button:onClick(
        function()
            showCategory(categoryCopy)
        end
    )
    categoryButtons[category.id] = button
end

if categories[1] then
    showCategory(categories[1])
end

basalt.run()
