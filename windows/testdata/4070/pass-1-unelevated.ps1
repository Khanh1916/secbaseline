# Passwords can be changed after 1 day, read without elevation (net accounts).
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 365 }
