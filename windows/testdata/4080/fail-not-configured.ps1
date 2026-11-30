# Memory integrity is configured neither by policy nor in the registry.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
$scenario = 'HKLM:\SYSTEM\CurrentControlSet\Control\DeviceGuard\Scenarios\HypervisorEnforcedCodeIntegrity'
Remove-RegistryValue $policy HypervisorEnforcedCodeIntegrity
Remove-RegistryValue $scenario Enabled
