# The policy lets the password expiration time exceed the password age.
Set-LapsPolicy @{ BackupDirectory = 2; PwdExpirationProtectionEnabled = 0 }
