# Ensure Admin Approval Mode is on for the built-in Administrator
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
$name = "FilterAdministratorToken"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 1) {
    Write-Output "FAIL: Admin Approval Mode for the built-in Administrator: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Admin Approval Mode for the built-in Administrator: $name is 1"
exit 0
