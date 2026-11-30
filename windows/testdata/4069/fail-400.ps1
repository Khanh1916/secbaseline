# Passwords expire after 400 days.
Set-SecurityPolicy @{ MinimumPasswordAge = 1; MaximumPasswordAge = 400 }
