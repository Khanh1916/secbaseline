# Ensure Credential Guard is turned on
# Credential Guard isolates LSA secrets (NTLM hashes, Kerberos tickets) with
# virtualization-based security. Group Policy (Device Guard: Turn On
# Virtualization Based Security) writes LsaCfgFlags under
# Policies\Microsoft\Windows\DeviceGuard; without it, Windows reads LsaCfgFlags
# under Control\Lsa. 1 turns it on with UEFI lock, 2 without lock, and it
# needs EnableVirtualizationBasedSecurity = 1. On a domain controller it
# protects none of the credentials the directory stores, and CIS keeps it off
# there: the control does not apply. Changes take effect at the next restart.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$policy = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard"

# Get-Setting returns the policy value of a setting, or the one at $Local.
function Get-Setting([string]$Name, [string]$Local) {
    $value = Get-RegValue $policy $Name
    if ($null -ne $value) { return @{ Value = $value; Text = "$value (policy)" } }
    $value = Get-RegValue $Local $Name
    if ($null -ne $value) { return @{ Value = $value; Text = "$value (registry)" } }
    return @{ Value = $null; Text = "not set" }
}

$computer = Get-CimInstance -ClassName Win32_ComputerSystem -ErrorAction SilentlyContinue
if ($computer -and $computer.DomainRole -ge 4) {
    Write-Output "NA: This is a domain controller, where Credential Guard protects no stored credentials"
    exit 0
}

$dg = Get-CimInstance -Namespace root\Microsoft\Windows\DeviceGuard -ClassName Win32_DeviceGuard -ErrorAction SilentlyContinue
if ($dg) {
    $running = @($dg.SecurityServicesRunning) -contains 1
    Write-Output "INFO: Credential Guard is $(if ($running) { 'running' } else { 'not running' })"
}

$flags = Get-Setting "LsaCfgFlags" "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"
$vbs = Get-Setting "EnableVirtualizationBasedSecurity" "HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard"
Write-Output "INFO: LsaCfgFlags = $($flags.Text)"
Write-Output "INFO: EnableVirtualizationBasedSecurity = $($vbs.Text)"

if ($flags.Value -ne 1 -and $flags.Value -ne 2) {
    Write-Output "FAIL: Credential Guard is not turned on (LsaCfgFlags is $($flags.Text); it must be 1 or 2)"
    exit 1
}

if ($vbs.Value -ne 1) {
    Write-Output "FAIL: Credential Guard is turned on, but virtualization-based security, which it needs, is not (EnableVirtualizationBasedSecurity is $($vbs.Text))"
    exit 1
}

$lock = if ($flags.Value -eq 1) { "with UEFI lock" } else { "without lock" }
Write-Output "PASS: Credential Guard is turned on $lock (LsaCfgFlags = $($flags.Text))"
exit 0
