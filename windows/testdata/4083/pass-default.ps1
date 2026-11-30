# The policy backs up to Active Directory; encryption and expiration protection are on by default.
Set-LapsPolicy @{ BackupDirectory = 2 }
