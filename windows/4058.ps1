# Ensure Everyone permissions do not apply to anonymous users
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"
$name = "EveryoneIncludesAnonymous"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 0) {
    Write-Output "FAIL: Keeping anonymous users out of Everyone: $name is $value; it must be 0"
    exit 1
}

Write-Output "PASS: Keeping anonymous users out of Everyone: $name is 0"
exit 0
