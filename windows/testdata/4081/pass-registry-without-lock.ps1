# No policy; the registry turns on VBS and Credential Guard without lock.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
$lsa = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
Remove-RegistryValue $policy EnableVirtualizationBasedSecurity
Remove-RegistryValue $policy LsaCfgFlags
Set-RegistryValue $local EnableVirtualizationBasedSecurity 1
Set-RegistryValue $lsa LsaCfgFlags 2
