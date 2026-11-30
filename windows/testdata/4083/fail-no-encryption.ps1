# The policy stores the password in Active Directory unencrypted.
Set-LapsPolicy @{ BackupDirectory = 2; ADPasswordEncryptionEnabled = 0 }
