# Windows LAPS Group Policy backs the password up to Active Directory.
Set-LapsPolicy @{ BackupDirectory = 2 }
