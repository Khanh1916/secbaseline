# Ensure Windows LAPS passwords are complex, at least 15 characters long and at most 30 days old
# Windows LAPS uses the first of its policy roots that holds a setting (the
# LAPS CSP, then Group Policy, then the local configuration) and ignores the
# others; a setting that root leaves out takes its default: complexity 4
# (large and small letters, numbers and special characters), 14 characters,
# 30 days.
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

$complexity = Get-LapsSetting @("PasswordComplexity") 4
$length = Get-LapsSetting @("PasswordLength") 14
$age = Get-LapsSetting @("PasswordAgeDays") 30
Write-Output "INFO: PasswordComplexity = $($complexity.Value)$($complexity.Note)"
Write-Output "INFO: PasswordLength = $($length.Value)$($length.Note)"
Write-Output "INFO: PasswordAgeDays = $($age.Value)$($age.Note)"

$problems = @()
if ($complexity.Value -ne 4) {
    $problems += "PasswordComplexity is $($complexity.Value)$($complexity.Note); it must be 4 (large and small letters, numbers and special characters)"
}
if ($length.Value -lt 15) {
    $problems += "PasswordLength is $($length.Value)$($length.Note); it must be 15 or more"
}
if ($age.Value -gt 30) {
    $problems += "PasswordAgeDays is $($age.Value)$($age.Note); it must be 30 or less"
}
if ($problems.Count -gt 0) {
    Write-Output "FAIL: Windows LAPS: $($problems -join '; ')"
    exit 1
}

Write-Output "PASS: Windows LAPS passwords use every character class, are $($length.Value) characters long and change every $($age.Value) days"
exit 0
