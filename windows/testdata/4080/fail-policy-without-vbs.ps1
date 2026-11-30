# Group Policy turns on memory integrity but turns VBS off.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
Set-RegistryValue $policy HypervisorEnforcedCodeIntegrity 2
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 0
