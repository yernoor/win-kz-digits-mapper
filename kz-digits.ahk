#Requires AutoHotkey v2.0
#SingleInstance Force

; Right Alt + number row types what the English (US) layout would, with or without Shift.
; SCxxx = physical key, so the active layout doesn't matter.
US(plain, shifted) => SendText(GetKeyState("Shift") ? shifted : plain)

*>!SC029::US("``", "~")
*>!SC002::US("1", "!")
*>!SC003::US("2", "@")
*>!SC004::US("3", "#")
*>!SC005::US("4", "$")
*>!SC006::US("5", "%")
*>!SC007::US("6", "^")
*>!SC008::US("7", "&")
*>!SC009::US("8", "*")
*>!SC00A::US("9", "(")
*>!SC00B::US("0", ")")
*>!SC00C::US("-", "_")
*>!SC00D::US("=", "+")
