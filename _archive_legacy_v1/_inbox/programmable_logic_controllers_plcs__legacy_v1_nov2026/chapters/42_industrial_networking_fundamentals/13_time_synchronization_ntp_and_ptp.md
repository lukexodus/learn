## Time Synchronization (NTP and PTP)


### Overview

Time synchronization gives every device in an automation system, including PLCs, drives, I/O modules, HMIs, historians, and network switches, the same notion of "now". Two protocol families dominate industrial networks:

- **Network Time Protocol (NTP)** distributes wall-clock time (UTC) over IP networks. It typically achieves millisecond-level accuracy and is the default choice for supervisory systems, logging, and audit trails.
- **Precision Time Protocol (PTP, IEEE 1588)** distributes time with hardware-assisted timestamping and network-device participation. It achieves microsecond to nanosecond accuracy and is used for coordinated motion, sequence-of-events (SOE) recording, power-system automation, and Time-Sensitive Networking (TSN).

This reference covers timekeeping theory, both protocols in depth, configuration examples, PLC programming practices, integration architecture, validation, and troubleshooting.

**Key Points**

- Accuracy requirements drive protocol selection. Logs need about 100 ms to 1 s, SOE about 1 ms, and coordinated motion or synchrophasors about 1 µs or better.
- NTP and PTP solve different problems and often coexist, with one reference clock feeding both.
- Wall-clock time must be used for timestamps only, never for control timing such as timers or PID loops.
- Store and transport time as UTC and convert to local time only for display.

---

### Why Accurate Time Matters

| Application | Typical Required Accuracy | Typical Mechanism |
| --- | --- | --- |
| Alarm/event logs, audit trails, historian correlation | 100 ms – 1 s | NTP |
| Batch/regulated records (data-integrity audit trails) | ≤ 1 s (policy dependent) | NTP |
| Process SOE across controllers | ~1 ms | NTP (tuned LAN) or PTP |
| IEC 61850 time class T1 / T2 / T3 / T4 / T5 | 1 ms / 100 µs / 25 µs / 4 µs / 1 µs | PTP, IRIG-B, PPS |
| Synchrophasors (IEEE C37.118) | ≤ 1 µs | PTP power profile, GNSS/IRIG-B |
| Multi-axis motion across separate controllers | < 1 µs jitter | PTP, EtherCAT Distributed Clocks, PROFINET IRT |
| Timestamped inputs and scheduled outputs | 1–100 µs | PTP (e.g., CIP Sync) |
| TSN scheduled traffic (gate control lists) | ≤ 1 µs | gPTP (IEEE 802.1AS) |

**Why it matters in practice:**

1. **Event ordering.** If two PLCs disagree by 40 ms, a pump trip and a valve closure timestamped 10 ms apart may appear in the wrong order and mislead root-cause analysis.
2. **Cybersecurity forensics.** Correlating firewall, controller, and engineering-workstation logs requires a common time base. IEC 62443-3-3 includes a timestamp requirement (SR 2.11), with enhancements for time synchronization and protection of the time source's integrity.
3. **Regulatory compliance.** Electronic records in regulated industries must be contemporaneous and attributable, which requires trustworthy timestamps.
4. **Distributed control.** Scheduled outputs, camera triggers, and coordinated motion need a shared time base to act simultaneously.
5. **Power systems.** Phase angle error equals $360 \cdot f \cdot \Delta t$. At 60 Hz, a 1 µs error gives $360 \times 60 \times 10^{-6} \approx 0.0216°$. A 1% total vector error budget corresponds to roughly 26 µs.

---

### Timekeeping Fundamentals

#### Clock Model

A real oscillator-based clock can be modeled as:

$$C(t) = C_0 + (1 + \rho)\,t + \tfrac{1}{2}D\,t^2 + \epsilon(t)$$

where $\rho$ is the frequency offset (skew), $D$ is the frequency drift rate (aging and temperature), and $\epsilon(t)$ is noise.

| Term | Meaning |
| --- | --- |
| **Offset** | Difference between a clock's time and the reference at an instant |
| **Skew / frequency offset** | Rate error, expressed in ppm or ppb |
| **Drift** | Rate of change of frequency offset (aging, temperature) |
| **Jitter** | Short-term variation (typically above 10 Hz) |
| **Wander** | Long-term variation (typically below 10 Hz) |
| **Accuracy** | Closeness to true (reference) time |
| **Precision / resolution** | Smallest representable or distinguishable time step |
| **Stability** | How consistent frequency is over an averaging time $\tau$ (Allan deviation) |
| **Holdover** | Free-running operation after losing the reference |

The Allan deviation characterizes stability:

$$\sigma_y(\tau)=\sqrt{\frac{1}{2(N-1)}\sum_{i=1}^{N-1}\left(\bar{y}_{i+1}-\bar{y}_{i}\right)^{2}}$$

#### Oscillators in Industrial Hardware

| Oscillator | Typical Stability | Typical Use |
| --- | --- | --- |
| Crystal (XO) in PLC CPU | ±20 to ±100 ppm | PLC real-time clock |
| TCXO | ±0.5 to ±2 ppm | Better embedded devices |
| OCXO | ±1 ppb to ±0.1 ppm | Grandmaster holdover |
| Rubidium | ~$10^{-11}$ short-term | High-end grandmasters |

Values are typical ranges and vary by product.

**Example: Free-running drift.** A PLC clock with ±100 ppm error drifts up to $100\times10^{-6}\times 86400 \approx 8.64$ s per day. At 20 ppm the drift is about 1.73 s per day.

The required resynchronization interval is:

$$t_{resync}=\frac{\epsilon_{max}}{\rho}$$

With $\rho = 50$ ppm and an allowed error $\epsilon_{max} = 1$ ms, $t_{resync}=0.001/(50\times10^{-6})=20$ s. For an allowed error of 1 s, it is about 20,000 s (5.5 h). This explains why millisecond-class accuracy needs frequent polling or continuous frequency discipline.

#### Time Scales and Epochs

| Scale | Definition | Relationship |
| --- | --- | --- |
| **UTC** | Civil time with leap seconds | Basis for NTP, logs, and display |
| **TAI** | Continuous atomic time, no leap seconds | TAI − UTC = 37 s (since 2017) |
| **GPS time** | Continuous, started 1980-01-06 | TAI − GPS = 19 s; GPS − UTC = 18 s |
| **NTP epoch** | 1900-01-01 00:00:00 UTC | Differs from Unix epoch by 2,208,988,800 s |
| **PTP epoch** | 1970-01-01 00:00:00 TAI | PTP carries a `currentUtcOffset` (37 s) to derive UTC |
| **EtherCAT DC epoch** | 2000-01-01 | 64-bit nanosecond counter |

**Rollover events:**

- NTP's 32-bit seconds field rolls over (Era 0 to Era 1) on 2036-02-07 at 06:28:16 UTC. Implementations disambiguate by assuming the date falls within roughly ±68 years of a pivot date.
- GPS uses a 10-bit week counter (1024 weeks, about 19.6 years). Rollovers occurred in 1999 and 2019, and the next is in November 2038.

**Leap seconds.** UTC occasionally inserts a second (23:59:60). The last insertion was 2016-12-31. International bodies have agreed to stop leap seconds by 2035, but until then devices must handle them consistently. Check IERS Bulletin C for current status. Two handling strategies exist and must not be mixed within one time domain:

- **Step:** the clock repeats or inserts the extra second.
- **Smear:** the second is spread over hours, so the clock deviates from UTC by up to roughly half a second during the window.

---

### Network Time Protocol (NTP)

#### Standards and Versions

| Document | Description |
| --- | --- |
| RFC 1305 | NTPv3 (historical) |
| RFC 5905 | NTPv4 core specification |
| RFC 4330 | SNTPv4 (simplified client behavior; obsoleted in part by RFC 5905) |
| RFC 8915 | Network Time Security (NTS) for NTPv4 |

NTP uses **UDP port 123**.

#### Hierarchy (Strata)

NTP organizes servers in a tree of strata:

| Stratum | Meaning |
| --- | --- |
| 0 | Reference clock (GNSS receiver, atomic clock, PPS); not on the network |
| 1 | Server directly attached to a stratum 0 device |
| 2 | Synchronized to a stratum 1 server |
| 3–15 | Each level synchronizes to the one above |
| 16 | Unsynchronized (invalid) |

A typical plant layout places a GNSS-referenced stratum 1 appliance at the control-network core, plant servers at stratum 2, and PLCs and HMIs at stratum 3.

#### Packet Format

The NTP header is 48 bytes:

| Field | Size | Notes |
| --- | --- | --- |
| LI (Leap Indicator) | 2 bits | 0 = none, 1 = last minute has 61 s, 2 = last minute has 59 s, 3 = unsynchronized |
| VN (Version) | 3 bits | Usually 4 |
| Mode | 3 bits | 1 symmetric active, 2 symmetric passive, 3 client, 4 server, 5 broadcast |
| Stratum | 8 bits | 0 = unspecified/kiss-o'-death |
| Poll | 8 bits | $\log_2$ of poll interval in seconds |
| Precision | 8 bits | $\log_2$ of clock precision in seconds |
| Root Delay | 32 bits | Total round-trip delay to stratum 0 |
| Root Dispersion | 32 bits | Total error bound to stratum 0 |
| Reference ID | 32 bits | Source identifier (e.g., "GPS", or upstream server IP) |
| Reference, Origin, Receive, Transmit Timestamps | 4 × 64 bits | 32-bit seconds + 32-bit fraction (≈ 232 ps resolution) |

#### Offset and Delay Calculation

A client sends a request and records its transmit time $T_1$. The server records its receive time $T_2$ and its reply transmit time $T_3$. The client records its receive time $T_4$.

$$\theta=\frac{(T_2-T_1)+(T_3-T_4)}{2}$$



$$\delta=(T_4-T_1)-(T_3-T_2)$$

Here $\theta$ is the estimated offset of the server clock relative to the client (positive means the server is ahead), and $\delta$ is the round-trip network delay. The calculation assumes **symmetric** path delays. Any asymmetry $a$ produces an offset error of $a/2$.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 360" width="720" height="360" role="img" aria-label="NTP four-timestamp exchange (svg_diagram)">
<title>NTP Four-Timestamp Exchange (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">NTP Four-Timestamp Exchange (svg_diagram)</text>
<text x="140" y="58" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Client (PLC)</text>
<text x="580" y="58" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Server</text>
<line x1="140" y1="70" x2="140" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="580" y1="70" x2="580" y2="290" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="110" x2="580" y2="160" stroke="currentColor" stroke-width="2" marker-end="url(#arrowA)" />
<line x1="580" y1="200" x2="140" y2="260" stroke="currentColor" stroke-width="2" marker-end="url(#arrowA)" />
<text x="360" y="120" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Request (mode 3)</text>
<text x="360" y="252" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Response (mode 4)</text>
<text x="128" y="114" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">T1 client transmit</text>
<text x="128" y="264" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">T4 client receive</text>
<text x="592" y="164" font-size="12" fill="currentColor" font-family="sans-serif">T2 server receive</text>
<text x="592" y="204" font-size="12" fill="currentColor" font-family="sans-serif">T3 server transmit</text>
<text x="592" y="184" font-size="11" font-style="italic" fill="currentColor" font-family="sans-serif">(processing time)</text>
<text x="360" y="318" text-anchor="middle" font-size="13" fill="currentColor" font-family="monospace">offset = ((T2 - T1) + (T3 - T4)) / 2</text>
<text x="360" y="342" text-anchor="middle" font-size="13" fill="currentColor" font-family="monospace">delay = (T4 - T1) - (T3 - T2)</text>
</svg>

**Example: Numeric calculation**

Given $T_1 = 0.000$ s, $T_2 = 0.012$ s, $T_3 = 0.013$ s, $T_4 = 0.021$ s:

- $\theta = \frac{(0.012-0.000)+(0.013-0.021)}{2} = \frac{0.012-0.008}{2} = 0.002$ s
- $\delta = (0.021-0.000)-(0.013-0.012)=0.020$ s

The server is 2 ms ahead of the client, and the round trip is 20 ms. The client should advance its clock by about 2 ms, applied by slewing or stepping depending on policy.

#### Operating Modes

| Mode | Description | Industrial Relevance |
| --- | --- | --- |
| Client/server | Client polls one or more servers | Most common for PLCs and HMIs |
| Symmetric active/passive | Peers synchronize each other | Redundant time servers |
| Broadcast/multicast | Server periodically announces time | Lower accuracy; rarely used in OT |
| Manycast | Client discovers servers dynamically | Usually avoided in controlled OT networks |
| Orphan mode | Isolated group elects a local leader | Air-gapped plants with no external reference |

#### Clock Discipline Algorithms (Full NTP Implementations)

Full implementations such as `ntpd` and `chrony` do much more than set the clock from one reply:

1. **Clock filter:** keeps the last several samples per server and prefers the lowest-delay sample, because low delay correlates with low queuing error.
2. **Selection (intersection/Marzullo-type):** identifies "truechimers" and discards "falsetickers" whose confidence intervals do not overlap the majority.
3. **Clustering:** prunes outliers by selection jitter.
4. **Combining:** weights surviving sources by synchronization distance $\lambda = \frac{\text{rootDelay}}{2}+\text{rootDispersion}$.
5. **Discipline loop:** a phase/frequency-locked loop adjusts clock frequency (slewing), so time remains monotonic and continuous.

**Step vs slew.** Slewing adjusts clock rate gradually (limited to about 500 ppm in ntpd), so time never jumps. Stepping sets the clock instantly. `ntpd` steps when the offset exceeds 128 ms (default step threshold) and exits at a "panic" threshold of 1000 s unless overridden. `chrony` uses the `makestep` directive to control stepping.

**Poll interval.** Typical `ntpd` poll exponents run from 6 (64 s) to 10 (1024 s). LAN deployments with tight requirements often use 4 to 6 (16 to 64 s).

At least **four** upstream sources are recommended so that falsetickers can be outvoted. With only two sources, a disagreement cannot be resolved, and with three, one falseticker is tolerated only marginally.

#### SNTP in PLCs

Many controllers implement **SNTP** (Simple NTP): a client-only subset with no clock filter, no source selection, and no frequency discipline. Typical consequences:

- It queries one (or a few) configured servers at a fixed interval.
- It usually **steps** the clock at each update, so time can jump forward or backward.
- Accuracy depends heavily on network delay symmetry and server quality, typically a few ms to tens of ms.
- No falseticker detection exists, so the server must be trustworthy and well-synchronized.

**Practice:** point PLCs at a well-synchronized plant NTP server rather than the public internet, and keep control logic independent of wall-clock steps.

#### Factors Affecting NTP Accuracy

| Factor | Effect |
| --- | --- |
| Software timestamping (kernel/application) | Adds tens to hundreds of µs of jitter |
| Hardware timestamping (NIC) | Can reduce error to µs or tens of µs (e.g., chrony `hwtimestamp`) |
| Network congestion and queuing | Asymmetric delay corrupts offset estimates |
| Asymmetric routing | Error = asymmetry / 2 |
| Poll interval | Longer intervals let drift accumulate |
| Server stratum and quality | Errors accumulate per hop |
| Oscillator quality in client | Determines holdover and loop stability |

Typical results (environment-dependent): sub-millisecond to a few milliseconds on a well-designed LAN, and tens of milliseconds across the internet.

#### NTP Security

| Threat | Mitigation |
| --- | --- |
| Spoofed or rogue time server | NTS (RFC 8915) or symmetric-key MAC authentication; restrict source IPs by ACL |
| Reflection/amplification (e.g., legacy `monlist`) | Disable monitor/control queries; restrict with `noquery`; keep software patched |
| Time-source compromise (GNSS spoofing/jamming) | Multiple independent sources, antenna protection, holdover oscillator, cross-checks |
| Large malicious step | Panic threshold, `makestep` limits, `minsources` |
| Unauthorized NTP to internet | Firewall egress rules; internal servers only |
| Era rollover/old firmware | Firmware and OS patching, validation tests |

Legacy symmetric-key authentication typically uses MD5 or SHA-1 digests. Autokey is deprecated. NTS is supported by chrony but rarely by PLC firmware [Inference: PLC support is limited and vendor-dependent].

#### NTP Configuration Examples

**Example: Plant NTP server with GNSS (chrony + gpsd)**

```text
# /etc/chrony/chrony.conf  (stratum 1 plant server)
refclock SHM 0 refid GPS precision 1e-1 offset 0.0 delay 0.2
refclock PPS /dev/pps0 refid PPS lock GPS

# Optional upstream cross-check sources (if policy permits)
# server ntp-upstream.example.net iburst

driftfile /var/lib/chrony/chrony.drift
makestep 1.0 3
rtcsync

# Serve only plant control subnets
allow 10.10.0.0/16

# Fallback when GNSS is lost: continue serving at a high stratum
local stratum 10

logdir /var/log/chrony
log tracking measurements statistics
```

**Example: Hardened ntpd configuration**

```text
# /etc/ntp.conf
driftfile /var/lib/ntp/ntp.drift

# Default: deny everything, then permit specific subnets
restrict default kod nomodify notrap nopeer noquery
restrict 127.0.0.1
restrict 10.10.0.0 mask 255.255.0.0 nomodify notrap nopeer

# Multiple sources so falsetickers can be outvoted
server 10.10.1.10 iburst prefer minpoll 4 maxpoll 6
server 10.10.1.11 iburst minpoll 4 maxpoll 6
server 10.10.1.12 iburst minpoll 4 maxpoll 6
server 10.10.1.13 iburst minpoll 4 maxpoll 6

# Isolated-network fallback (orphan mode)
tos orphan 10
```

**Example: Chrony client with NTS**

```text
server ntp1.plant.local iburst nts
server ntp2.plant.local iburst nts
minsources 2
```

**Example: Windows HMI/SCADA server pointed at the plant server**

```text
w32tm /config /manualpeerlist:"10.10.1.10,0x8 10.10.1.11,0x8" /syncfromflags:manual /reliable:no /update
net stop w32time && net start w32time
w32tm /resync /rediscover
w32tm /query /status
w32tm /stripchart /computer:10.10.1.10 /samples:5 /dataonly
```

In Active Directory domains, domain members normally follow the domain hierarchy, with the PDC emulator as the authoritative source, so configure the PDC emulator to use the plant NTP server.

#### Verifying NTP

| Tool | Purpose |
| --- | --- |
| `chronyc tracking` | Current offset, frequency error, root delay/dispersion |
| `chronyc sources -v` | Per-source status and reachability |
| `ntpq -p` | Peer table: `remote refid st t when poll reach delay offset jitter` |
| `w32tm /query /status` | Windows time service state |
| `w32tm /stripchart` | Live offset against a given server |

In `ntpq -p`, the `reach` column is an octal shift register of the last eight polls, so `377` means all succeeded. Tally characters include `*` (system peer), `+` (candidate), `-` (outlier), and `x` (falseticker).

**Output**

```text
Reference ID    : 0A0A010A (ntp1.plant.local)
Stratum         : 2
System time     : 0.000012345 seconds fast of NTP time
Last offset     : +0.000008210 seconds
RMS offset      : 0.000015432 seconds
Frequency       : 12.345 ppm slow
Skew            : 0.045 ppm
Root delay      : 0.000412345 seconds
Root dispersion : 0.000123456 seconds
Update interval : 64.2 seconds
Leap status     : Normal
```

(Illustrative output; actual values depend on environment.)

---

### Precision Time Protocol (PTP)

#### Standards and Profiles

| Standard | Description |
| --- | --- |
| IEEE 1588-2002 | PTPv1 (largely obsolete) |
| IEEE 1588-2008 | PTPv2; introduced transparent clocks, Layer 2 mapping, and profiles |
| IEEE 1588-2019 | PTP v2.1; designed to interoperate with 2008 devices; adds a High Accuracy profile (derived from White Rabbit), monitoring, and security-related annexes |
| IEEE 802.1AS-2011/2020 (gPTP) | PTP profile for Ethernet/TSN: Layer 2 only, peer-delay only; 2020 adds multiple domains and redundancy support |
| IEC/IEEE 61850-9-3, IEEE C37.238 | Power utility profile: Layer 2, peer-to-peer delay, 1 s sync interval |
| ITU-T G.8265.1 / G.8275.1 / G.8275.2 | Telecom profiles |
| ODVA CIP Sync | PTP-based time service for EtherNet/IP |
| SMPTE ST 2059-2, AES67 | Broadcast and audio profiles |

A **profile** fixes the optional choices: transport, delay mechanism, message rates, domain, and clock attributes. Devices must use compatible profiles to synchronize.

#### Architecture and Clock Types

| Clock Type | Role |
| --- | --- |
| **Grandmaster (GM)** | The clock elected as the root time source in a domain |
| **Ordinary Clock (OC)** | One PTP port; acts as master or slave (typical end device such as a PLC or drive) |
| **Boundary Clock (BC)** | Multiple ports; terminates PTP on the slave port and regenerates it on master ports, isolating downstream devices from upstream delay variation |
| **End-to-End Transparent Clock (E2E TC)** | Does not terminate PTP; measures each event message's **residence time** and adds it to the message's `correctionField` |
| **Peer-to-Peer Transparent Clock (P2P TC)** | As above, plus measures **link delay** to each neighbor with peer-delay messages |
| **Management node** | Reads and configures PTP via management messages |

A **domain** (`domainNumber`, 0–127) isolates independent PTP systems on the same network.

#### Message Types

| Class | Messages | Purpose |
| --- | --- | --- |
| Event (timestamped) | Sync, Delay_Req, Pdelay_Req, Pdelay_Resp | Carry or trigger precise timestamps |
| General | Announce, Follow_Up, Delay_Resp, Pdelay_Resp_Follow_Up, Management, Signaling | Carry data and control |

**Transport mappings:**

| Mapping | Details |
| --- | --- |
| UDP/IPv4 | Event: port **319**; General: port **320**; multicast 224.0.1.129 (primary), 224.0.0.107 (peer delay) |
| UDP/IPv6 | Multicast groups FF0x::181 (primary), FF02::6B (peer delay) |
| IEEE 802.3 (Layer 2) | EtherType **0x88F7**; multicast MAC 01-1B-19-00-00-00 (primary), 01-80-C2-00-00-0E (peer delay, link-local) |

**Header structure (34 bytes):** transportSpecific/messageType, versionPTP, messageLength, domainNumber, flagField, `correctionField` (64-bit, units of $2^{-16}$ ns), sourcePortIdentity (clockIdentity + portNumber), sequenceId, controlField, and logMessageInterval. PTP timestamps are 80 bits (48-bit seconds + 32-bit nanoseconds).

#### Delay Request-Response Mechanism (End-to-End)

1. The master sends **Sync** at $t_1$. A two-step master follows with **Follow_Up** carrying $t_1$. A one-step master embeds $t_1$ on the fly in the Sync itself.
2. The slave timestamps Sync arrival at $t_2$.
3. The slave sends **Delay_Req** at $t_3$.
4. The master timestamps arrival at $t_4$ and returns it in **Delay_Resp**.

Assuming symmetric delay:

$$\text{meanPathDelay}=\frac{(t_2-t_1)+(t_4-t_3)}{2}$$



$$\text{offsetFromMaster}=(t_2-t_1)-\text{meanPathDelay}=\frac{(t_2-t_1)-(t_4-t_3)}{2}$$

Transparent-clock residence times, accumulated in `correctionField`, are subtracted from the measured intervals.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img" aria-label="PTP two-step end-to-end exchange (svg_diagram)">
<title>PTP Two-Step End-to-End Exchange (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor" font-family="sans-serif">PTP Two-Step E2E Exchange (svg_diagram)</text>
<text x="140" y="56" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Master</text>
<text x="580" y="56" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor" font-family="sans-serif">Slave (PLC)</text>
<line x1="140" y1="66" x2="140" y2="320" stroke="currentColor" stroke-width="2" />
<line x1="580" y1="66" x2="580" y2="320" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="90" x2="580" y2="125" stroke="currentColor" stroke-width="2" marker-end="url(#arrowB)" />
<line x1="140" y1="110" x2="580" y2="145" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowB)" />
<line x1="580" y1="200" x2="140" y2="235" stroke="currentColor" stroke-width="2" marker-end="url(#arrowB)" />
<line x1="140" y1="255" x2="580" y2="290" stroke="currentColor" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowB)" />
<text x="300" y="86" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Sync</text>
<text x="300" y="140" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Follow_Up (carries t1)</text>
<text x="360" y="206" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Delay_Req</text>
<text x="360" y="290" text-anchor="middle" font-size="12" fill="currentColor" font-family="sans-serif">Delay_Resp (carries t4)</text>
<text x="128" y="94" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">t1 master tx</text>
<text x="128" y="239" text-anchor="end" font-size="12" fill="currentColor" font-family="sans-serif">t4 master rx</text>
<text x="592" y="129" font-size="12" fill="currentColor" font-family="sans-serif">t2 slave rx</text>
<text x="592" y="204" font-size="12" fill="currentColor" font-family="sans-serif">t3 slave tx</text>
<text x="360" y="352" text-anchor="middle" font-size="13" fill="currentColor" font-family="monospace">meanPathDelay = ((t2 - t1) + (t4 - t3)) / 2</text>
<text x="360" y="376" text-anchor="middle" font-size="13" fill="currentColor" font-family="monospace">offsetFromMaster = (t2 - t1) - meanPathDelay</text>
</svg>

**Example: Numeric calculation**

Given $t_1 = 1000.000000$ s, $t_2 = 1000.000130$ s, $t_3 = 1000.000500$ s, $t_4 = 1000.000380$ s:

- $t_2 - t_1 = 130$ µs and $t_4 - t_3 = -120$ µs
- $\text{meanPathDelay} = (130 + (-120))/2 = 5$ µs
- $\text{offsetFromMaster} = 130 - 5 = 125$ µs

The slave clock is 125 µs ahead of the master and must be retarded. The one-way path delay is 5 µs.

#### Peer Delay Mechanism

Each node measures the delay to its immediate neighbor using Pdelay_Req, Pdelay_Resp, and Pdelay_Resp_Follow_Up, with timestamps $t_1$ through $t_4$:

$$\text{linkDelay}=\frac{(t_4-t_1)-(t_3-t_2)}{2}$$

Because link delay is measured continuously on every link (independent of which node is master), P2P is fast to reconverge after topology changes. gPTP and the power profiles use it exclusively. Peer delay also lets nodes compute a **neighbor rate ratio** between their local clock and the neighbor's.

#### One-Step vs Two-Step

| Aspect | One-Step | Two-Step |
| --- | --- | --- |
| Sync message | Carries the precise transmit timestamp itself | Sync is approximate; Follow_Up carries the precise timestamp |
| Hardware need | Hardware that edits the timestamp on the fly (and recalculates checksums) | Simpler hardware: timestamp is captured and read back |
| Message count | Fewer | More |
| Interoperability | Slaves must accept both; masters and TCs must be configured appropriately | Widely supported |

A mismatch in expected one-step/two-step behavior is a common cause of failed synchronization in mixed-vendor networks [Inference: behavior depends on vendor implementation].

#### Best Master Clock Algorithm (BMCA)

Every port exchanges **Announce** messages. Each clock compares datasets and selects the best master. The comparison order is:

1. `priority1` (lower wins)
2. `clockClass`
3. `clockAccuracy`
4. `offsetScaledLogVariance`
5. `priority2`
6. `clockIdentity` (final tie-breaker)

Common `clockClass` values:

| clockClass | Meaning |
| --- | --- |
| 6 | Locked to a primary reference (e.g., GNSS) |
| 7 | Holdover after being class 6 |
| 13 / 14 | Application-specific reference, locked / holdover |
| 52 / 58 | Degraded versions of 7 and 14 |
| 187 / 193 | Alternate profile degraded classes |
| 248 | Default (not synchronized to a reference) |
| 255 | Slave-only clock |

Selected `clockAccuracy` codes: 0x20 = within 25 ns, 0x21 = 100 ns, 0x22 = 250 ns, 0x23 = 1 µs, 0x24 = 2.5 µs, 0x25 = 10 µs, 0x26 = 25 µs, 0x27 = 100 µs, 0x28 = 250 µs, 0x29 = 1 ms, 0xFE = unknown.

`timeSource` values include 0x10 atomic clock, 0x20 GPS, 0x40 PTP, 0x50 NTP, 0x60 hand set, 0xA0 internal oscillator.

If no Announce arrives within `announceReceiptTimeout` × announce interval (default 3), the slave declares the master lost and re-runs BMCA.

```mermaid
stateDiagram-v2
    [*] --> INITIALIZING
    INITIALIZING --> LISTENING : initialization complete
    LISTENING --> PRE_MASTER : qualified as best master
    PRE_MASTER --> MASTER : qualification timeout expires
    LISTENING --> UNCALIBRATED : better master detected
    UNCALIBRATED --> SLAVE : servo calibrated
    SLAVE --> LISTENING : announce receipt timeout
    LISTENING --> PASSIVE : better clock reachable via another port
    MASTER --> UNCALIBRATED : better master detected
    SLAVE --> PRE_MASTER : this clock becomes best
    INITIALIZING --> FAULTY : fault detected
    FAULTY --> INITIALIZING : fault cleared
```

#### Timescale Handling

PTP counts in TAI. A GM disciplined to GNSS announces `currentUtcOffset` (37 s) and `currentUtcOffsetValid`. Header flags `leap59` and `leap61` announce an upcoming UTC leap second. Slaves that need UTC compute UTC = PTP time − `currentUtcOffset`. Forgetting this conversion produces a constant 37 s error.

#### Timestamping Hardware

Timestamp accuracy depends on where in the stack the timestamp is captured:

| Timestamp Point | Typical Error (environment-dependent) |
| --- | --- |
| Application layer (user space) | Hundreds of µs to ms |
| Kernel/driver (software) | Tens to hundreds of µs |
| MAC (hardware) | Tens to hundreds of ns |
| PHY (at the wire) | Single-digit to tens of ns |

Linux exposes **PTP Hardware Clocks (PHC)** at `/dev/ptpX`. Check NIC capabilities with `ethtool -T eth0`, looking for `hardware-transmit`, `hardware-receive`, and a valid `PTP Hardware Clock` index.

#### Profiles for Industrial Automation

| Protocol/Profile | Mechanism | Notes |
| --- | --- | --- |
| **IEEE 1588 Default Profile** | UDP/IPv4, E2E or P2P, domain 0 | General-purpose; flexible but needs careful alignment of options |
| **gPTP (IEEE 802.1AS)** | Layer 2, P2P, all nodes time-aware | Foundation of **Time-Sensitive Networking (TSN)**, the IEEE 802.1 toolset for deterministic Ethernet (scheduled traffic, preemption, redundancy). Typical intervals: logSyncInterval −3 (125 ms), logAnnounceInterval 0 (1 s), peer delay 1 s |
| **Power Profile (IEC/IEEE 61850-9-3, C37.238)** | Layer 2, P2P, 1 s sync | Substation automation; works with PRP/HSR (parallel/high-availability seamless redundancy protocols that send duplicate frames over two paths) |
| **CIP Sync (ODVA)** | PTP mapped onto EtherNet/IP | Used with timestamped I/O and scheduled outputs; Logix controllers expose wall-clock/CST objects via GSV/SSV instructions [Unverified: exact object names and delay mechanism vary by firmware] |
| **PROFINET** | IRT uses **PTCP** (Precision Transparent Clock Protocol), a PTP-derived mechanism that achieves sub-µs cycle synchronization; separate time-of-day sync exists | Newer PROFINET/TSN work builds on 802.1AS [Unverified: version-dependent] |
| **EtherCAT Distributed Clocks (DC)** | Not PTP: slaves compare timestamps of frames passing through; a reference slave defines a 64-bit ns system time (epoch 2000-01-01) | Jitter well below 1 µs typical; gateways/terminals (e.g., Beckhoff EL6688-class) bridge to IEEE 1588 |
| **IEC/IEEE 60802 TSN profile for industrial automation** | gPTP-based | Standardization status should be verified against current publications [Unverified] |

#### Network Design for PTP

1. **Use PTP-aware infrastructure.** Replace unmanaged or non-PTP switches in the sync path with boundary-clock or transparent-clock switches. An ordinary store-and-forward switch adds variable queuing delay, called **packet delay variation (PDV)**. As a scale reference, a 1500-byte frame occupies about 120 µs of a 100 Mb/s link and about 12 µs at 1 Gb/s.
2. **Prefer hardware timestamping** at every hop, including end devices.
3. **Prioritize PTP traffic.** Use VLAN PCP or DSCP so event messages are not delayed behind bulk traffic. The exact marking is profile- and vendor-dependent, and PTP-aware switches often handle it in hardware.
4. **Control multicast.** Configure IGMP snooping/querier correctly (UDP mapping) or use Layer 2 multicast. Incorrect snooping silently drops PTP.
5. **Limit hop count and BC cascades.** Each BC adds servo noise.
6. **Plan redundancy.** Provide at least two grandmasters (primary and standby) with distinct `priority1`. Ring protocols (RSTP, MRP) change the sync path on reconvergence, and the standby path may have different delay. gPTP 2020 and PRP/HSR-aware profiles address this.
7. **Segment by domain.** Use separate domain numbers for independent systems, such as a motion cell and a substation LAN.

#### Error Sources

**Path asymmetry.** PTP assumes equal forward and reverse delay. An asymmetry $a = d_{ms} - d_{sm}$ yields offset error:

$$\epsilon=\frac{d_{ms}-d_{sm}}{2}$$

Light travels at about 5 ns per meter in fiber. A 100 m length mismatch between transmit and receive fibers gives 500 ns asymmetry and 250 ns offset error. PHY and SFP latency differences and single-fiber bidirectional (BiDi) wavelength differences also contribute and must be calibrated.

| Error Source | Mitigation |
| --- | --- |
| PDV from non-PTP switches | BC/TC switches; QoS |
| Software timestamping | Hardware-timestamping NICs/PHYs |
| Asymmetry | Cable-length matching, calibration (e.g., linuxptp `delayAsymmetry`) |
| Servo noise | Appropriate sync interval (faster Sync = better tracking), good oscillators |
| Temperature transients | OCXO/TCXO, thermal design |
| GNSS issues (jamming, spoofing, multipath) | Multiple references, holdover, antenna siting |
| BC cascade depth | Fewer hops, higher-quality oscillators |

#### PTP Security

- IEEE 1588 defines an experimental authentication TLV mechanism (informative annexes in the 2008 and 2019 editions). Adoption in industrial devices appears limited [Inference].
- Practical controls: dedicated VLANs/ports, disabling PTP on edge ports that face untrusted devices, `priority1`/`slaveOnly` (`clientOnly`) settings so only intended devices can become GM, switch features that block Announce from unauthorized ports, and monitoring for unexpected GM identity changes.
- Threats: rogue GM (BMCA hijack), delay or asymmetry injection, message flooding, and GNSS spoofing at the root.

#### Configuration Example: linuxptp

**Example: Ordinary clock (slave) with hardware timestamping**

```text
# /etc/linuxptp/ptp4l.conf
[global]
domainNumber            0
priority1               128
priority2               128
clockClass              248
twoStepFlag             1
time_stamping           hardware
network_transport       UDPv4
delay_mechanism         E2E
logAnnounceInterval     1
logSyncInterval         0
logMinDelayReqInterval  0
announceReceiptTimeout  3
slaveOnly               1        # newer linuxptp versions use: clientOnly 1
summary_interval        0
logging_level           6
use_syslog              yes

[eth0]
```

**Example: Grandmaster-capable node**

```text
[global]
domainNumber            0
priority1               10
priority2               10
clockClass              6
clockAccuracy           0x21
timeSource              0x20
time_stamping           hardware
network_transport       UDPv4
delay_mechanism         E2E
[eth0]
```

**Example: Gating the system clock with phc2sys, and bridging to NTP**

```text
# Run PTP on the NIC
ptp4l -f /etc/linuxptp/ptp4l.conf -m

# Copy PHC time to CLOCK_REALTIME (UTC), applying the TAI-UTC offset automatically
phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Alternative: let chrony consume the PHC as a reference clock (add to chrony.conf)
# refclock PHC /dev/ptp0 poll 0 dpoll -2 offset -37
```

**Example: gPTP-style Layer 2, peer-delay configuration**

```text
[global]
domainNumber            0
network_transport       L2
delay_mechanism         P2P
time_stamping           hardware
logAnnounceInterval     0
logSyncInterval         -3
logMinPdelayReqInterval 0
neighborPropDelayThresh 800
[eth0]
```

**Example: Querying a running ptp4l with pmc**

```text
pmc -u -b 0 "GET TIME_STATUS_NP"
pmc -u -b 0 "GET PARENT_DATA_SET"
pmc -u -b 0 "GET CURRENT_DATA_SET"
pmc -u -b 0 "GET PORT_DATA_SET"
```

#### Verifying PTP

Key metrics: `offsetFromMaster`, `meanPathDelay`, `stepsRemoved`, grandmaster identity, port state, servo state, and announce-timeout counters.

ptp4l servo states: `s0` unlocked, `s1` clock step in progress, `s2` locked.

**Output**

```text
ptp4l[1234.567]: selected best master clock 00a0c9.fffe.123456
ptp4l[1234.568]: port 1: LISTENING to UNCALIBRATED on RS_SLAVE
ptp4l[1236.001]: master offset  -15230 s0 freq +10234 path delay  5120
ptp4l[1237.002]: master offset      -45 s1 freq  +9876 path delay  5118
ptp4l[1238.002]: port 1: UNCALIBRATED to SLAVE on MASTER_CLOCK_SELECTED
ptp4l[1239.003]: master offset       12 s2 freq  +9880 path delay  5117
ptp4l[1240.003]: master offset       -8 s2 freq  +9877 path delay  5118
```

(Illustrative output; offsets and delays in nanoseconds.)

---

### NTP vs PTP Comparison

| Attribute | NTP | PTP (IEEE 1588) |
| --- | --- | --- |
| Typical accuracy | ~1–10 ms on LAN; tens of µs with hardware timestamping | Hundreds of ns to sub-µs on a PTP-aware LAN; sub-ns with specialized profiles |
| Transport | UDP/IP, port 123 | UDP/IP (ports 319/320) or Layer 2 (EtherType 0x88F7) |
| Time scale on wire | UTC-based (NTP epoch 1900) | TAI-based (PTP epoch 1970) + UTC offset |
| Hierarchy | Strata (0–15) | Grandmaster, BCs, TCs; BMCA election |
| Network participation | None; end-to-end over any IP network | Best with PTP-aware switches (BC/TC) |
| Timestamping | Usually software | Hardware strongly preferred |
| Delay measurement | Request/response, symmetric assumption | E2E or P2P, with residence-time correction |
| Message rate | Seconds to minutes | Often 1–128 per second |
| Security options | Symmetric key, NTS | Limited and experimental annexes |
| Typical PLC use | Wall-clock for logs, alarms, HMI | Motion, SOE, TSN, power automation |
| Cost/complexity | Low | Higher (hardware, design, validation) |

**Key Points**

- NTP tolerates any IP path but cannot remove network asymmetry. PTP removes most switch-induced delay variation by involving the network devices.
- A PTP grandmaster that is itself only NTP-disciplined is no better than NTP-quality time.
- Choose the weakest protocol that satisfies the accuracy requirement. Simpler is easier to commission and troubleshoot.

---

### Plant Architecture and Integration Patterns

#### Reference Architecture

A single authoritative reference (usually GNSS, with a redundant second) feeds both NTP and PTP so the two never disagree. The Purdue model refresher: Level 0 is field devices, Level 1 is controllers, Level 2 is supervisory (HMI/SCADA), Level 3 is site operations (historians/MES), and Level 3.5 is the industrial DMZ.

```mermaid
flowchart TD
    GNSS1["GNSS Antenna A"] --> GM1["Primary Grandmaster and NTP Server"]
    GNSS2["GNSS Antenna B"] --> GM2["Standby Grandmaster and NTP Server"]
    GM1 -->|NTP| SCADA["SCADA, HMI, Historian Servers"]
    GM2 -->|NTP| SCADA
    GM1 -->|NTP| EWS["Engineering Workstations"]
    GM1 -->|PTP| BC1["Core Switch - Boundary Clock"]
    GM2 -->|PTP| BC1
    BC1 -->|PTP| BC2["Cell Switch A - Transparent Clock"]
    BC1 -->|PTP| BC3["Cell Switch B - Transparent Clock"]
    BC2 -->|PTP| PLCA["PLC A"]
    BC2 -->|PTP| DRV["Servo Drives"]
    BC3 -->|PTP| PLCB["PLC B"]
    BC3 -->|PTP| SOE["Timestamping Input Modules"]
    SCADA -->|NTP| PLCC["Legacy SNTP-only PLCs"]
```

#### Common Patterns

| Pattern | Description | When to Use |
| --- | --- | --- |
| NTP-only plant | Redundant plant NTP servers; PLCs run SNTP/NTP | Logging and audit needs; no sub-ms requirement |
| NTP + PTP islands | NTP plant-wide; PTP inside motion cells or substations | Mixed accuracy needs |
| Unified reference | One GNSS-disciplined clock outputs NTP and PTP | Preferred for consistency |
| Air-gapped plant | Local Rb/OCXO clock; orphan/local-stratum mode; periodic manual or GNSS alignment | No external connectivity |
| Multi-domain | Separate PTP domains for independent subsystems | Avoids BMCA interaction between systems |

**Design rules:**

- One time hierarchy. Do not let devices follow unrelated sources (for example, a PLC synchronizing to a public server while its peers follow the plant server).
- Redundant time sources with distinct failure modes.
- Document which devices are time sources, which are consumers, and which are bridges between protocols.
- Monitor time quality as a process variable and alarm on loss or degradation.
- Treat GNSS as a vulnerable dependency: antenna protection, spoofing detection where available, and holdover sized to expected outage durations.

---

### Time Handling in PLC Programs

#### Wall-Clock vs Monotonic Time

| Use | Source |
| --- | --- |
| Timestamps, event logs, SOE | Wall-clock (UTC), preferably hardware-timestamped at the I/O |
| Timers, PID sample time, watchdogs, cycle measurement | Monotonic (free-running) counter |

A time step (backward or forward) must never disturb control timing. IEC 61131-3 timers (`TON`, `TOF`, `TP`) are normally based on the runtime's monotonic clock, but verify per vendor.

#### UTC and Local Time

- Keep the controller clock in UTC and convert to local time with the time-zone and daylight-saving rules only for display or reports.
- Siemens controllers distinguish system time (UTC) from local time (e.g., `RD_SYS_T` vs `RD_LOC_T` instructions). Time zone and DST configuration must be set deliberately.
- Many PLC date/time types (`DT`, `DTL`, `LDT`) have different ranges and resolutions. `LDT` (IEC 61131-3 3rd edition) supports nanoseconds, while `DT` is typically 1 s resolution.

#### Timestamp Resolution and Input Timestamping

A timestamp assigned when the program scans an input carries up to one scan cycle of uncertainty (for example, ±10 ms for a 10 ms task), regardless of clock accuracy. To obtain better resolution, use **timestamping input modules** (sequence-of-events modules, for example Rockwell's 1756-IB16ISOE-class modules; availability varies by vendor and series), which capture the edge in hardware and report a timestamp to the controller. The module's clock must be synchronized (typically via PTP/CIP Sync or the backplane).

**Example: ST time-health monitor and SOE record**

```iecst
TYPE E_TimeQuality :
(
    GOOD     := 0,  // synchronized, no step detected
    HOLDOVER := 1,  // source lost, within allowed free-run window
    UNSYNC   := 2,  // never synchronized or holdover exceeded
    STEPPED  := 3   // clock step detected this scan
);
END_TYPE

TYPE ST_SoeEvent :
STRUCT
    ulUtcNs  : ULINT;           // event time, ns since 1970-01-01 UTC
    uiTagId  : UINT;            // signal identifier
    xState   : BOOL;            // new state
    eQuality : E_TimeQuality;   // time quality at capture
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_TimeHealth
VAR_INPUT
    ulMonoNs        : ULINT;   // monotonic ns counter from the runtime (vendor-specific source)
    ulUtcNs         : ULINT;   // wall-clock UTC in ns (vendor-specific read instruction)
    xSyncValid      : BOOL;    // vendor "clock synchronized" status bit
    lStepLimitNs    : LINT  := 5_000_000;            // 5 ms
    ulHoldoverMaxNs : ULINT := 3_600_000_000_000;    // 1 h
END_VAR
VAR_OUTPUT
    eQuality    : E_TimeQuality;
    lLastStepNs : LINT;
END_VAR
VAR
    xInit       : BOOL;
    ulMonoPrev  : ULINT;
    ulUtcPrev   : ULINT;
    ulLostSince : ULINT;
    lDelta      : LINT;
END_VAR

IF NOT xInit THEN
    ulMonoPrev := ulMonoNs;
    ulUtcPrev  := ulUtcNs;
    xInit      := TRUE;
    eQuality   := E_TimeQuality.UNSYNC;
    RETURN;
END_IF;

// Wall-clock advance minus monotonic advance = clock step (0 if only slewing)
lDelta := (ULINT_TO_LINT(ulUtcNs) - ULINT_TO_LINT(ulUtcPrev))
        - (ULINT_TO_LINT(ulMonoNs) - ULINT_TO_LINT(ulMonoPrev));

IF ABS(lDelta) > lStepLimitNs THEN
    lLastStepNs := lDelta;
    eQuality    := E_TimeQuality.STEPPED;
ELSIF xSyncValid THEN
    eQuality    := E_TimeQuality.GOOD;
    ulLostSince := 0;
ELSE
    IF ulLostSince = 0 THEN
        ulLostSince := ulMonoNs;
    END_IF;
    IF (ulMonoNs - ulLostSince) <= ulHoldoverMaxNs THEN
        eQuality := E_TimeQuality.HOLDOVER;
    ELSE
        eQuality := E_TimeQuality.UNSYNC;
    END_IF;
END_IF;

ulMonoPrev := ulMonoNs;
ulUtcPrev  := ulUtcNs;
```

The functions that return monotonic and UTC time, and the synchronization status bit, are vendor-specific. Replace the inputs with the platform's instructions. Downstream code should latch `STEPPED` for diagnostics and attach `eQuality` to each logged event.

**Programming guidelines:**

1. Log events with UTC timestamps plus a quality flag.
2. Latch and alarm on large clock steps and on loss of synchronization.
3. Never use wall-clock arithmetic to compute durations. Use monotonic timers.
4. Test behavior on forward and backward steps, DST transitions, and leap-second events during commissioning.
5. Avoid writing the PLC clock from the program (for example, HMI "set time" buttons) when an automatic source is configured, because competing writers cause jumps.

---

### Vendor Platform Notes

Feature sets change by model, firmware, and engineering-software version. Confirm every item below against current vendor documentation.

| Platform | Typical Time-Sync Features |
| --- | --- |
| **Siemens SIMATIC S7-1200/1500** | NTP client configuration in CPU properties (time-of-day synchronization, server addresses, update interval); UTC system time and local-time instructions; PROFINET features for isochronous operation; SCALANCE switches commonly offer NTP and PTP functions by model |
| **Rockwell Logix / ControlLogix** | CIP Sync (IEEE 1588) time service; Coordinated System Time; GSV/SSV access to wall-clock objects; timestamped I/O modules |
| **Beckhoff TwinCAT** | EtherCAT Distributed Clocks; Windows Time/NTP for the IPC; IEEE 1588 bridging via dedicated terminals |
| **Omron NJ/NX** | SNTP client; EtherCAT Distributed Clocks |
| **Mitsubishi MELSEC iQ-R** | SNTP client; CC-Link IE TSN time synchronization |
| **Schneider Modicon M580** | NTP client/server services in Ethernet modules |
| **CODESYS-based controllers** | SNTP/PTP via runtime components or libraries, platform-dependent |
| **Managed industrial switches** | NTP client/server; PTP BC/TC, 802.1AS on selected models |

---

### Commissioning and Validation

**Procedure**

1. **Define requirements:** accuracy per application (see the requirements table), maximum holdover tolerance, and failure behavior.
2. **Design the hierarchy:** identify sources, redundancy, protocol bridges, and the PTP profile/domain.
3. **Configure uniformly:** same profile, domain, transport, delay mechanism, and one-/two-step settings on all PTP devices. Same server list and polling policy on all NTP clients.
4. **Baseline measurement:**
   - NTP: record offsets with `chronyc tracking`, `ntpq -p`, or `w32tm /stripchart`.
   - PTP: log `offsetFromMaster` and `meanPathDelay` for at least 24 hours, covering temperature and load variation.
5. **Hardware-level verification:** output a pulse-per-second (PPS) from two devices and compare edges on an oscilloscope. For SOE, drive one signal generator edge into multiple timestamping inputs and compare reported timestamps.
6. **Fault injection tests:**
   - Remove the primary grandmaster or time server.
   - Disconnect the GNSS antenna and measure holdover drift.
   - Power-cycle switches and cause ring reconvergence.
   - Inject network load to observe PDV effects.
   - Simulate a time-zone/DST change and, where possible, a leap-second event.
7. **Alarm configuration:** raise alarms on unreachable source, stratum or `clockClass` degradation, GM identity changes, offset above threshold, and clock steps.
8. **Documentation:** record topology, priorities, expected values, and acceptance results.

**Performance metrics:**

| Metric | Definition |
| --- | --- |
| Time Error (TE) | Measured clock time minus reference time at a point in time |
| Max | TE |
| MTIE | Maximum Time Interval Error over observation intervals |
| TDEV | Time deviation, characterizes wander over averaging times |

---

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Timestamps off by exactly 1 or more whole hours | Time-zone or DST misconfiguration; local time stored instead of UTC | Store UTC; convert for display |
| Timestamps off by ~70 years (1900 vs 1970) | NTP epoch misinterpreted as Unix epoch (difference 2,208,988,800 s) | Correct epoch conversion in the application or gateway |
| Constant 37 s error | PTP (TAI) time used as UTC without applying `currentUtcOffset` | Apply UTC offset; verify `currentUtcOffsetValid` |
| Constant 18 s error | GPS time used as UTC | Apply GPS-UTC offset |
| 1 s differences around a leap second | Mixed step/smear handling | Use one leap strategy across all sources |
| PLC clock jumps backward or forward | SNTP stepping on each update; large initial offset | Fix upstream accuracy; keep control timing on monotonic timers |
| NTP `reach` is 0 | Firewall blocks UDP 123; wrong IP/routing | Open the path; test with `ntpdate -q` or `chronyc sources` |
| Client ignores server | Stratum 16 or LI = 3 (server unsynchronized) | Fix the server's upstream; check refclock |
| PTP slaves switch grandmaster repeatedly | Competing GMs with equal priority; announce timeouts | Set distinct `priority1`; adjust announce interval and timeout |
| PTP offset oscillates widely | Non-PTP-aware switches, software timestamping, high CPU load | Use BC/TC switches and hardware timestamping; QoS |
| PTP never locks | Mismatch in domain, profile, Layer 2 vs UDP, E2E vs P2P, or one-/two-step; VLAN tagging mismatch; IGMP snooping drops multicast | Align configuration; verify with packet capture on UDP 319/320 or EtherType 0x88F7 |
| Constant offset of tens to hundreds of ns | Path or PHY asymmetry | Calibrate asymmetry (e.g., `delayAsymmetry`), match cable lengths |
| Drift when GNSS is lost | Poor holdover oscillator; antenna fault; jamming | Improve oscillator class, add redundancy, inspect antenna |
| Sync degrades after ring reconvergence | Path change alters delay symmetry | Use P2P TCs, profile-supported redundancy, or tested topologies |
| Out-of-order events across PLCs | Inter-PLC error exceeds event spacing | Tighten sync (PTP) or use hardware-timestamped inputs |

---

**Key Points**

- Time synchronization underpins event ordering, audit trails, coordinated motion, and TSN. Required accuracy ranges from about 1 s down to below 1 µs.
- NTP (UDP 123, strata, four-timestamp exchange) suits wall-clock needs. PTP (BMCA, boundary and transparent clocks, hardware timestamps) suits microsecond-class needs.
- Symmetric path delay is a core assumption of both protocols. Asymmetry $a$ produces an error of $a/2$.
- PTP counts in TAI while NTP carries UTC, so conversion errors appear as 37 s offsets, and epoch confusion as 70-year errors.
- Use one authoritative reference with redundancy, consistent profiles, PTP-aware switches, and monitoring of time quality.
- In PLC code, use UTC wall-clock for timestamps, monotonic timers for control, and attach time-quality flags to logged events.

**Conclusion**

A robust time architecture starts from requirements, not products. Choose NTP where millisecond accuracy is sufficient, and add PTP (or a fieldbus-native mechanism such as EtherCAT DC or PROFINET IRT) where microsecond coordination is needed. Feed both from a common, redundant, secured reference. Validate with fault-injection tests and continue to monitor time quality in production.

**Related Topics**

- IEEE 802.1AS (gPTP) and Time-Sensitive Networking scheduling
- IEEE C37.238 / IEC 61850-9-3 power utility profile and PRP/HSR redundancy
- CIP Sync and CIP Motion timestamping
- PROFINET IRT and PTCP
- EtherCAT Distributed Clocks
- IRIG-B and PPS time distribution
- GNSS receivers, holdover oscillators, and spoofing detection
- NTS (Network Time Security) and secure time distribution
- Sequence-of-events recording and alarm timestamping design
- Industrial network segmentation and DMZ design for time services
- Time-zone, DST, and leap-second handling in IEC 61131-3 programs

**Next Steps**

- Build a lab with a chrony-based NTP server, a linuxptp grandmaster, and a PTP-capable slave to observe offset behavior.
- Characterize asymmetry and PDV on a representative plant network segment.
- Design an alarm scheme for time-source loss and clock-step detection in a controller project.