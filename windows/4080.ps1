# Ensure virtualization-based protection of code integrity (memory integrity) is turned on
# Group Policy (Device Guard: Turn On Virtualization Based Security) sets
# HypervisorEnforcedCodeIntegrity to 1 (enabled with UEFI lock) or 2 (enabled
# without lock), together with virtualization-based security. Without the
# policy, Windows Security and the documented registry value turn it on with
# Scenarios\HypervisorEnforcedCodeIntegrity\Enabled = 1. Changes take effect
# at the next restart.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$policy = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard"
$scenario = "HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity"

$dg = Get-CimInstance -Namespace root\Microsoft\Windows\DeviceGuard -ClassName Win32_DeviceGuard -ErrorAction SilentlyContinue
if ($dg) {
    $running = @($dg.SecurityServicesRunning) -contains 2
    Write-Output "INFO: Memory integrity is $(if ($running) { 'running' } else { 'not running' })"
}

$hvci = Get-RegValue $policy "HypervisorEnforcedCodeIntegrity"
if ($null -ne $hvci) {
    $vbs = Get-RegValue $policy "EnableVirtualizationBasedSecurity"
    Write-Output "INFO: Policy: HypervisorEnforcedCodeIntegrity = $hvci, EnableVirtualizationBasedSecurity = $vbs"
    if ($hvci -ne 1 -and $hvci -ne 2) {
        Write-Output "FAIL: Group Policy does not turn on memory integrity (HypervisorEnforcedCodeIntegrity is $hvci; it must be 1 or 2)"
        exit 1
    }
    if ($vbs -ne 1) {
        Write-Output "FAIL: Group Policy turns on memory integrity but not virtualization-based security (EnableVirtualizationBasedSecurity is $vbs)"
        exit 1
    }
    $lock = if ($hvci -eq 1) { "with UEFI lock" } else { "without lock" }
    Write-Output "PASS: Memory integrity is turned on by Group Policy ($lock)"
    exit 0
}

$enabled = Get-RegValue $scenario "Enabled"
Write-Output "INFO: Scenarios\HypervisorEnforcedCodeIntegrity Enabled = $enabled"
if ($enabled -ne 1) {
    Write-Output "FAIL: Memory integrity is not turned on (no Group Policy, and Scenarios\HypervisorEnforcedCodeIntegrity Enabled is not 1)"
    exit 1
}

Write-Output "PASS: Memory integrity is turned on (Scenarios\HypervisorEnforcedCodeIntegrity Enabled = 1)"
exit 0
