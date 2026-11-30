# Passwords expire after 400 days, read without elevation (net accounts).
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 400 }
