# Ensure virtualization-based security is turned on with Secure Boot
# Group Policy (Device Guard: Turn On Virtualization Based Security) writes
# its settings under Policies\Microsoft\Windows\DeviceGuard; without it,
# Windows reads the values Microsoft documents under Control\DeviceGuard. The
# platform security level must require Secure Boot (1) or Secure Boot and DMA
# protection (3). Changes take effect at the next restart.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$policy = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard"
$local = "HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard"

# Get-Setting returns the policy value of a setting, or the local one.
function Get-Setting([string]$Name) {
    $value = Get-RegValue $policy $Name
    if ($null -ne $value) { return @{ Value = $value; Text = "$value (policy)" } }
    $value = Get-RegValue $local $Name
    if ($null -ne $value) { return @{ Value = $value; Text = "$value (registry)" } }
    return @{ Value = $null; Text = "not set" }
}

$dg = Get-CimInstance -Namespace root\Microsoft\Windows\DeviceGuard -ClassName Win32_DeviceGuard -ErrorAction SilentlyContinue
if ($dg) {
    $status = switch ($dg.VirtualizationBasedSecurityStatus) {
        0 { "not enabled" }
        1 { "enabled but not running" }
        2 { "running" }
        default { "in state $($dg.VirtualizationBasedSecurityStatus)" }
    }
    Write-Output "INFO: Virtualization-based security is $status"
}

$vbs = Get-Setting "EnableVirtualizationBasedSecurity"
$level = Get-Setting "RequirePlatformSecurityFeatures"
Write-Output "INFO: EnableVirtualizationBasedSecurity = $($vbs.Text)"
Write-Output "INFO: RequirePlatformSecurityFeatures = $($level.Text)"

if ($vbs.Value -ne 1) {
    Write-Output "FAIL: Virtualization-based security is not turned on (EnableVirtualizationBasedSecurity is $($vbs.Text); it must be 1)"
    exit 1
}

if ($level.Value -ne 1 -and $level.Value -ne 3) {
    Write-Output "FAIL: Virtualization-based security does not require Secure Boot (RequirePlatformSecurityFeatures is $($level.Text); it must be 1 or 3)"
    exit 1
}

Write-Output "PASS: Virtualization-based security is turned on and requires Secure Boot (RequirePlatformSecurityFeatures = $($level.Text))"
exit 0
