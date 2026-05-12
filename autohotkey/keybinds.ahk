#Requires AutoHotkey v2.0
#SingleInstance

; ---------- Prevent CapsLock from enabling caps ----------
SetCapsLockState "AlwaysOff"


; ---------- CapsLock tap = Escape ----------
CapsLock::Esc


; ---------- Hyper key app launcher (Caps + key) ----------

; Caps + C → Docker Desktop
CapsLock & c::{
    if WinExist("ahk_exe Docker Desktop.exe")
        WinActivate
    else
        Run "Docker Desktop.exe"
}

; Caps + E → Cursor
CapsLock & e::{
    if WinExist("ahk_exe Cursor.exe")
        WinActivate
    else
        Run "Cursor.exe"
}

; Caps + T → Terminal
CapsLock & t::{
    if WinExist("ahk_exe WindowsTerminal.exe")
        WinActivate
    else
        Run "wt.exe"
}

; Caps + V → GitHub Desktop
CapsLock & v::{
    if WinExist("ahk_exe GitHubDesktop.exe")
        WinActivate
    else
        Run "GitHubDesktop.exe"
}

; Caps + W → Slack
CapsLock & w::{
    if WinExist("ahk_exe slack.exe")
        WinActivate
    else
        Run "slack.exe"
}

; Caps + S → Chrome
CapsLock & s::{
    if WinExist("ahk_exe chrome.exe")
        WinActivate
    else
        Run "chrome.exe"
}

; Caps + F → File Explorer
CapsLock & f::{
    if WinExist("ahk_class CabinetWClass")
        WinActivate
    else
        Run "explorer.exe"
}

; Caps + N → Notion
CapsLock & n::{
    if WinExist("ahk_exe Notion.exe")
        WinActivate
    else
        Run "Notion.exe"
}

; Caps + P → Bitwarden
CapsLock & p::{
    if WinExist("ahk_exe Bitwarden.exe")
        WinActivate
    else
        Run "C:\Users\ethan\AppData\Local\Programs\Bitwarden\Bitwarden.exe"
}
