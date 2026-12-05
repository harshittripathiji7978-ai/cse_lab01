# Read-only point-in-time process and memory snapshot for Subproblem 1.3.
# It does not stop, suspend, or change any process.
$ErrorActionPreference = 'Stop'
$outDir = Join-Path (Get-Location) 'observations'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outFile = Join-Path $outDir 'process-snapshot.txt'
$os = Get-CimInstance Win32_OperatingSystem
$processes = Get-Process | Select-Object ProcessName, Id,
    @{Name='MemoryMB'; Expression={[math]::Round($_.WorkingSet64 / 1MB, 1)}},
    @{Name='CPUSeconds'; Expression={if ($_.CPU) {[math]::Round($_.CPU, 1)} else {0}}}
$topMemory = $processes | Sort-Object MemoryMB -Descending | Select-Object -First 3
$topCpu = $processes | Sort-Object CPUSeconds -Descending | Select-Object -First 3
$physicalTotalMB = [math]::Round($os.TotalVisibleMemorySize / 1024, 1)
$physicalFreeMB = [math]::Round($os.FreePhysicalMemory / 1024, 1)
$virtualTotalMB = [math]::Round($os.TotalVirtualMemorySize / 1024, 1)
$virtualFreeMB = [math]::Round($os.FreeVirtualMemory / 1024, 1)

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('Lab 1.3 — Process and memory snapshot')
$lines.Add("Captured: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz')")
$lines.Add('CPUSeconds is cumulative CPU time since process start, not instantaneous %CPU.')
$lines.Add('')
$lines.Add('Top processes by working-set memory')
foreach ($p in $topMemory) { $lines.Add("$($p.ProcessName) | PID $($p.Id) | $($p.MemoryMB) MB") }
$lines.Add('')
$lines.Add('Top processes by cumulative CPU time (use Task Manager for live CPU %)')
foreach ($p in $topCpu) { $lines.Add("$($p.ProcessName) | PID $($p.Id) | $($p.CPUSeconds) CPU seconds") }
$lines.Add('')
$lines.Add("Physical memory: total $physicalTotalMB MB; available $physicalFreeMB MB; used $([math]::Round($physicalTotalMB - $physicalFreeMB, 1)) MB")
$lines.Add("Virtual memory: total $virtualTotalMB MB; available $virtualFreeMB MB; used $([math]::Round($virtualTotalMB - $virtualFreeMB, 1)) MB")
$lines.Add('')
$lines.Add('For instantaneous CPU percentages and cache, use Task Manager > Performance. Do not stop critical or unknown processes. If the instructor requires a before/after comparison, close only a known application that you opened, then capture a second snapshot.')
$lines | Set-Content -Path $outFile -Encoding utf8
Write-Host "Saved snapshot to $outFile"
