# Ensure Windows LAPS resets the password and signs the account out within 8 hours after it is used
# Windows LAPS uses the first of its policy roots that holds a setting (the
# LAPS CSP, then Group Policy, then the local configuration) and ignores the
# others; a setting that root leaves out takes its default: a grace period of
# 24 hours, then reset the password and sign the account out (3). A grace
# period of 0 turns the post-authentication actions off.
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

$delay = Get-LapsSetting @("PostAuthenticationResetDelay") 24
$actions = Get-LapsSetting @("PostAuthenticationActions") 3
Write-Output "INFO: PostAuthenticationResetDelay = $($delay.Value)$($delay.Note)"
Write-Output "INFO: PostAuthenticationActions = $($actions.Value)$($actions.Note)"

$problems = @()
if ($delay.Value -lt 1 -or $delay.Value -gt 8) {
    $problems += "PostAuthenticationResetDelay is $($delay.Value) hours$($delay.Note); it must be 1 to 8 (0 turns the actions off)"
}
if ($actions.Value -lt 3) {
    $problems += "PostAuthenticationActions is $($actions.Value)$($actions.Note); it must reset the password and sign the account out (3) or more"
}
if ($problems.Count -gt 0) {
    Write-Output "FAIL: Windows LAPS: $($problems -join '; ')"
    exit 1
}

Write-Output "PASS: Windows LAPS acts $($delay.Value) hours after the password is used (PostAuthenticationActions = $($actions.Value))"
exit 0
