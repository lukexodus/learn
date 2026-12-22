## Operating System Hardening


### Overview

Operating system (OS) hardening reduces the attack surface and limits the blast radius of a compromise by removing unnecessary functionality, tightening configuration, enforcing least privilege, and adding detection and recovery controls. In robotics and automation, a hardened OS has constraints that general-purpose server hardening does not:

- **Safety coupling:** a compromised or misbehaving controller can move physical actuators. Security failures can become safety failures.
- **Real-time determinism:** security controls such as auditing, mandatory access control hooks, and encryption add CPU work and latency. They must be measured against the control-loop deadline rather than enabled blindly.
- **Long lifecycles and constrained patching:** deployed machines may run for 10 to 20 years, and patching may require a safety re-validation or a production window.
- **Heterogeneous interfaces:** fieldbuses (EtherCAT, CAN, PROFINET), serial ports, USB, wireless links, and vendor tooling all widen the attack surface.
- **Availability priority:** in operational technology (OT), the priority order is often availability, integrity, then confidentiality, which is the reverse of typical IT practice.

**Key Points**

- Hardening is a process of baseline, apply, verify, monitor, and repeat, not a one-time checklist.
- Every control must be evaluated for real-time impact on the target hardware (for example with `cyclictest` before and after).
- Prefer controls that act outside the real-time loop (boot-time, configuration-time, network perimeter, separate cores) over controls that sit in the hot path.
- Behavior and defaults vary by distribution, kernel version, and configuration. Verify on the target system.

**Note on scope:** this item covers hardening of a Linux-based controller OS, including PREEMPT_RT kernels. Other topics, such as memory locking and cache effects, are covered separately.

---

### Threat Model for Robotic and Automation Systems

Hardening choices follow from the threat model. A common decomposition:

| Asset | Threat | Example attack path | Primary control family |
| --- | --- | --- | --- |
| Real-time control process | Tampering, denial of service | Compromised non-real-time service raises CPU load, or injects commands | Process isolation, CPU isolation, privilege separation |
| Actuator command path | Spoofing, replay | Forged fieldbus or middleware messages | Network segmentation, authenticated messaging (for example SROS2/DDS-Security) |
| Firmware and OS image | Tampering, persistence | Malicious update, physical boot media swap | Secure boot, signed updates, read-only root |
| Credentials and keys | Disclosure | Keys left in images or world-readable files | Secrets management, TPM, file permissions |
| Maintenance interfaces | Elevation of privilege | Default SSH passwords, exposed debug ports | Key-only authentication, disabled debug services, jump hosts |
| Logs and telemetry | Repudiation, tampering | Attacker erases evidence | Remote append-only logging, audit |
| Physical ports | Physical access | USB with malicious device, serial console | Port disabling, console lock, device allowlisting |

**Defense in depth layers (outer to inner):**

```mermaid
flowchart TD
    A["Physical and boot security: secure boot, disk encryption, port control"] --> B["Network perimeter: segmentation, firewall, VPN, allowlists"]
    B --> C["Host services: minimal packages, sandboxed daemons, key-only SSH"]
    C --> D["Kernel hardening: sysctl, module restrictions, LSM, lockdown"]
    D --> E["Process isolation: least privilege, seccomp, namespaces, cgroups"]
    E --> F["Real-time control loop: pinned cores, locked memory, no external input"]
    F --> G["Detection and recovery: audit, integrity monitoring, remote logs, rollback"]
```

---

### Hardening Workflow

1. **Inventory:** list packages, services, listening ports, kernel modules, users, and external interfaces.
2. **Baseline:** pick a benchmark (CIS Benchmarks, DISA STIG, or an IEC 62443-4-2 style component requirement set) and record the deviations needed for real-time operation.
3. **Apply:** use configuration management (Ansible, Puppet, or image build tooling) rather than manual changes, so that the result is reproducible.
4. **Verify:** automated scanning (OpenSCAP, Lynis) plus functional and latency tests.
5. **Monitor:** collect audit events, integrity changes, and logs off-box.
6. **Review:** repeat on each OS or kernel update and after any change to the threat model.

**Latency regression gate:** run the same latency test before and after each hardening change set:

```bash
# Run under representative load; compare the maximum and the histogram
sudo cyclictest -m -p 95 -a 2 -t 1 -i 1000 -D 30m -H 200 -q
```

A hardening change that moves the observed maximum latency beyond the control loop's margin should be reverted or reworked, and the deviation documented.

---

### Minimizing the Attack Surface

#### Packages and Services

Remove software that is not needed at runtime. Compilers, debuggers, package managers (on locked-down images), and development headers help an attacker after a breach.

```bash
# List enabled and running services (systemd)
systemctl list-unit-files --state=enabled
systemctl list-units --type=service --state=running

# Show sockets listening on the network
sudo ss -tulpn

# Disable and mask services that are not required
sudo systemctl disable --now avahi-daemon.service cups.service bluetooth.service
sudo systemctl mask avahi-daemon.service cups.service bluetooth.service
```

Service names vary by distribution. The commands above are examples, so confirm what each unit does before masking it.

#### Kernel Modules and Hardware Interfaces

Block modules for hardware and protocols that the machine never uses:

```bash
# /etc/modprobe.d/hardening.conf
install usb-storage /bin/false
install firewire-core /bin/false
install thunderbolt /bin/false
install dccp /bin/false
install sctp /bin/false
install rds /bin/false
install tipc /bin/false
```

Notes:

- Blocking `usb-storage` stops mass storage but not other USB device classes. Use USBGuard (below) for an allowlist.
- On robots that update or calibrate via USB sticks, blocking mass storage needs an alternative workflow.

#### Boot-Time and Kernel Command Line

Common hardening-oriented parameters (verify support per kernel version and configuration):

```text
# /etc/default/grub  (GRUB_CMDLINE_LINUX)
init_on_alloc=1 init_on_free=1 slab_nomerge page_alloc.shuffle=1 randomize_kstack_offset=on vsyscall=none debugfs=off
```

| Parameter | Purpose | Real-time consideration |
| --- | --- | --- |
| `init_on_alloc=1` | Zero memory on allocation | Small CPU cost per allocation, measure on the target |
| `init_on_free=1` | Zero memory on free | Higher cost than `init_on_alloc`. Measure before enabling |
| `slab_nomerge` | Prevents slab cache merging, which makes some heap exploits harder | Slightly higher memory use |
| `page_alloc.shuffle=1` | Randomizes free page lists | Low impact [Inference: depends on workload] |
| `vsyscall=none` | Disables legacy vsyscall page | Breaks very old binaries |
| `debugfs=off` | Disables debugfs | Disables some tracing workflows during development |

Real-time tuning parameters (`isolcpus`, `nohz_full`, `rcu_nocbs`) belong in the same line but serve determinism rather than security. Keep them documented separately so that security changes remain auditable.

---

### Accounts, Authentication, and Privilege

#### Account Hygiene

- Remove or lock default and vendor accounts. Never ship a shared default password.
- Give each human and each service its own account. Services run as dedicated non-login users.
- Use groups for scheduling privilege (for example a `realtime` group) rather than running controllers as root.

```bash
# Lock an unused account and remove its login shell
sudo usermod -L -s /usr/sbin/nologin olduser

# Audit accounts with empty passwords
sudo awk -F: '($2 == "") {print $1}' /etc/shadow

# Audit UID 0 accounts (should be only root)
awk -F: '($3 == 0) {print $1}' /etc/passwd
```

#### Real-Time Privileges Without Root

A controller needs `SCHED_FIFO` and locked memory but not full root. Grant narrowly:

```ini
# /etc/systemd/system/controller.service
[Unit]
Description=Joint controller
After=network-online.target

[Service]
User=robotctl
Group=robotctl
ExecStart=/opt/robot/bin/controller
# Grant only what the control loop needs
AmbientCapabilities=CAP_SYS_NICE CAP_IPC_LOCK
CapabilityBoundingSet=CAP_SYS_NICE CAP_IPC_LOCK
LimitRTPRIO=80
LimitMEMLOCK=infinity
CPUAffinity=2 3
Restart=on-failure
```

#### SSH Hardening

```text
# /etc/ssh/sshd_config.d/99-hardening.conf
PermitRootLogin no
PasswordAuthentication no
KbdInteractiveAuthentication no
PubkeyAuthentication yes
AllowGroups robot-admins
MaxAuthTries 3
LoginGraceTime 30
X11Forwarding no
AllowTcpForwarding no
ClientAliveInterval 300
ClientAliveCountMax 2
```

Validate with `sudo sshd -t` before reloading to avoid locking yourself out of a remote machine. Prefer short-lived SSH certificates or a bastion host for fleets.

#### sudo and PAM

- Use `sudo` with specific allowed commands rather than unrestricted shells.
- Set `Defaults use_pty` and `Defaults logfile=/var/log/sudo.log` for traceability.
- Configure PAM password quality and lockout (`pam_pwquality`, `pam_faillock`) for interactive accounts, and use hardware tokens or SSH keys for administrators.

---

### Kernel Hardening via sysctl

```ini
# /etc/sysctl.d/99-hardening.conf

# Restrict information leaks
kernel.kptr_restrict = 2
kernel.dmesg_restrict = 1
kernel.perf_event_paranoid = 3
kernel.unprivileged_bpf_disabled = 1
net.core.bpf_jit_harden = 2

# Restrict process introspection and core dumps
kernel.yama.ptrace_scope = 2
fs.suid_dumpable = 0
kernel.core_pattern = |/bin/false

# Memory and filesystem protections
kernel.randomize_va_space = 2
fs.protected_hardlinks = 1
fs.protected_symlinks = 1
fs.protected_fifos = 2
fs.protected_regular = 2

# Network: reduce spoofing and redirect attacks
net.ipv4.conf.all.rp_filter = 1
net.ipv4.conf.default.rp_filter = 1
net.ipv4.conf.all.accept_redirects = 0
net.ipv4.conf.default.accept_redirects = 0
net.ipv6.conf.all.accept_redirects = 0
net.ipv4.conf.all.send_redirects = 0
net.ipv4.conf.all.accept_source_route = 0
net.ipv4.icmp_echo_ignore_broadcasts = 1
net.ipv4.tcp_syncookies = 1
net.ipv4.conf.all.log_martians = 1
```

Trade-offs specific to robotics and real-time work:

| Setting | Effect | Operational impact |
| --- | --- | --- |
| `kernel.perf_event_paranoid = 3` | Blocks unprivileged `perf` | Developers need `sudo` or a privileged profiling account for latency analysis |
| `kernel.yama.ptrace_scope = 2` | Only admin can `ptrace` | Debuggers (`gdb`, `strace`) need elevated rights. Consider relaxing in development images only |
| `kernel.core_pattern = |/bin/false` | Discards core dumps | Loses post-mortem data. Production fleets often forward dumps to a protected store instead |
| `net.ipv4.conf.all.rp_filter = 1` | Strict reverse-path filtering | Can break multi-homed setups with asymmetric routing (for example separate fieldbus and management NICs). Use `2` (loose) where needed |
| `kernel.unprivileged_bpf_disabled = 1` | Blocks unprivileged eBPF | Required for hardening. Observability agents need privileges |

Apply and verify:

```bash
sudo sysctl --system
sysctl kernel.kptr_restrict kernel.yama.ptrace_scope
```

---

### Filesystem and Storage Hardening

#### Mount Options

Use separate partitions or mounts with restrictive options for writable areas:

```text
# /etc/fstab (illustrative)
tmpfs  /tmp      tmpfs  defaults,nosuid,nodev,noexec,size=256m  0 0
tmpfs  /var/tmp  tmpfs  defaults,nosuid,nodev,noexec,size=128m  0 0
/dev/disk/by-label/data  /var/lib/robot  ext4  defaults,nosuid,nodev,noexec  0 2
```

`noexec` on `/tmp` can break installers and some tools that unpack and run binaries there, so test it first.

#### Read-Only Root and Immutable Images

For fixed-function controllers, a read-only root filesystem with a small writable overlay greatly reduces persistence options for an attacker.

```bash
# Check current mount
findmnt -no OPTIONS /

# Example kernel command line option
# ro rootfstype=ext4
```

Common patterns:

- **A/B partition updates** with atomic switchover and automatic rollback on failed boot (used by systems based on RAUC, Mender, or SWUpdate).
- **Image-based builds** (Yocto, Buildroot) in which the root image is produced and signed by a build pipeline, and the target never runs a package manager.
- **OverlayFS with tmpfs** for state that must be writable but not persistent.

#### Permissions and SUID Audit

```bash
# Find SUID/SGID binaries and review each one
sudo find / -xdev \( -perm -4000 -o -perm -2000 \) -type f -print 2>/dev/null

# Find world-writable files and directories without the sticky bit
sudo find / -xdev -type f -perm -0002 -print 2>/dev/null
sudo find / -xdev -type d -perm -0002 ! -perm -1000 -print 2>/dev/null

# Find unowned files
sudo find / -xdev \( -nouser -o -nogroup \) -print 2>/dev/null
```

#### Disk Encryption

- Full-disk encryption (LUKS2 with `dm-crypt`) protects data at rest against stolen drives and decommissioned hardware.
- Use TPM-bound keys (for example `systemd-cryptenroll` with a TPM2 PCR policy) so that unattended boot is possible without storing a passphrase on disk.
- Encryption cost on modern CPUs with AES instructions is generally small for sequential I/O, but measure if the control loop touches storage. Real-time loops should not perform storage I/O directly in any case.

---

### Boot Chain and Integrity

#### Secure Boot and Measured Boot

```mermaid
flowchart LR
    A["Hardware root of trust"] --> B["Firmware: UEFI or ROM loader"]
    B --> C["Bootloader: signature verified"]
    C --> D["Kernel and initramfs: signature verified"]
    D --> E["Root filesystem: dm-verity hash tree"]
    E --> F["Services and controller"]
    B -.-> G["TPM PCR measurements"]
    C -.-> G
    D -.-> G
    G -.-> H["Remote attestation or key release"]
```

- **Secure Boot** verifies signatures at each stage. On embedded Arm platforms it is vendor-specific (for example U-Boot verified boot with signed FIT images).
- **Measured boot** extends hashes into TPM Platform Configuration Registers (PCRs). A remote verifier or a key-sealing policy then detects unexpected boot chains.
- **dm-verity** gives block-level integrity for a read-only root filesystem. Modification of any block causes read errors, and the failure mode (halt, reboot, or rollback) must be chosen deliberately for a robot in the field.
- **Kernel lockdown** (`lockdown=integrity` or `lockdown=confidentiality` on the command line, or automatically with Secure Boot on many distributions) blocks operations such as unsigned module loading and direct `/dev/mem` access. Check compatibility with out-of-tree real-time drivers (EtherCAT masters, fieldbus drivers), which must then be signed.

```bash
# Check lockdown state and secure boot state
cat /sys/kernel/security/lockdown
mokutil --sb-state
```

#### File Integrity Monitoring

Detect unexpected modification of binaries and configuration with AIDE, Tripwire, or Linux IMA (Integrity Measurement Architecture).

```bash
# AIDE: build the baseline database on a known-good system, store it off-box
sudo aideinit
sudo aide --check
```

IMA appraisal can refuse to execute files whose hashes or signatures do not match policy. It is stronger than periodic scanning but needs a careful rollout and a signing workflow.

---

### Mandatory Access Control and Sandboxing

#### Linux Security Modules

| Module | Model | Typical distributions | Notes |
| --- | --- | --- | --- |
| SELinux | Type enforcement with labels | RHEL family, Yocto (`meta-selinux`) | Powerful and fine-grained, with a steeper policy-authoring curve |
| AppArmor | Path-based profiles | Ubuntu, Debian, SUSE | Easier to adopt incrementally |
| Landlock | Unprivileged self-sandboxing API | Kernel 5.13+ | Lets an application restrict its own filesystem access |

Adopt in permissive/complain mode first, collect denials against a full operational test, then enforce.

```bash
# SELinux
getenforce
sudo ausearch -m avc -ts recent

# AppArmor
sudo aa-status
sudo aa-genprof /opt/robot/bin/controller
```

LSM hooks add overhead on system calls and file operations. For a pre-faulted, allocation-free real-time loop that makes few system calls, the added cost is typically small. Verify with the latency test described earlier.

#### systemd Sandboxing

systemd can apply many kernel isolation features declaratively. This is often the highest-value, lowest-effort hardening step.

```ini
# /etc/systemd/system/telemetry.service  (a non-real-time service)
[Service]
User=telemetry
NoNewPrivileges=yes
ProtectSystem=strict
ProtectHome=yes
PrivateTmp=yes
PrivateDevices=yes
ProtectKernelTunables=yes
ProtectKernelModules=yes
ProtectKernelLogs=yes
ProtectControlGroups=yes
RestrictNamespaces=yes
RestrictRealtime=yes
RestrictSUIDSGID=yes
LockPersonality=yes
MemoryDenyWriteExecute=yes
SystemCallArchitectures=native
SystemCallFilter=@system-service
SystemCallFilter=~@privileged @resources
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
CapabilityBoundingSet=
ReadWritePaths=/var/lib/telemetry
```

Notes:

- Use `RestrictRealtime=yes` on non-real-time services. Do **not** set it on the real-time controller unit, since it blocks `SCHED_FIFO`.
- `MemoryDenyWriteExecute=yes` breaks JIT runtimes (some Python, Java, and JavaScript engines).
- Score a unit with `systemd-analyze security telemetry.service` to find remaining exposure.

#### seccomp, Namespaces, and cgroups

- **seccomp-bpf** filters system calls. A control process can install a strict allowlist after initialization, once it no longer needs `open`, `socket`, or `execve`.
- **Namespaces** (PID, mount, network, user) isolate non-real-time components in containers. Real-time containers still share the host kernel scheduler, so priorities and CPU affinity must be set deliberately.
- **cgroups v2** bound CPU, memory, and I/O of untrusted workloads so that they cannot starve the real-time partition.

**Example:** minimal seccomp allowlist concept using libseccomp, applied after initialization.

```c
#include <seccomp.h>
#include <stdio.h>
#include <stdlib.h>

/* Install after init: the steady-state loop only needs to read/write
 * already-open descriptors, sleep, and exit. */
static int install_steady_state_filter(void)
{
    scmp_filter_ctx ctx = seccomp_init(SCMP_ACT_KILL_PROCESS);
    if (!ctx)
        return -1;

    int allow[] = {
        SCMP_SYS(read), SCMP_SYS(write), SCMP_SYS(ioctl),
        SCMP_SYS(clock_nanosleep), SCMP_SYS(clock_gettime),
        SCMP_SYS(futex), SCMP_SYS(rt_sigreturn),
        SCMP_SYS(exit), SCMP_SYS(exit_group),
    };
    for (size_t i = 0; i < sizeof(allow) / sizeof(allow[0]); i++) {
        if (seccomp_rule_add(ctx, SCMP_ACT_ALLOW, allow[i], 0) < 0) {
            seccomp_release(ctx);
            return -1;
        }
    }
    int rc = seccomp_load(ctx);
    seccomp_release(ctx);
    return rc;
}
```

The required syscall set depends on the C library, the middleware, and the drivers in use. Build the allowlist by tracing under test (`strace -c -f`), then add a safety margin and test the failure behavior (`SCMP_ACT_KILL_PROCESS` stops the process, so a supervisor and a safe-state strategy must be in place).

---

### Network Hardening

#### Segmentation and Zoning

IEC 62443 organizes systems into **zones** (groups of assets with equal security requirements) connected by **conduits** (controlled communication paths). A typical robot cell:

| Zone | Contents | Allowed flows |
| --- | --- | --- |
| Control zone | Real-time controller, drives, safety PLC | Only to/from fieldbus and the cell gateway |
| Cell network | HMI, vision, cell computer | To the control zone through the gateway; to supervisory systems through a firewall |
| Management zone | Admin jump host, update server | Authenticated administrative access only |
| Enterprise/cloud | Fleet management, telemetry sinks | Outbound-initiated, brokered connections |

Fieldbus traffic such as EtherCAT or PROFINET RT lacks authentication in its base form, so isolate it on dedicated physical NICs and switches rather than relying on the OS firewall.

#### Host Firewall

Default-deny with explicit allowances:

```bash
# /etc/nftables.conf (illustrative: adjust interfaces and ports)
table inet filter {
  chain input {
    type filter hook input priority 0; policy drop;
    ct state established,related accept
    iif lo accept
    ct state invalid drop
    iifname "mgmt0" tcp dport 22 ct state new limit rate 10/minute accept
    iifname "cell0" udp dport { 7400-7500 } accept   # DDS discovery/data, example range
    icmp type echo-request limit rate 5/second accept
  }
  chain forward {
    type filter hook forward priority 0; policy drop;
  }
  chain output {
    type filter hook output priority 0; policy accept;
  }
}
```

```bash
sudo nft -c -f /etc/nftables.conf     # syntax check
sudo nft -f /etc/nftables.conf
sudo nft list ruleset
```

Packet filtering runs in the kernel network path on the cores that handle interrupts. Keep firewall load off isolated real-time cores through IRQ affinity.

#### Middleware Security

- **ROS 2 / DDS:** SROS2 provides DDS-Security (authentication, access control through signed permissions, and encryption). Enabling it adds per-message cost, so measure end-to-end latency, and consider enabling authentication and access control without payload encryption on closed, isolated segments, depending on the risk assessment.
- **OPC UA:** use security mode `SignAndEncrypt` with a modern policy such as `Basic256Sha256` or better, with certificate trust lists, and avoid the `None` policy.
- **MQTT:** TLS with client certificates and per-client topic ACLs.
- **Time synchronization:** secure NTP (NTS) or an authenticated PTP profile, since manipulated time can break logs and distributed control.

#### Peripheral Control

```bash
# USBGuard: allowlist known devices
sudo usbguard generate-policy > /etc/usbguard/rules.conf
sudo systemctl enable --now usbguard
sudo usbguard list-devices
```

---

### Auditing, Logging, and Detection

#### Linux Audit Framework

```text
# /etc/audit/rules.d/hardening.rules (illustrative)
-w /etc/passwd -p wa -k identity
-w /etc/shadow -p wa -k identity
-w /etc/sudoers -p wa -k privilege
-w /etc/ssh/sshd_config -p wa -k ssh_config
-w /etc/sysctl.d/ -p wa -k sysctl
-a always,exit -F arch=b64 -S init_module,finit_module,delete_module -k kernel_modules
-a always,exit -F arch=b64 -S sched_setscheduler,sched_setattr -F auid>=1000 -k rt_priority
-a always,exit -F arch=b64 -S execve -F euid=0 -k root_exec
-e 2    # make the audit configuration immutable until reboot
```

Auditing rules that match high-frequency syscalls on the control path add per-call overhead, so scope rules narrowly (specific files, privileged operations, loading events) rather than auditing every `open` or `ioctl` on the real-time thread.

#### Logging Architecture

- Forward logs off-box to an append-only collector (`systemd-journal-remote`, `rsyslog` over TLS, or a fleet agent) so that an attacker with local access cannot rewrite history.
- Keep the real-time thread from logging directly. It writes to a lock-free ring buffer, and a non-real-time thread formats and ships the data.
- Include safety-relevant events: mode changes, emergency stops, parameter changes, firmware updates, failed authentication, and watchdog expirations.

#### Detection Controls

| Control | Detects | Notes |
| --- | --- | --- |
| AIDE / IMA | Modified binaries and configuration | Baseline must be updated after authorized change |
| `auditd` | Privilege use, module loads, config edits | Ship to central collection |
| `fail2ban` or rate limits | Brute-force attempts | Prefer key-only SSH to reduce the need |
| Runtime anomaly checks | Unexpected processes, new listening ports | Compare against a known-good service list |
| Watchdogs (hardware and software) | Hung or starved control process | Recovery action must lead to a safe state |

---

### Patch and Update Management

- **Track vulnerabilities** for the kernel, the C library, middleware, and vendor drivers. Subscribe to distribution and PREEMPT_RT patch announcements.
- **Staged rollout:** test in a hardware-in-the-loop (HIL) or simulation environment, then a canary robot, then the fleet.
- **Re-validate real-time behavior** after every kernel update: PREEMPT_RT patch levels, driver versions, and microcode updates can all change latency. Run the latency gate shown earlier.
- **Signed updates:** artifacts are signed in the build pipeline, verified on the device before install, and applied atomically with rollback.
- **CPU microcode and mitigations:** speculative-execution mitigations (Spectre/Meltdown families) can add measurable cost. Check `/sys/devices/system/cpu/vulnerabilities/*` to see what is active, and decide per deployment, based on the threat model, whether any mitigation can be relaxed for isolated cores. This is a risk decision and not just a performance tweak.

```bash
grep . /sys/devices/system/cpu/vulnerabilities/*
```

---

### Verification and Compliance Tooling

```bash
# OpenSCAP: evaluate against a profile (profile IDs depend on installed content)
sudo oscap xccdf eval --profile xccdf_org.ssgproject.content_profile_cis \
  --report /tmp/hardening-report.html \
  /usr/share/xml/scap/ssg/content/ssg-ubuntu2204-ds.xml

# Lynis: host audit with a hardening index
sudo lynis audit system

# systemd unit exposure ranking
systemd-analyze security

# Open ports and processes
sudo ss -tulpn

# Kernel hardening configuration review (kernel-hardening-checker)
kernel-hardening-checker -c /boot/config-$(uname -r)
```

**Compliance mapping:**

| Framework | Relevance |
| --- | --- |
| IEC 62443 (3-3, 4-1, 4-2) | Industrial automation and control system security: system requirements, secure development, component requirements |
| NIST SP 800-82 | Guide to OT security |
| CIS Benchmarks / DISA STIG | Concrete OS configuration baselines |
| ISO 10218, ISO 13849, IEC 61508 | Functional safety: security changes must not invalidate safety functions |
| EU Cyber Resilience Act, Machinery Regulation | Regulatory obligations for products with digital elements [Inference: applicability depends on product and market, so consult compliance specialists] |

---

### Example: Hardening a PREEMPT_RT Controller Image

**Example**

A condensed Ansible-style task list for a robot controller. It demonstrates the structure: minimize, restrict, isolate, verify.

```yaml
- name: Harden RT controller host
  hosts: robot_controllers
  become: true
  tasks:
    - name: Remove unneeded packages
      ansible.builtin.package:
        name: [telnet, rsh-client, ftp, cups, avahi-daemon]
        state: absent

    - name: Install hardened sshd configuration
      ansible.builtin.copy:
        src: files/99-hardening.conf
        dest: /etc/ssh/sshd_config.d/99-hardening.conf
        mode: "0600"
        validate: "sshd -t -f %s"   # note: validates the drop-in syntax where supported
      notify: reload sshd

    - name: Apply sysctl hardening
      ansible.posix.sysctl:
        name: "{{ item.key }}"
        value: "{{ item.value }}"
        sysctl_file: /etc/sysctl.d/99-hardening.conf
        reload: true
      loop: "{{ hardening_sysctl | dict2items }}"

    - name: Block unused kernel modules
      ansible.builtin.copy:
        src: files/hardening-modprobe.conf
        dest: /etc/modprobe.d/hardening.conf
        mode: "0644"

    - name: Install controller unit with minimal capabilities
      ansible.builtin.template:
        src: controller.service.j2
        dest: /etc/systemd/system/controller.service
        mode: "0644"
      notify: restart controller

    - name: Install nftables default-deny policy
      ansible.builtin.copy:
        src: files/nftables.conf
        dest: /etc/nftables.conf
        mode: "0600"
      notify: reload nftables

    - name: Enable auditd and AIDE
      ansible.builtin.service:
        name: "{{ item }}"
        state: started
        enabled: true
      loop: [auditd]

  handlers:
    - name: reload sshd
      ansible.builtin.service: { name: sshd, state: reloaded }
    - name: restart controller
      ansible.builtin.systemd: { name: controller, state: restarted, daemon_reload: true }
    - name: reload nftables
      ansible.builtin.service: { name: nftables, state: reloaded }
```

The `validate` option on `ansible.builtin.copy` runs a command against a temporary copy of the file, and `sshd -t -f` expects a full configuration file, so for drop-in fragments validate the assembled configuration in a separate task instead. This detail varies by OpenSSH version.

**Output**

An illustrative post-hardening check sequence. Exact output depends on the system:

```text
$ sudo ss -tulpn
Netid State  Local Address:Port  Process
tcp   LISTEN 10.0.0.5:22         sshd
udp   UNCONN 10.1.0.5:7400      controller

$ systemd-analyze security controller.service | tail -1
→ Overall exposure level for controller.service: 5.1 MEDIUM

$ sudo cyclictest -m -p 95 -a 2 -t 1 -i 1000 -D 30m -q
T: 0 ( 1234) P:95 I:1000 C:1800000 Min: 3 Act: 5 Avg: 6 Max: 38
```

The exposure score is deliberately moderate for the controller because it needs real-time scheduling and device access. The latency maximum stays within the control loop margin, which is the acceptance criterion for the hardening change set.

---

### Common Pitfalls

| Pitfall | Consequence | Better practice |
| --- | --- | --- |
| Applying a generic server benchmark wholesale | Breaks real-time scheduling, fieldbus drivers, or vendor tools | Tailor the baseline, and record documented deviations |
| Hardening without latency testing | Undetected jitter regressions | Run a latency gate for each change set |
| Running the controller as root | Any bug becomes full compromise | Dedicated user, ambient capabilities, sandboxing |
| Relying on the network perimeter only | Lateral movement after a single breach | Zones and conduits plus host-level controls |
| Hardcoded credentials or keys in images | Fleet-wide compromise from one leaked image | Per-device identity, TPM-held keys, secrets injection at provisioning |
| Security controls that block safe-state transitions | Safety function fails during an attack or fault | Fail-safe design, with the safety path independent of the general-purpose OS |
| Enabling lockdown or IMA without driver signing | Real-time drivers fail to load | Plan module signing in the build pipeline |
| No rollback path | A bad update bricks a robot in the field | A/B partitions with automatic rollback |

---

**Conclusion**

Operating system hardening for robotic and automation controllers combines attack-surface reduction, least privilege, kernel and boot-chain protection, mandatory access control, network segmentation, auditing, and disciplined patching. The distinctive discipline of this domain is that every control is judged twice: once for the protection it provides, and once for its effect on real-time determinism and safety functions. Automate the baseline, gate each change on measured latency, keep non-real-time work in sandboxed services, and treat the safety system as independent of the general-purpose OS.

**Related Topics**

- Linux Security Modules in depth: SELinux policy authoring and AppArmor profile development
- Secure boot, measured boot, TPM2 key sealing, and remote attestation
- IEC 62443 zones, conduits, and security levels
- SROS2 and DDS-Security configuration
- OPC UA security policies and certificate management
- Secure over-the-air updates: RAUC, Mender, SWUpdate, and A/B rollback design
- Yocto and Buildroot hardened image builds
- Container and namespace isolation for mixed-criticality workloads
- Hypervisor-based partitioning (Jailhouse, Xen, ACRN) for separating real-time and general-purpose domains
- Functional safety and cybersecurity co-engineering (IEC 61508, ISO 13849, ISO/SAE 21434 concepts)
- Vulnerability management and SBOM practices for long-lifecycle robots