# Installs AutoHotkey v2 if missing, copies kz-digits.ahk, starts it now and at every login.
$ErrorActionPreference = 'Stop'

function Find-Ahk {
    "$env:ProgramFiles\AutoHotkey\v2\AutoHotkey64.exe",
    "$env:LOCALAPPDATA\Programs\AutoHotkey\v2\AutoHotkey64.exe" |
        Where-Object { Test-Path $_ } | Select-Object -First 1
}

$ahk = Find-Ahk
if (-not $ahk) {
    winget install --id AutoHotkey.AutoHotkey --exact --source winget --accept-source-agreements --accept-package-agreements
    $ahk = Find-Ahk
    if (-not $ahk) { throw 'AutoHotkey v2 not found. Install it from https://www.autohotkey.com and run this again.' }
}

$dir = "$env:LOCALAPPDATA\kz-digits"
New-Item -ItemType Directory -Force $dir | Out-Null
$script = "$dir\kz-digits.ahk"
if ($PSScriptRoot) {
    Copy-Item "$PSScriptRoot\kz-digits.ahk" $script -Force
} else {
    # Run via "irm ... | iex": there is no local folder, so download the file.
    Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/yernoor/win-kz-digits-mapper/main/kz-digits.ahk' -OutFile $script
}

$link = (New-Object -ComObject WScript.Shell).CreateShortcut("$([Environment]::GetFolderPath('Startup'))\kz-digits.lnk")
$link.TargetPath = $ahk
$link.Arguments = "`"$script`""
$link.Save()

Start-Process $ahk "`"$script`""
Write-Host 'Done. Hold Right Alt (add Shift for symbols) and press a number row key.'
