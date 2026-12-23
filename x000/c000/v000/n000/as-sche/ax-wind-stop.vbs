Set fsys=CreateObject("Scripting.FileSystemObject"):dire=fsys.GetParentFolderName(WScript.ScriptFullName):exez=LCase(dire&"\zig-out\bin\as-sche.exe"):Set wmis=GetObject("winmgmts:\\.\root\cimv2")
For Each proc In wmis.ExecQuery("Select * From Win32_Process Where Name='as-sche.exe'"):If LCase(proc.ExecutablePath&"")=exez Then proc.Terminate
Next
