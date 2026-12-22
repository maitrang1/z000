Set fsys=CreateObject("Scripting.FileSystemObject"):dire=fsys.GetParentFolderName(WScript.ScriptFullName):exez=LCase(dire&"\zig-out\bin\as-sche.exe"):Set wmis=GetObject("winmgmts:\\.\root\cimv2"):lock="E:\.z000-data\x000\c000\v000\n000\as-sche\lf-lock-file.pid":kill=False
For Each proc In wmis.ExecQuery("Select * From Win32_Process Where Name='as-sche.exe'"):If LCase(proc.ExecutablePath&"")=exez Then proc.Terminate:kill=True
Next
If kill And fsys.FileExists(lock) Then fsys.MoveFile lock,"E:\zz-dele-auto\lf-lock-file_"&Replace(Replace(Replace(Replace(Now,"/",""),":","")," ",""),"-","")&".pid"
