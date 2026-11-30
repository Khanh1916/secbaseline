# Ensure anonymous access to named pipes and shares is restricted
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SYSTEM\CurrentControlSet\Services\LanManServer\Parameters"
$name = "RestrictNullSessAccess"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Restricting anonymous access to pipes and shares: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Restricting anonymous access to pipes and shares: $name is 1"
exit 0
