#Requires AutoHotkey v2.0
#SingleInstance Force
#UseHook

global hidden := false

global cursorIds := [
    32512, ; Normal
    32513, ; IBeam
    32514, ; Wait
    32515, ; Cross
    32516, ; Up
    32640,
    32641,
    32642,
    32643,
    32644,
    32645,
    32646,
    32648, ; No
    32649, ; Hand
    32650, ; AppStarting
    32651  ; Help
]

OnExit(RestoreCursor)

!Pause::ToggleCursor()
!VK13::ToggleCursor
!SC045::ToggleCursor()

!+Pause::RestoreCursor()
!+VK13::RestoreCursor()
!+SC045::RestoreCursor()

ToggleCursor(*) {
    global hidden

    if hidden {
        RestoreCursor()
    } else {
        HideCursor()
        hidden := true
    }
}

HideCursor() {
    global cursorIds

    for id in cursorIds {
        hBlank := CreateBlankCursor()
        DllCall("SetSystemCursor", "ptr", hBlank, "uint", id)
    }
}

CreateBlankCursor() {
    andMask := Buffer(128,0xFF)
    xorMask := Buffer(128,0x00)

    return DllCall(
        "CreateCursor",
        "ptr", 0,
        "int", 0,
        "int", 0,
        "int", 32,
        "int", 32,
        "ptr", andMask.Ptr,
        "ptr", xorMask.Ptr,
        "ptr"
    )
}

RestoreCursor(*) {
    global hidden
    DllCall("SystemParametersInfo", "uint", 0x57, "uint", 0, "ptr", 0, "uint", 0)
    hidden := false
}