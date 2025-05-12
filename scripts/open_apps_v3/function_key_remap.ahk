#Persistent  ; Keep the script running

; Second part: Detect F1-F12 only if Win+F was pressed before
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

#If  ; End conditional hotkey

F24Remap(key) {
    global sequenceTriggered
    sequenceTriggered := false  ; Reset sequence
    newKey := key + 12
    Send, {F%newKey%}
    return
}
