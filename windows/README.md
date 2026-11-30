# Windows checks

Security baseline checks for Microsoft Windows, IDs `4001–4026` and `4037–4078`. Inventory collectors `4027–4036`
are served by the Go binary (`checklist <id>`), not by scripts here.

Each PowerShell script runs on the target host with no arguments, prints exactly one
`PASS: <reason>` or `FAIL: <reason>` line, and exits `0` (pass) or `1` (fail).

## Usage

Run from an **elevated** PowerShell prompt: `secedit` and `auditpol` need Administrator rights, and
without them the affected checks report `FAIL` with the reason.

```powershell
.\checklist\checklist.exe run --html windows-report.html -o windows-report.json
```

Run one check:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File windows\4001.ps1; "exit=$LASTEXITCODE"
```

## Notes

- The checks work in any display language. Password and lockout checks (`4001`–`4006`) read the
  local security policy exported by `secedit`; without elevation, `4001`, `4003`, `4005` and `4006`
  fall back to `net accounts`, read by field position rather than by its localized labels.
- Audit checks (`4010`–`4024`) read `auditpol /backup`, which identifies subcategories by GUID and
  settings by number. A subcategory set to Success and Failure includes both. Most require
  Success; Directory Service Access (`4016`) and Account Lockout (`4018`) require Failure, as the
  CIS benchmark does: Account Lockout logs only failed logons to a locked account (event 4625),
  so Success alone records nothing.
- `4007` reads user rights exported by `secedit` and needs elevation; a right that no account
  holds is not exported at all, which is the compliant state.
- `4009` and `4053` find the built-in Guest and Administrator accounts by SID (`-501`, `-500`),
  so a renamed account and localized names are handled.
- Settings that Group Policy can override are read with the policy value first: Remote Desktop
  (`4039`) and the firewall profiles in effect (`4040`, the active store).
- Checks that use `secedit` or `auditpol` export the policy to a temporary file and delete it
  afterwards.
- `4026.ps1` uses `Get-WBPolicy`, which exists only where Windows Server Backup is installed.
- Verdict cases for every check are in `testdata/<id>/`; they change the machine's settings and
  run only in CI (see `CONTRIBUTING.md`).

<!-- BEGIN GENERATED: checklist docs -->

### Controls (76)

CIS: recommendation numbers in the CIS Microsoft Windows Server 2022 Benchmark v4.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [4001](4001.ps1) | Ensure minimum password length is 8 or more characters | 1.1.4 | `windows.password.min_length` |
| [4002](4002.ps1) | Ensure password complexity requirements are enabled | 1.1.5 | `windows.password.complexity` |
| [4003](4003.ps1) | Ensure password history remembers 24 or more passwords | 1.1.1 | `windows.password.history` |
| [4004](4004.ps1) | Ensure passwords are not stored using reversible encryption | 1.1.7 | `windows.password.no_reversible_encryption` |
| [4005](4005.ps1) | Ensure account lockout duration is 15 minutes or more | 1.2.1 | `windows.lockout.duration` |
| [4006](4006.ps1) | Ensure account lockout threshold is between 1 and 5 attempts | 1.2.2 | `windows.lockout.threshold` |
| [4007](4007.ps1) | Ensure 'Act as part of the operating system' is assigned to No One | 2.2.4 | `windows.rights.act_as_os` |
| [4008](4008.ps1) | Ensure a logon legal notice title and text are configured | 2.3.7.4, 2.3.7.5 | `windows.banner.legal_notice` |
| [4009](4009.ps1) | Ensure the Guest account is disabled | 2.3.1.1 | `windows.accounts.guest_disabled` |
| [4010](4010.ps1) | Ensure 'Application Group Management' auditing includes Success | 17.2.1 | `windows.audit.application_group_management` |
| [4011](4011.ps1) | Ensure 'Computer Account Management' auditing includes Success | 17.2.2 | `windows.audit.computer_account_management` |
| [4012](4012.ps1) | Ensure 'Distribution Group Management' auditing includes Success | 17.2.3 | `windows.audit.distribution_group_management` |
| [4013](4013.ps1) | Ensure 'Other Account Management Events' auditing includes Success | 17.2.4 | `windows.audit.other_account_management_events` |
| [4014](4014.ps1) | Ensure 'Security Group Management' auditing includes Success | 17.2.5 | `windows.audit.security_group_management` |
| [4015](4015.ps1) | Ensure 'Process Creation' auditing includes Success | 17.3.2 | `windows.audit.process_creation` |
| [4016](4016.ps1) | Ensure 'Directory Service Access' auditing includes Failure | 17.4.1 | `windows.audit.directory_service_access` |
| [4017](4017.ps1) | Ensure 'Directory Service Changes' auditing includes Success | 17.4.2 | `windows.audit.directory_service_changes` |
| [4018](4018.ps1) | Ensure 'Account Lockout' auditing includes Failure | 17.5.1 | `windows.audit.account_lockout` |
| [4019](4019.ps1) | Ensure 'Logoff' auditing includes Success | 17.5.3 | `windows.audit.logoff` |
| [4020](4020.ps1) | Ensure 'Other Logon/Logoff Events' auditing includes Success | 17.5.5 | `windows.audit.other_logon_logoff_events` |
| [4021](4021.ps1) | Ensure 'Special Logon' auditing includes Success | 17.5.6 | `windows.audit.special_logon` |
| [4022](4022.ps1) | Ensure 'Audit Policy Change' auditing includes Success | 17.7.1 | `windows.audit.audit_policy_change` |
| [4023](4023.ps1) | Ensure 'Authentication Policy Change' auditing includes Success | 17.7.2 | `windows.audit.authentication_policy_change` |
| [4024](4024.ps1) | Ensure 'Sensitive Privilege Use' auditing includes Success | 17.8.1 | `windows.audit.sensitive_privilege_use` |
| [4025](4025.ps1) | Ensure antivirus real-time protection is enabled | 18.10.43.10.3 | `windows.defender.realtime_protection` |
| [4026](4026.ps1) | Ensure a Windows Server Backup policy is configured |  | `windows.backup.policy` |
| [4037](4037.ps1) | Ensure the SMBv1 server protocol is disabled | 18.4.3 | `windows.network.smb1_disabled` |
| [4038](4038.ps1) | Ensure the SMB server requires message signing | 2.3.9.2 | `windows.network.smb_signing_required` |
| [4039](4039.ps1) | Ensure Remote Desktop requires Network Level Authentication | 18.10.57.3.9.4 | `windows.remote.rdp_nla_required` |
| [4040](4040.ps1) | Ensure Windows Firewall is enabled for all profiles | 9.1.1, 9.2.1, 9.3.1 | `windows.firewall.all_profiles_enabled` |
| [4041](4041.ps1) | Ensure User Account Control is enabled | 2.3.17.6 | `windows.uac.enabled` |
| [4042](4042.ps1) | Ensure UAC prompts administrators for consent or credentials on the secure desktop | 2.3.17.2 | `windows.uac.admin_consent_prompt` |
| [4043](4043.ps1) | Ensure LLMNR (multicast name resolution) is disabled | 18.6.4.4 | `windows.network.llmnr_disabled` |
| [4044](4044.ps1) | Ensure WDigest does not store plaintext credentials | 18.4.7 | `windows.credentials.wdigest_disabled` |
| [4045](4045.ps1) | Ensure LSA protection (RunAsPPL) is enabled | 18.9.26.2 | `windows.credentials.lsa_protection` |
| [4046](4046.ps1) | Ensure anonymous enumeration of accounts and shares is restricted | 2.3.10.2, 2.3.10.3 | `windows.network.anonymous_enumeration_restricted` |
| [4047](4047.ps1) | Ensure LAN Manager authentication accepts NTLMv2 only | 2.3.11.7 | `windows.network.ntlmv2_only` |
| [4048](4048.ps1) | Ensure AutoPlay is turned off for all drives | 18.10.8.3 | `windows.hardening.autorun_disabled` |
| [4049](4049.ps1) | Ensure the Remote Registry service is disabled |  | `windows.services.remote_registry_disabled` |
| [4050](4050.ps1) | Ensure PowerShell script block logging is enabled | 18.10.87.1 | `windows.logging.powershell_script_block` |
| [4051](4051.ps1) | Ensure the Security event log is at least 196608 KB | 18.10.26.2.2 | `windows.logging.security_log_size` |
| [4052](4052.ps1) | Ensure BitLocker protects the operating system drive |  | `windows.encryption.bitlocker_os_drive` |
| [4053](4053.ps1) | Ensure the built-in Administrator account is renamed | 2.3.1.3 | `windows.accounts.administrator_renamed` |
| [4054](4054.ps1) | Ensure the machine inactivity limit is 900 seconds or less | 2.3.7.3 | `windows.session.inactivity_limit` |
| [4055](4055.ps1) | Ensure the SMB client requires message signing | 2.3.8.1 | `windows.network.smb_client_signing_required` |
| [4056](4056.ps1) | Ensure LAN Manager hashes are not stored | 2.3.11.5 | `windows.credentials.lm_hash_not_stored` |
| [4057](4057.ps1) | Ensure anonymous access to named pipes and shares is restricted | 2.3.10.10 | `windows.network.null_session_shares_restricted` |
| [4058](4058.ps1) | Ensure Everyone permissions do not apply to anonymous users | 2.3.10.5 | `windows.network.everyone_excludes_anonymous` |
| [4059](4059.ps1) | Ensure insecure guest logons to SMB servers are disabled | 18.6.8.1 | `windows.network.insecure_guest_logons_disabled` |
| [4060](4060.ps1) | Ensure the SMBv1 client driver is disabled | 18.4.2 | `windows.network.smb1_client_disabled` |
| [4061](4061.ps1) | Ensure accounts with blank passwords can log on only at the console | 2.3.1.2 | `windows.accounts.blank_password_console_only` |
| [4062](4062.ps1) | Ensure UAC prompts on the secure desktop | 2.3.17.7 | `windows.uac.secure_desktop` |
| [4063](4063.ps1) | Ensure UAC automatically denies elevation requests from standard users | 2.3.17.3 | `windows.uac.standard_user_elevation_denied` |
| [4064](4064.ps1) | Ensure Admin Approval Mode is on for the built-in Administrator | 2.3.17.1 | `windows.uac.builtin_admin_approval_mode` |
| [4065](4065.ps1) | Ensure process creation events include the command line | 18.9.3.1 | `windows.logging.process_command_line` |
| [4066](4066.ps1) | Ensure Remote Desktop always prompts for a password | 18.10.57.3.9.1 | `windows.remote.rdp_always_prompt_password` |
| [4067](4067.ps1) | Ensure the Remote Desktop client cannot save passwords | 18.10.57.2.2 | `windows.remote.rdp_password_saving_disabled` |
| [4068](4068.ps1) | Ensure the WinRM service does not allow Basic authentication | 18.10.89.2.1 | `windows.remote.winrm_basic_auth_disabled` |
| [4069](4069.ps1) | Ensure maximum password age is 365 days or less, but not 0 | 1.1.2 | `windows.password.max_age` |
| [4070](4070.ps1) | Ensure minimum password age is 1 day or more | 1.1.3 | `windows.password.min_age` |
| [4071](4071.ps1) | Ensure the account lockout counter resets after 15 minutes or more | 1.2.4 | `windows.lockout.reset_counter` |
| [4072](4072.ps1) | Ensure 'Credential Validation' auditing includes Success and Failure | 17.1.1 | `windows.audit.credential_validation` |
| [4073](4073.ps1) | Ensure 'User Account Management' auditing includes Success and Failure | 17.2.6 | `windows.audit.user_account_management` |
| [4074](4074.ps1) | Ensure 'Logon' auditing includes Success and Failure | 17.5.4 | `windows.audit.logon` |
| [4075](4075.ps1) | Ensure 'Group Membership' auditing includes Success | 17.5.2 | `windows.audit.group_membership` |
| [4076](4076.ps1) | Ensure 'Security State Change' auditing includes Success | 17.9.3 | `windows.audit.security_state_change` |
| [4077](4077.ps1) | Ensure 'Security System Extension' auditing includes Success | 17.9.4 | `windows.audit.security_system_extension` |
| [4078](4078.ps1) | Ensure 'System Integrity' auditing includes Success and Failure | 17.9.5 | `windows.audit.system_integrity` |
| [4079](4079.ps1) | Ensure virtualization-based security is turned on and requires Secure Boot | 18.9.5.1, 18.9.5.2 | `windows.hardening.vbs_enabled` |
| [4080](4080.ps1) | Ensure virtualization-based protection of code integrity (memory integrity) is turned on | 18.9.5.3 | `windows.hardening.memory_integrity` |
| [4081](4081.ps1) | Ensure Credential Guard is turned on | 18.9.5.5 | `windows.credentials.credential_guard` |
| [4082](4082.ps1) | Ensure Windows LAPS backs up the local administrator password | 18.9.25.1 | `windows.accounts.laps_backup` |
| [4083](4083.ps1) | Ensure Windows LAPS encrypts the password and enforces its maximum age | 18.9.25.2, 18.9.25.3 | `windows.accounts.laps_password_protection` |
| [4084](4084.ps1) | Ensure Windows LAPS passwords are complex, at least 15 characters long and at most 30 days old | 18.9.25.4, 18.9.25.5, 18.9.25.6 | `windows.accounts.laps_password_settings` |
| [4085](4085.ps1) | Ensure Windows LAPS resets the password within 8 hours after it is used | 18.9.25.7, 18.9.25.8 | `windows.accounts.laps_post_authentication` |
| [4086](4086.ps1) | Ensure the Windows PowerShell 2.0 feature is removed |  | `windows.hardening.powershell_v2_removed` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 4027 | SSH authorized_keys per user | `collect.ssh_keys` |
| 4028 | Local account names | `collect.accounts` |
| 4029 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 4030 | Effective password policy | `collect.password_policy` |
| 4031 | OS, kernel and patch level | `collect.patching` |
| 4032 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 4033 | Files in the directories given with --folders | `collect.file_listing` |
| 4034 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 4035 | Host firewall rules | `collect.firewall_rules` |
| 4036 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
