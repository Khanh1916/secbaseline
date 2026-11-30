# Group Policy turns on VBS but sets no platform security level.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 1
Remove-RegistryValue $policy RequirePlatformSecurityFeatures
Remove-RegistryValue $local RequirePlatformSecurityFeatures
