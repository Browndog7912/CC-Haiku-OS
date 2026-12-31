-- Make HaikuOS's Shell the main shell api
shell.exit()
_G.osbooting = true
os.run({}, "/system/shell.lua")