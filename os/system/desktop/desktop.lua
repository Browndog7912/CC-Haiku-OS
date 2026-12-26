local args = { ... }
local kernalmain = require("/system/main")
local event = require("/system/apis/event")
local config = require("/system/apis/config")

function theme(key, fallback)
    local theme = config.getCurrentTheme()
    if theme[key] == nil then return fallback else return theme[key] end
    return fallback
end

desktopTheme = {
    desktopBackground=theme("desktopBackground", colors.lightBlue),
}

local termwid, termhigh = term.getSize()
local basalt = require("/apis/basalt")
_G.desktopUIBasalt = basalt
local frame = basalt.getMainFrame()

local wallpaperDisplay = frame:addProgram({
    x = 1,
    y = 1,
    width = "{parent.width}",
    height = "{parent.height - 1}",
})
wallpaperDisplay:execute("/system/wallpaperdisplay")

wallpaperDisplay:onError(function(self, err, trace)
    local dialog = frame:addDialog({
        boxWidth = 32,
        titleBackground = colors.blue,
        titleForeground = colors.white,
        boxBackground = colors.lightGray,
        boxForeground = colors.black,
    })
    dialog:alert("CHILD IS MISBEHAVEING", "Child error: " .. tostring(err))
end)

wallpaperDisplay:onDone(function(self, err, trace)
    local dialog = frame:addDialog({
        boxWidth = 32,
        titleBackground = colors.blue,
        titleForeground = colors.white,
        boxBackground = colors.lightGray,
        boxForeground = colors.black,
    })
    wallpaperDisplay:destroy()
    dialog:alert("DONE")
end)

if args[1] == nil then else
    shell.run(args[1])
end
frame.background = colors.lightBlue --desktopTheme.desktopBackground


basalt.schedule(function()
    kernalmain.run()
end)
basalt.run()