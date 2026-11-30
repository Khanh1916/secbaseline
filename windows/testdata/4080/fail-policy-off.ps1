# The registry turns on memory integrity, but Group Policy turns it off and wins.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$scenario = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity'
Set-RegistryValue $policy HypervisorEnforcedCodeIntegrity 0
Set-RegistryValue $scenario Enabled 1
