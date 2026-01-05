'=========================
' frmISO2768.bas - UserForm Code
'=========================
Option Explicit

' ===== PDF SOURCE BUTTON =====
Private Sub cmdSource_Click()
    Dim pdfPath As String
    
    pdfPath = "YOUR_PATH\.PDF"

    If Len(Dir$(pdfPath)) = 0 Then
        MsgBox "PDF not found: " & pdfPath, vbExclamation
        Exit Sub
    End If

    Shell "cmd /c start """" """ & pdfPath & """"", vbHide
End Sub

' ===== FORM INITIALIZATION =====
Private Sub UserForm_Initialize()
    ' Fill dimension class combo
    With cmbClasseDim
        .Clear
        .AddItem "f"
        .AddItem "m"
        .AddItem "c"
        .AddItem "v"
    End With
    
    ' Fill geometric class combo
    With cmbClasseGeo
        .Clear
        .AddItem "H"
        .AddItem "K"
        .AddItem "L"
    End With
    
    ' Default values
    cmbClasseDim.Value = "m"
    cmbClasseGeo.Value = "K"
    chkEnvelope.Value = False
    
    Call UpdateDimSummary
    Call UpdateGeoSummary
    Call UpdateISOText
End Sub

' ===== CHANGE EVENTS =====
Private Sub cmbClasseDim_Change()
    Call UpdateDimSummary
    Call UpdateISOText
End Sub

Private Sub cmbClasseGeo_Change()
    Call UpdateGeoSummary
    Call UpdateISOText
End Sub

Private Sub chkEnvelope_Click()
    Call UpdateISOText
End Sub

' ===== UPDATE ISO TEXT =====
Private Sub UpdateISOText()
    Dim dimClass As String
    Dim geoClass As String
    Dim txt As String
    
    dimClass = Trim$(cmbClasseDim.Value)
    geoClass = Trim$(cmbClasseGeo.Value)
    
    If dimClass = "" Or geoClass = "" Then
        txt = ""
    Else
        txt = "ISO 2768-" & dimClass & geoClass
        If chkEnvelope.Value = True Then
            txt = txt & "-(E)"
        End If
    End If
    
    lblTexteISO.Caption = txt
End Sub

' ===== UPDATE DIMENSIONAL SUMMARY =====
Private Sub UpdateDimSummary()
    Dim c As String
    c = Trim$(cmbClasseDim.Value)
    
    Select Case c
        Case "f"
            txtDimResume.Text = _
                "ISO 2768-1 - Linear dimensions (excl. chamfers) - Class f:" & vbCrLf & _
                "0.5-3 : ±0.05 mm" & vbCrLf & _
                ">3-6 : ±0.05 mm" & vbCrLf & _
                ">6-30 : ±0.1 mm" & vbCrLf & _
                ">30-120 : ±0.15 mm" & vbCrLf & _
                ">120-400 : ±0.2 mm" & vbCrLf & _
                ">400-1000 : ±0.3 mm"
        Case "m"
            txtDimResume.Text = _
                "ISO 2768-1 - Linear dimensions (excl. chamfers) - Class m:" & vbCrLf & _
                "0.5-3 : ±0.1 mm" & vbCrLf & _
                ">3-6 : ±0.1 mm" & vbCrLf & _
                ">6-30 : ±0.2 mm" & vbCrLf & _
                ">30-120 : ±0.3 mm" & vbCrLf & _
                ">120-400 : ±0.5 mm" & vbCrLf & _
                ">400-1000 : ±0.8 mm"
        Case "c"
            txtDimResume.Text = _
                "ISO 2768-1 - Linear dimensions (excl. chamfers) - Class c:" & vbCrLf & _
                "0.5-3 : ±0.2 mm" & vbCrLf & _
                ">3-6 : ±0.3 mm" & vbCrLf & _
                ">6-30 : ±0.5 mm" & vbCrLf & _
                ">30-120 : ±0.8 mm" & vbCrLf & _
                ">120-400 : ±1.2 mm" & vbCrLf & _
                ">400-1000 : ±2 mm"
        Case "v"
            txtDimResume.Text = _
                "ISO 2768-1 - Linear dimensions (excl. chamfers) - Class v:" & vbCrLf & _
                ">3-6 : ±0.5 to ±1 mm" & vbCrLf & _
                ">6-30 : ±1.5 mm" & vbCrLf & _
                ">30-120 : ±2.5 mm" & vbCrLf & _
                ">120-400 : ±4 mm"
        Case Else
            txtDimResume.Text = ""
    End Select
End Sub

' ===== UPDATE GEOMETRIC SUMMARY =====
Private Sub UpdateGeoSummary()
    Dim c As String
    c = Trim$(cmbClasseGeo.Value)
    
    Select Case c
        Case "H"
            txtGeoResume.Text = _
                "ISO 2768-2 - Class H:" & vbCrLf & _
                "Straightness / Flatness: 0.02 to 0.4 mm (length dependent)" & vbCrLf & _
                "Symmetry: up to 0.5 mm (length dependent)" & vbCrLf & _
                "Perpendicularity: 0.2 to 0.5 mm" & vbCrLf & _
                "Circular runout: 0.1 mm"
        Case "K"
            txtGeoResume.Text = _
                "ISO 2768-2 - Class K:" & vbCrLf & _
                "Straightness / Flatness: 0.05 to 0.8 mm" & vbCrLf & _
                "Symmetry: 0.6 to 1 mm" & vbCrLf & _
                "Perpendicularity: 0.4 to 1 mm" & vbCrLf & _
                "Circular runout: 0.2 mm"
        Case "L"
            txtGeoResume.Text = _
                "ISO 2768-2 - Class L:" & vbCrLf & _
                "Straightness / Flatness: 0.1 to 1.6 mm" & vbCrLf & _
                "Symmetry: 0.6 to 2 mm" & vbCrLf & _
                "Perpendicularity: 0.6 to 2 mm" & vbCrLf & _
                "Circular runout: 0.5 mm"
        Case Else
            txtGeoResume.Text = ""
    End Select
End Sub

' ===== APPLY BUTTON =====
Private Sub cmdAppliquer_Click()
    Dim swModel As SldWorks.ModelDoc2
    Dim swDraw As SldWorks.DrawingDoc
    Dim swView As SldWorks.View
    Dim swTarget As SldWorks.ModelDoc2
    Dim propMgr As SldWorks.CustomPropertyManager
    Dim txtISO As String
    Dim docType As Long
    Dim res As Long
    
    If swApp Is Nothing Then
        Set swApp = Application.SldWorks
    End If
    
    Set swModel = swApp.ActiveDoc
    If swModel Is Nothing Then
        MsgBox "No active document.", vbExclamation
        Exit Sub
    End If
    
    txtISO = Trim$(lblTexteISO.Caption)
    If txtISO = "" Then
        MsgBox "Please select classes before applying.", vbExclamation
        Exit Sub
    End If
    
    docType = swModel.GetType
    
    ' If in a drawing, target the referenced model
    If docType = swDocDRAWING Then
        Set swDraw = swModel
        Set swView = swDraw.GetFirstView
        If Not swView Is Nothing Then
            Set swView = swView.GetNextView   ' Skip sheet view
        End If
        
        If swView Is Nothing Then
            MsgBox "No model view found in this drawing.", vbExclamation
            Exit Sub
        End If
        
        Set swTarget = swView.ReferencedDocument
        If swTarget Is Nothing Then
            MsgBox "Unable to find referenced model.", vbExclamation
            Exit Sub
        End If
    Else
        ' If already in part/assembly
        Set swTarget = swModel
    End If
    
    Set propMgr = swTarget.Extension.CustomPropertyManager("")
    
    ' Custom property EXACTLY "ISO 2768 classe"
    res = propMgr.Add3("ISO 2768 classe", swCustomInfoText, txtISO, swCustomPropertyReplaceValue)
    
    swTarget.EditRebuild3
    
    MsgBox "General tolerance defined: " & txtISO, vbInformation
End Sub

' ===== CLOSE BUTTON =====
Private Sub cmdFermer_Click()
    Unload Me
End Sub
