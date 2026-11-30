# Windows LAPS Group Policy turns backups off.
Set-LapsPolicy @{ BackupDirectory = 0 }
