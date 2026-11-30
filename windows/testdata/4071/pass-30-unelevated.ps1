# Bad password counts reset after 30 minutes, read without elevation (net accounts).
Set-SecurityPolicy @{ LockoutBadCount = 5; ResetLockoutCount = 30; LockoutDuration = 30 }
