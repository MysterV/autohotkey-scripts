; Load OneGameLauncher format config file
LoadOGLConfig(filePath) {
    configs := []
    
    Loop, Read, %filePath%
    {
        line := A_LoopReadLine
        if (!line || InStr(line, ";") == 1) ; Skip empty lines or comments
            continue
            
        parts := StrSplit(line, "|")
        
        ; Must have at least name and path
        if (parts.Length() < 2)
            continue
        
        config := {}
        config.exe := parts[1]           ; Name in OGL = exe in our format
        config.path := parts[2]          ; Path to executable
        
        ; Handle optional parameters
        if (parts.Length() >= 3 && parts[3])
            config.args := parts[3]
        
        if (parts.Length() >= 4 && parts[4])
            config.workDir := parts[4]
        
        if (parts.Length() >= 5 && parts[5])
            config.coverArt := parts[5]
        
        ; Handle OGL category if present
        if (parts.Length() >= 6 && parts[6]) {
            ; Remove trailing semicolon if present
            category := RTrim(parts[6], ";")
            config.category := category
        }
        
        configs.Push(config)
    }
    
    return configs
}

; Create OGL config file from our app configs
CreateOGLConfigFromAppConfigs(configs, outputPath) {
    FileDelete, %outputPath%
    
    for i, config in configs {
        line := config.exe . "|" . config.path
        
        ; Add optional parameters
        line .= "|" . (config.args ? config.args : "")
        line .= "|" . (config.workDir ? config.workDir : "")
        line .= "|" . (config.coverArt ? config.coverArt : "")
        
        ; Add category if present
        if (config.category)
            line .= "|" . config.category . ";"
        else
            line .= "|;"
            
        FileAppend, %line%`n, %outputPath%
    }
}

; Convert between formats
ConvertMyConfigToOGL(inputPath, oglOutputPath, hotkeysOutputPath) {
    configs := LoadAppConfigs(inputPath)
    CreateOGLConfigFromAppConfigs(configs, oglOutputPath)
    CreateHotkeysConfigFromAppConfigs(configs, hotkeysOutputPath)
    return configs
}
