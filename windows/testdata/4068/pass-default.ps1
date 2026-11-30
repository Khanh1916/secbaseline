# AllowBasic is not set: the Windows default is 0.
Remove-RegistryValue 'HKLM:\SOFTWARE\Policies\Microsoft\Windows\WinRM\Service' AllowBasic
