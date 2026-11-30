# EveryoneIncludesAnonymous is not set: the Windows default is 0.
Remove-RegistryValue 'HKLM:\SYSTEM\CurrentControlSet\Control\Lsa' EveryoneIncludesAnonymous
