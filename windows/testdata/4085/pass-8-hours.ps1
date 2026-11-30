# Reset the password and sign out 8 hours after it is used.
Set-LapsPolicy @{ BackupDirectory = 2; PostAuthenticationResetDelay = 8; PostAuthenticationActions = 3 }
