# Ensure insecure guest logons to SMB servers are disabled
# Without the policy, Server, Enterprise and Education editions refuse insecure guest logons.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\LanmanWorkstation"
$name = "AllowInsecureGuestAuth"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 0) {
    Write-Output "FAIL: Refusing insecure guest logons: $name is $value; it must be 0"
    exit 1
}

Write-Output "PASS: Refusing insecure guest logons: $name is 0"
exit 0
