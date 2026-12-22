param(
    [string[]]$ComputerName = $env:COMPUTERNAME,
    [string]$OutputPath = "$HOME\Documents\DiskReport.csv"
)

$report = foreach ($computer in $ComputerName) {
    try {
        $query = @{ ClassName = "Win32_LogicalDisk"; Filter = "DriveType=3"; ErrorAction = "Stop" }
        # Only connect remotely if it's another machine
        if ($computer -ne $env:COMPUTERNAME) { $query.ComputerName = $computer }

        foreach ($disk in Get-CimInstance @query) {
            if ($disk.Size -gt 0) {
                [PSCustomObject]@{
                    Computer    = $computer
                    Drive       = $disk.DeviceID
                    TotalGB     = [math]::Round($disk.Size / 1GB, 2)
                    FreeGB      = [math]::Round($disk.FreeSpace / 1GB, 2)
                    UsedGB      = [math]::Round(($disk.Size - $disk.FreeSpace) / 1GB, 2)
                    FreePercent = [math]::Round($disk.FreeSpace / $disk.Size * 100, 1)
                }
            }
        }
    }
    catch {
        Write-Warning "Cannot query '$computer': $($_.Exception.Message)"
    }
}

if ($report) {
    $report | Format-Table -AutoSize
    $report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
    Write-Host "Report saved: $OutputPath" -ForegroundColor Green
}