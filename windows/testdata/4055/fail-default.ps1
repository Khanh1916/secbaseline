# RequireSecuritySignature is not set: the Windows default is 0.
Remove-RegistryValue 'HKLM:\SYSTEM\CurrentControlSet\Services\LanmanWorkstation\Parameters' RequireSecuritySignature
