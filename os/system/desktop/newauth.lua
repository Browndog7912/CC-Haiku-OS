local basalt = _G.desktopUIBasalt
local frame = basalt.getMainFrame()
local tx, ty = term.getSize()
local config = require("/system/apis/config")
local auth = require("/system/apis/auth")
local dialog = require("/system/apis/dialog")
local wm = require("/system/apis/wm")
local theme = require("/system/apis/theme")

local theme = {
    background=theme.getColor("windowBackground", colors.white),
    foreground=theme.getColor("windowTextColor", colors.black),
    muted=theme.getColor("windowsSecondaryText", colors.gray),
    surface=theme.getColor("windowSurfaceColor", colors.lightGray),
    surfaceForg=theme.getColor("windowSurfaceTextColor",colors.black),
    primary=theme.getColor("primary", colors.blue),
    primaryForg=theme.getColor("primaryForg", colors.white),
    text=theme.getColor("windowTextColor", colors.white),
    success=theme.getColor("success", colors.green), --theme("success", colors.green), -- success
    danger=theme.getColor("danger", colors.red), --theme("danger", colors.red), -- danger
    border=theme.getColor("border", colors.gray), --theme("border", colors.gray), --border
    pressed=colors.cyan, --theme("btn_clicked", colors.cyan), -- btn_clicked
}

local logInFrame
local windowId, logInFrame = wm.drawWindow(20, 10, math.floor(tx / 2 - 10), math.floor(ty / 2 - 5), "Please Login", true, false, true)
logInFrame:addLabel({
    x = 2,
    y = 3,
    text = "Enter Credentals",
    foreground = theme.foreground,
})

local username = logInFrame:addInput({
    x = 2,
    y = 5,
    width = 18,
    placeholder = "Username",
})

local password = logInFrame:addInput({
    x = 2,
    y = 7,
    width = 18,
    placeholder = "Password",
    replaceChar = "*",
})

function power()
    dialog.showPowerBox(_G.desktopUIBasalt)
end

function submit()
    if not username.text:match("%S") or not password.text:match("%S") then
        --Required
        username:focus()
        return
    end
    local result = auth.login(username.text, password.text)
    if result == "login" then
        logInFrame.visible = false
        logInFrame = nil
		config.initUsersConfig()
        shell.run("/system/desktop/hde.lua")
        --correct
    else
        dialog.showError(basalt, "Invalid Infomation", "The password or username you entered is incorect please try again.")
    end
end

local submitButton = logInFrame:addButton({
    x = 2,
    y = 9,
    background = colors.blue,
    width = 6,
    height = 1,
    text = "Submit",
}):onClick(submit)

local powerButton = logInFrame:addButton({
    x = 10,
    y = 9,
    background = colors.red,
    width = 6,
    height = 1,
    text = "Power",
}):onClick(power)


username:focus()
username:onEnter(function()
    password:focus()
end)
password:onEnter(submit)
