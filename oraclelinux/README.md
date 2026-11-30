# Oracle Linux checks

CIS-style hardening checks for Oracle Linux, IDs `100–190` and `6101–6136`. Inventory collectors `6091–6100` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform oraclelinux --html oraclelinux-report.html -o oraclelinux-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash oraclelinux/100.sh; echo "exit=$?"
```

## Notes

- IDs are `99 + index` relative to the RHEL family (`100.sh` = RHEL `2001.sh`).
- The banner check `129.sh` looks for "Oracle Linux".
- Collector IDs `6091–6100` sit outside the check range: `191–200` would overlap SUSE check `200`.

<!-- BEGIN GENERATED: checklist docs -->

### Controls (138)

CIS: recommendation numbers in the CIS Red Hat Enterprise Linux 9 Benchmark v2.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [100](100.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [101](101.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.6 | `linux.filesystem.squashfs_disabled` |
| [102](102.sh) | Ensure the udf kernel module is disabled | 1.1.1.7 | `linux.filesystem.udf_disabled` |
| [103](103.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [104](104.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [105](105.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [106](106.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [107](107.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [108](108.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [109](109.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [110](110.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [111](111.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [112](112.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [113](113.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [114](114.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [115](115.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [116](116.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [117](117.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [118](118.sh) | Ensure AIDE is installed | 6.1.1 | `linux.integrity.aide_installed` |
| [119](119.sh) | Ensure core dumps are restricted |  | `linux.hardening.core_dumps_restricted` |
| [120](120.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [121](121.sh) | Ensure prelink is not installed |  | `linux.hardening.prelink_removed` |
| [122](122.sh) | Ensure SELinux is installed | 1.3.1.1 | `linux.mac.selinux_installed` |
| [123](123.sh) | Ensure SELinux is not disabled | 1.3.1.4 | `linux.mac.selinux_not_disabled` |
| [124](124.sh) | Ensure SELinux mode is enforcing or permissive | 1.3.1.4 | `linux.mac.selinux_mode` |
| [125](125.sh) | Ensure SELinux mode is enforcing | 1.3.1.5 | `linux.mac.selinux_enforcing` |
| [126](126.sh) | Ensure SETroubleshoot is not installed | 1.3.1.8 | `linux.mac.setroubleshoot_removed` |
| [127](127.sh) | Ensure the MCS Translation Service (mcstrans) is not installed | 1.3.1.7 | `linux.mac.mcstrans_removed` |
| [128](128.sh) | Ensure a login warning banner is configured | 1.7.2 | `linux.banner.login_banner` |
| [129](129.sh) | Ensure the login banner does not disclose OS information | 1.7.1, 1.7.2, 1.7.3 | `linux.banner.banner_no_os_info` |
| [130](130.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [131](131.sh) | Ensure chrony is enabled | 2.3.1 | `linux.time.chrony_enabled` |
| [132](132.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [133](133.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [134](134.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [135](135.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [136](136.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [137](137.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [138](138.sh) | Ensure an LDAP server is not installed |  | `linux.services.ldap_server_removed` |
| [139](139.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [140](140.sh) | Ensure an FTP server is not installed | 2.1.7 | `linux.services.ftp_server_removed` |
| [141](141.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [142](142.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [143](143.sh) | Ensure Samba is not installed | 2.1.6 | `linux.services.samba_removed` |
| [144](144.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [145](145.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [146](146.sh) | Ensure the telnet server is not installed | 2.1.15 | `linux.services.telnet_server_removed` |
| [147](147.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [148](148.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [149](149.sh) | Ensure the NIS client is not installed | 2.2.3 | `linux.clients.nis_client_removed` |
| [150](150.sh) | Ensure the rsh client is not installed |  | `linux.clients.rsh_removed` |
| [151](151.sh) | Ensure the talk client is not installed |  | `linux.clients.talk_removed` |
| [152](152.sh) | Ensure the LDAP client is not installed | 2.2.2 | `linux.clients.ldap_client_removed` |
| [153](153.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [154](154.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [155](155.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [156](156.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [157](157.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [158](158.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [159](159.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [160](160.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [161](161.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [162](162.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [163](163.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [164](164.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [165](165.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [166](166.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [167](167.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [168](168.sh) | Ensure a host firewall is enabled | 4.1.2 | `linux.firewall.firewall_enabled` |
| [169](169.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [170](170.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [171](171.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [172](172.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.15 | `linux.ssh.ssh_loglevel` |
| [173](173.sh) | Ensure SSH X11 forwarding is disabled | 5.1.10 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [174](174.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [175](175.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [176](176.sh) | Ensure rsyslog is installed and enabled | 6.2.3.1, 6.2.3.2 | `linux.logging.rsyslog_enabled` |
| [177](177.sh) | Ensure permissions on log files are configured | 6.2.4.1 | `linux.logging.log_file_perms` |
| [178](178.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [179](179.sh) | Ensure auditd is installed | 6.3.1.1 | `linux.audit.auditd_installed` |
| [180](180.sh) | Ensure the auditd service is enabled and running | 6.3.1.4 | `linux.audit.auditd_enabled` |
| [181](181.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [182](182.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [183](183.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [184](184.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [185](185.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [186](186.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [187](187.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [188](188.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [189](189.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [190](190.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [6101](6101.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [6102](6102.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.13 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [6103](6103.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.12 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [6104](6104.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [6105](6105.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.11 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [6106](6106.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [6107](6107.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.14 | `linux.ssh.ssh_login_grace_time` |
| [6108](6108.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.9 | `linux.ssh.ssh_client_alive_configured` |
| [6109](6109.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.17 | `linux.ssh.ssh_max_startups` |
| [6110](6110.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.18 | `linux.ssh.ssh_max_sessions` |
| [6111](6111.sh) | Ensure an SSH warning banner is configured | 5.1.8 | `linux.ssh.ssh_banner_configured` |
| [6112](6112.sh) | Ensure SSH does not offer weak ciphers | 5.1.4 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [6113](6113.sh) | Ensure SSH does not offer weak MACs | 5.1.6 | `linux.ssh.ssh_weak_macs_disabled` |
| [6114](6114.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.5 | `linux.ssh.ssh_weak_kex_disabled` |
| [6115](6115.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [6116](6116.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [6117](6117.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [6118](6118.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [6119](6119.sh) | Ensure no duplicate UIDs exist | 7.2.4 | `linux.accounts.no_duplicate_uids` |
| [6120](6120.sh) | Ensure no duplicate GIDs exist | 7.2.5 | `linux.accounts.no_duplicate_gids` |
| [6121](6121.sh) | Ensure no duplicate user names exist | 7.2.6 | `linux.accounts.no_duplicate_user_names` |
| [6122](6122.sh) | Ensure no duplicate group names exist | 7.2.7 | `linux.accounts.no_duplicate_group_names` |
| [6123](6123.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [6124](6124.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [6125](6125.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [6126](6126.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [6127](6127.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [6128](6128.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [6129](6129.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [6130](6130.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [6131](6131.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [6132](6132.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [6133](6133.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [6134](6134.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [6135](6135.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [6136](6136.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [6137](6137.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [6138](6138.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [6139](6139.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [6140](6140.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [6141](6141.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [6142](6142.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [6143](6143.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [6144](6144.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [6145](6145.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [6146](6146.sh) | Ensure journald service is enabled and active | 6.2.1.1 | `linux.logging.journald_enabled` |
| [6147](6147.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 6091 | SSH authorized_keys per user | `collect.ssh_keys` |
| 6092 | Local account names | `collect.accounts` |
| 6093 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 6094 | Effective password policy | `collect.password_policy` |
| 6095 | OS, kernel and patch level | `collect.patching` |
| 6096 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 6097 | Files in the directories given with --folders | `collect.file_listing` |
| 6098 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 6099 | Host firewall rules | `collect.firewall_rules` |
| 6100 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
