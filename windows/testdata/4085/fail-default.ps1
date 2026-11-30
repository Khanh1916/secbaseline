# Only the backup is set: the default grace period is 24 hours.
Set-LapsPolicy @{ BackupDirectory = 2 }
