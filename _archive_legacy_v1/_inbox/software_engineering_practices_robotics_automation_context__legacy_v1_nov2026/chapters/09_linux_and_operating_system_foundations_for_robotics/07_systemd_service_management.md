## Systemd Service Management


### Overview

**systemd** is the init system and service manager used by most mainstream Linux distributions (Ubuntu, Debian, Fedora, RHEL, Arch, and Yocto/Buildroot images that enable it). It runs as PID 1, starts and supervises services, manages dependencies and ordering, tracks processes with control groups (cgroups), collects logs through the journal, and handles sockets, timers, mounts, devices, and power states. Everything it manages is represented as a **unit**.

For robotics and automation, systemd is the standard way to launch drivers, middleware, perception, planning, and control processes at boot, restart them after crashes, apply real-time scheduling and resource limits, sandbox them, and coordinate startup with networking, storage, and hardware availability. A well-designed set of units turns a collection of executables into a reproducible, observable, and recoverable robot system.

**Key Points**

- A **unit file** declaratively describes a service, timer, socket, mount, target, path, or device; systemd resolves dependencies and starts units in parallel.
- Ordering (`After=`/`Before=`) and dependency (`Requires=`/`Wants=`/`BindsTo=`) are separate concepts and must usually be declared together.
- `Restart=`, watchdogs (`WatchdogSec=`), and start-rate limits give crash recovery with bounded retry behavior.
- Each service runs in its own cgroup, enabling CPU, memory, I/O, and task limits, plus reliable cleanup of all child processes.
- Unit files under `/etc/systemd/system/` override packaged units in `/usr/lib/systemd/system/`; use drop-ins (`systemctl edit`) rather than editing vendor files.
- Real-time scheduling, CPU affinity, memory locking, device access, and sandboxing are all configurable per service.
- Behavior and available directives vary by systemd version; check `systemctl --version` and `man systemd.directives` on the target system.

---

### Architecture and Boot Flow

```mermaid
flowchart TB
    FW["Firmware / bootloader"] --> K["Kernel + initramfs"]
    K --> INIT["systemd (PID 1)"]
    INIT --> SI["sysinit.target: mounts, udev, journald, swap"]
    SI --> BASIC["basic.target: sockets, timers, paths"]
    BASIC --> NET["network-online.target (if requested)"]
    BASIC --> MULTI["multi-user.target"]
    NET --> MULTI
    MULTI --> ROBOT["robot.target (custom): drivers, middleware, control"]
    MULTI --> GRAPH["graphical.target (optional)"]
```

| Concept | Description |
| --- | --- |
| **Unit** | Basic object managed by systemd, described by a file with a type suffix |
| **Target** | Group of units representing a system state (similar to legacy runlevels) |
| **Transaction** | The set of jobs systemd computes to start or stop a unit and its dependencies |
| **cgroup** | Kernel mechanism used to track and limit processes belonging to a unit |
| **Journal** | Structured, indexed logging service (`systemd-journald`) |
| **Generator** | Program that produces units at boot (for example from `/etc/fstab`) |

#### Unit Types

| Type | Suffix | Purpose |
| --- | --- | --- |
| Service | `.service` | Processes to run and supervise |
| Socket | `.socket` | Socket-based activation (listens, then starts the service) |
| Timer | `.timer` | Time-based or event-based activation (cron replacement) |
| Path | `.path` | Activate on file or directory changes |
| Target | `.target` | Synchronization and grouping |
| Mount / Automount | `.mount`, `.automount` | Filesystems (generated from `fstab` or written directly) |
| Device | `.device` | Kernel devices exposed by udev (tagged `systemd`) |
| Slice | `.slice` | cgroup hierarchy nodes for resource management |
| Scope | `.scope` | Externally created processes registered with systemd |
| Swap | `.swap` | Swap devices/files |

#### Unit File Locations (Highest to Lowest Precedence)

| Path | Purpose |
| --- | --- |
| `/etc/systemd/system/` | Administrator units and overrides |
| `/run/systemd/system/` | Runtime-generated units |
| `/usr/lib/systemd/system/` (or `/lib/systemd/system/`) | Packaged units; do not edit |
| `~/.config/systemd/user/`, `/etc/systemd/user/` | **User** service manager units |

---

### Basic Service Management with `systemctl`

```bash
# Status, start, stop, restart
systemctl status robot-controller.service
sudo systemctl start robot-controller
sudo systemctl stop robot-controller
sudo systemctl restart robot-controller
sudo systemctl reload robot-controller       # only if ExecReload is defined

# Enable at boot / disable / enable and start together
sudo systemctl enable robot-controller
sudo systemctl disable robot-controller
sudo systemctl enable --now robot-controller

# Mask prevents any start, including by dependency
sudo systemctl mask conflicting.service
sudo systemctl unmask conflicting.service

# Query state
systemctl is-active robot-controller
systemctl is-enabled robot-controller
systemctl is-failed robot-controller
systemctl list-units --type=service --state=running
systemctl list-units --failed
systemctl list-unit-files --type=service

# Reload unit files after editing (required)
sudo systemctl daemon-reload

# Show effective configuration and properties
systemctl cat robot-controller
systemctl show robot-controller -p ActiveState,SubState,MainPID,Restart,NRestarts
```

`enable` creates symlinks in the `.wants/` (or `.requires/`) directories of targets named in the unit's `[Install]` section. It does not start the service by itself.

---

### Anatomy of a Service Unit

A unit file is an INI-style file with sections `[Unit]`, `[Service]`, and `[Install]`.

**Example**: A complete service for a robot controller

```ini
# /etc/systemd/system/robot-controller.service
[Unit]
Description=Robot motion controller
Documentation=https://example.com/docs/controller
After=network-online.target robot-can.service
Wants=network-online.target
Requires=robot-can.service
StartLimitIntervalSec=60
StartLimitBurst=5

[Service]
Type=notify
User=robot
Group=robot
WorkingDirectory=/opt/robot
Environment=ROS_DOMAIN_ID=42
EnvironmentFile=-/etc/robot/controller.env
ExecStartPre=/opt/robot/bin/check_hardware.sh
ExecStart=/opt/robot/bin/controller --config /etc/robot/controller.yaml
ExecReload=/bin/kill -HUP $MAINPID
ExecStopPost=/opt/robot/bin/safe_outputs.sh
Restart=on-failure
RestartSec=2
TimeoutStartSec=30
TimeoutStopSec=10
WatchdogSec=5
KillSignal=SIGTERM
KillMode=control-group
LimitMEMLOCK=infinity
LimitRTPRIO=99
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
Nice=-5

[Install]
WantedBy=robot.target
```

#### `[Unit]` Directives

| Directive | Meaning |
| --- | --- |
| `Description=` | Human-readable name shown in status output |
| `Documentation=` | URLs or man pages |
| `Requires=` | Hard dependency: if the required unit fails or stops, this one is stopped or not started |
| `Wants=` | Soft dependency: try to start, but continue if it fails |
| `Requisite=` | Like `Requires=`, but fails immediately if the unit is not already active |
| `BindsTo=` | Stronger than `Requires=`: stops when the bound unit becomes inactive for any reason (useful for devices) |
| `PartOf=` | Stop/restart propagates from the named unit to this one |
| `Conflicts=` | Starting this unit stops the listed one, and vice versa |
| `After=` / `Before=` | **Ordering only**; does not pull the other unit in |
| `OnFailure=` | Unit(s) to start when this unit enters the failed state |
| `ConditionPathExists=` etc. | Skip the unit (not a failure) when a condition is false |
| `AssertPathExists=` etc. | Fail the unit if the assertion is false |
| `StartLimitIntervalSec=`, `StartLimitBurst=` | Rate-limit restarts (in the `[Unit]` section on modern versions) |
| `StopWhenUnneeded=` | Stop automatically when nothing depends on it |

Ordering and dependency are independent. `Requires=B` without `After=B` starts both in parallel; use both when B must be ready first.

#### `[Service]` Directives

| Directive | Meaning |
| --- | --- |
| `Type=` | How systemd decides the service is "started" (see below) |
| `ExecStart=` | Command to run (absolute path required); one per non-oneshot service |
| `ExecStartPre=` / `ExecStartPost=` | Commands before and after main process starts |
| `ExecStop=` / `ExecStopPost=` | Custom stop command; cleanup after stop (runs even on failure) |
| `ExecReload=` | Reload configuration without restart |
| `Restart=` | `no`, `on-success`, `on-failure`, `on-abnormal`, `on-watchdog`, `on-abort`, `always` |
| `RestartSec=` | Delay before restart |
| `TimeoutStartSec=` / `TimeoutStopSec=` | Deadlines; then SIGTERM/SIGKILL escalation |
| `WatchdogSec=` | Service must send `WATCHDOG=1` within this interval |
| `User=` / `Group=` / `SupplementaryGroups=` | Run identity |
| `WorkingDirectory=` | Working directory |
| `Environment=` / `EnvironmentFile=` | Environment variables (prefix filename with `-` to ignore if missing) |
| `KillMode=` | `control-group` (default), `process`, `mixed`, `none` |
| `KillSignal=` / `SendSIGKILL=` | Stop signal and escalation |
| `RemainAfterExit=` | Consider a oneshot service active after it exits |
| `StandardOutput=` / `StandardError=` | `journal`, `null`, `file:/path`, `append:/path` |
| `SyslogIdentifier=` | Tag used in the journal |

#### Service `Type=` Values

| Type | Ready Condition | Use |
| --- | --- | --- |
| `simple` (default) | Immediately after `fork`; systemd does not wait for initialization | Foreground processes where readiness ordering is not important |
| `exec` | After `execve` succeeds | Like `simple`, but reports exec failures |
| `forking` | Parent exits after forking the daemon child | Legacy daemons (requires `PIDFile=` for reliability) |
| `oneshot` | Process exits | Setup scripts (often with `RemainAfterExit=yes`) |
| `notify` | Process sends `READY=1` via `sd_notify` | Best for services with real initialization |
| `notify-reload` | `notify` plus reload protocol (newer versions) | Reload-aware services [version-dependent] |
| `dbus` | Bus name acquired | D-Bus services |
| `idle` | Delayed until other jobs finish | Console output ordering |

#### `[Install]` Directives

| Directive | Meaning |
| --- | --- |
| `WantedBy=` | Target that should pull this unit in when enabled (common: `multi-user.target`) |
| `RequiredBy=` | Hard version of `WantedBy=` |
| `Alias=` | Additional names |
| `Also=` | Units to enable or disable together |
| `DefaultInstance=` | Default instance for template units |

---

### Dependencies, Ordering, and Targets

```mermaid
flowchart LR
    A["robot-can.service"] --> B["robot-controller.service"]
    N["network-online.target"] --> B
    B --> P["robot-planner.service"]
    B --> V["robot-vision.service"]
    P --> T["robot.target"]
    V --> T
    B --> T
    T --> M["multi-user.target"]
```

Arrows denote "must be up before", combining `After=` (ordering) with `Requires=`/`Wants=` (pull-in).

**Example**: A custom target grouping the whole robot stack

```ini
# /etc/systemd/system/robot.target
[Unit]
Description=Robot software stack
Requires=multi-user.target
After=multi-user.target
AllowIsolate=yes
```

```bash
# Services with WantedBy=robot.target start with the target
sudo systemctl start robot.target
sudo systemctl set-default robot.target       # boot into it
systemctl get-default
sudo systemctl isolate rescue.target          # switch state, stopping other units (use with care)

# Inspect graphs and ordering
systemctl list-dependencies robot.target
systemctl list-dependencies --reverse robot-can.service
systemd-analyze critical-chain robot-controller.service
```

#### Waiting for the Network

- `network.target` only means network management has started.
- `network-online.target` means networking is configured; add both `Wants=network-online.target` and `After=network-online.target`, and enable the corresponding wait service (`systemd-networkd-wait-online.service` or `NetworkManager-wait-online.service`).
- On isolated robot LANs with no gateway, `wait-online` may time out. Configure `RequiredForOnline=no` for optional links, or use a specific interface, rather than delaying every service.

#### Waiting for Devices

```ini
[Unit]
Description=IMU driver on ttyIMU
BindsTo=dev-ttyIMU.device
After=dev-ttyIMU.device

[Service]
ExecStart=/opt/robot/bin/imu_node --port /dev/ttyIMU
Restart=on-failure
```

`BindsTo=` plus `After=` on a `.device` unit starts the service when udev-tagged (`TAG+="systemd"`) hardware appears and stops it when the hardware disappears. Device unit names are escaped forms of the path (`systemd-escape -p --suffix=device /dev/ttyIMU`).

---

### Service Readiness, Notification, and Watchdogs

For `Type=notify`, the process reports state through the `NOTIFY_SOCKET` using `sd_notify` (from `libsystemd`) or a direct datagram write.

| Message | Meaning |
| --- | --- |
| `READY=1` | Startup complete |
| `RELOADING=1` | Reload in progress |
| `STOPPING=1` | Shutdown started |
| `STATUS=text` | Free-form status shown in `systemctl status` |
| `WATCHDOG=1` | Keep-alive ping |
| `WATCHDOG=trigger` | Request that systemd treat the watchdog as expired |
| `MAINPID=n` | Announce the main PID |

**Example**: Notify and watchdog in C

```c
#include <systemd/sd-daemon.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <time.h>

int main(void) {
    // ... initialize hardware, open buses, load configuration ...
    sd_notify(0, "READY=1\nSTATUS=Controller running");

    uint64_t usec = 0;
    int wd_enabled = sd_watchdog_enabled(0, &usec) > 0;
    // Ping at half the watchdog interval (recommended)
    struct timespec period = { .tv_sec = 0, .tv_nsec = (long)((usec / 2) * 1000) % 1000000000L };
    if (wd_enabled) { period.tv_sec = (usec / 2) / 1000000; }

    for (;;) {
        // ... run one control cycle; verify health of critical threads ...
        if (wd_enabled) sd_notify(0, "WATCHDOG=1");
        nanosleep(&period, NULL);
    }
}
```

Build with `-lsystemd` (`pkg-config --cflags --libs libsystemd`).

**Example**: Notify and watchdog in Python (no library dependency)

```python
import os
import socket
import time

def sd_notify(message: str) -> None:
    addr = os.environ.get("NOTIFY_SOCKET")
    if not addr:
        return
    if addr.startswith("@"):
        addr = "\0" + addr[1:]
    with socket.socket(socket.AF_UNIX, socket.SOCK_DGRAM) as s:
        s.connect(addr)
        s.sendall(message.encode())

sd_notify("READY=1\nSTATUS=Perception online")
interval = int(os.environ.get("WATCHDOG_USEC", "0")) / 1e6 / 2

while True:
    # ... do work; only ping if the work loop is actually healthy ...
    if interval:
        sd_notify("WATCHDOG=1")
    time.sleep(interval or 1.0)
```

If `NotifyAccess=` is not `main` or `all`, notifications from helper processes are ignored. The watchdog should be fed from a location that proves the control loop itself is alive (not from an unrelated idle thread), otherwise it hides real hangs.

`WatchdogSec=` combined with `Restart=on-watchdog` or `Restart=on-failure` restarts a hung service. systemd can also feed a **hardware watchdog** via `RuntimeWatchdogSec=` and `RebootWatchdogSec=` in `/etc/systemd/system.conf`, which reboots the machine if PID 1 itself stops responding.

---

### Restart Policies and Failure Handling

| `Restart=` value | Restarts on |
| --- | --- |
| `no` | Never |
| `on-success` | Clean exit only |
| `on-failure` | Non-zero exit, signal, timeout, or watchdog expiry |
| `on-abnormal` | Signal, timeout, or watchdog (not non-zero exit codes) |
| `on-watchdog` | Watchdog timeout only |
| `always` | Any exit (including clean stop by the process) |

```ini
[Unit]
StartLimitIntervalSec=60
StartLimitBurst=5
OnFailure=robot-safe-state.service

[Service]
Restart=on-failure
RestartSec=2
RestartSteps=5
RestartMaxDelaySec=30
```

- If a unit exceeds `StartLimitBurst` starts in `StartLimitIntervalSec`, it enters the failed state with `start-limit-hit` and is no longer restarted until reset (`systemctl reset-failed`).
- `RestartSteps=` and `RestartMaxDelaySec=` enable progressive backoff on newer systemd versions [version-dependent].
- `SuccessAction=` and `FailureAction=` (`reboot`, `poweroff`, `exit`, and force variants) can escalate persistent failures to a machine-level action; use with caution and ensure loop protection.
- `OnFailure=` can start a unit that commands a **safe state**, sends an alert, or captures diagnostics.

**Example**: Safe-state unit triggered on failure

```ini
# /etc/systemd/system/robot-safe-state.service
[Unit]
Description=Drive outputs to safe state after failure

[Service]
Type=oneshot
ExecStart=/opt/robot/bin/safe_outputs.sh
```

Hardware safety functions (emergency stop, motor brake on loss of heartbeat) should be implemented in hardware or a dedicated safety controller. Software supervision through systemd complements but does not replace them.

**Exit code handling**

```ini
[Service]
SuccessExitStatus=0 143
RestartPreventExitStatus=64
RestartForceExitStatus=75
```

This lets a program signal "configuration error, do not retry" (64) or "please restart" (75) through its exit code.

---

### Environment, Configuration, and Templating

#### Environment Files and Credentials

```ini
[Service]
Environment="RMW_IMPLEMENTATION=rmw_cyclonedds_cpp" "ROS_DOMAIN_ID=42"
EnvironmentFile=/etc/robot/common.env
EnvironmentFile=-/etc/robot/local.env
```

```plaintext
# /etc/robot/common.env  (no shell expansion; KEY=value lines)
CYCLONEDDS_URI=file:///etc/robot/cyclonedds.xml
LOG_LEVEL=info
```

Environment files are not interpreted by a shell, so `$VAR` expansion and quoting behave differently than in scripts. To use a shell, invoke `ExecStart=/bin/bash -c '...'` explicitly.

For secrets, use **credentials** rather than environment variables, which appear in process metadata:

```ini
[Service]
LoadCredential=fleet-token:/etc/robot/secrets/fleet-token
# Or encrypted at rest:
# LoadCredentialEncrypted=fleet-token:/etc/robot/secrets/fleet-token.cred
ExecStart=/opt/robot/bin/uplink --token-file ${CREDENTIALS_DIRECTORY}/fleet-token
```

#### Specifiers

| Specifier | Expands To |
| --- | --- |
| `%n` | Full unit name |
| `%N` | Unit name without escape decoding |
| `%p` | Prefix (name before `@`) |
| `%i` / `%I` | Instance name (escaped / unescaped) |
| `%u` / `%U` | User name / UID of the manager |
| `%H` | Hostname |
| `%t` | Runtime directory (`/run` or `$XDG_RUNTIME_DIR`) |
| `%%` | Literal `%` |

Unit specifiers are expanded by systemd, whereas `$VAR` and `${VAR}` in `ExecStart=` refer to the service's environment variables (with different word-splitting rules for the two forms).

#### Template Units

A file named `name@.service` defines a template; instances are started as `name@instance.service`.

```ini
# /etc/systemd/system/camera@.service
[Unit]
Description=Camera driver for %I
BindsTo=dev-%i.device
After=dev-%i.device

[Service]
User=robot
ExecStart=/opt/robot/bin/camera_node --device /dev/%I --topic /%I/image_raw
Restart=on-failure
RestartSec=1

[Install]
WantedBy=robot.target
```

```bash
sudo systemctl enable --now camera@cam_front.service camera@cam_rear.service
systemctl status 'camera@*'
```

Templates can be triggered by udev rules via `ENV{SYSTEMD_WANTS}="camera@%k.service"`.

---

### Drop-In Overrides

Do not edit vendor units. Use drop-ins so package upgrades do not overwrite changes.

```bash
sudo systemctl edit ros2-bringup.service            # creates override.conf
sudo systemctl edit --full ros2-bringup.service     # full copy under /etc
sudo systemctl revert ros2-bringup.service          # remove overrides
systemctl cat ros2-bringup.service                  # shows the merged view
```

```ini
# /etc/systemd/system/ros2-bringup.service.d/override.conf
[Service]
Environment=ROS_DOMAIN_ID=7
# To replace a list-type directive such as ExecStart, first clear it:
ExecStart=
ExecStart=/opt/robot/bin/bringup --profile lab
```

Drop-in directories can also apply to groups: `robot-.service.d/` applies to all units whose names begin with `robot-`, and `service.d/` under `/etc/systemd/system/` applies to all services.

---

### Resource Control with cgroups

systemd (with cgroup v2) applies resource limits per unit or per slice.

| Directive | Effect |
| --- | --- |
| `CPUQuota=` | Percentage cap of CPU time (`200%` = two CPUs) |
| `CPUWeight=` | Relative CPU share under contention (1 to 10000, default 100) |
| `AllowedCPUs=` | Restrict to specific CPUs via cpuset (needs `cpuset` controller delegated) |
| `MemoryHigh=` | Soft limit; throttling and reclaim above it |
| `MemoryMax=` | Hard limit; OOM kill inside the unit if exceeded |
| `MemorySwapMax=` | Swap ceiling |
| `MemoryMin=` / `MemoryLow=` | Protection from reclaim |
| `IOWeight=`, `IOReadBandwidthMax=`, `IOWriteBandwidthMax=` | Block I/O control |
| `TasksMax=` | Maximum number of processes/threads |
| `LimitNOFILE=`, `LimitMEMLOCK=`, `LimitRTPRIO=` | POSIX resource limits (`setrlimit`) |
| `OOMScoreAdjust=` | OOM killer preference (-1000 to 1000) |
| `OOMPolicy=` | What to do when a process in the unit is OOM-killed (`continue`, `stop`, `kill`) |

**Example**: Slices to separate real-time control from best-effort workloads

```ini
# /etc/systemd/system/robot-rt.slice
[Slice]
CPUWeight=1000
MemoryMin=2G
AllowedCPUs=2-3

# /etc/systemd/system/robot-bulk.slice
[Slice]
CPUWeight=50
MemoryHigh=3G
MemoryMax=4G
IOWeight=20
AllowedCPUs=0-1
```

```ini
# In a service unit
[Service]
Slice=robot-rt.slice
```

```bash
systemd-cgls                       # cgroup tree
systemd-cgtop                      # live per-unit CPU, memory, I/O
systemctl status robot-bulk.slice
systemctl set-property --runtime robot-perception.service MemoryMax=2G
```

Ensure `cpuset` and other controllers are enabled for the slice hierarchy; behavior depends on kernel cgroup v2 configuration and systemd version.

---

### Real-Time and Determinism Settings

| Directive | Purpose |
| --- | --- |
| `CPUSchedulingPolicy=fifo` / `rr` / `other` / `batch` / `idle` | Scheduler class |
| `CPUSchedulingPriority=` | Real-time priority (1 to 99) |
| `CPUSchedulingResetOnFork=` | Do not inherit RT policy in children |
| `CPUAffinity=` | Pin to CPU cores |
| `NUMAPolicy=` / `NUMAMask=` | NUMA placement |
| `Nice=` | Nice value for normal scheduling |
| `IOSchedulingClass=` / `IOSchedulingPriority=` | I/O priority |
| `LimitRTPRIO=` | Maximum RT priority permitted |
| `LimitRTTIME=` | RT CPU time budget before SIGXCPU |
| `LimitMEMLOCK=infinity` | Permit `mlockall` |
| `TimerSlackNSec=` | Timer coalescing slack (lower for tighter wakeups) |
| `MemoryDenyWriteExecute=` | Prevent W+X mappings (may conflict with JIT runtimes) |

**Example**: Hard real-time control service

```ini
# /etc/systemd/system/rt-controller.service
[Unit]
Description=1 kHz real-time control loop
After=robot-can.service
Requires=robot-can.service

[Service]
Type=notify
User=robot
ExecStart=/opt/robot/bin/rt_controller
Slice=robot-rt.slice
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=90
CPUSchedulingResetOnFork=yes
CPUAffinity=3
LimitRTPRIO=99
LimitMEMLOCK=infinity
LimitRTTIME=infinity
TimerSlackNSec=1
OOMScoreAdjust=-900
Restart=on-failure
RestartSec=1
WatchdogSec=1
```

Setting real-time policies requires that the running user has permission (`CAP_SYS_NICE` or an appropriate `RLIMIT_RTPRIO`); systemd applies these before dropping privileges to `User=`. On systems with `CONFIG_RT_GROUP_SCHED` enabled, the CPU controller for RT tasks may need extra configuration, or units may fail with permission errors [kernel configuration-dependent]. Combine with kernel boot parameters (`isolcpus=`, `nohz_full=`, `rcu_nocbs=`) for stronger isolation, and verify with `cyclictest` and tracing.

---

### Sandboxing and Security Hardening

systemd offers many directives that reduce the blast radius of a compromised or buggy service.

| Directive | Effect |
| --- | --- |
| `NoNewPrivileges=yes` | Block privilege gain through setuid or file capabilities |
| `ProtectSystem=strict` | Mount `/usr`, `/boot`, `/etc` read-only, and all of `/` read-only (with `strict`) |
| `ProtectHome=yes` | Hide `/home`, `/root`, `/run/user` |
| `PrivateTmp=yes` | Private `/tmp` and `/var/tmp` |
| `PrivateDevices=yes` | Minimal `/dev` (must be disabled for hardware access) |
| `DevicePolicy=closed` with `DeviceAllow=` | Allowlist device nodes |
| `ReadWritePaths=` / `ReadOnlyPaths=` / `InaccessiblePaths=` | Fine-grained filesystem access |
| `StateDirectory=` / `LogsDirectory=` / `CacheDirectory=` / `RuntimeDirectory=` / `ConfigurationDirectory=` | Managed directories with correct ownership and lifecycle |
| `CapabilityBoundingSet=` / `AmbientCapabilities=` | Limit or grant Linux capabilities |
| `ProtectKernelTunables=`, `ProtectKernelModules=`, `ProtectControlGroups=`, `ProtectClock=` | Block changes to kernel settings |
| `RestrictAddressFamilies=` | Limit socket families (`AF_UNIX AF_INET AF_INET6 AF_CAN`) |
| `SystemCallFilter=` | Seccomp syscall allowlist (`@system-service`) |
| `SystemCallArchitectures=native` | Reject non-native syscalls |
| `LockPersonality=`, `RestrictNamespaces=`, `RestrictRealtime=` | Additional restrictions (note `RestrictRealtime=yes` blocks RT scheduling) |
| `IPAddressAllow=` / `IPAddressDeny=` | Per-service IP filtering via cgroup BPF |
| `UMask=` | File creation mask |

**Example**: Hardened perception service with device access

```ini
# /etc/systemd/system/robot-perception.service
[Unit]
Description=Perception pipeline
After=camera@cam_front.service

[Service]
Type=simple
User=robot
Group=robot
SupplementaryGroups=video render
ExecStart=/opt/robot/bin/perception

# Filesystem
StateDirectory=robot/perception
LogsDirectory=robot
RuntimeDirectory=robot-perception
ProtectSystem=strict
ProtectHome=yes
PrivateTmp=yes
ReadOnlyPaths=/opt/robot
ReadWritePaths=/data/recordings

# Devices
PrivateDevices=no
DevicePolicy=closed
DeviceAllow=/dev/cam_front rw
DeviceAllow=char-video4linux rw
DeviceAllow=/dev/dri/renderD128 rw
DeviceAllow=/dev/nvidia0 rw
DeviceAllow=/dev/nvidiactl rw

# Privileges and kernel
NoNewPrivileges=yes
CapabilityBoundingSet=
ProtectKernelTunables=yes
ProtectKernelModules=yes
ProtectControlGroups=yes
RestrictNamespaces=yes
RestrictAddressFamilies=AF_UNIX AF_INET AF_INET6
SystemCallArchitectures=native
SystemCallFilter=@system-service
MemoryDenyWriteExecute=no

Restart=on-failure
```

Note that GPU and CUDA runtimes and some Python/JIT frameworks require writable-executable memory or specific device nodes. Tighten iteratively and test under real workloads.

**Auditing the sandbox**

```bash
systemd-analyze security robot-perception.service     # exposure score and per-setting review
systemd-analyze security --no-pager                    # all services
```

The exposure score is a heuristic guide rather than a proof of security [Inference].

---

### Timers, Sockets, and Path Activation

#### Timer Units (cron Replacement)

```ini
# /etc/systemd/system/robot-diagnostics.service
[Unit]
Description=Collect robot diagnostics

[Service]
Type=oneshot
ExecStart=/opt/robot/bin/collect_diagnostics.sh

# /etc/systemd/system/robot-diagnostics.timer
[Unit]
Description=Run diagnostics every 15 minutes

[Timer]
OnBootSec=2min
OnUnitActiveSec=15min
AccuracySec=1s
RandomizedDelaySec=30s
Persistent=true

[Install]
WantedBy=timers.target
```

```bash
sudo systemctl enable --now robot-diagnostics.timer
systemctl list-timers --all
systemd-analyze calendar "Mon..Fri 08:00"        # validate calendar expressions
```

| Timer Directive | Meaning |
| --- | --- |
| `OnCalendar=` | Wall-clock schedule (`daily`, `*-*-* 03:00:00`) |
| `OnBootSec=` | Relative to boot |
| `OnUnitActiveSec=` / `OnUnitInactiveSec=` | Relative to the last activation/deactivation of the service |
| `Persistent=` | Run missed calendar events after downtime |
| `RandomizedDelaySec=` | Random spread to avoid fleet-wide thundering herds |
| `AccuracySec=` | Coalescing window (default 1 minute) |
| `WakeSystem=` | Wake from suspend |

Monotonic timers are preferable for robots whose real-time clock may jump after an NTP or PTP correction; calendar timers may misfire when the clock changes.

#### Socket Activation

```ini
# /etc/systemd/system/robot-api.socket
[Socket]
ListenStream=8080
Accept=no

[Install]
WantedBy=sockets.target

# /etc/systemd/system/robot-api.service
[Service]
ExecStart=/opt/robot/bin/api_server
```

The service receives already-bound sockets as file descriptors starting at fd 3 (`sd_listen_fds`). Socket activation allows lazy startup and lets the service restart without dropping queued connections.

#### Path Activation

```ini
# /etc/systemd/system/robot-upload.path
[Path]
PathExists=/data/outbox/ready.flag
Unit=robot-upload.service

[Install]
WantedBy=multi-user.target
```

---

### Logging with journald

Service standard output and standard error are captured by the journal by default.

```bash
journalctl -u robot-controller.service              # logs for a unit
journalctl -u robot-controller -f                   # follow
journalctl -u robot-controller -b                   # current boot
journalctl -u robot-controller -b -1                # previous boot
journalctl -u robot-controller --since "10 min ago" --until "now"
journalctl -p err -b                                # priority errors and worse
journalctl -k                                       # kernel messages
journalctl -o json-pretty -u robot-controller -n 5  # structured output
journalctl --disk-usage
sudo journalctl --vacuum-size=200M
journalctl -F _SYSTEMD_UNIT                         # list values of a field
journalctl _PID=1234
```

**Persistent storage and limits**

```ini
# /etc/systemd/journald.conf.d/robot.conf
[Journal]
Storage=persistent
SystemMaxUse=300M
SystemKeepFree=1G
MaxFileSec=1day
RateLimitIntervalSec=30s
RateLimitBurst=10000
Compress=yes
SyncIntervalSec=5m
ForwardToSyslog=no
```

```bash
sudo systemctl restart systemd-journald
```

If `Storage=auto` and `/var/log/journal` does not exist, logs remain volatile in `/run/log/journal` and are lost on reboot. On flash-based robots, limit journal volume and write frequency, or keep it volatile and export selected logs.

**Structured logging** from applications: write plain lines to stdout/stderr, or use priority prefixes (`<3>error message`) or `sd_journal_send`. Set `SyslogIdentifier=` to name the source, and `LogLevelMax=` to filter. Use `LogExtraFields=` to attach metadata such as robot ID.

**Example**: Emit structured journal entries from Python (with `systemd-python`)

```python
from systemd import journal
journal.send("Battery low", PRIORITY=journal.LOG_WARNING,
             ROBOT_ID="robot42", BATTERY_PCT=12, SYSLOG_IDENTIFIER="power-monitor")
```

```bash
journalctl ROBOT_ID=robot42 -o verbose
```

Journal rate limiting can silently drop bursts of log messages from noisy nodes; raise `RateLimitBurst=` or per-unit `LogRateLimitIntervalSec=` and `LogRateLimitBurst=` when needed.

---

### Diagnosing Boot and Startup

```bash
systemd-analyze                              # total boot time
systemd-analyze blame                        # slowest units
systemd-analyze critical-chain               # time-critical path
systemd-analyze plot > boot.svg              # visual timeline
systemd-analyze verify /etc/systemd/system/robot-controller.service   # lint units
systemd-analyze cat-config systemd/system.conf
systemd-analyze dot | dot -Tsvg > deps.svg   # dependency graph (requires graphviz)
```

Use `systemd-analyze verify` in CI to catch typos, missing executables, and unknown directives before deployment.

**Debugging a failing unit**

```bash
systemctl status robot-controller -l --no-pager
journalctl -xeu robot-controller
systemctl show robot-controller -p Result,ExecMainStatus,ExecMainCode,NRestarts
sudo systemd-run --pty --property=User=robot /opt/robot/bin/controller     # reproduce in a transient unit
sudo SYSTEMD_LOG_LEVEL=debug systemctl start robot-controller
```

Exit statuses appear in `status` output as `status=203/EXEC` (executable not found or not executable), `200/CHDIR`, `217/USER`, `226/NAMESPACE` (sandboxing problem), and `SIGKILL`, `SIGSEGV`, or `TIMEOUT` results. These codes correspond to the exec setup stage that failed [see `man systemd.exec`].

---

### User Services and Lingering

The **user service manager** (`systemd --user`) runs units per user, useful for development workspaces, desktop applications, and non-root robot processes.

```bash
mkdir -p ~/.config/systemd/user
systemctl --user daemon-reload
systemctl --user enable --now teleop.service
journalctl --user -u teleop -f

# Keep the user manager running without an active login (needed on headless robots)
sudo loginctl enable-linger robot
loginctl show-user robot | grep Linger
```

For services that must start at boot, prefer **system** units with `User=` rather than user units plus lingering, unless the workload requires a user session (audio, Wayland, D-Bus session bus). User units cannot use all privileged directives and lack access to system-level resources unless delegated.

---

### Transient Units and `systemd-run`

`systemd-run` starts processes as ad hoc units with resource limits, useful for experiments, benchmarks, and one-off jobs.

```bash
# Run a command in its own scope with limits
sudo systemd-run --scope -p MemoryMax=2G -p CPUQuota=200% ./benchmark

# Transient service with a real-time policy
sudo systemd-run --unit=rt-test -p CPUSchedulingPolicy=fifo -p CPUSchedulingPriority=80 \
    -p CPUAffinity=3 ./rt_test

# Run on a timer
sudo systemd-run --on-calendar="*-*-* 02:00:00" /opt/robot/bin/cleanup.sh

# Tear down
sudo systemctl stop rt-test.service
```

---

### Integration with Robotics Software

#### ROS 2 Launch Under systemd

```ini
# /etc/systemd/system/ros2-bringup.service
[Unit]
Description=ROS 2 robot bringup
After=network-online.target robot-can.service
Wants=network-online.target
StartLimitIntervalSec=120
StartLimitBurst=4

[Service]
Type=simple
User=robot
Group=robot
Environment=HOME=/home/robot
Environment=ROS_DOMAIN_ID=42
Environment=RMW_IMPLEMENTATION=rmw_cyclonedds_cpp
EnvironmentFile=-/etc/robot/ros.env
WorkingDirectory=/home/robot
ExecStart=/bin/bash -lc 'source /opt/ros/humble/setup.bash && \
    source /opt/robot/install/setup.bash && \
    exec ros2 launch my_robot bringup.launch.py'
KillSignal=SIGINT
TimeoutStopSec=20
KillMode=mixed
Restart=on-failure
RestartSec=3
LimitMEMLOCK=infinity
LimitRTPRIO=99

[Install]
WantedBy=robot.target
```

Practical notes:

- Use `exec` before the final command so the launch process replaces the shell and becomes the main process that receives signals.
- ROS 2 launch handles `SIGINT` for graceful shutdown; set `KillSignal=SIGINT` and `KillMode=mixed` so children receive `SIGKILL` only after the timeout.
- Set `HOME` explicitly, since services do not run with a login environment; ROS logging (`~/.ros/log`) and DDS caches depend on it. Alternatively set `ROS_LOG_DIR` to a directory managed by `LogsDirectory=`.
- One large launch file under a single unit gives simple ordering but coarse restarts. Splitting critical nodes into separate units gives finer supervision, per-node resource limits, and independent restarts, at the cost of more configuration (and requires that ROS 2 lifecycle and discovery tolerate nodes appearing at different times).
- `ExecStartPre=` health checks (for example verifying that `/dev/ttyMOTOR` exists) prevent the stack from starting into an unsafe or partially attached hardware state.

#### Ordering Hardware Bring-Up

```ini
# /etc/systemd/system/robot-can.service
[Unit]
Description=Bring up CAN interface can0
After=sys-subsystem-net-devices-can0.device
BindsTo=sys-subsystem-net-devices-can0.device

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/sbin/ip link set can0 type can bitrate 1000000 restart-ms 100
ExecStartPost=/sbin/ip link set can0 up
ExecStop=/sbin/ip link set can0 down
```

#### Combined Bring-Up Plan

```mermaid
flowchart TB
    UDEV["udev tags devices (systemd)"] --> DEV["dev-ttyMOTOR.device, can0.device"]
    DEV --> CAN["robot-can.service (oneshot)"]
    DEV --> MOT["motor-driver.service"]
    CAN --> CTRL["rt-controller.service (RT slice)"]
    MOT --> CTRL
    NET["network-online.target"] --> BRING["ros2-bringup.service"]
    CTRL --> BRING
    BRING --> RT["robot.target reached"]
    CTRL -- "on failure" --> SAFE["robot-safe-state.service"]
    BRING -- "on failure" --> SAFE
```

#### Container Workloads

Systemd can supervise container runtimes, or Podman can generate units:

```ini
# /etc/systemd/system/perception-container.service
[Unit]
Description=Perception container
After=docker.service network-online.target
Requires=docker.service

[Service]
ExecStartPre=-/usr/bin/docker rm -f perception
ExecStart=/usr/bin/docker run --rm --name perception --network host \
    --device /dev/cam_front --ipc host robot/perception:1.4
ExecStop=/usr/bin/docker stop -t 15 perception
Restart=on-failure
TimeoutStartSec=120

[Install]
WantedBy=robot.target
```

Quadlet (`.container` files in Podman 4.4 and later) integrates containers with systemd more declaratively [version-dependent]. Resource limits set in the systemd unit may not constrain the container's own cgroup unless the runtime is configured to use the unit's cgroup (for example `--cgroup-parent` or Podman's systemd cgroup manager).

---

### Managing Systems: Updates, Fleet Practices, and Immutable Images

- **Ship unit files with the software** (Debian packages using `dh_installsystemd`, Yocto recipes with `SYSTEMD_SERVICE`, or image-build tooling) so they are versioned and reproducible.
- Use `systemctl preset` and preset files (`/usr/lib/systemd/system-preset/`) for policy on which units are enabled by default.
- On **read-only root** images, unit files must be part of the image, and runtime state belongs under `/var` or `/data` using `StateDirectory=`. Overrides in `/etc` require a writable overlay or being baked into the build.
- Restart-safe updates: use `systemctl try-restart`, `reload-or-restart`, and **A/B slot** update frameworks (RAUC, SWUpdate, Mender) that coordinate reboots; systemd's boot-counting and `systemd-bless-boot` support automatic rollback in some setups [distribution-dependent].
- Test units on target hardware with `systemd-analyze verify`, fault injection (`kill -9`, unplugging devices, disk-full), and repeated cold boots.
- Use `systemctl --failed` and `OnFailure=` hooks to report status to fleet telemetry.

```bash
# Post-update health check script (sketch)
systemctl is-active --quiet rt-controller && systemctl is-active --quiet ros2-bringup \
  && echo healthy || { echo unhealthy; exit 1; }
```

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Editing units without `daemon-reload` | Old configuration still active | Run `sudo systemctl daemon-reload` |
| `Requires=` without `After=` | Units start concurrently; race conditions | Pair dependency with ordering |
| `After=network.target` for network-dependent apps | Starts before addresses exist | Use `network-online.target` with `Wants=` |
| Relative paths in `ExecStart=` | `status=203/EXEC` | Use absolute paths |
| Shell syntax (pipes, `&&`, `$VAR` word-splitting) in `ExecStart=` | Not interpreted as expected | Wrap in `/bin/bash -c` or use a script |
| Running services as root by default | Larger attack surface | Set `User=`, `NoNewPrivileges=`, sandboxing |
| `Type=simple` for slow-initializing services | Dependents start too early | Use `Type=notify` or explicit health checks |
| `Type=forking` with foreground process | Systemd thinks start failed | Use `simple`/`exec` for foreground programs |
| Unlimited restarts of a crash-looping unit | CPU churn, log floods, unsafe repeated actuation | Configure `StartLimit*`, `RestartSec`, `OnFailure=` |
| Missing `HOME`/environment | Tools fail that work in an interactive shell | Set `Environment=` and `WorkingDirectory=` |
| `PrivateDevices=yes` on a hardware service | Devices invisible | Use `DeviceAllow=` with `DevicePolicy=closed` |
| Real-time priority denied | Scheduler call fails | Set `LimitRTPRIO=`, check `RestrictRealtime=` and RT group scheduling |
| Journal volatile after reboot | Logs lost | Enable `Storage=persistent` with size limits |
| Killing only the main process | Orphaned children continue running | Keep `KillMode=control-group` or `mixed` |
| Wall-clock timers with unsynchronized RTC | Missed or repeated jobs | Use monotonic timers and `Persistent=` deliberately |
| `systemctl isolate` on a remote robot | Loses SSH or critical services | Use with `AllowIsolate=` targets that include them |

---

### Design Guidelines for Robotics Software

**Key Points**

1. **One responsibility per unit**: Separate hardware bring-up, drivers, real-time control, perception, planning, and uplink so failures and resource limits are isolated.
2. **Model dependencies precisely**: Use `Requires=`/`BindsTo=` with `After=` for hard dependencies, and `Wants=` for optional ones. Tie hardware-bound services to `.device` units.
3. **Group with targets and slices**: A `robot.target` defines "the robot is up", while slices allocate CPU, memory, and I/O to critical versus best-effort work.
4. **Signal readiness honestly**: Use `Type=notify` and feed watchdogs from the code path that proves the control loop is alive.
5. **Bound restarts and define safe states**: Combine `Restart=`, `StartLimit*`, and `OnFailure=` with hardware-level safety mechanisms. Never rely on software restart as the sole safety measure.
6. **Least privilege**: Run as dedicated users, allow only needed devices, restrict syscalls and address families, and audit with `systemd-analyze security`.
7. **Configure real-time explicitly**: Set scheduling policy, priority, affinity, memory-lock limits, and OOM protection per service, and verify with measurement.
8. **Manage state and logs declaratively**: Use `StateDirectory=`, `LogsDirectory=`, and journald limits to protect flash storage and keep diagnostics available.
9. **Version and test units**: Package units with the software, lint them in CI with `systemd-analyze verify`, and exercise crash, unplug, low-memory, and cold-boot scenarios on hardware.
10. **Observe continuously**: Track `NRestarts`, failed units, watchdog events, and boot times in fleet telemetry.

**Example**: Minimal fleet-ready health reporter using systemd properties

```bash
#!/bin/bash
# /usr/local/bin/report-health.sh
for unit in rt-controller ros2-bringup robot-perception; do
  state=$(systemctl show "$unit" -p ActiveState --value)
  restarts=$(systemctl show "$unit" -p NRestarts --value)
  echo "${unit} state=${state} restarts=${restarts}"
done
systemctl --failed --no-legend | sed 's/^/FAILED: /'
```

**Conclusion**

systemd turns a robot's collection of processes into a managed system with explicit dependencies, deterministic startup, supervised restarts, resource isolation, security sandboxing, and unified logging. Robotics engineers benefit most by expressing hardware, network, and software ordering precisely, using notify and watchdog protocols for meaningful health signals, assigning real-time and cgroup resources per unit, hardening services with least privilege, and packaging and testing unit files as part of the release. Directive availability and defaults vary by systemd version, distribution, kernel configuration, and cgroup version, so validate unit behavior on the target platform through boot, fault-injection, and long-duration testing.

---

**Related Topics**

- Linux boot process, initramfs, and bootloaders
- Real-time Linux (PREEMPT_RT), CPU isolation, and latency measurement
- Control groups (cgroups v2) and container resource management
- Device files, udev rules, and hotplug-driven service activation
- Linux security modules and sandboxing (AppArmor, SELinux, seccomp)
- ROS 2 launch systems, lifecycle nodes, and supervision patterns
- OTA update frameworks and boot-time rollback (RAUC, SWUpdate, Mender)
- Logging, metrics, and observability pipelines for robot fleets
- Podman Quadlet and container orchestration for edge robotics
- Hardware watchdogs and functional safety architecture