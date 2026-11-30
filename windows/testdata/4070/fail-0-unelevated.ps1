# Passwords can be changed at once, read without elevation (net accounts).
Set-SecurityPolicy @{ MinimumPasswordAge = 0; MaximumPasswordAge = 365 }
