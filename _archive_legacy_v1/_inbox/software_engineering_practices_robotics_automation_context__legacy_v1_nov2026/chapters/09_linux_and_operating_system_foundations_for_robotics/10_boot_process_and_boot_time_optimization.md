## Boot Process and Boot Time Optimization


### Overview

The **boot process** is the sequence of stages that takes a machine from power-on to a running application. On a Linux-based robot it typically passes through the SoC boot ROM, one or more firmware and bootloader stages, the kernel, an optional initramfs, the init system (usually systemd), and finally robot application services. **Boot time optimization** is the discipline of measuring each stage and reducing time-to-ready (and, just as important, making that time predictable) without sacrificing safety, security, or maintainability.

In robotics and automation, boot time matters for several reasons: recovery after a watchdog reset or power glitch must be fast enough to limit downtime, safety and motion controllers often have to be ready within a bounded interval, fleets of robots benefit from quick provisioning and updates, and battery-powered platforms waste energy while booting. Predictability (low variance across boots) is often more valuable than the absolute minimum.

**Key Points**

- Boot is a pipeline of stages: boot ROM, first-stage loader, bootloader, kernel, initramfs, init/systemd, and application services. Each stage can be measured independently.
- Optimize by measuring first: use bootloader timestamps, kernel `initcall_debug`, `systemd-analyze`, and serial console timing rather than guessing.
- Typical large contributors are DRAM training and firmware (x86 UEFI/BIOS), storage initialization, kernel driver probing, initramfs work, network-wait services, and heavyweight application start-up.
- Trade-offs are real: skipping integrity checks, disabling logging, or dropping the initramfs can speed boot but may weaken security, diagnosability, or update safety.
- Hard real-time control should not depend on the full Linux boot; many designs start safety-critical functions on a microcontroller or co-processor that is ready in milliseconds.
- Stage names, tools, achievable times, and defaults vary by SoC, firmware, kernel, and distribution; validate on the target hardware.

---

### The Boot Sequence

```mermaid
flowchart TB
    PWR["Power-on / reset"] --> ROM["SoC boot ROM (mask ROM)"]
    ROM --> SPL["First-stage loader: SPL / TPL / BL1 / FSBL (DRAM init)"]
    SPL --> TFA["Secure firmware: TF-A BL31 / OP-TEE (ARM) or UEFI PEI/DXE (x86)"]
    TFA --> BL["Bootloader: U-Boot / UEFI + GRUB or systemd-boot / vendor loader"]
    BL --> KLOAD["Load kernel + DTB + initramfs; set command line"]
    KLOAD --> KERN["Kernel: decompress, early init, driver initcalls, mount rootfs"]
    KERN --> INITRD["initramfs (optional): load modules, unlock storage, find real root"]
    INITRD --> SYSD["systemd (PID 1): units, targets, mounts"]
    KERN --> SYSD
    SYSD --> SVC["Robot services: drivers, middleware, control, perception"]
    SVC --> READY["Ready state: robot.target reached"]
```

| Stage | What Happens | Typical Time Contributors |
| --- | --- | --- |
| **Boot ROM** | Reads boot-mode straps/fuses, loads the first-stage loader from eMMC, SD, SPI flash, NVMe, USB, or network | Media probing order, secure-boot signature verification |
| **First-stage loader (SPL/TPL/FSBL)** | Initializes clocks, PMIC, and DRAM; loads next stage | DRAM training and calibration |
| **Secure firmware** | Sets up exception levels, PSCI, secure world (ARM); PEI/DXE phases on UEFI | Firmware volume verification, device enumeration, option ROMs |
| **Bootloader** | Reads environment, chooses boot entry, loads kernel/DTB/initramfs, applies overlays | Boot delay, filesystem reads, image decompression and verification |
| **Kernel** | Decompresses, initializes memory, scheduler, drivers, mounts root filesystem | Driver probe, storage discovery, `rootwait`, console output |
| **initramfs** | Loads modules, assembles RAID/LVM/crypt volumes, switches to real root | Decompression, module loading, encryption unlock |
| **systemd** | Mounts filesystems, starts units in parallel, reaches targets | Serialized dependencies, slow units, wait-online services |
| **Application** | Middleware and robot software initialize hardware and calibrate | Sensor warm-up, model loading, DDS discovery, first-time file system caches |

On x86 industrial PCs, firmware is UEFI (or legacy BIOS) and often dominates the pre-kernel time. On ARM/RISC-V SBCs and SoMs, U-Boot with a device tree is common, and vendor-specific loaders exist for Raspberry Pi (VideoCore firmware), NVIDIA Jetson (MB1/MB2, UEFI/CBoot), and others.

---

### Measuring Boot Time

Optimization begins with a timeline. Capture data at every stage, since the sum matters and the biggest contributor is rarely where intuition suggests.

#### Bootloader and Firmware

| Technique | Notes |
| --- | --- |
| **Serial console timestamps** | Log a host-side timestamp per line (`ts`, `conserver`, `picocom` with logging) to correlate boot stages |
| **U-Boot `bootstage`** | Enable `CONFIG_BOOTSTAGE` and `CONFIG_BOOTSTAGE_REPORT`; report with `bootstage report` |
| **UEFI firmware time** | On x86 systemd systems, `systemd-analyze` shows firmware and loader time when the firmware reports it |
| **GPIO toggling** | Toggle a pin at known points and measure with a logic analyzer for pre-console stages |
| **Power-rail probing** | Correlate current draw phases with stages using a scope or power analyzer |

```bash
# U-Boot console
=> bootstage report
=> printenv bootdelay
```

#### Kernel

```bash
# Add to the kernel command line: print time per initcall, and timestamp all printk output
initcall_debug printk.time=1 loglevel=7

# After boot: total and slowest initcalls
dmesg | grep -E 'initcall .* returned' | sed 's/.*initcall \(.*\) returned.* after \([0-9]*\) usecs/\2 \1/' | sort -n -r | head -20

# Visual analysis with the kernel's bootgraph script (in the kernel source tree)
dmesg | perl scripts/bootgraph.pl > bootgraph.svg

# Function-level tracing of early boot via ftrace on the command line
# ftrace=function_graph ftrace_graph_filter=start_kernel   (large output; use selectively)
```

`printk.time=1` records seconds since kernel start in each `dmesg` line, and comparing deltas reveals gaps (for example a driver waiting for a device that never appears).

#### Userspace (systemd)

```bash
systemd-analyze                        # Startup finished in Xs (firmware) + Xs (loader) + Xs (kernel) + Xs (initrd) + Xs (userspace)
systemd-analyze blame                  # Units sorted by initialization time
systemd-analyze critical-chain         # Time-critical dependency chain to default target
systemd-analyze critical-chain robot.target
systemd-analyze plot > boot.svg        # Timeline graphic
systemd-analyze dot | dot -Tsvg > deps.svg
journalctl -b -o short-monotonic | head -100     # Monotonic timestamps since boot
```

`blame` shows how long each unit took, not necessarily what delayed the boot; a slow unit off the critical path costs nothing. Use `critical-chain` to see which units actually gate the target.

#### Other Tools

| Tool | Purpose |
| --- | --- |
| **bootchart2 / systemd-bootchart** | Sample CPU, I/O, and process activity during boot [availability depends on distribution] |
| **`perf` / `ftrace` / `bpftrace`** | Trace scheduling and I/O in early user space |
| **`strace -f -tt`** | Time syscalls of a slow service start |
| **`iostat` / `blktrace`** | Identify I/O bound phases |
| **Yocto `buildstats`, `bootchart`** | Image-level analysis in embedded builds |

**Example**: Track boot-time regressions as a fleet metric

```bash
#!/bin/bash
# /usr/local/bin/report-boot-time.sh  (run once per boot from a systemd service)
TS=$(systemd-analyze 2>/dev/null | head -1)
KERNEL=$(uname -r)
READY=$(systemctl show robot.target -p ActiveEnterTimestampMonotonic --value)
logger -t boot-time "kernel=${KERNEL} robot_target_monotonic_us=${READY} summary='${TS}'"
```

The time from power to "robot ready" is the number to optimize. Define it precisely, for example: "the first control-loop cycle with all sensors reporting valid data."

---

### Stage-by-Stage Optimization

#### 1. Firmware and First-Stage Loader

| Technique | Effect | Caveat |
| --- | --- | --- |
| **Disable unused boot devices and PXE/network boot** | Removes device probing and timeouts | Lose recovery paths unless a strap or button re-enables them |
| **Fast boot mode / skip diagnostics (UEFI/BIOS)** | Skips memory tests, USB and option ROM enumeration | May hide hardware problems |
| **Set boot order to the intended device** | Avoids scanning removable media | Keep a serviceable fallback |
| **Disable unused peripherals in firmware** | Fewer devices to initialize | Requires product-specific hardware knowledge |
| **DRAM training cache (`memory training data saved`)** | Reuses stored training results on x86 firmware and some ARM loaders | Must be invalidated on hardware or temperature-envelope changes |
| **Trim SPL/TPL features** | Smaller loader, less to read and verify | Requires bootloader customization |
| **Falcon mode (U-Boot SPL loads kernel directly)** | Skips full U-Boot | Reduced flexibility; needs prepared kernel arguments and DTB image [platform-dependent] |
| **Use faster boot media/modes** (higher clock, eMMC HS400, SPI quad mode) | Faster image reads | Signal integrity and hardware support |

Signature verification with hardware crypto acceleration is usually fast; software-only verification of large images can be slow. Use faster hash/signature algorithms supported by the SoC crypto engine, and verify only what needs verifying.

#### 2. Bootloader (U-Boot and Similar)

```plaintext
# U-Boot environment / config trimming
setenv bootdelay 0                  # or CONFIG_BOOTDELAY=0 (with a recovery key/GPIO override)
setenv silent 1                     # suppress console output if configured (CONFIG_SILENT_CONSOLE)
saveenv

# Load a raw (uncompressed or fast-compressed) kernel and the DTB directly, not through the distro boot scan
setenv bootcmd 'load mmc 0:1 ${kernel_addr_r} Image; load mmc 0:1 ${fdt_addr_r} board.dtb; booti ${kernel_addr_r} - ${fdt_addr_r}'
```

- Set `bootdelay=0` but retain a deliberate recovery path (button or GPIO check, `CONFIG_AUTOBOOT_KEYED` with a secret key sequence).
- Replace the distro-boot scan (`bootcmd_mmc0`, `bootcmd_usb0`, `bootcmd_dhcp`) with a direct boot command for the production media.
- Store kernel, DTB, and initramfs in a **raw or simple filesystem** (FAT/ext4 partition, or a FIT image) that the loader reads quickly and contiguously.
- Use a **FIT image (.itb)** to bundle kernel, DTB, and initramfs with hashes and signatures in one read.
- Enable caches, DMA, and faster clock modes for the storage controller in the bootloader if the platform supports them.
- Avoid console output at high volume: serial output at 115200 baud transfers roughly 11,500 characters per second, so a 20 KB banner costs about 1.7 seconds.

$$t_{serial} = \frac{N_{chars} \times 10}{baud}$$

For 20,000 characters at 115,200 baud, $t_{serial} = 20{,}000 \times 10 / 115{,}200 \approx 1.74\ \text{s}$ (10 bits per character with start and stop bits). Raising the baud rate (for example 921600) or lowering `loglevel` reduces this cost.

#### 3. Kernel

**Kernel command-line options that reduce boot time**

| Parameter | Effect |
| --- | --- |
| `quiet loglevel=3` (or `loglevel=0`) | Reduces console output, which matters on slow serial consoles |
| `console=` limited to necessary device | Avoids multiple console initializations |
| `rootwait` | Waits for the root device instead of failing, and pair with a correct `root=` to avoid delays |
| `rootfstype=ext4` | Skips filesystem type probing |
| `rootflags=noatime,...` | Fewer metadata writes at boot |
| `lpj=<value>` | Skip `calibrate_delay` loop by supplying loops-per-jiffy (hardware-specific, must be measured per platform) |
| `no_console_suspend`, `earlycon` | Diagnostic only; remove in production |
| `nowatchdog`, `nmi_watchdog=0` | Avoid probing watchdog features (understand the trade-off) |
| `tsc=reliable`, `clocksource=` | Skip clocksource verification where appropriate [x86, use with care] |
| `initcall_blacklist=<function>` | Skip specific problematic initcalls [must be validated] |
| `async` probing: `driver_async_probe=` / `fw_devlink` behavior | Let selected drivers probe asynchronously |
| `cryptomgr.notests` | Skip crypto self-tests |
| `printk.time=0` | Removes timestamps (only after profiling is done) |

**Kernel configuration for a faster boot** (options and defaults vary by kernel version and architecture)

| Area | Approach |
| --- | --- |
| **Compression** | Use an inexpensive decompressor (`CONFIG_KERNEL_LZ4`, `CONFIG_KERNEL_ZSTD`) or an uncompressed image if the storage read is fast; LZ4 typically decompresses faster than gzip or XZ but yields larger images. Measure on the target |
| **Built-in versus modules** | Build boot-critical drivers (storage, root filesystem, clocks, pinctrl, PMIC) in, so they do not wait for initramfs module loading |
| **Remove unused drivers and features** | Fewer initcalls, smaller image (`make localmodconfig` as a starting point for known hardware, then review) |
| **Disable debug options** | `CONFIG_DEBUG_*`, `KASAN`, `LOCKDEP`, `FTRACE` overhead options increase boot time significantly in production builds |
| **Reduce `printk` cost** | `CONFIG_PRINTK_TIME` off in production, `CONFIG_LOG_BUF_SHIFT` reasonable, and `CONFIG_CONSOLE_LOGLEVEL_*` low |
| **Async probing** | `CONFIG_PROBE_ASYNC`-style options and per-driver `PROBE_PREFER_ASYNCHRONOUS` allow parallel probing [driver-dependent] |
| **Deferred initcalls** | `CONFIG_DEFERRED_INITCALLS`-like patches exist in some vendor kernels [vendor-specific] |
| **Deferred memory init** | `CONFIG_DEFERRED_STRUCT_PAGE_INIT` speeds early boot on large-memory systems |
| **Disable unused filesystems and network stack parts** | Fewer initcalls and modules |
| **CPU idle/frequency governors** | `performance` governor during boot can shorten boot at the cost of power (`cpufreq.default_governor=performance`) |

```bash
# Find the most expensive initcalls after booting with initcall_debug
dmesg | awk '/initcall .* returned/ {gsub(/^\[ *[0-9.]+\] /,""); print}' \
| awk '{for(i=1;i<=NF;i++) if($i=="after") print $(i+1), $2}' | sort -n -r | head -15
```

Typical hot spots include USB host and hub enumeration, network PHY link negotiation, sensor and camera driver probes with long reset sequences, SD/eMMC initialization, `rootwait` for slow devices, entropy initialization (`random: crng init`) on headless systems, and loading large firmware blobs.

**Device tree and driver-level items**

- Set `status = "disabled"` on unused controllers in the device tree.
- Reduce or remove long `msleep` or `startup-delay-us` values only if the hardware datasheet allows.
- Avoid drivers that block probing waiting for optional hardware to respond; use timeouts.
- Ensure entropy is available early on headless robots (hardware RNG driver built in, `random.trust_cpu=on` where policy allows) to prevent services blocking on randomness [security trade-off].

#### 4. initramfs

An initramfs adds decompression and script time. Options:

| Approach | Notes |
| --- | --- |
| **Eliminate it** | Build root-storage drivers and filesystem support into the kernel and pass `root=` directly (common on fixed embedded hardware); not viable when using LUKS, LVM, or complex root layouts unless handled otherwise |
| **Minimize it** | Include only needed modules and tools (`dracut --hostonly`, `MODULES=dep` in `initramfs-tools`) |
| **Use fast compression** | LZ4 or zstd instead of gzip/xz for the initramfs archive |
| **Embed it in the kernel** | `CONFIG_INITRAMFS_SOURCE` avoids a separate load, though not the unpack |
| **Replace shell scripts with a compiled init** | Use `systemd` in initrd (dracut `systemd` module) or a small custom binary to reduce script overhead |
| **Skip filesystem checks in the initrd** | Use journaling filesystems and check only on error paths |

```bash
# Debian/Ubuntu initramfs-tools: minimal module set and fast compression
echo "MODULES=dep"      | sudo tee /etc/initramfs-tools/conf.d/modules
echo "COMPRESS=lz4"     | sudo tee /etc/initramfs-tools/conf.d/compress
sudo update-initramfs -u

# dracut (Fedora/RHEL)
sudo dracut --hostonly --compress lz4 -f

# Inspect what is in the image
lsinitramfs /boot/initrd.img-$(uname -r) | head -50
```

#### 5. Root Filesystem and Storage

| Technique | Effect |
| --- | --- |
| **Choose a filesystem with fast mount** | Read-only SquashFS or ext4 with `noatime` and a small journal mounts quickly; heavy recovery after unclean shutdown is the slow case |
| **Avoid `fsck` on every boot** | `tune2fs -c 0 -i 0` (or rely on journal replay); run checks only after detected errors (`errors=remount-ro`) |
| **Read-only root with overlay or tmpfs** | No fsck delay, faster and more predictable, safer against power loss |
| **Faster media and modes** | eMMC HS400 or NVMe over SD cards; fix read-ahead |
| **Contiguous placement of boot files** | Reduces seek/latency on rotating media; less relevant on flash |
| **Filesystem cache warm-up (preload)** | Read critical files in the background with `readahead`-style tools [effect depends on I/O pattern] |
| **Reduce filesystem size and inode counts** | Faster mount for some filesystems |
| **Avoid slow mounts in the critical path** | Network mounts (NFS), USB drives, and encrypted volumes off the boot path |
| **Use `x-systemd.automount` and `nofail`** | Defer non-critical mounts until first use |

```plaintext
# /etc/fstab: keep non-essential mounts off the critical path
UUID=<root>   /         ext4  ro,noatime,errors=remount-ro         0 1
UUID=<data>   /data     ext4  noatime,nofail,x-systemd.device-timeout=5s  0 2
server:/maps  /mnt/maps nfs4  noauto,x-systemd.automount,_netdev,x-systemd.idle-timeout=60  0 0
```

#### 6. systemd and User Space

```mermaid
flowchart LR
    A["Baseline: systemd-analyze, blame, critical-chain"] --> B["Identify units on critical path"]
    B --> C["Remove or mask unused services"]
    C --> D["Fix ordering: drop unneeded After=, use Wants= not Requires="]
    D --> E["Parallelize: split large units, use socket / device activation"]
    E --> F["Trim application start-up: lazy init, caches, faster runtimes"]
    F --> G["Re-measure and lock regression checks in CI"]
    G --> A
```

**Remove or mask unneeded units**

```bash
systemctl list-unit-files --state=enabled
systemctl list-units --type=service --state=running

# Typical candidates on a headless robot (verify each one before disabling)
sudo systemctl disable --now bluetooth.service ModemManager.service cups.service avahi-daemon.service \
    snapd.service apt-daily.timer apt-daily-upgrade.timer man-db.timer motd-news.timer
sudo systemctl mask plymouth-start.service plymouth-quit-wait.service

# Wait-online can stall the boot when no gateway exists (isolated robot LAN)
systemctl status systemd-networkd-wait-online.service NetworkManager-wait-online.service
sudo systemctl disable NetworkManager-wait-online.service
```

Disabling network wait is only safe if no critical service requires configured addresses at start. Applications that need the network should tolerate late interface arrival.

**Fix dependency and ordering problems**

- Replace `After=network-online.target` with tolerance for late networking when a service does not truly need it.
- Use `Wants=` rather than `Requires=` where the dependency is optional, so a slow or failed unit does not block others.
- Avoid `Type=oneshot` scripts with long `sleep` calls in the critical chain; replace them with event-driven activation (device units, path units, or retry logic inside the application).
- Use `Type=notify` so dependents start exactly when the service is ready, not on a guessed delay.
- Split monolithic launch scripts into separate units so independent components start in parallel.
- Use **socket activation** or **path activation** for services that are not needed until first use.
- Reduce `DefaultTimeoutStartSec` for units with known bounded behavior so a failure does not stall for 90 seconds.

```ini
# /etc/systemd/system/robot-perception.service
[Unit]
Description=Perception pipeline
After=camera@cam_front.service
Wants=camera@cam_front.service      # optional: perception can start degraded

[Service]
Type=notify
ExecStart=/opt/robot/bin/perception
TimeoutStartSec=20
Restart=on-failure
Nice=5
```

**Prioritize the critical path with resource control**

```ini
# Give safety/control units priority during boot; defer bulk work
[Service]
CPUWeight=1000
IOWeight=1000

# In a non-critical unit
[Service]
CPUWeight=20
IOWeight=20
Nice=10
StartLimitIntervalSec=0
```

**Delay non-essential services** with a timer or an ordering after the "ready" target:

```ini
# /etc/systemd/system/robot-telemetry-upload.timer
[Timer]
OnBootSec=120
Unit=robot-telemetry-upload.service
[Install]
WantedBy=timers.target
```

**Other systemd-related settings**

| Setting | Purpose |
| --- | --- |
| `systemd.show_status=false` / `quiet` | Reduces console output |
| `systemd.default_timeout_start_sec=` | Global start timeout |
| `systemd-analyze verify` | Catch cycle warnings and missing dependencies |
| `ldconfig`-related and `tmpfiles` cleanup | Avoid recomputing on each boot |
| `journald` volatile storage or small limits | Less flash I/O during boot (`Storage=volatile` with selective export) |
| Removing `systemd-journal-flush` on flash-only targets | Avoids copying logs from `/run` to `/var` at every boot when persistence is unnecessary |
| `systemd-random-seed`, `systemd-timesyncd` | Ensure they are not blocking dependent services |
| `DefaultDependencies=no` on carefully chosen early units | Start earlier (advanced; can create ordering cycles) |

#### 7. Application and Middleware Start-up

Application-level initialization often exceeds all OS-level phases combined.

| Contributor | Optimization |
| --- | --- |
| **Interpreter and import cost** (Python) | Precompile bytecode, reduce imports, lazy-import heavy libraries (numpy, OpenCV, torch), use compiled languages for critical nodes |
| **Model loading (ML)** | Store models in an optimized format (TensorRT engines, ONNX with fixed shapes), keep on fast storage, memory-map weights, pre-build engines at install time rather than on first boot |
| **GPU/CUDA initialization** | Initialize once at start-up in a persistent service, and avoid repeated context creation; enable persistence mode (`nvidia-smi -pm 1`) where applicable |
| **Middleware discovery (ROS 2/DDS)** | Use static peers, restrict interfaces, reduce participant and topic counts, and prefer shared memory transports between local nodes |
| **Launch systems** | Compose nodes into containers (ROS 2 component composition) to reduce process count and startup cost; use lifecycle nodes to sequence configuration |
| **Sensor warm-up and calibration** | Run in parallel; separate "must have" from "nice to have" readiness; cache calibration results (with integrity checks) |
| **File system cache misses** | Preload critical libraries and data files at the start of boot in a low-priority job |
| **Dynamic linking** | Prelink or reduce shared library count; use `-Wl,-z,now` trade-offs consciously; static linking for small tools |
| **Filesystem scans** | Avoid recursive scans of large directories at start-up (maps, logs) |
| **Network dependencies** | Never block start-up on cloud connectivity; queue and retry |

**Example**: Precompiling and speeding up Python-based nodes

```bash
python3 -m compileall -q /opt/robot/lib/python3/site-packages/my_robot
python3 -X importtime -c "import my_robot.planner" 2> import_times.txt
sort -t'|' -k2 -n -r import_times.txt | head -15      # slowest imports (cumulative us column)
```

**Example**: Readiness gating with a staged "ready" model

```plaintext
Stage 0 (ms):    MCU safety controller ready; outputs safe; E-stop chain monitored (hardware)
Stage 1 (s):     Linux up; CAN and motor drivers alive; robot can report status
Stage 2 (s):     Perception and localization ready; navigation enabled
Stage 3 (later): Telemetry upload, map sync, optional UI
```

Defining explicit readiness levels lets the robot become partially useful sooner and makes the notion of "boot time" testable per level.

---

### Advanced Techniques

| Technique | Description | Trade-offs |
| --- | --- | --- |
| **Suspend-to-RAM / suspend-to-idle as "fast resume"** | Keep the system in low power and resume in well under a second | Battery drain, driver resume bugs, state consistency; needs full validation of every peripheral |
| **Hibernation (suspend-to-disk)** | Restore a memory snapshot instead of booting | Image size and read time, swap configuration, secure-boot/lockdown restrictions, stale hardware state |
| **Snapshot boot (checkpoint of an initialized application)** | Freeze a warmed-up state (CRIU-like or vendor snapshot tools) | Fragile with hardware handles; not suitable for real device state |
| **Unikernel / minimal single-purpose images** | Very small, fast boot for a narrow function | Loses general Linux services and ecosystem |
| **Static image with readonly root and prepared caches** | Precomputed `ldconfig`, font, and Python caches | Requires build pipeline support |
| **Co-processor or MCU-first architecture** | A microcontroller handles motor control and safety within milliseconds while Linux boots | System complexity; protocol between cores |
| **Remoteproc early firmware start** | Bootloader or early kernel starts a real-time core firmware before user space | Platform-dependent |
| **Parallelizing hardware bring-up** | Start slow-to-initialize sensors (LiDAR spin-up, camera ISP) in the earliest stage | Power sequencing constraints |
| **Persistent DRAM training and boot-time caching** | Reuse calibration data | Data invalidation and safety |
| **Prelinking/relocation optimization; PGO-optimized binaries** | Faster start and run time | Build complexity |

These techniques can shorten boot from tens of seconds to a few seconds or less on tuned embedded systems, but achievable times depend strongly on hardware (DRAM size and training, storage speed, sensor initialization) and the software scope [Inference: figures vary by platform and should be measured].

---

### Boot Reliability, Recovery, and Update Interactions

Fast boot must not undermine recoverability.

- **Watchdogs**: Enable a hardware watchdog early (bootloader or kernel command line `watchdog` parameters, systemd `RuntimeWatchdogSec=`) so a hung boot resets the machine. Tune the timeout to exceed the worst-case boot phase it covers.
- **Boot counters and fallback**: U-Boot `bootcount`, `bootlimit`, and `altbootcmd` (or RAUC/Mender/SWUpdate integration) roll back to the previous slot after repeated failures.
- **A/B slots**: Kernel, DTB, and rootfs should be selected together per slot; test boot time on both slots.
- **Integrity checking**: Measured boot and verified boot (`dm-verity`, signed FIT images) add time proportional to verified data. Use block-level lazy verification (dm-verity verifies on read) rather than verifying an entire image up front.
- **Recovery modes**: Keep a rescue path (UART console, USB or network recovery, recovery partition) even in aggressively trimmed images.
- **Unclean shutdown**: Boot time after a power loss can be much longer than a clean boot because of journal replay or `fsck`. Measure both cases and design to keep the worst case bounded (read-only root, small journaled data partition).
- **First-boot tasks**: Filesystem resize, key generation, and database migration can add tens of seconds on first boot only; separate them from the steady-state path and clearly report them.

```bash
# systemd hardware watchdog integration (/etc/systemd/system.conf.d/watchdog.conf)
# [Manager]
# RuntimeWatchdogSec=20
# RebootWatchdogSec=2min
# ShutdownWatchdogSec=5min

# U-Boot boot-counter rollback (environment sketch)
# bootlimit=3
# altbootcmd=run boot_slot_b
```

---

### Security and Diagnosability Trade-offs

| Optimization | Potential Cost | Mitigation |
| --- | --- | --- |
| `bootdelay=0` | Cannot interrupt boot for recovery | Recovery key, GPIO strap, or signed override |
| Disabling signature verification | Boots unauthorized images | Keep verification; use hardware-accelerated crypto and FIT images |
| `mitigations=off` | Weaker CPU vulnerability protection, faster execution | Only on trusted single-tenant systems with documented risk acceptance |
| `quiet` and reduced logging | Harder field debugging | Store a compact boot log in RAM (`pstore`, `journald` volatile) and export on demand |
| Skipping `fsck` | Undetected corruption | Journaling, read-only root, checksummed filesystems (Btrfs), periodic offline checks |
| Removing initramfs | No early recovery or encryption support | Use only on fixed hardware with plain storage |
| Aggressive service masking | Break functionality (time sync, DNS, updates) | Maintain a service inventory and test per configuration |
| Async probing | Nondeterministic device naming | Use udev stable symlinks; never rely on enumeration order |
| `lpj=` and clocksource shortcuts | Incorrect timing if hardware changes | Document, verify, and tie to a specific board revision |

Never remove safety-related checks purely to shorten boot. Functional safety and cybersecurity requirements (secure boot, measured boot, integrity monitoring) constrain which optimizations are acceptable.

---

### A Worked Optimization Example

**Baseline** (illustrative numbers for a Jetson/ARM64-class SoM running a Debian-based image; actual values differ):

| Phase | Time (s) | Observation |
| --- | --- | --- |
| Boot ROM + firmware | 6.0 | Full distro-boot scan, 2 s `bootdelay` |
| Kernel to init | 9.5 | Debug options enabled; USB hub enumeration 2.5 s; `rootwait` |
| initramfs | 3.0 | Generic initrd, gzip compression |
| systemd userspace | 22.0 | `NetworkManager-wait-online` 8 s; unneeded services; large launch script |
| Application ready | 15.0 | Python imports and model load |
| **Total to ready** | **55.5** |  |

**Steps applied**

1. `bootdelay=0`, direct boot command, FIT image: saves about 3 s.
2. Kernel: production config without debug options, LZ4 compression, drivers for boot storage built in, unused USB gadget and sound removed: saves about 4 s.
3. Remove initramfs (fixed hardware, built-in drivers): saves about 3 s.
4. systemd: disable wait-online, mask unused services, split launch into parallel units, use `Type=notify`: saves about 12 s.
5. Application: precompile Python, lazy-load models, pre-build TensorRT engine at install time, use composable nodes: saves about 9 s.

**Result**: about 24 s (illustrative), with a documented staged readiness model in which the robot accepts basic commands at about 14 s.

The exact savings depend on hardware and workload; the method (measure, attack the critical path, re-measure) is what generalizes.

```mermaid
flowchart LR
    subgraph Before["Baseline: ~55 s"]
        B1["Firmware 6"] --> B2["Kernel 9.5"] --> B3["initrd 3"] --> B4["systemd 22"] --> B5["App 15"]
    end
    subgraph After["Optimized: ~24 s"]
        A1["Firmware 3"] --> A2["Kernel 5.5"] --> A3["systemd 10"] --> A4["App 6"]
    end
```

---

### Testing, Regression Control, and CI

- **Automate measurement**: Capture `systemd-analyze` output, kernel `initcall_debug` summaries, and a custom "robot ready" timestamp on every boot in test benches and fleet telemetry.
- **Set budgets**: Assign a time budget per stage and fail CI when a build exceeds it.
- **Run many boots**: Measure at least dozens of cold boots and report median, 95th percentile, and maximum, because variance reveals races and retry loops.
- **Test cold and warm boots, and unclean shutdowns**: Cache state, thermal conditions, and journal replay change timings.
- **Test with and without peripherals**: Missing sensors, disconnected networks, and empty media must not cause multi-minute timeouts.
- **Track by release**: Compare boot timelines between kernel, BSP, and application versions; new drivers or services are frequent regression sources.
- **Use power cycling rigs**: Programmable relays or PDUs with serial capture provide unattended reproducible boot loops.

```bash
#!/bin/bash
# bench/boot-loop.sh: repeated boot measurement with a programmable power switch and serial logger
for i in $(seq 1 50); do
    power_cycle_relay off; sleep 5; power_cycle_relay on
    t0=$(date +%s.%N)
    until ssh -o ConnectTimeout=1 robot 'systemctl is-active --quiet robot.target'; do sleep 0.5; done
    t1=$(date +%s.%N)
    echo "$i $(echo "$t1 - $t0" | bc)"
done | tee boot-times.txt
sort -k2 -n boot-times.txt | awk '{a[NR]=$2} END {print "min",a[1],"median",a[int(NR/2)+1],"max",a[NR]}'
```

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Optimizing without measuring | Effort spent on non-critical items | Baseline with `systemd-analyze`, `initcall_debug`, and serial timestamps |
| Reading `blame` as the critical path | Wrong units targeted | Use `critical-chain` |
| Sleep-based readiness (`sleep 10`) | Wasted time or race failures | Use `Type=notify`, device units, and health checks |
| Blocking on `network-online.target` unnecessarily | Long delays on isolated LANs | Make network use asynchronous or targeted |
| Hidden timeouts (90 s default) | Rare but very long boots | Set explicit `TimeoutStartSec=` and add `nofail` where appropriate |
| Debug kernel or verbose logging in production | Slow boot, serial bottleneck | Separate debug and production configurations |
| Removing the recovery path | Bricked units in the field | Preserve UART/USB/network recovery and A/B fallback |
| Enumeration-order assumptions with async probing | Device names change between boots | Stable names via udev |
| First-boot work counted as steady-state | Misleading metrics | Track first boot separately |
| Only measuring warm boots | Missed cold-cache and thermal costs | Test cold boots and power cycles |
| Ignoring entropy and time synchronization | Services block or use wrong timestamps | Provide hardware RNG early; local RTC with battery; do not gate readiness on internet NTP |
| Depending on wall-clock time before sync | Logs and certificates misbehave | Use monotonic clocks and tolerate time jumps |

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Define "ready" precisely** and stage it: a hardware-level safe state first, then basic control, then autonomy, then optional services.
2. **Measure every stage** on the target hardware, and keep the numbers in version control and CI dashboards.
3. **Optimize the critical path only**: use `systemd-analyze critical-chain`, kernel initcall timing, and bootloader timestamps to find what actually gates readiness.
4. **Build fixed-hardware images**: built-in drivers, minimal or no initramfs, direct boot commands, and trimmed device trees, while keeping a maintained fallback image for diagnostics.
5. **Make start-up event-driven**: `Type=notify`, device and socket activation, and health checks rather than fixed delays.
6. **Keep the robot safe independent of Linux boot time**: rely on hardware interlocks and microcontroller safety functions that start in milliseconds and default to a safe state.
7. **Preserve recoverability and security**: watchdogs, boot counters, A/B updates, and verified boot are not optional to save seconds.
8. **Control variance**: aim for a predictable boot (tight 95th percentile) with bounded timeouts for missing hardware.
9. **Separate first-boot, cold-boot, and warm-boot paths** and report them separately.
10. **Guard against regressions**: enforce time budgets in CI and track boot time as a fleet health metric.

**Conclusion**

Booting a Linux-based robot is a chain of firmware, bootloader, kernel, init system, and application stages, each with distinct costs and tuning levers. Effective optimization is empirical: capture a full timeline, attack the critical path stage by stage (loader configuration and direct boot, lean kernel and built-in drivers, minimal or absent initramfs, a pruned and correctly ordered systemd graph, and efficient application initialization), and re-measure after each change. Fast boot must coexist with watchdogs, rollback, verified boot, and diagnosability, and safety-critical functions should not depend on the full OS boot at all. Because achievable times and available options depend on the SoC, firmware, kernel version, and distribution, validate every change on the target hardware through repeated cold-boot, warm-boot, and power-loss testing.

---

**Related Topics**

- U-Boot, TF-A, and UEFI internals for embedded and industrial platforms
- Device tree and board support packages
- Kernel configuration and modules
- Systemd service management and dependency design
- Secure boot, measured boot, and dm-verity for robot fleets
- A/B updates and rollback with RAUC, SWUpdate, and Mender
- Read-only root filesystems, overlays, and power-loss resilience
- Real-time Linux (PREEMPT_RT) and CPU isolation
- Heterogeneous multicore designs with remoteproc and safety MCUs
- Hardware watchdogs and functional safety architecture