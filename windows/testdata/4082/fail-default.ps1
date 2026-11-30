# The policy sets a password length only: BackupDirectory defaults to 0.
Set-LapsPolicy @{ PasswordLength = 20 }
