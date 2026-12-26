local basalt = require("/apis/basalt")
local main = basalt.getMainFrame()
local uihelpers = require("/system/apis/uihelpers")
local config = require("/system/apis/config")
local dialog = require("/system/apis/dialog")
local processAPI = require("/system/apis/process")
event = require("/system/apis/event")

local hx, hy = term.getSize()

function theme(key, fallback)
    local theme = config.getCurrentTheme()
    if theme[key] == nil then return fallback else return theme[key] end
    return fallback
end

-- Colors
local colorsTheme = {
    background=theme("windowBackground", colors.white),
    foreground=theme("windowTextColor", colors.black),
    muted=colors.gray,
    surface=colors.lightGray,
    primary=colors.blue,
    text=colors.white,
    pressed=colors.cyan,
    border=colors.gray,
    toolbarforground=colors.white,
}

main:setBackground(colorsTheme.background)

-- ///////////// --
-- // Toolbar // --
-- ///////////// --
local toolbar = main:addFrame({
    x=1, 
    y=1, 
    width="{parent.width}", height=2,
    background=colorsTheme.background,
})

toolbar:addFrame({
    x=1, y=1, width="{parent.width}", height=1,
    background=colorsTheme.border, 
    disabled=true,
})

local function toolbarButton(x, width, text, callback)
    local button = toolbar:addButton({
        x=x,
        y=1, 
        width=width, 
        height=1, 
        text=text,
        foreground=colorsTheme.toolbarforground, 
        background=colorsTheme.border,
    })
    button:setStateStyle("hover", {background=colorsTheme.primary, foreground=colorsTheme.text})
    button:setStateStyle("pressed", {background=colorsTheme.pressed, foreground=colorsTheme.text})
    button:onClickUp(function(_, mouse_button)
        if mouse_button == 1 then callback() end
    end)
    return button
end

toolbarButton(2, 1, string.char(27), function() end)
toolbarButton(4, 1, string.char(26), function() end)

local rows = {
    { "Iron ingot", 64, "Metals" },
    { "Gold ingot", 24, "Metals" },
    { "Copper ingot", 48, "Metals" },
    { "Diamond", 5, "Gems" },
    { "Emerald", 11, "Gems" },
    { "Coal", 96, "Gems" },
    { "Wheat", 32, "Crops" },
    { "Carrot", 18, "Crops" },
    { "Potato", 27, "Crops" },
    { "Bread", 12, "Food" },
    { "Apple", 7, "Food" },
    { "Steak", 9, "Food" },
}

local nodes = {
    {
        text = "All inventory",
        expanded = true,
        children = {
            {
                text = "Storage",
                areas = { Metals = true, Gems = true },
                children = {
                    { text = "Metals", area = "Metals" },
                    { text = "Gems", area = "Gems" },
                },
            },
            {
                text = "Farm",
                areas = { Crops = true, Food = true },
                children = {
                    { text = "Crops", area = "Crops" },
                    { text = "Food", area = "Food" },
                },dz
            },
        },
    },
}

fileList = main:addTable({
    x = 19,
    y = 3,
    width = 31,
    height = 11,
    columns = {
        { title = "File", minWidth = 10 },
        { title = "Size", width = 6 },
        { title = "Format", width = 5 },
    },
    selectionBackground = colors.blue,
})

local status = main:addLabel({
    x = 2,
    y = 15,
    width = 48,
    text = "Choose a category or inventory row.",
    foreground = colors.lightGray,
})

local function rowsFor(node)
    local filtered = {}
    for _, row in ipairs(rows) do
        if not node.area and not node.areas
            or node.area == row[3]
            or node.areas and node.areas[row[3]]
        then
            filtered[#filtered + 1] = row
        end
    end
    return filtered
end

local function getPath(path)
    files = fs.list(path)
    local tablePath = {}
    for i = 1, #files do
        if fs.isDir(fs.combine(path, files[i])) == true then
            table.insert(tablePath, {files[i], "--", "DIR", fs.combine(path, files[i])})
        end
    end
    for i = 1, #files do
        if fs.isDir(fs.combine(path, files[i])) == false then
            table.insert(tablePath, {files[i], tostring(fs.getSize(fs.combine(path, files[i]))), "FILE", fs.combine(path, files[i])})
        end
    end
    return tablePath
end

function editSelected()
    local listSelectedItem = fileList:getSelectedRow()[4]
    local file = listSelectedItem
    if not fs.exists(file) then return end
    processAPI.startWindowProcess("edit", file)
end

fileList:onSort(function(self, column, ascending)
    status.text = "Sorted column " .. column
        .. (ascending and " ascending" or " descending")
end)

currentPath = "/"

uihelpers.onDoubleClick(fileList, function(_, button)
    if fileList:getSelectedRow() == nil then return end
    if fileList:getSelectedRow()[3] == "DIR" then
        local listSelectedItem = fileList:getSelectedRow()[4]
        navagateToPath(listSelectedItem)
    else
        editSelected()
    end
end, 0.40)

main:addButton({
    x = 40,
    y = 17,
    width = 10,
    text = "system",
}):onClick(function()
    navagateToPath("/system")
end)

--[[main:addButton({
    x = 40,
    y = 17,
    width = 10,
    text = "Exit",
}):onClick(function()
    basalt.stop()
end)]]


function navagateToPath(path)
    currentPath = path
    fileList:setData(getPath(path))
end

currentPath = "/"
navagateToPath("/")
basalt.run()

basalt.run()