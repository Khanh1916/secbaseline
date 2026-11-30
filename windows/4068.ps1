# Ensure the WinRM service does not allow Basic authentication
# Without the policy, the WinRM service does not allow Basic authentication.
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service"
$name = "AllowBasic"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 0) {
    Write-Output "FAIL: Refusing WinRM Basic authentication: $name is $value; it must be 0"
    exit 1
}

Write-Output "PASS: Refusing WinRM Basic authentication: $name is 0"
exit 0
