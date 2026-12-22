## Clock Synchronization (PTP, NTP)


### Overview and Motivation

Distributed robotics and automation systems, such as multi-axis motion controllers, sensor arrays, camera and LiDAR rigs, and fleets of mobile robots, need a shared notion of time. Without it, sensor fusion combines measurements taken at different instants, coordinated motion drifts apart, and logs from different machines cannot be correlated for debugging.

Two protocol families dominate:

- **Network Time Protocol (NTP):** a hierarchical protocol for synchronizing clocks over IP networks, typically reaching accuracy from a few milliseconds down to sub-millisecond on a good LAN, and tens of milliseconds or worse over the public internet. Defined in RFC 5905 (NTPv4).
- **Precision Time Protocol (PTP):** IEEE 1588, designed for LAN-scale synchronization. With hardware timestamping and a suitable network, sub-microsecond accuracy is achievable, and tens of nanoseconds or better with specialized hardware. [Accuracy figures are typical ranges; actual results depend on hardware, topology, load, and configuration and must be measured.]

**Key Points**

- Synchronization is two separate problems: **offset correction** (making clocks agree at an instant) and **frequency correction** (making them tick at the same rate, discipline against drift).
- Accuracy is bounded by timestamp quality and by **path delay asymmetry**, not by the protocol math alone.
- Software timestamping adds variable delay from interrupts, scheduling, and the network stack. Hardware timestamping at the NIC or PHY removes most of it.
- Synchronized time is not the same as monotonic time. Control loops should use `CLOCK_MONOTONIC` or `CLOCK_MONOTONIC_RAW` for intervals and use synchronized wall-clock time only for cross-machine timestamps.

### Clock Fundamentals

#### Clock model

A hardware oscillator drives a counter. A local clock reading $C(t)$ relates to true time $t$ approximately by:

$$C(t) = C(t_0) + (1 + \rho)(t - t_0) + \frac{1}{2} D (t - t_0)^2$$

Here $\rho$ is the fractional frequency error (skew) and $D$ is the frequency drift rate (aging, temperature effects). Typical quartz oscillators are specified in parts per million (ppm); 1 ppm of skew accumulates to 1 µs of error per second, or 86.4 ms per day. Temperature-compensated (TCXO) and oven-controlled (OCXO) oscillators reduce this substantially.

Definitions used throughout:

- **Offset:** the difference between a local clock and a reference clock at one instant.
- **Skew (frequency offset):** the difference in rate between the clocks.
- **Jitter:** short-term variation in successive measurements.
- **Wander:** slow variation (typically below about 10 Hz) of a clock's timing.
- **Holdover:** the ability of a clock to maintain acceptable time after the reference is lost.

#### Time scales

| Scale | Description | Leap seconds |
| --- | --- | --- |
| UTC | Civil time, used by NTP | Yes, inserted occasionally |
| TAI | International Atomic Time, continuous | No |
| GPS time | Continuous, offset from TAI by a fixed 19 s | No |
| PTP timescale | Uses TAI-based epoch by default (PTP epoch); carries a `currentUtcOffset` field to convert to UTC | No (offset is announced) |

Because PTP counts on a continuous timescale while NTP and the system's `CLOCK_REALTIME` follow UTC, the two differ by the current TAI-UTC offset (37 s at the time of writing, since the last leap second in 2016 [Verify the current value against IERS or your tzdata/kernel]). Leap-second handling is a classic source of bugs. Options include stepping, slewing, or **leap smearing** (spreading the second over hours, as some large operators do). Mixing smeared and non-smeared sources in one system produces errors of up to a second and must be avoided.

#### Linux clocks relevant to synchronization

| Clock | Behavior |
| --- | --- |
| `CLOCK_REALTIME` | Wall-clock time, adjustable by NTP/PTP daemons; can jump or be slewed |
| `CLOCK_MONOTONIC` | Never steps backward; frequency is adjusted (slewed) by NTP discipline |
| `CLOCK_MONOTONIC_RAW` | Raw hardware rate, no NTP slewing |
| `CLOCK_TAI` | Continuous UTC-derived time without leap seconds (requires the kernel TAI offset to be set) |
| PHC (PTP Hardware Clock) | A clock on the NIC, exposed as `/dev/ptpN`, disciplined by `ptp4l` |

### Synchronization Mathematics

Both NTP and PTP use timestamped message exchange between a reference (server/master) and a client (slave). The core calculation assumes a symmetric network path.

**Two-way exchange:**

- $t_1$: request sent by client (client clock)
- $t_2$: request received by server (server clock)
- $t_3$: reply sent by server (server clock)
- $t_4$: reply received by client (client clock)

The round-trip delay and estimated offset of the client relative to the server are:

$$\delta = (t_4 - t_1) - (t_3 - t_2)$$



$$\theta = \frac{(t_2 - t_1) + (t_3 - t_4)}{2}$$

Here $\delta$ is the network round-trip delay excluding server processing time, and $\theta$ is the amount to add to the client clock to align it with the server (sign conventions vary between texts; NTP defines $\theta$ this way).

**Asymmetry error:** if the forward delay is $d_f$ and the return delay is $d_r$, the true one-way delays differ, and the offset error introduced by assuming symmetry is:

$$\epsilon = \frac{d_f - d_r}{2}$$

This error is invisible to the protocol. A 10 µs asymmetry produces a 5 µs offset error that no amount of filtering removes. Asymmetry arises from cable-length differences, differing queueing in each direction, and non-PTP-aware switches. This is why PTP uses on-path support (transparent and boundary clocks) instead of relying on the two-way calculation alone.

The diagram below shows the message exchange and the timestamp points.

```mermaid
sequenceDiagram
    participant C as Client (local clock)
    participant S as Server or Master (reference clock)
    C->>S: Request (t1 = client transmit time)
    Note over S: t2 = server receive time
    Note over S: t3 = server transmit time
    S->>C: Reply carrying t2 and t3
    Note over C: t4 = client receive time
    Note over C: delay = (t4 - t1) - (t3 - t2)
    Note over C: offset = ((t2 - t1) + (t3 - t4)) / 2
```

### Network Time Protocol (NTP)

#### Architecture

NTP organizes servers into **strata**:

- **Stratum 0:** reference clocks (GPS receivers, atomic clocks). They are not on the network directly.
- **Stratum 1:** servers directly attached to a stratum 0 device.
- **Stratum 2..15:** each level synchronizes to servers one stratum above. Stratum 16 means unsynchronized.

An NTP client typically polls several servers, filters samples per server, then applies selection, clustering, and combining algorithms to discard falsetickers (servers that disagree with the majority) and blend the survivors. The result feeds a **clock discipline algorithm**, which adjusts the system clock's frequency and phase.

**Operating modes:** client/server (the common case), symmetric active/passive (peers), broadcast/multicast, and interleaved modes that improve timestamp accuracy by using the transmit timestamp of a previous packet.

**Poll interval:** polling adapts between a minimum and maximum exponent, $2^{\text{minpoll}}$ to $2^{\text{maxpoll}}$ seconds. Short intervals track changes faster and consume more network resources. Longer intervals suit stable oscillators.

#### Accuracy limits

- Software timestamps (taken in the kernel or user space, not in the NIC) carry microsecond-to-tens-of-microsecond noise.
- Internet paths add asymmetry and queueing variation, giving typical accuracies of a few to tens of milliseconds.
- On a controlled LAN with a local stratum 1 server, and ideally NIC hardware timestamps, sub-millisecond and often tens-of-microsecond accuracy is achievable.
- [Inference: NIC hardware timestamping with NTP is supported by some implementations (Chrony supports it) and can bring LAN accuracy toward single-digit microseconds; verify on your hardware.]

#### Implementations

| Implementation | Notes |
| --- | --- |
| **chrony** (`chronyd`) | Common default on modern distributions; converges quickly, handles intermittent connectivity and virtualized clocks well, supports hardware timestamping and reference clock inputs including PHC and PPS |
| **ntpd** (reference implementation) | Long-established; larger feature surface, slower convergence |
| **systemd-timesyncd** | Minimal SNTP client, adequate for coarse synchronization only; not suitable when tight accuracy is needed |
| **ntpsec** | Security-hardened fork of the reference implementation |

**SNTP** is the simplified client subset of NTP. It does not implement the filtering and discipline algorithms, so it should not be used where accuracy matters.

#### Example: chrony for a robot controller on a private LAN

```conf
# /etc/chrony/chrony.conf  (path varies by distribution)

# Local grandmaster (stratum 1 appliance) plus a second server for cross-checking
server 192.168.10.5 iburst minpoll 4 maxpoll 6 xleave
server 192.168.10.6 iburst minpoll 4 maxpoll 6 xleave

# Use NIC hardware timestamping where the driver supports it
hwtimestamp eth0

# Step the clock if the offset exceeds 0.1 s during the first 3 updates, otherwise slew
makestep 0.1 3

# Where to store the measured oscillator frequency error
driftfile /var/lib/chrony/drift

# Kernel discipline of the hardware clock (RTC) every 11 minutes
rtcsync

# Allow other machines on the LAN to use this host as a time source (optional)
allow 192.168.10.0/24

# Keep chronyd off the isolated real-time CPUs (set in the service unit)
```

Explanations: `iburst` sends a burst of packets at startup to converge quickly. `xleave` enables interleaved mode. `makestep` allows an initial step, because slewing a large error takes very long. Stepping a running robot's clock can break code that assumes `CLOCK_REALTIME` is smooth, so avoid steps after startup.

**Inspect status:**

```bash
chronyc tracking       # offset, frequency error, residual jitter, stratum
chronyc sources -v     # per-source reachability, offset, jitter
chronyc sourcestats    # statistical summary per source
chronyc ntpdata        # per-source packet-level details
```

`chronyc tracking` reports the "System time" offset (how far the system clock is from NTP time), "RMS offset", "Frequency" (ppm skew), and "Skew" (error bound on the frequency estimate).

#### NTP security

- **NTP is unauthenticated by default.** An on-path attacker can shift time or replay packets.
- **Symmetric-key authentication** (MD5/SHA-based MAC) is old and limited by key distribution.
- **Network Time Security (NTS)**, RFC 8915, adds TLS-based key establishment (NTS-KE) followed by authenticated NTP packets. It is supported by chrony and ntpsec.
- Additional practices: restrict who may query or control the daemon (`allow`, `deny`, `cmdallow`), avoid open NTP servers that could be used in amplification attacks, and use multiple independent sources so one bad source is outvoted.

```conf
# chrony with NTS (a source that supports NTS is required)
server time.example.com iburst nts
ntsdumpdir /var/lib/chrony
```

### Precision Time Protocol (PTP, IEEE 1588)

#### Versions and profiles

- **IEEE 1588-2002 (PTPv1)**, **IEEE 1588-2008 (PTPv2)**, and **IEEE 1588-2019 (PTPv2.1)**. PTPv2 and v2.1 are the versions in common use. PTPv2.1 is designed to be backward compatible with PTPv2 in its core behavior. [Verify feature-level interoperability between vendor devices.]
- **Profiles** are standardized subsets and parameter choices for an industry. Examples:
  - **Default profile (1588 Annex J):** general-purpose.
  - **IEEE 802.1AS (gPTP):** a PTP profile for Time-Sensitive Networking (TSN) and audio/video bridging, layer 2 only, peer-delay mechanism only.
  - **ITU-T G.8275.1/G.8275.2:** telecom phase/time profiles.
  - **SMPTE ST 2059-2:** broadcast.
  - **IEC/IEEE 61850-9-3:** power utility.
  - **IEC 62439/other industrial profiles** exist for automation; consult the standard relevant to your fieldbus.

#### Clock types

| Clock type | Role |
| --- | --- |
| **Ordinary clock (OC)** | One PTP port. Either a master or a slave. Endpoints (robot controllers, sensors) are ordinary clocks |
| **Boundary clock (BC)** | Multiple PTP ports; terminates PTP on the slave port and regenerates it on master ports. Resets accumulated queueing noise at each hop |
| **Transparent clock (TC)** | Does not act as a master or slave; measures each PTP event message's residence time in the device and adds it to the message's `correctionField`. Types: end-to-end (E2E TC) and peer-to-peer (P2P TC) |
| **Grandmaster (GM)** | The clock at the root of the synchronization hierarchy, typically GPS-disciplined |

#### Best Master Clock Algorithm (BMCA)

Ports exchange **Announce** messages containing clock attributes. Each node runs the BMCA locally to select the best master. Comparison order for the default profile is, in essence: priority1, clockClass, clockAccuracy, offsetScaledLogVariance, priority2, then clockIdentity as a tiebreaker. Operators set `priority1` and `priority2` to force which device becomes grandmaster and which is the backup. The result is a spanning tree with one master per segment and the grandmaster at the root.

#### Message types

| Class | Messages | Purpose |
| --- | --- | --- |
| Event (timestamped) | Sync, Delay_Req, Pdelay_Req, Pdelay_Resp | Timestamp is captured at the wire (hardware) or at software level |
| General | Announce, Follow_Up, Delay_Resp, Pdelay_Resp_Follow_Up, Management, Signaling | Carry timestamps and control information |

**One-step vs two-step:** In **one-step** mode the master inserts the precise transmit timestamp into the Sync message on the fly, which requires hardware support. In **two-step** mode the master sends Sync, records its transmit timestamp, and sends it afterward in a **Follow_Up** message. Two-step is more widely supported.

#### Delay mechanisms

**End-to-end (E2E) delay request-response:** the slave sends Delay_Req to the master and receives Delay_Resp. Offset and delay are computed with the two-way equations above:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad
\text{meanPathDelay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

Here, for PTP conventions, $t_1$ is the Sync transmit time at the master, $t_2$ is the Sync receive time at the slave, $t_3$ is the Delay_Req transmit time at the slave, and $t_4$ is the Delay_Req receive time at the master. The offset is the slave's clock minus the master's clock, so the slave subtracts it. Transparent clocks add their residence times to the correction field so those are subtracted from the path delay.

**Peer-to-peer (P2P) delay:** each link measures its own delay with Pdelay_Req/Pdelay_Resp messages, so each node knows the delay to its neighbor. This suits topologies where the master may change (ring or redundant networks), because per-link delays are already known and reconfiguration is fast. gPTP (802.1AS) mandates the peer delay mechanism.

#### Hardware vs software timestamping

Timestamp capture point determines accuracy:

| Method | Capture point | Typical effect |
| --- | --- | --- |
| Software (`SO_TIMESTAMPING` software flags) | Kernel network stack | Microseconds to tens of microseconds of jitter |
| Hardware timestamp at MAC | NIC MAC/DMA path | Sub-microsecond, typically tens to hundreds of nanoseconds |
| Hardware timestamp at PHY | At the physical layer, closest to the wire | Best-case tens of nanoseconds or better; fewer PHY-induced asymmetries |

Check NIC capabilities:

```bash
ethtool -T eth0
# Look for:
#   hardware-transmit, hardware-receive, hardware-raw-clock
#   PTP Hardware Clock: N     (corresponds to /dev/ptpN)
#   Hardware Transmit Timestamp Modes: on, onestep-sync (varies)
#   Hardware Receive Filter Modes: ptpv2-l2-event, ptpv2-l4-event, all (varies)
```

#### Linux PTP stack (linuxptp)

The `linuxptp` project provides:

- **`ptp4l`**: the PTP daemon that runs BMCA and synchronizes a PHC (or the system clock) to a master, or acts as a master.
- **`phc2sys`**: synchronizes the system clock (`CLOCK_REALTIME`) to a PHC, or one PHC to another.
- **`pmc`**: PTP management client for querying and setting `ptp4l` parameters.
- **`ts2phc`**: synchronizes a PHC to an external timestamp source such as a PPS input (used with a GNSS receiver at a grandmaster).
- **`phc_ctl`, `hwstamp_ctl`, `timemaster`**: utilities for PHC control, timestamp configuration, and orchestrating PTP with NTP.

The system architecture is typically:

```mermaid
flowchart LR
    GNSS["GNSS receiver (PPS + time of day)"] --> TS2PHC["ts2phc"]
    TS2PHC --> PHC_GM["Grandmaster NIC PHC"]
    PHC_GM --> PTP4L_GM["ptp4l (master)"]
    PTP4L_GM -->|"PTP over Ethernet"| SW["PTP-aware switch (BC or TC)"]
    SW -->|"PTP over Ethernet"| PTP4L_C["ptp4l (slave) on controller"]
    PTP4L_C --> PHC_C["Controller NIC PHC"]
    PHC_C --> PHC2SYS["phc2sys"]
    PHC2SYS --> SYSCLK["System clock (CLOCK_REALTIME)"]
    SYSCLK --> APP["Robot application, ROS 2, logging"]
```

#### Example: `ptp4l` configuration

```ini
# /etc/linuxptp/ptp4l.conf   (path varies by distribution)
[global]
# Timestamping and transport
time_stamping           hardware
network_transport       L2              # L2, UDPv4, or UDPv6
delay_mechanism         E2E             # E2E or P2P; P2P for gPTP, must match the whole segment
twoStepFlag             1

# Domain and clock quality
domainNumber            24
priority1               128
priority2               128
clockClass              248             # 248 = default for an unsynchronized slave-only OC
slaveOnly               1               # for a follower endpoint

# Servo (clock discipline)
clock_servo             pi
step_threshold          0.00002         # step the PHC if offset exceeds 20 us (0 disables stepping)
first_step_threshold    0.00002

# Logging and intervals (log2 seconds)
logSyncInterval         -3              # 8 Sync messages per second
logAnnounceInterval     1
logMinDelayReqInterval  -3
summary_interval        1
tx_timestamp_timeout    20

[eth0]
```

Run and observe:

```bash
sudo ptp4l -i eth0 -f /etc/linuxptp/ptp4l.conf -m
# Typical slave log line:
# ptp4l[...]: rms  35 max  70 freq +1820 +/-  15 delay 610 +/-   3
```

Reading the summary line: `rms` and `max` are offset statistics in nanoseconds over the summary window, `freq` is the servo's frequency correction in parts per billion, and `delay` is the estimated mean path delay in nanoseconds. [The sample values shown are illustrative only, not measurements.]

Discipline the system clock from the NIC's PHC:

```bash
# Auto-detect the PHC that ptp4l is using, follow it, and print status
sudo phc2sys -a -r -m
# Or explicitly:  sudo phc2sys -s eth0 -c CLOCK_REALTIME -O 0 -m
```

`-O 0` sets the offset between PHC and system clock timescales to zero, which is correct when the PHC follows UTC. When the PHC follows the PTP timescale (TAI), phc2sys must account for the current UTC-TAI offset, and `-a -r` handles this by consulting `ptp4l`'s announced value. Confirm behavior for your `linuxptp` version.

Query and set parameters at runtime:

```bash
sudo pmc -u -b 0 'GET TIME_STATUS_NP'
sudo pmc -u -b 0 'GET CURRENT_DATA_SET'
sudo pmc -u -b 0 'GET PARENT_DATA_SET'
sudo pmc -u -b 0 'GET PORT_DATA_SET'
```

#### Servo behavior

The servo is a feedback controller that converts measured offset into a frequency (and occasionally phase step) correction for the clock.

- A **PI servo** applies a proportional and integral term on the offset; the integral term learns the oscillator's frequency error.
- **Stepping** applies instantly and can cause discontinuities. Slewing changes the clock's rate and is smooth but slow.
- Larger gains converge faster but pass more measurement noise into the clock. Tune with measured data, not by intuition.

Applications should treat any step of the PHC or system clock as a fault event unless designed otherwise. The kernel's `adjtimex` interface can slew frequency by up to a bounded amount (on the order of 500 ppm) [Verify against the kernel documentation for your version].

#### Network requirements for high accuracy

- **PTP-aware switches:** boundary clocks or transparent clocks eliminate most queueing variation. Ordinary store-and-forward switches add variable, load-dependent delay that varies per packet, and it is not symmetric.
- **Traffic isolation:** use VLANs and Quality-of-Service so PTP event messages are prioritized. Reserve bandwidth where possible (in TSN, using the Time-Aware Shaper).
- **Cable and media symmetry:** PHY, transceivers, and fiber lengths for the two directions should be characterized. Compensate known asymmetries with `delayAsymmetry` and `egressLatency`/`ingressLatency` settings where the device supports them.
- **Avoid Energy-Efficient Ethernet (EEE)** on PTP links, since low-power idle transitions can add jitter. Support and defaults vary by device.
- **Multicast handling:** PTP over L2 uses reserved multicast MAC addresses (`01-1B-19-00-00-00` for most messages, `01-80-C2-00-00-0E` for peer-delay messages under gPTP/802.1AS). Confirm switches forward or terminate them as intended.

#### Precision in real-time robotics

- **Linux PTP over a shared NIC and system noise:** the PHC is independent of the CPU, so PTP synchronization of the PHC can be very stable, but the step from PHC to the system clock (`phc2sys`) suffers from PCIe read latency and scheduling jitter. Where the application timestamps with the PHC directly (for example via `SO_TIMESTAMPING` hardware timestamps, or reading `/dev/ptpN` with `clock_gettime`), this jitter is avoided.
- **Run `ptp4l` and `phc2sys` on housekeeping CPUs** and at an elevated real-time priority so servo updates are not delayed by load. Pinning the process keeps servo timing consistent; verify against isolation configuration on your system.
- **Reading a PHC as a POSIX clock:** open the device and convert the file descriptor into a dynamic clock ID.

```c
#include <fcntl.h>
#include <stdio.h>
#include <time.h>
#include <unistd.h>

#define CLOCKFD 3
#define FD_TO_CLOCKID(fd) ((~(clockid_t)(fd) << 3) | CLOCKFD)

int main(void) {
    int fd = open("/dev/ptp0", O_RDONLY);
    if (fd < 0) { perror("open /dev/ptp0"); return 1; }

    clockid_t phc = FD_TO_CLOCKID(fd);
    struct timespec ts;
    if (clock_gettime(phc, &ts) == 0)
        printf("PHC time: %lld.%09ld\n", (long long)ts.tv_sec, ts.tv_nsec);

    close(fd);
    return 0;
}
```

The macro follows the conventions used in the kernel's PTP test program and `linuxptp`. Permissions on `/dev/ptpN` and the read-only opening mode limit what the process can do (adjusting the clock requires write access and the appropriate capability).

### Comparing NTP and PTP

| Property | NTP | PTP (IEEE 1588) |
| --- | --- | --- |
| Typical scope | WAN and LAN | LAN, industrial networks, telecom |
| Typical accuracy | ms (internet), tens of µs to sub-ms (LAN) | sub-µs common; tens of ns or better with hardware support |
| Timestamping | Usually software; hardware in some implementations | Hardware strongly preferred |
| Network support | None required | Best with boundary or transparent clocks |
| Message rate | Seconds to minutes per poll | Often several to hundreds of messages per second |
| Topology selection | Configured servers, strata | Automatic BMCA (grandmaster election) |
| Timescale | UTC | TAI-based epoch with UTC offset field (default profile) |
| Security | NTS (RFC 8915) | Annex P (experimental authentication TLV in 1588-2019); deployments often rely on network isolation [Verify current support] |
| Best fit | Wall-clock alignment, logging, general computing | Sensor fusion, motion control, industrial automation, TSN |

**Selection guidance:** use NTP where millisecond-level agreement suffices and for connecting to external UTC. Use PTP where cross-node timing must be in the microsecond range or better. In many robots both run: PTP synchronizes the local network, and the grandmaster gets UTC from GNSS or NTP.

### Related Protocols and Mechanisms

- **Pulse-per-second (PPS):** a hardware signal that marks the start of each second to nanosecond-level precision. GNSS receivers output PPS. It is consumed by `ts2phc` or by the kernel's PPS subsystem (`/dev/pps0`) and can be combined with NTP through chrony's `refclock PPS`.
- **GNSS as a reference:** GPS, Galileo, GLONASS, and BeiDou receivers provide UTC-traceable time, typically with tens of nanoseconds of accuracy at the PPS output for good timing receivers. Antenna placement, cable delay, and multipath matter. Indoor facilities often lack GNSS and rely on holdover or NTP.
- **IEEE 802.1AS (gPTP) and TSN:** Ethernet Time-Sensitive Networking builds on gPTP for a common time base, used by scheduled traffic (802.1Qbv) and other features. Automotive and industrial automation use it.
- **EtherCAT Distributed Clocks (DC):** EtherCAT has its own synchronization mechanism in which slaves have hardware system-time registers synchronized to a reference clock, typically the first DC-capable slave, with compensated propagation delay. The EtherCAT master may in turn be synchronized to PTP or the system clock. Behavior is defined by the EtherCAT specification and the master implementation.
- **White Rabbit:** an extension of PTP (adopted into IEEE 1588-2019 as the High Accuracy profile) that adds Synchronous Ethernet frequency distribution and phase detection for sub-nanosecond accuracy over fiber links. Used in physics facilities and some high-precision installations.
- **ROS 2 time:** ROS 2 nodes can use system time or simulated time. Message headers carry timestamps stamped by the sending node's clock. Cross-machine consistency depends on the underlying host clock synchronization, so use PTP or chrony on all machines and verify that all stamp with the same clock source.
- **Kernel time features:** `clock_adjtime`/`adjtimex` for discipline, `CLOCK_TAI` with the TAI offset set by the daemon, and `PTP_SYS_OFFSET`/`PTP_SYS_OFFSET_PRECISE`/`PTP_SYS_OFFSET_EXTENDED` ioctls that let user space measure the offset between the PHC and the system clock. `PTP_SYS_OFFSET_PRECISE` uses cross-timestamping hardware (available on some Intel NICs with PCIe Precision Time Measurement or platform support) to give a more accurate correlation than repeated reads.

### Combined Deployment Pattern

A common arrangement on a robotics or automation network with multiple machines:

1. A **grandmaster** with a GNSS receiver (or a disciplined oscillator) provides UTC-traceable time and PPS.
2. `ts2phc` disciplines the grandmaster's NIC PHC from PPS and time-of-day. `ptp4l` runs as master on that NIC.
3. **PTP-aware switches** (boundary or transparent clocks) forward time to the segment.
4. Each **controller** runs `ptp4l` as a slave-only ordinary clock, disciplining its NIC PHC.
5. `phc2sys` disciplines `CLOCK_REALTIME` from the PHC, so software using `CLOCK_REALTIME` shares network-wide time.
6. **Chrony** runs only as fallback, or is configured with `refclock PHC /dev/ptp0` to track the PHC rather than compete with `phc2sys`. Two daemons must never both steer the same clock.
7. Real-time loops use `CLOCK_MONOTONIC` for period control and read synchronized time only for stamping data.

**Avoiding conflicts:** exactly one component should discipline each clock:

- PHC steered by `ptp4l` only.
- `CLOCK_REALTIME` steered by either `phc2sys` or `chronyd` (with `refclock PHC`), not both.
- With `timemaster`, a helper from linuxptp, `ptp4l` and an NTP daemon are orchestrated with a coordinated configuration; confirm behavior for your version.

Example: chrony using the PHC as a reference instead of running `phc2sys`:

```conf
# chrony.conf fragment: track the PTP hardware clock disciplined by ptp4l
# (the PHC follows the PTP timescale: confirm whether an offset is needed)
refclock PHC /dev/ptp0 poll 0 dpoll -2 offset 0 tai
```

The `tai` option tells chrony the reference is in TAI so it applies the leap-second offset. Verify the option syntax against the `chrony.conf` manual for your version.

### Verification and Monitoring

| Goal | Tool and command |
| --- | --- |
| NTP offset and status | `chronyc tracking`, `chronyc sources -v`, `ntpq -p` (for ntpd) |
| PTP daemon state | `ptp4l -m` output; `pmc -u -b 0 'GET PORT_DATA_SET'` (port state: MASTER, SLAVE, LISTENING, etc.) |
| PHC vs system clock | `phc2sys -m` output; `phc_ctl eth0 cmp` |
| Offset between two hosts | Run `ptp4l` in both and compare logs, or use the `ts2phc`/PPS output comparison with an oscilloscope or time interval counter |
| End-to-end ground truth | Route a PPS output from each node to a scope or time-interval counter, or use a hardware timestamper. Software-only verification cannot reveal errors common to both measurement paths |
| NIC timestamp capability | `ethtool -T eth0` |
| Timestamp packets | `tcpdump -i eth0 --time-stamp-precision=nano -j adapter_unsynced` (support depends on NIC and libpcap) |
| Kernel clock state | `adjtimex --print`, `timedatectl timesync-status` (for timesyncd), `cat /sys/class/ptp/ptp*/clock_name` |

**Monitoring practice:**

- Export offset, path delay, and servo state to a metrics system (for example through chrony's or `ptp4l`'s management interfaces, or a dedicated exporter).
- Alert on threshold breaches, on servo state changes (`s0` unlocked, `s1` calibrating, `s2` locked in `ptp4l` logs), and on BMCA re-elections.
- Record the grandmaster identity so an unexpected change is noticed.
- Test **holdover**: disconnect the reference and measure how quickly the clock drifts beyond the tolerance. This depends heavily on the oscillator quality.
- Test **failover**: fail the grandmaster and confirm the backup takes over within the required time and without a large step.

### Common Pitfalls

- **Two daemons steering one clock:** `chronyd` and `phc2sys`, or `ntpd` and `systemd-timesyncd`, fight each other. Disable all but one.
- **Non-PTP-aware switches in the path:** unpredictable queueing produces microsecond-scale wander that no servo removes.
- **Assuming path symmetry:** asymmetric fiber, uneven cabling, or different PHY latencies produce fixed offset errors. Calibrate against a reference.
- **Confusing TAI and UTC:** a 37 s (currently) offset appears when PHC (TAI-based) time is compared with `CLOCK_REALTIME` (UTC) without conversion. Leap seconds can produce a one-second error or a step.
- **Using wall-clock time for control periods:** synchronized time can step or be slewed, corrupting period calculations. Use monotonic clocks for intervals.
- **Virtual machines and containers:** VM clocks are noisy. Paravirtual clock sources (such as KVM's `kvm-clock`) and host-provided PTP devices (for example `ptp_kvm`) give better results than software-emulated time. Containers share the host clock, so sync the host, not the container.
- **Load-dependent errors:** validate under network load and CPU load. A clean idle-lab result often degrades in the field.
- **Power management and thermal drift:** frequency scaling does not normally change the NIC's PHC oscillator, but temperature changes shift oscillator frequency. Hardware with a better oscillator narrows this.
- **Domain and profile mismatches:** devices with different `domainNumber`, transport, or delay mechanism will not synchronize, and mixing E2E and P2P devices on one segment breaks the exchange.
- **Stepping during operation:** a clock step can cause timers, watchdogs, and message filters to misbehave. Configure servos to slew after initial lock, and record step events.
- **Security omissions:** unauthenticated time is an attack surface. Attackers who can move a clock can break TLS certificate validation, log integrity, and coordinated motion. Use NTS where possible, restrict PTP traffic to trusted network segments, and monitor for unexpected grandmaster changes.
- **Insufficient verification:** software-only offset reports come from the same clocks being measured and can mask common-mode errors.

### Design Checklist

1. Define the accuracy requirement per consumer: logging (ms), sensor fusion (tens to hundreds of µs), motion synchronization (µs or below).
2. Choose the protocol: NTP for coarse needs, PTP where accuracy or determinism requires it.
3. Select hardware: NICs with hardware timestamping and a PHC, PTP-aware switches, and a GNSS-disciplined grandmaster with holdover oscillator if UTC traceability is required.
4. Select the profile and delay mechanism, and apply them consistently across the segment.
5. Set `priority1`/`priority2` deliberately so the intended grandmaster wins and a defined backup exists.
6. Assign exactly one discipline path per clock (`ptp4l` to PHC, `phc2sys` or `chronyd` to system clock).
7. Isolate PTP traffic with VLAN and QoS, and disable features that add jitter (such as EEE) after testing.
8. Place synchronization daemons on housekeeping CPUs with suitable priority, and keep them separate from isolated real-time cores.
9. Use monotonic clocks for control timing and synchronized clocks for timestamps.
10. Verify with an independent measurement (PPS comparison), test holdover and failover, and monitor continuously.
11. Add authentication or network-level protection appropriate to the threat model.

**Conclusion**

Clock synchronization converts a set of independent oscillators into a coherent time base. NTP provides robust, wide-area, millisecond-class synchronization with mature software and an authentication path through NTS. PTP provides microsecond and better synchronization on managed LANs, and its accuracy depends on hardware timestamping, PTP-aware network equipment, and careful control of path asymmetry. The quality of any deployment is decided by the weakest link in the timestamping and network path, so each installation must be verified by independent measurement under realistic load, with clear rules about which component steers which clock.

**References**

Consult the versions matching your deployed software and hardware. Details vary between releases [Unverified for any specific release].

- IETF RFC 5905 (NTPv4), RFC 8915 (Network Time Security for NTP), and RFC 8633 (NTP best current practices).
- IEEE 1588-2008 and IEEE 1588-2019 (PTP); IEEE 802.1AS (gPTP).
- linuxptp project documentation and manual pages: `ptp4l(8)`, `phc2sys(8)`, `pmc(8)`, `ts2phc(8)`, `timemaster(8)`.
- chrony documentation: `chrony.conf(5)`, `chronyc(1)`.
- Linux kernel documentation on the PTP hardware clock subsystem, the timestamping API (`SO_TIMESTAMPING`), and the PPS subsystem.
- Vendor documentation for your NIC, switch, and grandmaster hardware.

**Related Topics**

- Time-Sensitive Networking (TSN): 802.1Qbv, 802.1Qav, 802.1Qbu, and their configuration
- EtherCAT distributed clocks and master synchronization
- GNSS timing receivers, PPS, and holdover oscillators (OCXO, rubidium)
- Sensor timestamping and hardware triggering in multi-sensor perception stacks
- Control-loop timing: `clock_nanosleep`, timer slack, and jitter budgeting
- Kernel timekeeping internals: clocksources, NTP kernel discipline (`adjtimex`), and the timekeeping subsystem
- Network Time Security and secure time distribution
- Distributed tracing and cross-host log correlation
- Latency measurement and validation with hardware timestampers and oscilloscopes
- ROS 2 time, simulated time, and message-filter synchronization