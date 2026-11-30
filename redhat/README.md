# Red Hat Enterprise Linux checks

CIS-style hardening checks for Red Hat Enterprise Linux, IDs `2001–2091` and `2102–2137`. Inventory collectors `2092–2101` are served by the Go binary (`checklist <id>`), not by scripts here.

Each script runs on the target host with no arguments, prints optional `INFO:` detail
lines followed by exactly one `PASS: <reason>`, `FAIL: <reason>` or `NA: <reason>` line, and exits
`0` (pass, or not applicable to this host) or `1` (fail).
Most checks read root-only files, so run them as root.

## Usage

Run every check and write a report (from the repository root):

```bash
sudo ./checklist/checklist run --platform redhat --html redhat-report.html -o redhat-report.json
```

`--platform` can be omitted on the host itself; the runner detects the distribution from `/etc/os-release`.

Run one check:

```bash
sudo bash redhat/2001.sh; echo "exit=$?"
```

## Notes

- This is the reference implementation for the RHEL family: [`../rocky`](../rocky), [`../centos`](../centos), [`../oraclelinux`](../oraclelinux) and [`../suse`](../suse) are derived from it. Change a control here first, then mirror it under the same key in the other directories.
- Package checks use `rpm -q`; mount checks use `findmnt`; SELinux checks use `sestatus`.

<!-- BEGIN GENERATED: checklist docs -->

### Controls (138)

CIS: recommendation numbers in the CIS Red Hat Enterprise Linux 9 Benchmark v2.0.0.

| ID | Control | CIS | Key |
|---:|---|---|---|
| [2001](2001.sh) | Ensure the cramfs kernel module is disabled | 1.1.1.1 | `linux.filesystem.cramfs_disabled` |
| [2002](2002.sh) | Ensure the squashfs kernel module is disabled | 1.1.1.6 | `linux.filesystem.squashfs_disabled` |
| [2003](2003.sh) | Ensure the udf kernel module is disabled | 1.1.1.7 | `linux.filesystem.udf_disabled` |
| [2004](2004.sh) | Ensure /tmp is a separate partition | 1.1.2.1.1 | `linux.filesystem.tmp_partition` |
| [2005](2005.sh) | Ensure nodev option is set on /tmp | 1.1.2.1.2 | `linux.filesystem.tmp_nodev` |
| [2006](2006.sh) | Ensure nosuid option is set on /tmp | 1.1.2.1.3 | `linux.filesystem.tmp_nosuid` |
| [2007](2007.sh) | Ensure noexec option is set on /tmp | 1.1.2.1.4 | `linux.filesystem.tmp_noexec` |
| [2008](2008.sh) | Ensure /dev/shm is a separate partition | 1.1.2.2.1 | `linux.filesystem.dev_shm_partition` |
| [2009](2009.sh) | Ensure nodev option is set on /dev/shm | 1.1.2.2.2 | `linux.filesystem.dev_shm_nodev` |
| [2010](2010.sh) | Ensure nosuid option is set on /dev/shm | 1.1.2.2.3 | `linux.filesystem.dev_shm_nosuid` |
| [2011](2011.sh) | Ensure noexec option is set on /dev/shm | 1.1.2.2.4 | `linux.filesystem.dev_shm_noexec` |
| [2012](2012.sh) | Ensure /var is a separate partition | 1.1.2.4.1 | `linux.filesystem.var_partition` |
| [2013](2013.sh) | Ensure /var/tmp is a separate partition or bound to /tmp | 1.1.2.5.1 | `linux.filesystem.var_tmp_partition` |
| [2014](2014.sh) | Ensure /var/log is a separate partition | 1.1.2.6.1 | `linux.filesystem.var_log_partition` |
| [2015](2015.sh) | Ensure /var/log/audit is a separate partition | 1.1.2.7.1 | `linux.filesystem.var_log_audit_partition` |
| [2016](2016.sh) | Ensure /home is a separate partition | 1.1.2.3.1 | `linux.filesystem.home_partition` |
| [2017](2017.sh) | Ensure nodev option is set on /home | 1.1.2.3.2 | `linux.filesystem.home_nodev` |
| [2018](2018.sh) | Ensure sticky bit is set on all world-writable directories | 7.1.11 | `linux.filesystem.sticky_bit` |
| [2019](2019.sh) | Ensure AIDE is installed | 6.1.1 | `linux.integrity.aide_installed` |
| [2020](2020.sh) | Ensure core dumps are restricted |  | `linux.hardening.core_dumps_restricted` |
| [2021](2021.sh) | Ensure address space layout randomization (ASLR) is enabled | 1.5.1 | `linux.hardening.aslr_enabled` |
| [2022](2022.sh) | Ensure prelink is not installed |  | `linux.hardening.prelink_removed` |
| [2023](2023.sh) | Ensure SELinux is installed | 1.3.1.1 | `linux.mac.selinux_installed` |
| [2024](2024.sh) | Ensure SELinux is not disabled | 1.3.1.4 | `linux.mac.selinux_not_disabled` |
| [2025](2025.sh) | Ensure SELinux mode is enforcing or permissive | 1.3.1.4 | `linux.mac.selinux_mode` |
| [2026](2026.sh) | Ensure SELinux mode is enforcing | 1.3.1.5 | `linux.mac.selinux_enforcing` |
| [2027](2027.sh) | Ensure SETroubleshoot is not installed | 1.3.1.8 | `linux.mac.setroubleshoot_removed` |
| [2028](2028.sh) | Ensure the MCS Translation Service (mcstrans) is not installed | 1.3.1.7 | `linux.mac.mcstrans_removed` |
| [2029](2029.sh) | Ensure a login warning banner is configured | 1.7.2 | `linux.banner.login_banner` |
| [2030](2030.sh) | Ensure the login banner does not disclose OS information | 1.7.1, 1.7.2, 1.7.3 | `linux.banner.banner_no_os_info` |
| [2031](2031.sh) | Ensure the system clock is synchronized |  | `linux.time.clock_synchronized` |
| [2032](2032.sh) | Ensure chrony is enabled | 2.3.1 | `linux.time.chrony_enabled` |
| [2033](2033.sh) | Ensure ntp is enabled |  | `linux.time.ntp_enabled` |
| [2034](2034.sh) | Ensure xinetd is not installed | 2.1.19 | `linux.services.xinetd_removed` |
| [2035](2035.sh) | Ensure the X Window System is not installed | 2.1.20 | `linux.services.xorg_removed` |
| [2036](2036.sh) | Ensure the Avahi server is not enabled | 2.1.2 | `linux.services.avahi_disabled` |
| [2037](2037.sh) | Ensure CUPS is not enabled | 2.1.11 | `linux.services.cups_disabled` |
| [2038](2038.sh) | Ensure a DHCP server is not installed | 2.1.3 | `linux.services.dhcp_server_removed` |
| [2039](2039.sh) | Ensure an LDAP server is not installed |  | `linux.services.ldap_server_removed` |
| [2040](2040.sh) | Ensure a DNS server is not installed | 2.1.4 | `linux.services.dns_server_removed` |
| [2041](2041.sh) | Ensure an FTP server is not installed | 2.1.7 | `linux.services.ftp_server_removed` |
| [2042](2042.sh) | Ensure an HTTP server is not installed | 2.1.18 | `linux.services.http_server_removed` |
| [2043](2043.sh) | Ensure an IMAP/POP3 server is not installed | 2.1.8 | `linux.services.imap_pop3_removed` |
| [2044](2044.sh) | Ensure Samba is not installed | 2.1.6 | `linux.services.samba_removed` |
| [2045](2045.sh) | Ensure an HTTP proxy server is not installed | 2.1.17 | `linux.services.http_proxy_removed` |
| [2046](2046.sh) | Ensure the NIS server is not installed | 2.1.10 | `linux.services.nis_server_removed` |
| [2047](2047.sh) | Ensure the telnet server is not installed | 2.1.15 | `linux.services.telnet_server_removed` |
| [2048](2048.sh) | Ensure the mail transfer agent is configured for local-only mode | 2.1.21 | `linux.services.mta_local_only` |
| [2049](2049.sh) | Ensure the NFS server is not enabled | 2.1.9 | `linux.services.nfs_disabled` |
| [2050](2050.sh) | Ensure the NIS client is not installed | 2.2.3 | `linux.clients.nis_client_removed` |
| [2051](2051.sh) | Ensure the rsh client is not installed |  | `linux.clients.rsh_removed` |
| [2052](2052.sh) | Ensure the talk client is not installed |  | `linux.clients.talk_removed` |
| [2053](2053.sh) | Ensure the LDAP client is not installed | 2.2.2 | `linux.clients.ldap_client_removed` |
| [2054](2054.sh) | Ensure IP forwarding is disabled | 3.3.1 | `linux.network.ip_forward_disabled` |
| [2055](2055.sh) | Ensure packet redirect sending is disabled | 3.3.2 | `linux.network.send_redirects_disabled` |
| [2056](2056.sh) | Ensure source routed packets are not accepted | 3.3.8 | `linux.network.source_route_rejected` |
| [2057](2057.sh) | Ensure ICMP redirects are not accepted | 3.3.5 | `linux.network.icmp_redirects_rejected` |
| [2058](2058.sh) | Ensure secure ICMP redirects are not accepted | 3.3.6 | `linux.network.secure_redirects_rejected` |
| [2059](2059.sh) | Ensure suspicious (martian) packets are logged | 3.3.9 | `linux.network.log_martians` |
| [2060](2060.sh) | Ensure broadcast ICMP requests are ignored | 3.3.4 | `linux.network.ignore_broadcast_icmp` |
| [2061](2061.sh) | Ensure bogus ICMP responses are ignored | 3.3.3 | `linux.network.ignore_bogus_icmp` |
| [2062](2062.sh) | Ensure reverse path filtering is enabled | 3.3.7 | `linux.network.rp_filter` |
| [2063](2063.sh) | Ensure TCP SYN cookies are enabled | 3.3.10 | `linux.network.tcp_syncookies` |
| [2064](2064.sh) | Ensure TCP Wrappers is installed |  | `linux.tcp_wrappers.tcp_wrappers_installed` |
| [2065](2065.sh) | Ensure /etc/hosts.allow is configured |  | `linux.tcp_wrappers.hosts_allow_configured` |
| [2066](2066.sh) | Ensure permissions on /etc/hosts.allow are configured |  | `linux.tcp_wrappers.hosts_allow_perms` |
| [2067](2067.sh) | Ensure /etc/hosts.deny denies all by default |  | `linux.tcp_wrappers.hosts_deny_configured` |
| [2068](2068.sh) | Ensure permissions on /etc/hosts.deny are configured |  | `linux.tcp_wrappers.hosts_deny_perms` |
| [2069](2069.sh) | Ensure a host firewall is enabled | 4.1.2 | `linux.firewall.firewall_enabled` |
| [2070](2070.sh) | Ensure firewall rules are configured |  | `linux.firewall.firewall_rules` |
| [2071](2071.sh) | Ensure permissions on /etc/ssh/sshd_config are configured | 5.1.1 | `linux.ssh.sshd_config_perms` |
| [2072](2072.sh) | Ensure SSH Protocol is set to 2 |  | `linux.ssh.ssh_protocol_2` |
| [2073](2073.sh) | Ensure SSH LogLevel is INFO or VERBOSE | 5.1.15 | `linux.ssh.ssh_loglevel` |
| [2074](2074.sh) | Ensure SSH X11 forwarding is disabled | 5.1.10 | `linux.ssh.ssh_x11_forwarding_disabled` |
| [2075](2075.sh) | Ensure SSH MaxAuthTries is set to 4 or less | 5.1.16 | `linux.ssh.ssh_max_auth_tries` |
| [2076](2076.sh) | Ensure SSH root login is disabled | 5.1.20 | `linux.ssh.ssh_root_login_disabled` |
| [2077](2077.sh) | Ensure rsyslog is installed and enabled | 6.2.3.1, 6.2.3.2 | `linux.logging.rsyslog_enabled` |
| [2078](2078.sh) | Ensure permissions on log files are configured | 6.2.4.1 | `linux.logging.log_file_perms` |
| [2079](2079.sh) | Ensure audit rules are configured |  | `linux.audit.audit_rules` |
| [2080](2080.sh) | Ensure auditd is installed | 6.3.1.1 | `linux.audit.auditd_installed` |
| [2081](2081.sh) | Ensure the auditd service is enabled and running | 6.3.1.4 | `linux.audit.auditd_enabled` |
| [2082](2082.sh) | Ensure an account lockout PAM module is configured | 5.3.2.2 | `linux.auth.lockout_module` |
| [2083](2083.sh) | Ensure password quality requirements are configured | 5.3.3.2.2, 5.3.3.2.3 | `linux.auth.pwquality` |
| [2084](2084.sh) | Ensure lockout after failed password attempts is configured | 5.3.3.1.1 | `linux.auth.lockout_deny` |
| [2085](2085.sh) | Ensure password reuse is limited | 5.3.3.3.1 | `linux.auth.password_reuse` |
| [2086](2086.sh) | Ensure the password hashing algorithm is SHA-512 or yescrypt | 5.3.3.4.3, 5.4.1.4 | `linux.auth.password_hash_sha512` |
| [2087](2087.sh) | Ensure password expiration is 90 days or less | 5.4.1.1 | `linux.auth.pass_max_days` |
| [2088](2088.sh) | Ensure user password expiration is set | 5.4.1.1 | `linux.auth.password_expiry_set` |
| [2089](2089.sh) | Ensure minimum days between password changes is 1 or more | 5.4.1.2 | `linux.auth.pass_min_days` |
| [2090](2090.sh) | Ensure password expiration warning is 7 days or more | 5.4.1.3 | `linux.auth.pass_warn_age` |
| [2091](2091.sh) | Ensure the inactive password lock (INACTIVE) is configured | 5.4.1.5 | `linux.auth.inactive_lock` |
| [2102](2102.sh) | Ensure SSH PermitEmptyPasswords is disabled | 5.1.19 | `linux.ssh.ssh_permit_empty_passwords_disabled` |
| [2103](2103.sh) | Ensure SSH IgnoreRhosts is enabled | 5.1.13 | `linux.ssh.ssh_ignore_rhosts_enabled` |
| [2104](2104.sh) | Ensure SSH HostbasedAuthentication is disabled | 5.1.12 | `linux.ssh.ssh_hostbased_auth_disabled` |
| [2105](2105.sh) | Ensure SSH PermitUserEnvironment is disabled | 5.1.21 | `linux.ssh.ssh_permit_user_environment_disabled` |
| [2106](2106.sh) | Ensure SSH GSSAPIAuthentication is disabled | 5.1.11 | `linux.ssh.ssh_gssapi_auth_disabled` |
| [2107](2107.sh) | Ensure SSH UsePAM is enabled | 5.1.22 | `linux.ssh.ssh_use_pam_enabled` |
| [2108](2108.sh) | Ensure SSH LoginGraceTime is one minute or less | 5.1.14 | `linux.ssh.ssh_login_grace_time` |
| [2109](2109.sh) | Ensure SSH ClientAliveInterval and ClientAliveCountMax are configured | 5.1.9 | `linux.ssh.ssh_client_alive_configured` |
| [2110](2110.sh) | Ensure SSH MaxStartups is 10:30:60 or more restrictive | 5.1.17 | `linux.ssh.ssh_max_startups` |
| [2111](2111.sh) | Ensure SSH MaxSessions is 10 or less | 5.1.18 | `linux.ssh.ssh_max_sessions` |
| [2112](2112.sh) | Ensure an SSH warning banner is configured | 5.1.8 | `linux.ssh.ssh_banner_configured` |
| [2113](2113.sh) | Ensure SSH does not offer weak ciphers | 5.1.4 | `linux.ssh.ssh_weak_ciphers_disabled` |
| [2114](2114.sh) | Ensure SSH does not offer weak MACs | 5.1.6 | `linux.ssh.ssh_weak_macs_disabled` |
| [2115](2115.sh) | Ensure SSH does not offer SHA-1 key exchange | 5.1.5 | `linux.ssh.ssh_weak_kex_disabled` |
| [2116](2116.sh) | Ensure permissions on SSH host private keys are configured | 5.1.2 | `linux.ssh.ssh_host_private_key_perms` |
| [2117](2117.sh) | Ensure root is the only UID 0 account | 5.4.2.1 | `linux.accounts.root_only_uid0` |
| [2118](2118.sh) | Ensure accounts in /etc/passwd use shadowed passwords | 7.2.1 | `linux.accounts.shadowed_passwords` |
| [2119](2119.sh) | Ensure no account has an empty password | 7.2.2 | `linux.accounts.no_empty_passwords` |
| [2120](2120.sh) | Ensure no duplicate UIDs exist | 7.2.4 | `linux.accounts.no_duplicate_uids` |
| [2121](2121.sh) | Ensure no duplicate GIDs exist | 7.2.5 | `linux.accounts.no_duplicate_gids` |
| [2122](2122.sh) | Ensure no duplicate user names exist | 7.2.6 | `linux.accounts.no_duplicate_user_names` |
| [2123](2123.sh) | Ensure no duplicate group names exist | 7.2.7 | `linux.accounts.no_duplicate_group_names` |
| [2124](2124.sh) | Ensure all groups in /etc/passwd exist in /etc/group | 7.2.3 | `linux.accounts.groups_exist` |
| [2125](2125.sh) | Ensure permissions on /etc/passwd are configured | 7.1.1 | `linux.files.passwd_perms` |
| [2126](2126.sh) | Ensure permissions on /etc/passwd- are configured | 7.1.2 | `linux.files.passwd_backup_perms` |
| [2127](2127.sh) | Ensure permissions on /etc/group are configured | 7.1.3 | `linux.files.group_perms` |
| [2128](2128.sh) | Ensure permissions on /etc/group- are configured | 7.1.4 | `linux.files.group_backup_perms` |
| [2129](2129.sh) | Ensure permissions on /etc/shadow are configured | 7.1.5 | `linux.files.shadow_perms` |
| [2130](2130.sh) | Ensure permissions on /etc/shadow- are configured | 7.1.6 | `linux.files.shadow_backup_perms` |
| [2131](2131.sh) | Ensure permissions on /etc/gshadow are configured | 7.1.7 | `linux.files.gshadow_perms` |
| [2132](2132.sh) | Ensure permissions on /etc/gshadow- are configured | 7.1.8 | `linux.files.gshadow_backup_perms` |
| [2133](2133.sh) | Ensure no files or directories without an owner and a group exist | 7.1.12 | `linux.files.no_unowned_files` |
| [2134](2134.sh) | Ensure sudo is installed | 5.2.1 | `linux.sudo.sudo_installed` |
| [2135](2135.sh) | Ensure sudo commands use a pseudo-terminal | 5.2.2 | `linux.sudo.sudo_use_pty` |
| [2136](2136.sh) | Ensure sudo has a log file | 5.2.3 | `linux.sudo.sudo_logfile` |
| [2137](2137.sh) | Ensure access to the su command is restricted to an empty group | 5.2.7 | `linux.sudo.su_restricted` |
| [2138](2138.sh) | Ensure the cron daemon is enabled and active | 2.4.1.1 | `linux.cron.cron_enabled` |
| [2139](2139.sh) | Ensure permissions on /etc/crontab are configured | 2.4.1.2 | `linux.cron.crontab_perms` |
| [2140](2140.sh) | Ensure permissions on /etc/cron.hourly are configured | 2.4.1.3 | `linux.cron.cron_hourly_perms` |
| [2141](2141.sh) | Ensure permissions on /etc/cron.daily are configured | 2.4.1.4 | `linux.cron.cron_daily_perms` |
| [2142](2142.sh) | Ensure permissions on /etc/cron.weekly are configured | 2.4.1.5 | `linux.cron.cron_weekly_perms` |
| [2143](2143.sh) | Ensure permissions on /etc/cron.monthly are configured | 2.4.1.6 | `linux.cron.cron_monthly_perms` |
| [2144](2144.sh) | Ensure permissions on /etc/cron.d are configured | 2.4.1.7 | `linux.cron.cron_d_perms` |
| [2145](2145.sh) | Ensure crontab is restricted to authorized users | 2.4.1.8 | `linux.cron.cron_restricted` |
| [2146](2146.sh) | Ensure at is restricted to authorized users | 2.4.2.1 | `linux.cron.at_restricted` |
| [2147](2147.sh) | Ensure journald service is enabled and active | 6.2.1.1 | `linux.logging.journald_enabled` |
| [2148](2148.sh) | Ensure no world-writable files exist | 7.1.11 | `linux.files.no_world_writable_files` |

### Inventory collectors (10)

Served by the Go binary: `checklist <id>`.

| ID | Collects | Key |
|---:|---|---|
| 2092 | SSH authorized_keys per user | `collect.ssh_keys` |
| 2093 | Local account names | `collect.accounts` |
| 2094 | Users, groups and sudoers/administrators membership | `collect.users_groups` |
| 2095 | Effective password policy | `collect.password_policy` |
| 2096 | OS, kernel and patch level | `collect.patching` |
| 2097 | SHA-256 checksums of the files given with --files | `collect.file_checksums` |
| 2098 | Files in the directories given with --folders | `collect.file_listing` |
| 2099 | Non-loopback listening TCP/UDP ports | `collect.listening_ports` |
| 2100 | Host firewall rules | `collect.firewall_rules` |
| 2101 | Logging configuration and agent status | `collect.log_config` |

<!-- END GENERATED -->
