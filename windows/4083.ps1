# Ensure Windows LAPS encrypts the password and does not let it outlive the password age
# Windows LAPS uses the first of its policy roots that holds a setting (the
# LAPS CSP, then Group Policy, then the local configuration) and ignores the
# others; a setting that root leaves out takes its default (both of these are
# on by default). Group Policy names the expiration setting
# PwdExpirationProtectionEnabled, the CSP PasswordExpirationProtectionEnabled.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$roots = [ordered]@{
    "LAPS CSP"                 = "HKLM:\SOFTWARE\Microsoft\Policies\LAPS"
    "LAPS Group Policy"        = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\LAPS"
    "LAPS local configuration" = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\LAPS\Config"
}
$root = $null
foreach ($name in $roots.Keys) {
    $key = Get-Item -LiteralPath $roots[$name] -ErrorAction SilentlyContinue
    if ($key -and @($key.GetValueNames() | Where-Object { $_ }).Count -gt 0) {
        $root = $roots[$name]
        Write-Output "INFO: Windows LAPS policy: $name ($root)"
        break
    }
}
if (-not $root) {
    Write-Output "FAIL: No Windows LAPS policy is set, so the local administrator password is not managed"
    exit 1
}

# Get-LapsSetting returns a setting of the policy in use (under any of the
# given names), or its default.
function Get-LapsSetting([string[]]$Names, $Default) {
    foreach ($n in $Names) {
        $value = Get-RegValue $root $n
        if ($null -ne $value) { return @{ Value = $value; Note = "" } }
    }
    return @{ Value = $Default; Note = " (default)" }
}

$expiry = Get-LapsSetting @("PwdExpirationProtectionEnabled", "PasswordExpirationProtectionEnabled") 1
$encrypt = Get-LapsSetting @("ADPasswordEncryptionEnabled") 1
Write-Output "INFO: PasswordExpirationProtectionEnabled = $($expiry.Value)$($expiry.Note)"
Write-Output "INFO: ADPasswordEncryptionEnabled = $($encrypt.Value)$($encrypt.Note)"

$problems = @()
if ($expiry.Value -ne 1) {
    $problems += "password expiration protection is off (PasswordExpirationProtectionEnabled = $($expiry.Value)$($expiry.Note))"
}
if ($encrypt.Value -ne 1) {
    $problems += "password encryption is off (ADPasswordEncryptionEnabled = $($encrypt.Value)$($encrypt.Note))"
}
if ($problems.Count -gt 0) {
    Write-Output "FAIL: Windows LAPS: $($problems -join '; ')"
    exit 1
}

Write-Output "PASS: Windows LAPS encrypts the password and keeps its expiration within the password age"
exit 0
