# Group Policy turns on VBS and requires Secure Boot.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 1
Set-RegistryValue $policy RequirePlatformSecurityFeatures 1
