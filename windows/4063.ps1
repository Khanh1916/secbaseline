# Ensure UAC automatically denies elevation requests from standard users
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
$name = "ConsentPromptBehaviorUser"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 3
}

if ($value -ne 0) {
    Write-Output "FAIL: Denying elevation to standard users: $name is $value; it must be 0"
    exit 1
}

Write-Output "PASS: Denying elevation to standard users: $name is 0"
exit 0
