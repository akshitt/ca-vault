Option Explicit

Dim sh, fso, appDir, profileDir, url, chromePath, candidates, c, cmd

Set sh = CreateObject("WScript.Shell")
Set fso = CreateObject("Scripting.FileSystemObject")

appDir = fso.GetParentFolderName(WScript.ScriptFullName)
profileDir = appDir & "\.app-profile"
url = "https://akshitt.github.io/ca-vault/"

chromePath = ""
candidates = Array( _
    sh.ExpandEnvironmentStrings("%ProgramFiles%") & "\Google\Chrome\Application\chrome.exe", _
    sh.ExpandEnvironmentStrings("%ProgramFiles(x86)%") & "\Google\Chrome\Application\chrome.exe", _
    sh.ExpandEnvironmentStrings("%LOCALAPPDATA%") & "\Google\Chrome\Application\chrome.exe" _
)

For Each c In candidates
    If fso.FileExists(c) Then
        chromePath = c
        Exit For
    End If
Next

If chromePath = "" Then
    MsgBox "Google Chrome was not found on this computer. Please install Google Chrome to launch CA Vault.", vbExclamation, "CA Vault"
    WScript.Quit 1
End If

cmd = """" & chromePath & """ --app=" & url & _
      " --user-data-dir=""" & profileDir & """" & _
      " --window-size=1360,880 --no-first-run --no-default-browser-check"

sh.Run cmd, 1, False
