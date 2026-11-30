# LimitBlankPasswordUse is not set: the Windows default is 1.
Remove-RegistryValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa' LimitBlankPasswordUse
