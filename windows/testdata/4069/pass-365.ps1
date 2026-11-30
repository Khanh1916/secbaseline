# Passwords expire after 365 days.
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 365 }
