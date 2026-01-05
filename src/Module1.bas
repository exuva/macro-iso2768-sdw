'=========================
' Module1.bas
'=========================
' Reference: SolidWorks Type Library
Option Explicit

' API Declaration for opening PDF files
Private Declare PtrSafe Function ShellExecute Lib "shell32.dll" Alias "ShellExecuteA" ( _
    ByVal hwnd As LongPtr, _
    ByVal lpOperation As String, _
    ByVal lpFile As String, _
    ByVal lpParameters As String, _
    ByVal lpDirectory As String, _
    ByVal nShowCmd As Long) As LongPtr

Public swApp As SldWorks.SldWorks
Public frmISO As frmISO2768

Sub main()
    On Error Resume Next
    Set swApp = Application.SldWorks
    On Error GoTo 0
    
    If swApp Is Nothing Then
        MsgBox "SolidWorks not detected.", vbCritical
        Exit Sub
    End If
    
    If frmISO Is Nothing Then
        Set frmISO = New frmISO2768
    End If
    
    ' Show form as modeless (non-blocking)
    frmISO.Show vbModeless
End Sub
