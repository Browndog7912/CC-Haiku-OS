local fileList = {
    ["FilesDownload"] = {
        {"/startup.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/startup.lua"},
        {"/system/userdel.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/userdel.lua"},
        {"/system/useradd.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/useradd.lua"},
        {"/system/sudo.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/sudo.lua"},
        {"/system/shutdown.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/shutdown.lua"},
        {"/system/shell.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/shell.lua"},
        {"/system/screenfetch.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/screenfetch.lua"},
        {"/system/restart.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/restart.lua"},
        {"/system/newtab.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/newtab.lua"},
        {"/system/apis-register.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis-register.lua"},
        {"/system/login.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/login.lua"},
        {"/system/gist.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/gist.lua"},
        {"/system/config.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/config.lua"},
        {"/system/clock.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/clock.lua"},
        {"/system/calc.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/calc.lua"},
        {"/system/apis/config.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/config.lua"},
        {"/system/apis/dialog.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/dialog.lua"},
        {"/system/apis/driver.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/driver.lua"},
        {"/system/apis/event.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/event.lua"},
        {"/system/apis/kernal.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/kernal.lua"},
        {"/system/apis/process.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/process.lua"},
        {"/system/apis/progenv.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/progenv.lua"},
        {"/system/apis/startmenu.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/startmenu.lua"},
        {"/system/apis/taskbar.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/taskbar.lua"},
        {"/system/apis/uihelpers.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/uihelpers.lua"},
        {"/system/apis/wm.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/apis/wm.lua"},
        {"/system/desktop/desktop.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/desktop/desktop.lua"},
        {"/system/desktop/hde.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/desktop/hde.lua"},
        {"/system/desktop/newauth.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/desktop/newauth.lua"},
        {"/system/systemapps/calculator/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calculator/app.config"},
        {"/system/systemapps/calculator/calculator_logic.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calculator/calculator_logic.lua"},
        {"/system/systemapps/calculator/main.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calculator/main.lua"},

        {"/system/systemapps/calendar/main.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calendar/main.lua"},
        {"/system/systemapps/calendar/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calendar/app.config"},
        {"/system/systemapps/calendar/calendar_logic.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/calendar/calendar_logic.lua"},

        {"/system/systemapps/cpl/main.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/cpl/main.lua"},
        {"/system/systemapps/cpl/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/cpl/app.config"},

        {"/system/systemapps/edit/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/edit/app.config"},

        {"/system/systemapps/files/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/files/app.config"},
        {"/system/systemapps/files/main.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/files/main.lua"},

        {"/system/systemapps/notepad/main.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/notepad/main.lua"},
        {"/system/systemapps/notepad/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/notepad/app.config"},

        {"/system/systemapps/shell/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/shell/app.config"},

        {"/system/systemapps/paint/app.config", "https://browndog7912.github.io/CC-Haiku-OS/os/system/systemapps/paint/app.config"},

        {"/boot/init.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/boot/init.lua"},
        {"/boot/bootloader.lua", "https://browndog7912.github.io/CC-Haiku-OS/os/boot/bootloader.lua"},

    }
}


local file = fs.open("files.config", "w")
file.write(textutils.serialise(fileList))
file.close()