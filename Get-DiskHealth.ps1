function Convert-Temp([double]$rawtemp){
    if ($null -eq $rawtemp) { return "N/A" }
    if ($rawtemp -ge 200 -and $rawtemp -le 450) { [math]::Round($rawtemp - 273.15) }
    elseif ($rawtemp -gt 0 -and $rawtemp -lt 150) { [math]::Round($rawtemp) }
    else { "N/A" }
}

Get-PhysicalDisk | ForEach-Object { 
    $logs = $_ | Get-StorageReliabilityCounter 
    [pscustomobject]@{
        Drive = $_.FriendlyName
        Health = $_.HealthStatus
        TempC = Convert-Temp $logs.Temperature
        TempMaxC = Convert-Temp $logs.TemperatureMax
        PowerOnHours = $logs.PowerOnHours
        ReadErrorsTotal = $logs.ReadErrorsTotal
    }
} | Format-Table -AutoSize