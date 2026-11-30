# Group Policy turns on VBS and memory integrity with UEFI lock.
$policy = 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\DeviceGuard'
Set-RegistryValue $policy EnableVirtualizationBasedSecurity 1
Set-RegistryValue $policy HypervisorEnforcedCodeIntegrity 1
