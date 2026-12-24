## Time Synchronization Verification


### Overview

Time synchronization verification is the discipline of proving that clocks across an industrial network agree with each other, and with a reference such as UTC or TAI, within the accuracy an application requires. Configuring NTP or PTP is not enough. A device can report "synchronized" while carrying a large hidden error from path asymmetry, an overloaded switch, a spoofed GNSS signal, or a misconfigured profile.

Verification answers four questions:

1. **Is the clock locked?** The servo is in a locked state and a valid source is selected.
2. **How large is the error?** Offset, jitter, and wander are measured against a trustworthy reference.
3. **Is the error stable over time?** Statistics such as MTIE and TDEV are computed over long windows.
4. **Does the application actually benefit?** Timestamps, sampled values, and motion axes show the expected alignment.

### Foundational Concepts

**Refreshers on protocols**

- **NTP (Network Time Protocol, RFC 5905):** A hierarchical protocol with stratum levels. It typically gives sub-millisecond accuracy on a LAN, using software timestamps and statistical filtering. Implementations include `chronyd`, `ntpd`, and Windows Time (`w32time`).
- **PTP (Precision Time Protocol, IEEE 1588-2008 / 1588-2019):** A master-slave protocol that exchanges timestamped messages (Sync, Follow_Up, Delay_Req, Delay_Resp, or Pdelay messages). With hardware timestamping and on-path support (boundary or transparent clocks), it can reach sub-microsecond accuracy. The Best Master Clock Algorithm (BMCA) elects the grandmaster. PTP time scale is TAI, so a UTC offset is distributed in the Announce message.
- **gPTP (IEEE 802.1AS):** A Layer 2 profile of PTP for Time-Sensitive Networking (TSN). It uses peer delay only and the multicast address `01-80-C2-00-00-0E`.
- **Power profile (IEEE C37.238 / IEC/IEEE 61850-9-3):** A Layer 2 PTP profile for substations. It carries extra TLVs reporting grandmaster and network time inaccuracy.

**Terminology**

| Term | Meaning |
| --- | --- |
| Offset (time error, TE) | Difference between a clock's time and the reference time at one instant |
| Jitter | Short-term variation of the offset (conventionally above 10 Hz) |
| Wander | Long-term variation of the offset (conventionally below 10 Hz) |
| Drift / frequency offset | Rate at which a clock gains or loses time, in ppm or ppb |
| Path delay | One-way or mean delay of timing messages between nodes |
| Asymmetry | Difference between forward and reverse delay |
| Holdover | Ability of a clock to keep time after losing its reference |
| Packet delay variation (PDV) | Variation in message delay caused by queuing in switches |
| cTE / dTE | Constant and dynamic components of time error |

Frequency error converts directly to time error. A clock with a fractional frequency offset $y$ accumulates

$$x(t) = x_0 + y \cdot t$$

so a 10 ppm crystal drifts $10 \times 10^{-6} \times 86400\ \text{s} = 0.864\ \text{s}$ per day. With 1 ppb of residual frequency error, a 1.5 µs budget is consumed in $t = 1.5\times10^{-6} / 10^{-9} = 1500\ \text{s}$. This is why holdover verification matters.

### Accuracy Requirements by Application

The values below are typical industry guidance. Confirm them against the relevant standard and vendor documentation.

| Application | Typical requirement |
| --- | --- |
| Log correlation, IT event ordering | 1 ms to 1 s |
| SCADA sequence of events (SOE) | ~1 ms |
| Distributed control, historian timestamping | 100 µs to 1 ms |
| IEC 61850 sampled values, synchrophasors (PMU) | ≤ 1 µs |
| Coordinated motion control (e.g., EtherCAT DC, CIP Motion, PROFINET IRT) | typically ≤ 1 µs; often much tighter |
| 5G TDD fronthaul/phase sync | ~1.5 µs end-to-end |

**Key Points**

- Set the verification budget from the application requirement, then allocate it among grandmaster error, network error, and end-device error.
- Test equipment should be considerably more accurate than the system under test. A 4:1 ratio is a common metrology guideline.

### Measurement Theory

#### Two-Way Exchange

PTP's delay request-response mechanism uses four timestamps:

- $t_1$: master transmits Sync
- $t_2$: slave receives Sync
- $t_3$: slave transmits Delay_Req
- $t_4$: master receives Delay_Req

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 405" width="700" height="405" font-family="sans-serif" font-size="13">
<text x="350" y="22" text-anchor="middle" font-weight="bold">PTP Delay Request-Response Exchange (svg_diagram)</text>
<text x="170" y="52" text-anchor="middle">Master clock</text>
<text x="520" y="52" text-anchor="middle">Slave clock</text>
<line x1="170" y1="62" x2="170" y2="350" stroke="currentColor" stroke-width="2" />
<line x1="520" y1="62" x2="520" y2="350" stroke="currentColor" stroke-width="2" />
<line x1="170" y1="100" x2="520" y2="140" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="330" y="100" text-anchor="middle">Sync (t1 via Follow_Up if two-step)</text>
<text x="160" y="104" text-anchor="end">t1</text>
<text x="530" y="144" text-anchor="start">t2</text>
<line x1="520" y1="200" x2="170" y2="240" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="345" y="200" text-anchor="middle">Delay_Req</text>
<text x="530" y="204" text-anchor="start">t3</text>
<text x="160" y="244" text-anchor="end">t4</text>
<line x1="170" y1="280" x2="520" y2="320" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<text x="330" y="280" text-anchor="middle">Delay_Resp (carries t4)</text>
<text x="350" y="375" text-anchor="middle">offset = ((t2 - t1) - (t4 - t3)) / 2</text>
<text x="350" y="395" text-anchor="middle">meanPathDelay = ((t2 - t1) + (t4 - t3)) / 2</text>
</svg>

Assume symmetric path delay $d$ and slave-minus-master offset $o$. Then $t_2 - t_1 = d + o$ and $t_4 - t_3 = d - o$, which gives

$$o = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}, \qquad d = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

#### Asymmetry Error

The protocol cannot detect path asymmetry on its own. If the forward delay is $d_{ms}$ and the reverse delay is $d_{sm}$, the computed offset carries a constant error of

$$\epsilon = \frac{d_{ms} - d_{sm}}{2}$$

The slave reports a small offset while being wrong by $\epsilon$. Because the error is constant, statistics such as jitter and RMS will not reveal it. Only an independent reference measurement, such as a 1PPS comparison, can.

A 100 ns difference in cable length-induced delay (about 20 m of cable at roughly 5 ns/m) produces 50 ns of error.

#### Statistical Metrics

For a time-error series $x_i$ with $N$ samples:

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}$$

Maximum Time Interval Error (MTIE) for an observation window $\tau$ is the largest peak-to-peak time error found in any window of that length:

$$\mathrm{MTIE}(\tau) = \max_{t_0}\left[\max_{t_0 \le t \le t_0+\tau} x(t) - \min_{t_0 \le t \le t_0+\tau} x(t)\right]$$

Time Deviation (TDEV) characterizes noise by timescale:

$$\mathrm{TDEV}(\tau) = \sqrt{\frac{\tau^2}{3}\,\mathrm{MVAR}(\tau)}$$

where $\mathrm{MVAR}$ is the modified Allan variance. MTIE is typically compared against a mask; TDEV helps identify the noise type (white PM, flicker, random walk).

### Verification Layers

```mermaid
flowchart TB
    L1["Layer 1: Protocol self-report - chronyc, ntpq, ptp4l, pmc, w32tm"]
    L2["Layer 2: Packet-level evidence - capture, correctionField, message rates"]
    L3["Layer 3: Independent physical reference - 1PPS and time interval counter"]
    L4["Layer 4: Application-level validation - SOE injection, sampled value alignment"]
    L1 --> L2 --> L3 --> L4
```

| Layer | Evidence | Strength | Blind spot |
| --- | --- | --- | --- |
| 1. Protocol self-report | Offset, state, stats from the device itself | Cheap, continuous | Cannot see asymmetry; trusts its own timestamps |
| 2. Packet-level | Captures, rates, TLVs, residence times | Reveals misconfiguration and path problems | Capture device timestamp accuracy |
| 3. Physical reference | 1PPS comparison with scope/counter | Ground truth, includes asymmetry | Needs access and cable calibration |
| 4. Application | Real events timestamped by multiple devices | Proves fitness for purpose | Hard to attribute errors to a cause |

**Key Points**

- Layer 1 alone is a self-assessment. For acceptance testing, include at least Layer 3 on a sample of nodes.
- Use Layer 1 and 2 for continuous monitoring and Layer 3 for commissioning and periodic audits.

### Verifying NTP

#### chrony

**Example**

```bash
chronyc tracking
chronyc sources -v
chronyc sourcestats -v
chronyc ntpdata 192.168.10.1
chronyc authdata
```

**Output** (illustrative)



```
Reference ID    : C0A80A01 (192.168.10.1)
Stratum         : 3
Ref time (UTC)  : Sun Oct 04 03:00:12 2026
System time     : 0.000000312 seconds fast of NTP time
Last offset     : +0.000000287 seconds
RMS offset      : 0.000000441 seconds
Frequency       : 12.345 ppm slow
Residual freq   : +0.001 ppm
Skew            : 0.042 ppm
Root delay      : 0.000412345 seconds
Root dispersion : 0.000098765 seconds
Update interval : 64.2 seconds
Leap status     : Normal
```

Interpretation:

- **System time** is the current estimated error of the system clock relative to NTP time.
- **RMS offset** is a long-term average of recent offsets. Compare it against the budget.
- **Skew** is the estimated error bound of the frequency; large values mean the clock has not stabilized.
- **Root delay / root dispersion** describe the accumulated path to the primary reference. A commonly used bound on absolute error is $|\text{System time}| + \text{Root dispersion} + \text{Root delay}/2$.
- **Leap status** other than `Normal` (for example `Not synchronised`) means the clock should not be trusted.



```
MS Name/IP address         Stratum Poll Reach LastRx Last sample
===============================================================================
^* gm1.plant.local               2   6   377    21   +312ns[ +401ns] +/-  190us
^+ gm2.plant.local               2   6   377    22   -1.1us[-1.1us] +/-  205us
^? 10.20.30.40                   0   6     0     -     +0ns[   +0ns] +/-    0ns
```

- Mode `^` = server, `=` = peer, `#` = local reference clock.
- State `*` = currently selected, `+` = combined, `-` = not combined, `?` = unreachable or unusable, `x` = falseticker, `~` = too variable.
- **Reach** is an octal shift register of the last 8 polls. `377` means all 8 succeeded; `0` means none did.

#### ntpd

```bash
ntpq -p
ntpq -c rv
ntpstat
```



```
     remote           refid      st t when poll reach   delay   offset  jitter
==============================================================================
*10.0.0.1        .GPS.            1 u   33   64  377    0.412    0.018   0.007
+10.0.0.2        .GPS.            1 u   40   64  377    0.431   -0.011   0.009
 10.0.0.9        .INIT.          16 u    -   64    0    0.000    0.000   0.000
```

Delay, offset, and jitter are in milliseconds. Tally codes: `*` system peer, `+` candidate, `#` selected but excess, `o` PPS peer, `x` falseticker, `-` outlier, blank = rejected. Stratum 16 means unsynchronized.

#### Windows Time



```
w32tm /query /status
w32tm /query /source
w32tm /query /peers
w32tm /stripchart /computer:192.168.10.1 /samples:10 /dataonly
```

`/stripchart` prints the offset to a chosen server per sample, which is useful for a quick check. Windows Time is generally not suited to sub-millisecond requirements unless the platform documents support for tighter accuracy. Behavior varies by Windows version and configuration.

#### Common NTP Findings

- **Reach 0 or low:** UDP port 123 blocked, wrong address, or server down.
- **Large jitter:** congested path, virtualization, or CPU contention.
- **Only one source:** no falseticker protection. Use at least three, preferably four, independent sources.
- **Mixed smeared and non-smeared sources:** during a leap second, a smearing server (linear smear over many hours) differs from true UTC by up to about 0.5 s. Do not mix them.

### Verifying PTP

#### Hardware Timestamping Capability

```bash
ethtool -T eth0
```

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

If `hardware-transmit` and `hardware-receive` are absent, the NIC falls back to software timestamps, which adds microseconds to tens of microseconds of jitter. This is a frequent root cause for poor results.

#### linuxptp Servo Output

```bash
sudo ptp4l -i eth0 -f /etc/linuxptp/ptp4l.conf -m
sudo phc2sys -s eth0 -c CLOCK_REALTIME -w -m
```

**Output** (illustrative)



```
ptp4l[3021.402]: [eth0] master offset         -9 s2 freq   +1522 path delay       742
ptp4l[3022.402]: [eth0] master offset         14 s2 freq   +1541 path delay       741
phc2sys[3022.510]: CLOCK_REALTIME phc offset        -5 s2 freq   +1000 delay    600
```

| Field | Meaning |
| --- | --- |
| `master offset` | Estimated slave time minus master time, in ns |
| `s0` / `s1` / `s2` | Servo state: unlocked / clock step / locked |
| `freq` | Frequency adjustment applied, in ppb |
| `path delay` | Mean path delay, in ns |

Verification points:

- The servo stays in `s2`. Frequent returns to `s0` or `s1` indicate instability or large steps.
- `path delay` is stable. Sudden jumps suggest a route or asymmetry change.
- Two daemons are not both disciplining the system clock (for example `chronyd` and `phc2sys`).

Use `summary_interval` in `ptp4l.conf` to get periodic statistics:



```
ptp4l: rms   12 max   31 freq  +4520 +/-   8 delay   810 +/-   3
```

#### Management Queries with pmc

```bash
pmc -u -b 0 'GET CURRENT_DATA_SET'
pmc -u -b 0 'GET PARENT_DATA_SET'
pmc -u -b 0 'GET TIME_STATUS_NP'
pmc -u -b 0 'GET PORT_DATA_SET'
pmc -u -b 0 'GET DEFAULT_DATA_SET'
```



```
sending: GET CURRENT_DATA_SET
    001122.fffe.334455-0 seq 0 RESPONSE MANAGEMENT CURRENT_DATA_SET
        stepsRemoved     1
        offsetFromMaster -8.0
        meanPathDelay    741.0
```

Check the following:

- `stepsRemoved` matches the expected topology depth.
- `grandmasterIdentity` is the intended grandmaster on every node. Different values across nodes indicate a split domain or BMCA conflict.
- `domainNumber` is identical on all nodes of the synchronization domain.
- `portState` is `SLAVE` on the expected uplink, `MASTER` on downstream ports, and `PASSIVE`/`LISTENING` only where intended. Persistent `LISTENING` suggests Announce messages are not arriving.
- `gmPresent` in `TIME_STATUS_NP` is `true`.

#### Interpreting Clock Quality Attributes

Announce messages advertise the grandmaster's quality, and these values determine BMCA outcomes.

| clockClass | Meaning |
| --- | --- |
| 6 | Locked to a primary reference (e.g., GNSS) |
| 7 | Primary reference in holdover, within specification |
| 13 | Application-specific reference, locked |
| 14 | Application-specific reference, holdover within specification |
| 52, 58, 187, 193 | Degraded holdover (out of specification) alternatives |
| 248 | Default; free-running |
| 255 | Slave-only |

| clockAccuracy | Bound |
| --- | --- |
| 0x20 | 25 ns |
| 0x21 | 100 ns |
| 0x22 | 250 ns |
| 0x23 | 1 µs |
| 0x24 | 2.5 µs |
| 0x25 | 10 µs |
| 0x31 | > 10 s |
| 0xFE | Unknown |

| timeSource | Meaning |
| --- | --- |
| 0x10 | Atomic clock |
| 0x20 | GNSS |
| 0x40 | Terrestrial radio |
| 0x50 | PTP |
| 0x60 | NTP |
| 0xA0 | Internal oscillator |

A grandmaster advertising class 6 and `0x20` (GNSS) while its antenna is disconnected indicates a misreporting device. Cross-check the advertised state against the device's own GNSS status page.

The Announce message also carries `currentUtcOffset` (TAI minus UTC, 37 s at the last known value) and leap-second flags. A wrong UTC offset yields a whole-second error between PTP-derived UTC and true UTC while PTP-to-PTP agreement remains perfect.

#### Packet-Level Verification

Capture on a mirror port, ideally with a hardware-timestamping capture device.

```bash
sudo tcpdump -i eth0 -nn -tt -w ptp.pcap 'ether proto 0x88f7 or udp port 319 or udp port 320'
```

Transport details:

- PTP over UDP/IPv4 uses ports 319 (event) and 320 (general), multicast `224.0.1.129` (and `224.0.0.107` for peer delay).
- Layer 2 PTP uses EtherType `0x88F7`, multicast `01-1B-19-00-00-00` (and `01-80-C2-00-00-0E` for gPTP/peer delay).

Wireshark filters: `ptp`, `ptp.v2.messagetype == 0` (Sync), `ptp.v2.domainnumber == 0`, `ptp.v2.sequenceid`. Use Wireshark's field completion to confirm the exact field names for your version.

| messageType | Message |
| --- | --- |
| 0x0 | Sync |
| 0x1 | Delay_Req |
| 0x2 / 0x3 | Pdelay_Req / Pdelay_Resp |
| 0x8 | Follow_Up |
| 0x9 | Delay_Resp |
| 0xA | Pdelay_Resp_Follow_Up |
| 0xB | Announce |
| 0xC | Signaling |
| 0xD | Management |

Packet-level checks:

- **Rates:** Sync and Announce arrive at the configured interval (e.g., `logSyncInterval` of -3 = 8 per second). Gaps or bursts indicate loss or queuing.
- **Sequence IDs:** consecutive. Gaps mean dropped messages.
- **Single Announce source:** exactly one grandmaster per domain. Multiple Announce sources with different identities indicate competing grandmasters.
- **correctionField on transparent clocks:** the value should increase hop by hop by roughly the residence time of each switch (tens of µs or less for cut-through, more for store-and-forward under load). A flat correctionField through a switch means it is not acting as a transparent clock, so the switch is adding uncorrected PDV.
- **Priority and VLAN:** PTP frames should carry a high priority code point (the exact value depends on profile and network policy).

#### Verifying On-Path Support

For each switch in the path, verify that it is configured as a boundary clock or transparent clock, with a matching profile (delay mechanism E2E or P2P, domain, transport, two-step or one-step). A single non-PTP-aware switch in a loaded path can add enough PDV to destroy sub-microsecond accuracy. Behavior differs by vendor and firmware.

For P2P transparent clocks, verify the measured link delay plausibility. Fiber and copper both propagate at about 5 ns/m, so a 100 m link should show roughly 500 ns of neighbor propagation delay plus any PHY latency. Values near zero or wildly different from physical length indicate a faulty measurement.

### Independent Reference Measurement

The most credible verification compares a physical timing signal from each device under test against a trusted reference.

#### 1PPS Comparison

Many grandmasters, NICs, and protection relays expose a 1 pulse-per-second output. The method:

1. Choose a reference: a calibrated GNSS-disciplined reference, or the grandmaster's own 1PPS output.
2. Connect the reference 1PPS to channel 1 and the device-under-test 1PPS to channel 2 of an oscilloscope, or to the start/stop inputs of a time interval counter.
3. Use cables of equal length and type, or measure each cable's delay and subtract it. At roughly 5 ns/m, a 1 m length mismatch causes about 5 ns of error.
4. Trigger on the rising edge at the same threshold (for example 50 % of amplitude) on both channels.
5. Record the time interval over a long period (hours to days) to build MTIE data.
6. Subtract known fixed delays (cable, input stage, device output latency from datasheet or calibration).

Hardware-specific notes: some NICs and PTP-capable cards provide programmable pins for PPS output, and on Linux this is exposed through the PTP clock sysfs interface. Capabilities depend on the NIC and driver.

#### Result Evaluation

Compare measured peak error against the allocated budget:

$$|x_{\max}| \le B_{\text{total}} - U_{\text{measurement}}$$

where $B_{\text{total}}$ is the application budget and $U_{\text{measurement}}$ is the measurement uncertainty (cables, trigger, instrument).

### Statistical Analysis

#### ptp4l Log Analysis

```python
#!/usr/bin/env python3
"""Summarize ptp4l servo log: lock ratio, RMS, max, and MTIE over chosen windows.
Note: offsetFromMaster is the slave's own estimate. It does not reveal asymmetry;
validate with an independent reference (e.g., 1PPS)."""
import re
import sys
import math

PAT = re.compile(
    r'master offset\s+(-?\d+)\s+s(\d)\s+freq\s+([+-]?\d+)(?:\s+path delay\s+(-?\d+))?'
)

def mtie(series, window):
    """Naive MTIE: max peak-to-peak of any contiguous window (O(N*window))."""
    if len(series) < window:
        return None
    return max(max(series[i:i + window]) - min(series[i:i + window])
               for i in range(len(series) - window + 1))

def main(path, sample_period_s=1.0):
    offsets, states = [], []
    with open(path) as f:
        for line in f:
            m = PAT.search(line)
            if m:
                offsets.append(int(m.group(1)))
                states.append(int(m.group(2)))
    if not offsets:
        sys.exit("no servo lines found")
    n = len(offsets)
    rms = math.sqrt(sum(o * o for o in offsets) / n)
    locked = sum(1 for s in states if s == 2) / n * 100
    print(f"samples={n} locked={locked:.1f}% rms={rms:.1f}ns max|x|={max(map(abs, offsets))}ns")
    for tau in (10, 60, 300):
        w = int(tau / sample_period_s)
        r = mtie(offsets, w)
        if r is not None:
            print(f"MTIE({tau}s) = {r} ns")

if __name__ == "__main__":
    main(sys.argv[1], float(sys.argv[2]) if len(sys.argv) > 2 else 1.0)
```

#### Nagios-Style chrony Check

```python
#!/usr/bin/env python3
"""Exit 0=OK, 1=WARN, 2=CRIT based on estimated maximum error from chronyc."""
import subprocess
import sys

WARN, CRIT = 0.001, 0.005  # seconds; set from your application budget

# CSV field order can differ between chrony versions; verify with `chronyc -c tracking`.
f = subprocess.check_output(["chronyc", "-c", "tracking"], text=True).strip().split(",")
stratum = int(f[2])
sys_off = abs(float(f[4]))
root_delay = float(f[10])
root_disp = float(f[11])
leap = f[13]

max_err = sys_off + root_disp + root_delay / 2
if leap != "Normal" or stratum >= 16:
    print(f"CRITICAL: not synchronised (leap={leap}, stratum={stratum})")
    sys.exit(2)
state = 2 if max_err > CRIT else 1 if max_err > WARN else 0
label = ["OK", "WARNING", "CRITICAL"][state]
print(f"{label}: max error {max_err * 1e6:.1f} us (stratum {stratum})")
sys.exit(state)
```

**Key Points**

- Alert on trends and thresholds relative to the budget. A reasonable starting point is warning at about half of the budget [Inference], tuned to your environment.
- Keep raw offset series for post-incident analysis; summary statistics hide events.
- Always record the sampling interval, since MTIE depends on observation window.

### Application-Level Validation

#### Sequence of Events Test

1. Wire a single contact closure or digital signal to the inputs of multiple SOE-capable devices (PLCs, RTUs, relays) in parallel.
2. Trigger the signal repeatedly (for example 50 to 100 times).
3. Collect the timestamp each device assigned to each event.
4. Compute the spread: $\Delta = \max_i t_i - \min_i t_i$ per event.
5. Compare the distribution against the requirement. Consistent fixed differences point to input latency (filter times, debounce settings), not synchronization error.

#### Sampled Value Alignment

For IEC 61850 sampled values, compare the sample counter and timestamp alignment from merging units on a common time axis. Verify that the `smpSynch` indicator reports synchronization to a global source and that phase angle between two measurements of the same point stays within the allowed error. Time error $\Delta t$ maps to phase error at 50 Hz as $\Delta\phi = 360^\circ \cdot f \cdot \Delta t$, so 1 µs corresponds to 0.018°.

#### Motion Axes

For coordinated axes, log commanded and actual positions with distributed timestamps and look for periodic beats or steps correlating with synchronization events (servo steps, grandmaster changes).

### Industrial Protocol-Specific Checks

| Technology | Synchronization mechanism | Verification pointers |
| --- | --- | --- |
| PROFINET IRT | PTCP (Precision Transparent Clock Protocol) within a sync domain | Engineering tool diagnostics for sync state and jitter; Wireshark PTCP dissector; verify sync master and domain |
| EtherCAT | Distributed Clocks (DC), reference clock is the first DC-capable slave | Master diagnostics for DC status; the slave controller's system time difference register (0x092C) should converge toward zero |
| EtherNet/IP | CIP Sync, based on IEEE 1588 | Read grandmaster and offset from the device via the CIP Sync object (class 0x43) or vendor tooling; check grandmaster priority settings |
| IEC 61850 | IEEE C37.238 / IEC/IEEE 61850-9-3 PTP power profile, IRIG-B, 1PPS | Check TLV time inaccuracy fields, domain, Layer 2 multicast; measure 1PPS |
| TSN | IEEE 802.1AS (gPTP) | Check peer delay measurement valid on every port, neighbor rate ratio plausible, single grandmaster, and per-hop accumulation |

Register addresses, attribute names, and diagnostic screens vary by product and firmware. Consult vendor documentation.

### Troubleshooting Matrix

| Symptom | Likely cause | Verification step | Remedy |
| --- | --- | --- | --- |
| Servo repeatedly in `s0`/`s1` | Large offset steps, unstable PDV, wrong clock source | Review ptp4l logs, check `step_threshold` and capture traffic | Enable hardware timestamping; fix PDV; tune servo |
| Constant offset vs 1PPS, small reported offset | Path asymmetry | 1PPS comparison; compare fiber lengths and PHY latencies | Configure asymmetry correction or equalize paths |
| Offset grows under load | Non-PTP-aware switch or queuing | Compare correctionField across hops; test with traffic generator | Use BC/TC switches; apply QoS priority |
| Two grandmasters visible | BMCA conflict, domain misconfiguration | `pmc GET PARENT_DATA_SET` on several nodes | Align domain and priority1/2; isolate domains |
| Slave stays `LISTENING` | Announce not received (multicast filtering, VLAN, firewall) | Capture on the slave port | Allow multicast, fix IGMP snooping, permit UDP 319/320 or EtherType 0x88F7 |
| Grandmaster class 248 | Free-running, no reference | `pmc GET DEFAULT_DATA_SET`, GNSS status | Restore reference; check antenna |
| Grandmaster class 7 or degraded | Holdover | GNSS status; time since loss | Restore reference; check holdover budget |
| Whole-second error after leap second | Wrong UTC offset or leap flag | Compare Announce `currentUtcOffset` with expected | Fix grandmaster configuration |
| System clock jumps | `chronyd` and `phc2sys` both adjusting | Check processes and config | Use one discipline path (e.g., phc2sys feeding chrony via refclock) |
| NTP offset hundreds of ms | Mixed smeared/non-smeared sources or unreachable servers | `chronyc sources -v` | Use consistent sources |
| Time jumps in VMs | Hypervisor clock handling | Compare guest vs host | Use guest tools or PTP-capable virtual clock; prefer physical hosts for tight accuracy |
| GNSS time suddenly shifts | Jamming or spoofing | GNSS C/N0, satellite count, position stability | Add second reference, anti-spoofing receiver, holdover policy |

```mermaid
flowchart TD
    A["Suspected sync problem"] --> B{"Protocol in use?"}
    B -->|"NTP"| C["Run chronyc tracking and sources"]
    B -->|"PTP"| D["Check ptp4l log and pmc data sets"]
    C --> C1{"Source selected and reach 377?"}
    C1 -->|"No"| C2["Check UDP 123, routing, server health"]
    C1 -->|"Yes"| C3{"Max error within budget?"}
    C3 -->|"No"| C4["Check path jitter, add sources, move closer to reference"]
    C3 -->|"Yes"| Z["Verify at application level"]
    D --> D1{"Servo in locked state s2?"}
    D1 -->|"No"| D2["Check hardware timestamping, Announce reception, domain, profile"]
    D1 -->|"Yes"| D3{"Offset stable and small?"}
    D3 -->|"No"| D4["Capture traffic, inspect correctionField and PDV under load"]
    D3 -->|"Yes"| E{"Matches 1PPS reference?"}
    E -->|"No"| F["Suspect asymmetry or wrong delay compensation"]
    E -->|"Yes"| Z
```

### Acceptance Test Procedure

1. **Baseline inventory:** record grandmaster(s), topology, switch roles and firmware, profile parameters (domain, delay mechanism, intervals, priorities), and NIC timestamping capability.
2. **Configuration audit:** confirm consistent domain, profile, and priorities across all devices.
3. **Steady-state soak:** run for at least 24 hours with normal production traffic [typical practice; adjust to the requirement]. Capture offset series from all slaves and 1PPS from selected nodes.
4. **Load test:** inject background traffic at peak expected load; confirm TE and MTIE stay within limits.
5. **Failover test:** disconnect the primary grandmaster or its uplink. Measure BMCA convergence time and the transient error. Confirm the backup grandmaster assumes the role.
6. **Holdover test:** remove the GNSS reference and monitor the drift against the holdover budget.
7. **Link failure test:** break a ring or redundant link and observe time error during reconfiguration.
8. **Restoration test:** restore the primary and verify a controlled return without large steps (some systems step the clock; confirm that is acceptable for the application).
9. **Report:** include maximum and RMS TE per node, MTIE curves versus the mask, measurement uncertainty, and pass/fail against the budget.

### Security Verification

- Verify NTP authentication: NTS (Network Time Security, RFC 8915) or symmetric keys. With chrony, `chronyc authdata` shows authentication status per source.
- IEEE 1588-2019 defines an experimental security mechanism (Annex P); implementation support varies widely, so isolate PTP traffic on dedicated VLANs and restrict who can inject Announce messages.
- Prevent rogue grandmasters: use `slaveOnly`/`clientOnly` on end devices where appropriate and port-level filters on switches.
- Monitor GNSS integrity (signal strength, satellite count, position drift) and cross-check against a second independent time source.

### Common Pitfalls

- Trusting `offsetFromMaster` as true error; it excludes undetected asymmetry.
- Verifying only when the network is idle.
- Using software timestamping while expecting sub-microsecond results.
- Ignoring the TAI/UTC offset.
- Two clock-discipline daemons fighting over the system clock.
- Measuring with unequal 1PPS cable lengths.
- Treating a single reading as proof; stability requires long observation windows.
- Mixing smeared and non-smeared NTP servers.
- Assuming vendor "synchronized" indicators reflect actual accuracy.

Behavior of the tools, field names, and registers above may vary by software version, operating system, hardware, and vendor. Validate commands and thresholds against your platform's documentation.

**Key Points**

- Verify at multiple layers: protocol self-report, packet evidence, independent physical reference, and application behavior.
- Path asymmetry is invisible to the protocol and must be caught with an independent measurement.
- Use MTIE and TDEV over long windows, not single snapshots.
- Test under load and during failover, not only in steady state.
- Automate continuous monitoring with budget-derived thresholds, and keep raw data.

**Conclusion**

Reliable time synchronization comes from evidence collected at several levels. A device reporting "locked" shows only that its servo is converging. Measuring against a physical reference, stressing the network, and confirming behavior at the application level are what show that the time distribution meets the required accuracy and stays within budget during real faults.

**Related Topics**

- PTP profiles (default, power, telecom, gPTP) and BMCA behavior
- Boundary and transparent clock design and residence time measurement
- GNSS receiver configuration, antenna installation, and anti-spoofing
- Holdover oscillators (TCXO, OCXO, rubidium) and budgeting
- MTIE/TDEV masks and ITU-T G.8271/G.8272 requirements
- TSN time-aware scheduling (IEEE 802.1Qbv) and its dependence on synchronization
- Time-series monitoring of synchronization metrics (Prometheus, Grafana, SNMP/gNMI)
- IRIG-B and 1PPS distribution and cable delay calibration
- Time synchronization over redundant networks (PRP/HSR) and its effect on accuracy