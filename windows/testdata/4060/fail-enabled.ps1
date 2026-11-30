# The SMBv1 client driver starts on demand.
$path = "HKLM:\SYSTEM\CurrentControlSet\Services\mrxsmb10"
if (-not (Test-Path $path)) { Skip-Case 'the SMBv1 client driver is not installed on this runner' }
Set-RegistryValue $path Start 3
