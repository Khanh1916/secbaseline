# Passwords change every 60 days.
Set-LapsPolicy @{ BackupDirectory = 2; PasswordComplexity = 4; PasswordLength = 20; PasswordAgeDays = 60 }
