# Passwords can be changed after 1 day.
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 365 }
