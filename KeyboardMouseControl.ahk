#SingleInstance, Force

global VELOCITY_X := 0
global VELOCITY_Y := 0
global KBMOUSE_ON := 0

global MOUSE_FORCE := 2.75
global MOUSE_RESISTANCE := 0.95


EnableMouseControl(state) {
    global KBMOUSE_ON
    KBMOUSE_ON := state

    if (KBMOUSE_ON == 1) {
        ToolTip("Mouse control enabled")
    }
    else
    {
        ToolTip("Mouse control disabled")

    
    SetTimer(ToolTip, -1000)
}

>^F1::
{
    global KBMOUSE_ON

    if (KBMOUSE_ON == 0) {
        EnableMouseControl(1)
    }
    else {
        EnableMouseControl(0)
    }
}

Accelerate(velocity, pos, neg) {
    if (pos == 0 && neg == 0) {
        return 0
    }
    ; smooth deceleration
    else if (pos + neg == 0) {
        return velocity * 0.666
    }
    ; physics
    else {
        force := MOUSE_FORCE
        resist := MOUSE_RESISTANCE

        ctrlPressed := GetKeyState("Ctrl", "P")
        shiftPressed := GetKeyState("Shift", "P")

        if (ctrlPressed && shiftPressed)
        {
            force := MOUSE_FORCE * .25
            resist := MOUSE_RESISTANCE - .5
        }
        else if (ctrlPressed)
        {
            force := MOUSE_FORCE / 3
            resist := MOUSE_RESISTANCE - .1
        }
        else if (shiftPressed)
        {
            force := MOUSE_FORCE * 2.5
        }        
        
        return velocity * resist + force * (pos + neg)
    }
}

EmulateMouseButton(button := "L") {
    ; If the key is held down, should simulate holding down the mouse key. Otherwise, it's letting up.
    if (InStr(A_ThisHotkey, "Up")) {
        Click(button " Up")
    }
    else {
        Click(button " Down")
    }

    global DRAGGING := false
}


#HotIf (KBMOUSE_ON == 1)
;intercept keyboard keys to move mouse cursor
*PgDn:: return
*Home:: return
*End:: return
*Shift:: return
*Ctrl:: return
*Del:: return

; disable when keys are pressed
~Escape:: EnableMouseControl(0)
~Backspace::EnableMouseControl(0)
~Space::EnableMouseControl(0)
~Tab::EnableMouseControl(0) 

; mouse functionns
*Insert:: EmulateMouseButton()
*Insert Up:: EmulateMouseButton()
*q:: EmulateMouseButton()
*q Up:: EmulateMouseButton()
*e:: EmulateMouseButton("R")
*e Up:: EmulateMouseButton("R")
*PgUp:: EmulateMouseButton("R")
*PgUp Up:: EmulateMouseButton("R")
*w:: EmulateMouseButton("M")
*w Up:: EmulateMouseButton("M")

r::MouseClick("WheelUp", , , 5, 0, "D", "R")
f::MouseClick("WheelDown", , , 5, 0, "D", "R")

MoveCursor() {
    global KBMOUSE_ON

    if (KBMOUSE_ON == 0) {
        return
    }

    LEFT := 0 - GetKeyState("Del", "P")
    DOWN := 0 + GetKeyState("End", "P")            
    UP := 0 - GetKeyState("Home", "P")
    RIGHT := 0 + GetKeyState("PgDn", "P")

    global VELOCITY_X := Accelerate(VELOCITY_X, LEFT, RIGHT)
    global VELOCITY_Y := Accelerate(VELOCITY_Y, UP, DOWN)

    ; enable per-monitor DPI awareness
    RestoreDPI := DllCall("SetThreadDpiAwarenessContext", "ptr", -3, "ptr")

    MouseMove(VELOCITY_X, VELOCITY_Y, 0, "R")
}

SetTimer(MoveCursor, 5)