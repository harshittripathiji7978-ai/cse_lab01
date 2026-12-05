# Read-only hardware and formatted-volume inventory for Subproblem 1.1.
# Run from the repository root; output is saved under observations/.
$ErrorActionPreference = 'Stop'
$outDir = Join-Path (Get-Location) 'observations'
New-Item -ItemType Directory -Force -Path $outDir | Out-Null
$outFile = Join-Path $outDir 'system-info.txt'

$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$os = Get-CimInstance Win32_OperatingSystem
$memory = Get-CimInstance Win32_PhysicalMemory
$disks = Get-PhysicalDisk -ErrorAction SilentlyContinue
$volumes = Get-Volume | Where-Object DriveLetter

$lines = [System.Collections.Generic.List[string]]::new()
$lines.Add('Lab 1.1 — System inventory')
$lines.Add("Captured: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss zzz')")
$lines.Add("Computer: $env:COMPUTERNAME")
$lines.Add('')
$lines.Add('CPU')
$lines.Add("Manufacturer: $($cpu.Manufacturer)")
$lines.Add("Model: $($cpu.Name.Trim())")
$lines.Add("Reported max clock (MHz): $($cpu.MaxClockSpeed)")
$lines.Add("Cores: $($cpu.NumberOfCores)")
$lines.Add("Logical processors: $($cpu.NumberOfLogicalProcessors)")
$lines.Add('')
$lines.Add('Operating system')
$lines.Add("OS: $($os.Caption) $($os.Version)")
$lines.Add("Architecture: $($os.OSArchitecture)")
$lines.Add('')
$lines.Add('Physical memory modules')
foreach ($module in $memory) {
    $generation = switch ([int]$module.SMBIOSMemoryType) {
        21 { 'DDR2' }
        24 { 'DDR3' }
        26 { 'DDR4' }
        34 { 'DDR5' }
        default { "SMBIOS type $($module.SMBIOSMemoryType) (verify in Task Manager)" }
    }
    $sizeGB = [math]::Round($module.Capacity / 1GB, 2)
    $lines.Add("Capacity: $sizeGB GB | Generation: $generation | Speed: $($module.Speed) MHz | Manufacturer: $($module.Manufacturer)")
}
$lines.Add('')
$lines.Add('Physical disks (media type/interface may be reported as Unspecified; verify in Task Manager or the manufacturer utility)')
foreach ($disk in $disks) {
    $sizeGB = [math]::Round($disk.Size / 1GB, 2)
    $lines.Add("Name: $($disk.FriendlyName) | Media: $($disk.MediaType) | Bus: $($disk.BusType) | Capacity: $sizeGB GB")
}
$lines.Add('')
$lines.Add('Formatted volumes')
foreach ($volume in $volumes) {
    $sizeGB = [math]::Round($volume.Size / 1GB, 2)
    $freeGB = [math]::Round($volume.SizeRemaining / 1GB, 2)
    $lines.Add("$($volume.DriveLetter): | Label: $($volume.FileSystemLabel) | File system: $($volume.FileSystem) | Formatted size: $sizeGB GB | Free: $freeGB GB")
}
$lines.Add('')
$lines.Add('Note: confirm the CPU base speed and storage interface in Task Manager / the device specifications. MaxClockSpeed is the firmware-reported maximum and may differ from the base clock.')
$lines | Set-Content -Path $outFile -Encoding utf8
Write-Host "Saved inventory to $outFile"
