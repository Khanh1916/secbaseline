<div align="center">

# secbaseline

**Security hardening checks, compliance reports and drift detection for Linux, Windows and network devices.**

[![CI](https://github.com/Khanh1916/secbaseline/actions/workflows/ci.yml/badge.svg)](https://github.com/Khanh1916/secbaseline/actions/workflows/ci.yml)
[![Release](https://img.shields.io/github/v/release/Khanh1916/secbaseline?style=flat-square)](https://github.com/Khanh1916/secbaseline/releases/latest)
[![Go](https://img.shields.io/badge/Go-1.26%2B-00ADD8?style=flat-square&logo=go&logoColor=white)](checklist/go.mod)
[![Controls](https://img.shields.io/badge/controls-236-blueviolet?style=flat-square)](controls.yaml)
[![Platforms](https://img.shields.io/badge/platforms-12-007ACC?style=flat-square)](#coverage)
[![License: MIT](https://img.shields.io/badge/license-MIT-green?style=flat-square)](LICENSE)

[Features](#features) •
[Coverage](#coverage) •
[Quick start](#quick-start) •
[Screenshots](#screenshots) •
[How it works](#how-it-works) •
[Dashboard](#fleet-dashboard) •
[Contributing](CONTRIBUTING.md)

<img src="docs/images/dashboard.png" alt="secbaseline dashboard listing hosts and network devices by compliance score" width="900">

</div>

## Features

- **236 CIS-style controls on 12 platforms**: Ubuntu, Debian, RHEL, Rocky Linux, CentOS, SUSE,
  Oracle Linux, Windows, Cisco IOS XE / IOS XR / NX-OS and Juniper Junos.
- **CIS references**: reports and the platform READMEs give each check the recommendation numbers
  of the platform's CIS benchmark: RHEL 9 v2.0.0 (also cited by Rocky Linux, CentOS and Oracle
  Linux), Ubuntu 24.04 v1.0.0, Debian 12 v1.1.0 and Windows Server 2022 v4.0.0.
- **One self-contained binary**: `checklist` runs the checks in parallel, writes JSON and
  standalone HTML reports, and needs no Python, database or internet access.
- **Policies with expiring waivers**: choose which controls apply to a group of hosts and record
  accepted exceptions with a reason, approver and expiry date.
- **Fits into pipelines**: SARIF for code scanning, JUnit XML for CI test views and CSV for
  spreadsheets, from the same run.
- **Offline network audits**: checks read a saved running configuration; no device credentials or
  connectivity needed.
- **Drift detection**: `checklist diff` shows regressions, fixes and new SSH keys, accounts,
  listening ports or firewall rules between two runs. `--exit-code` makes it usable in CI and cron.
- **Fleet dashboard**: `checklist serve` collects reports from many hosts and tracks each one's
  score, trend and latest changes.
- **One output contract**: every script prints `PASS:`/`FAIL:` and exits `0`/`1` (host checks may
  print `NA:` for a control that cannot apply to the host), so the checks also work on their own or
  from other tools. `checklist lint` and CI enforce it.

## Coverage

| Platform | Directory | Controls | Check IDs |
|---|---|:---:|---|
| Ubuntu | [`ubuntu/`](ubuntu) | 137 | `1001`–`1090`, `1101`–`1147` |
| Debian | [`debian/`](debian) | 137 | `11001`–`11090`, `11101`–`11147` |
| Red Hat Enterprise Linux | [`redhat/`](redhat) | 138 | `2001`–`2091`, `2102`–`2148` |
| Rocky Linux | [`rocky/`](rocky) | 138 | `3001`–`3091`, `3102`–`3148` |
| CentOS | [`centos/`](centos) | 138 | `5001`–`5091`, `5102`–`5148` |
| SUSE Linux Enterprise / openSUSE | [`suse/`](suse) | 138 | `200`–`290`, `301`–`347` |
| Oracle Linux | [`oraclelinux/`](oraclelinux) | 138 | `100`–`190`, `6101`–`6147` |
| Windows | [`windows/`](windows) | 76 | `4001`–`4026`, `4037`–`4086` |
| Cisco IOS XE | [`iosxe/`](iosxe) | 22 | `7001`–`7023` |
| Juniper Junos | [`junos/`](junos) | 18 | `8001`–`8017`, `8022`–`8023` |
| Cisco IOS XR | [`iosxr/`](iosxr) | 20 | `9001`–`9023` |
| Cisco NX-OS | [`nxos/`](nxos) | 19 | `10001`–`10023` |

Linux controls cover mounts and filesystems, kernel hardening, SELinux, banners, time sync,
unneeded services, network parameters, firewall, SSH (options, algorithms, host keys), logging,
auditd, journald, PAM, password policy, local accounts, account file permissions, world-writable
files, sudo and su, and cron and at (daemon, file permissions, allow lists).
Windows controls cover password and lockout policy, audit policy, SMB, RDP, firewall, UAC,
credential protection (WDigest, LSA, NTLMv2, LM hashes, Credential Guard), virtualization-based
security and memory integrity, Windows LAPS, anonymous access, AutoPlay, WinRM, PowerShell 2.0
removal, PowerShell and process command-line logging, and BitLocker.
Network controls cover hostname, banners, timeouts, management access, unused services, console
and central AAA, accounting, NTP with authentication, SNMP, SSH, password storage, central logging,
timestamps, login attempts, configuration backups, CDP and LLDP, and uRPF (TCP keepalives and
source routing on IOS XE).
Each directory's README lists its controls; [`controls.yaml`](controls.yaml) is the full catalog.

## Quick start

Download the archive for your platform from the
[latest release](https://github.com/Khanh1916/secbaseline/releases/latest) (binary plus all check
scripts), or clone the repository, which also contains prebuilt binaries in [`checklist/`](checklist).
Run from the top-level folder, where the check scripts live.

```bash
git clone https://github.com/Khanh1916/secbaseline.git && cd secbaseline

# Linux host: run as root; the distribution is detected from /etc/os-release
sudo ./checklist/checklist run --html report.html -o report.json

# Network device: audit a saved running configuration offline
./checklist/checklist run --platform iosxe --config running-config.txt --html audit.html

# Compare two runs: regressions, fixes and inventory drift
./checklist/checklist diff yesterday.json today.json
```

On Windows, run from an elevated PowerShell:

```powershell
.\checklist\checklist.exe run --html report.html -o report.json
```

A container image is published to GitHub Packages for the dashboard and offline network audits:

```bash
docker run --rm -v "$PWD:/work" -w /work --user "$(id -u):$(id -g)" ghcr.io/khanh1916/secbaseline \
  run --platform iosxe --config running-config.txt --html audit.html
```

Host checks inspect the machine they run on, so run those with the binary on the host, not in a
container. Every command and flag is documented in [`checklist/README.md`](checklist/README.md).

## Screenshots

<table>
  <tr>
    <td width="50%"><img src="docs/images/report.png" alt="HTML report with compliance score and per-check results"></td>
    <td width="50%"><img src="docs/images/host.png" alt="Dashboard host page with score trend and regressions"></td>
  </tr>
  <tr>
    <td align="center"><b>HTML report</b>: score, filters, every check</td>
    <td align="center"><b>Host history</b>: trend and changes since the last run</td>
  </tr>
</table>

<sub>Screenshots use the sample configurations shipped in this repository.</sub>

## How it works

```mermaid
flowchart TD
    catalog["controls.yaml"] --> run["checklist run"]
    run --> scripts["Platform scripts"]
    run --> collectors["Built-in collectors"]
    scripts --> verdicts["Verdict lines and exit codes"]
    verdicts --> json["report.json"]
    collectors --> json
    json --> html["report.html"]
    json --> diff["checklist diff"]
    json --> serve["checklist serve"]
```

`checklist run` picks the platform's controls from `controls.yaml`, runs their scripts in parallel
with a per-check timeout, runs the inventory collectors, and writes the report.

- **Host checks** (`.sh`, `.ps1`) print optional `INFO:` lines, then one `PASS: <reason>` or
  `FAIL: <reason>` line, and exit `0` or `1`. A control that cannot apply to the host prints
  `NA: <reason>` and exits `0`: TCP Wrappers on a release without libwrap (RHEL 8 and later), or
  the chrony control on a host synchronized by ntpd or systemd-timesyncd, and the other way round.
- **Network checks** take the configuration file as argument, print `PASS` or `FAIL`, and exit `0`
  or `1`. An empty configuration fails every check.
- A verdict that disagrees with the exit code, a missing verdict or a timeout is an `error`.
- The score is `pass / (pass + fail)`; errors and not-applicable checks are reported separately.

## Policies: profiles and waivers

A policy file chooses which controls apply and records accepted exceptions. A failing check
covered by an active waiver is reported as `waived` (with its reason, approver and expiry) and left
out of the score; once the waiver expires the check counts as a failure again.

```yaml
name: web-servers
exclude: [linux.mac]            # these hosts use AppArmor, not SELinux
waivers:
  - key: linux.filesystem.tmp_partition
    hosts: ["web-*"]
    reason: Cloud images have a single root filesystem; /tmp is a tmpfs
    approved_by: Security team
    expires: 2027-06-30
```

```bash
sudo ./checklist/checklist run --policy web-servers.yaml --html report.html
```

Reports list expired waivers and waivers whose check now passes, so exceptions do not outlive their
reason. See [`policies/`](policies) for a documented template and a ready-made AppArmor profile.

## Fleet dashboard

```bash
# Dashboard server
CHECKLIST_SERVER_TOKEN=change-me ./checklist/checklist serve --listen 0.0.0.0:8080 --data /var/lib/secbaseline

# Each host, e.g. from cron
sudo CHECKLIST_SERVER_TOKEN=change-me ./checklist/checklist run --upload http://dashboard:8080 -o /dev/null
```

Or run the dashboard from the container image:

```bash
docker run -d --name secbaseline -p 8080:8080 -v secbaseline-data:/data -e CHECKLIST_SERVER_TOKEN=change-me \
  ghcr.io/khanh1916/secbaseline serve --listen 0.0.0.0:8080 --data /data
```

The overview lists hosts and devices worst first. Each host page shows the score trend, the
regressions and inventory changes since its previous report, and every stored report. Reports are
stored as plain JSON files; there is no database. A token is required unless the server listens on
loopback only. Put it behind HTTPS when it is reachable over a network.

## Configuration

| Variable | Used by | Meaning | Default |
|---|---|---|---|
| `CHECKLIST_SIEM_SERVERS` | `7013`, `8013`, `9013`, `10013` | Accepted syslog/SIEM servers, `ip[:port]`, space- or comma-separated | per-platform list in the script |
| `CHECKLIST_TZ_OFFSET` | `7009`, `10009` | Expected UTC offset in hours | `7` |
| `CHECKLIST_TZ_NAME` | `8009`, `9009` | Expected time zone name | `Asia/Saigon` |
| `CHECKLIST_URPF_INTERFACES` | `7023`, `8023`, `9023`, `10023` | Interfaces that must verify source addresses with uRPF (names as in the configuration), space- or comma-separated | any one interface |
| `CHECKLIST_SERVER_TOKEN` | `serve`, `run --upload` | Shared dashboard token | none |

## Inventory collectors

Built into the binary; output is sorted so runs can be diffed.

| Collector | Linux | Windows |
|---|---|---|
| SSH keys | `authorized_keys` of root and `/home/*` | `administrators_authorized_keys`, `C:\Users\*\.ssh` |
| Accounts | `/etc/passwd` | `Get-LocalUser` |
| Users and groups | `/etc/passwd`, `/etc/group`, `/etc/sudoers` | `net localgroup` members |
| Password policy | `/etc/login.defs`, PAM password config | `net accounts` |
| Patching | `uname -a` | latest hotfix (`Get-HotFix`) |
| File checksums | SHA-256 of `--files` | SHA-256 of `--files` |
| File listing | files directly in `--folders` | files directly in `--folders` |
| Listening ports | non-loopback TCP/UDP listeners | non-loopback TCP/UDP listeners |
| Firewall rules | `iptables` / `ip6tables`, all tables | `netsh advfirewall` rules |
| Log config | rsyslog configuration and status | SIEM and antivirus agent status |

## Development

```bash
cd checklist && go test ./... && go vet ./...
cd .. && ./checklist/checklist lint      # catalog, output contract, README tables
```

CI runs the same checks on Linux and Windows. To add or change a control, see
[CONTRIBUTING.md](CONTRIBUTING.md).

## Verifying downloads

Release archives and the container image carry GitHub build provenance attestations, and every
release includes an SPDX SBOM and `checksums.txt`:

```bash
gh attestation verify secbaseline-0.7.0-linux-amd64.tar.gz --repo Khanh1916/secbaseline
gh attestation verify oci://ghcr.io/khanh1916/secbaseline:latest --repo Khanh1916/secbaseline
```

## Known limitations

- Windows password complexity, reversible encryption, user rights and audit policy checks need
  an elevated session; without one they report `FAIL` with the reason.
- CIS recommendation numbers are taken from public mappings, not from the benchmarks themselves:
  ComplianceAsCode for Linux and the HardeningKitty CIS lists for Windows. A control cites a
  recommendation when it checks the same setting; its threshold may differ (see the control's
  title). SUSE and the network platforms cite no benchmark, because no public mapping of a
  current benchmark was found for them.

## Author

**Cao Thanh Lam** · [@Khanh1916](https://github.com/Khanh1916)

Issues and pull requests are welcome. Report security problems privately as described in
[SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE) © 2026 Cao Thanh Lam
