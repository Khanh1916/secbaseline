# A grace period of 0 turns the post-authentication actions off.
Set-LapsPolicy @{ BackupDirectory = 2; PostAuthenticationResetDelay = 0 }
