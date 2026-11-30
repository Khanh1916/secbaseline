# Bad password counts reset after 15 minutes.
Set-SecurityPolicy @{ LockoutBadCount = 5; ResetLockoutCount = 15; LockoutDuration = 15 }
