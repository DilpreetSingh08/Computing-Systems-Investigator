# Mission 3, Option 1 - Does workload affect performance?
# Times [Array]::Sort on random int arrays of three sizes, 5 repeats each.
# Run in Windows PowerShell:  .\benchmark.ps1
# Only the sort is timed; the array copy is outside the stopwatch.
$sizes = 100000, 1000000, 10000000
$repeats = 5
$results = foreach ($n in $sizes) {
  $rng = New-Object System.Random 42          # fixed seed -> same data every run
  $bytes = New-Object byte[] (4*$n)
  $rng.NextBytes($bytes)
  $data = New-Object 'int[]' $n
  [Buffer]::BlockCopy($bytes, 0, $data, 0, $bytes.Length)
  $times = @()
  for ($i = 0; $i -lt $repeats; $i++) {
    $work = $data.Clone()
    $sw = [Diagnostics.Stopwatch]::StartNew()
    [Array]::Sort($work)
    $sw.Stop()
    $times += $sw.Elapsed.TotalMilliseconds
  }
  $m = $times | Measure-Object -Average -Minimum -Maximum
  [pscustomobject]@{
    N = $n
    Mean_ms = [math]::Round($m.Average,1)
    Min_ms = [math]::Round($m.Minimum,1)
    Max_ms = [math]::Round($m.Maximum,1)
    All_runs_ms = (($times | ForEach-Object { [math]::Round($_,1) }) -join ', ')
  }
}
$results | Format-Table -AutoSize
$results | Export-Csv "$HOME\workload_results.csv" -NoTypeInformation
