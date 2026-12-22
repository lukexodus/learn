## Operating Systems and Linux Fundamentals


### Overview

An operating system (OS) is the software layer that manages hardware resources (CPU, memory, storage, I/O devices) and provides abstractions (processes, files, sockets) to applications. In Cyber-Physical Systems (CPS) and Industry 4.0, operating systems appear at every tier: real-time operating systems (RTOS) on microcontrollers, embedded Linux on programmable logic controllers (PLCs) and gateways, and server Linux in edge clusters and the cloud.

Linux dominates the gateway, edge, and cloud tiers because it is open source, portable across architectures (ARM, x86-64, RISC-V), highly configurable, and supported by a large driver and tooling ecosystem. Its real-time capabilities (PREEMPT_RT) and container support make it suitable for industrial workloads.

**Key Points**

- The OS enforces isolation (processes, users, memory protection) and multiplexes shared hardware.
- General-purpose Linux is optimized for throughput and fairness, not hard deadlines. Deterministic control requires a real-time configuration or a dedicated RTOS.
- Commands, paths, and defaults vary by distribution, kernel version, and configuration. Examples assume a recent mainstream distribution with systemd and GNU coreutils.

### OS Roles Across the CPS Stack

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 320" width="760" height="320" font-family="sans-serif" font-size="13">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold">Operating Systems by CPS Tier (svg_diagram)</text>
<rect x="30" y="50" width="220" height="120" fill="#fff4e6" stroke="#e8590c" rx="6" />
<text x="140" y="76" text-anchor="middle" font-weight="bold">Field / Microcontroller</text>
<text x="140" y="102" text-anchor="middle">Bare metal or RTOS</text>
<text x="140" y="122" text-anchor="middle">FreeRTOS, Zephyr</text>
<text x="140" y="142" text-anchor="middle">Hard real-time, KB of RAM</text>
<rect x="270" y="50" width="220" height="120" fill="#e6fcf5" stroke="#0ca678" rx="6" />
<text x="380" y="76" text-anchor="middle" font-weight="bold">Edge / Gateway / PLC</text>
<text x="380" y="102" text-anchor="middle">Embedded Linux, PREEMPT_RT</text>
<text x="380" y="122" text-anchor="middle">Yocto, Buildroot, containers</text>
<text x="380" y="142" text-anchor="middle">Soft to firm real-time</text>
<rect x="510" y="50" width="220" height="120" fill="#e8f0fe" stroke="#3b5bdb" rx="6" />
<text x="620" y="76" text-anchor="middle" font-weight="bold">Server / Cloud</text>
<text x="620" y="102" text-anchor="middle">Server Linux distributions</text>
<text x="620" y="122" text-anchor="middle">Kubernetes, virtual machines</text>
<text x="620" y="142" text-anchor="middle">Throughput and scale</text>
<line x1="250" y1="110" x2="270" y2="110" stroke="#333" stroke-width="2" />
<line x1="490" y1="110" x2="510" y2="110" stroke="#333" stroke-width="2" />
<rect x="30" y="210" width="700" height="80" fill="#f8f9fa" stroke="#495057" rx="6" />
<text x="380" y="240" text-anchor="middle" font-weight="bold">Common OS services</text>
<text x="380" y="265" text-anchor="middle">Scheduling | Memory management | File systems | Device drivers | Networking | Security</text>
</svg>

### Core OS Concepts

#### Kernel, User Space, and System Calls

The **kernel** runs in a privileged CPU mode and directly controls hardware. Applications run in **user space** with restricted privileges. When an application needs a kernel service (open a file, send a packet), it issues a **system call**, which switches into kernel mode, performs the operation, and returns.

```mermaid
flowchart TB
    A[User applications] --> B[C library: glibc / musl]
    B --> C[System call interface]
    subgraph Kernel_Space
        C --> D[Process scheduler]
        C --> E[Memory manager]
        C --> F[Virtual file system]
        C --> G[Network stack]
        F --> H[Device drivers]
        G --> H
    end
    H --> I[Hardware: CPU, RAM, disk, NIC, GPIO]
```

Kernel architectures:

| Type | Description | Example |
| --- | --- | --- |
| Monolithic | Most services run in one kernel address space | Linux |
| Microkernel | Minimal kernel, services in user space | QNX, seL4 |
| Hybrid | Mix of both approaches | Windows NT, macOS (XNU) |

Linux is monolithic but modular: drivers can be loaded as kernel modules at runtime (`lsmod`, `modprobe`).

#### Observing System Calls

```bash
strace -e trace=openat,read,write cat /etc/hostname
```

`strace` prints each system call a process makes, which is useful for debugging permission errors, missing files, and unexpected I/O in field software.

#### Processes and Threads

A **process** is a running program with its own virtual address space, file descriptors, and credentials. A **thread** is a schedulable unit of execution that shares its process's address space. In Linux, both are represented as *tasks*.

Process states include running, runnable (ready), sleeping (interruptible or uninterruptible), stopped, and zombie (terminated, awaiting parent `wait`).

```bash
ps aux --sort=-%cpu | head -5     # top CPU consumers
ps -eLf | head                    # show threads
pstree -p                         # process hierarchy
```

Process creation on Unix uses `fork()` (duplicate the process) followed by `exec()` (replace the image with a new program).

```c
#include <stdio.h>
#include <stdlib.h>
#include <sys/wait.h>
#include <unistd.h>

int main(void) {
    pid_t pid = fork();
    if (pid < 0) { perror("fork"); return EXIT_FAILURE; }
    if (pid == 0) {                       /* child */
        execlp("echo", "echo", "child running", (char *)NULL);
        perror("execlp");                 /* reached only if exec fails */
        _exit(127);
    }
    int status;
    waitpid(pid, &status, 0);             /* parent reaps the child */
    printf("child exited with %d\n", WEXITSTATUS(status));
    return 0;
}
```

**Output**

```text
child running
child exited with 0
```

Failing to call `wait` leaves zombie processes, which is a common defect in long-running gateway daemons.

#### Inter-Process Communication (IPC)

| Mechanism | Characteristics | CPS use |
| --- | --- | --- |
| Pipes / FIFOs | Byte streams, simple | Shell pipelines, log forwarding |
| Unix domain sockets | Local, bidirectional, credential passing | Local service APIs |
| Shared memory | Fastest, needs synchronization | High-rate sensor buffers |
| Message queues (POSIX) | Discrete messages, priorities | Task-to-task commands |
| Signals | Asynchronous notifications | Shutdown, reload |
| Network sockets | Cross-host | MQTT, OPC UA, Modbus/TCP |

```python
import os

r, w = os.pipe()
if os.fork() == 0:                # child writes
    os.close(r)
    os.write(w, b"sensor=24.5\n")
    os._exit(0)
os.close(w)                       # parent reads
print(os.read(r, 64).decode().strip())
os.wait()
```

**Output**

```text
sensor=24.5
```

### CPU Scheduling

The scheduler decides which runnable task gets the CPU. Key metrics are throughput, turnaround time, response time, fairness, and, in CPS, **deadline adherence** and **latency jitter**.

| Policy | Idea | Notes |
| --- | --- | --- |
| FCFS | Run in arrival order | Simple, long jobs delay others |
| Round robin | Fixed time slices | Fair, good response for interactive tasks |
| Priority | Highest priority runs first | Risk of starvation |
| Earliest Deadline First | Nearest deadline first | Optimal for single-CPU preemptive independent tasks |
| Rate Monotonic | Shorter period gets higher priority | Static priorities, common in RTOS |

For periodic tasks under Rate Monotonic scheduling, the Liu and Layland utilization bound gives a sufficient (not necessary) schedulability test:

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

Here $C_i$ is the worst-case execution time and $T_i$ the period of task $i$. As $n \to \infty$ the bound approaches $\ln 2 \approx 0.693$. It assumes independent, preemptible tasks with deadlines equal to periods.

#### Linux Scheduling Classes

| Class | Policies | Use |
| --- | --- | --- |
| Real-time | `SCHED_FIFO`, `SCHED_RR` | Priority-based, run ahead of normal tasks |
| Deadline | `SCHED_DEADLINE` | EDF with runtime, deadline, period parameters |
| Fair (CFS/EEVDF) | `SCHED_OTHER`, `SCHED_BATCH`, `SCHED_IDLE` | General-purpose time sharing |

The default fair scheduler implementation has changed across kernel versions (CFS in earlier releases, EEVDF in newer ones), so tuning knobs vary by version.

```bash
chrt -f 80 ./control_loop          # run with SCHED_FIFO priority 80
chrt -p $$                         # show current shell's policy
taskset -c 2,3 ./control_loop      # pin to CPU cores 2 and 3
nice -n 10 ./batch_job             # lower priority (higher nice value)
```

```c
#define _GNU_SOURCE
#include <sched.h>
#include <stdio.h>

int main(void) {
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0) {
        perror("sched_setscheduler");    /* usually needs root or CAP_SYS_NICE */
        return 1;
    }
    /* time-critical loop here */
    return 0;
}
```

A runaway `SCHED_FIFO` task can starve the rest of the system. Linux includes RT throttling (`/proc/sys/kernel/sched_rt_runtime_us`) as a safeguard, and its default behavior may vary by kernel and configuration.

#### Real-Time Linux (PREEMPT_RT)

Standard Linux has non-preemptible kernel sections that add latency. The PREEMPT_RT patch set makes most kernel code preemptible, converts spinlocks to sleeping locks with priority inheritance, and runs interrupt handlers as threads. Recent mainline kernels have integrated PREEMPT_RT support, though availability depends on kernel version and build options.

Measuring latency is essential rather than assumed:

```bash
sudo cyclictest -m -p 90 -i 200 -l 100000 -q
```

`cyclictest` (from the rt-tests package) reports minimum, average, and maximum wake-up latency. Achievable worst-case latency depends heavily on hardware, firmware (SMI), power management, and workload, so results should be validated on the target system under load [Inference].

Common tuning practices: isolate cores (`isolcpus`, `nohz_full`), disable deep C-states, lock memory (`mlockall`), pre-fault stacks and heaps, and avoid page faults and dynamic allocation in the real-time path.

```c
#include <sys/mman.h>
#include <stdio.h>

int rt_prepare(void) {
    if (mlockall(MCL_CURRENT | MCL_FUTURE) != 0) {
        perror("mlockall");
        return -1;
    }
    return 0;
}
```

### Memory Management

#### Virtual Memory

Each process sees a private virtual address space. The memory management unit (MMU) translates virtual addresses to physical addresses using page tables. Pages (commonly 4 KiB) are the unit of mapping. Benefits are isolation, the ability to over-commit memory, memory-mapped files, and shared libraries.

A virtual address is split into a page number and an offset. With page size $2^k$ bytes:

$$\text{physical address} = \text{frame}(\lfloor va / 2^k \rfloor) \cdot 2^k + (va \bmod 2^k)$$

The Translation Lookaside Buffer (TLB) caches recent translations. A miss triggers a page-table walk, and a missing mapping triggers a **page fault**.

| Fault type | Meaning | Cost |
| --- | --- | --- |
| Minor | Page in memory, mapping missing | Microseconds |
| Major | Page must be read from disk | Milliseconds |
| Invalid | Illegal access | Delivers `SIGSEGV` |

Major page faults are a significant source of latency spikes, which is why real-time code locks its memory.

```bash
free -h                            # memory summary
cat /proc/meminfo | head           # detailed counters
cat /proc/$$/maps | head           # this shell's address space
vmstat 1 5                         # paging and swap activity
```

#### Swap, Caches, and the OOM Killer

Linux uses spare RAM as a page cache for files. When memory is exhausted, it reclaims cache, may swap anonymous pages, and finally invokes the **Out-Of-Memory (OOM) killer**, which terminates processes to recover memory. Embedded and industrial deployments frequently disable swap on flash media to reduce wear and avoid latency, and may set memory limits with cgroups.

```bash
cat /proc/sys/vm/swappiness
dmesg | grep -i "out of memory"
```

### File Systems and Storage

#### Everything Is a File

Unix exposes many resources through the file interface: regular files, directories, devices, pipes, and sockets. The Virtual File System (VFS) layer lets one API work across ext4, XFS, Btrfs, tmpfs, and network file systems.

Standard directory layout (Filesystem Hierarchy Standard, with distribution variations):

| Path | Purpose |
| --- | --- |
| `/bin`, `/usr/bin` | User executables |
| `/sbin`, `/usr/sbin` | System administration executables |
| `/etc` | System-wide configuration |
| `/var` | Variable data: logs, spool, caches |
| `/home` | User home directories |
| `/dev` | Device nodes |
| `/proc`, `/sys` | Kernel and hardware information (virtual) |
| `/tmp` | Temporary files |
| `/opt` | Optional third-party software |

#### Inodes, Links, and Permissions

An **inode** stores file metadata (owner, mode, size, timestamps, data block pointers) but not the file name. Directory entries map names to inodes. A **hard link** is an additional name for the same inode. A **symbolic link** is a separate file containing a path.

```bash
ls -li file.txt
ln file.txt hard.txt
ln -s file.txt soft.txt
stat file.txt
```

Permissions have three classes (user, group, other) and three bits (read 4, write 2, execute 1):

$$\text{mode} = 4r + 2w + 1x \quad \text{per class}$$

So `chmod 750 script.sh` gives the owner read/write/execute (7), the group read/execute (5), and others nothing (0).

```bash
chmod 750 script.sh
chown plc:automation config.yaml
umask 027
```

Special bits: setuid (`4000`), setgid (`2000`), and sticky (`1000`). Setuid binaries run with the file owner's privileges and are a common privilege-escalation surface, so they should be minimized.

#### Block Devices and Mounting

```bash
lsblk -f                               # block devices and file systems
sudo mount /dev/sdb1 /mnt/data
df -h                                  # usage per mount
du -sh /var/log/*                      # usage per directory
findmnt                                # mount tree
```

Persistent mounts are declared in `/etc/fstab`:

```text
UUID=1234-ABCD  /data  ext4  defaults,noatime  0  2
```

Flash media considerations for embedded devices: prefer flash-aware file systems (for example F2FS, or UBIFS on raw NAND), reduce write frequency (`noatime`, log rotation, RAM-backed `tmpfs` for volatile data), and consider a read-only root file system with a writable overlay to survive power loss.

### The Linux Shell and Command-Line Toolkit

#### Navigation and File Operations

```bash
pwd; cd /var/log; ls -lah
cp -a src/ dst/                 # copy preserving attributes
mv old.log archive/
rm -i unwanted.txt              # interactive delete
mkdir -p /opt/app/{bin,conf,log}
```

#### Text Processing

```bash
grep -rn "ERROR" /var/log/app/          # search recursively with line numbers
grep -E "temp=[0-9]+" sensor.log | wc -l
awk '{sum += $3} END {print sum/NR}' readings.txt   # mean of column 3
sed -n '10,20p' sensor.log              # print lines 10-20
sort -k2 -n data.txt | uniq -c
cut -d, -f1,3 data.csv
tail -f /var/log/syslog                 # follow a log
```

#### Redirection and Pipes

| Syntax | Meaning |
| --- | --- |
| `cmd > file` | Overwrite stdout to file |
| `cmd >> file` | Append stdout |
| `cmd 2> err.log` | Redirect stderr |
| `cmd > out.log 2>&1` | Both streams to one file |
| `cmd1 | cmd2` | Pipe stdout to next command |
| `cmd < file` | Read stdin from file |

```bash
journalctl -u gateway.service --since "1 hour ago" | grep -i timeout | tail -20
```

#### Shell Scripting

```bash
#!/usr/bin/env bash
set -euo pipefail          # exit on error, unset variable, or pipe failure

LOG=/var/log/health.log
THRESH=90

usage=$(df --output=pcent /data | tail -1 | tr -dc '0-9')

if (( usage > THRESH )); then
    echo "$(date -Is) disk ${usage}% full" >> "$LOG"
    exit 1
fi
echo "disk ok (${usage}%)"
```

Best practices: quote variable expansions (`"$var"`), use `set -euo pipefail` (understanding its edge cases), validate inputs, use `shellcheck` for static analysis, and avoid parsing `ls` output.

### Users, Permissions, and Security

#### Access Control Model

Linux uses discretionary access control (DAC) by user ID (UID) and group ID (GID). UID 0 (root) bypasses most checks. **Capabilities** split root's power into fine-grained privileges (for example `CAP_NET_BIND_SERVICE`, `CAP_SYS_NICE`), enabling least privilege.

```bash
id                                   # current identity
sudo -l                              # allowed sudo commands
getcap /usr/bin/ping                 # file capabilities
sudo setcap cap_sys_nice+ep ./control_loop
```

Mandatory access control (MAC) frameworks such as SELinux and AppArmor confine processes independent of ownership. Availability depends on the distribution.

#### Hardening Checklist for Industrial Hosts

- Run services as dedicated non-root users with minimal capabilities.
- Disable unused services (`systemctl disable --now <unit>`) and close unneeded ports (`ss -tulpn` to audit).
- Use SSH keys, disable password and root login (`PermitRootLogin no`), and restrict by network.
- Keep the kernel and packages patched, balancing patch cadence against plant change-control and validation requirements.
- Enable a host firewall (`nftables` or `ufw`) with a default-deny inbound policy.
- Use read-only root file systems, secure boot, and signed updates where the platform supports them.
- Centralize logs and enable auditing (`auditd`).

```bash
ss -tulpn                            # listening sockets and owning processes
sudo nft list ruleset                # active firewall rules
```

Industrial networks often follow the IEC 62443 series of standards for security requirements. Compliance details depend on scope and certification level.

### Service Management with systemd

`systemd` is the init system and service manager on most mainstream distributions. It starts services in dependency order, supervises them, and captures their logs. Minimal embedded builds may use BusyBox init or other alternatives instead.

```ini
# /etc/systemd/system/gateway.service
[Unit]
Description=Industrial data gateway
After=network-online.target
Wants=network-online.target

[Service]
Type=simple
User=gateway
Group=gateway
ExecStart=/opt/gateway/bin/gateway --config /etc/gateway/conf.yaml
Restart=on-failure
RestartSec=5
WatchdogSec=30
MemoryMax=512M
NoNewPrivileges=true
ProtectSystem=strict
ReadWritePaths=/var/lib/gateway

[Install]
WantedBy=multi-user.target
```

```bash
sudo systemctl daemon-reload
sudo systemctl enable --now gateway.service
systemctl status gateway.service
journalctl -u gateway.service -f
```

`WatchdogSec` requires the service to send periodic keep-alive notifications (`sd_notify`). If it stops, systemd restarts it, which is a useful liveness mechanism for unattended CPS nodes. For hardware-level recovery, a hardware watchdog timer (`/dev/watchdog`) can reset the whole system if software hangs.

```mermaid
flowchart LR
    A[Firmware / bootloader] --> B[Kernel + initramfs]
    B --> C[systemd PID 1]
    C --> D[sysinit.target]
    D --> E[network-online.target]
    E --> F[gateway.service]
    F --> G[multi-user.target]
```

### Devices, Drivers, and Hardware Access

#### Device Nodes and Kernel Interfaces

Drivers expose hardware through `/dev` nodes (character and block devices), `/sys` (device attributes), and `/proc`. Serial ports (`/dev/ttyS*`, `/dev/ttyUSB*`), I2C (`/dev/i2c-*`), SPI (`/dev/spidev*`), and GPIO character devices (`/dev/gpiochip*`) are common in CPS.

```bash
ls -l /dev/ttyUSB0
dmesg | tail                          # driver messages after plugging a device
lsusb; lspci                          # enumerate USB and PCI devices
udevadm info -a -n /dev/ttyUSB0       # device attributes for udev rules
i2cdetect -y 1                        # scan an I2C bus (i2c-tools)
gpioinfo                              # list GPIO lines (libgpiod)
```

A udev rule creates stable names for devices regardless of enumeration order:

```text
# /etc/udev/rules.d/99-plc.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", SYMLINK+="plc0", GROUP="dialout", MODE="0660"
```

The vendor and product IDs above are illustrative. Use `udevadm info` to read your own device's values.

#### Reading a Serial Device in C

```c
#include <fcntl.h>
#include <stdio.h>
#include <termios.h>
#include <unistd.h>

int open_serial(const char *path) {
    int fd = open(path, O_RDWR | O_NOCTTY);
    if (fd < 0) { perror("open"); return -1; }

    struct termios tio;
    tcgetattr(fd, &tio);
    cfmakeraw(&tio);
    cfsetispeed(&tio, B9600);
    cfsetospeed(&tio, B9600);
    tio.c_cc[VMIN]  = 0;
    tio.c_cc[VTIME] = 10;                 /* 1.0 s read timeout */
    tcsetattr(fd, TCSANOW, &tio);
    return fd;
}
```

#### Reading a Serial Device in Python

```python
import serial      # pyserial: pip install pyserial

with serial.Serial("/dev/plc0", 9600, timeout=1.0) as port:
    port.write(b"READ\r\n")
    print(port.readline().decode(errors="replace").strip())
```

Kernel modules are managed with `lsmod`, `modinfo`, `modprobe`, and `rmmod`. Writing a new driver is a specialized topic, and out-of-tree modules must be rebuilt for each kernel version.

### Networking Fundamentals

Linux implements the TCP/IP stack in the kernel and exposes it through the sockets API.

```bash
ip addr show                          # interfaces and addresses
ip route                              # routing table
ss -tan                               # TCP connections
ping -c 4 192.168.1.10
traceroute 192.168.1.10
sudo tcpdump -i eth0 port 502 -c 20   # capture Modbus/TCP traffic
```

```python
import socket

srv = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
srv.setsockopt(socket.SOL_SOCKET, socket.SO_REUSEADDR, 1)
srv.bind(("0.0.0.0", 9000))
srv.listen()
conn, addr = srv.accept()
with conn:
    data = conn.recv(1024)
    conn.sendall(b"ACK:" + data)
```

Industrial considerations include network segmentation with VLANs, time synchronization (NTP or PTP via `chrony` and `linuxptp`), and Time-Sensitive Networking (TSN) features where hardware and kernel support exist. TSN support depends on the NIC, driver, and kernel version.

### Virtualization and Containers

| Technology | Isolation mechanism | Overhead | CPS use |
| --- | --- | --- | --- |
| Virtual machine | Hypervisor, separate kernel | Higher | Consolidating legacy and mixed-criticality workloads |
| Container | Shared kernel, namespaces plus cgroups | Low | Deploying gateway and analytics microservices |

Containers rely on two kernel features:

- **Namespaces** isolate views of process IDs, networks, mounts, users, and more.
- **Control groups (cgroups)** limit and account for CPU, memory, and I/O.

```bash
docker run -d --name gw \
  --cpus=1.5 --memory=512m \
  --read-only --cap-drop=ALL \
  -v /var/lib/gw:/data \
  registry.example.com/gateway:1.4.2
```

Containers share the host kernel, so a kernel vulnerability affects every container, and they do not by themselves provide real-time guarantees. Real-time containers require host-level PREEMPT_RT and core isolation. Registry and image names above are placeholders.

### Embedded Linux and RTOS

| Aspect | Embedded Linux | RTOS (FreeRTOS, Zephyr) |
| --- | --- | --- |
| Footprint | Megabytes of RAM and flash | Kilobytes |
| Determinism | Firm to soft real-time (tunable) | Hard real-time |
| MMU | Required (typically) | Optional |
| Ecosystem | Large (networking, file systems, containers) | Smaller, purpose-built |
| Typical hardware | Cortex-A, x86, RISC-V | Cortex-M and similar microcontrollers |

Embedded Linux images are usually built rather than installed. Common build systems are **Yocto/OpenEmbedded** (layered, reproducible, highly customizable) and **Buildroot** (simpler, faster to learn). The main build outputs are a bootloader (for example U-Boot), a kernel, a device tree blob describing hardware, and a root file system.

```mermaid
flowchart LR
    A[Boot ROM] --> B[Bootloader: U-Boot]
    B --> C[Kernel + Device Tree]
    C --> D[Root filesystem]
    D --> E[init / systemd]
    E --> F[Application services]
```

An RTOS example using the FreeRTOS API shows explicit tasks, priorities, and periodic delays:

```c
#include "FreeRTOS.h"
#include "task.h"

static void control_task(void *arg) {
    TickType_t last = xTaskGetTickCount();
    for (;;) {
        /* read sensors, compute control, write actuators */
        vTaskDelayUntil(&last, pdMS_TO_TICKS(10));   /* fixed 10 ms period */
    }
}

int main(void) {
    xTaskCreate(control_task, "ctrl", 512, NULL, configMAX_PRIORITIES - 1, NULL);
    vTaskStartScheduler();
    for (;;) { }
}
```

`vTaskDelayUntil` maintains a fixed period, unlike `vTaskDelay`, which delays relative to the call time and accumulates drift.

### Synchronization and Concurrency Hazards

Shared resources require synchronization primitives: mutexes, semaphores, condition variables, and atomics.

| Hazard | Description |
| --- | --- |
| Race condition | Outcome depends on unsynchronized timing |
| Deadlock | Tasks wait on each other's locks forever |
| Priority inversion | A high-priority task blocked by a low-priority lock holder, worsened by medium-priority preemption |
| Starvation | A task never receives the resource |

Deadlock requires four conditions (mutual exclusion, hold and wait, no preemption, circular wait). Breaking any one prevents it, and a common technique is a global lock ordering.

**Priority inversion** famously affected the Mars Pathfinder mission in 1997. Mitigations are **priority inheritance** and **priority ceiling** protocols, both available for POSIX mutexes:

```c
#include <pthread.h>

pthread_mutex_t lock;

void init_pi_mutex(void) {
    pthread_mutexattr_t attr;
    pthread_mutexattr_init(&attr);
    pthread_mutexattr_setprotocol(&attr, PTHREAD_PRIO_INHERIT);
    pthread_mutex_init(&lock, &attr);
    pthread_mutexattr_destroy(&attr);
}
```

```python
import threading

lock = threading.Lock()
counter = 0

def work():
    global counter
    for _ in range(100_000):
        with lock:
            counter += 1

ts = [threading.Thread(target=work) for _ in range(4)]
[t.start() for t in ts]; [t.join() for t in ts]
print(counter)
```

**Output**

```text
400000
```

### Monitoring, Logging, and Troubleshooting

| Symptom | First tools |
| --- | --- |
| High CPU | `top`, `htop`, `pidstat`, `perf top` |
| Memory pressure | `free -h`, `vmstat`, `smem`, `/proc/meminfo` |
| Disk I/O slow | `iostat -x 1`, `iotop`, `df -h` |
| Network issues | `ss`, `ip`, `tcpdump`, `mtr` |
| Service failing | `systemctl status`, `journalctl -xe` |
| Kernel or driver errors | `dmesg -T`, `journalctl -k` |
| Unknown process behavior | `strace`, `ltrace`, `lsof` |
| Latency spikes | `cyclictest`, `perf sched`, `trace-cmd`, `ftrace` |

```bash
journalctl -p err -b                     # errors since last boot
dmesg -T | tail -30
lsof -i :502                             # who is using Modbus/TCP port
perf stat -- ./control_loop              # hardware counters summary
```

A systematic approach: reproduce, gather logs and metrics, form a hypothesis, change one variable, and verify. For intermittent industrial faults, continuous metrics collection (for example node exporters with a time-series database) provides the history needed for root-cause analysis.

### Package Management and Reproducibility

| Family | Tools |
| --- | --- |
| Debian/Ubuntu | `apt`, `dpkg` |
| RHEL/Fedora | `dnf`, `rpm` |
| Arch | `pacman` |
| Alpine (containers, embedded) | `apk` |

```bash
sudo apt update && sudo apt install --only-upgrade openssl
apt-cache policy nginx
dpkg -L nginx | head
```

For industrial fleets, reproducibility matters: pin versions, use immutable images or image-based updates (A/B partitions with rollback), and maintain a software bill of materials (SBOM). Unattended upgrades on production control systems should follow change-management policy rather than being enabled by default.

### Best Practices Summary

- Match the OS to the timing requirement: RTOS for hard deadlines, PREEMPT_RT Linux for firm real-time, standard Linux for supervisory and analytics tasks.
- Measure latency under realistic load rather than relying on configuration alone.
- Lock memory, pin critical threads to isolated cores, and avoid page faults and dynamic allocation in real-time paths.
- Apply least privilege: dedicated users, capabilities, MAC policies, and minimal exposed services.
- Run services under systemd with restart policies, resource limits, and watchdogs.
- Protect flash storage from wear and power loss with read-only roots, `tmpfs` for volatile data, and journaling or flash-aware file systems.
- Use version-controlled, reproducible builds and image-based updates with rollback.
- Centralize logs and metrics so intermittent faults can be analyzed after the fact.
- Test scripts with `shellcheck`, and use `set -euo pipefail` deliberately.

**Conclusion**

Operating systems provide the resource management, isolation, and hardware abstraction on which every CPS layer depends. Linux offers a flexible, widely supported platform spanning embedded gateways to cloud infrastructure, and its real-time extensions, container support, and mature tooling make it well suited to Industry 4.0 workloads. Understanding processes, scheduling, memory, file systems, permissions, services, and device access, along with the boundary between Linux and RTOS capabilities, enables engineers to choose, configure, secure, and troubleshoot the right platform for each tier of a cyber-physical system.

**Related Topics**

- Real-Time Operating Systems: FreeRTOS, Zephyr, and VxWorks internals
- Yocto Project and Buildroot for custom embedded Linux images
- Linux kernel modules and device driver development
- Device tree and board bring-up
- Container orchestration at the edge (Kubernetes, K3s)
- Linux security modules: SELinux and AppArmor
- Time synchronization: NTP, PTP, and Time-Sensitive Networking
- Hypervisors and mixed-criticality systems
- Secure boot, trusted platform modules, and over-the-air update frameworks
- Observability: metrics, tracing, and eBPF