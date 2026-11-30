# Reset the password and restart 4 hours after it is used.
Set-LapsPolicy @{ BackupDirectory = 2; PostAuthenticationResetDelay = 4; PostAuthenticationActions = 5 }
