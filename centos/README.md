# CentOS checks

CIS-style hardening checks for CentOS, IDs `5001–5091` and `5102–5137`. Inventory collectors `5092–5101` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform centos --html centos-report.html -o centos-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash centos/5001.sh; echo "exit=$?"
```

## Notes

- Identical to [`../redhat`](../redhat) except `5030.sh`, whose banner check looks for "CentOS".

<!-- BEGIN GENERATED: checklist docs -->

### Controls (138)

CIS: recommendation numbers in the CIS Red Hat Enterprise Linux 9 Benchmark v2.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [5001](5001.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [5002](5002.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.6 | `linux.filesystem.squashfs_disabled` |
| [5003](5003.sh) | Ensure the udf kernel module is disabled | 1.1.1.7 | `linux.filesystem.udf_disabled` |
| [5004](5004.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [5005](5005.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [5006](5006.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [5007](5007.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [5008](5008.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [5009](5009.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [5010](5010.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [5011](5011.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [5012](5012.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [5013](5013.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [5014](5014.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [5015](5015.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [5016](5016.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [5017](5017.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [5018](5018.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [5019](5019.sh) | Ensure AIDE is installed | 6.1.1 | `linux.integrity.aide_installed` |
| [5020](5020.sh) | Ensure core dumps are restricted |  | `linux.hardening.core_dumps_restricted` |
| [5021](5021.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [5022](5022.sh) | Ensure prelink is not installed |  | `linux.hardening.prelink_removed` |
| [5023](5023.sh) | Ensure SELinux is installed | 1.3.1.1 | `linux.mac.selinux_installed` |
| [5024](5024.sh) | Ensure SELinux is not disabled | 1.3.1.4 | `linux.mac.selinux_not_disabled` |
| [5025](5025.sh) | Ensure SELinux mode is enforcing or permissive | 1.3.1.4 | `linux.mac.selinux_mode` |
| [5026](5026.sh) | Ensure SELinux mode is enforcing | 1.3.1.5 | `linux.mac.selinux_enforcing` |
| [5027](5027.sh) | Ensure SETroubleshoot is not installed | 1.3.1.8 | `linux.mac.setroubleshoot_removed` |
| [5028](5028.sh) | Ensure the MCS Translation Service (mcstrans) is not installed | 1.3.1.7 | `linux.mac.mcstrans_removed` |
| [5029](5029.sh) | Ensure a login warning banner is configured | 1.7.2 | `linux.banner.login_banner` |
| [5030](5030.sh) | Ensure the login banner does not disclose OS information | 1.7.1, 1.7.2, 1.7.3 | `linux.banner.banner_no_os_info` |
| [5031](5031.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [5032](5032.sh) | Ensure chrony is enabled | 2.3.1 | `linux.time.chrony_enabled` |
| [5033](5033.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [5034](5034.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [5035](5035.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [5036](5036.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [5037](5037.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [5038](5038.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [5039](5039.sh) | Ensure an LDAP server is not installed |  | `linux.services.ldap_server_removed` |
| [5040](5040.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [5041](5041.sh) | Ensure an FTP server is not installed | 2.1.7 | `linux.services.ftp_server_removed` |
| [5042](5042.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [5043](5043.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [5044](5044.sh) | Ensure Samba is not installed | 2.1.6 | `linux.services.samba_removed` |
| [5045](5045.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [5046](5046.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [5047](5047.sh) | Ensure the telnet server is not installed | 2.1.15 | `linux.services.telnet_server_removed` |
| [5048](5048.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [5049](5049.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [5050](5050.sh) | Ensure the NIS client is not installed | 2.2.3 | `linux.clients.nis_client_removed` |
| [5051](5051.sh) | Ensure the rsh client is not installed |  | `linux.clients.rsh_removed` |
| [5052](5052.sh) | Ensure the talk client is not installed |  | `linux.clients.talk_removed` |
| [5053](5053.sh) | Ensure the LDAP client is not installed | 2.2.2 | `linux.clients.ldap_client_removed` |
| [5054](5054.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [5055](5055.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [5056](5056.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [5057](5057.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [5058](5058.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [5059](5059.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [5060](5060.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [5061](5061.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [5062](5062.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [5063](5063.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [5064](5064.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [5065](5065.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [5066](5066.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [5067](5067.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [5068](5068.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [5069](5069.sh) | Ensure a host firewall is enabled | 4.1.2 | `linux.firewall.firewall_enabled` |
| [5070](5070.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [5071](5071.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [5072](5072.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [5073](5073.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.15 | `linux.ssh.ssh_loglevel` |
| [5074](5074.sh) | Ensure SSH X11 forwarding is disabled | 5.1.10 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [5075](5075.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [5076](5076.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [5077](5077.sh) | Ensure rsyslog is installed and enabled | 6.2.3.1, 6.2.3.2 | `linux.logging.rsyslog_enabled` |
| [5078](5078.sh) | Ensure permissions on log files are configured | 6.2.4.1 | `linux.logging.log_file_perms` |
| [5079](5079.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [5080](5080.sh) | Ensure auditd is installed | 6.3.1.1 | `linux.audit.auditd_installed` |
| [5081](5081.sh) | Ensure the auditd service is enabled and running | 6.3.1.4 | `linux.audit.auditd_enabled` |
| [5082](5082.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [5083](5083.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [5084](5084.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [5085](5085.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [5086](5086.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [5087](5087.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [5088](5088.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [5089](5089.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [5090](5090.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [5091](5091.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [5102](5102.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [5103](5103.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.13 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [5104](5104.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.12 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [5105](5105.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [5106](5106.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.11 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [5107](5107.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [5108](5108.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.14 | `linux.ssh.ssh_login_grace_time` |
| [5109](5109.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.9 | `linux.ssh.ssh_client_alive_configured` |
| [5110](5110.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.17 | `linux.ssh.ssh_max_startups` |
| [5111](5111.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.18 | `linux.ssh.ssh_max_sessions` |
| [5112](5112.sh) | Ensure an SSH warning banner is configured | 5.1.8 | `linux.ssh.ssh_banner_configured` |
| [5113](5113.sh) | Ensure SSH does not offer weak ciphers | 5.1.4 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [5114](5114.sh) | Ensure SSH does not offer weak MACs | 5.1.6 | `linux.ssh.ssh_weak_macs_disabled` |
| [5115](5115.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.5 | `linux.ssh.ssh_weak_kex_disabled` |
| [5116](5116.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [5117](5117.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [5118](5118.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [5119](5119.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [5120](5120.sh) | Ensure no duplicate UIDs exist | 7.2.4 | `linux.accounts.no_duplicate_uids` |
| [5121](5121.sh) | Ensure no duplicate GIDs exist | 7.2.5 | `linux.accounts.no_duplicate_gids` |
| [5122](5122.sh) | Ensure no duplicate user names exist | 7.2.6 | `linux.accounts.no_duplicate_user_names` |
| [5123](5123.sh) | Ensure no duplicate group names exist | 7.2.7 | `linux.accounts.no_duplicate_group_names` |
| [5124](5124.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [5125](5125.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [5126](5126.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [5127](5127.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [5128](5128.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [5129](5129.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [5130](5130.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [5131](5131.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [5132](5132.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [5133](5133.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [5134](5134.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [5135](5135.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [5136](5136.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [5137](5137.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [5138](5138.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [5139](5139.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [5140](5140.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [5141](5141.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [5142](5142.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [5143](5143.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [5144](5144.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [5145](5145.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [5146](5146.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [5147](5147.sh) | Ensure journald service is enabled and active | 6.2.1.1 | `linux.logging.journald_enabled` |
| [5148](5148.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 5092 | SSH authorized_keys per user | `collect.ssh_keys` |
| 5093 | Local account names | `collect.accounts` |
| 5094 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 5095 | Effective password policy | `collect.password_policy` |
| 5096 | OS, kernel and patch level | `collect.patching` |
| 5097 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 5098 | Files in the directories given with --folders | `collect.file_listing` |
| 5099 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 5100 | Host firewall rules | `collect.firewall_rules` |
| 5101 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
