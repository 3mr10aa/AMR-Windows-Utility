Option Explicit
Dim fso, shell, folder, ps, script, command
Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
folder = fso.GetParentFolderName(WScript.ScriptFullName)
script = fso.BuildPath(folder, "AMR_Windows_Utility.ps1")
ps = shell.ExpandEnvironmentStrings("%SystemRoot%") & "\System32\WindowsPowerShell\v1.0\powershell.exe"
If Not fso.FileExists(ps) Then
    ps = shell.ExpandEnvironmentStrings("%SystemRoot%") & "\SysWOW64\WindowsPowerShell\v1.0\powershell.exe"
End If
If fso.FileExists(script) And fso.FileExists(ps) Then
    command = """" & ps & """ -NoLogo -NoProfile -ExecutionPolicy Bypass -STA -File """ & script & """"
    shell.Run command, 0, False
End If
