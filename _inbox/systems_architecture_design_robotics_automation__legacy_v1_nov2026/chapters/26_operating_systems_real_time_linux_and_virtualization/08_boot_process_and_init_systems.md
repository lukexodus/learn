## Boot Process and Init Systems


### Overview

The boot process is the sequence of stages that takes a machine from power-on to a running application. Each stage initializes just enough hardware to load and hand control to the next, larger stage. The final handoff goes to the init system, the first user-space process, which has PID 1. It brings up services, supervises them, and shuts the system down.

For robotics and automation, boot design determines three properties:

- **Time-to-operational:** how long before the robot can accept commands.
- **Determinism:** whether real-time tasks start with correct scheduling, CPU isolation, and memory locking.
- **Fail-safe behavior:** whether actuators remain in a safe state during boot, during crashes, and when the control software hangs.

**Key Points**

- A boot chain is a series of stages, each loading the next: firmware or boot ROM, bootloader, kernel, optional initramfs, then init (PID 1).
- Early stages run from on-chip SRAM or flash before DRAM is initialized, so they are small and tightly constrained.
- The kernel receives hardware description (a Device Tree on most ARM/RISC-V systems, ACPI on most x86 systems) and a command line from the bootloader.
- PID 1 is special: it adopts orphaned processes, the kernel panics if it exits, and signals without installed handlers are not delivered to it from within its PID namespace.
- Init systems range from a 100-line custom program or BusyBox `init` to full systemd with dependency graphs, supervision, watchdogs, and cgroup resource control.
- Real-time robot services depend on kernel command-line tuning (CPU isolation, IRQ affinity) and service-level settings (SCHED_FIFO, CPU affinity, memory locking).
- Version-dependent behavior is flagged throughout. Verify directives and kernel parameters against the documentation for the specific systemd, kernel, and bootloader versions in use.

### Boot Chain Architecture

```mermaid
flowchart TD
    subgraph X86["x86 / UEFI path"]
        A1["Power-on, CPU reset vector"] --> A2["UEFI firmware: PEI, DXE"]
        A2 --> A3["Boot manager reads NVRAM boot entries"]
        A3 --> A4["Load EFI app from ESP: GRUB, systemd-boot, or kernel EFI stub"]
    end
    subgraph ARM["Embedded ARM path"]
        B1["Power-on, Boot ROM in SoC"] --> B2["SPL/TPL loaded to on-chip SRAM, DRAM init"]
        B2 --> B3["Secure monitor: TF-A BL31, optional OP-TEE"]
        B3 --> B4["U-Boot proper loads kernel Image, DTB, initramfs"]
    end
    A4 --> K["Kernel entry: decompress, start_kernel, initcalls"]
    B4 --> K
    K --> R["Mount root filesystem, optionally via initramfs"]
    R --> I["Execute init as PID 1"]
    I --> S["Services: networking, buses, middleware"]
    S --> APP["Robot application running"]
```

#### Illustrative Stage Timeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 270" width="760" height="270" role="img" font-family="sans-serif" font-size="13">
<title>Boot Stage Timeline (svg_diagram)</title>
<rect width="760" height="270" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111827">Boot Stage Timeline (svg_diagram)</text>
<rect x="40" y="90" width="80" height="70" fill="#fde68a" stroke="#374151" />
<text x="80" y="130" text-anchor="middle" fill="#111827">ROM/SPL</text>
<rect x="120" y="90" width="50" height="70" fill="#fecaca" stroke="#374151" />
<text x="145" y="130" text-anchor="middle" fill="#111827">TF-A</text>
<rect x="170" y="90" width="130" height="70" fill="#fed7aa" stroke="#374151" />
<text x="235" y="130" text-anchor="middle" fill="#111827">U-Boot</text>
<rect x="300" y="90" width="170" height="70" fill="#bfdbfe" stroke="#374151" />
<text x="385" y="130" text-anchor="middle" fill="#111827">Kernel</text>
<rect x="470" y="90" width="60" height="70" fill="#c7d2fe" stroke="#374151" />
<text x="500" y="130" text-anchor="middle" fill="#111827">initrd</text>
<rect x="530" y="90" width="190" height="70" fill="#bbf7d0" stroke="#374151" />
<text x="625" y="130" text-anchor="middle" fill="#111827">Init + services</text>
<line x1="40" y1="185" x2="300" y2="185" stroke="#374151" stroke-width="2" />
<text x="170" y="205" text-anchor="middle" fill="#111827">Firmware domain</text>
<line x1="300" y1="185" x2="470" y2="185" stroke="#374151" stroke-width="2" />
<text x="385" y="205" text-anchor="middle" fill="#111827">Kernel domain</text>
<line x1="470" y1="185" x2="720" y2="185" stroke="#374151" stroke-width="2" />
<text x="595" y="205" text-anchor="middle" fill="#111827">User-space domain</text>
<text x="40" y="75" fill="#111827">power-on</text>
<text x="720" y="75" text-anchor="end" fill="#111827">application ready</text>
<text x="380" y="250" text-anchor="middle" font-size="11" fill="#374151">Illustrative proportions only; actual durations vary widely by SoC, storage, and configuration.</text>
</svg>

### Stage 1: Firmware and Boot ROM

#### x86: BIOS and UEFI

| Aspect | Legacy BIOS | UEFI |
| --- | --- | --- |
| Boot medium discovery | Reads first sector (MBR, 512 bytes) of boot disk | Reads boot entries from NVRAM variables (`BootOrder`, `Boot####`) |
| First-stage code | 446-byte bootstrap in the MBR, then a chained second stage | A PE/COFF `.efi` application on the EFI System Partition (ESP) |
| Partition scheme | MBR | GPT (MBR supported for compatibility) |
| Filesystem access | None (raw sectors) | FAT on ESP, with drivers for others |
| Security | None built in | Secure Boot (signature verification of loaded images) |
| Fallback path | n/a | `\EFI\BOOT\BOOTX64.EFI` on removable media or the ESP |

The Linux kernel can be built with `CONFIG_EFI_STUB`, so UEFI firmware can load it directly as an EFI application with no separate bootloader. A Unified Kernel Image (UKI) bundles the kernel, initramfs, and command line into one signed EFI binary.

#### ARM and RISC-V: Boot ROM Chain

Most embedded SoCs begin with immutable Boot ROM code. The Boot ROM reads boot-mode pins or fuses, locates the next stage on a boot medium (SD, eMMC, SPI NOR, USB, UART), and loads it into on-chip SRAM, because DRAM is not yet usable.

A typical ARMv8 chain looks like this:

1. **Boot ROM:** immutable, selects the boot device and optionally verifies the next stage's signature.
2. **TPL/SPL (Secondary Program Loader):** small, fits in SRAM, initializes DRAM and the clock tree, then loads the next stage.
3. **Arm Trusted Firmware-A (TF-A):** installs the secure monitor (BL31) that serves PSCI power-management calls and SMC calls. It may start a trusted OS such as OP-TEE.
4. **U-Boot proper (BL33 in TF-A terms):** the full-featured bootloader that loads the kernel.

Stage names and responsibilities differ by vendor and SoC. Raspberry Pi parts, for example, use a vendor-specific firmware and EEPROM bootloader flow rather than SPL/U-Boot by default.

### Stage 2: Bootloader

The bootloader's responsibilities are to initialize remaining hardware, locate the kernel image, load it into memory along with the hardware description and optional initramfs, set the kernel command line, and jump to the kernel with the register or ABI conventions the kernel expects.

| Bootloader | Typical platform | Characteristics |
| --- | --- | --- |
| U-Boot | ARM, RISC-V, PowerPC embedded | Scriptable shell, environment variables, network boot (TFTP/NFS), FIT image verification |
| GRUB 2 | x86 servers, desktops, some ARM64 | Config file with menu entries, filesystem drivers, modular |
| systemd-boot | UEFI systems | Minimal, uses Boot Loader Specification entries |
| Barebox | Embedded | Similar niche to U-Boot, POSIX-like shell |

**Example: U-Boot boot script (ARM64)**



```
# boot.cmd, compiled with: mkimage -A arm64 -T script -C none -d boot.cmd boot.scr
setenv bootargs console=ttyS0,115200 root=/dev/mmcblk0p2 rootwait rw
load mmc 0:1 ${kernel_addr_r} Image
load mmc 0:1 ${fdt_addr_r} board.dtb
booti ${kernel_addr_r} - ${fdt_addr_r}
```

- `kernel_addr_r` and `fdt_addr_r` are U-Boot environment variables whose values are board-specific.
- `booti` boots an ARM64 `Image`. A 32-bit ARM `zImage` uses `bootz`, and legacy `uImage` or FIT images use `bootm`.
- The second argument to `booti` is the initramfs address. A `-` means none.
- Under the ARM64 boot protocol the bootloader passes the physical address of the device tree blob in register `x0`. Under the 32-bit ARM protocol it uses `r0 = 0`, `r1` = machine type (ignored with a DTB), and `r2` = DTB address.

**Example: GRUB menu entry with real-time tuning**



```
menuentry "Robot Linux (PREEMPT_RT)" {
    linux  /vmlinuz-rt root=UUID=<root-uuid> ro quiet isolcpus=2,3 nohz_full=2,3 rcu_nocbs=2,3
    initrd /initrd-rt.img
}
```

### Device Tree and Hardware Description

A **Device Tree** is a data structure describing a board's non-discoverable hardware: CPUs, memory, buses, peripherals, interrupt wiring, and clocks. The bootloader hands a compiled binary form (`.dtb`, built from `.dts` source with `dtc`) to the kernel. The kernel uses it to instantiate and bind drivers. On x86, ACPI tables play the equivalent role.

```dts
/ {
    model = "Example Robot Controller";
    chosen {
        bootargs = "console=ttyS0,115200 root=/dev/mmcblk0p2 rootwait";
        stdout-path = "serial0:115200n8";
    };
    can0: can@40010000 {
        compatible = "vendor,example-can";
        reg = <0x40010000 0x1000>;
        interrupts = <0 45 4>;
        status = "okay";
    };
};
```

A bootloader can edit the tree in memory before handoff. U-Boot, for instance, injects memory size and MAC addresses and applies device tree overlays for optional hardware such as a daughter board.

### Stage 3: Kernel Initialization

After handoff, the kernel's architecture-specific entry code sets up the MMU and exception vectors, then calls `start_kernel()`. The kernel then:

1. Parses the command line and device tree.
2. Initializes memory management, the scheduler, and interrupts.
3. Starts timers and the console.
4. Calls `rest_init()`, which spawns `kernel_init` (becoming PID 1) and `kthreadd` (PID 2, the parent of kernel threads).
5. Runs **initcalls** in ordered levels, which register drivers and subsystems.
6. Mounts the root filesystem and executes the init program.

Initcall levels run in this order: `pure`, `core`, `postcore`, `arch`, `subsys`, `fs`, `device`, `late`. Drivers built into the kernel typically register at `device` level (`module_init` maps to `device_initcall`).

**Init program lookup.** `kernel_init` tries the ramdisk's `/init` first. If there is none, it tries the program named by the `init=` parameter, then falls back through `/sbin/init`, `/etc/init`, `/bin/init`, and `/bin/sh`. If none can be executed, the kernel panics with "No working init found". This behavior is kernel-version dependent in detail but stable in outline.

#### Commonly Used Kernel Command-Line Parameters

| Parameter | Purpose |
| --- | --- |
| `root=` | Root device (`/dev/mmcblk0p2`, `UUID=...`, `PARTUUID=...`) |
| `rootfstype=`, `rootwait`, `ro`/`rw` | Filesystem type, wait for slow devices, mount mode |
| `init=` | Override the init program (`init=/bin/sh` for rescue) |
| `console=` | Console device and baud (`console=ttyS0,115200`) |
| `quiet`, `loglevel=` | Reduce kernel console output (faster boot) |
| `initcall_debug` | Log duration of each initcall for boot profiling |
| `isolcpus=`, `nohz_full=`, `rcu_nocbs=` | CPU isolation and tick/RCU offload for real-time cores |
| `irqaffinity=` | Default IRQ CPU mask |
| `threadirqs` | Force threaded interrupt handlers (the default behavior on PREEMPT_RT kernels) |
| `systemd.unit=`, `systemd.log_level=` | Select the boot target or debug level for systemd |

The exact syntax and available flags of `isolcpus=` (for example `domain`, `managed_irq`, `nohz` modifiers) differ across kernel versions. Verify against the kernel's `kernel-parameters.txt` for the running version.

### Stage 4: initramfs

An **initramfs** is a compressed `cpio` archive embedded in or loaded alongside the kernel. The kernel unpacks it into a RAM-backed root filesystem (`rootfs`) and executes `/init` from it. Its purpose is to perform work that must happen before the real root filesystem can be mounted:

- Load kernel modules for storage controllers or filesystems that are not built in.
- Unlock encrypted volumes (LUKS) or assemble RAID/LVM.
- Perform network root (NFS) setup.
- Run integrity checks (for example dm-verity setup).
- Choose between A/B root partitions.

Once the real root is mounted, the initramfs `/init` calls `switch_root`, which moves the mount, deletes the initramfs contents to free RAM, and `exec`s the real `/sbin/init`.

**Example: minimal initramfs `/init` script (BusyBox)**

```sh
#!/bin/busybox sh
/bin/busybox mount -t proc     proc     /proc
/bin/busybox mount -t sysfs    sysfs    /sys
/bin/busybox mount -t devtmpfs devtmpfs /dev

# Wait for the root device to appear (simplified)
for i in 1 2 3 4 5 6 7 8 9 10; do
    [ -b /dev/mmcblk0p2 ] && break
    /bin/busybox sleep 0.5
done

/bin/busybox mkdir -p /newroot
/bin/busybox mount -o ro /dev/mmcblk0p2 /newroot || exec /bin/busybox sh

/bin/busybox umount /proc /sys /dev
exec /bin/busybox switch_root /newroot /sbin/init
```

Many embedded designs skip the initramfs entirely by building the necessary drivers into the kernel and passing `root=` directly. Others use a full initramfs as the root filesystem (a RAM-resident system) for simplicity and fast boot.

### Stage 5: PID 1 Responsibilities

The init process is more than "the first program". Its kernel-defined and conventional duties are:

1. **Reap orphans.** When a process's parent dies, the kernel reparents the process to PID 1 (or to a subreaper). PID 1 must call `wait()` on terminated children or they remain zombies.
2. **Never exit.** If PID 1 exits, the kernel panics ("Attempted to kill init").
3. **Signal semantics.** Within its PID namespace, PID 1 receives only signals for which it has installed a handler, and `SIGKILL`/`SIGSTOP` sent from inside the namespace do not terminate it. A naive application running as PID 1 (common in containers) may therefore ignore `SIGTERM`.
4. **Mount pseudo-filesystems** (`/proc`, `/sys`, `/dev`, `/run`) if the initramfs did not.
5. **Start and supervise services**, and restart them according to policy.
6. **Orchestrate shutdown:** signal services, kill stragglers, sync, unmount, and call `reboot(2)`.

**Example: minimal custom init in C (single supervised application)**

```c
#define _GNU_SOURCE
#include <errno.h>
#include <signal.h>
#include <stdio.h>
#include <stdlib.h>
#include <sys/mount.h>
#include <sys/reboot.h>
#include <sys/stat.h>
#include <sys/wait.h>
#include <unistd.h>

static volatile sig_atomic_t g_shutdown = 0;

static void on_signal(int sig) { (void)sig; g_shutdown = 1; }

static void mount_fs(const char *src, const char *tgt, const char *type)
{
    mkdir(tgt, 0755);
    if (mount(src, tgt, type, 0, NULL) != 0 && errno != EBUSY) {
        perror(tgt);
    }
}

static pid_t spawn(const char *path)
{
    pid_t pid = fork();
    if (pid == 0) {
        setsid();
        execl(path, path, (char *)NULL);
        _exit(127);
    }
    return pid;
}

int main(void)
{
    mount_fs("proc",     "/proc", "proc");
    mount_fs("sysfs",    "/sys",  "sysfs");
    mount_fs("devtmpfs", "/dev",  "devtmpfs");
    mount_fs("tmpfs",    "/run",  "tmpfs");

    struct sigaction sa = {0};
    sa.sa_handler = on_signal;          /* no SA_RESTART: waitpid returns EINTR */
    sigaction(SIGTERM, &sa, NULL);
    sigaction(SIGINT,  &sa, NULL);

    pid_t app = spawn("/opt/robot/bin/motion_controller");

    while (!g_shutdown) {
        int status;
        pid_t p = waitpid(-1, &status, 0);   /* reaps the app AND any orphans */
        if (p == app && !g_shutdown) {
            sleep(1);                        /* crude restart back-off */
            app = spawn("/opt/robot/bin/motion_controller");
        }
    }

    kill(-1, SIGTERM);                       /* all processes except init */
    sleep(2);
    kill(-1, SIGKILL);
    sync();
    reboot(RB_POWER_OFF);
    return 0;
}
```

Build as a static binary (`-static`) so it has no dependency on shared libraries before the root filesystem is fully ready. This sketch omits filesystem unmounting, error handling for `fork` failure, restart-rate limiting, and device-node setup. A production design should add them or adopt an established init.

### Init System Landscape

| Init system | Model | Dependency handling | Supervision | Footprint | Typical use |
| --- | --- | --- | --- | --- | --- |
| SysV init | Sequential scripts by runlevel | Numeric ordering (`S##`/`K##`) | Only via `respawn` in `inittab` | Small | Legacy distributions |
| BusyBox init | `inittab` actions | Order of lines | `respawn` | Very small | Minimal embedded Linux |
| OpenRC | Scripted, dependency-based | `depend()` function | Optional (`supervise-daemon`) | Small to medium | Gentoo, Alpine |
| runit / s6 | Per-service supervision directories | Manual or helper tooling | Strong, per-service | Small | Minimal systems, containers |
| systemd | Declarative units, parallel | Rich dependency and ordering graph | Built in, with watchdog | Medium to large | General-purpose and many embedded builds |

Footprint and speed comparisons are workload- and configuration-dependent. Measure on the target rather than assuming.

#### SysV Init and Runlevels

SysV init reads `/etc/inittab`, where each line has the form `id:runlevels:action:process`. Runlevels classically are 0 (halt), 1 (single-user), 2 to 5 (multi-user variants), and 6 (reboot). Scripts in `/etc/rcN.d/` are named `S##name` (start) or `K##name` (kill) and run in numeric order. Execution is sequential unless scripts background themselves, which limits both speed and correctness.

#### BusyBox init

BusyBox `init` is the usual choice for minimal embedded images. Its `inittab` format is `<id>::<action>:<process>`, with actions such as `sysinit`, `wait`, `once`, `respawn`, `askfirst`, `shutdown`, `restart`, and `ctrlaltdel`.

**Example: `/etc/inittab` for a robot controller**



```
::sysinit:/bin/mount -t proc proc /proc
::sysinit:/bin/mount -t sysfs sysfs /sys
::sysinit:/etc/init.d/rcS
ttyS0::respawn:/sbin/getty -L ttyS0 115200 vt100
::respawn:/opt/robot/bin/motion_controller
::ctrlaltdel:/sbin/reboot
::shutdown:/opt/robot/bin/motors_disable
::shutdown:/bin/umount -a -r
```

`respawn` restarts the process whenever it exits, with no back-off, health checks, or dependency awareness. A crash loop will spin at full speed unless the process itself delays.

### systemd

systemd is a service manager and init system built around **units**, declarative configuration files that describe resources it manages.

#### Unit Types

| Type | Purpose |
| --- | --- |
| `.service` | A process or daemon, with start/stop/restart policy |
| `.socket` | A listening socket that can trigger service activation |
| `.target` | A named synchronization point grouping other units (like a runlevel) |
| `.timer` | Time-based activation of another unit (like cron) |
| `.mount` / `.automount` | Filesystem mount points |
| `.path` | Activation on filesystem changes |
| `.device` | Kernel devices exposed through udev |
| `.slice` / `.scope` | Cgroup resource-control hierarchy nodes |

#### Dependencies vs Ordering

systemd separates two concepts, and confusing them is a classic bug:

- **Requirement dependencies** (`Wants=`, `Requires=`, `BindsTo=`, `Conflicts=`) decide *whether* another unit is started or stopped together with this one.
- **Ordering dependencies** (`After=`, `Before=`) decide *in what order* units start, but only if both are in the same transaction.

`Requires=B` without `After=B` starts A and B in parallel. For "A needs B running first", use both. `Wants=` is the weak form (a failure of B does not fail A) and is preferred for most relationships.

```mermaid
flowchart LR
    A["sysinit.target"] --> B["basic.target"]
    B --> C["network.target"]
    B --> D["multi-user.target"]
    C --> D
    D --> E["robot-controller.service"]
    D --> F["graphical.target (optional)"]
    G["local-fs.target"] --> A
```

Boot proceeds toward the target named by `default.target`, a symlink typically pointing at `multi-user.target` (text mode) or `graphical.target`. A robot with no display normally uses `multi-user.target`.

#### Service Types

| `Type=` | Behavior |
| --- | --- |
| `simple` | Considered started immediately after fork |
| `exec` | Considered started after `execve()` succeeds |
| `forking` | Considered started when the parent exits (legacy daemons) |
| `oneshot` | Runs to completion, then considered done (setup tasks) |
| `notify` | Started once the service sends `READY=1` via `sd_notify` |
| `dbus` | Started when it acquires a D-Bus name |

`Type=notify` is preferred for robot services because it lets dependents wait for real readiness (for example, after hardware calibration) rather than for process creation.

#### Example: CAN Bus Setup Unit

```ini
# /etc/systemd/system/can0-setup.service
[Unit]
Description=Configure can0 at 1 Mbit/s
BindsTo=sys-subsystem-net-devices-can0.device
After=sys-subsystem-net-devices-can0.device

[Service]
Type=oneshot
RemainAfterExit=yes
# Absolute paths are required; the location of "ip" varies by distribution
ExecStart=/usr/sbin/ip link set can0 type can bitrate 1000000
ExecStart=/usr/sbin/ip link set can0 up
ExecStop=/usr/sbin/ip link set can0 down

[Install]
WantedBy=multi-user.target
```

systemd-networkd can also configure CAN interfaces through a `[CAN]` section in `.network` files, but support depends on the systemd version.

#### Example: Real-Time Robot Controller Service

```ini
# /etc/systemd/system/robot-controller.service
[Unit]
Description=Robot motion controller (real-time)
Requires=can0-setup.service
After=can0-setup.service
OnFailure=robot-safe-state.service
StartLimitIntervalSec=60
StartLimitBurst=3

[Service]
Type=notify
NotifyAccess=main
ExecStart=/opt/robot/bin/motion_controller --config /etc/robot/controller.yaml
ExecStopPost=/opt/robot/bin/motors_disable
Restart=on-failure
RestartSec=500ms
TimeoutStartSec=30s
TimeoutStopSec=5s
WatchdogSec=2s

# Real-time scheduling and resources
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=80
CPUAffinity=2 3
LimitRTPRIO=95
LimitMEMLOCK=infinity
Nice=-10

# Privilege reduction
User=robot
Group=robot
SupplementaryGroups=dialout
AmbientCapabilities=CAP_SYS_NICE CAP_IPC_LOCK
NoNewPrivileges=yes
ProtectSystem=strict
ProtectHome=yes
ReadWritePaths=/var/lib/robot

[Install]
WantedBy=multi-user.target
```

```ini
# /etc/systemd/system/robot-safe-state.service
[Unit]
Description=Drive actuators to a safe state

[Service]
Type=oneshot
ExecStart=/opt/robot/bin/motors_disable
```

**Key Points**

- `OnFailure=` triggers the safe-state unit when the controller enters a failed state, including after exceeding the start limit.
- `WatchdogSec=2s` means systemd treats the service as failed if it does not send `WATCHDOG=1` within 2 seconds. The service should notify at roughly half that interval.
- `ExecStopPost=` runs after the main process stops for any reason (crash, stop, watchdog kill), so it is a reasonable place to disable actuators.
- Scheduling and affinity directives are applied by systemd when launching the process. The `AmbientCapabilities` lines matter if the application changes its own priority or locks memory at runtime. Exact privilege-dropping order and capability needs may vary by systemd version.
- A SCHED_FIFO task at high priority that never blocks can starve other work on its CPU, including kernel threads. Isolate cores and keep the loop bounded.

**Example: sd_notify integration (C)**

```c
#include <systemd/sd-daemon.h>   /* link with -lsystemd */
#include <stdint.h>

static void controller_main(void)
{
    uint64_t wd_usec = 0;
    int wd_enabled = sd_watchdog_enabled(0, &wd_usec);   /* >0 if enabled */

    hardware_init();
    calibrate_axes();
    sd_notify(0, "READY=1");                             /* dependents may start */

    for (;;) {
        control_cycle();                                 /* real-time work */
        if (health_checks_pass()) {
            sd_notify(0, "WATCHDOG=1");                  /* only when healthy */
        }
        wait_for_next_period();
    }
}
```

Sending `WATCHDOG=1` only after health checks pass makes the watchdog reflect control-loop health. A separate heartbeat thread would mask a stuck control loop.

#### Hardware Watchdog Integration

systemd can pet a hardware watchdog (`/dev/watchdog`) itself. Setting `RuntimeWatchdogSec=` in `/etc/systemd/system.conf` makes PID 1 periodically ping the device. If PID 1 or the whole system hangs, the hardware resets the board. `ShutdownWatchdogSec=` (named `RebootWatchdogSec=` in older releases) arms the watchdog during reboot so a hung shutdown also resets. This gives a layered design:

1. A per-service `WatchdogSec=` detects application hangs and restarts the service.
2. The hardware watchdog, serviced by systemd, detects system-wide hangs and resets the board.

#### Resource Control with cgroups

systemd places every service in a **control group (cgroup)**, a kernel mechanism for grouping processes and applying CPU, memory, and I/O limits. Relevant unit directives:

| Directive | Effect |
| --- | --- |
| `CPUWeight=`, `CPUQuota=` | Relative CPU share, or hard cap |
| `AllowedCPUs=` | Restrict the service to a CPU set (cpuset controller; requires a reasonably recent systemd and cgroup v2) |
| `MemoryMax=`, `MemoryHigh=` | Hard and soft memory limits |
| `IOWeight=` | Relative block I/O share |
| `Slice=` | Place the service in a named slice for group-level limits |

Real-time scheduling interacts with the cgroup CPU controller. With cgroup v2, enabling the `cpu` controller for a subtree containing real-time tasks can be restricted depending on kernel configuration (notably `CONFIG_RT_GROUP_SCHED`). Test on the exact kernel and systemd version, because behavior varies.

#### Everyday Commands

```bash
systemctl status robot-controller.service
systemctl enable --now robot-controller.service
systemctl edit robot-controller.service        # creates a drop-in override
systemctl list-dependencies multi-user.target
systemctl get-default ; systemctl set-default multi-user.target
journalctl -b -u robot-controller.service      # this boot's logs for one unit
journalctl -b -1 -p err                        # errors from the previous boot
systemd-analyze verify /etc/systemd/system/robot-controller.service
```

Drop-ins live in `/etc/systemd/system/<unit>.d/*.conf` and override or extend a vendor unit without editing it. The journal persists across boots only if `/var/log/journal` exists or `Storage=persistent` is configured.

#### Timers as a Cron Replacement

```ini
# /etc/systemd/system/robot-selfcheck.timer
[Unit]
Description=Periodic self-check

[Timer]
OnBootSec=2min
OnUnitActiveSec=15min
Persistent=true

[Install]
WantedBy=timers.target
```

This activates `robot-selfcheck.service` 2 minutes after boot and every 15 minutes after its previous activation.

### Real-Time Boot Configuration

A **PREEMPT_RT** kernel (the real-time preemption patch set, now merged into mainline Linux in recent releases) makes most of the kernel preemptible and converts interrupt handlers to threads, bounding scheduling latency. Getting good real-time behavior at boot is a joint effort across layers.

| Layer | Setting | Purpose |
| --- | --- | --- |
| Kernel build | `CONFIG_PREEMPT_RT` | Fully preemptible kernel |
| Command line | `isolcpus=`, `nohz_full=`, `rcu_nocbs=` | Keep housekeeping work, timer ticks, and RCU callbacks off the real-time CPUs |
| Command line | `irqaffinity=` | Steer default IRQs to housekeeping CPUs |
| Firmware | Disable deep C-states, SMT, frequency scaling | Reduce wake-up and jitter sources (platform-specific) |
| systemd | `CPUAffinity=`, `CPUSchedulingPolicy=fifo` | Place and prioritize the real-time service |
| systemd | `LimitMEMLOCK=infinity` | Allow `mlockall()` to prevent page faults in the control loop |
| Post-boot | IRQ affinity set via `/proc/irq/N/smp_affinity` | Pin device interrupts away from isolated cores |

The kernel throttles real-time tasks by default so a runaway FIFO task cannot lock up the machine. The relevant controls are `/proc/sys/kernel/sched_rt_period_us` and `/proc/sys/kernel/sched_rt_runtime_us`. Setting the runtime to `-1` disables throttling, which improves determinism but removes that safety net.

**Example: boot-time IRQ steering service**

```ini
# /etc/systemd/system/irq-affinity.service
[Unit]
Description=Pin device IRQs to housekeeping CPUs
After=sysinit.target
Before=robot-controller.service

[Service]
Type=oneshot
RemainAfterExit=yes
ExecStart=/opt/robot/bin/set_irq_affinity.sh 0-1

[Install]
WantedBy=multi-user.target
```

Some IRQs are "managed" by the kernel and cannot be re-pinned from user space. Behavior depends on the driver and kernel version.

### Boot Time Analysis and Optimization

Total boot latency decomposes as:

$$T_{boot} = T_{rom} + T_{spl} + T_{bootloader} + T_{kernel} + T_{initramfs} + T_{userspace}$$

User-space time is not a plain sum of service times. With parallel startup it is governed by the longest dependency chain (the critical path):

$$T_{userspace} \approx \max_{p \in \text{paths}} \sum_{u \in p} t_u$$

Reducing work off the critical path does not shorten boot. Shortening or removing links on the critical path does.

#### Measurement Tools

```bash
systemd-analyze time                    # firmware, loader, kernel, userspace split
systemd-analyze blame                   # per-unit startup durations
systemd-analyze critical-chain          # the longest dependency chain
systemd-analyze plot > boot.svg         # visual timeline

dmesg --time-format=reltime | less      # kernel timestamps
# add "initcall_debug" to the kernel command line, then:
dmesg | grep initcall | sort -t= -k2 -n | tail
```

`blame` reports how long each unit took to activate, not how much it contributed to total boot time. Always cross-check with `critical-chain`.

#### Optimization Strategies

| Area | Technique |
| --- | --- |
| Bootloader | Reduce or remove boot delay; skip the interactive menu; use U-Boot Falcon mode to boot the kernel directly from SPL (platform-dependent) |
| Kernel | Build in only needed drivers; compile critical drivers statically; use `quiet`; choose a fast decompressor (LZ4/ZSTD) or an uncompressed image |
| Storage | Use faster flash or tune read-ahead; consider a read-only SquashFS root with an overlay |
| Initramfs | Remove unnecessary modules and tools, or eliminate it |
| Userspace | Remove unneeded services; convert polling startup to socket or device activation; use `Type=notify` instead of sleeps and retries |
| Application | Defer non-essential initialization until after the control loop is running |

Gains are workload-specific. Treat published boot-time figures as anecdotal until reproduced on the actual hardware.

### Secure, Verified, and Resilient Boot

#### Chain of Trust

A **chain of trust** means each stage cryptographically verifies the next before executing it, anchored in an immutable root of trust (Boot ROM and fused public-key hash).

| Mechanism | What it protects |
| --- | --- |
| Boot ROM signature check | Authenticity of SPL or the first-stage loader |
| UEFI Secure Boot | Signed EFI binaries (bootloader, kernel via shim or direct signing) |
| U-Boot verified boot (FIT) | Signed kernel, DTB, and ramdisk inside a FIT image |
| dm-verity | Block-level integrity of a read-only root filesystem |
| Measured boot with a TPM | Records hashes of each stage into PCRs for attestation or sealing keys |

A signed kernel is not sufficient on its own if the root filesystem is writable and unverified, because an attacker can alter user space. Pair kernel verification with dm-verity or an equivalent.

#### Resilient Updates: A/B Layouts and Boot Counting

A robot in the field must survive a failed firmware update. A/B (dual-bank) designs keep two root filesystem slots and only commit to the new one after it proves healthy.

1. The updater writes the inactive slot and flags it "try once".
2. The bootloader boots it and increments a boot counter (U-Boot's bootcount feature with `bootlimit` and `altbootcmd` is one implementation).
3. The robot application confirms health, and a user-space step marks the slot good and resets the counter.
4. If the counter exceeds the limit before confirmation, the bootloader falls back to the previous slot.

Frameworks such as RAUC, SWUpdate, and Mender implement variants of this pattern. Exact integration steps differ per framework.

### Boot in Virtualized and Containerized Environments

**Virtual machines.** A hypervisor presents virtual firmware (for example OVMF for UEFI) or boots a kernel directly, bypassing firmware. QEMU supports direct kernel boot with `-kernel`, `-initrd`, and `-append`, which is convenient for testing a robot image without a bootloader:

```bash
qemu-system-aarch64 -M virt -cpu cortex-a72 -m 1G -nographic \
  -kernel Image -initrd rootfs.cpio.gz \
  -append "console=ttyAMA0 rdinit=/init"
```

`rdinit=` selects the initramfs init program (as opposed to `init=`, which applies after the real root is mounted). Type-1 hypervisors such as Xen boot first and then launch a privileged control domain. Static-partitioning hypervisors such as Jailhouse run beneath or beside Linux to carve out dedicated real-time cells. The exact start order depends on the hypervisor.

**Real-time VMs.** For deterministic guests, pin virtual CPUs to isolated physical cores on the host, and apply the same isolation parameters to the host kernel's command line.

**Containers.** A container does not boot a kernel. Its entrypoint runs as PID 1 inside a PID namespace, so it inherits the PID 1 duties of zombie reaping and signal handling. Use a minimal init such as `tini` (the engine's `--init` option in Docker) or a supervisor when the entrypoint spawns child processes.

### Debugging Boot Failures

| Technique | Use |
| --- | --- |
| Serial console (`console=ttyS0,115200`) | The primary tool on embedded boards; capture from the first bootloader output |
| `earlycon` / `earlyprintk` | Kernel messages before the normal console driver loads (parameter availability varies by architecture) |
| `init=/bin/sh` | Bypass the init system to inspect the filesystem |
| `systemd.unit=rescue.target` or `emergency.target` | Boot into a minimal systemd environment |
| `rd.break` (dracut-based initramfs) | Drop to a shell inside the initramfs |
| `systemd.log_level=debug systemd.log_target=console` | Verbose service-manager output |
| `journalctl -b -1` | Review the previous failed boot (requires persistent journal) |
| `systemctl --failed`, `systemctl list-jobs` | Find failed or stuck units and pending jobs |

A boot that stalls with "A start job is running for ..." typically indicates a missing device, an unsatisfied dependency, or a mount that is waiting for hardware. Check `fstab` entries and add `nofail` or `x-systemd.device-timeout=` for non-essential mounts.

### Common Pitfalls

| Symptom | Likely cause |
| --- | --- |
| Kernel panic: "VFS: Unable to mount root fs" | Wrong `root=`, missing storage driver (not built in and no initramfs), or missing `rootwait` for slow media |
| Kernel panic: "No working init found" | Missing `/sbin/init`, wrong `init=`, or an architecture/ABI-mismatched binary |
| Kernel panic: "Attempted to kill init" | PID 1 exited or crashed |
| Service starts before its hardware is ready | Ordering used without a device dependency, or `Type=simple` where `Type=notify` is needed |
| `Requires=` has no effect on order | `After=` omitted, so units start in parallel |
| Application ignores `SIGTERM` in a container | Running as PID 1 without a signal handler |
| Zombie processes accumulate | PID 1 does not call `wait()` |
| Real-time service shows high jitter | Not on an isolated CPU, IRQs not steered away, memory not locked, or CPU frequency scaling active |
| System hangs at boot with a watchdog enabled | Watchdog timeout shorter than boot or startup phase, or no early servicing |
| Crash loop saturates CPU | `respawn` or `Restart=always` with no back-off or start limit |
| Motors twitch during boot | GPIOs floating before drivers configure them; use hardware pull resistors on actuator enables |
| Time-dependent logic misbehaves after boot | Clock not yet synchronized (no RTC); order the service after a time-sync target |

**Conclusion**

Booting is a staged handoff in which each layer prepares the environment for the next: Boot ROM and SPL bring up memory, the bootloader loads the kernel and hardware description, the kernel initializes subsystems and mounts the root filesystem, and PID 1 turns a bare kernel into a running system. For a robot, the design choices at each layer have direct operational consequences. Verified boot and A/B updates protect against bad firmware, systemd (or a purpose-built init) provides supervision and watchdogs, kernel command-line and service settings establish real-time isolation, and explicit safe-state handling keeps actuators harmless throughout boot and failure. Measuring boot time and testing failure paths on the actual hardware is what makes the design trustworthy.

**Related Topics**

- U-Boot internals: environment, device tree overlays, FIT images, and Falcon mode
- Arm Trusted Firmware-A and OP-TEE: secure world services and PSCI
- Yocto Project and Buildroot: choosing and configuring the init system for an embedded image
- PREEMPT_RT tuning: latency measurement with `cyclictest`, IRQ threading, and priority inheritance
- cgroup v2 and cpusets for real-time workload isolation
- Udev rules and device hotplug for sensor and fieldbus bring-up
- Linux Security Modules and sandboxing of robot services (seccomp, AppArmor, SELinux)
- Secure boot provisioning, key management, and TPM-based measured boot
- OTA update frameworks: RAUC, SWUpdate, Mender, and OSTree
- Hypervisor-based partitioning for mixed-criticality robots (Xen, Jailhouse, KVM)
- Container orchestration on robots and PID 1 behavior in containers
- Read-only root filesystems, overlayfs, and power-loss resilience