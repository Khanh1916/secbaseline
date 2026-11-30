# Debian checks

CIS-style hardening checks for Debian, IDs `11001–11090` and `11101–11136`. Inventory collectors `11091–11100` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform debian --html debian-report.html -o debian-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash debian/11001.sh; echo "exit=$?"
```

## Notes

- These scripts were copied from [`../ubuntu`](../ubuntu) and renamed with [`rename.sh`](rename.sh) (`1001.sh` → `11001.sh`). A fix to one usually belongs in both.
- The two directories hold the same checks; there are no intentional differences.

<!-- BEGIN GENERATED: checklist docs -->

### Controls (137)

CIS: recommendation numbers in the CIS Debian Linux 12 Benchmark v1.1.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [11001](11001.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [11002](11002.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.7 | `linux.filesystem.squashfs_disabled` |
| [11003](11003.sh) | Ensure the udf kernel module is disabled | 1.1.1.8 | `linux.filesystem.udf_disabled` |
| [11004](11004.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [11005](11005.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [11006](11006.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [11007](11007.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [11008](11008.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [11009](11009.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [11010](11010.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [11011](11011.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [11012](11012.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [11013](11013.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [11014](11014.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [11015](11015.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [11016](11016.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [11017](11017.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [11018](11018.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [11019](11019.sh) | Ensure AIDE is installed | 6.3.1 | `linux.integrity.aide_installed` |
| [11020](11020.sh) | Ensure core dumps are restricted | 1.5.3 | `linux.hardening.core_dumps_restricted` |
| [11021](11021.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [11022](11022.sh) | Ensure prelink is not installed |  | `linux.hardening.prelink_removed` |
| [11023](11023.sh) | Ensure SELinux is installed |  | `linux.mac.selinux_installed` |
| [11024](11024.sh) | Ensure SELinux is not disabled |  | `linux.mac.selinux_not_disabled` |
| [11025](11025.sh) | Ensure SELinux mode is enforcing or permissive |  | `linux.mac.selinux_mode` |
| [11026](11026.sh) | Ensure SELinux mode is enforcing |  | `linux.mac.selinux_enforcing` |
| [11027](11027.sh) | Ensure SETroubleshoot is not installed |  | `linux.mac.setroubleshoot_removed` |
| [11028](11028.sh) | Ensure the MCS Translation Service (mcstrans) is not installed |  | `linux.mac.mcstrans_removed` |
| [11029](11029.sh) | Ensure a login warning banner is configured | 1.6.2 | `linux.banner.login_banner` |
| [11030](11030.sh) | Ensure the login banner does not disclose OS information | 1.6.1, 1.6.2, 1.6.3 | `linux.banner.banner_no_os_info` |
| [11031](11031.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [11032](11032.sh) | Ensure chrony is enabled | 2.3.3.3 | `linux.time.chrony_enabled` |
| [11033](11033.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [11034](11034.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [11035](11035.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [11036](11036.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [11037](11037.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [11038](11038.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [11039](11039.sh) | Ensure an LDAP server is not installed | 2.1.7 | `linux.services.ldap_server_removed` |
| [11040](11040.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [11041](11041.sh) | Ensure an FTP server is not installed | 2.1.6 | `linux.services.ftp_server_removed` |
| [11042](11042.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [11043](11043.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [11044](11044.sh) | Ensure Samba is not installed | 2.1.14 | `linux.services.samba_removed` |
| [11045](11045.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [11046](11046.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [11047](11047.sh) | Ensure the telnet server is not installed |  | `linux.services.telnet_server_removed` |
| [11048](11048.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [11049](11049.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [11050](11050.sh) | Ensure the rsh client is not installed | 2.2.2 | `linux.clients.rsh_removed` |
| [11051](11051.sh) | Ensure the talk client is not installed | 2.2.3 | `linux.clients.talk_removed` |
| [11052](11052.sh) | Ensure the LDAP client is not installed | 2.2.5 | `linux.clients.ldap_client_removed` |
| [11053](11053.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [11054](11054.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [11055](11055.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [11056](11056.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [11057](11057.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [11058](11058.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [11059](11059.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [11060](11060.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [11061](11061.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [11062](11062.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [11063](11063.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [11064](11064.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [11065](11065.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [11066](11066.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [11067](11067.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [11068](11068.sh) | Ensure a host firewall is enabled | 4.1.1 | `linux.firewall.firewall_enabled` |
| [11069](11069.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [11070](11070.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [11071](11071.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [11072](11072.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.14 | `linux.ssh.ssh_loglevel` |
| [11073](11073.sh) | Ensure SSH X11 forwarding is disabled | 5.1.8 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [11074](11074.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [11075](11075.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [11076](11076.sh) | Ensure rsyslog is installed and enabled | 6.1.3.1, 6.1.3.2 | `linux.logging.rsyslog_enabled` |
| [11077](11077.sh) | Ensure permissions on log files are configured | 6.1.4.1 | `linux.logging.log_file_perms` |
| [11078](11078.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [11079](11079.sh) | Ensure auditd is installed | 6.2.1.1 | `linux.audit.auditd_installed` |
| [11080](11080.sh) | Ensure the auditd service is enabled and running | 6.2.1.2 | `linux.audit.auditd_enabled` |
| [11081](11081.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [11082](11082.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [11083](11083.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [11084](11084.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [11085](11085.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [11086](11086.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [11087](11087.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [11088](11088.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [11089](11089.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [11090](11090.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [11101](11101.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [11102](11102.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.11 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [11103](11103.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.10 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [11104](11104.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [11105](11105.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.9 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [11106](11106.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [11107](11107.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.13 | `linux.ssh.ssh_login_grace_time` |
| [11108](11108.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.7 | `linux.ssh.ssh_client_alive_configured` |
| [11109](11109.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.18 | `linux.ssh.ssh_max_startups` |
| [11110](11110.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.17 | `linux.ssh.ssh_max_sessions` |
| [11111](11111.sh) | Ensure an SSH warning banner is configured | 5.1.5 | `linux.ssh.ssh_banner_configured` |
| [11112](11112.sh) | Ensure SSH does not offer weak ciphers | 5.1.6 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [11113](11113.sh) | Ensure SSH does not offer weak MACs | 5.1.15 | `linux.ssh.ssh_weak_macs_disabled` |
| [11114](11114.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.12 | `linux.ssh.ssh_weak_kex_disabled` |
| [11115](11115.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [11116](11116.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [11117](11117.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [11118](11118.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [11119](11119.sh) | Ensure no duplicate UIDs exist | 7.2.5 | `linux.accounts.no_duplicate_uids` |
| [11120](11120.sh) | Ensure no duplicate GIDs exist | 7.2.6 | `linux.accounts.no_duplicate_gids` |
| [11121](11121.sh) | Ensure no duplicate user names exist | 7.2.7 | `linux.accounts.no_duplicate_user_names` |
| [11122](11122.sh) | Ensure no duplicate group names exist | 7.2.8 | `linux.accounts.no_duplicate_group_names` |
| [11123](11123.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [11124](11124.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [11125](11125.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [11126](11126.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [11127](11127.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [11128](11128.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [11129](11129.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [11130](11130.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [11131](11131.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [11132](11132.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [11133](11133.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [11134](11134.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [11135](11135.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [11136](11136.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [11137](11137.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [11138](11138.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [11139](11139.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [11140](11140.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [11141](11141.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [11142](11142.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [11143](11143.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [11144](11144.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [11145](11145.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [11146](11146.sh) | Ensure journald service is enabled and active | 6.1.1.1 | `linux.logging.journald_enabled` |
| [11147](11147.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 11091 | SSH authorized_keys per user | `collect.ssh_keys` |
| 11092 | Local account names | `collect.accounts` |
| 11093 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 11094 | Effective password policy | `collect.password_policy` |
| 11095 | OS, kernel and patch level | `collect.patching` |
| 11096 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 11097 | Files in the directories given with --folders | `collect.file_listing` |
| 11098 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 11099 | Host firewall rules | `collect.firewall_rules` |
| 11100 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
