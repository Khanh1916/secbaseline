# Ensure UAC prompts on the secure desktop
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System"
$name = "PromptOnSecureDesktop"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 1
}

if ($value -ne 1) {
    Write-Output "FAIL: Prompting on the secure desktop: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Prompting on the secure desktop: $name is 1"
exit 0
