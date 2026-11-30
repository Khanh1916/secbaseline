# Bad password counts reset after 10 minutes, read without elevation (net accounts).
Set-SecurityPolicy @{ LockoutBadCount = 5; ResetLockoutCount = 10; LockoutDuration = 15 }
