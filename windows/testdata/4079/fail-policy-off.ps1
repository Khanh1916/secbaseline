# The registry turns on VBS, but Group Policy turns it off and wins.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 0
Set-RegistryValue $policy RequirePlatformSecurityFeatures 1
Set-RegistryValue $local EnableVirtualizationBasedSecurity 1
Set-RegistryValue $local RequirePlatformSecurityFeatures 1
