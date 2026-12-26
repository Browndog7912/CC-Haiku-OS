-- Dialog Service
local termwid, termhigh = term.getSize()
local wm = require("/system/apis/wm")
local config = require("/system/apis/config")
dialog = {}

function theme(key, fallback)
    local theme = config.getCurrentTheme()
    if theme[key] == nil then return fallback else return theme[key] end
    return fallback
end

dialogTheme = {
    windowTitleBar=theme("windowTitleBar", colors.blue),
    windowTitleBarText=theme("windowTitleBarText", colors.white),
    windowCloseButton=theme("windowCloseButton", colors.red),
    windowMinimiseButton=theme("windowMinimiseButton", colors.yellow),
    windowMaximizeButton=theme("windowMaximizeButton", colors.green),
    windowMinimiseForground=theme("windowMinimiseForground", colors.black),
    windowMaximizeForground=theme("windowMaximizeForground", colors.white),
    windowMaximizeForground=theme("windowCloseForground", colors.white),
    windowBackground=theme("windowBackground", colors.white),
    windowTextColor=theme("windowTextColor", colors.black),
    userInputBackground=theme("userInputBackground", colors.gray),
    userInputTextColor=theme("userInputTextColor", colors.white),
    userInputPlaceholder=theme("userInputPlaceholder", colors.white),
    windowButtonBackground=theme("windowButtonBackground", colors.gray),
    windowButtonForground=theme("windowButtonForground", colors.white),

    welcomeBackground=theme("welcomeBackground", colors.cyan),
    welcomeTopBar=theme("welcomeTopBar", colors.blue),
    welcomeText=theme("welcomeText", colors.white),
    welcomeForground=theme("welcomeForground", colors.white),
}

function dialog.showRunBox(basalt)
    local frame = basalt.getMainFrame()
    local windowId, runFrame = wm.addDrgWindowFrame(32, 4, 2, termhigh - 5, "Run", true, false, false)
    runFrame.backgroud = colors.white

    runFrame:addLabel({
        text = "Open: ",
        x = 2,
        y = 2,
        foreground = dialogTheme.windowTextColor,
    })

    local input = runFrame:addInput({
        x = 8,
        y = 2,
        width = 20,
        placeholder = "Run Program Here",
        foreground = dialogTheme.userInputTextColor,
        background = dialogTheme.userInputBackground,
    })
    
    local submitButton = runFrame:addButton({
        x = 29,
        y = 2,
        width = 3,
        height = 1,
        text = "Run",
        foreground = dialogTheme.windowButtonForground,
        background = dialogTheme.windowButtonBackground,
    })

    submitButton:onClick(function(self, mouseButton, x, y)
        dialog.showError(_G.desktopUIBasalt, "Unsupported", "This feature is not working yet!")
    end)
end

function dialog.showPowerBox(basalt)
    local termwid, termhigh = term.getSize()
    local frame = basalt.getMainFrame()
    local id, powerFrame = wm.addDrgWindowFrame(20, 5, 5, termhigh - 17, "Turn of computer", true)
    powerFrame.background = dialogTheme.welcomeBackground
    local bottomBar = powerFrame:addFrame({
        width = 20,
        height = 1,
        y = 4,
        background = dialogTheme.welcomeTopBar
    })
    
    local cancelButton = bottomBar:addButton({
        x = 14,
        y = 1,
        width = 6,
        height = 1,
        text = "Cancel",
    })

    local shutdownButton = powerFrame:addButton({
        x = 3,
        y = 2,
        width = 8,
        height = 1,
        background = colors.red,
        text = "Shutdown",
    }):onClick(function()
        os.shutdown()
    end)

    local restartButton = powerFrame:addButton({
        x = 12,
        y = 2,
        width = 7,
        background = colors.green,
        height = 1,
        text = "Restart",
    }):onClick(function()
        os.reboot()
    end)
    cancelButton:onClick(function(self, mouseButton, x, y)
        powerFrame:destroy()
    end)
end


function dialog.showError(basalt, title, message) 
    local frame = basalt.getMainFrame()
    local dialog = frame:addDialog({
        boxWidth = 32,
        titleBackground = dialogTheme.windowTitleBar,
        titleForeground = dialogTheme.windowTitleBarText,
        boxBackground = dialogTheme.windowBackground,
        boxForeground = dialogTheme.windowTextColor,
    })
    dialog:alert(title, message)
end

function dialog.showInfo(title, message)
    local basalt = _G.desktopUIBasalt 
    local frame = basalt.getMainFrame()
    local dialogS = frame:addDialog({
        boxWidth = 32,
        titleBackground = dialogTheme.windowTitleBar,
        titleForeground = dialogTheme.windowTitleBarText,
        boxBackground = dialogTheme.windowBackground,
        boxForeground = dialogTheme.windowTextColor,
    })
    dialogS:alert(title, message)
end

function dialog.confirm(title, message) 
    local basalt = _G.desktopUIBasalt
    local frame = basalt.getMainFrame()
    local dialogN = frame:addDialog({
        boxWidth = 32,
        titleBackground = dialogTheme.windowTitleBar,
        titleForeground = dialogTheme.windowTitleBarText,
        boxBackground = dialogTheme.windowBackground,
        boxForeground = dialogTheme.windowTextColor,
    })
    dialogN:confirm(title, message, function(yes)
        if yes then return true else return false end
    end)
end

function dialog.showFilePicker(title, message) 
    local basalt = _G.desktopUIBasalt
    local frame = basalt.getMainFrame()
    local desktopwidth, desktopheight = frame:getSize()
    wm.drawWindow(32, 20, 5, 5, 5, "Dialog", true, false, false)
end

function dialog.askPrompt(basalt, title, message)
    local frame = basalt.getMainFrame()
    local askPromptDialog = frame:addDialog({
            boxWidth = 32,
            titleBackground = colors.blue,
            boxBackground = colors.white,
            boxForeground = colors.black,
        })
        askPromptDialog:confirm(title, message, function(yes)
            if yes == true then
                return true
            end
            return false
        end)
        askPromptDialog:focus()
end

function logoutofuser()
    local basalt = _G.desktopUIBasalt
    local frame = basalt.getMainFrame()
    local askPromptDialog = frame:addDialog({
        boxWidth = 32,
        titleBackground = colors.blue,
        boxBackground = colors.white,
        boxForeground = colors.black,
    })
    askPromptDialog:confirm("Log out ".._G.osProductName, "Logout of the user?", function(yes)
        if yes == true then
            _G.desktopUIBasalt.stop()
            os.shutdown()
        end
    end)
    askPromptDialog:focus()
end

function dialog.init()
    -- Placeholder for things to come!
end

return dialog