# Credential Guard is configured neither by policy nor in the registry.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$lsa = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
Remove-RegistryValue $policy LsaCfgFlags
Remove-RegistryValue $lsa LsaCfgFlags
