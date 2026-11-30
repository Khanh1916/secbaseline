# Windows LAPS Group Policy backs the password up to Microsoft Entra ID.
Set-LapsPolicy @{ BackupDirectory = 1 }
