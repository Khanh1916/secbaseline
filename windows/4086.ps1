# Ensure the Windows PowerShell 2.0 feature is removed
# PowerShell 2.0 has no script block logging and no AMSI, so an attacker who
# starts it (powershell -Version 2) bypasses both. The feature must be turned
# off; Windows 11 24H2 and Windows Server 2025 no longer ship it, which passes.
# Reading optional features needs an elevated session.
$names = @("MicrosoftWindowsPowerShellV2Root", "MicrosoftWindowsPowerShellV2")

$principal = [Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()
if (-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Output "FAIL: Could not read the optional features of Windows (requires an elevated session)"
    exit 1
}

# Asking for a feature by a name this Windows does not know is an error, so
# the full list is read and filtered.
try {
    $found = @(Get-WindowsOptionalFeature -Online -ErrorAction Stop | Where-Object { $names -contains $_.FeatureName })
} catch {
    Write-Output "FAIL: Could not read the optional features of Windows: $($_.Exception.Message)"
    exit 1
}
$found | ForEach-Object { Write-Output "INFO: $($_.FeatureName) is $($_.State)" }

if ($found.Count -eq 0) {
    Write-Output "PASS: This Windows has no PowerShell 2.0 feature"
    exit 0
}

$on = @($found | Where-Object { [string]$_.State -notin @("Disabled", "DisabledWithPayloadRemoved") } | ForEach-Object { "$($_.FeatureName) ($($_.State))" })
if ($on.Count -gt 0) {
    Write-Output "FAIL: PowerShell 2.0 is not removed: $($on -join ', ')"
    exit 1
}

Write-Output "PASS: The PowerShell 2.0 feature is turned off"
exit 0
