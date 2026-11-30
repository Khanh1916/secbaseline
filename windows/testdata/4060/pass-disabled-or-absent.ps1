# The SMBv1 client driver is disabled, or not installed.
$path = "HKLM:\SYSTEM\CurrentControlSet\Services\mrxsmb10"
if (Test-Path $path) { Set-RegistryValue $path Start 4 }
