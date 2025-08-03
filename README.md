# AutoHotKey Keyboard Mouse Control
AutoHotkey script with bindings to control the mouse with the keyboard. This was inspired by [4strid/mouse-control.autohotkey](https://github.com/4strid/mouse-control.autohotkey/blob/master/README.md) but was updated. The original script could not run in AutoHotKey Version 2. I also preferred mapping my own keys.

## Why use a mouse control script?
This is my implementation of a hardware mouse, in software. I have pain in my right shoulder and use of the keyboard can alliavte some of the should pain associated with using a mouse.

## Modes of Input
This program has modes of input, allowing the keys to *sometimes* drive the mouse, and
sometimes drive the keyboard (inspired by the text editor Vim). There's "Normal mode"
where the keys behave normally and "Keyboard Mouse mode" intercepting keys to move and control
the mouse instead.

Right `Ctrl + F1` toggles the mode
`Escape` disables mouse mode

### Mouse mode

- `Home`, `End`, `Del` `PgDn` move the mouse
- `q` or `Ins` left click
- `w` or `PgUp` right click
- `e` middle click
- `f` scroll down
- `r` scroll up
- `Escape` disable Mouse mode
- Holding `Ctrl` slows down the mouse
- Holding `Shift` speeds up the mouse
- Holding `Ctrl+Shift` slows down the mouse more

### Normal mode

Acts like a normal keyboard.

`Escape` or toggling out with `Right Ctrl + F1`