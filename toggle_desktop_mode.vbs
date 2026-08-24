Set WshShell = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

strGlaze = "C:\Users\karta\AppData\Local\Microsoft\WinGet\Packages\glzr-io.glazewm_Microsoft.Winget.Source_8wekyb3d8bbwe\glazewm.exe"
strZebar = "C:\Program Files\glzr.io\Zebar\zebar.exe"

Set objWMIService = GetObject("winmgmts:\\.\root\cimv2")
Set colProcessList = objWMIService.ExecQuery("Select * from Win32_Process Where Name = 'glazewm.exe'")

If colProcessList.Count > 0 Then
    WshShell.Run "taskkill /F /IM glazewm.exe /IM zebar.exe", 0, True
Else
    If fso.FileExists(strGlaze) Then
        WshShell.Run """" & strGlaze & """", 0, False
    End If
    If fso.FileExists(strZebar) Then
        WshShell.Run """" & strZebar & """", 0, False
    End If
End If
