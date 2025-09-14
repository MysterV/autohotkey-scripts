; [Win] + [F keys]
; Toggle Line Comments
; made by: Myster, ft. ChatGPT for the ToggleInclude function
; version: 2025-07-14
; comment: Simple script that assigns a hotkey to toggle between 2 variants of a line of config inside text files
; e.g. y ouwant to switch a setting on/off without having to go into settings, so you assign it a shortcut
; intended for use with apps that allow for real-time config changes, e.g. EqualizerAPO, Obsidian

#SingleInstance Force
#Persistent
SendMode Input

; lists in form [filepath, A, B]
configs_list := [["A:\PlikiAplikacji\System\EqualizerAPO\config\config.txt", "Include: +piano-switch-channels.txt", "# Include: +piano-switch-channels.txt"], ["A:\PlikiAplikacji\System\EqualizerAPO\config\config.txt", "Include: +piano-speaker.txt", "# Include: +piano-speaker.txt"], ["A:\PlikiAplikacji\System\EqualizerAPO\config\config.txt", "Include: +piano-mic.txt", "# Include: +piano-mic.txt"], ["A:\PlikiAplikacji\System\EqualizerAPO\config\config.txt", "Include: +mic.txt", "# Include: +mic.txt"], ["A:\Docs\Obsidian\Notes\.obsidian\app.json", "propertiesInDocument`": `"visible", "propertiesInDocument`": `"hidden"]]



; [Win] + [F keys]
#F1::ToggleInclude(configs_list[1])
#F2::ToggleInclude(configs_list[2])
#F3::ToggleInclude(configs_list[3])
#F4::ToggleInclude(configs_list[4])
#F5::ToggleInclude(configs_list[5])
#F6::ToggleInclude(configs_list[6])
#F7::ToggleInclude(configs_list[7])
#F8::ToggleInclude(configs_list[8])
#F9::ToggleInclude(configs_list[9])
#F10::ToggleInclude(configs_list[10])
#F11::ToggleInclude(configs_list[11])
#F12::ToggleInclude(configs_list[12])
#F13::ToggleInclude(configs_list[13])
#F14::ToggleInclude(configs_list[14])
#F15::ToggleInclude(configs_list[15])
#F16::ToggleInclude(configs_list[16])
#F17::ToggleInclude(configs_list[17])
#F18::ToggleInclude(configs_list[18])
#F19::ToggleInclude(configs_list[19])
#F20::ToggleInclude(configs_list[20])
#F21::ToggleInclude(configs_list[21])
#F22::ToggleInclude(configs_list[22])
#F23::ToggleInclude(configs_list[23])
#F24::ToggleInclude(configs_list[24])

ToggleInclude(config) {
    if !config
        Return
    file = config[1]
    A = config[2]
    B = config[3]
    FileRead, file_data, file

    ; Toggle line variants
    If InStr(file_data, B)
        file_data := StrReplace(file_data, B, A)
    Else If InStr(file_data, A)
        file_data := StrReplace(file_data, A, B)

    ; Write modified content back to file
    FileDelete, file
    FileAppend, %file_data%, file

    ; Show tooltip with status
    If InStr(file_data, B)
        Tooltip, %B%
    Else If InStr(file_data, A)
        Tooltip, %A%
    Else
        Tooltip
    SetTimer, RemoveTooltip, -2000
    Return
}

RemoveTooltip:
    Tooltip
Return

