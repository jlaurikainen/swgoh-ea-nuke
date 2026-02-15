Set objShell = CreateObject("WScript.Shell")
strPath = CreateObject("Scripting.FileSystemObject").GetParentFolderName(WScript.ScriptFullName)
strCommand = "powershell.exe -ExecutionPolicy Bypass -WindowStyle Hidden -File """ & strPath & "\run-swgoh.ps1"""

For Each arg In WScript.Arguments
    strCommand = strCommand & " """ & arg & """"
Next

objShell.Run strCommand, 0, True
