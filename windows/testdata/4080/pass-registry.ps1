# No policy; memory integrity is turned on in the registry, as Windows Security does.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$scenario = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity'
Remove-RegistryValue $policy HypervisorEnforcedCodeIntegrity
Set-RegistryValue $scenario Enabled 1
