-- Displays the wallapaper

local function draw()
    term.setBackgroundColor(colors.lightBlue)
    term.clear()
    local image = paintutils.loadImage("/system/assets/bliss.nfp")
    paintutils.drawImage(image, 1,1)
end

draw()
while true do
    local event, a, b, c = os.pullEvent()
    draw()
end