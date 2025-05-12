; Add a universal shortcut for opening apps, and a few other cool things

iniPath := A_ScriptDir . "\config.ini"
F24Remap := true  ; toggle remapping keys F1-F12 to F13-F24
sequenceTriggered := false

; ================================================================

#SingleInstance Force
#Persistent
; #Include %A_ScriptDir%\config_loader.ahk
; #Include %A_ScriptDir%\app_loader.ahk
#Include A:\PlikiAplikacji\Data\Code\autohotkey-scripts\scripts\open_apps_v2\config_loader.ahk
#Include A:\PlikiAplikacji\Data\Code\autohotkey-scripts\scripts\open_apps_v2\app_loader.ahk


; Trigger/leader: [Win] + [F]
#f::
    KeyWait, LWin ; Wait for [Win] to be released
    KeyWait, f ; Wait for [F] to be released
    sequenceTriggered := true
    SetTimer, ResetSequence, -1000  ; Reset after 1 second if no key is pressed
return


appConfigs := LoadINI(iniPath)

; handle function keys
; #Include %A_ScriptDir%\function_key_remap.ahk
#If sequenceTriggered && F24Remap
F1::F24Remap(1)
F2::F24Remap(2)
F3::F24Remap(3)
F4::F24Remap(4)
F5::F24Remap(5)
F6::F24Remap(6)
F7::F24Remap(7)
F8::F24Remap(8)
F9::F24Remap(9)
F10::F24Remap(10)
F11::F24Remap(11)
F12::F24Remap(12)

; wildcard for all other keys
#If sequenceTriggered
*::
    sequenceTriggered := false  ; Reset sequence
    FindApp(A_ThisHotkey, appConfigs)
Return


#If

ResetSequence:  ; reset sequence if no key pressed after 1 second
    sequenceTriggered := false
return

F24Remap(key) {
    global sequenceTriggered
    sequenceTriggered := false  ; Reset sequence
    newKey := key + 12
    Send, {F%newKey%}
    return
}
