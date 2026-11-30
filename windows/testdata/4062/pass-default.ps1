# PromptOnSecureDesktop is not set: the Windows default is 1.
Remove-RegistryValue 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System' PromptOnSecureDesktop
