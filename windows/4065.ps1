# Ensure process creation events include the command line
function Get-RegValue([string]$Path, [string]$Name) {
    $item = Get-ItemProperty -Path $Path -Name $Name -ErrorAction SilentlyContinue
    if ($null -eq $item) { return $null }
    return $item.$Name
}

$path = "HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System\Audit"
$name = "ProcessCreationIncludeCmdLine_Enabled"
$value = Get-RegValue $path $name
if ($null -eq $value) {
    # Not set: Windows uses its default.
    $value = 0
}

if ($value -ne 1) {
    Write-Output "FAIL: Command lines in process creation events: $name is $value; it must be 1"
    exit 1
}

Write-Output "PASS: Command lines in process creation events: $name is 1"
exit 0
