# Ensure Windows LAPS backs up the local administrator password
# Windows LAPS uses the first of its policy roots that holds a setting (the
# LAPS CSP, then Group Policy, then the local configuration) and ignores the
# others; a setting that root leaves out takes its default. BackupDirectory 1
# backs the password up to Microsoft Entra ID and 2 to Active Directory; the
# default, 0, leaves the password unmanaged.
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

$backup = Get-LapsSetting @("BackupDirectory") 0
Write-Output "INFO: BackupDirectory = $($backup.Value)$($backup.Note)"

if ($backup.Value -eq 1) {
    Write-Output "PASS: Windows LAPS backs up the local administrator password to Microsoft Entra ID"
    exit 0
}

if ($backup.Value -eq 2) {
    Write-Output "PASS: Windows LAPS backs up the local administrator password to Active Directory"
    exit 0
}

Write-Output "FAIL: Windows LAPS does not back up the local administrator password (BackupDirectory is $($backup.Value)$($backup.Note); it must be 1 or 2)"
exit 1
