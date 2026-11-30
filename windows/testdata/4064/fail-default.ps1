# FilterAdministratorToken is not set: the Windows default is 0.
Remove-RegistryValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' FilterAdministratorToken
