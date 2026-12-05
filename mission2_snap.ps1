# Mission 2 - snapshot function. Paste/dot-source it, then run:  snap "Before" / snap "During" / snap "After" / snap "On closing"
function snap($stage) {
  $os  = Get-CimInstance Win32_OperatingSystem
  $cpu = (Get-Counter '\Processor(_Total)\% Processor Time' -SampleInterval 1 -MaxSamples 5 | ForEach-Object { $_.CounterSamples[0].CookedValue } | Measure-Object -Average).Average
  $b = Get-Process chrome -ErrorAction SilentlyContinue
  $row = [pscustomobject]@{
    Stage = $stage
    Time = (Get-Date).ToString('HH:mm:ss')
    CPU_pct = [math]::Round($cpu,1)
    RAM_used_MB = [math]::Round(($os.TotalVisibleMemorySize - $os.FreePhysicalMemory)/1024)
    Processes = (Get-Process).Count
    Chrome_procs = ($b | Measure-Object).Count
    Chrome_MB = [math]::Round((($b | Measure-Object WorkingSet64 -Sum).Sum)/1MB)
  }
  $row | Format-Table
  $row | Export-Csv "$HOME\mission2.csv" -Append -NoTypeInformation
}
