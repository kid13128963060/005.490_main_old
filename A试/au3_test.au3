Local $monthFlag = getShiftName()
ConsoleWrite($monthFlag & @CRLF)
MsgBox(0, "提示", $monthFlag)

Func getShiftName()
    Local $m = @MON
    If Mod($m, 2) = 0 Then
        Return 1  ; 双月输出1
    Else
        Return 2  ; 单月输出2
    EndIf
EndFunc

