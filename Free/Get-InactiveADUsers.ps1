param(
    [ValidateRange(1, 3650)]
    [int]$Days = 90,
    [string]$SearchBase,
    [string]$OutputPath = "$HOME\Documents\InactiveUsers.csv"
)

try {
    Import-Module ActiveDirectory -ErrorAction Stop

    $query = @{ Filter = "*"; Properties = "LastLogonDate"; ErrorAction = "Stop" }
    if ($SearchBase) { $query.SearchBase = $SearchBase }

    $limit = (Get-Date).AddDays(-$Days)

    $report = Get-ADUser @query |
        Where-Object { -not $_.LastLogonDate -or $_.LastLogonDate -lt $limit } |
        Select-Object Name, SamAccountName, Enabled,
            @{ N = "LastLogon"; E = { if ($_.LastLogonDate) { $_.LastLogonDate } else { "Never" } } }

    if ($report) {
        $report | Format-Table -AutoSize
        $report | Export-Csv -Path $OutputPath -NoTypeInformation -Encoding UTF8
        Write-Host "Report saved: $OutputPath" -ForegroundColor Green
    } else {
        Write-Host "No inactive users found." -ForegroundColor Green
    }
}
catch {
    Write-Error "Report failed: $($_.Exception.Message)"
}