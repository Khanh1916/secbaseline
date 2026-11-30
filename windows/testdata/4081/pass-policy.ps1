# Group Policy turns on VBS and Credential Guard with UEFI lock.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 1
Set-RegistryValue $policy LsaCfgFlags 1
