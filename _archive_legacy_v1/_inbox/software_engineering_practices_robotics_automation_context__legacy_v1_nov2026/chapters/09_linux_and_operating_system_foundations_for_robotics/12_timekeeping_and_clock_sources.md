## Timekeeping and Clock Sources


### Overview

Every robotic and automation system depends on a consistent notion of time: control loops need fixed periods, sensor fusion needs accurately aligned timestamps, distributed nodes need a shared time base, and logs need to be correlated after an incident. Linux exposes time through several layers:

- **Hardware clock sources:** counters and timers in silicon (TSC, ARM architected timer, HPET, RTC chips).
- **Kernel timekeeping subsystem:** converts raw counter values into nanosecond-resolution clocks (`CLOCK_MONOTONIC`, `CLOCK_REALTIME`, and others).
- **Clock event devices and timer infrastructure:** hardware that fires interrupts to drive scheduling, `hrtimers`, and `nanosleep`.
- **Userspace and network synchronization:** NTP (chrony, ntpd), PTP (`linuxptp`), GNSS/PPS discipline of the system clock.
- **Application APIs:** POSIX clocks, `clock_nanosleep`, `timerfd`, ROS 2 clock abstractions.

**Key Points**

- A *clock source* is a free-running counter that **reads** time; a *clock event device* is a programmable timer that **signals** time. They are distinct kernel abstractions.
- `CLOCK_MONOTONIC` never jumps backward due to time-setting, so it is the correct base for intervals and control-loop timing. `CLOCK_REALTIME` can be stepped or slewed and is for wall-clock timestamps.
- Wall-clock accuracy across machines requires explicit synchronization (NTP or PTP); a good local oscillator alone drifts.
- Real-time behavior depends on timer resolution, interrupt latency, and scheduling policy, not only on the clock source.

---

### Terminology

| Term | Meaning |
| --- | --- |
| Oscillator | Physical frequency source (crystal, TCXO, OCXO, atomic) |
| Clock source (clocksource) | Kernel abstraction over a monotonic counter (e.g., `tsc`, `arch_sys_counter`) |
| Clock event device | Programmable timer generating interrupts (e.g., LAPIC timer, ARM generic timer) |
| RTC | Battery-backed real-time clock chip keeping calendar time while powered off |
| Resolution | Smallest representable time increment |
| Accuracy | Closeness to true time (UTC) |
| Precision / stability | Repeatability; how little the frequency varies |
| Drift | Slow deviation of a clock's frequency from nominal, measured in ppm |
| Skew | Difference in frequency between two clocks |
| Offset | Difference in time value between two clocks |
| Jitter | Short-term variation in timing (e.g., loop period variance) |
| Slew | Gradual frequency adjustment to correct offset without discontinuity |
| Step | Instantaneous time jump to correct large offset |

**Drift arithmetic.** A crystal rated at $\pm 20\,\text{ppm}$ can accumulate up to

$$\Delta t = 20 \times 10^{-6} \times 86400\,\text{s} \approx 1.73\,\text{s/day}$$

of error in a day. Without synchronization, two robots with such oscillators may diverge by seconds within a day.

---

### Architecture of Linux Timekeeping

```mermaid
flowchart TD
    OSC[Oscillator / crystal] --> HW[Hardware counter<br/>TSC / ARM generic timer / HPET]
    HW --> CS[Clocksource framework]
    CS --> TK[Timekeeping core<br/>timekeeper struct]
    TK --> MONO[CLOCK_MONOTONIC]
    TK --> RAW[CLOCK_MONOTONIC_RAW]
    TK --> REAL[CLOCK_REALTIME]
    TK --> BOOT[CLOCK_BOOTTIME]
    TK --> TAI[CLOCK_TAI]
    OSC --> CED[Clock event device<br/>LAPIC timer / ARM timer]
    CED --> HRT[hrtimers / tick / NO_HZ]
    HRT --> SCHED[Scheduler + nanosleep + timerfd]
    NTP[NTP / PTP / GNSS discipline] -->|adjtimex| TK
    RTC[Battery-backed RTC] -->|boot-time seed| TK
    TK --> VDSO[vDSO clock_gettime fast path]
    VDSO --> APP[Applications / ROS 2 nodes]
```

The kernel keeps a `timekeeper` structure. To read time, it samples the selected clocksource, multiplies the counter delta by a `mult`/`shift` pair, and adds the result to a stored base. Conceptually:

$$t = t_{\text{base}} + \frac{(c_{\text{now}} - c_{\text{last}}) \cdot \text{mult}}{2^{\text{shift}}}$$

NTP-style frequency corrections are applied by adjusting `mult`, which is why slewing is smooth and monotonic.

---

### Hardware Clock Sources

#### Common Sources by Platform

| Source | Architecture | Characteristics |
| --- | --- | --- |
| **TSC** (Time Stamp Counter) | x86 | Very fast (`rdtsc`), high resolution. Reliable when *invariant TSC* and synchronized across cores/sockets |
| **HPET** | x86 | Memory-mapped, slower to read, historically a fallback |
| **ACPI PM Timer** | x86 | 3.579545 MHz, slow to read, robust fallback |
| **ARM Generic (Architected) Timer** | ARMv7/ARMv8 | Per-core system counter, usually 1–50 MHz depending on SoC; exposed as `arch_sys_counter` |
| **jiffies** | All | Tick-based, coarse (`1/HZ`), last-resort clocksource |
| **RISC-V `time` CSR** | RISC-V | Platform-defined frequency |
| **SoC-specific timers** | Various | Examples include i.MX GPT, Broadcom system timer (`bcm2835`), TI DMTimer |

#### Inspecting and Selecting the Clock Source

```bash
# Available and current clocksources
cat /sys/devices/system/clocksource/clocksource0/available_clocksource
cat /sys/devices/system/clocksource/clocksource0/current_clocksource

# Change at runtime (requires root)
echo tsc | sudo tee /sys/devices/system/clocksource/clocksource0/current_clocksource

# Boot-time selection (kernel command line)
# clocksource=tsc tsc=reliable
# clocksource=arch_sys_counter
```

**Example**

```bash
$ cat /sys/devices/system/clocksource/clocksource0/available_clocksource
tsc hpet acpi_pm
$ cat /sys/devices/system/clocksource/clocksource0/current_clocksource
tsc
```

On many ARM64 boards the output is typically `arch_sys_counter`. The kernel log shows clocksource decisions and watchdog events:

```bash
dmesg | grep -iE 'clocksource|tsc|timer'
```

#### TSC Details (x86)

- **Invariant TSC** ticks at a constant rate regardless of CPU P-state or C-state. Check for `constant_tsc` and `nonstop_tsc` flags in `/proc/cpuinfo`, and `tsc_known_freq` where reported.
- The kernel's **clocksource watchdog** cross-checks the TSC against another source and may demote it to `hpet` or `acpi_pm` if drift is detected, logging a message such as `clocksource: timekeeping watchdog ... Marking clocksource 'tsc' as unstable`.
- On multi-socket or virtualized systems, TSC synchronization across CPUs may not hold. [Inference] Platform firmware, hypervisor configuration, and CPU generation determine whether `tsc=reliable` is safe; validate on the target hardware.

```bash
grep -E 'constant_tsc|nonstop_tsc|tsc_reliable' /proc/cpuinfo | head -n 3
```

#### ARM Architected Timer Details

- Each core exposes a virtual counter (`CNTVCT_EL0`) and compare registers, all driven by a shared system counter.
- Frequency is available in `CNTFRQ_EL0` and the device tree (`clock-frequency` in the `timer` node, or firmware-programmed).
- The counter is accessible from userspace via the vDSO for `clock_gettime`, keeping reads fast.

```dts
timer {
    compatible = "arm,armv8-timer";
    interrupts = <GIC_PPI 13 IRQ_TYPE_LEVEL_LOW>,
                 <GIC_PPI 14 IRQ_TYPE_LEVEL_LOW>,
                 <GIC_PPI 11 IRQ_TYPE_LEVEL_LOW>,
                 <GIC_PPI 10 IRQ_TYPE_LEVEL_LOW>;
    clock-frequency = <24000000>;   /* only if firmware does not program CNTFRQ */
};
```

---

### Clock Event Devices, Ticks, and High-Resolution Timers

- **Periodic tick:** legacy scheduler tick at `CONFIG_HZ` (100, 250, 300, 1000).
- **Dynamic ticks (`NO_HZ_IDLE`, `NO_HZ_FULL`):** suppress ticks on idle (or isolated) CPUs to save power and reduce jitter.
- **High-resolution timers (`CONFIG_HIGH_RES_TIMERS`):** allow sub-tick timeouts through `hrtimers`, programming the clock event device for the next expiry.
- **`PREEMPT_RT`:** makes most kernel code preemptible and threads interrupt handlers, improving worst-case timer latency.

```bash
# Check timer resolution
cat /proc/timer_list | head -n 40
grep -E 'CONFIG_HZ|CONFIG_HIGH_RES_TIMERS|CONFIG_NO_HZ|CONFIG_PREEMPT' /boot/config-$(uname -r)

# Resolution reported via clock_getres
python3 - <<'EOF'
import time
for name in ("CLOCK_MONOTONIC", "CLOCK_REALTIME", "CLOCK_MONOTONIC_RAW", "CLOCK_BOOTTIME"):
    clk = getattr(time, name)
    print(name, time.clock_getres(clk))
EOF
```

**Output** (representative; varies by platform and kernel)



```
CLOCK_MONOTONIC 1e-09
CLOCK_REALTIME 1e-09
CLOCK_MONOTONIC_RAW 1e-09
CLOCK_BOOTTIME 1e-09
```

A reported resolution of 1 ns means timer values are representable at nanosecond granularity, but it does **not** guarantee that wakeups occur within 1 ns; achieved latency is dominated by interrupt handling, scheduling, and hardware.

---

### POSIX Clocks

| Clock ID | Behavior | Robotics use |
| --- | --- | --- |
| `CLOCK_REALTIME` | Wall-clock time since the Unix epoch; can be stepped/slewed by NTP or admin | Human-readable timestamps, cross-machine correlation |
| `CLOCK_MONOTONIC` | Monotonically increasing; not affected by steps, but affected by NTP slewing; stops during suspend | Control-loop periods, timeouts, intervals |
| `CLOCK_MONOTONIC_RAW` | Hardware-based, not affected by NTP slewing or steps | Characterizing oscillator behavior, precise local intervals |
| `CLOCK_BOOTTIME` | Like monotonic but includes suspend time | Uptime-aware logic |
| `CLOCK_TAI` | International Atomic Time; no leap seconds | PTP-based systems, leap-second-free logs |
| `CLOCK_PROCESS_CPUTIME_ID` / `CLOCK_THREAD_CPUTIME_ID` | CPU time consumed | Profiling, execution budgeting |
| `CLOCK_REALTIME_ALARM` / `CLOCK_BOOTTIME_ALARM` | Can wake a suspended system | Scheduled wake |
| `CLOCK_REALTIME_COARSE` / `CLOCK_MONOTONIC_COARSE` | Tick-resolution but very cheap to read | High-frequency low-precision stamps |

**Guideline:** use `CLOCK_MONOTONIC` for durations and periodic scheduling; use `CLOCK_REALTIME` or `CLOCK_TAI` only when you need calendar or cross-node time.

---

### Precise Periodic Loops

The standard pattern for a jitter-resistant periodic loop uses an **absolute** wakeup time (`TIMER_ABSTIME`) so that processing time does not accumulate drift.

**Example (C)**

```c
#define _GNU_SOURCE
#include <time.h>
#include <stdio.h>
#include <sched.h>
#include <sys/mman.h>
#include <stdint.h>

#define NSEC_PER_SEC 1000000000L
#define PERIOD_NS    1000000L   /* 1 kHz control loop */

static inline void timespec_add_ns(struct timespec *t, long ns) {
    t->tv_nsec += ns;
    while (t->tv_nsec >= NSEC_PER_SEC) {
        t->tv_nsec -= NSEC_PER_SEC;
        t->tv_sec++;
    }
}

static inline int64_t diff_ns(const struct timespec *a, const struct timespec *b) {
    return (int64_t)(a->tv_sec - b->tv_sec) * NSEC_PER_SEC + (a->tv_nsec - b->tv_nsec);
}

int main(void) {
    struct sched_param sp = { .sched_priority = 80 };
    if (sched_setscheduler(0, SCHED_FIFO, &sp) != 0)
        perror("sched_setscheduler");          /* needs CAP_SYS_NICE or root */
    mlockall(MCL_CURRENT | MCL_FUTURE);        /* avoid page-fault latency */

    struct timespec next, now;
    clock_gettime(CLOCK_MONOTONIC, &next);

    int64_t max_lat = 0;
    for (int i = 0; i < 100000; i++) {
        timespec_add_ns(&next, PERIOD_NS);
        clock_nanosleep(CLOCK_MONOTONIC, TIMER_ABSTIME, &next, NULL);

        clock_gettime(CLOCK_MONOTONIC, &now);
        int64_t lat = diff_ns(&now, &next);    /* wakeup latency */
        if (lat > max_lat) max_lat = lat;

        /* control_step(); read sensors, compute, write actuators */
    }
    printf("max wakeup latency: %lld ns\n", (long long)max_lat);
    return 0;
}
```

Compile with `gcc -O2 -o loop loop.c`. [Inference] Observed latency depends on kernel configuration (`PREEMPT_RT` vs. stock), CPU isolation, power management, and system load.

**Example (Python, non-real-time)**

```python
import time

PERIOD = 0.010  # 10 ms
next_t = time.monotonic()
while True:
    next_t += PERIOD
    # ... work ...
    delay = next_t - time.monotonic()
    if delay > 0:
        time.sleep(delay)
    else:
        next_t = time.monotonic()  # overrun; resync instead of bursting
```

#### Using `timerfd` for Event-Loop Integration

```c
#include <sys/timerfd.h>
#include <unistd.h>
#include <stdint.h>
#include <time.h>

int fd = timerfd_create(CLOCK_MONOTONIC, 0);
struct itimerspec its = {
    .it_interval = { .tv_sec = 0, .tv_nsec = 5000000 },   /* 5 ms */
    .it_value    = { .tv_sec = 0, .tv_nsec = 5000000 },
};
timerfd_settime(fd, 0, &its, NULL);

uint64_t expirations;
read(fd, &expirations, sizeof(expirations));   /* blocks; >1 means missed periods */
```

The returned `expirations` count reveals overruns, which is useful for deadline-miss monitoring.

---

### Time Synchronization

#### Hierarchy of Accuracy

| Method | Typical accuracy (order of magnitude) | Medium |
| --- | --- | --- |
| Free-running crystal | ppm-level drift (seconds/day) | None |
| NTP over Internet | Milliseconds to tens of ms | Network |
| NTP on LAN (chrony) | Sub-millisecond to hundreds of µs | Network |
| PTP (IEEE 1588) software timestamping | Tens of µs | Ethernet |
| PTP with hardware timestamping | Sub-µs to tens of ns | PTP-capable NIC/switches |
| GNSS + PPS | Sub-µs to tens of ns relative to UTC | GNSS receiver, PPS line |

[Inference] These figures are representative ranges; actual results depend on network asymmetry, hardware, oscillator quality, and configuration.

#### NTP with chrony

chrony is commonly preferred on intermittently connected or embedded systems because it converges quickly and handles clock instability well.

```conf
# /etc/chrony/chrony.conf
pool pool.ntp.org iburst maxsources 4
# Local time server on a robot LAN
# server 192.168.10.1 iburst prefer minpoll 4 maxpoll 6

makestep 1.0 3        # step the clock if offset > 1 s during the first 3 updates
rtcsync               # sync kernel RTC from system time
driftfile /var/lib/chrony/chrony.drift
# Serve time to other robot nodes
allow 192.168.10.0/24
# Fallback to local clock if no upstream is reachable
local stratum 10
```

```bash
chronyc tracking       # offset, frequency error, stratum
chronyc sources -v     # source reachability and stats
chronyc sourcestats
```

**Output** (representative)



```
Reference ID    : C0A80A01 (192.168.10.1)
Stratum         : 3
System time     : 0.000012345 seconds fast of NTP time
Frequency       : 11.234 ppm slow
Residual freq   : +0.002 ppm
Skew            : 0.045 ppm
```

Key behaviors: `chronyd` **slews** by default for small offsets, and **steps** only where `makestep` permits. Stepping `CLOCK_REALTIME` can confuse software that assumes wall-clock continuity, which is another reason to use `CLOCK_MONOTONIC` for intervals.

#### PTP with linuxptp

Precision Time Protocol synchronizes clocks by exchanging timestamped messages, ideally stamped in hardware by the NIC's PTP Hardware Clock (PHC).

```bash
# Check NIC timestamping support
ethtool -T eth0

# Run as PTP slave (client) with hardware timestamping
sudo ptp4l -i eth0 -m -s -H

# Run as grandmaster / master-capable
sudo ptp4l -i eth0 -m -H

# Synchronize CLOCK_REALTIME from the NIC's PHC
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

```ini
# /etc/linuxptp/ptp4l.conf (excerpt)
[global]
time_stamping        hardware
network_transport    L2
delay_mechanism      E2E
domainNumber         24
logSyncInterval      -3
```

```mermaid
sequenceDiagram
    participant M as PTP Master
    participant S as PTP Slave
    M->>S: Sync (t1 sent)
    Note over S: t2 = Sync received
    M->>S: Follow_Up (carries t1)
    S->>M: Delay_Req (t3 sent)
    Note over M: t4 = Delay_Req received
    M->>S: Delay_Resp (carries t4)
    Note over S: offset = ((t2-t1) - (t4-t3)) / 2<br/>delay = ((t2-t1) + (t4-t3)) / 2
```

The end-to-end mechanism assumes symmetric path delay:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad
\text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

Asymmetric paths introduce a systematic error equal to half the asymmetry. Boundary or transparent clocks in switches reduce queuing-delay variation.

`phc2sys` also exposes the offset between the PHC (often kept in TAI) and system time; use `-O` to set the UTC-TAI offset explicitly where needed.

#### GNSS and PPS

```bash
# gpsd feeds NMEA time (coarse) and a PPS device feeds precise second edges
sudo apt install gpsd gpsd-clients pps-tools
sudo ppstest /dev/pps0          # verify pulse events
```

```conf
# chrony.conf: combine NMEA (coarse) with PPS (precise)
refclock SHM 0 refid GPS precision 1e-1 offset 0.0 delay 0.2
refclock PPS /dev/pps0 refid PPS lock GPS precision 1e-7
```

The PPS refclock is locked to the GPS refclock so that chrony resolves which second each pulse belongs to. On a Raspberry Pi or similar, PPS is typically wired to a GPIO with the `pps-gpio` device-tree overlay. GPS-derived time is the standard anchor for outdoor mobile robots and drones where there is no network time source.

---

### The Real-Time Clock (RTC)

An RTC (e.g., DS3231, PCF8523, or an SoC-integrated RTC) preserves time while power is off. Linux uses it to seed the system clock at boot and, with `rtcsync` or `hwclock`, to persist corrected time.

```bash
timedatectl                       # overview: local time, RTC time, NTP sync state
sudo hwclock --show
sudo hwclock --systohc            # write system time to RTC
sudo hwclock --hctosys            # read RTC into system time
ls /sys/class/rtc/
cat /sys/class/rtc/rtc0/name
```

```dts
/* Example: DS3231 on I2C (device tree fragment) */
&i2c1 {
    rtc@68 {
        compatible = "maxim,ds3231";
        reg = <0x68>;
    };
};
```

**Considerations**

- **No RTC and read-only root:** boards without an RTC (e.g., many single-board computers) boot with an arbitrary time until NTP/GNSS syncs. `systemd-timesyncd` and `fake-hwclock` seed from a stored timestamp, but a read-only root filesystem requires that timestamp to be stored on a writable data partition.
- **UTC vs. local RTC:** keep the RTC in UTC (`timedatectl set-local-rtc 0`) to avoid DST confusion.
- **Timestamps before sync:** logs written before synchronization may have wrong absolute time. Record `CLOCK_MONOTONIC` alongside `CLOCK_REALTIME`, or annotate logs with a sync-state flag, so they can be repaired afterward.
- **Battery health:** a depleted RTC battery silently resets time to a default epoch after power loss.

---

### Time in Robotics Middleware

#### ROS 2 Clocks

ROS 2 provides `rclcpp::Clock` / `rclpy.clock.Clock` with three types:

| Type | Source |
| --- | --- |
| `RCL_SYSTEM_TIME` | `CLOCK_REALTIME` |
| `RCL_STEADY_TIME` | `CLOCK_MONOTONIC` |
| `RCL_ROS_TIME` | System time by default; simulated time when `use_sim_time` is true (driven by `/clock`) |

```python
import rclpy
from rclpy.node import Node

class TimeDemo(Node):
    def __init__(self):
        super().__init__('time_demo')
        self.timer = self.create_timer(0.01, self.tick)   # 100 Hz on ROS time
        self.last = self.get_clock().now()

    def tick(self):
        now = self.get_clock().now()
        dt = (now - self.last).nanoseconds * 1e-9
        self.last = now
        self.get_logger().info(f'dt={dt:.6f}s')
        # Stamp messages with the node clock, not raw wall time:
        # msg.header.stamp = now.to_msg()

def main():
    rclpy.init()
    rclpy.spin(TimeDemo())

if __name__ == '__main__':
    main()
```

```bash
# Run with simulated time (e.g., replaying a bag or using Gazebo)
ros2 run demo_pkg time_demo --ros-args -p use_sim_time:=true
ros2 bag play mybag --clock
```

**Pitfalls**

- Mixing `RCL_ROS_TIME` and `RCL_SYSTEM_TIME` in arithmetic raises errors or produces meaningless values; keep clock types consistent.
- With `use_sim_time`, nodes that do not receive `/clock` will appear stalled.
- `tf2` buffers depend on message timestamps; large clock offsets between machines cause `extrapolation` errors and dropped transforms.

#### Sensor Timestamping

Accurate sensor fusion depends on **where** the timestamp is taken:

| Stamp point | Latency error | Notes |
| --- | --- | --- |
| Application receives message | Large, variable (scheduling + transport) | Simplest, least accurate |
| Driver/kernel receives data | Moderate | Better; use `SO_TIMESTAMPING`, V4L2 buffer timestamps |
| Hardware (sensor or NIC) | Small | Best; e.g., camera trigger, IMU hardware timestamp, PHC |

```c
/* Kernel receive timestamps for sockets */
int flags = SOF_TIMESTAMPING_RX_SOFTWARE | SOF_TIMESTAMPING_SOFTWARE
| SOF_TIMESTAMPING_RX_HARDWARE | SOF_TIMESTAMPING_RAW_HARDWARE;
setsockopt(sock, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags));
```

For multi-sensor rigs, a common design is a hardware trigger line (or PPS) that fires cameras and IMUs from one time base, with the offset between sensor clocks and the host clock estimated and corrected in software (for example, with a linear clock-offset filter).

---

### Diagnosing Timing Problems

#### Latency Measurement with cyclictest

```bash
sudo apt install rt-tests
sudo cyclictest --mlockall --smp --priority=80 --interval=1000 --distance=0 \
     --histogram=400 --duration=10m --quiet
```

`cyclictest` reports minimum, average, and maximum wakeup latency per CPU. It is the standard way to characterize the timer and scheduling path on a candidate platform. Run it **under representative load** (CPU, I/O, network stress) since idle results are not representative of worst-case behavior.

#### Kernel Tracing

```bash
# Trace timer and scheduling latency with ftrace
sudo trace-cmd record -e sched:sched_wakeup -e sched:sched_switch -e timer:hrtimer_expire_entry sleep 10
trace-cmd report | less

# Built-in latency tracers (if compiled in)
echo wakeup_rt | sudo tee /sys/kernel/debug/tracing/current_tracer
```

#### Common Failure Modes

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Control loop jitter in ms range | Non-RT kernel, no RT priority, page faults | `PREEMPT_RT`, `SCHED_FIFO`, `mlockall`, CPU isolation (`isolcpus`, `nohz_full`) |
| Occasional large latency spikes | CPU idle states (deep C-states), SMIs, frequency scaling | Limit C-states (`processor.max_cstate`, PM QoS `/dev/cpu_dma_latency`), fixed CPU governor |
| Clock jumps in logs | NTP step, manual `date`, RTC seeding | Use `CLOCK_MONOTONIC` for intervals; configure `makestep` conservatively |
| `tsc unstable` in dmesg | Watchdog demotion, virtualization, deep sleep states | Verify invariant TSC, consider `tsc=reliable` only after validation, or use the fallback source |
| Nodes disagree on timestamps | Unsynchronized machines | Deploy chrony or PTP; check `chronyc tracking` and `pmc` output |
| Time wrong after boot | No RTC or dead battery | Add RTC, or seed from GNSS/NTP before starting time-sensitive nodes |
| tf extrapolation errors | Clock offset or latency between hosts | Synchronize clocks; increase tf buffer tolerance as a stopgap |
| Timer overruns at low load | Sleeping with relative delays that accumulate | Use `TIMER_ABSTIME` or `timerfd` |

```bash
# Reserve low C-state latency from userspace for the process lifetime
exec 3>/dev/cpu_dma_latency
echo -ne '\x00\x00\x00\x00' >&3     # request 0 us latency; hold fd open
```

#### Gating Startup on Time Sync

Robots that depend on accurate absolute time can delay dependent services until the clock is trustworthy:

```ini
# /etc/systemd/system/robot-nav.service (excerpt)
[Unit]
After=time-sync.target chronyd.service
Wants=time-sync.target
```

```bash
# Block until chrony reports sync (timeout in seconds)
chronyc waitsync 30 0.001      # up to 30 tries, require offset < 1 ms
```

`time-sync.target` is reached when a time-synchronization service (such as `systemd-timesyncd` or chrony with the appropriate wait unit enabled) reports synchronization. [Unverified] Whether the target waits for actual synchronization depends on which time daemon and which `*-wait-sync` service are enabled on the distribution.

---

### Leap Seconds and Time Scales

| Scale | Description |
| --- | --- |
| UTC | Civil time; occasionally adjusted by leap seconds |
| TAI | Continuous atomic time; currently offset from UTC by an integer number of seconds |
| GPS time | Continuous; offset from TAI by a fixed 19 s |
| Unix time | Nominally UTC-based; leap seconds are not represented as distinct seconds |

Leap seconds are handled by stepping, slewing, or smearing depending on the NTP configuration, and can produce a repeated or stretched second on `CLOCK_REALTIME`. Systems that must avoid discontinuity should use `CLOCK_TAI` (with the TAI offset configured by the time daemon) or `CLOCK_MONOTONIC`. Mixing smeared and non-smeared NTP sources in the same network can produce sub-second disagreement during a leap event.

---

### Virtualization and Containers

- **Virtual machines:** the guest clock source is often `kvm-clock` or a paravirtualized TSC. Pause/resume and live migration can produce time jumps; run a time daemon in the guest or use host-provided sync (e.g., `chrony` with the PTP KVM device).
- **Containers:** containers share the host kernel clocks, so they see the host's `CLOCK_REALTIME` and `CLOCK_MONOTONIC`. They cannot set the system time without `CAP_SYS_TIME`. Linux time namespaces (kernel 5.6+) allow per-namespace offsets for `CLOCK_MONOTONIC` and `CLOCK_BOOTTIME` only, not `CLOCK_REALTIME`.
- **Robots in simulators:** simulated time (Gazebo, Isaac Sim) decouples ROS time from wall time; ensure every node in the graph agrees on the time source.

```bash
docker run --rm --cap-add SYS_TIME alpine date -s "2026-01-01 00:00:00"   # discouraged; alters the host clock
```

---

### Design Guidelines for Robotic Systems

1. **Separate intervals from timestamps.** Use `CLOCK_MONOTONIC` for loop periods and timeouts; use `CLOCK_REALTIME` or `CLOCK_TAI` only for stamps that cross machine boundaries.
2. **Prefer absolute sleeps.** `clock_nanosleep(..., TIMER_ABSTIME, ...)` or `timerfd` prevent drift accumulation.
3. **Choose the synchronization tier by need.** NTP is sufficient for logging; PTP (ideally hardware-stamped) or GNSS/PPS is appropriate for multi-sensor fusion and distributed control.
4. **Stamp as close to the physical event as possible.** Prefer hardware or driver timestamps over application-level timestamps.
5. **Avoid time steps at runtime.** Configure `makestep` to step only at startup; slew afterward.
6. **Validate on target hardware.** Measure jitter with `cyclictest` under load and record worst-case values, not averages.
7. **Monitor synchronization health.** Export `chronyc tracking` offset and PTP offset to the robot's diagnostics, and define a safe behavior if offset exceeds a threshold.
8. **Plan the boot path.** Include an RTC or persistent timestamp, and gate time-sensitive services on sync.
9. **Keep time policy consistent across the fleet.** All nodes share the same time scale (UTC or TAI), leap-second policy, and ROS time source.

**Example: health check publishing offset**

```bash
#!/bin/sh
# Emit clock offset in seconds for a diagnostics agent
chronyc -c tracking | awk -F, '{ printf "clock_offset_s=%s stratum=%s\n", $5, $3 }'
```

The CSV field positions from `chronyc -c tracking` may differ between chrony versions. [Unverified] Confirm field ordering against `man chronyc` on the deployed version before relying on positional parsing.

---

### Summary

**Conclusion**

Linux timekeeping layers hardware counters (TSC, ARM architected timer), a kernel timekeeping core exposing POSIX clocks, programmable timer hardware for wakeups, and userspace synchronization (chrony, linuxptp, GNSS/PPS). For robotics, correctness rests on choosing the right clock for each purpose (`CLOCK_MONOTONIC` for intervals, `CLOCK_REALTIME`/`CLOCK_TAI` for shared timestamps), synchronizing at an accuracy tier matched to the application, stamping data near its physical origin, and empirically validating latency and drift on the target platform.

**Related Topics**

- PREEMPT_RT configuration, CPU isolation, and IRQ affinity for deterministic timing
- IEEE 1588 profiles (default, gPTP/802.1AS, power profile) and Time-Sensitive Networking (TSN)
- Hardware-timestamped sensor triggering and camera/IMU synchronization
- Clock offset estimation and Kalman-filter-based time alignment
- ROS 2 `message_filters`, `tf2` time handling, and executor timing behavior
- Watchdog timers and deadline monitoring
- Power management (C-states, P-states) and its effect on timer latency
- Linux time namespaces and container time isolation
- Persistent time on read-only root filesystems
- Distributed clock synchronization for multi-robot fleets