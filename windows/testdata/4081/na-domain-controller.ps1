# A domain controller, where CIS keeps Credential Guard off. A GitHub runner is
# not one, so the case runs only on a machine that already is.
if ((Get-CimInstance -ClassName Win32_ComputerSystem).DomainRole -lt 4) { Skip-Case "this machine is not a domain controller" }
