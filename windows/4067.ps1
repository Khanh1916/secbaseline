# Ensure the Remote Desktop client cannot save passwords
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services"
$name = "DisablePasswordSaving"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    Write-Output "FAIL: Refusing to save Remote Desktop passwords is not set by policy ($name is not configured)"
    exit 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Refusing to save Remote Desktop passwords: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Refusing to save Remote Desktop passwords: $name is 1"
exit 0
