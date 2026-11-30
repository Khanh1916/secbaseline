# VBS is configured neither by policy nor in the registry.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
Remove-RegistryValue $policy EnableVirtualizationBasedSecurity
Remove-RegistryValue $policy RequirePlatformSecurityFeatures
Remove-RegistryValue $local EnableVirtualizationBasedSecurity
Remove-RegistryValue $local RequirePlatformSecurityFeatures
