# Bad password counts reset after 10 minutes.
Set-SecurityPolicy @{ LockoutBadCount = 5; ResetLockoutCount = 10; LockoutDuration = 15 }
