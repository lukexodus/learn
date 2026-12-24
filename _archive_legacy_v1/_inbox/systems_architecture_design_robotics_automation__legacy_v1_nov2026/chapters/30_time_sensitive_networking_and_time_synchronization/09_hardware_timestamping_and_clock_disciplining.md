## Hardware Timestamping and Clock Disciplining


### Scope and Motivation

Distributed robotic and industrial systems (multi-axis motion controllers, sensor fusion stacks, TSN-based control networks, multi-robot fleets) need a shared notion of time. Two mechanisms make that possible at sub-microsecond scale:

- **Hardware timestamping** records exactly when a frame crosses a defined point at the network interface, bypassing operating-system scheduling and queuing noise.
- **Clock disciplining** uses the resulting timestamps to steer a local clock (offset, frequency) so it tracks a reference such as a PTP grandmaster or a GNSS receiver.

**Refresher: Time Sensitive Networking (TSN)** is a family of IEEE 802.1 standards that adds deterministic latency to Ethernet. Scheduled traffic (IEEE 802.1Qbv) opens and closes transmission gates according to a cycle that every node must evaluate against the same synchronized time base. **Refresher: IEEE 1588 PTP** is a protocol that exchanges timestamped messages between a master and a slave clock to compute clock offset and path delay. **gPTP (IEEE 802.1AS)** is the TSN profile of PTP: layer 2 transport, peer-to-peer delay measurement, and a restricted feature set.

Why timing matters in robotics:

- A rotating LiDAR with angular rate $\omega$ and a target at range $r$ gives a point-position error of $\Delta x = \omega\, r\, \Delta t$. At $\omega = 1\ \text{rad/s}$, $r = 10\ \text{m}$, $\Delta t = 1\ \text{ms}$, that is 1 cm.
- A mobile base at $2\ \text{m/s}$ with a $10\ \text{ms}$ camera-to-IMU timestamp skew shows a 2 cm pose discrepancy during fusion.
- TSN gate schedules with microsecond-scale windows fail if node clocks disagree by a comparable amount.

**Key Points**

- Timestamp accuracy is bounded by where the timestamp is taken. Clock accuracy is bounded by how well the servo filters timestamp noise and oscillator wander.
- The two problems are coupled. Hardware timestamps supply low-noise measurements, and the disciplining loop turns them into a stable clock.

### Clock Fundamentals

A real clock $C(t)$ derived from an oscillator can be modeled as

$$C(t) = C(0) + \int_0^t \big(1 + \epsilon(\tau)\big)\, d\tau$$

where $\epsilon(\tau)$ is the fractional frequency error (unitless, often quoted in ppm or ppb). The time error relative to a reference is $\theta(t) = C(t) - t$, so $\dot\theta = \epsilon$.

| Term | Meaning |
| --- | --- |
| Offset | $\theta$, the instantaneous time difference to the reference |
| Skew / frequency offset | $\epsilon$, the rate at which offset grows (1 ppm means 1 µs of error per second) |
| Drift | $\dot\epsilon$, slow change of frequency (temperature, aging) |
| Jitter | Short-term phase noise (typically above 10 Hz) |
| Wander | Long-term phase variation (typically below 10 Hz) |
| PDV | Packet delay variation, the noise in network measurements |

**Stability metric.** The Allan variance of fractional frequency $\bar y$ averaged over interval $\tau$ is

$$\sigma_y^2(\tau) = \tfrac{1}{2}\,\big\langle (\bar y_{i+1} - \bar y_i)^2 \big\rangle$$

Its minimum marks the averaging time at which measurement noise and oscillator wander contribute equally. This is the natural region for a servo time constant.

**Oscillator classes (typical, vendor-dependent):** crystal oscillator (XO) at tens of ppm; temperature-compensated (TCXO) at roughly 0.1 to 2.5 ppm; oven-controlled (OCXO) at the ppb level or better; rubidium and GNSS-disciplined references better still.

### Two-Way Time Transfer Refresher

A PTP slave computes offset and delay from four timestamps:

- $t_1$: master transmits Sync (master clock)
- $t_2$: slave receives Sync (slave clock)
- $t_3$: slave transmits Delay_Req (slave clock)
- $t_4$: master receives Delay_Req (master clock)

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad \text{delay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

This assumes a symmetric path. Any asymmetry $\delta = d_{ms} - d_{sm}$ appears as an uncorrectable offset error of $\delta/2$. gPTP instead measures a per-link delay with Pdelay messages ($t_1$ request transmit, $t_2$ request receive, $t_3$ response transmit, $t_4$ response receive):

$$D = \frac{r\,(t_4 - t_1) - (t_3 - t_2)}{2}, \qquad r = \text{neighborRateRatio} = \frac{t_3^{(n)} - t_3^{(0)}}{t_4^{(n)} - t_4^{(0)}}$$

Here $r$ is the ratio of the neighbor's clock rate to the local clock rate, measured over successive Pdelay exchanges. Each bridge adds its residence time (scaled by the accumulated rate ratio) and link delay to the Follow_Up information, so the end-station recovers the grandmaster time. IEEE 802.1AS is designed to keep time error within 1 µs relative to the grandmaster over a chain of up to seven hops.

### Timestamp Capture Points

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 390" width="760" height="390" font-family="sans-serif" font-size="12">
<title>Timestamp Capture Points and Error Sources (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#222222">Timestamp Capture Points and Error Sources (svg_diagram)</text>
<rect x="30" y="45" width="220" height="42" rx="6" fill="#fde2e2" stroke="#7a2e2e" />
<text x="140" y="70" text-anchor="middle" fill="#222222">Application (user space)</text>
<line x1="250" y1="66" x2="290" y2="66" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="45" width="440" height="42" rx="6" fill="#fff4d6" stroke="#8a6d1d" />
<text x="510" y="70" text-anchor="middle" fill="#222222">Scheduler + syscall jitter: ~10 µs to ms</text>
<rect x="30" y="100" width="220" height="42" rx="6" fill="#fde9d4" stroke="#8a5a1d" />
<text x="140" y="125" text-anchor="middle" fill="#222222">Kernel network stack</text>
<line x1="250" y1="121" x2="290" y2="121" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="100" width="440" height="42" rx="6" fill="#fff4d6" stroke="#8a6d1d" />
<text x="510" y="125" text-anchor="middle" fill="#222222">SW stamp at IRQ/RX path: queueing + IRQ latency, µs-scale</text>
<rect x="30" y="155" width="220" height="42" rx="6" fill="#fdf6d4" stroke="#8a7a1d" />
<text x="140" y="180" text-anchor="middle" fill="#222222">NIC driver / DMA ring</text>
<line x1="250" y1="176" x2="290" y2="176" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="155" width="440" height="42" rx="6" fill="#fff4d6" stroke="#8a6d1d" />
<text x="510" y="180" text-anchor="middle" fill="#222222">Coalescing/DMA delay hits delivery, not HW stamps</text>
<rect x="30" y="210" width="220" height="42" rx="6" fill="#dff3df" stroke="#2e6a2e" />
<text x="140" y="235" text-anchor="middle" fill="#222222">MAC + timestamp unit (TSU)</text>
<line x1="250" y1="231" x2="290" y2="231" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="210" width="440" height="42" rx="6" fill="#e6f5e6" stroke="#2e6a2e" />
<text x="510" y="235" text-anchor="middle" fill="#222222">MAC HW stamp: ns resolution, MAC-PHY latency uncompensated</text>
<rect x="30" y="265" width="220" height="42" rx="6" fill="#d8ecfa" stroke="#1d5a8a" />
<text x="140" y="290" text-anchor="middle" fill="#222222">PHY (PCS / SerDes)</text>
<line x1="250" y1="286" x2="290" y2="286" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="265" width="440" height="42" rx="6" fill="#e3f1fb" stroke="#1d5a8a" />
<text x="510" y="290" text-anchor="middle" fill="#222222">PHY HW stamp: closest to wire, removes MII/MAC latency</text>
<rect x="30" y="320" width="220" height="42" rx="6" fill="#e4dcf5" stroke="#4a2e8a" />
<text x="140" y="345" text-anchor="middle" fill="#222222">Wire / medium</text>
<line x1="250" y1="341" x2="290" y2="341" stroke="#555555" stroke-width="1.5" />
<rect x="290" y="320" width="440" height="42" rx="6" fill="#eee9f9" stroke="#4a2e8a" />
<text x="510" y="345" text-anchor="middle" fill="#222222">Reference plane: residual cable/PHY asymmetry remains</text>
</svg>

Magnitudes in the diagram are typical and hardware-dependent. Timestamps taken lower in the stack exclude more variable latency.

Hardware timestamps are normally defined at the instant the **start-of-frame delimiter (SFD)** crosses a reference plane (the MII/GMII interface for MAC timestamping, or the PHY's line-side reference for PHY timestamping). Everything between the reference plane and the true wire boundary is a fixed latency that must be calibrated.

**Key Points**

- Software timestamps include interrupt, softirq, and scheduling noise. Hardware timestamps remove it.
- MAC-level timestamping leaves the MAC-to-PHY path (including PCS/SerDes latency, which can vary between link bring-ups on some hardware) outside the measurement. PHY-level timestamping shrinks that gap.
- Residual constant errors are fixed through calibration. Linuxptp exposes `ingressLatency`, `egressLatency`, and `delayAsymmetry` for this.

### Hardware Timestamping Architecture

**Timestamp unit (TSU).** A hardware block adjacent to the MAC (or inside the PHY) that latches the current PHC counter value on SFD detection, for received and transmitted event messages. Typical features:

- **Ingress:** the timestamp is stored in the RX descriptor, prepended to the packet buffer, or held in a per-port register or FIFO.
- **Egress:** the TX timestamp is captured on departure and later retrieved from a register or FIFO, then reported to software (on Linux, via the socket error queue).
- **Filtering:** a classifier restricts timestamping to PTP event messages (Sync, Delay_Req, Pdelay_Req, Pdelay_Resp) over L2 (EtherType 0x88F7) or UDP ports 319/320, to avoid timestamping all traffic.
- **Resolution:** the PHC increments in steps tied to the reference clock (for example 8 ns at 125 MHz). Quantization with step $\Delta$ contributes a uniform error with standard deviation $\Delta/\sqrt{12}$, about 2.3 ns RMS for $\Delta = 8\ \text{ns}$. Many designs use fractional-nanosecond increments or sub-tick interpolation to improve this.

**PTP Hardware Clock (PHC).** A free-running counter in the NIC, exposed as `/dev/ptpN`, with these control primitives:

- Frequency adjustment through an increment or addend register with fractional bits. With an increment LSB of $2^{-32}\ \text{ns}$ and a nominal 8 ns increment, the relative resolution is $2^{-32}/8 \approx 2.9\times10^{-11}$ (about 0.03 ppb). This is illustrative, and real register layouts vary.
- Phase adjustment: add an offset (slew or step) or set the absolute time.
- Auxiliary I/O: external timestamp inputs (EXTTS) to timestamp a pulse, and periodic outputs (PEROUT) to emit PPS or arbitrary-period pulses.

**One-step and two-step operation.**

| Mode | Behavior | Trade-off |
| --- | --- | --- |
| Two-step | Sync is sent, its egress timestamp is captured, and a Follow_Up carries the precise $t_1$ | Simpler hardware, but more messages and a software step per message |
| One-step | Hardware inserts $t_1$ into the Sync packet on the fly (and fixes checksums) | Fewer messages, but needs on-the-fly packet rewriting support |

**Transparent and boundary clocks.** A *boundary clock* terminates PTP on each port and regenerates it, using its own disciplined clock. A *transparent clock* forwards PTP messages and accumulates the measured residence time (egress minus ingress timestamp) into the message correction field. In gPTP, time-aware bridges act like boundary clocks with peer delay, and they compute residence time scaled by the rate ratio.

**PHY-level timestamping examples** include devices such as the TI DP83640 and Microchip LAN8814 families. Capability varies by part and driver support, so check the datasheet and kernel driver.

### Linux Timestamping Interfaces

*Driver behavior, register semantics, and defaults vary by kernel version and NIC. Verify against the target hardware.*

**Discovery.**

```bash
ethtool -T eth0
```

Illustrative output:



```
Time stamping parameters for eth0:
Capabilities:
        hardware-transmit
        software-transmit
        hardware-receive
        software-receive
        hardware-raw-clock
PTP Hardware Clock: 0
Hardware Transmit Timestamp Modes:
        off
        on
Hardware Receive Filter Modes:
        none
        ptpv2-l4-event
        ptpv2-l2-event
        ptpv2-event
```

The `PTP Hardware Clock` index maps to `/dev/ptp0`.

**Key interfaces.**

- `SIOCSHWTSTAMP` ioctl with `struct hwtstamp_config`: set `tx_type` (`HWTSTAMP_TX_OFF`, `HWTSTAMP_TX_ON`, `HWTSTAMP_TX_ONESTEP_SYNC`) and `rx_filter` (for example `HWTSTAMP_FILTER_PTP_V2_EVENT`). A driver may widen the filter (for example to `HWTSTAMP_FILTER_ALL`) and write the granted setting back, so check the returned config.
- `SO_TIMESTAMPING` socket option with flags such as `SOF_TIMESTAMPING_TX_HARDWARE`, `SOF_TIMESTAMPING_RX_HARDWARE`, `SOF_TIMESTAMPING_RAW_HARDWARE`, and the software variants.
- Timestamps are delivered through `SCM_TIMESTAMPING` ancillary data containing `struct scm_timestamping`: `ts[0]` is the software timestamp, `ts[1]` is a legacy field, and `ts[2]` is the raw hardware timestamp in the **PHC time domain**.
- TX timestamps return on the socket error queue (`MSG_ERRQUEUE`, signaled by `POLLERR`).
- PHC character device ioctls: `PTP_CLOCK_GETCAPS` (max adjustment, number of pins, PPS support), `PTP_SYS_OFFSET`, `PTP_SYS_OFFSET_EXTENDED`, `PTP_SYS_OFFSET_PRECISE`, `PTP_EXTTS_REQUEST`, `PTP_PEROUT_REQUEST`, `PTP_PIN_SETFUNC`.
- Reading the PHC through POSIX clocks: `clock_gettime(FD_TO_CLOCKID(fd), &ts)` with `FD_TO_CLOCKID(fd) = ((~(clockid_t)(fd) << 3) | 3)`. Frequency adjustment via `clock_adjtime`.

**Example: enabling hardware timestamps and reading TX timestamps in C**

```c
#include <linux/net_tstamp.h>
#include <linux/sockios.h>
#include <linux/errqueue.h>
#include <net/if.h>
#include <sys/ioctl.h>
#include <sys/socket.h>
#include <string.h>
#include <stdio.h>
#include <time.h>

/* Configure NIC timestamping and socket timestamp reporting. */
static int enable_hw_timestamping(int fd, const char *ifname)
{
    struct hwtstamp_config cfg;
    struct ifreq ifr;
    memset(&cfg, 0, sizeof(cfg));
    memset(&ifr, 0, sizeof(ifr));

    cfg.tx_type   = HWTSTAMP_TX_ON;
    cfg.rx_filter = HWTSTAMP_FILTER_PTP_V2_EVENT;

    strncpy(ifr.ifr_name, ifname, IFNAMSIZ - 1);
    ifr.ifr_data = (void *)&cfg;
    if (ioctl(fd, SIOCSHWTSTAMP, &ifr) < 0) {
        perror("SIOCSHWTSTAMP");
        return -1;
    }
    /* cfg.rx_filter now holds what the driver actually granted. */

    int flags = SOF_TIMESTAMPING_TX_HARDWARE |
                SOF_TIMESTAMPING_RX_HARDWARE |
                SOF_TIMESTAMPING_RAW_HARDWARE;
    if (setsockopt(fd, SOL_SOCKET, SO_TIMESTAMPING, &flags, sizeof(flags)) < 0) {
        perror("SO_TIMESTAMPING");
        return -1;
    }
    return 0;
}

/* After sendto(), poll() for POLLERR, then read the TX timestamp. */
static int read_tx_timestamp(int fd, struct timespec *hw)
{
    char data[256], ctrl[512];
    struct iovec iov = { data, sizeof(data) };
    struct msghdr msg;
    memset(&msg, 0, sizeof(msg));
    msg.msg_iov = &iov;
    msg.msg_iovlen = 1;
    msg.msg_control = ctrl;
    msg.msg_controllen = sizeof(ctrl);

    if (recvmsg(fd, &msg, MSG_ERRQUEUE) < 0)
        return -1;

    for (struct cmsghdr *c = CMSG_FIRSTHDR(&msg); c; c = CMSG_NXTHDR(&msg, c)) {
        if (c->cmsg_level == SOL_SOCKET && c->cmsg_type == SCM_TIMESTAMPING) {
            struct scm_timestamping *tss = (struct scm_timestamping *)CMSG_DATA(c);
            *hw = tss->ts[2];   /* raw hardware time, PHC domain */
            return 0;
        }
    }
    return -1;
}
```

The returned time is in the PHC domain and is not directly comparable to `CLOCK_REALTIME` until the PHC and the system clock are related (see the disciplining pipeline below).

**Key Points**

- Request `RAW_HARDWARE` and read `ts[2]`. `ts[1]` is legacy.
- Set the RX filter narrowly. Timestamping every frame can reduce throughput on some NICs [Unverified, hardware-specific].
- A TX timestamp may be late or lost under load. Applications and daemons need a timeout (linuxptp exposes `tx_timestamp_timeout`).

### Clock Disciplining Theory

Disciplining closes a control loop: measure the offset $e[k]$ between a local clock and a reference at sample $k$, then adjust the clock frequency (and occasionally phase) to drive $e$ to zero.

**Plant model.** Phase is the integral of frequency, so a clock is an integrator. If the commanded frequency correction is $u$ (in ppb, equivalent to ns/s), then

$$e[k+1] = e[k] + \big(\epsilon_0 + u[k]\big)\,T_s$$

where $\epsilon_0$ is the uncorrected frequency error and $T_s$ is the sample interval.

**PI servo.** The standard controller (used by linuxptp, and structurally by chrony's PLL-style loops) is

$$u[k] = -\Big(K_p\, e[k] + K_i \sum_{j \le k} e[j]\, T_s\Big)$$

The proportional term damps phase error. The integral term learns the oscillator's frequency offset, so that the steady-state error is zero.

**Stability.** For $T_s = 1$ (gains per sample), the closed-loop characteristic polynomial is

$$z^2 - (2 - K_p - K_i)\, z + (1 - K_p) = 0$$

Applying the Jury criteria, stability requires $K_i > 0$, $K_p < 2$, and $2K_p + K_i < 4$. For $K_p = 0.7$, $K_i = 0.3$ the poles are complex with magnitude $\sqrt{0.3} \approx 0.55$, so transients decay geometrically. This ignores measurement delay and quantization. In continuous-time approximation, the loop behaves as a second-order system with $\omega_n = \sqrt{K_i}$ and damping $\zeta = K_p / (2\sqrt{K_i})$.

**Bandwidth trade-off.**

- High loop bandwidth tracks oscillator wander and temperature drift quickly, but passes PDV and quantization noise into the clock.
- Low loop bandwidth filters measurement noise, but lets oscillator wander through and recovers slowly after disturbances.
- A good time constant sits near the minimum of the Allan deviation of the local oscillator-and-measurement combination. A better oscillator (OCXO) justifies a lower bandwidth.

**Estimating initial frequency.** Servos commonly use two initial samples to estimate frequency error before closing the loop:

$$\hat\epsilon = \frac{e_2 - e_1}{t_2 - t_1}$$

**Step versus slew.** Large initial errors are corrected by stepping the clock (a discontinuity). Subsequent corrections are made by slewing (changing the frequency), which keeps time monotonic. Linuxptp's servo moves through `UNLOCKED`, `JUMP`, and `LOCKED` states.

```mermaid
stateDiagram-v2
    [*] --> UNLOCKED: "s0: first sample"
    UNLOCKED --> JUMP: "s1: second sample gives frequency estimate"
    JUMP --> LOCKED: "s2: PI control, slew only"
    LOCKED --> UNLOCKED: "offset exceeds step_threshold, if enabled"
```

**Delay filtering.** Path delay measurements can be filtered (for example a moving median) to reject outliers caused by queuing. In TSN networks with time-aware bridges, PDV is small, but this still helps on mixed networks.

**Example: simulating a PI servo in Python**

```python
import numpy as np

def simulate(kp, ki, n=600, Ts=1.0, f0_ppb=25_000.0, noise_ns=20.0, seed=1):
    """Offset in ns, frequency in ppb (ppb == ns/s)."""
    rng = np.random.default_rng(seed)
    offset = 5_000.0          # initial offset: 5 us
    integ = 0.0
    hist = []
    for _ in range(n):
        measured = offset + rng.normal(0.0, noise_ns)   # timestamp noise
        integ += ki * measured
        u = -(kp * measured + integ)                    # ppb correction
        offset += (f0_ppb + u) * Ts                     # plant: integrator
        hist.append(offset)
    return np.array(hist)

trace = simulate(kp=0.7, ki=0.3)
print("final RMS offset (ns):", trace[-100:].std())
```

**Expected behavior:** the offset decays within a few tens of samples, and the residual scatter is governed by the timestamp noise scaled by the loop gains. Raising $K_p$ and $K_i$ speeds convergence but increases residual jitter, and exceeding the stability bounds above makes the loop oscillate.

**Key Points**

- Hardware timestamps reduce measurement noise, which allows higher servo bandwidth and tighter lock for the same oscillator.
- Frequency learning (the integral term) is what keeps long-term error bounded. Phase-only corrections would leave a ramp error of $\epsilon_0\, t$.
- Linuxptp's default PI constants are on the order of 0.7 and 0.3 for a 1-second sync interval and scale with the interval [Unverified for specific versions]. Check your version's documentation.

### Linux Disciplining Pipeline

A typical node disciplines two clocks in cascade: the NIC's PHC (accurate, directly tied to timestamps) and the system clock (used by applications).

```mermaid
flowchart LR
    GNSS["GNSS receiver: PPS + NMEA"] -->|PPS| TS2PHC["ts2phc"]
    TS2PHC -->|"adjfine / settime"| PHCGM[("Grandmaster PHC")]
    PHCGM -->|"Sync / Follow_Up"| NET["TSN bridges: gPTP"]
    NET -->|"Sync / Follow_Up"| PTP4L["ptp4l (slave)"]
    PTP4L -->|"PI servo: adjfine"| PHCS[("Slave PHC")]
    PHCS -->|"PTP_SYS_OFFSET ioctls"| PHC2SYS["phc2sys"]
    PHC2SYS -->|"clock_adjtime"| SYS["CLOCK_REALTIME / CLOCK_TAI"]
    PHCS -->|"PEROUT pulse"| TRIG["Sensor / actuator trigger"]
```

**Components.**

- `ptp4l` runs the PTP/gPTP state machine, collects hardware timestamps, runs the servo, and disciplines the PHC.
- `phc2sys` disciplines the system clock from the PHC (or the reverse on a grandmaster), using paired readings of the system clock and PHC.
- `ts2phc` disciplines a grandmaster PHC from an external PPS (for example a GNSS receiver), using EXTTS timestamps of the pulse and a time-of-day source (for example NMEA) to resolve the second.
- `chronyd` can use the PHC as a reference clock (`refclock PHC`) as an alternative to `phc2sys`.

**Cross-timestamping the PHC and system clock.** A software read of two different clocks has an uncertainty bounded by the read window.

- `PTP_SYS_OFFSET_EXTENDED` returns triplets (system time before, PHC time, system time after). The tightest window gives the best estimate, with uncertainty about half the window.
- `PTP_SYS_OFFSET_PRECISE` uses hardware-assisted cross-timestamping when the platform provides it (for example mechanisms that snapshot both clocks simultaneously). It removes most of the read-window error.
- PCIe Precision Time Measurement (PTM), where supported by the NIC, chipset, and driver, provides a hardware path for relating device and host clocks.

**Time scales.** PTP time is on the TAI scale. UTC differs by the leap-second offset (37 s since the leap second at the end of 2016; check current IERS bulletins). `phc2sys -w` waits for `ptp4l` and applies the UTC offset when disciplining `CLOCK_REALTIME`. `CLOCK_TAI` avoids leap-second discontinuities and is the usual time base for scheduled transmission.

### Configuration Examples

**gPTP end-station (hardware timestamping, layer 2, peer delay)**

```ini
# /etc/linuxptp/gptp-slave.cfg (derived from the standard gPTP profile)
[global]
gmCapable               0
priority1               248
priority2               248
logAnnounceInterval     0
logSyncInterval         -3
syncReceiptTimeout      3
neighborPropDelayThresh 800
min_neighbor_prop_delay -20000000
assume_two_step         1
path_trace_enabled      1
follow_up_info          1
transportSpecific       0x1
ptp_dst_mac             01:80:C2:00:00:0E
network_transport       L2
delay_mechanism         P2P
time_stamping           hardware
clock_servo             pi
tx_timestamp_timeout    20
first_step_threshold    0.00002
```

**Run the daemons**

```bash
# Discipline the NIC PHC from the gPTP grandmaster
ptp4l -i eth0 -f /etc/linuxptp/gptp-slave.cfg -m

# Discipline the system clock from the PHC
phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Illustrative `ptp4l` output**



```
ptp4l[1023.456]: master offset         -8 s2 freq   +1520 path delay       742
ptp4l[1024.456]: master offset          5 s2 freq   +1527 path delay       741
```

The fields are the measured offset in ns, servo state (`s0`, `s1`, `s2`), applied frequency correction in ppb, and the measured path delay in ns.

**GNSS grandmaster sketch (PHC from PPS)**

```ini
# ts2phc.cfg
[global]
ts2phc.pulsewidth     100000000
[eth0]
ts2phc.channel        0
ts2phc.extts_polarity rising
```

```bash
ts2phc -f ts2phc.cfg -s generic -m
```

The PPS input must be routed to a PHC pin (configured through the PHC's pin interface), and the exact options depend on the linuxptp version and NIC.

**chrony using the PHC (alternative to `phc2sys`)**



```
refclock PHC /dev/ptp0 poll 0 dpoll -2 offset -37
```

The `-37` converts TAI to UTC for the current leap-second offset.

**Scheduled transmission (concept).** To transmit at a precise instant, an application sets `SO_TXTIME` and attaches a transmit time (in `CLOCK_TAI`) to each packet. Qdiscs such as `etf` and `taprio` (with NIC offload where supported) release the frame at the requested time. This only works as well as the PHC-to-`CLOCK_TAI` relationship maintained by the disciplining pipeline.

### Holdover, Steps, and Leap Seconds

**Holdover.** When the reference is lost, the clock free-runs with its last frequency estimate. The time error grows as

$$\theta(t) \approx \theta_0 + \epsilon_0\, t + \tfrac{1}{2} D\, t^2$$

where $\epsilon_0$ is the residual frequency error and $D$ is the drift rate. Worked example: to stay within 1 µs for 10 s of holdover, the residual frequency error must be below $1\ \mu\text{s} / 10\ \text{s} = 100\ \text{ppb}$ (ignoring drift). This is why oscillator class determines how long a system can ride through a grandmaster failover.

**Steps.** Linux can slew `CLOCK_REALTIME` by at most about ±500 ppm, so large corrections take a long time. Systems with strict monotonicity needs should step only at startup (before applications run) and slew afterwards.

**Leap seconds.** Prefer `CLOCK_TAI` or PHC time for control logic and scheduling, and convert to UTC only at the edges (logging, human-facing timestamps).

### Integration in Robotics and Automation Architectures

- **Time domains.** Use a gPTP domain for the control network, tied to a grandmaster (ideally GNSS-disciplined or holdover-capable), and keep it separate from enterprise or IT time domains. gPTP (IEEE 802.1AS-2020) also supports multiple domains for redundant time distribution.
- **TSN schedules.** Gate control lists for 802.1Qbv are anchored to a base time on the synchronized clock. If a node's clock drifts relative to the bridges, its frames miss their windows. Monitoring time error is therefore a safety-relevant function, not only a diagnostic one.
- **Sensor timestamping.** Prefer sensors that stamp data in hardware using PTP or gPTP (many LiDARs and industrial cameras support this) or that accept PPS plus a time-of-day message. Where a sensor cannot, use a PHC `EXTTS` input to timestamp its strobe in the PHC domain, and convert that to the system time base.
- **Actuation and triggers.** PHC `PEROUT` can drive camera triggers or other synchronized events at precise PHC times, independent of OS jitter.
- **Middleware.** Message stamps in frameworks such as ROS 2 typically come from the system clock by default. For tight fusion, make sure that clock is disciplined from the PHC, and prefer sensor-originated stamps over receive-time stamps.
- **Fault management.** Handle grandmaster loss (best-master-clock re-election and holdover), servo `UNLOCKED` transitions, and time jumps. Applications should consume a time-quality indicator and degrade gracefully (for example, widening fusion tolerances or switching to a safe state) when time quality drops.

### Monitoring and Validation

**Runtime monitoring.**

```bash
pmc -u -b 0 -t 1 'GET TIME_STATUS_NP'
pmc -u -b 0 -t 1 'GET CURRENT_DATA_SET'
phc_ctl eth0 get
phc_ctl eth0 cmp
```

`TIME_STATUS_NP` reports master offset, grandmaster presence and identity, and the accumulated rate offset. `CURRENT_DATA_SET` reports `offsetFromMaster` and `meanPathDelay`. The `-t 1` option selects the gPTP transport-specific value.

**Ground-truth validation.** Software-reported offsets only measure what the servo believes. To measure real time error:

- Output PPS from the PHCs of two nodes and compare edges on an oscilloscope or time interval counter. The edge difference is the actual alignment, including calibration errors the servo cannot see.
- Compute statistics such as maximum absolute time error, constant time error (a mean offset, often calibratable) and dynamic time error (the varying part, characterized with MTIE and TDEV).
- Log offset over long runs, and compute Allan or time deviation to verify the loop bandwidth is well matched to the oscillator.

**Alarm thresholds.** Typical triggers include offset magnitude above a budget derived from the control cycle, servo state leaving `LOCKED`, grandmaster identity changes, and neighbor propagation delay exceeding a configured threshold.

### Error Budget and Common Pitfalls

| Error source | Nature | Mitigation |
| --- | --- | --- |
| Timestamp quantization | Random, $\Delta/\sqrt{12}$ | Finer PHC increment, interpolation |
| MAC/PHY/SerDes latency | Constant (may vary per link-up) | PHY timestamping, latency calibration |
| Path asymmetry (cable, optics, wavelength) | Constant | Calibration, symmetric media |
| PDV in non-TSN switches | Random, large | Transparent or boundary clocks, TSN bridges |
| Oscillator wander | Slow, random | Better oscillator, tuned loop bandwidth |
| PHC-to-system-clock read latency | Random | Hardware cross-timestamping, tight read windows |

**Pitfalls.**

- **Two controllers on one clock.** Running `phc2sys` and `chronyd` (or NTP) against the same system clock makes them fight. Give each clock exactly one owner.
- **Energy-Efficient Ethernet (EEE).** EEE low-power transitions add variable latency to links and are commonly disabled on PTP links.
- **RX filter mismatch.** VLAN-tagged or unexpected encapsulations may not match the NIC's classifier, silently producing no hardware timestamps. Check `ethtool -T` and the granted filter.
- **TX timestamp timeouts.** Messages like "timed out while polling for tx timestamp" typically indicate a driver or hardware problem, a busy error queue, or a disabled timestamp path.
- **Power management.** Deep CPU C-states, frequency scaling, and PCIe link power states can increase PHC read latency and jitter, degrading cross-timestamp quality.
- **Virtualization.** Guests may lack direct PHC access. Paravirtual PHC options (for example `ptp_kvm`) or PCI passthrough of the NIC are used, with different accuracy.
- **Stepping under load.** Stepping `CLOCK_REALTIME` while control applications run can break timeout and scheduling logic.
- **Unverified calibration.** Latency and asymmetry values copied from datasheets can be wrong for a specific board. Validate with a PPS comparison.

### Design Checklist

1. Choose the timestamp reference plane: MAC-level for cost, PHY-level for tighter bounds.
2. Verify NIC and driver support (`ethtool -T`), including the RX filter and TX timestamp reporting.
3. Select the oscillator class from the required holdover and servo bandwidth.
4. Define time domains, the grandmaster source (GNSS or holdover-capable), and redundancy.
5. Configure the PHC servo, then relate the PHC to the system clock with one controller per clock.
6. Calibrate ingress, egress, and asymmetry values, and verify with a hardware PPS measurement.
7. Anchor TSN schedules and scheduled transmission to the synchronized time base (`CLOCK_TAI`).
8. Monitor offset, servo state, and grandmaster changes, and define the application's behavior when time quality degrades.

**Conclusion**

Hardware timestamping removes the dominant source of timing noise (operating-system latency) by capturing the SFD crossing in the MAC or PHY against a PHC. Clock disciplining then converts those low-noise measurements into a stable, correctable clock using a PI-style servo whose bandwidth is matched to the oscillator's stability. In a robotics and automation architecture the result is a hierarchy: a reference (GNSS or grandmaster), a PHC on each node, a system clock derived from the PHC, and hardware I/O (PPS in and out, scheduled transmission) that all share one time base. The accuracy is bounded in the end by calibration quality, path asymmetry, and holdover performance, so validation against an independent hardware reference is part of the design.

**Related Topics**

- IEEE 802.1AS-2020 multi-domain and redundant grandmaster designs
- Best Master Clock Algorithm and grandmaster failover behavior
- IEEE 802.1Qbv time-aware shaping and Linux `taprio`/`etf` qdiscs
- Per-stream filtering and policing (IEEE 802.1Qci) and time-based gating
- White Rabbit and sub-nanosecond synchronization
- PCIe Precision Time Measurement and host-device clock relation
- Allan deviation, TDEV, and MTIE analysis for servo tuning
- ROS 2 time sources and sensor timestamp pipelines
- EtherCAT distributed clocks versus PTP-based synchronization
- GNSS holdover, spoofing detection, and time-integrity monitoring