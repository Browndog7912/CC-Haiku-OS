local basalt = require("/apis/basalt")
local frame = basalt.getMainFrame()
local config = require("/system/apis/config")


function theme(key, fallback)
    local systemConfig = currcolortheme
    if systemConfig[key] == nil then return fallback else return systemConfig[key] end
    return fallback
end

theme = {
    taskbarColor = theme("taskbarBackground", colors.blue), -- colors.blue
    desktopbackground = theme("desktopBackground", colors.lightBlue),  -- colors.lightBlue
    startButtonColor = theme("startButtonBackground", colors.green), -- colors.green
    startButtonForground = theme("startButtonBackground", colors.white), -- colors.white
    clockButtonColor = theme("taskbarClockBackground", colors.cyan), -- colors.cyan
    clockButtonForg = theme("taskbarClockForground", colors.white), -- colors.white
    windowBackground = theme("windowBackground", colors.white), -- colors.white
    windowTitleBar = theme("windowTitleBar", colors.blue), -- colors.blue
    windowTitleBarText = theme("windowTitleBarText", colors.white), -- colors.blue
    windowCloseForground = theme("windowCloseForground", colors.white), --colors.white
    windowCloseButton = theme("windowCloseButton", colors.red), -- colors.red
    windowMinimiseButton = theme("windowMinimiseButton", colors.yellow), --colors.yellow
    windowMinimiseForground = theme("windowMinimiseForground", colors.black),
    windowText = theme("windowTextColor", colors.black), -- colors.black
    windowMuted = theme("windowsSecondaryText", colors.lightGray), --  colors.lightGray
}

frame.background = theme.desktopbackground
local taskbar = frame:addFrame({
    width = "{parent.width}",
    height = 1,
    y = "{parent.height}",
    text = "",
    background = theme.taskbarColor
})
local startButton = taskbar:addButton({
    width = 5,
    height = 1,
    y = 1,
    text = "Start",
    background = theme.startButtonColor,
    forground = theme.startButtonForground,
})

local clockButton = taskbar:addButton({
    width = 8,
    height = 1,
    x = "{parent.width - 7}",
    y = 1,
    text = "12:00 AM",
    background = theme.clockButtonColor,
    forground = theme.clockButtonForg,
})

local frame = basalt.getMainFrame()
local windowFrame = frame:addFrame({
    width = 18,
    height = 6,
    x = 2,
    y = 2,
    background = theme.windowBackground,
})

local titleBar = windowFrame:addFrame({
    width = 18,
    height = 1,
    y = 1,
    background = theme.windowTitleBar,
})

local WindowCloseButton = windowFrame:addButton({
    width = 1,
    height = 1,
    y = 1,
    x = 18,
    text = "X",
    foreground = theme.windowCloseForground,
    background = theme.windowCloseButton,
})

local WindowMinimiseButton = windowFrame:addButton({
    width = 1,
    height = 1,
    y = 1,
    x = 18 - 1,
    text = string.char(22),
    background = theme.windowMinimiseButton,
    foreground = theme.windowMinimiseForground,
})

local WindowTitle = windowFrame:addLabel({
    width = 18 - 2,
    height = 1,
    y = 1,
    x = 1,
    text = "Program",
    foreground = theme.windowTitleBarText,
})

windowFrame:addLabel({
    x = 2,
    y = 3,
    text = "Normal Text",
    foreground = theme.windowText,
})
windowFrame:addLabel({
    x = 2,
    y = 4,
    text = "Muted Text",
    foreground = theme.windowMuted,
})
windowFrame:addButton({
    x = 2,
    y = 5,
    width = 8,
    height = 1,
    text = "Button"
})


basalt.run()