# The policy turns on encryption and expiration protection.
Set-LapsPolicy @{ BackupDirectory = 2; PwdExpirationProtectionEnabled = 1; ADPasswordEncryptionEnabled = 1 }
