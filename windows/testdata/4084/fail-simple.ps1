# Passwords use large and small letters only.
Set-LapsPolicy @{ BackupDirectory = 2; PasswordComplexity = 2; PasswordLength = 20; PasswordAgeDays = 30 }
