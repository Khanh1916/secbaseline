# No policy; the registry turns on VBS and requires Secure Boot and DMA protection.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
Remove-RegistryValue $policy EnableVirtualizationBasedSecurity
Remove-RegistryValue $policy RequirePlatformSecurityFeatures
Set-RegistryValue $local EnableVirtualizationBasedSecurity 1
Set-RegistryValue $local RequirePlatformSecurityFeatures 3
