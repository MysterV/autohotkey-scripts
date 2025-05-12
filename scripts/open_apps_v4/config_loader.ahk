; ConfigLoader.ahk - Configuration loading functionality

; Default file paths
; global iniPath := A_ScriptDir . "\config.ini"
global iniPath := "A:\PlikiAplikacji\Data\Code\autohotkey-scripts\scripts\open_apps_v2\config.ini"
global oglPath := A_ScriptDir . "\ogl_config.txt"
global hotkeysConfigPath := A_ScriptDir . "\hotkeys_config.ini"
; INI format
#Include A:\PlikiAplikacji\Data\Code\autohotkey-scripts\scripts\open_apps_v2\config_loader.ahk
; OneGameLauncher format
#Include %A_ScriptDir%\load_config_ogl.ahk

; Merge hotkey configuration with loaded app configs
MergeHotkeyConfig(configs, hotkeyFilePath) {
    IniRead, sections, %hotkeyFilePath%
    
    Loop, Parse, sections, `n
    {
        section := A_LoopField
        
        ; Get app name (should match the exe name in OGL config)
        IniRead, appName, %hotkeyFilePath%, %section%, appName, ERROR
        if (appName = "ERROR")
            continue
            
        ; Find matching app in configs
        for i, config in configs {
            if (config.exe = appName) {
                ; Add hotkey and custom properties
                IniRead, key, %hotkeyFilePath%, %section%, key, ERROR
                if (key != "ERROR") {
                    ; Support for function keys and modifiers
                    config.key := key
                }
                    
                IniRead, justRun, %hotkeyFilePath%, %section%, justRun, false
                config.justRun := (justRun = "true")
                
                ; Add any other custom properties here as needed
                break
            }
        }
    }
}


; Create hotkeys config file from our app configs
CreateHotkeysConfigFromAppConfigs(configs, outputPath) {
    FileDelete, %outputPath%
    
    for i, config in configs {
        if (!config.key)
            continue
            
        section := "App" . i
        FileAppend, [%section%]`n, %outputPath%
        FileAppend, appName=%config.exe%`n, %outputPath%
        FileAppend, key=%config.key%`n, %outputPath%
        
        if (config.justRun)
            FileAppend, justRun=true`n, %outputPath%
        else
            FileAppend, justRun=false`n, %outputPath%
            
        FileAppend, `n, %outputPath%
    }
}


; Parse hotkey string to support modifiers and function keys
ParseHotkeyString(keyStr) {
    ; Start with empty string
    result := ""
    
    ; Check for modifiers in the string and add them to the result
    if (InStr(keyStr, "ctrl") || InStr(keyStr, "c+"))
        result .= "^"
    if (InStr(keyStr, "alt") || InStr(keyStr, "a+"))
        result .= "!"
    if (InStr(keyStr, "shift") || InStr(keyStr, "s+"))
        result .= "+"
    if (InStr(keyStr, "win") || InStr(keyStr, "w+"))
        result .= "#"
    
    ; Extract the actual key (last part after any + symbols)
    if (InStr(keyStr, "+")) {
        parts := StrSplit(keyStr, "+")
        actualKey := parts[parts.Length()]
    } else {
        actualKey := keyStr
    }
    
    ; Handle function keys (F1-F12)
    if (RegExMatch(actualKey, "i)^f(1[0-2]|[1-9])$"))
        result .= actualKey
    ; Handle regular keys
    else if (StrLen(actualKey) == 1)
        result .= actualKey
    ; Handle named keys (like Space, Tab, etc.)
    else
        result .= actualKey
    
    return result
}

; Initialize configs based on available files
InitializeConfigs() {
    global iniPath, oglPath, hotkeysConfigPath
    
    ; Try to load configs in order of preference
    if (FileExist(iniPath)) {
        ; Load from existing personal config
        configs := LoadAppConfigs(iniPath)
    } else if (FileExist(oglPath)) {
        ; Load from OGL config format
        configs := LoadOGLConfigFile(oglPath)
        
        ; Load and merge hotkey data if available
        if (FileExist(hotkeysConfigPath)) {
            MergeHotkeyConfig(configs, hotkeysConfigPath)
        }
    } else {
        ; No configs found
        MsgBox, No configuration files found!
        configs := []
    }
    
    return configs
}
