Set fso = CreateObject("Scripting.FileSystemObject")
Set shell = CreateObject("WScript.Shell")
dir = fso.GetParentFolderName(WScript.ScriptFullName)
shell.CurrentDirectory = dir

electronExe = dir & "\node_modules\electron\dist\electron.exe"

If fso.FileExists(electronExe) Then
  shell.Run """" & electronExe & """ """ & dir & """", 1, False
  WScript.Quit 0
End If

shell.Run "powershell -NoProfile -WindowStyle Hidden -Command ""Get-CimInstance Win32_Process | Where-Object { $_.Name -eq 'node.exe' -and $_.CommandLine -like '*server.js*' } | ForEach-Object { Stop-Process -Id $_.ProcessId -Force -ErrorAction SilentlyContinue }""", 0, True
shell.Run "cmd /c node """ & dir & "\server.js""", 0, False
WScript.Sleep 900

pf86 = shell.ExpandEnvironmentStrings("%ProgramFiles(x86)%")
pf64 = shell.ExpandEnvironmentStrings("%ProgramFiles%")
edge1 = pf86 & "\Microsoft\Edge\Application\msedge.exe"
edge2 = pf64 & "\Microsoft\Edge\Application\msedge.exe"
chrome = pf64 & "\Google\Chrome\Application\chrome.exe"
url = "http://127.0.0.1:3888"
flags = " --app=""" & url & """ --window-size=1280,820 --force-dark-mode"

If fso.FileExists(edge1) Then
  shell.Run """" & edge1 & """" & flags, 1, False
ElseIf fso.FileExists(edge2) Then
  shell.Run """" & edge2 & """" & flags, 1, False
ElseIf fso.FileExists(chrome) Then
  shell.Run """" & chrome & """" & flags, 1, False
Else
  shell.Run url, 1, False
End If