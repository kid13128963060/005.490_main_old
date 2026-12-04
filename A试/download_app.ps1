# 下载保存目录
$downloadDir = "D:\下载中"
$logFile = "D:\winget_download.log"

New-Item -ItemType Directory -Force -Path $downloadDir | Out-Null

"===== $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') 开始批量下载可升级包 =====" | Tee-Object -FilePath $logFile -Append

# 获取待升级列表（winget 纯文本模式）
$upgradeList = winget upgrade --all --include-unknown | Select-String -Pattern '^\S+\s+\S+'

foreach ($line in $upgradeList) {
    $parts = $line -split '\s+',2
    $pkgId = $parts[0].Trim()
    if (-not $pkgId -or $pkgId -eq "Name") { continue }

    "`n正在下载：$pkgId" | Tee-Object -FilePath $logFile -Append

    winget download `
        --id $pkgId `
        --accept-package-agreements `
        --accept-source-agreements `
        --download-directory $downloadDir

    if ($LASTEXITCODE -ne 0) {
        "警告：$pkgId 下载失败，退出码 $LASTEXITCODE" | Tee-Object -FilePath $logFile -Append
    }
}

"`n===== $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') 批量下载结束 =====" | Tee-Object -FilePath $logFile -Append
