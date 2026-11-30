# Rocky Linux checks

CIS-style hardening checks for Rocky Linux, IDs `3001–3091` and `3102–3137`. Inventory collectors `3092–3101` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform rocky --html rocky-report.html -o rocky-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash rocky/3001.sh; echo "exit=$?"
```

## Notes

- Identical to [`../redhat`](../redhat) except `3030.sh`, whose banner check looks for "Rocky".

<!-- BEGIN GENERATED: checklist docs -->

### Controls (138)

CIS: recommendation numbers in the CIS Red Hat Enterprise Linux 9 Benchmark v2.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [3001](3001.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [3002](3002.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.6 | `linux.filesystem.squashfs_disabled` |
| [3003](3003.sh) | Ensure the udf kernel module is disabled | 1.1.1.7 | `linux.filesystem.udf_disabled` |
| [3004](3004.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [3005](3005.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [3006](3006.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [3007](3007.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [3008](3008.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [3009](3009.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [3010](3010.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [3011](3011.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [3012](3012.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [3013](3013.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [3014](3014.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [3015](3015.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [3016](3016.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [3017](3017.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [3018](3018.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [3019](3019.sh) | Ensure AIDE is installed | 6.1.1 | `linux.integrity.aide_installed` |
| [3020](3020.sh) | Ensure core dumps are restricted |  | `linux.hardening.core_dumps_restricted` |
| [3021](3021.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [3022](3022.sh) | Ensure prelink is not installed |  | `linux.hardening.prelink_removed` |
| [3023](3023.sh) | Ensure SELinux is installed | 1.3.1.1 | `linux.mac.selinux_installed` |
| [3024](3024.sh) | Ensure SELinux is not disabled | 1.3.1.4 | `linux.mac.selinux_not_disabled` |
| [3025](3025.sh) | Ensure SELinux mode is enforcing or permissive | 1.3.1.4 | `linux.mac.selinux_mode` |
| [3026](3026.sh) | Ensure SELinux mode is enforcing | 1.3.1.5 | `linux.mac.selinux_enforcing` |
| [3027](3027.sh) | Ensure SETroubleshoot is not installed | 1.3.1.8 | `linux.mac.setroubleshoot_removed` |
| [3028](3028.sh) | Ensure the MCS Translation Service (mcstrans) is not installed | 1.3.1.7 | `linux.mac.mcstrans_removed` |
| [3029](3029.sh) | Ensure a login warning banner is configured | 1.7.2 | `linux.banner.login_banner` |
| [3030](3030.sh) | Ensure the login banner does not disclose OS information | 1.7.1, 1.7.2, 1.7.3 | `linux.banner.banner_no_os_info` |
| [3031](3031.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [3032](3032.sh) | Ensure chrony is enabled | 2.3.1 | `linux.time.chrony_enabled` |
| [3033](3033.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [3034](3034.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [3035](3035.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [3036](3036.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [3037](3037.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [3038](3038.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [3039](3039.sh) | Ensure an LDAP server is not installed |  | `linux.services.ldap_server_removed` |
| [3040](3040.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [3041](3041.sh) | Ensure an FTP server is not installed | 2.1.7 | `linux.services.ftp_server_removed` |
| [3042](3042.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [3043](3043.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [3044](3044.sh) | Ensure Samba is not installed | 2.1.6 | `linux.services.samba_removed` |
| [3045](3045.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [3046](3046.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [3047](3047.sh) | Ensure the telnet server is not installed | 2.1.15 | `linux.services.telnet_server_removed` |
| [3048](3048.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [3049](3049.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [3050](3050.sh) | Ensure the NIS client is not installed | 2.2.3 | `linux.clients.nis_client_removed` |
| [3051](3051.sh) | Ensure the rsh client is not installed |  | `linux.clients.rsh_removed` |
| [3052](3052.sh) | Ensure the talk client is not installed |  | `linux.clients.talk_removed` |
| [3053](3053.sh) | Ensure the LDAP client is not installed | 2.2.2 | `linux.clients.ldap_client_removed` |
| [3054](3054.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [3055](3055.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [3056](3056.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [3057](3057.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [3058](3058.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [3059](3059.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [3060](3060.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [3061](3061.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [3062](3062.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [3063](3063.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [3064](3064.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [3065](3065.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [3066](3066.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [3067](3067.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [3068](3068.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [3069](3069.sh) | Ensure a host firewall is enabled | 4.1.2 | `linux.firewall.firewall_enabled` |
| [3070](3070.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [3071](3071.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [3072](3072.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [3073](3073.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.15 | `linux.ssh.ssh_loglevel` |
| [3074](3074.sh) | Ensure SSH X11 forwarding is disabled | 5.1.10 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [3075](3075.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [3076](3076.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [3077](3077.sh) | Ensure rsyslog is installed and enabled | 6.2.3.1, 6.2.3.2 | `linux.logging.rsyslog_enabled` |
| [3078](3078.sh) | Ensure permissions on log files are configured | 6.2.4.1 | `linux.logging.log_file_perms` |
| [3079](3079.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [3080](3080.sh) | Ensure auditd is installed | 6.3.1.1 | `linux.audit.auditd_installed` |
| [3081](3081.sh) | Ensure the auditd service is enabled and running | 6.3.1.4 | `linux.audit.auditd_enabled` |
| [3082](3082.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [3083](3083.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [3084](3084.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [3085](3085.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [3086](3086.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [3087](3087.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [3088](3088.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [3089](3089.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [3090](3090.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [3091](3091.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [3102](3102.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [3103](3103.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.13 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [3104](3104.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.12 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [3105](3105.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [3106](3106.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.11 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [3107](3107.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [3108](3108.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.14 | `linux.ssh.ssh_login_grace_time` |
| [3109](3109.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.9 | `linux.ssh.ssh_client_alive_configured` |
| [3110](3110.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.17 | `linux.ssh.ssh_max_startups` |
| [3111](3111.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.18 | `linux.ssh.ssh_max_sessions` |
| [3112](3112.sh) | Ensure an SSH warning banner is configured | 5.1.8 | `linux.ssh.ssh_banner_configured` |
| [3113](3113.sh) | Ensure SSH does not offer weak ciphers | 5.1.4 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [3114](3114.sh) | Ensure SSH does not offer weak MACs | 5.1.6 | `linux.ssh.ssh_weak_macs_disabled` |
| [3115](3115.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.5 | `linux.ssh.ssh_weak_kex_disabled` |
| [3116](3116.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [3117](3117.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [3118](3118.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [3119](3119.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [3120](3120.sh) | Ensure no duplicate UIDs exist | 7.2.4 | `linux.accounts.no_duplicate_uids` |
| [3121](3121.sh) | Ensure no duplicate GIDs exist | 7.2.5 | `linux.accounts.no_duplicate_gids` |
| [3122](3122.sh) | Ensure no duplicate user names exist | 7.2.6 | `linux.accounts.no_duplicate_user_names` |
| [3123](3123.sh) | Ensure no duplicate group names exist | 7.2.7 | `linux.accounts.no_duplicate_group_names` |
| [3124](3124.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [3125](3125.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [3126](3126.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [3127](3127.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [3128](3128.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [3129](3129.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [3130](3130.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [3131](3131.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [3132](3132.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [3133](3133.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [3134](3134.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [3135](3135.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [3136](3136.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [3137](3137.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [3138](3138.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [3139](3139.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [3140](3140.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [3141](3141.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [3142](3142.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [3143](3143.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [3144](3144.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [3145](3145.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [3146](3146.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [3147](3147.sh) | Ensure journald service is enabled and active | 6.2.1.1 | `linux.logging.journald_enabled` |
| [3148](3148.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 3092 | SSH authorized_keys per user | `collect.ssh_keys` |
| 3093 | Local account names | `collect.accounts` |
| 3094 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 3095 | Effective password policy | `collect.password_policy` |
| 3096 | OS, kernel and patch level | `collect.patching` |
| 3097 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 3098 | Files in the directories given with --folders | `collect.file_listing` |
| 3099 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 3100 | Host firewall rules | `collect.firewall_rules` |
| 3101 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
