# The password is reset, but the account stays signed in.
Set-LapsPolicy @{ BackupDirectory = 2; PostAuthenticationResetDelay = 8; PostAuthenticationActions = 1 }
