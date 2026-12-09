;~ Local $monthFlag = getShiftName()
;~ ConsoleWrite($monthFlag & @CRLF)
;~ MsgBox(0, "提示", $monthFlag)
; 同步等待跑完（阻塞，RunWait 会等 py 结束才往下走）
; ===================== 配置区（顶部）=====================
Local $sPyScriptPath = "E:\备份盘\带零文件夹_同\005_计算机科学、程式、资料,硬件\005_400_电脑编程_1\005.490_main\App\batch_proc_close_with_doc\batch_all_close.py"
; =========================================================
Func WaitUntilTime($sTargetTime)
    Local $aT = StringSplit($sTargetTime, ":")
    Local $iTarget = $aT[1] * 60 + $aT[2]
    While True
        Local $iNow = @HOUR * 60 + @MIN
        If $iNow >= $iTarget Then
            ExitLoop
        EndIf
        Sleep(5000) ; 每秒检查一次
    WEnd
EndFunc
; 等到 07:00 才继续执行后面代码
WaitUntilTime("15:10")
ConsoleWrite("✅ 到达目标时间，开始下一步" & @CRLF)
; 这里放你要执行的逻辑
MsgBox(0, "提示", "已ok，继续执行后续逻辑")
; 调用
;~ ConsoleWrite("准备调用Python脚本：" & $sPyScriptPath & @CRLF)
;~ Local $iRet = RunWait('python "' & $sPyScriptPath & '"', "", @SW_HIDE)
;~ ConsoleWrite("Python脚本返回码：" & $iRet & @CRLF)

Func getShiftName()
    Local $m = @MON
    If Mod($m, 2) = 0 Then
        Return 1  ; 双月输出1
    Else
        Return 2  ; 单月输出2
    EndIf
EndFunc

