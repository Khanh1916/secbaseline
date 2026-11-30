# Ensure Remote Desktop always prompts for a password
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Policies\Microsoft\Windows NT\Terminal Services"
$name = "fPromptForPassword"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    Write-Output "FAIL: Always prompting for a Remote Desktop password is not set by policy ($name is not configured)"
    exit 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Always prompting for a Remote Desktop password: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Always prompting for a Remote Desktop password: $name is 1"
exit 0
