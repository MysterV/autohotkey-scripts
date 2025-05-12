; AppLauncher.ahk - Main script for hotkey-based app launcher with OGL compatibility
#SingleInstance Force
#Persistent

; Import the config loader
#Include %A_ScriptDir%\config_loader.ahk

; Configuration settings
configFilePath := A_ScriptDir . "\config.ini"  ; Your original config
F24Remap := true  ; remap keys F1-F12 to F13-F24

; Load app configurations
appConfigs := InitializeConfigs()

; Trigger/leader: [Win] + [F]
#f::  
    KeyWait, LWin  ; Wait for [Win] to be released
    KeyWait, f     ; Wait for [F] to be released
    
    ; Monitor for a keypress after Win+F
    fKeyPressed := false
    BlockInput, On
    
    ; First check for function keys specifically
    KeyWait, 0, D T1  ; Wait for any key with 1 second timeout
    if ErrorLevel  ; Timeout occurred, no key was pressed
    {
        BlockInput, Off
        return
    }
    
    ; Check if a function key was pressed
    Loop, 12
    {
        fKey := "F" . A_Index
        if (GetKeyState(fKey, "P"))
        {
            F24Remap(A_Index)
            fKeyPressed := true
            break
        }
    }
    
    ; If no function key was pressed, try to capture regular key
    if (!fKeyPressed)
    {
        Input, keyPressed, L1 T0.1, {Esc}  ; Short timeout since we already detected a keypress
        BlockInput, Off
        
        if (keyPressed != "")
            FindApp(keyPressed, appConfigs)
    }
    else
    {
        BlockInput, Off
    }
return


; Function to find and launch an app based on keybind
FindApp(keybind, appConfigs) {
    ; Loop through the app configurations
    for index, app in appConfigs {
        if (keybind = app.key) {
            appExe := app.exe
            appPath := app.path
            appArgs := app.args
           
            ; set working directory
            if (app.workDir) {
                SetWorkingDir, % app.workDir
            }
           
            ; if justRun=true, skip checks and start new instance
            if (app.justRun = true) {
                if (app.args) {
                    Run, %appPath% %appArgs%
                } else {
                    Run, %appPath%
                }
           
            ; focus window if it's running, start if not
            } else {
                IfWinNotExist, ahk_exe %appExe%
                {
                    if (app.args) {
                        Run, %appPath% %appArgs%
                    } else {
                        Run, %appPath%
                    }
                }
                if (app.exe) {
                    WinWait, ahk_exe %appExe%
                    WinActivate, ahk_exe %appExe%
                }
            }
            break
        }
    }
    return
}


; Function to handle F24 remapping
F24Remap(key) {
    global F24Remap
    if F24Remap {
        newKey := key + 12
        Send, {F%newKey%}
    } else {
        Send, {F%key%}
    }
}


; Create tray menu for conversions and options
Menu, FileMenu, Add, Convert Config to OGL Format, HandleConvertToOGL
Menu, Tray, Add, Show Menu, ShowMenu
Menu, Tray, Default, Show Menu

; Menu handler functions
ShowMenu() {
    Menu, FileMenu, Show
}

HandleConvertToOGL() {
    ConvertMyConfigToOGL(configFilePath, oglConfigPath, hotkeysConfigPath)
    MsgBox, Conversion complete! Reloading script...
    Reload
}

