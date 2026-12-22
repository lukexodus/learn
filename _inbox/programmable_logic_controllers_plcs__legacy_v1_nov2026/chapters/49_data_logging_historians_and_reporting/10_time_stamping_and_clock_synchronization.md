## Time Stamping and Clock Synchronization

### Overview

A PLC data record is only as trustworthy as its timestamp. Sequence-of-events analysis, alarm root-cause investigation, batch records, energy and quality reports, and regulatory audit trails all depend on knowing *when* a value changed, and on that time being comparable across controllers, I/O modules, SCADA servers, and historians.

Two separate engineering problems are involved:

- **Time stamping** is assigning a time label to a data point or event, at some point in the data path, with a defined resolution and uncertainty.
- **Clock synchronization** is keeping the clocks that generate those labels aligned to a common reference, usually UTC, within a defined error bound.

**Key Points**

- Timestamp quality is set by where the stamp is applied (I/O hardware, PLC task, gateway, historian) and by how well that clock is synchronized.
- Resolution is not accuracy. A 1 ns field in a record means nothing if the clock is 50 ms off.
- Store and transport time in UTC. Convert to local time only for display and shift reporting.
- Use the closest-to-source timestamp available, and record the ingestion time separately.
- Plain NTP/SNTP is typically adequate for millisecond-class needs. PTP (IEEE 1588), fieldbus-integrated clocks, or IRIG-B/PPS are needed for microsecond-class needs.
- Monitor synchronization health as a process variable, and alarm when a clock is unsynchronized or its offset exceeds the limit.

---

### Core Concepts

#### Event Time, Processing Time, and Ingestion Time

| Time Type | Meaning | Typical Source | Typical Use |
| --- | --- | --- | --- |
| Event (source) time | When the physical or logical change actually happened | Input module, PLC task, device | Sequence analysis, correlation, audit |
| Processing time | When the PLC logic or gateway handled the change | PLC scan, driver poll | Diagnostics |
| Ingestion time | When the historian or database received the record | Historian clock | Latency monitoring, late-data detection |

Mixing these is one of the most common causes of misleading historian data. Event time should drive analysis, and ingestion time should be kept as a separate field.

#### Clock Quality Terms

| Term | Definition | Typical Unit |
| --- | --- | --- |
| Resolution | Smallest time increment a field or counter can represent | ns, µs, ms |
| Accuracy | Closeness of a clock to the reference (usually UTC) | ms, µs, ns |
| Precision | Repeatability of timestamps for the same physical event | ms, µs |
| Offset | Instantaneous difference between a clock and its reference | s, ms, µs |
| Drift (frequency error) | Rate at which offset grows, caused by oscillator error | ppm |
| Jitter | Short-term variation of timestamps or offsets | µs, ns |
| Wander | Long-term (slow) variation of clock phase | µs, ns |
| Skew | Relative offset between two clocks in the system | ms, µs |
| Holdover | Ability to stay within limits after the reference is lost | time to exceed limit |

#### Time Scales

- **UTC (Coordinated Universal Time)** is the civil time standard. It is occasionally adjusted by leap seconds.
- **TAI (International Atomic Time)** is a continuous scale with no leap seconds. As of the last leap second (31 December 2016), TAI = UTC + 37 s.
- **GPS time** is continuous and has been ahead of UTC by 18 s since 2017. It is offset from TAI by a constant 19 s.
- **Local time** is UTC plus a time-zone offset plus a daylight-saving adjustment. It is non-monotonic at DST transitions.

**Recommendation:** Run PLC wall clocks and all stored timestamps in UTC. Apply the time-zone offset at presentation time.

#### Epochs and Data Formats

Different systems count time from different starting points. Moving data between them without converting is a frequent integration bug.

| System / Format | Epoch | Width / Unit | Notes |
| --- | --- | --- | --- |
| Unix / POSIX | 1970-01-01 UTC | seconds (32/64-bit) | 32-bit signed wraps 2038-01-19 03:14:07 UTC |
| Windows FILETIME, OPC UA DateTime | 1601-01-01 UTC | 100 ns ticks, 64-bit | OPC UA `SourceTimestamp` and `ServerTimestamp` use this basis |
| NTP timestamp | 1900-01-01 UTC | 32-bit s + 32-bit fraction | Era 0 ends 2036-02-07 06:28:16 UTC |
| PTP (IEEE 1588) | 1970-01-01 TAI | 48-bit s + 32-bit ns | Carries a UTC offset (37 s currently) |
| GPS | 1980-01-06 UTC | week number + seconds | 10-bit week counters roll over every 1024 weeks |
| EtherCAT Distributed Clocks | 2000-01-01 | 64-bit ns (some slaves use 32-bit) | 32-bit ns variant wraps about every 4.29 s |
| IEC 61131-3 `DT` (CODESYS-style) | 1970-01-01 | 32-bit seconds | Wraps in 2106 [implementation-dependent] |
| IEC 61131-3 `LDT` | 1970-01-01 | 64-bit ns | Range extends to about 2262 |
| Siemens `DATE_AND_TIME` | 1990-01-01 | 8-byte BCD, ms | Range 1990 to 2089 |
| Siemens `DTL` | 1970-01-01 | 12-byte structure, ns | Range to 2262-04-11 |
| IEC 60870-5-104 `CP56Time2a` | Calendar fields | 7 bytes, ms | Two-digit year |
| MQTT Sparkplug B metric timestamp | 1970-01-01 UTC | 64-bit ms | Used widely in IIoT payloads |

Conversion relationships (seconds basis):

$$FILETIME = (t_{unix} + 11644473600) \times 10^{7}$$



$$t_{unix} = t_{ntp} - 2208988800$$



$$t_{unix} = t_{dc} + 946684800$$



$$t_{unix} = t_{gps} + 315964800 - 18$$



$$t_{utc} = t_{ptp} - 37$$

In these formulas $t_{dc}$ is EtherCAT DC time and $t_{gps}$ is GPS time, both in seconds. The constants 18 and 37 change if a future leap second is introduced, so never hard-code them in a design intended for decades of operation. Read the offset from the source (the PTP `currentUtcOffset` field, the GPS receiver's leap-second data).

---

### Where Timestamps Are Applied

Timestamp quality depends on the stage that assigns it:

| Stage | Where the Stamp Is Applied | Typical Uncertainty | Notes |
| --- | --- | --- | --- |
| I/O hardware timestamping | Input module or terminal captures the edge on its own synchronized clock | µs to sub-ms | SOE modules, DC timestamp terminals |
| PLC task timestamp | Logic reads the RTC at task start or on event detection | ± one task period | Quantized by scan or task cycle |
| Driver / SCADA poll | Server stamps data when it polls the PLC | ± poll interval plus network delay | Poor for sequence analysis |
| Gateway / OPC UA server | Server stamps if the source supplies none | Variable | `SourceTimestamp` should be passed through if provided |
| Historian ingestion | Historian stamps on arrival | Includes buffering delay | Use only as a fallback or for latency tracking |

#### Timestamp Error Budget

The worst-case timestamp error is the sum of independent contributors:

$$\epsilon_{wc} = \epsilon_{sync} + \epsilon_{scan} + \epsilon_{io} + \epsilon_{comm}$$

If the contributors are independent and random, a root-sum-square estimate is more realistic:

$$\epsilon_{rss} = \sqrt{\epsilon_{sync}^{2} + \epsilon_{scan}^{2} + \epsilon_{io}^{2} + \epsilon_{comm}^{2}}$$

- $\epsilon_{sync}$ is the offset of the clock from UTC.
- $\epsilon_{scan}$ is the quantization from the task period. It is up to one period if the stamp is applied at task start.
- $\epsilon_{io}$ is the input filter and module latency.
- $\epsilon_{comm}$ is the communication delay, which is non-zero only if the stamp is applied after the data crosses the network.

**Example**

A controller has $\epsilon_{sync} = 5$ ms (NTP), a 20 ms task period, an 8 ms input filter, and the stamp is applied in the PLC ($\epsilon_{comm} = 0$):

$$\epsilon_{wc} = 5 + 20 + 8 = 33\ \text{ms}$$



$$\epsilon_{rss} = \sqrt{25 + 400 + 64} \approx 22.1\ \text{ms}$$

If the same value is instead stamped by a SCADA driver that polls once per second, $\epsilon_{comm}$ can reach about 1000 ms, which dominates everything else.

The relative skew between two controllers each within ±5 ms of UTC can reach 10 ms. Cross-controller event ordering is not reliable below that resolution.

#### Timestamp Data Path

```mermaid
flowchart LR
    A["Physical event"] --> B["Input filter and module latency"]
    B --> C{"Stamp applied where?"}
    C -->|"I/O module clock"| D["Module timestamp (us to ms)"]
    C -->|"PLC task"| E["Task-start RTC read (± 1 scan)"]
    C -->|"SCADA poll"| F["Poll-time stamp (± poll interval)"]
    D --> G["PLC buffer or event queue"]
    E --> G
    G --> H["OPC UA / MQTT / driver"]
    H --> I["Historian: source time + ingest time"]
    F --> I
```

---

### Clock Hardware and Drift

PLCs keep time with a battery- or supercapacitor-backed real-time clock (RTC) driven by a quartz crystal. Crystal frequency error depends on part tolerance, temperature, and aging, and is commonly in the range of a few ppm to tens of ppm [typical range; consult the controller datasheet].

$$\Delta t = T \cdot p \cdot 10^{-6}$$

Here $T$ is the elapsed time and $p$ is the frequency error in ppm.

**Example**

At $p = 20$ ppm:

$$\Delta t = 86400 \times 20 \times 10^{-6} = 1.728\ \text{s per day}$$

That is about 10.5 minutes per year. The maximum resynchronization interval to stay within a target error $\epsilon_{max}$ is:

$$T_{sync,max} = \frac{\epsilon_{max}}{p \cdot 10^{-6}}$$

For $\epsilon_{max} = 10$ ms at 20 ppm, $T_{sync,max} = 500$ s. For 1 ms it is 50 s. This is why long NTP polling intervals (hours) cannot deliver millisecond accuracy on a free-running RTC without frequency discipline.

Practical hardware notes:

- RTC hold-up time during power loss is vendor-specific. Check the datasheet, and replace the battery on schedule where applicable.
- After a long unpowered period or battery failure, many controllers reset the clock to a default date (such as 1970, 1990, or 2000). A "date before project creation" check is a cheap sanity test.
- Temperature extremes in cabinets change drift. Free-running accuracy in the field is generally worse than at 25 °C.

---

### Synchronization Protocols

#### NTP and SNTP

**Network Time Protocol (NTP, RFC 5905)** synchronizes clocks over UDP port 123 using a hierarchy of *strata*. Stratum 0 is the reference clock (GPS, atomic), stratum 1 is a server directly connected to it, and each hop adds one stratum. Full NTP implementations filter and select among multiple servers and discipline both phase and frequency.

**Simple NTP (SNTP, RFC 4330)** is the reduced client-only form used by most PLCs and embedded devices. It typically queries a server periodically and sets the clock, with no sophisticated filtering [behavior varies by vendor].

A client records four timestamps: $t_1$ (client sends), $t_2$ (server receives), $t_3$ (server replies), and $t_4$ (client receives).

$$\theta = \frac{(t_2 - t_1) + (t_3 - t_4)}{2}$$



$$\delta = (t_4 - t_1) - (t_3 - t_2)$$

Here $\theta$ is the estimated clock offset (server minus client) and $\delta$ is the round-trip delay. The calculation assumes the network path delay is symmetric. If it is not, the offset error is bounded by half the round-trip delay:

$$|\theta_{err}| \le \frac{\delta}{2}$$

**Step versus slew:**

- *Stepping* jumps the clock to the correct time. This can move time backward, which can produce duplicate or out-of-order timestamps and break calendar-based logic.
- *Slewing* gently changes the clock rate until the offset is gone. It avoids discontinuities but takes time to correct large errors.
- Full NTP daemons typically slew small offsets and step large ones above a threshold. For example, `ntpd` steps above 128 ms by default, and `chrony` is controlled by the `makestep` directive. Windows W32Time has its own thresholds [defaults vary by version].
- Many PLC SNTP clients step the clock directly [vendor-dependent]. Timers such as `TON` generally run on a monotonic tick and are unaffected, but wall-clock logic (shift change at 06:00, daily counter resets, scheduled recipes) can be.

Typical accuracy is about 1 to 10 ms on a quiet LAN with a good server, and tens of milliseconds or worse over WANs or with simple PLC clients [typical figures, not guarantees].

#### Precision Time Protocol (IEEE 1588)

**PTP (IEEE 1588-2008, "PTPv2", and the 2019 revision)** is a master-slave protocol that achieves sub-microsecond synchronization when timestamps are taken in hardware at the network interface.

Main elements:

- **Grandmaster clock** is the root time source, usually GNSS-disciplined.
- **Ordinary clock** is a single-port clock, either master or slave (most PLCs and I/O devices).
- **Boundary clock** terminates PTP on each port and re-originates time downstream. It is commonly implemented in managed switches.
- **Transparent clock (end-to-end or peer-to-peer)** forwards PTP messages and adds the packet's residence time to the `correctionField`.
- **Best Master Clock Algorithm (BMCA)** selects the grandmaster by comparing, in order: `priority1`, `clockClass`, `clockAccuracy`, `offsetScaledLogVariance`, `priority2`, and `clockIdentity`.

Core messages: `Announce`, `Sync`, `Follow_Up` (two-step mode), `Delay_Req`, `Delay_Resp`, and the peer-delay set `Pdelay_Req`, `Pdelay_Resp`, `Pdelay_Resp_Follow_Up`.

Transport: UDP over IPv4 uses port 319 (event messages) and 320 (general messages). Layer 2 transport uses EtherType 0x88F7. The default IPv4 multicast address is 224.0.1.129.

With master send time $t_1$, slave receive time $t_2$, slave `Delay_Req` send time $t_3$, and master receive time $t_4$:

$$\text{offset} = \frac{(t_2 - t_1) - (t_4 - t_3)}{2}$$



$$\text{meanPathDelay} = \frac{(t_2 - t_1) + (t_4 - t_3)}{2}$$

```mermaid
sequenceDiagram
    participant M as Grandmaster (t1 and t4 on master clock)
    participant S as Slave device (t2 and t3 on slave clock)
    M->>S: Announce (clock properties for BMCA)
    M->>S: Sync (t1 approximate)
    M->>S: Follow_Up (precise t1)
    Note over S: Records t2 when Sync arrives
    S->>M: Delay_Req (sent at t3)
    Note over M: Records t4 when Delay_Req arrives
    M->>S: Delay_Resp (carries t4)
    Note over S: offset = ((t2 - t1) - (t4 - t3)) / 2
```

Common PTP profiles relevant to automation:

| Profile | Transport / Delay Mechanism | Typical Domain |
| --- | --- | --- |
| IEEE 1588 Default (E2E) | UDP/IPv4, end-to-end | General IT/OT |
| IEEE 1588 Default (P2P) | UDP or Layer 2, peer-to-peer | General |
| IEEE C37.238 / IEC/IEEE 61850-9-3 (Power Profile) | Layer 2, peer-to-peer | Substations, power systems |
| IEEE 802.1AS (gPTP) | Layer 2, peer-to-peer | TSN, converged industrial Ethernet |

PTP accuracy depends on **hardware timestamping** in every device and switch on the path. A path through non-PTP-aware switches degrades accuracy substantially [behavior varies with load and switch design].

#### Fieldbus-Integrated Clock Synchronization

| Technology | Mechanism | Typical Use |
| --- | --- | --- |
| EtherNet/IP (CIP Sync) | IEEE 1588 profile; timestamped inputs and scheduled outputs | Rockwell systems, SOE modules, motion |
| PROFINET | PTCP for IRT, and IEEE 802.1AS in TSN-based variants | Motion, high-speed I/O |
| EtherCAT | Distributed Clocks (DC): a reference clock slave, measured propagation delays, 64-bit ns system time | Motion, high-speed timestamped I/O |
| Sercos III / POWERLINK | Master-driven cyclic sync telegrams | Motion control |
| Modbus TCP / RTU | No built-in time sync or timestamps | Time must be applied by the master or gateway |
| DNP3 | Time-sync function codes, event objects with absolute time | RTUs and utilities |
| IEC 60870-5-104 | Clock sync ASDU, `CP56Time2a` time tags | Telecontrol |

Protocols without native timestamps, like Modbus, force the master or gateway to stamp data at poll time. That limits timestamp quality to the poll cycle.

#### IRIG-B and PPS

**IRIG-B** is a serial time code from a time source to devices, often over coax or fiber. It transmits one frame per second containing time of day, day of year, and control bits. Unmodulated (DC level shift) variants and amplitude-modulated variants (1 kHz carrier) exist, and the IEEE 1344 / C37.118 extensions add year, time-quality, and leap-second information. Accuracy is typically in the microsecond range, depending on receiver and cabling.

**1 PPS (pulse per second)** is a hardware pulse aligned to the UTC second boundary. It is often used with a serial message (such as NMEA or an ASCII time string) identifying which second the pulse belongs to. PPS provides edge-accurate alignment, and the serial message supplies the absolute time label.

#### GNSS

A GNSS-disciplined grandmaster (GPS, Galileo, GLONASS, BeiDou) provides UTC traceability with timing accuracy typically in the tens of nanoseconds at the PPS output [receiver-dependent]. Practical considerations include antenna placement, cabling delay compensation, lightning protection, and spoofing/jamming resilience. See the security section.

#### Comparison

| Method | Typical Accuracy | Medium | Infrastructure Needed | Typical Use |
| --- | --- | --- | --- | --- |
| SNTP in a PLC | tens of ms [Inference, vendor-dependent] | Ethernet | NTP server | Reports, trends |
| NTP (full) | ~1 to a few ms on LAN | Ethernet | NTP servers | SCADA, historians, servers |
| PTP, software timestamping | tens to hundreds of µs | Ethernet | PTP master | General automation |
| PTP, hardware timestamping | sub-µs, often tens of ns | Ethernet | PTP-aware switches and NICs | Motion, SOE, power |
| EtherCAT DC | well under 1 µs | EtherCAT | DC-capable slaves | Motion, timestamped I/O |
| IRIG-B | ~1 to 10 µs | Coax/fiber | IRIG-B generator and receivers | Substations, test cells |
| GNSS 1 PPS | tens of ns | Pulse | GNSS receiver | Grandmaster reference |

All figures are typical ranges. Actual accuracy depends on the implementation, network load, and cabling.

---

### Reference Architecture

A robust plant design uses a single traceable root, a small number of redundant distribution points, and consistent client configuration.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 500" width="800" height="500" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Plant Time Distribution Hierarchy (svg_diagram)</title>
<rect x="0" y="0" width="800" height="500" fill="#ffffff" stroke="#cccccc" />
<text x="400" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Plant Time Distribution Hierarchy (svg_diagram)</text>
<rect x="310" y="45" width="180" height="36" rx="6" fill="#fff4e6" stroke="#e8590c" />
<text x="400" y="68" text-anchor="middle" fill="#111111">GNSS Antenna (UTC, 1 PPS)</text>
<line x1="400" y1="81" x2="400" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<rect x="210" y="115" width="380" height="56" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="400" y="137" text-anchor="middle" font-weight="bold" fill="#111111">GNSS-Disciplined Grandmaster Clock</text>
<text x="400" y="156" text-anchor="middle" fill="#111111">NTP Stratum 1 | PTP Grandmaster | OCXO holdover</text>
<rect x="630" y="115" width="150" height="56" rx="6" fill="#f1f3f5" stroke="#495057" />
<text x="705" y="137" text-anchor="middle" font-weight="bold" fill="#111111">Legacy SOE / Relay</text>
<text x="705" y="156" text-anchor="middle" fill="#111111">IRIG-B or 1 PPS</text>
<line x1="590" y1="143" x2="630" y2="143" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<line x1="400" y1="171" x2="400" y2="205" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<rect x="210" y="205" width="380" height="50" rx="6" fill="#e8f0fe" stroke="#3b5bdb" />
<text x="400" y="226" text-anchor="middle" font-weight="bold" fill="#111111">Managed Ethernet Switch</text>
<text x="400" y="244" text-anchor="middle" fill="#111111">PTP Boundary / Transparent Clock</text>
<line x1="300" y1="255" x2="140" y2="305" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<line x1="400" y1="255" x2="400" y2="305" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<line x1="500" y1="255" x2="660" y2="305" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<rect x="40" y="305" width="200" height="50" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="140" y="327" text-anchor="middle" font-weight="bold" fill="#111111">PLC A</text>
<text x="140" y="345" text-anchor="middle" fill="#111111">SNTP / PTP client</text>
<rect x="300" y="305" width="200" height="50" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="400" y="327" text-anchor="middle" font-weight="bold" fill="#111111">PLC B</text>
<text x="400" y="345" text-anchor="middle" fill="#111111">PTP / DC slave</text>
<rect x="560" y="305" width="200" height="50" rx="6" fill="#ebfbee" stroke="#2b8a3e" />
<text x="660" y="327" text-anchor="middle" font-weight="bold" fill="#111111">SOE Input / Drive</text>
<text x="660" y="345" text-anchor="middle" fill="#111111">I/O-level timestamp</text>
<line x1="140" y1="355" x2="280" y2="410" stroke="#2b8a3e" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowGreen)" />
<line x1="400" y1="355" x2="400" y2="410" stroke="#2b8a3e" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowGreen)" />
<line x1="660" y1="355" x2="520" y2="410" stroke="#2b8a3e" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowGreen)" />
<rect x="210" y="410" width="380" height="50" rx="6" fill="#fff9db" stroke="#f08c00" />
<text x="400" y="432" text-anchor="middle" font-weight="bold" fill="#111111">SCADA / Historian Server</text>
<text x="400" y="450" text-anchor="middle" fill="#111111">NTP client | stores UTC | source + ingest time</text>
<line x1="40" y1="480" x2="80" y2="480" stroke="#333333" stroke-width="1.5" marker-end="url(#arrowDark)" />
<text x="88" y="484" fill="#111111">Time distribution (NTP / PTP / IRIG-B)</text>
<line x1="400" y1="480" x2="440" y2="480" stroke="#2b8a3e" stroke-width="1.5" stroke-dasharray="6 4" marker-end="url(#arrowGreen)" />
<text x="448" y="484" fill="#111111">Timestamped data flow (UTC)</text>
</svg>

Design rules:

1. Use one authoritative source at the top (a GNSS-disciplined clock), plus a second independent source for redundancy and verification.
2. Provide at least three, and preferably four, independent NTP sources to clients that support it. This allows the selection algorithm to identify a faulty source (a "falseticker").
3. Keep PLCs, SCADA, and historians pointed at plant-internal servers, not the public internet.
4. If PTP is used, ensure every network device in the timing path supports it, with hardware timestamping where accuracy below 1 ms is needed.
5. Choose one time-handling policy for the whole plant (UTC internally, local only at presentation) and document it.
6. Segment time services into the OT network zones and permit only the required flows (UDP 123 for NTP, UDP 319/320 or Layer 2 for PTP).

---

### Implementing Time Stamping on PLCs

#### Platform Time Access

| Platform | Typical Time-Related Facilities | Notes |
| --- | --- | --- |
| Siemens S7-1200/1500 | `RD_SYS_T`, `RD_LOC_T`, `WR_SYS_T`, `SET_TIMEZONE`, `DTL` data type, CPU NTP client configuration | On S7-1500 the CPU's internal time is UTC and local time is derived from the time-zone setting |
| Rockwell Logix | `GSV`/`SSV` with the `WALLCLOCKTIME` object (local date-time as a `DINT[7]` array), CIP Sync (Coordinated System Time), timestamped input and SOE modules (e.g., 1756 ISOE series) | Attribute names, units, and UTC-offset availability depend on firmware version |
| Beckhoff TwinCAT | EtherCAT Distributed Clocks, `FB_LocalSystemTime` and `NT_GetTime` (Tc2_Utilities), DC-timestamped terminals | DC time is 64-bit ns from 2000-01-01 |
| CODESYS-based runtimes | `SysTimeRtc*` functions (SysTime library), `DT`/`LDT` types | Available functions vary by runtime and target |
| Schneider (Control Expert / Machine Expert) | System words and RTC read/write functions, NTP service on supporting CPUs/modules | Function names differ between product lines |

Function names, parameters, and ranges differ between product lines and firmware. Verify against the manufacturer's documentation for the exact CPU and version before use.

#### Configuring a PLC Time Client

1. **Choose the policy**: internal time in UTC, with the time-zone and DST rules set only if the platform needs local time for logic or HMI.
2. **Provision time servers** with fixed IP addresses. Plan two to four servers per controller where supported.
3. **Enable the client** (NTP/SNTP, CIP Sync, PTP, or DC) in the CPU or communication-module configuration.
4. **Pick the update interval** using the drift formula. For $\epsilon_{max} = 50$ ms at 20 ppm, $T_{sync,max} = 2500$ s, so a 10-minute interval leaves comfortable margin.
5. **Open the firewall path**: UDP 123 (NTP) or UDP 319/320 or Layer 2 (PTP), with source restrictions.
6. **Expose diagnostics as tags**: sync status, time source, last successful sync time, and measured offset where the platform provides it.
7. **Verify** with an independent measurement before relying on the data (see the commissioning section).

Recommended diagnostic tags:

| Tag | Purpose |
| --- | --- |
| `Clk_Synced` | Boolean, true while disciplined to a valid source |
| `Clk_SourceId` | Which server or master is in use |
| `Clk_LastSyncAgeSec` | Seconds since the last successful synchronization |
| `Clk_OffsetNs` | Measured offset (if available) |
| `Clk_StepCount` | Number of time steps detected |
| `Clk_Quality` | Enumerated quality code attached to log records |

**Example**

**Structured Text: event logger with clock-quality tagging and time-step detection**

This vendor-neutral example uses wrapper functions (`FC_ReadUtcNs`, `FC_ReadMonoNs`, `FC_ReadClockQuality`) that you bind to the platform's actual calls. The wall clock is read as nanoseconds since 1970-01-01 UTC, and the monotonic counter is an uptime tick that never jumps. Comparing the two detects clock steps.

```pascal
TYPE E_ClockQuality :
(
    CQ_UNSYNCED := 0,   // never synchronized since power-up
    CQ_HOLDOVER := 1,   // was synchronized, reference currently lost
    CQ_SYNCED   := 2,   // actively disciplined within limit
    CQ_STEPPED  := 3    // time step detected recently
) USINT;
END_TYPE

TYPE ST_EventRecord :
STRUCT
    Seq      : UDINT;           // monotonically increasing sequence number
    TsUtcNs  : ULINT;           // UTC ns since 1970-01-01
    MonoNs   : ULINT;           // monotonic uptime at capture
    TagId    : UINT;
    Value    : BOOL;
    Quality  : E_ClockQuality;
END_STRUCT
END_TYPE

FUNCTION_BLOCK FB_EventLogger
VAR_INPUT
    bSignal      : BOOL;        // monitored signal
    nTagId       : UINT;
END_VAR
VAR_OUTPUT
    bTimeStep    : BOOL;        // TRUE for one cycle when a clock step is detected
    nOverruns    : UDINT;       // records lost to buffer overflow
END_VAR
VAR
    bPrev        : BOOL;
    nSeq         : UDINT;
    aBuf         : ARRAY[0..255] OF ST_EventRecord;
    nHead, nTail : UINT;
    nUtcNow, nMonoNow, nUtcPrev, nMonoPrev : ULINT;
    iDeltaUtc, iDeltaMono, iSkew           : LINT;
    eQuality     : E_ClockQuality;
END_VAR

// 1) Sample both clocks once, as early as possible in the task
nUtcNow  := FC_ReadUtcNs();
nMonoNow := FC_ReadMonoNs();
eQuality := FC_ReadClockQuality();

// 2) Detect wall-clock steps: wall-clock delta should equal monotonic delta
bTimeStep := FALSE;
IF nUtcPrev <> 0 THEN
    iDeltaUtc  := TO_LINT(nUtcNow)  - TO_LINT(nUtcPrev);
    iDeltaMono := TO_LINT(nMonoNow) - TO_LINT(nMonoPrev);
    iSkew      := iDeltaUtc - iDeltaMono;
    // Threshold must exceed normal slew and task jitter (50 ms here)
    IF ABS(iSkew) > 50_000_000 THEN
        bTimeStep := TRUE;
        eQuality  := CQ_STEPPED;
    END_IF
END_IF

// 3) Capture an event on either edge
IF bSignal <> bPrev THEN
    nSeq := nSeq + 1;
    aBuf[nHead].Seq     := nSeq;
    aBuf[nHead].TsUtcNs := nUtcNow;
    aBuf[nHead].MonoNs  := nMonoNow;
    aBuf[nHead].TagId   := nTagId;
    aBuf[nHead].Value   := bSignal;
    aBuf[nHead].Quality := eQuality;
    nHead := (nHead + 1) MOD 256;
    IF nHead = nTail THEN                 // buffer full: drop oldest
        nTail     := (nTail + 1) MOD 256;
        nOverruns := nOverruns + 1;
    END_IF
END_IF

// 4) Update history for the next cycle
bPrev     := bSignal;
nUtcPrev  := nUtcNow;
nMonoPrev := nMonoNow;
```

Why this design works:

- Both clocks are sampled once per task, so every record in that cycle shares a consistent timestamp.
- The sequence number gives a reliable ordering inside one controller even when timestamps collide or the clock steps.
- The monotonic counter lets a downstream system reconstruct relative timing even if the wall clock stepped.
- The clock-quality code travels with the record, so analysis can discard or flag records from unsynchronized periods.
- The 64-bit integer representation avoids dependence on a particular `DT` or `LDT` implementation.

**Siemens SCL: reading UTC and local time**

```pascal
// Verify instruction names and parameters for the CPU family and firmware in use
#retUtc := RD_SYS_T(OUT => #tUtc);     // DTL, system time (UTC on S7-1500)
#retLoc := RD_LOC_T(OUT => #tLocal);   // DTL, local time per configured time zone and DST

IF #retUtc = 0 THEN
    IF #tUtc < #tLastUtc THEN
        #bTimeWentBackward := TRUE;    // DTL values can be compared directly
    END_IF;
    #tLastUtc := #tUtc;
    // Store #tUtc (DTL, ns resolution) in the log record; use #tLocal only for display
END_IF;
```

#### I/O-Level Timestamping and Sequence of Events (SOE)

Timestamped input modules capture the *edge time* on their own synchronized clock and deliver (timestamp, state) pairs to the controller. The PLC scan cycle then no longer limits event resolution. Typical devices include SOE input modules and EtherCAT timestamp terminals.

**Example**

Three real events occur within one 20 ms scan window. The scan-based logger records the time at which it processed them, so they appear simultaneous. An I/O-level SOE module preserves their true order.

| Event | True Time (UTC, 2026-11-17) | Logged by 20 ms Scan | Logged by SOE Input Module |
| --- | --- | --- | --- |
| Protection trip command asserted | 10:00:00.0012 | 10:00:00.020 | 10:00:00.0012 |
| Breaker auxiliary contact opens | 10:00:00.0049 | 10:00:00.020 | 10:00:00.0049 |
| Pump motor feedback drops | 10:00:00.0183 | 10:00:00.020 | 10:00:00.0183 |

**Output**

With scan-based stamping, all three rows share one timestamp and appear in arbitrary order (often alphabetical by tag name). The causal chain "command → breaker → motor" is lost. With SOE stamping, the order and the inter-event intervals (3.7 ms and 13.4 ms) are preserved. The figures are illustrative.

Requirements for meaningful SOE data:

- The module clock must be synchronized (CIP Sync, DC, PTP, IRIG-B) to an accuracy at least as good as the required event resolution.
- Modules in different chassis or controllers must share the same time reference. Otherwise the cross-module order is unreliable.
- Input filter settings add fixed latency, which should be compensated or documented.
- Event buffers need sufficient depth for event bursts, with an overflow indication.

---

### Time Zones, Daylight Saving, Leap Seconds, and Rollovers

#### Daylight Saving Ambiguity

When clocks "fall back," one local hour occurs twice. In America/Chicago on 2026-11-01, local time 01:30 occurs both in CDT (UTC−5) and in CST (UTC−6):

| Local Time | UTC Offset | Equivalent UTC |
| --- | --- | --- |
| 01:30 (first occurrence) | −05:00 | 06:30 |
| 01:30 (second occurrence) | −06:00 | 07:30 |

A log that stores only local time cannot distinguish them. Daily and shift reports that group by local time also see 23 or 25 hours on transition days. Avoid the problem:

- Store UTC (or local time **with** its UTC offset).
- Do shift and day bucketing with a time-zone-aware database function, not with fixed offsets.
- Keep the time-zone database current. Governments change DST rules, and controllers with embedded rule tables may need firmware or configuration updates [behavior varies by platform].

#### Leap Seconds

UTC occasionally inserts a leap second, producing a 23:59:60 second. Systems handle it differently: stepping, repeating a second, or "smearing" the adjustment over hours. The last leap second was on 31 December 2016, and international bodies have agreed to stop leap-second insertion by or before 2035. Consequences for PLC data:

- A 1 s discontinuity can appear between devices using different handling policies.
- PTP and GPS are continuous time scales, so conversions to UTC depend on the transmitted offset.
- Do not assume every minute has 60 seconds in custom date arithmetic.

#### Rollovers

- 32-bit signed Unix seconds wrap on 2038-01-19 03:14:07 UTC.
- NTP era 0 ends on 2036-02-07 06:28:16 UTC (clients typically resolve the era from a known-good date).
- GPS 10-bit week counters roll over every 1024 weeks. Legacy receivers have shown wrong dates after rollovers.
- Controllers whose RTC resets to a fixed default date after battery failure produce valid-looking but wrong timestamps. Add a plausibility check such as "year ≥ commissioning year."

---

### Time Handling in SCADA, Historians, and IIoT

#### Timestamps Across Interfaces

- **OPC UA** values carry a `SourceTimestamp` (assigned at the data source) and a `ServerTimestamp` (assigned by the OPC UA server). Preserve the source timestamp end-to-end, and treat the server timestamp as a diagnostic.
- **MQTT / Sparkplug B** metrics carry a 64-bit millisecond Unix timestamp. Ensure the publisher populates it from a synchronized clock, not the broker's receive time.
- **Historian tag stores** commonly record UTC internally and convert on display. Some tag-historian databases use millisecond epoch integers [product-dependent].
- **Store-and-forward** buffering means data can arrive minutes or hours late. The historian must accept out-of-order and back-filled records using the *source* time, and not reject them as stale.

#### Recommended Record Schema

```sql
CREATE TABLE plc_event_log (
    id             BIGSERIAL PRIMARY KEY,
    source_ts      TIMESTAMPTZ      NOT NULL,                -- UTC time at the source
    ingest_ts      TIMESTAMPTZ      NOT NULL DEFAULT now(),  -- UTC time of arrival
    plc_id         TEXT             NOT NULL,
    tag            TEXT             NOT NULL,
    value_num      DOUBLE PRECISION,
    quality        SMALLINT         NOT NULL,                -- data quality
    clock_quality  SMALLINT         NOT NULL,                -- 0..3 per E_ClockQuality
    seq            BIGINT           NOT NULL                 -- per-PLC sequence number
);

CREATE INDEX ON plc_event_log (plc_id, source_ts);
```

PostgreSQL `TIMESTAMPTZ` stores microsecond resolution, so nanosecond source timestamps are truncated. Keep a separate integer ns column if sub-microsecond ordering matters.

Queries for monitoring clock health and building shift reports:

```sql
-- Records stamped in the future relative to arrival (clock ahead or step forward)
SELECT plc_id, tag, source_ts, ingest_ts
FROM plc_event_log
WHERE source_ts > ingest_ts + interval '1 second';

-- Typical end-to-end latency per controller
SELECT plc_id,
       percentile_cont(0.5)  WITHIN GROUP (ORDER BY ingest_ts - source_ts) AS p50_latency,
       percentile_cont(0.99) WITHIN GROUP (ORDER BY ingest_ts - source_ts) AS p99_latency
FROM plc_event_log
GROUP BY plc_id;

-- Hourly buckets in plant local time (handles DST correctly)
SELECT date_trunc('hour', source_ts AT TIME ZONE 'America/Chicago') AS local_hour,
       count(*) AS events
FROM plc_event_log
GROUP BY 1
ORDER BY 1;

-- Sequence gaps per controller (lost or dropped records)
SELECT plc_id, seq, lead_seq
FROM (
    SELECT plc_id, seq, lead(seq) OVER (PARTITION BY plc_id ORDER BY seq) AS lead_seq
    FROM plc_event_log
) s
WHERE lead_seq IS NOT NULL AND lead_seq <> seq + 1;
```

Related historian behaviors to design for:

- **Compression and deadband** discard unchanged samples, so absence of a record is not absence of a measurement. Record the compression policy with the dataset.
- **Interpolation** between points assumes the timestamps are correct. A large clock error distorts calculated rates and integrals.
- **Future-dated data** is rejected or flagged by some historians. A clock that steps forward may therefore cause data loss [product-dependent].

---

### Compliance and Audit Requirements

- **21 CFR Part 11 (US FDA)** §11.10(e) calls for secure, computer-generated, time-stamped audit trails that independently record the date and time of operator entries and actions.
- **EU GMP Annex 11** requires audit trails for GMP-relevant changes and deletions.
- **ALCOA+ data-integrity principles** call for data that is Attributable, Legible, Contemporaneous, Original, and Accurate, plus Complete, Consistent, Enduring, and Available. "Contemporaneous" depends directly on trustworthy, synchronized clocks.
- **IEC 62443-3-3 SR 2.11** requires timestamps for audit records, with enhancements covering time synchronization and protection of the time source's integrity.
- Power and utility standards such as IEC 61850 and IEEE C37.118 define microsecond-class synchronization needs for event and phasor data.
- Food-safety and environmental records, such as HACCP temperature logs and emissions monitoring, may require demonstrable time accuracy. Check the applicable regulation or permit.

Practical consequences: document the time source and its traceability, record synchronization checks, and keep evidence of offset monitoring. Treat clock changes (manual sets, time steps) as audited events.

---

### Security of Time Services

Time is a trust anchor. Falsifying it can hide actions in audit logs, break certificate validation, or desynchronize control.

| Threat | Description | Mitigation |
| --- | --- | --- |
| NTP spoofing / man-in-the-middle | Forged responses or delayed packets shift client clocks | Authenticated NTP (symmetric keys, or Network Time Security, RFC 8915), private servers, network segmentation |
| Unrestricted NTP servers | Reflection/amplification abuse, unauthorized clients | Access control lists (`restrict` / `allow`), disable legacy monitoring commands, firewall rules |
| Rogue PTP grandmaster | A device announces better clock attributes and wins BMCA | Set `priority1/2` deliberately, configure slave-only ports on end devices, restrict PTP forwarding, monitor grandmaster identity changes |
| GNSS jamming or spoofing | Loss of reference or false time/position | Multi-constellation receivers, anti-spoofing/jamming features, holdover oscillator (OCXO or rubidium), cross-check against a second source |
| Public-internet time dependence | OT devices reaching external servers | Plant-internal time hierarchy, no direct internet access from controllers |
| Unauthorized clock writes | Operators or software set PLC time arbitrarily | Role-based access, audit logging of time-change events, write protection where supported |

IEEE 1588-2019 includes an experimental security mechanism [verify support in the specific devices]. In many plants the more practical control is network segmentation plus monitoring.

---

### Required Accuracy by Application

| Application | Typical Time Accuracy Target |
| --- | --- |
| Shift, daily, and production reports | ~1 s |
| Process trending, batch records | 100 ms to 1 s |
| Alarm and event correlation across controllers | ~10 to 100 ms [Inference, depends on process dynamics] |
| Electrical sequence-of-events recording | ~1 ms |
| Coordinated motion, multi-axis synchronization | ≤ 1 µs, often ≪ 1 µs |
| Synchrophasor measurement (IEEE C37.118) | ~1 µs |

These are commonly cited ranges. The governing value is the one in the project specification or applicable standard.

**Example: synchrophasor timing**

A time error $\Delta t$ in a system at frequency $f$ shows up as a phase error:

$$\phi = 360 \cdot f \cdot \Delta t$$

At 60 Hz and $\Delta t = 1\ \mu s$:

$$\phi = 360 \times 60 \times 10^{-6} = 0.0216^{\circ}$$

The total vector error (TVE) contribution is approximately:

$$TVE \approx 2\pi f \Delta t = 2\pi \times 60 \times 10^{-6} \approx 3.8 \times 10^{-4}$$

A TVE budget of 1% therefore corresponds to a time error of about:

$$\Delta t = \frac{0.01}{2\pi \times 60} \approx 26.5\ \mu s$$

This is why synchrophasor and power-system applications specify microsecond-class synchronization and use PTP power profiles or IRIG-B/GNSS receivers.

---

### Commissioning, Verification, and Monitoring

#### Verification Methods

1. **Common-signal test.** Wire one physical signal in parallel to timestamp inputs on two controllers or modules. Compare the recorded times of the same edge. The difference is the combined skew, including input filter differences.
2. **Reference pulse test.** Apply a 1 PPS signal from the grandmaster to a timestamp input. The recorded fractional second shows the offset directly.
3. **Server-side checks.** Query offset, jitter, and stratum on the time servers and servers' clients.
4. **Packet captures.** Confirm that NTP (`ntp` filter) or PTP (`ptp` filter) traffic flows and that messages arrive at the expected rate.
5. **Failure tests.** Remove the GNSS antenna, power-cycle a server, or disconnect a client. Confirm that holdover, alarms, and re-acquisition behave as designed.

#### Example Server Configuration (chrony, GPS with PPS)

```ini
# /etc/chrony/chrony.conf (example; adjust devices and networks for the installation)
refclock SHM 0 refid NMEA offset 0.0 precision 1e-1 delay 0.2
refclock PPS /dev/pps0 refid PPS lock NMEA

# Allow only the plant control network to query this server
allow 10.10.0.0/16

# Step the clock only during the first few updates after startup
makestep 1.0 3

# Keep the hardware RTC synchronized
rtcsync

# Serve time at a high stratum if all references are lost (holdover policy)
local stratum 8
```

#### Example Windows Client Configuration

```bash
w32tm /config /manualpeerlist:"10.10.0.5,0x8 10.10.0.6,0x8" /syncfromflags:manual /reliable:yes /update
w32tm /query /status
w32tm /stripchart /computer:10.10.0.5 /samples:5 /dataonly
```

#### Example Verification Output

Illustrative `chronyc tracking` output on a healthy GPS/PPS-disciplined server:

```plaintext
Reference ID    : 50505300 (PPS)
Stratum         : 1
Ref time (UTC)  : Tue Nov 17 08:15:32 2026
System time     : 0.000000312 seconds fast of NTP time
Last offset     : +0.000000145 seconds
RMS offset      : 0.000000420 seconds
Frequency       : 11.532 ppm slow
Skew            : 0.045 ppm
Root delay      : 0.000000001 seconds
Root dispersion : 0.000012 seconds
Update interval : 16.0 seconds
Leap status     : Normal
```

Illustrative `ntpq -pn` output seen from a client:

```plaintext
     remote           refid      st t when poll reach   delay   offset  jitter
==============================================================================
*10.10.0.5       .GPS.            1 u   23   64  377    0.412   -0.021   0.015
+10.10.0.6       .GPS.            1 u   41   64  377    0.398    0.034   0.020
```

The `*` marks the selected source and `+` marks a good candidate. `reach` of 377 (octal) means the last eight polls succeeded. Offsets are in milliseconds. Actual values and formats vary by software version.

#### Ongoing Monitoring

- Alarm when `Clk_Synced` is false, when `Clk_LastSyncAgeSec` exceeds the expected interval, or when measured offset exceeds the limit.
- Trend the offset of every controller and server as a process variable.
- Count time-step events and investigate unexplained ones.
- Compare source timestamps to ingestion timestamps in the historian to catch clocks running ahead (negative latency).
- Include time infrastructure (GNSS antenna, grandmaster, switches) in preventive maintenance and spares planning.

---

### Troubleshooting and Common Pitfalls

| Symptom | Likely Cause | Check / Fix |
| --- | --- | --- |
| Events from two PLCs appear in the wrong order | Unsynchronized or differently-synchronized clocks, or scan quantization | Compare offsets to UTC, use I/O-level timestamps for fine ordering |
| Duplicate or out-of-order records after a sync | Backward time step | Use slewing where possible, add sequence numbers, log step events |
| Missing or doubled hour in reports | Local-time storage across DST | Store UTC, bucket with time-zone-aware functions |
| Dates like 1970, 1990, or 2000 in logs | RTC reset after battery or power failure | Replace battery, add a plausibility check, alarm on invalid year |
| Timestamps correct but 1 s or more off after conversions | Leap-second or TAI/UTC/GPS offset mishandling | Read the offset from the source, do not hard-code |
| Timestamps off by decades or 369 years | Epoch mismatch (1601 vs 1970 vs 2000) | Convert explicitly with the epoch constants |
| Timestamps clustered at poll boundaries | Stamp applied by SCADA/driver at poll time | Use source or I/O timestamps and pass `SourceTimestamp` through |
| Sub-millisecond digits look random | Resolution exceeds accuracy | Round to the real uncertainty, record clock quality |
| Clients never synchronize | Firewall blocks UDP 123, wrong VLAN, wrong server address | Packet capture, test with a client-side query tool |
| Large offset with asymmetric paths | Routing or link asymmetry | Prefer PTP with transparent/boundary clocks, shorten the path |
| Virtual machine clocks drift or jump | Hypervisor time sync fighting NTP | Choose a single time authority for the VM and disable the conflicting one |
| PTP accuracy poor despite configuration | Non-PTP-aware switch in the path, software timestamping | Verify hardware timestamping end to end |
| Calendar logic fires twice or not at all | Time step across a scheduled moment | Add edge latching and "already ran today" guards |

---

### Best Practices Checklist

- Define the plant time policy: UTC internally, one authoritative source, documented hierarchy.
- Determine the required accuracy per application before choosing the protocol.
- Stamp as close to the source as possible, and preserve the source timestamp through every interface.
- Record ingestion time separately from event time.
- Attach a sequence number and a clock-quality indicator to log records.
- Use two or more independent, plant-internal time sources, with holdover where the reference may be lost.
- Prefer slewing over stepping where the platform allows it, and log every step.
- Expose synchronization health as tags, trend them, and alarm on degradation.
- Validate the whole chain with an independent measurement during commissioning and after changes.
- Secure the time infrastructure (segmentation, authentication, restricted access) and audit time changes.
- Keep time-zone rule tables and firmware current, and document how DST and leap seconds are handled.
- Treat behavior described here as typical. Confirm details against the documentation of the specific PLC, module, and server software in use, since implementations vary.

**Conclusion**

Time stamping and clock synchronization form the foundation under every sequence, report, alarm analysis, and audit trail built on PLC data. A trustworthy design combines three things: a traceable and monitored time source, a protocol matched to the accuracy requirement (SNTP/NTP, PTP, fieldbus clocks, or IRIG-B/PPS), and timestamps applied as close to the source as the hardware allows and preserved all the way to the historian. Handling UTC, epochs, DST, and clock steps explicitly, and verifying the result with measurement, keeps data defensible for both engineering analysis and regulatory review.

**Related Topics**

- IEEE 1588 PTP profiles and transparent-clock design for industrial networks
- Time-Sensitive Networking (IEEE 802.1AS, 802.1Qbv) for deterministic control traffic
- Sequence-of-Events (SOE) recording and event-driven logging architectures
- OPC UA `SourceTimestamp`/`ServerTimestamp` semantics and OPC UA Historical Access
- Store-and-forward buffering and late-data handling in historians
- Data compression, deadband, and interpolation effects on time-series fidelity
- Audit trails, ALCOA+ data integrity, and 21 CFR Part 11 electronic records
- IEC 62443 security requirements for time services and network time authentication (NTS)
- GNSS resilience: holdover oscillators, multi-constellation timing, anti-spoofing
- Time-zone and DST-aware shift reporting and calendar-based control logic