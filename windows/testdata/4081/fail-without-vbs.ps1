# Group Policy turns on Credential Guard, but VBS is not turned on.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
Set-RegistryValue $policy LsaCfgFlags 1
Remove-RegistryValue $policy EnableVirtualizationBasedSecurity
Remove-RegistryValue $local EnableVirtualizationBasedSecurity
