## Embedded Linux, Buildroot, and Yocto


### Purpose and Scope

In Cyber-Physical Systems (CPS) and Industry 4.0 deployments, Linux often runs on the edge gateways, motion controllers, HMIs, and protocol converters that sit between field devices (sensors, drives, PLCs) and IT or cloud systems. A general-purpose desktop distribution is usually the wrong fit for such a device. The device needs a small, reproducible, securable, updatable software image built for one specific board and product.

An **embedded Linux system** is a Linux kernel plus a bootloader, root filesystem, libraries, init system, and applications, assembled for a specific hardware target. Two open-source build systems dominate this work:

- **Buildroot:** a Makefile- and Kconfig-based tool that cross-compiles a complete, compact image from source.
- **The Yocto Project:** a collaborative project whose core build engine (BitBake) and metadata (OpenEmbedded-Core) build a custom Linux distribution, with package feeds, SDKs, and layered customization.

**Key Points**

- Both tools produce a *custom* system image from source with a cross-compilation toolchain. Neither is a binary distribution you install and then configure.
- The decision between them is mostly about product complexity, team size, lifecycle, and update strategy, not about which one is "better."
- Linux is not a hard real-time operating system by default. Real-time behavior requires kernel configuration (PREEMPT_RT), careful application design, and measurement.
- Specific option names, variable names, and command syntax change between releases of the kernel, Buildroot, and Yocto. Verify them against the documentation of the release you use.

### Embedded Linux System Anatomy

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 480" width="100%" role="img" aria-labelledby="elTitle">
<title id="elTitle">Embedded Linux Software Stack (svg_diagram)</title>
<rect x="0" y="0" width="820" height="480" fill="#ffffff" />
<text x="410" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Embedded Linux Software Stack (svg_diagram)</text>
<rect x="30" y="50" width="500" height="55" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="280" y="72" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Applications</text>
<text x="280" y="92" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">control logic, MQTT / OPC UA clients, web UI, containers</text>
<rect x="30" y="115" width="500" height="55" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="280" y="137" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Libraries and Init System</text>
<text x="280" y="157" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">glibc or musl, OpenSSL, systemd or BusyBox init, D-Bus</text>
<rect x="30" y="180" width="500" height="55" rx="6" fill="#fff4e0" stroke="#333333" />
<text x="280" y="202" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Root Filesystem</text>
<text x="280" y="222" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">read-only system image, writable data partition, overlay</text>
<rect x="30" y="245" width="500" height="55" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="280" y="267" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Linux Kernel and Device Tree</text>
<text x="280" y="287" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">scheduler (optional PREEMPT_RT), drivers, network stack, remoteproc</text>
<rect x="30" y="310" width="500" height="55" rx="6" fill="#f3e8fd" stroke="#333333" />
<text x="280" y="332" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Bootloader and Secure Firmware</text>
<text x="280" y="352" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">boot ROM, SPL, TF-A, OP-TEE, U-Boot</text>
<rect x="30" y="375" width="500" height="55" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="280" y="397" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Hardware</text>
<text x="280" y="417" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">SoC, eMMC / NAND / SD, sensors, actuators, fieldbus interfaces</text>
<rect x="590" y="50" width="200" height="380" rx="8" fill="#f5f5f5" stroke="#333333" stroke-width="2" />
<text x="690" y="76" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Build System</text>
<text x="690" y="94" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Buildroot or Yocto</text>
<rect x="608" y="115" width="164" height="42" rx="5" fill="#ffffff" stroke="#333333" />
<text x="690" y="141" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Cross toolchain</text>
<rect x="608" y="170" width="164" height="42" rx="5" fill="#ffffff" stroke="#333333" />
<text x="690" y="196" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Kernel, DTB, bootloader builds</text>
<rect x="608" y="225" width="164" height="42" rx="5" fill="#ffffff" stroke="#333333" />
<text x="690" y="251" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Package recipes</text>
<rect x="608" y="280" width="164" height="42" rx="5" fill="#ffffff" stroke="#333333" />
<text x="690" y="306" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Root filesystem assembly</text>
<rect x="608" y="335" width="164" height="42" rx="5" fill="#ffffff" stroke="#333333" />
<text x="690" y="361" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Flashable image and SDK</text>
<line x1="590" y1="240" x2="532" y2="240" stroke="#333333" stroke-width="2" marker-end="url(#elArr)" />
<text x="561" y="232" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111111">builds</text>
</svg>

#### Core Components

| Component | Role | Typical embedded choices |
| --- | --- | --- |
| Boot ROM | Immutable code in the SoC that loads the first-stage loader from fuse-selected media | Vendor-specific |
| First-stage loader (SPL/TPL) | Initializes DRAM and loads the next stage | U-Boot SPL, vendor loaders |
| Secure firmware | Trusted execution on ARMv8 and similar parts | Trusted Firmware-A (TF-A), OP-TEE |
| Bootloader | Loads kernel, device tree, and optional initramfs; implements boot logic and update slots | U-Boot, barebox, GRUB (x86) |
| Kernel | Scheduling, memory management, drivers, networking | Mainline or vendor kernel, often with PREEMPT_RT |
| Device Tree (DT) | Data structure describing non-discoverable hardware, compiled to a DTB | `.dts`/`.dtsi` files and overlays |
| C library | Userspace API to the kernel | glibc, musl, uClibc-ng |
| Init system | PID 1; starts and supervises services | BusyBox init, systemd, SysV init |
| Root filesystem | Userspace binaries, libraries, configuration | ext4, SquashFS, UBIFS, F2FS, EROFS |
| Applications | Product-specific logic | C/C++, Rust, Python, Go, containers |

#### Boot Flow

```mermaid
flowchart TD
    A["Power-on reset"] --> B["SoC boot ROM"]
    B --> C["First-stage loader: SPL or TPL"]
    C --> D["Secure firmware: TF-A BL31, OP-TEE (ARMv8 parts)"]
    D --> E["U-Boot proper"]
    E --> F["Load kernel image, DTB, optional initramfs"]
    F --> G["Linux kernel initialization"]
    G --> H["Mount root filesystem"]
    H --> I["PID 1: BusyBox init or systemd"]
    I --> J["Application services"]
```

The exact stages differ per SoC. Some parts skip the secure firmware stage, and some boot ROMs load U-Boot directly.

### Bootloader: U-Boot

U-Boot (Das U-Boot) is the most widely used open-source bootloader for ARM, RISC-V, and PowerPC. It provides a command shell, storage and network drivers, scripting through environment variables, and the boot logic that selects what to load.

**Example**

A manual boot from an SD card or eMMC on an ARM64 board, typed at the U-Boot prompt. The address variables (`kernel_addr_r`, `fdt_addr_r`) and device numbers are defined by the board configuration and vary between boards.

```text
=> setenv bootargs console=ttyS0,115200 root=/dev/mmcblk0p2 rootwait ro
=> load mmc 0:1 ${kernel_addr_r} Image
=> load mmc 0:1 ${fdt_addr_r} board.dtb
=> booti ${kernel_addr_r} - ${fdt_addr_r}
```

- `booti` boots an ARM64 `Image`. `bootz` boots a 32-bit ARM `zImage`.
- `bootm` boots a U-Boot legacy image or a FIT (Flattened Image Tree) image. FIT images can bundle kernel, DTB, and initramfs and carry cryptographic signatures for verified boot.
- Persistent behavior (A/B slot selection, boot counters) is usually stored in environment variables that the update agent modifies.

#### Common Kernel Command-Line Parameters

| Parameter | Purpose |
| --- | --- |
| `console=ttyS0,115200` | Kernel console device and baud rate |
| `earlycon` | Early serial output before the full console driver loads (needs board-specific arguments) |
| `root=`, `rootfstype=`, `rootwait` | Root device, filesystem type, and wait for slow storage |
| `ro` | Mount the root filesystem read-only |
| `init=/sbin/init` | Path of PID 1 |
| `quiet` | Suppress most boot messages (reduces boot time) |
| `isolcpus=`, `nohz_full=`, `rcu_nocbs=` | Isolate CPU cores for real-time tasks (see Real-Time Linux below) |
| `threadirqs` | Force interrupt handlers into kernel threads |

### The Linux Kernel for Embedded Targets

#### Configuration

- The kernel is configured through Kconfig (`make menuconfig`). A `defconfig` is a minimal saved configuration that lists only non-default options.
- Configuration fragments (small files of `CONFIG_*` lines) are merged onto a base configuration with the kernel's `scripts/kconfig/merge_config.sh`. Both Buildroot and Yocto support fragments, which keeps product changes small and reviewable.
- Options are either built in (`=y`) or modules (`=m`). Drivers needed before the root filesystem is mounted, such as the storage controller and root filesystem driver, must be built in unless an initramfs loads the modules.
- Trimming unused features reduces image size, boot time, and attack surface.

#### Device Tree

A **Device Tree** describes the board's hardware (memory map, buses, peripherals, interrupts, clocks, pin configuration). The bootloader passes the compiled binary (DTB) to the kernel, which binds drivers by matching `compatible` strings.

**Example**

A fragment attaching an SPI ADC to a controller. The controller label (`&spi1`) and supply label (`&vdd_3v3`) belong to the board's base device tree and are illustrative.

```dts
&spi1 {
    status = "okay";

    adc@0 {
        compatible = "microchip,mcp3008";
        reg = <0>;                      /* chip select 0 */
        spi-max-frequency = <1000000>;
        vref-supply = <&vdd_3v3>;
    };
};
```

Compile and inspect:

```bash
dtc -I dts -O dtb -o board.dtb board.dts
dtc -I dtb -O dts board.dtb | less        # decompile to verify
cat /proc/device-tree/model               # on the running target
```

Device tree overlays (`.dtbo`) let a base tree be extended at boot or runtime for add-on hardware, depending on bootloader and kernel support.

#### Userspace Access to Hardware

| Interface | Use |
| --- | --- |
| `spidev`, `i2c-dev` | Raw SPI and I2C access for prototyping (a proper kernel driver is preferred in production) |
| GPIO character device (libgpiod) | Modern GPIO access; the legacy sysfs GPIO interface is deprecated |
| IIO (Industrial I/O) subsystem | ADCs, DACs, IMUs, with buffered capture |
| SocketCAN | CAN and CAN FD through the network stack (`can-utils`) |
| UIO / VFIO | Userspace drivers for memory-mapped devices |
| remoteproc and RPMsg | Load firmware onto and communicate with coprocessors (for example a Cortex-M core on the same SoC) |

Heterogeneous SoCs commonly run Linux on application cores and a real-time OS or bare-metal code on a microcontroller core for hard-deadline control loops, using remoteproc and RPMsg (often through the OpenAMP framework) for communication. This split is a common CPS architecture because it avoids relying on Linux for microsecond-level determinism.

### Root Filesystem, Init, and Storage

#### Filesystem Options

| Filesystem | Medium | Properties |
| --- | --- | --- |
| ext4 | eMMC, SD, SSD | General purpose, journaled; writable |
| SquashFS | Any | Compressed, read-only; ideal for immutable system images |
| EROFS | Any | Read-only with fast decompression |
| F2FS | eMMC, SD | Flash-friendly log-structured design |
| UBIFS (over UBI) | Raw NAND/NOR | Handles wear leveling and bad blocks for raw flash |
| OverlayFS | Any | Writable layer on top of a read-only lower filesystem |
| tmpfs | RAM | Volatile; used for `/tmp`, `/run`, logs that need not survive reboot |

A standard robust layout for CPS devices:

- **Read-only root filesystem** (SquashFS or read-only ext4) so that power loss cannot corrupt system files.
- **Separate writable data partition** for configuration, recipes, calibration, and logs, mounted with conservative options and checked on boot.
- **Volatile state** (`/run`, `/tmp`, `/var/volatile`) in tmpfs.

#### Flash Wear Estimate

Write endurance limits device lifetime. A simplified estimate:

$$T_{life} = \frac{C_{flash} \cdot E_{cycles}}{W_{day} \cdot WA}$$

where $C_{flash}$ is usable capacity, $E_{cycles}$ is the program/erase cycle rating, $W_{day}$ is host data written per day, and $WA$ is the write amplification factor.

**Example**

With $C_{flash} = 8$ GB, $E_{cycles} = 3000$, $W_{day} = 2$ GB/day and $WA = 3$:

$$T_{life} = \frac{8 \times 3000}{2 \times 3} = 4000\ \text{days} \approx 11\ \text{years}$$

This is an illustrative estimate. Real devices vary (endurance ratings, internal wear leveling, and write amplification under small random writes are device-specific), so use vendor endurance data and measured write volumes. Reducing $W_{day}$ (log to RAM, batch writes, avoid verbose logging) is usually the most effective lever.

#### Init Systems

| Init | Characteristics |
| --- | --- |
| BusyBox init | Tiny, simple `inittab` and shell scripts; minimal features; typical for small Buildroot images |
| systemd | Dependency-based, parallel startup, service supervision, watchdog integration, cgroups, journald, timers; larger footprint |
| SysV init | Script-based legacy; available in both build systems |

systemd is common in industrial gateways because of its restart policies, hardware watchdog integration, resource controls, and service sandboxing.

**Example**

A systemd unit for a real-time-sensitive daemon. `WatchdogSec=` only works if the application sends keep-alive notifications (for example `sd_notify("WATCHDOG=1")`); otherwise systemd will kill it.

```ini
[Unit]
Description=PLC gateway
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
ExecStart=/usr/bin/plc-gateway --config /data/plc-gateway.conf
Restart=on-failure
RestartSec=2
CPUSchedulingPolicy=fifo
CPUSchedulingPriority=50
LimitMEMLOCK=infinity
NoNewPrivileges=yes
ProtectSystem=strict
ReadWritePaths=/data

[Install]
WantedBy=multi-user.target
```

### Cross-Compilation and Toolchains

A **cross toolchain** runs on the build host (for example x86-64) and produces binaries for the target architecture (for example AArch64). Its components are a compiler (GCC or Clang), binutils, the C library headers and libraries (the **sysroot**), and kernel headers.

- **Target triplet** format: `<arch>-<vendor>-<os>-<abi>`, for example `aarch64-linux-gnu`, `arm-linux-gnueabihf`, `arm-linux-musleabihf`.
- **C library choice:**
  - *glibc* offers the widest compatibility and features at a larger size.
  - *musl* is smaller and simpler, suited to static linking and compact systems, but some software assumes glibc behavior.
  - *uClibc-ng* targets small systems and is supported by Buildroot.
- Binaries built against one C library generally do not run on a system with another. A symptom is a program that exists but reports "not found" on execution because its dynamic loader path is missing.
- Buildroot can build its own toolchain or use an external prebuilt one. Yocto always builds its cross toolchain as part of the build (and can export it as an SDK).

**Example**

Manual cross-compilation and verification:

```bash
aarch64-linux-gnu-gcc -O2 -Wall -o sensor_poll sensor_poll.c
file sensor_poll                          # shows "ARM aarch64" and the interpreter path
aarch64-linux-gnu-readelf -d sensor_poll  # lists NEEDED shared libraries
```

### Real-Time Linux in CPS

Standard Linux optimizes throughput and fairness. Bounded-latency control needs the **PREEMPT_RT** configuration, which makes most of the kernel preemptible (spinlocks become sleeping locks, interrupt handlers run as threads). PREEMPT_RT was merged into the mainline kernel in version 6.12 for supported architectures. Earlier kernels need the out-of-tree RT patch set matching the kernel version, and architecture support differs. Both build systems can apply the patch set or select an RT kernel recipe.

#### Timing Model

For a periodic control task with period $T$, deadline $D \le T$, worst-case compute time $C_{wc}$, and worst-case wake-up latency $L_{wc}$, schedulability of a single task requires

$$L_{wc} + C_{wc} \le D \le T$$

Wake-up latency is measured as the difference between the intended and actual start time of each cycle:

$$L_i = t_{start,i} - t_{expected,i}, \qquad J = L_{max} - L_{min}$$

**Example**

For $T = 1$ ms, $C_{wc} = 120\ \mu s$, and a measured $L_{wc} = 85\ \mu s$, the response time is $85 + 120 = 205\ \mu s$, about 20.5 % of the period. A finite test only yields the *observed* maximum latency, which bounds the true worst case only if the test workload exercised it. [Inference] Long soak tests under representative stress (I/O, network, CPU, and memory load) raise confidence but do not prove an upper bound.

#### Real-Time Application Pattern

```c
#define _GNU_SOURCE
#include <errno.h>
#include <sched.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <time.h>

#define PERIOD_NS    1000000L      /* 1 ms control period */
#define NSEC_PER_SEC 1000000000L

static void timespec_add_ns(struct timespec *t, long ns)
{
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static int64_t diff_ns(const struct timespec *a, const struct timespec *b)
{
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC
         + (a->tv_nsec - b->tv_nsec);
}

int main(void)
{
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        perror("sched_setscheduler");          /* needs root or CAP_SYS_NICE */
        return EXIT_FAILURE;
    }
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");                    /* avoid page faults in the loop */
        return EXIT_FAILURE;
    }

    volatile unsigned char stack_prefault[64 * 1024];
    memset((void *)stack_prefault, 0, sizeof stack_prefault);  /* pre-fault stack */

    struct timespec next;
    clock_gettime(CLOCK_MONOTONIC, &next);
    int64_t max_lat_ns = 0;

    for (long i = 0; i < 60000; i++) {         /* about 60 s at 1 ms */
        timespec_add_ns(&next, PERIOD_NS);
        int rc;
        do {
            rc = clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);
        } while (rc == EINTR);

        struct timespec now;
        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t lat = diff_ns(&now, &next);
        if (lat > max_lat_ns) {
            max_lat_ns = lat;
        }
        /* control_step();  read inputs, compute, write outputs */
    }

    printf("max wake-up latency: %lld us\n", (long long)(max_lat_ns / 1000));
    return EXIT_SUCCESS;
}
```

Design rules embodied here: absolute-time sleeping (`TIMER_ABSTIME`) to avoid drift, memory locking and pre-faulting to avoid page-fault latency, and a fixed real-time priority. Avoid dynamic allocation, blocking I/O, and logging inside the loop.

#### Measuring and Tuning

- **cyclictest** (from the `rt-tests` package) measures scheduling latency: `cyclictest -m -S -p 90 -i 200 -h 400 -D 1h` (memory locked, one thread per core, priority 90, 200 µs interval, histogram, one hour). Run it under load (for example with `stress-ng`) to be representative.
- **CPU isolation:** boot parameters `isolcpus=`, `nohz_full=`, and `rcu_nocbs=` keep housekeeping work off selected cores. Pin IRQs and tasks with `irqaffinity` and `taskset`.
- **Tracing:** `ftrace`, `trace-cmd`, and `perf` locate latency sources.
- **Hardware sources of jitter** remain: CPU frequency scaling, deep sleep states, SMIs on x86, shared caches, and DMA contention. Disable frequency scaling or use the performance governor for real-time cores.
- Behavior differs between SoCs and kernel versions, so always measure on the target hardware.

### Choosing an Approach

| Aspect | Buildroot | Yocto Project |
| --- | --- | --- |
| Engine and configuration | GNU Make and Kconfig | BitBake with recipes, classes, and layers |
| Learning curve | Gentle; one source tree | Steeper; many concepts (layers, overrides, tasks) |
| Output | Root filesystem image, kernel, bootloader; rebuilds the whole image | Images, package feeds (rpm/ipk/deb), SDKs |
| On-target package manager | None (image is replaced as a whole) | Optional, with package feeds |
| Incremental builds | Per-package rebuild targets; no automatic detection of configuration-change impact | Shared-state (sstate) cache with signature-based task hashing |
| Customization at scale | `BR2_EXTERNAL` trees, defconfigs, overlays | Layers, `.bbappend` files, multiple machines and distros, variants from one codebase |
| Release cadence | Four releases a year; the `.02` release is a long-term-support release | Two releases a year; an LTS release roughly every two years (check the Yocto releases page for the current LTS) |
| Vendor BSP support | Good for popular boards and many vendors | Dominant; most SoC vendors ship Yocto layers (BSPs) |
| Typical first-build time | Tens of minutes to a couple of hours [Unverified: hardware dependent] | Often hours, with large disk needs (tens to hundreds of GB) [Unverified: image and hardware dependent] |
| Best fit | Single-product devices, small teams, compact images, quick turnaround | Product families, long-lived supported products, vendor BSP reuse, compliance and SDK needs |

Other approaches exist: Debian-based image builders (Debos, ELBE, Isar) for teams that want Debian packages and long-term security updates, and OpenWrt for network-oriented devices. The best choice depends on the update model, package needs, and supply-chain requirements.

### Buildroot

#### Architecture

Buildroot builds everything from source in a single tree. Its output directory (`output/`) has a fixed structure:

| Directory | Contents |
| --- | --- |
| `output/build/` | Unpacked and built package sources |
| `output/host/` | Host tools and the cross toolchain |
| `output/staging/` | Link to the target sysroot (headers, libraries for cross-compiling) |
| `output/target/` | Staging area for the root filesystem (not directly usable as-is, because ownership and device nodes are applied when images are generated) |
| `output/images/` | Final artifacts: kernel, DTB, bootloader, root filesystem images |

#### Workflow

**Example**

```bash
git clone https://gitlab.com/buildroot/buildroot.git
cd buildroot
git checkout <release-tag>            # for example a .02 LTS release tag
make list-defconfigs                  # available board configurations
make raspberrypi4_64_defconfig        # load a board configuration
make menuconfig                       # adjust the system
make -j"$(nproc)"                     # build; output goes to output/images
```

Useful targets:

| Command | Purpose |
| --- | --- |
| `make savedefconfig` | Write a minimal `defconfig` to keep in version control |
| `make linux-menuconfig`, `make busybox-menuconfig` | Configure kernel or BusyBox, then save with `make linux-update-defconfig` |
| `make <pkg>-rebuild`, `make <pkg>-reconfigure`, `make <pkg>-dirclean` | Re-run build steps for one package |
| `make graph-depends`, `make show-info` | Dependency graph and JSON package metadata |
| `make legal-info` | Collect licenses and source archives for compliance |
| `make pkg-stats` | Report package versions and known CVEs (requires network access) |
| `make sdk` | Generate a relocatable SDK [Unverified: availability depends on release] |
| `make clean`, `make distclean` | Remove build output, or output plus configuration |

**Key Points**

- Buildroot does not detect which packages need rebuilding when the system configuration changes. After changing toolchain or core options, run a full `make clean`, or rebuild specific packages explicitly.
- `BR2_PER_PACKAGE_DIRECTORIES=y` enables safer parallel builds, and `BR2_CCACHE=y` speeds up rebuilds. Also set a shared download directory (`BR2_DL_DIR`) across trees.
- Keep product customization out of the upstream tree with `BR2_EXTERNAL`.

#### Customization Mechanisms

- **Root filesystem overlay** (`BR2_ROOTFS_OVERLAY`): a directory tree copied over the target filesystem (configuration files, systemd units).
- **Post-build script** (`BR2_ROOTFS_POST_BUILD_SCRIPT`): runs after the target tree is assembled and receives the target directory as its first argument.
- **Post-image script** (`BR2_ROOTFS_POST_IMAGE_SCRIPT`): builds final composite images, such as a complete disk image.
- **Users and device tables:** `BR2_ROOTFS_USERS_TABLES` and `BR2_ROOTFS_DEVICE_TABLE` define users and device nodes without needing root.

**Example**

A fragment of a product `defconfig` (option names are standard Buildroot symbols, but verify them in `menuconfig` for your release):

```text
BR2_INIT_SYSTEMD=y
BR2_ROOTFS_OVERLAY="board/cps/gateway/overlay"
BR2_ROOTFS_POST_BUILD_SCRIPT="board/cps/gateway/post-build.sh"
BR2_TARGET_ROOTFS_SQUASHFS=y
BR2_PACKAGE_MOSQUITTO=y
BR2_PACKAGE_PLC_GATEWAY=y
BR2_CCACHE=y
BR2_PER_PACKAGE_DIRECTORIES=y
```

A post-build script:

```sh
#!/bin/sh
set -eu
TARGET_DIR="$1"

# Generate SSH host keys per device on first boot instead of shipping shared keys
rm -f "${TARGET_DIR}"/etc/ssh/ssh_host_*

# Mount point for the persistent data partition
mkdir -p "${TARGET_DIR}/data"
```

#### External Tree and a Custom Package

A `BR2_EXTERNAL` tree holds the product's boards, configurations, and packages outside the Buildroot source:

```text
br2-cps/
├── external.desc            # name: CPS
├── external.mk              # includes package makefiles
├── Config.in                # sources package Config.in files
├── configs/cps_gateway_defconfig
├── board/cps/gateway/...
└── package/plc-gateway/
    ├── Config.in
    ├── plc-gateway.mk
    ├── plc-gateway.hash
    └── src/                 # local sources
```

`external.desc`:

```text
name: CPS
desc: CPS gateway external tree
```

`external.mk`:

```make
include $(sort $(wildcard $(BR2_EXTERNAL_CPS_PATH)/package/*/*.mk))
```

`Config.in` (top level):

```text
source "$BR2_EXTERNAL_CPS_PATH/package/plc-gateway/Config.in"
```

`package/plc-gateway/Config.in`:

```text
config BR2_PACKAGE_PLC_GATEWAY
	bool "plc-gateway"
	select BR2_PACKAGE_MOSQUITTO
	help
	  MQTT to Modbus gateway daemon.
```

`package/plc-gateway/plc-gateway.mk`:

```make
PLC_GATEWAY_VERSION = 1.0.0
PLC_GATEWAY_SITE = $(BR2_EXTERNAL_CPS_PATH)/package/plc-gateway/src
PLC_GATEWAY_SITE_METHOD = local
PLC_GATEWAY_LICENSE = MIT
PLC_GATEWAY_LICENSE_FILES = LICENSE
PLC_GATEWAY_DEPENDENCIES = mosquitto

define PLC_GATEWAY_BUILD_CMDS
	$(MAKE) CC="$(TARGET_CC)" CFLAGS="$(TARGET_CFLAGS)" \
		LDFLAGS="$(TARGET_LDFLAGS)" -C $(@D)
endef

define PLC_GATEWAY_INSTALL_TARGET_CMDS
	$(INSTALL) -D -m 0755 $(@D)/plc-gateway $(TARGET_DIR)/usr/bin/plc-gateway
endef

$(eval $(generic-package))
```

Use it:

```bash
make BR2_EXTERNAL=/path/to/br2-cps cps_gateway_defconfig
make -j"$(nproc)"
```

Buildroot provides specialized package infrastructures (`autotools-package`, `cmake-package`, `meson-package`, `python-package`, `kconfig-package`) that replace most of the boilerplate above for packages using those build systems. A `<pkg>_OVERRIDE_SRCDIR` setting (in a `local.mk` referenced by `BR2_PACKAGE_OVERRIDE_FILE`) points a package at a developer's working directory for fast iteration.

**Key Points**

- With `select`, Buildroot does not propagate the selected package's own `depends on` constraints. Mirror them in the selecting option, or use `depends on` where appropriate.
- A `.hash` file records checksums of downloaded sources and license files, which gives integrity checking for fetched source.

### Yocto Project

#### Terminology

| Term | Meaning |
| --- | --- |
| BitBake | The task-execution engine that parses metadata, resolves dependencies, and runs tasks in parallel |
| OpenEmbedded-Core (OE-Core, layer `meta`) | The core set of recipes, classes, and configuration |
| Poky | The Yocto reference distribution and build environment (BitBake, OE-Core, and reference layers) |
| Layer | A directory of related metadata (for example a board support package or an application set) |
| Recipe (`.bb`) | Instructions for building one software component |
| Append file (`.bbappend`) | Modifies an existing recipe without editing it |
| Class (`.bbclass`) | Reusable build logic that recipes `inherit` (for example `cmake`, `systemd`) |
| Machine (`conf/machine/*.conf`) | Describes the target hardware (architecture tuning, kernel, bootloader, features) |
| Distro (`conf/distro/*.conf`) | Describes policy (init system, libc, feature set, package format) |
| Image recipe | Defines which packages and features make up a root filesystem image |
| sstate (shared state) cache | Cache of task outputs keyed by an input signature (hash), allowing reuse across builds |
| SDK | A cross-development toolchain and sysroot matching an image, generated from the build |
| wic | The Yocto tool that assembles partitioned disk images from a `.wks` description |

#### Build Pipeline

```mermaid
flowchart LR
    M["Metadata: recipes, classes, configuration"] --> P["BitBake parse and task graph"]
    S["Sources fetched via SRC_URI into DL_DIR"] --> P
    P --> T["Per-recipe tasks: fetch, unpack, patch, configure, compile, install"]
    SS[("sstate cache")] <--> T
    T --> K["Packaging: package splitting and rpm, ipk, or deb output"]
    K --> R["do_rootfs: assemble image from packages"]
    R --> I["Images: wic, ext4, squashfs, kernel, DTB, bootloader"]
    K --> SDK["populate_sdk: cross toolchain and sysroot"]
```

Each recipe runs a chain of tasks. The principal ones are `do_fetch`, `do_unpack`, `do_patch`, `do_configure`, `do_compile`, `do_install`, `do_package`, and `do_populate_sysroot`. Image recipes then run `do_rootfs` and `do_image*` tasks. Every task has a signature computed from its inputs (recipe text, variables it depends on, and dependencies' signatures). If the signature matches an sstate object, BitBake restores the result instead of rebuilding.

#### Getting Started

**Example**

Replace `<release-branch>` with the release you choose (check the Yocto releases page for supported and LTS releases):

```bash
git clone -b <release-branch> https://git.yoctoproject.org/poky
git clone -b <release-branch> https://git.openembedded.org/meta-openembedded
git clone -b <release-branch> https://git.yoctoproject.org/meta-raspberrypi

source poky/oe-init-build-env build      # creates and enters ./build
bitbake-layers add-layer ../meta-openembedded/meta-oe
bitbake-layers add-layer ../meta-raspberrypi
bitbake-layers create-layer ../meta-cps  # product layer skeleton
bitbake-layers add-layer ../meta-cps
bitbake-layers show-layers

bitbake core-image-minimal               # first build: long; later builds use sstate
```

BitBake refuses to run as root. The host needs a supported Linux distribution and the prerequisite packages listed in the Yocto documentation for that release.

#### Configuration Files

`conf/local.conf` (per-build settings):

```text
MACHINE ??= "raspberrypi4-64"
DISTRO ?= "poky"
PACKAGE_CLASSES ?= "package_ipk"
DL_DIR ?= "/srv/yocto/downloads"
SSTATE_DIR ?= "/srv/yocto/sstate-cache"
INIT_MANAGER = "systemd"
BB_NUMBER_THREADS ?= "8"
PARALLEL_MAKE ?= "-j 8"
INHERIT += "cve-check"
```

`conf/bblayers.conf` lists the enabled layers in `BBLAYERS`. Keep `DL_DIR` and `SSTATE_DIR` outside the build directory and shareable across builds and CI runners.

#### Variable Assignment and Override Syntax

| Operator | Meaning |
| --- | --- |
| `=` | Immediate assignment, evaluated when the variable is expanded |
| `:=` | Immediate expansion at parse time |
| `?=` | Default assignment if not set earlier |
| `??=` | Weakest default, used only if nothing else sets it |
| `+=` / `=+` | Append / prepend with a space (at assignment time) |
| `.=` / `=.` | Append / prepend without a space |
| `:append` / `:prepend` | Append or prepend applied at the end of parsing (no space added automatically) |
| `:remove` | Remove matching items from a list |

Releases from 3.4 onward use a colon for override syntax (`IMAGE_INSTALL:append`). Older releases use an underscore (`IMAGE_INSTALL_append`). Mixing the styles between layers and releases is a common cause of silent failures, so use the syntax matching the release.

#### Layer Structure

```text
meta-cps/
├── conf/
│   ├── layer.conf
│   └── machine/cps-gateway.conf
├── recipes-core/images/cps-gateway-image.bb
├── recipes-connectivity/plc-gateway/
│   ├── plc-gateway_1.0.bb
│   └── files/plc-gateway.service
├── recipes-kernel/linux/
│   ├── linux-yocto_%.bbappend          # or the BSP's kernel recipe name
│   └── files/preempt-rt.cfg
└── wic/cps-gateway.wks
```

`conf/layer.conf` (set the compatible series to the release name you use, for example `scarthgap`):

```text
BBPATH .= ":${LAYERDIR}"
BBFILES += "${LAYERDIR}/recipes-*/*/*.bb ${LAYERDIR}/recipes-*/*/*.bbappend"
BBFILE_COLLECTIONS += "cps"
BBFILE_PATTERN_cps = "^${LAYERDIR}/"
BBFILE_PRIORITY_cps = "6"
LAYERDEPENDS_cps = "core"
LAYERSERIES_COMPAT_cps = "scarthgap"
```

#### Application Recipe

A recipe building a CMake-based daemon and installing a systemd service. The source-directory and unpack-directory variables (`S`, `WORKDIR`, `UNPACKDIR`) changed in recent releases, so check the migration notes for yours.

```text
SUMMARY = "MQTT to Modbus gateway daemon"
DESCRIPTION = "Bridges Modbus field devices to an MQTT broker."
LICENSE = "MIT"
LIC_FILES_CHKSUM = "file://${COMMON_LICENSE_DIR}/MIT;md5=0835ade698e0bcf8506ecda2f7b4f302"

SRC_URI = "git://git.example.com/plc-gateway.git;protocol=https;branch=main \
           file://plc-gateway.service"
SRCREV = "0123456789abcdef0123456789abcdef01234567"
PV = "1.0+git"

S = "${WORKDIR}/git"        # newer releases: check the S / UNPACKDIR migration notes

DEPENDS = "mosquitto"

inherit cmake systemd

SYSTEMD_SERVICE:${PN} = "plc-gateway.service"
SYSTEMD_AUTO_ENABLE = "enable"

do_install:append() {
    install -d ${D}${systemd_system_unitdir}
    install -m 0644 ${WORKDIR}/plc-gateway.service ${D}${systemd_system_unitdir}/
}

FILES:${PN} += "${systemd_system_unitdir}/plc-gateway.service"
```

- `LIC_FILES_CHKSUM` makes the build fail when license text changes, which protects compliance.
- `DEPENDS` is a build-time dependency (headers and libraries in the recipe sysroot). `RDEPENDS:${PN}` is a runtime package dependency (shared-library dependencies are usually detected automatically).
- Pin `SRCREV` to an immutable commit for reproducibility. Avoid `AUTOREV` in production.

#### Image Recipe

```text
SUMMARY = "CPS edge gateway image"
LICENSE = "MIT"

inherit core-image

IMAGE_FEATURES += "ssh-server-openssh read-only-rootfs"
IMAGE_INSTALL:append = " plc-gateway mosquitto chrony"
IMAGE_FSTYPES = "wic.bz2"
WKS_FILE = "cps-gateway.wks"
```

Development-only conveniences such as the `debug-tweaks` image feature (empty root password and similar; newer releases split it into finer-grained features) must not reach production images.

#### Machine Configuration

Key variables in `conf/machine/<name>.conf` (values are illustrative and board-specific):

| Variable | Purpose |
| --- | --- |
| `MACHINE_FEATURES` | Hardware capabilities (`usbhost`, `wifi`, `serial`, ...) |
| `KERNEL_IMAGETYPE`, `KERNEL_DEVICETREE` | Kernel image format and DTBs to build |
| `PREFERRED_PROVIDER_virtual/kernel`, `PREFERRED_PROVIDER_virtual/bootloader` | Which recipe provides kernel and bootloader |
| `UBOOT_MACHINE` | U-Boot board configuration target |
| `SERIAL_CONSOLES` | Serial getty and console configuration |
| `IMAGE_FSTYPES`, `WKS_FILE` | Default image formats and disk layout |

Most projects start from a vendor BSP layer's machine and extend it rather than writing a machine file from scratch.

#### Kernel Customization with Fragments

`recipes-kernel/linux/linux-yocto_%.bbappend` (the recipe name depends on the BSP):

```text
FILESEXTRAPATHS:prepend := "${THISDIR}/files:"
SRC_URI += "file://preempt-rt.cfg"
```

`files/preempt-rt.cfg` (valid only if the selected kernel supports these options):

```text
CONFIG_PREEMPT_RT=y
CONFIG_NO_HZ_FULL=y
CONFIG_CPU_FREQ_DEFAULT_GOV_PERFORMANCE=y
```

Workflow helpers: `bitbake -c menuconfig virtual/kernel` and `bitbake -c diffconfig virtual/kernel` produce a fragment from interactive changes. Verify the effective configuration in the kernel work directory after the build.

#### Disk Layout with wic

An A/B layout for eMMC (the bootimg plugin and partition details are board-specific):

```text
part /boot --source bootimg-partition --ondisk mmcblk0 --fstype=vfat --label boot --active --align 4096 --size 64
part /     --source rootfs --ondisk mmcblk0 --fstype=ext4 --label rootA --align 4096 --size 512
part       --ondisk mmcblk0 --fstype=ext4 --label rootB --align 4096 --size 512
part /data --ondisk mmcblk0 --fstype=ext4 --label data  --align 4096 --size 1024
bootloader --ptable msdos
```

#### Everyday Commands

| Command | Purpose |
| --- | --- |
| `bitbake <recipe>` / `bitbake -c <task> <recipe>` | Build a recipe or run a single task |
| `bitbake -c cleansstate <recipe>` | Remove a recipe's build output and cached sstate |
| `bitbake -c devshell <recipe>` | Shell in the recipe's build environment |
| `bitbake -e <recipe> | grep ^VAR=` | Show the final value of a variable |
| `bitbake-layers show-recipes`, `show-appends`, `show-overlayed` | Inspect which metadata is active |
| `bitbake-diffsigs`, `bitbake -S printdiff` | Explain why a task was rebuilt |
| `devtool add`, `devtool modify`, `devtool upgrade`, `devtool finish` | Create or modify recipes with a managed workspace |
| `bitbake -c populate_sdk <image>` | Build an installable cross SDK |
| `runqemu qemux86-64` | Boot a QEMU machine image for testing |
| `oe-pkgdata-util` | Query which package provides a file |

Tools such as `kas` (YAML-based, reproducible layer-and-configuration checkout) are widely used to make Yocto builds declarative and CI-friendly.

#### Licensing, SBOM, and CVE Tracking

- License information is collected per recipe, and images can ship license manifests. Options such as `COPY_LIC_MANIFEST` and `COPY_LIC_DIRS`, and the `archiver` class, support compliance deliverables.
- SBOM generation uses SPDX output from OE-Core classes (for example `create-spdx`). The SPDX version and class names differ by release [Unverified: check your release's documentation].
- The `cve-check` class reports known CVEs for the packages in an image. Newer releases are moving toward SPDX-based vulnerability tooling, so confirm which mechanism your release recommends. CVE matching is data-driven and can produce false positives and false negatives, so treat it as triage input rather than proof.

### Build System Practices for Reproducibility and CI

- **Pin everything:** release tags or commit hashes for every layer and for every `SRCREV`.
- **Cache:** shared download mirror and sstate mirror (`SSTATE_MIRRORS` and, in newer releases, hash equivalence servers) for Yocto. Buildroot uses `BR2_DL_DIR` and `BR2_CCACHE`.
- **Offline builds:** verify that a clean checkout builds with the network disabled, using a populated download mirror. This is an important supply-chain resilience test.
- **Clean builds in CI:** perform periodic clean-cache builds to catch hidden reliance on stale cached state.
- **Reproducible output:** both projects aim for reproducible builds (bit-identical output for identical inputs), but completeness depends on packages and release. Compare image hashes from two independent builds to check.
- **Test images:** boot them in QEMU or hardware-in-the-loop rigs (Yocto has `ptest` and `testimage` frameworks; Buildroot has a runtime test infrastructure).

### Updates, Security, and Lifecycle

#### Over-the-Air Updates with A/B Slots

Field updates must survive power loss and bad images. A/B (dual-slot) update keeps two root filesystem slots. The update is written to the inactive slot, the bootloader is told to try it once, and a health check commits or rolls back.

```mermaid
stateDiagram-v2
    [*] --> RunningA
    RunningA --> Downloading: update available
    Downloading --> InstallingB: image verified
    Downloading --> RunningA: verification failed
    InstallingB --> BootTrialB: mark B as next boot
    BootTrialB --> RunningB: health check passed, commit B
    BootTrialB --> RunningA: boot failure or watchdog, rollback
    RunningB --> Downloading: next update installs into A
```

Flash capacity needed for an A/B scheme is

$$S_{flash} \ge S_{boot} + 2\,S_{rootfs} + S_{data} + S_{reserve}$$

**Example**

With $S_{boot} = 64$ MB, $S_{rootfs} = 512$ MB, $S_{data} = 1024$ MB: the partitions total $64 + 2 \times 512 + 1024 = 2112$ MB. Adding a 10 % reserve gives about 2323 MB, so a 4 GB device fits with room for growth.

Common update frameworks: **RAUC**, **SWUpdate**, **Mender**, and **OSTree**-based systems (filesystem-level delta updates). Layers for several exist for Yocto, and Buildroot has packages for RAUC, SWUpdate, and Mender's client. Each uses signed update bundles. Check bootloader integration requirements (environment handling, boot counters) for your board.

#### Hardening Checklist

- **Secure boot chain:** immutable boot ROM, signed bootloader and FIT image, and (where supported) a hardware root of trust. Add **dm-verity** for read-only root integrity, and optionally IMA or a TPM/TEE for measurement and key storage. Capabilities are SoC-specific.
- **Minimize the image:** remove unused packages, shells, compilers, and debug tools from production images.
- **Compiler hardening:** Poky enables hardening flags by default (PIE, stack protector, `_FORTIFY_SOURCE`, RELRO). Buildroot exposes similar options (`BR2_RELRO_FULL`, `BR2_SSP_*`, `BR2_FORTIFY_SOURCE_*`; verify exact symbols in `menuconfig`).
- **Accounts and services:** no default passwords, SSH key authentication only, disable unused network services, apply systemd sandboxing directives.
- **Debug interfaces:** lock JTAG/SWD and disable serial login consoles in production, following the SoC vendor's procedure (some lock states are irreversible).
- **Network exposure:** industrial standards such as IEC 62443 (including its secure development lifecycle part) and regulations such as the EU Cyber Resilience Act emphasize SBOMs, vulnerability handling, and update capability. Treat your build system's SBOM and CVE outputs as inputs to that process.
- **Kernel hardening:** enable relevant hardening options and restrict `/dev/mem` and module loading where not needed.

#### Long-Term Maintenance

Industrial products commonly live ten years or more. Plan for this by choosing LTS releases of the kernel, Yocto, or Buildroot. Track upstream security fixes, keep a rebuildable archive of all sources and build inputs, and decide ahead of time how you will backport fixes once your chosen release leaves upstream support.

### Industry 4.0 Integration

| Need | Common embedded Linux building blocks |
| --- | --- |
| Messaging to IT/cloud | MQTT (Mosquitto, Eclipse Paho), AMQP, HTTPS/REST |
| Industrial interoperability | OPC UA (open62541 and other stacks) |
| Fieldbus and device protocols | Modbus (libmodbus), CANopen and J1939 over SocketCAN, EtherCAT masters (for example the IgH master or SOEM), PROFINET stacks |
| Time synchronization | `chrony` (NTP), `linuxptp` (`ptp4l`, `phc2sys`) for IEEE 1588 PTP |
| Deterministic Ethernet | Time-Sensitive Networking features through the kernel traffic control and NIC driver support (hardware dependent) |
| Edge logic and dashboards | Node-RED, containers (Podman, Docker, containerd), lightweight Kubernetes distributions |
| Heterogeneous control | remoteproc, RPMsg, OpenAMP with a microcontroller core for hard real-time loops |
| Device management | RAUC, SWUpdate, Mender, or vendor platforms with remote attestation |

Containers on an embedded Linux host isolate applications and simplify deployment of third-party or partner workloads, at the cost of extra storage, memory, and a larger attack surface to maintain. The Yocto layer `meta-virtualization` and Buildroot container packages provide runtimes.

**Key Points**

- For safety-critical functions (for example machine guarding), a general-purpose Linux kernel is generally not the sole safety mechanism. Safety functions are commonly placed on certified controllers or safety MCUs, with Linux handling non-safety coordination. Safety certification of Linux-based systems is an active and demanding area (for example the ELISA project), and the required evidence depends on the standard and integrity level.
- Keep the real-time control path (I/O, control loop) separate from the networked, frequently updated application path, either by core isolation, a coprocessor, or both.

### Debugging and Observability on the Target

| Tool | Use |
| --- | --- |
| Serial console and `dmesg` | First line of diagnosis for boot and driver issues |
| `journalctl`, `systemd-analyze blame` / `critical-chain` | Service logs and boot-time analysis |
| `gdbserver` with cross `gdb` | Remote debugging of applications |
| `strace`, `ltrace` | System call and library call tracing |
| `perf`, `ftrace`, `trace-cmd` | CPU profiling and scheduler, interrupt, and latency tracing |
| Core dumps with `addr2line` | Post-mortem analysis using the unstripped binaries kept from the build |
| `devmem`, `i2cdetect`, `can-utils` | Register, bus, and fieldbus inspection |
| JTAG/SWD probes, `kgdb` | Low-level and kernel debugging on the bench |

Always archive the unstripped binaries, kernel `vmlinux`, and map files for each released image. Without them, field crash reports cannot be symbolized.

### Troubleshooting

| Symptom | Likely causes | Actions |
| --- | --- | --- |
| `VFS: Unable to mount root fs` | Wrong `root=`, missing storage or filesystem driver in the kernel, missing `rootwait` | Verify the bootargs and DTB, confirm the driver is built in (`=y`), check the partition table |
| No output after "Starting kernel ..." | Wrong `console=`, DTB mismatch, serial not enabled in DTB | Add `earlycon`, verify DTB and kernel versions match |
| Program exists but "not found" when executed | Binary built for a different C library or missing dynamic loader | Check `readelf -l` for the interpreter, rebuild with the image's toolchain |
| Buildroot package not rebuilt after edits | Buildroot does not track source changes for extracted packages | `make <pkg>-rebuild`, or use `<PKG>_OVERRIDE_SRCDIR` for local development |
| Changed Buildroot config behaves inconsistently | Partial rebuild after a core option change | Run `make clean` and rebuild |
| Yocto QA error `installed-vs-shipped` | Files installed but not in any `FILES:` pattern | Add patterns to `FILES:${PN}` or remove the files in `do_install` |
| Yocto `LIC_FILES_CHKSUM` mismatch | License text changed upstream | Review the new license, then update the checksum |
| Yocto change seems ignored | Wrong override syntax for the release, or layer priority and append ordering | Check with `bitbake -e`, `bitbake-layers show-appends` |
| Yocto fetch fails | Unreachable upstream, unpinned or deleted revision, offline build | Populate a source mirror, pin `SRCREV`, check `BB_NO_NETWORK` |
| Intermittent boot failure after power loss | Writable root filesystem corruption | Read-only root, separate data partition, filesystem check policy, A/B rollback |
| Latency spikes under load | Frequency scaling, shared IRQ or cache contention, non-RT kernel, page faults | Use PREEMPT_RT, isolate cores, lock memory, re-measure with cyclictest |
| Root filesystem too large | Unnecessary packages, debug symbols | Inspect with `du` and build reports, drop packages, use SquashFS or EROFS compression |

### Decision Guide

- Choose **Buildroot** when the product is a single device family, the team wants a small and fast-to-understand build, the image is replaced as a whole, and the SoC vendor provides a Buildroot-compatible board support.
- Choose **Yocto** when the vendor ships a Yocto BSP, you maintain multiple products or variants from shared metadata, you need package feeds, SDKs, extensive license and SBOM tooling, or long-lived multi-team workflows.
- Consider a **Debian-based** build flow when the team prefers a familiar package ecosystem and Debian's security-update process over minimal size.
- Use an **RTOS or bare-metal core** (possibly on the same SoC) for hard real-time loops, and keep Linux for connectivity, UI, and higher-level logic.

**Conclusion**

Embedded Linux for CPS and Industry 4.0 is an engineering discipline that spans boot firmware, kernel and device tree configuration, a minimal and often read-only root filesystem, real-time tuning, and a secure update and maintenance process. Buildroot gives a compact, approachable path to a custom image, while the Yocto Project provides a layered, cache-driven system suited to product families and vendor-supported BSPs. In both cases, pinned sources, reproducible builds, measured latency, hardened images, and a rollback-capable update mechanism matter more than the choice of tool. Commands, option names, and supported features vary between releases and hardware, so verify them against the documentation for the versions and boards in use.

**Related Topics**

- U-Boot internals: SPL, FIT images, verified boot, and environment-based A/B logic
- Linux device driver development: platform drivers, IIO, regmap, and device tree bindings
- PREEMPT_RT internals, Xenomai and dual-kernel approaches, and latency analysis methodology
- Heterogeneous multicore design with remoteproc, RPMsg, and OpenAMP
- dm-verity, IMA, TPM, and TEE-based secure boot and attestation
- Update frameworks in depth: RAUC, SWUpdate, Mender, and OSTree
- Yocto advanced topics: custom distros, multiconfig, SDK and eSDK workflows, hash equivalence, and `kas`
- SBOM, SPDX, CycloneDX, and vulnerability management for embedded products
- Containers and orchestration at the industrial edge
- Time-Sensitive Networking, PTP, and deterministic Ethernet on Linux
- Functional safety and Linux: IEC 61508, ISO 26262, and the ELISA project
- Hardware-in-the-loop test automation for embedded Linux images