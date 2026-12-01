# Raccoglie informazioni tecniche non identificative per preparare la Fase VM.
# Non modifica Windows, non installa componenti e non avvia macchine virtuali.
$ErrorActionPreference = 'Continue'
Write-Host '=== INVENTARIO HOST CYBERLAB ===' -ForegroundColor Cyan

$os = Get-CimInstance Win32_OperatingSystem
$computer = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1

[pscustomobject]@{
    Windows = $os.Caption
    Versione = $os.Version
    Architettura = $os.OSArchitecture
    CPU = $cpu.Name
    Core = $cpu.NumberOfCores
    ThreadLogici = $cpu.NumberOfLogicalProcessors
    RAM_GB = [math]::Round($computer.TotalPhysicalMemory / 1GB, 1)
    HypervisorPresente = $computer.HypervisorPresent
} | Format-List

Write-Host '--- WSL ---' -ForegroundColor Cyan
wsl --status

Write-Host '--- Docker Engine ---' -ForegroundColor Cyan
if (Get-Command docker -ErrorAction SilentlyContinue) {
    docker version
    docker info --format 'Server={{.ServerVersion}} OS={{.OperatingSystem}}'
} else { Write-Host 'Docker CLI non trovato.' }

Write-Host '--- Hypervisor rilevabili ---' -ForegroundColor Cyan
$checks = @(
    @{Name='Hyper-V PowerShell'; Command='Get-VM'},
    @{Name='VirtualBox'; Command='VBoxManage'},
    @{Name='VMware'; Command='vmrun'}
)
foreach ($check in $checks) {
    $found = [bool](Get-Command $check.Command -ErrorAction SilentlyContinue)
    [pscustomobject]@{ Componente=$check.Name; Rilevato=$found }
}
Write-Host 'Inventario terminato. Nessuna impostazione è stata modificata.' -ForegroundColor Green
