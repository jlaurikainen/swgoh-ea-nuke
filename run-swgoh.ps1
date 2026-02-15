$GamePath = "D:\Games\EA\SWGoH\SWGoH.exe"

Start-Process -FilePath $GamePath

$GameProcess = $null

while ($null -eq $GameProcess) {
    $GameProcess = Get-Process -Name "SWGoH" -ErrorAction SilentlyContinue

    if ($null -eq $GameProcess) {
        Start-Sleep -Seconds 1
    }
}

Wait-Process -Id $GameProcess.Id

$GameProcess = $null

while ($null -eq $GameProcess) {
    $GameProcess = Get-Process -Name "SWGoH" -ErrorAction SilentlyContinue

    if ($null -eq $GameProcess) {
        Start-Sleep -Seconds 1
    }
}

Wait-Process -Id $GameProcess.Id

Get-Process -Name "EADesktop" -ErrorAction SilentlyContinue | Stop-Process -Force

exit