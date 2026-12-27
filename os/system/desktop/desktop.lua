local args = { ... }
local kernalmain = require("/system/apis-register")
local event = require("/system/apis/event")
local config = require("/system/apis/config")
local theme = require("/system/apis/theme")

desktopTheme = {
    desktopBackground=theme.getColor("desktopBackground", colors.lightBlue),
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