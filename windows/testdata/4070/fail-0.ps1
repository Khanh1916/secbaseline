# Passwords can be changed at once.
Set-SecurityPolicy @{ MinimumPasswordAge = 0; MaximumPasswordAge = 365 }
