# Ensure accounts with blank passwords can log on only at the console
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"
$name = "LimitBlankPasswordUse"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Limiting blank passwords to console logons: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Limiting blank passwords to console logons: $name is 1"
exit 0
