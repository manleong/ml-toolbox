Set objShell = CreateObject("WScript.Shell")
' The 0 at the end hides the window. 
' The True at the end tells the VBScript to WAIT for PowerShell to finish.
objShell.Run "powershell.exe -ExecutionPolicy Bypass -File ""C:\Scripts\OneDriveSync.ps1""", 0, True