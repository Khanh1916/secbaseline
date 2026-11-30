# Passwords expire after 60 days, read without elevation (net accounts).
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 60 }
