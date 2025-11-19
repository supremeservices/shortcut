# Updates ONLY the /WS argument in the RigER shortcut
# Leaves username/password intact

$ShortcutName = "RigER Tablet.lnk"
$NewWS = "https://R7575.rps-su.xyz/R7575"
$ShortcutPath = "$env:Public\Desktop\$ShortcutName"

if (Test-Path $ShortcutPath) {

    $WshShell = New-Object -ComObject WScript.Shell
    $Shortcut = $WshShell.CreateShortcut($ShortcutPath)

    # Grab the existing login arguments
    $OldArgs = $Shortcut.Arguments

    # Replace only the /WS portion (URL)
    $NewArgs = $OldArgs -replace "/WS\S+", "/WS$NewWS"

    # Write back
    $Shortcut.Arguments = $NewArgs
    $Shortcut.Save()
}
