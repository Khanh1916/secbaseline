# Ensure LAN Manager hashes are not stored
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SYSTEM\CurrentControlSet\Control\Lsa"
$name = "NoLMHash"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Storing no LAN Manager hash: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Storing no LAN Manager hash: $name is 1"
exit 0
