# Ensure the SMB client requires message signing
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters"
$name = "RequireSecuritySignature"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 1) {
    Write-Output "FAIL: SMB client signing: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: SMB client signing: $name is 1"
exit 0
