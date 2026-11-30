# Ubuntu checks

CIS-style hardening checks for Ubuntu, IDs `1001–1090` and `1101–1136`. Inventory collectors `1091–1100` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform ubuntu --html ubuntu-report.html -o ubuntu-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash ubuntu/1001.sh; echo "exit=$?"
```

## Notes

- Package checks use `dpkg -s`; service checks use `systemctl`.
- Control order matches the RHEL family up to `1049`. Ubuntu has no separate NIS client control (RHEL index 50), so from `1050` (rsh) onward Ubuntu IDs are one lower than the RHEL index. `controls.yaml` holds the exact mapping.
- Debian uses the same scripts with an `11` prefix (see [`../debian`](../debian)).

<!-- BEGIN GENERATED: checklist docs -->

### Controls (137)

CIS: recommendation numbers in the CIS Ubuntu Linux 24.04 LTS Benchmark v1.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [1001](1001.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [1002](1002.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.7 | `linux.filesystem.squashfs_disabled` |
| [1003](1003.sh) | Ensure the udf kernel module is disabled | 1.1.1.8 | `linux.filesystem.udf_disabled` |
| [1004](1004.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [1005](1005.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [1006](1006.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [1007](1007.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [1008](1008.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [1009](1009.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [1010](1010.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [1011](1011.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [1012](1012.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [1013](1013.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [1014](1014.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [1015](1015.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [1016](1016.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [1017](1017.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [1018](1018.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [1019](1019.sh) | Ensure AIDE is installed | 6.3.1 | `linux.integrity.aide_installed` |
| [1020](1020.sh) | Ensure core dumps are restricted | 1.5.3 | `linux.hardening.core_dumps_restricted` |
| [1021](1021.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [1022](1022.sh) | Ensure prelink is not installed | 1.5.4 | `linux.hardening.prelink_removed` |
| [1023](1023.sh) | Ensure SELinux is installed |  | `linux.mac.selinux_installed` |
| [1024](1024.sh) | Ensure SELinux is not disabled |  | `linux.mac.selinux_not_disabled` |
| [1025](1025.sh) | Ensure SELinux mode is enforcing or permissive |  | `linux.mac.selinux_mode` |
| [1026](1026.sh) | Ensure SELinux mode is enforcing |  | `linux.mac.selinux_enforcing` |
| [1027](1027.sh) | Ensure SETroubleshoot is not installed |  | `linux.mac.setroubleshoot_removed` |
| [1028](1028.sh) | Ensure the MCS Translation Service (mcstrans) is not installed |  | `linux.mac.mcstrans_removed` |
| [1029](1029.sh) | Ensure a login warning banner is configured | 1.6.2 | `linux.banner.login_banner` |
| [1030](1030.sh) | Ensure the login banner does not disclose OS information | 1.6.1, 1.6.2, 1.6.3 | `linux.banner.banner_no_os_info` |
| [1031](1031.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [1032](1032.sh) | Ensure chrony is enabled | 2.3.3.3 | `linux.time.chrony_enabled` |
| [1033](1033.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [1034](1034.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [1035](1035.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [1036](1036.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [1037](1037.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [1038](1038.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [1039](1039.sh) | Ensure an LDAP server is not installed | 2.1.7 | `linux.services.ldap_server_removed` |
| [1040](1040.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [1041](1041.sh) | Ensure an FTP server is not installed | 2.1.6 | `linux.services.ftp_server_removed` |
| [1042](1042.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [1043](1043.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [1044](1044.sh) | Ensure Samba is not installed | 2.1.14 | `linux.services.samba_removed` |
| [1045](1045.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [1046](1046.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [1047](1047.sh) | Ensure the telnet server is not installed |  | `linux.services.telnet_server_removed` |
| [1048](1048.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [1049](1049.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [1050](1050.sh) | Ensure the rsh client is not installed | 2.2.2 | `linux.clients.rsh_removed` |
| [1051](1051.sh) | Ensure the talk client is not installed | 2.2.3 | `linux.clients.talk_removed` |
| [1052](1052.sh) | Ensure the LDAP client is not installed | 2.2.5 | `linux.clients.ldap_client_removed` |
| [1053](1053.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [1054](1054.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [1055](1055.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [1056](1056.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [1057](1057.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [1058](1058.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [1059](1059.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [1060](1060.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [1061](1061.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [1062](1062.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [1063](1063.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [1064](1064.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [1065](1065.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [1066](1066.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [1067](1067.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [1068](1068.sh) | Ensure a host firewall is enabled | 4.1.1 | `linux.firewall.firewall_enabled` |
| [1069](1069.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [1070](1070.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [1071](1071.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [1072](1072.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.14 | `linux.ssh.ssh_loglevel` |
| [1073](1073.sh) | Ensure SSH X11 forwarding is disabled | 5.1.8 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [1074](1074.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [1075](1075.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [1076](1076.sh) | Ensure rsyslog is installed and enabled | 6.1.3.1, 6.1.3.2 | `linux.logging.rsyslog_enabled` |
| [1077](1077.sh) | Ensure permissions on log files are configured | 6.1.4.1 | `linux.logging.log_file_perms` |
| [1078](1078.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [1079](1079.sh) | Ensure auditd is installed | 6.2.1.1 | `linux.audit.auditd_installed` |
| [1080](1080.sh) | Ensure the auditd service is enabled and running | 6.2.1.2 | `linux.audit.auditd_enabled` |
| [1081](1081.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [1082](1082.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [1083](1083.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [1084](1084.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [1085](1085.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [1086](1086.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [1087](1087.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [1088](1088.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [1089](1089.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [1090](1090.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [1101](1101.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [1102](1102.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.11 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [1103](1103.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.10 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [1104](1104.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [1105](1105.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.9 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [1106](1106.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [1107](1107.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.13 | `linux.ssh.ssh_login_grace_time` |
| [1108](1108.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.7 | `linux.ssh.ssh_client_alive_configured` |
| [1109](1109.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.18 | `linux.ssh.ssh_max_startups` |
| [1110](1110.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.17 | `linux.ssh.ssh_max_sessions` |
| [1111](1111.sh) | Ensure an SSH warning banner is configured | 5.1.5 | `linux.ssh.ssh_banner_configured` |
| [1112](1112.sh) | Ensure SSH does not offer weak ciphers | 5.1.6 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [1113](1113.sh) | Ensure SSH does not offer weak MACs | 5.1.15 | `linux.ssh.ssh_weak_macs_disabled` |
| [1114](1114.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.12 | `linux.ssh.ssh_weak_kex_disabled` |
| [1115](1115.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [1116](1116.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [1117](1117.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [1118](1118.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [1119](1119.sh) | Ensure no duplicate UIDs exist | 7.2.5 | `linux.accounts.no_duplicate_uids` |
| [1120](1120.sh) | Ensure no duplicate GIDs exist | 7.2.6 | `linux.accounts.no_duplicate_gids` |
| [1121](1121.sh) | Ensure no duplicate user names exist | 7.2.7 | `linux.accounts.no_duplicate_user_names` |
| [1122](1122.sh) | Ensure no duplicate group names exist | 7.2.8 | `linux.accounts.no_duplicate_group_names` |
| [1123](1123.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [1124](1124.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [1125](1125.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [1126](1126.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [1127](1127.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [1128](1128.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [1129](1129.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [1130](1130.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [1131](1131.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [1132](1132.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [1133](1133.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [1134](1134.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [1135](1135.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [1136](1136.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [1137](1137.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [1138](1138.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [1139](1139.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [1140](1140.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [1141](1141.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [1142](1142.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [1143](1143.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [1144](1144.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [1145](1145.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [1146](1146.sh) | Ensure journald service is enabled and active | 6.1.1.1 | `linux.logging.journald_enabled` |
| [1147](1147.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 1091 | SSH authorized_keys per user | `collect.ssh_keys` |
| 1092 | Local account names | `collect.accounts` |
| 1093 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 1094 | Effective password policy | `collect.password_policy` |
| 1095 | OS, kernel and patch level | `collect.patching` |
| 1096 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 1097 | Files in the directories given with --folders | `collect.file_listing` |
| 1098 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 1099 | Host firewall rules | `collect.firewall_rules` |
| 1100 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
