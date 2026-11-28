# Subaru-RTSS-Overlay - Hardware detection preview
# by Subaru-Kuzuky | Original overlay design: SpheralComa
# Read-only: no settings, services, registry values or OVL files changed.
[CmdletBinding()]
param([switch]$Json)
$ErrorActionPreference = 'Stop'
$warnings = New-Object 'System.Collections.Generic.List[string]'
function Read-Cim([string]$Class) {
    try { Get-CimInstance -ClassName $Class -ErrorAction Stop }
    catch { $warnings.Add("Cannot read $Class"); }
}
function Find-App([string]$ProcessName, [string]$ExeName, [string[]]$Paths) {
    $running = @(Get-Process -Name $ProcessName -ErrorAction SilentlyContinue)
    $candidates = @()
    foreach ($p in $running) {
        try { if ($p.Path) { $candidates += $p.Path } } catch {}
    }
    $candidates += $Paths
    $found = $null
    foreach ($candidate in $candidates) {
        if ($candidate -and (Test-Path -LiteralPath $candidate -PathType Leaf)) {
            $found = Get-Item -LiteralPath $candidate -ErrorAction SilentlyContinue
            if ($found) { break }
        }
    }
    [pscustomobject]@{
        Running = ($running.Count -gt 0)
        ExecutableFound = [bool]$found
        Version = if ($found) { $found.VersionInfo.ProductVersion } else { $null }
        Path = if ($found) { $found.FullName } else { $null }
    }
}
$cpu = @(Read-Cim Win32_Processor | ForEach-Object {
    [pscustomobject]@{ Name = $_.Name.Trim(); Cores = $_.NumberOfCores; LogicalProcessors = $_.NumberOfLogicalProcessors }
})
$gpu = @(Read-Cim Win32_VideoController | ForEach-Object {
    [pscustomobject]@{ Name = $_.Name; DriverVersion = $_.DriverVersion; Width = $_.CurrentHorizontalResolution; Height = $_.CurrentVerticalResolution; RefreshHz = $_.CurrentRefreshRate }
})
$system = Read-Cim Win32_ComputerSystem | Select-Object -First 1
$os = Read-Cim Win32_OperatingSystem | Select-Object -First 1
$modules = @(Read-Cim Win32_PhysicalMemory | ForEach-Object {
    [pscustomobject]@{ CapacityGiB = [math]::Round($_.Capacity / 1GB, 2); ConfiguredSpeedReported = $_.ConfiguredClockSpeed }
})
$roots = @($env:ProgramFiles, [Environment]::GetEnvironmentVariable('ProgramFiles(x86)')) | Where-Object { $_ } | Select-Object -Unique
$rtss = Find-App 'RTSS' 'RTSS.exe' @($roots | ForEach-Object { Join-Path $_ 'RivaTuner Statistics Server\RTSS.exe' })
$hw = Find-App 'HWiNFO64' 'HWiNFO64.exe' @($roots | ForEach-Object { Join-Path $_ 'HWiNFO64\HWiNFO64.exe' })
$editor = $false; $texture = $false; $overlay = $false
if ($rtss.Path) {
    $root = Split-Path -Parent $rtss.Path
    $editor = Test-Path -LiteralPath (Join-Path $root 'Plugins\Client\OverlayEditor.dll') -PathType Leaf
    $texture = Test-Path -LiteralPath (Join-Path $root 'Plugins\Client\Overlays\sample.png') -PathType Leaf
    $overlay = Test-Path -LiteralPath (Join-Path $root 'Plugins\Client\Overlays\SpheralComa-MSI-V5.1-Compact-Dynamic.ovl') -PathType Leaf
}
$font = $false
try {
    Add-Type -AssemblyName System.Drawing
    $fonts = New-Object System.Drawing.Text.InstalledFontCollection
    try {
        $font = [bool]($fonts.Families | Where-Object { $_.Name -eq 'Unispace' -and $_.IsStyleAvailable([System.Drawing.FontStyle]::Bold) } | Select-Object -First 1)
    } finally { $fonts.Dispose() }
} catch { $warnings.Add('Font check unavailable') }
$cpuMatch = @($cpu | Where-Object { $_.Name -match '255HX' -and $_.Cores -eq 20 }).Count -gt 0
$gpuMatch = @($gpu | Where-Object { $_.Name -match 'RTX\s*5070\s*Laptop' }).Count -gt 0
$modelMatch = $system -and $system.Model -match 'Crosshair\s*16\s*Max\s*HX\s*E2WGK'
$profile = if ($cpuMatch -and $gpuMatch -and $modelMatch) { 'REFERENCE_CANDIDATE' } else { 'MANUAL_MAPPING_REQUIRED' }
$missing = @()
if (!$rtss.ExecutableFound) { $missing += 'RTSS executable not detected (custom install may exist)' }
if (!$hw.ExecutableFound) { $missing += 'HWiNFO64 executable not detected (portable install may exist)' }
if (!$rtss.Running) { $missing += 'RTSS not running' }
if (!$hw.Running) { $missing += 'HWiNFO64 not running' }
if (!$editor) { $missing += 'OverlayEditor.dll not detected' }
if (!$texture) { $missing += 'sample.png not detected' }
if (!$font) { $missing += 'Unispace Bold not confirmed' }
# Do not expose file paths, usernames, serial numbers or computer name in the report.
$report = [pscustomobject]@{
    Tool = 'Subaru-RTSS-Overlay Hardware Check'; ToolVersion = '0.1.0-preview'
    Manufacturer = $system.Manufacturer; Model = $system.Model
    Windows = $os.Caption; WindowsBuild = $os.BuildNumber
    CPU = $cpu; GPU = $gpu; RAM = $modules
    TotalVisibleRAMGiB = if ($system) { [math]::Round($system.TotalPhysicalMemory / 1GB, 2) } else { $null }
    RTSS = [pscustomobject]@{ Running = $rtss.Running; ExecutableFound = $rtss.ExecutableFound; Version = $rtss.Version }
    HWiNFO64 = [pscustomobject]@{ Running = $hw.Running; ExecutableFound = $hw.ExecutableFound; Version = $hw.Version }
    OverlayEditorFound = $editor; StockTextureFound = $texture; ReferenceOVLFound = $overlay
    UnispaceBoldConfirmed = $font
    ProfileRecommendation = $profile; MissingOrUnconfirmed = $missing
    SharedMemory = 'NOT_TESTED'; SensorBindings = 'NOT_TESTED'; GPU_PowerLimit = 'NOT_TESTED'
    Notes = @('GPU list is not the active game adapter. VRAM is not inferred from Win32_VideoController.AdapterRAM.', 'Exact P/E topology, sensor instances, actual VRAM and TGP require RTSS/HWiNFO validation.', 'Reference candidate does not guarantee compatibility.')
    Warnings = @($warnings.ToArray())
}
if ($Json) { $report | ConvertTo-Json -Depth 6 }
else {
    Write-Host 'Subaru-RTSS-Overlay | Hardware Check 0.1 preview | by Subaru-Kuzuky' -ForegroundColor Cyan
    $report | ConvertTo-Json -Depth 6
    Write-Host 'No system or overlay settings were changed.' -ForegroundColor Green
}
