# The registry turns on Credential Guard, but Group Policy turns it off and wins.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$local = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard'
$lsa = 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa'
Set-RegistryValue $policy LsaCfgFlags 0
Remove-RegistryValue $policy EnableVirtualizationBasedSecurity
Set-RegistryValue $local EnableVirtualizationBasedSecurity 1
Set-RegistryValue $lsa LsaCfgFlags 1
