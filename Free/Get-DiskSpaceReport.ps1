param(
    [string]$OutputPath = "$HOME\Documents\DiskReport.csv"
)
$disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"
$report = foreach ($disk in $disks) {
    if ($disk.Size -gt 0) {
        [PSCustomObject]@{
            Computer    = $env:COMPUTERNAME
            Drive       = $disk.DeviceID
            TotalGB     = [math]::Round($disk.Size / 1GB, 2)
            FreeGB      = [math]::Round($disk.FreeSpace / 1GB, 2)
            UsedGB      = [math]::Round(($disk.Size - $disk.FreeSpace) / 1GB, 2)
            FreePercent = [math]::Round($disk.FreeSpace / $disk.Size * 100, 1)
        }
    }
}
$report | Format-Table -AutoSize
$report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
Write-Host "Report saved: $OutputPath" -ForegroundColor Green