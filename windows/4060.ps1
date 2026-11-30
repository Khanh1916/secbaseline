# Ensure the SMBv1 client driver is disabled
# The SMBv1 client is the mrxsmb10 driver: disabled when its start type is 4,
# or when the driver is not installed at all (Windows Server 2019 and later
# leave it out unless the SMB1Protocol feature is added).
$path = "HKLM:\SYSTEM\CurrentControlSet\Services\mrxsmb10"
if (-not (Test-Path $path)) {
    Write-Output "PASS: The SMBv1 client driver (mrxsmb10) is not installed"
    exit 0
}

$start = (Get-ItemProperty -Path $path -Name Start -ErrorAction SilentlyContinue).Start
if ($start -ne 4) {
    Write-Output "FAIL: The SMBv1 client driver (mrxsmb10) is installed and its start type is $start, not 4 (disabled)"
    exit 1
}

Write-Output "PASS: The SMBv1 client driver (mrxsmb10) is disabled"
exit 0
