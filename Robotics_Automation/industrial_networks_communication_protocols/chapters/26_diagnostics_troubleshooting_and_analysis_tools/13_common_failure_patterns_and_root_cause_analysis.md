## Common Failure Patterns and Root Cause Analysis


### Overview

Industrial network failures rarely announce their cause. A controller reports "station failure," an HMI shows stale values, or a drive faults on a lost fieldbus connection. Each of these is a *symptom* of one of a limited set of recurring mechanisms. Effective troubleshooting needs two skills:

1. **Pattern recognition:** knowing the signatures of the failure patterns behind most real incidents, such as duplex mismatches, loops, multicast misconfiguration, cabling and EMC faults, duplicate addresses, timeouts, and data-format errors.
2. **Root cause analysis (RCA):** a disciplined method for moving from symptom to proximate trigger to the underlying correctable cause, then proving the fix worked and preventing recurrence.

This reference covers:

- Terminology and quantitative models for reasoning about failures.
- A layered failure domain model and symptom signatures (time, scope, load).
- A catalog of failure patterns from the physical layer to process and human factors.
- Interpretation of switch and device counters.
- RCA methods (5 Whys, Ishikawa, fault tree, change analysis, bisection, FMEA) with templates.
- Worked RCA examples, analysis scripts, verification, and prevention.

Defaults, timers, commands, and register values vary by vendor, product, and firmware. Treat numeric defaults as typical values to verify, not guarantees.

### Foundational Concepts

#### Fault, Error, and Failure

| Term | Meaning |
| --- | --- |
| Fault | A defect or abnormal condition in a component (a damaged cable, a wrong parameter, a firmware bug) |
| Error | An incorrect internal state caused by an activated fault (corrupted frame, wrong register value) |
| Failure | Service deviating from its specification (connection lost, value wrong at the consumer) |
| Proximate cause | The immediate technical trigger of the failure |
| Root cause | The underlying cause which, if corrected, prevents recurrence. It is often a process or design condition |
| Contributing factor | A condition that made the failure more likely, more severe, or harder to detect |
| Latent condition | A dormant weakness (for example, one half of a redundant pair already dead) that only matters when another fault arrives |
| Common-cause failure | A single cause that defeats multiple "independent" components (shared power, conduit, firmware bug) |

A fault becomes a failure only when it is *activated* and not tolerated. A frame corrupted on the wire is an error; it becomes a failure when enough consecutive frames are lost to expire a connection watchdog.

#### Failure Behavior Classes

- **Hard failure:** permanent and reproducible (cut cable, dead power supply). Easiest to diagnose.
- **Intermittent (soft) failure:** appears and disappears (loose connector, marginal EMC, race condition). Needs time-correlated evidence.
- **Degraded operation:** works, but with reduced margin (rising error rate, slow responses, link downshifted to a lower speed).
- **Latent failure:** no visible symptom until a second fault occurs (silent loss of one path in a redundant network).
- **Systematic failure:** reproducible under defined conditions because of a design, configuration, or software flaw.
- **Random failure:** hardware faults from wear, stress, or chance, usually described statistically.

#### Protocol Terms Used Below

| Term | Refresher |
| --- | --- |
| FCS / CRC error | The Ethernet Frame Check Sequence did not match, so the receiver discarded a corrupted frame |
| Watchdog / data hold time | The interval without a valid cyclic frame after which a consumer declares the connection failed |
| RPI | Requested Packet Interval, the cyclic update period of an EtherNet/IP implicit (I/O) connection |
| PROFINET AR | Application Relationship, the logical connection between a PROFINET controller and device |
| DCP / LLDP | PROFINET Discovery and Configuration Protocol (Layer 2 name and IP assignment) and the Link Layer Discovery Protocol (neighbor announcements) |
| WKC | EtherCAT working counter, incremented by each slave that processes a datagram, compared by the master with the expected value |
| STP / RSTP | Spanning Tree Protocol and Rapid STP, which block redundant Layer 2 paths to prevent loops |
| MRP | Media Redundancy Protocol, a ring redundancy protocol with one ring manager |
| IGMP snooping / querier | A switch feature that limits multicast to subscribed ports, and the device that periodically polls for group members |
| PRP / HSR | Parallel Redundancy Protocol and High-availability Seamless Redundancy, zero-recovery-time redundancy over two paths |
| DOM | Digital optical monitoring, which reports SFP transmit and receive power, temperature, and voltage |

### Quantitative Foundations

Quantitative models turn "it feels intermittent" into predictions that can be compared with logs.

#### Availability and Redundancy

$$A = \frac{MTBF}{MTBF + MTTR}$$

For components in series, all must work. For independent parallel paths, only one must work:

$$A_{series} = \prod_{i=1}^{n} A_i \qquad A_{parallel} = 1 - \prod_{i=1}^{n}(1 - A_i)$$

Annual downtime is $D = (1 - A) \times 8760\ \text{h}$.

**Example**

- Ten switches in a line, each with $A = 0.9999$: $A_{series} = 0.9999^{10} \approx 0.9990$, or about 8.8 hours of downtime per year.
- Two independent paths, each with $A = 0.999$: $A_{parallel} = 1 - 0.001^2 = 0.999999$, about 32 seconds per year.
- Real redundancy is limited by common-cause failures. With a common-cause fraction $\beta$ and single-path unavailability $U$, a simplified model gives

$$U_{pair} \approx U^2 + \beta U$$

With $U = 0.001$ and $\beta = 0.05$, $U_{pair} \approx 5.1 \times 10^{-5}$ ($A \approx 0.99995$, about 27 minutes per year). Shared power, shared conduit, and shared firmware dominate, not the independent term. This is a simplified model for reasoning, not a certified safety calculation.

#### Bit Errors to Frame Loss

For a frame of $N$ bits and an independent bit error rate $BER$:

$$FER = 1 - (1 - BER)^{N}$$

A 1500-byte payload frame is about 12,000 bits. At $BER = 10^{-6}$, $FER \approx 1.19\%$. At $BER = 10^{-12}$, $FER \approx 1.2 \times 10^{-8}$. A modestly degraded link therefore loses a visible fraction of frames, while a healthy link essentially loses none.

#### Cyclic Connection Trip Rate

A cyclic connection fails when $k$ consecutive frames are lost, where $k$ is the number of update periods in the watchdog (for PROFINET the data hold factor; for EtherNet/IP the timeout multiplier). If each frame is lost independently with probability $p$ and frames are sent at $f_{cyc}$ per second, the mean time between trips is approximately

$$MTBT \approx \frac{1}{f_{cyc} \cdot p^{k}}$$

**Example**

- $p = 0.01$ (1 % loss from a bad cable), $k = 3$, $f_{cyc} = 1000\ \text{s}^{-1}$: $MTBT \approx 1/(1000 \times 10^{-6}) = 1000\ \text{s}$, so a dropout about every 17 minutes.
- $p = 0.001$ with the same settings: $MTBT \approx 10^6\ \text{s}$, about 11.6 days.

A tenfold change in loss rate changes the dropout interval by a factor of 1000. This is why "it was fine for weeks, then started failing every few minutes" often marks a degrading cable or connector. Real losses are bursty (EMC events, link flaps), so the independence assumption is optimistic and actual trips are more frequent than predicted.

#### Queuing Delay Behind Large Frames

A cyclic frame that arrives behind $n$ full-size frames at an egress port waits

$$t_q = \frac{n \cdot S_{wire} \cdot 8}{R}$$

where $S_{wire}$ includes preamble and interframe gap (1538 bytes for a maximum-size untagged frame) and $R$ is the line rate.

**Example**

At $R = 100\ \text{Mbit/s}$ one full frame takes $1538 \times 8 / 10^8 = 123\ \mu s$. With $n = 19$ frames ahead (for example 20 synchronized senders sending to one uplink), $t_q \approx 2.3\ \text{ms}$, which exceeds a 1 ms update period. At 1 Gbit/s the same queue takes about 0.23 ms. Bulk traffic (backups, file transfers, video) without QoS or frame preemption can break cyclic traffic this way.

#### Modbus RTU Character and Frame Timing

A serial character with start bit, 8 data bits, parity, and stop bit is 11 bits:

$$t_{char} = \frac{11}{baud}, \qquad t_{3.5} = 3.5\, t_{char}$$

At 9600 baud, $t_{char} = 1.146\ \text{ms}$ and the inter-frame silence $t_{3.5} = 4.01\ \text{ms}$. For baud rates above 19200, the Modbus serial specification fixes the silence at 1.75 ms. Wrong baud, parity, or stop-bit settings, and gateways that ignore these gaps, produce CRC errors and framing errors.

#### Rule of Three for Verifying a Fix

If a failure occurred on average every $MTBF_0$, then observing no failure for time $T$ gives confidence $C$ that the true MTBF is at least $MTBF_0$ when

$$T \ge -\ln(1 - C)\cdot MTBF_0$$

For $C = 95\%$, $T \approx 3 \times MTBF_0$. A fault that previously occurred weekly needs about three failure-free weeks to show improvement with 95 % confidence (assuming a Poisson-like failure process).

#### Fault Tree Probabilities

For independent basic events with probabilities $p_i$:

$$P_{AND} = \prod_i p_i \qquad P_{OR} = 1 - \prod_i (1 - p_i)$$

For example, a cable (2 %), a switch (1 %), and a power supply (0.5 %) each independently able to drop a connection in a year give $P_{OR} = 1 - 0.98 \times 0.99 \times 0.995 \approx 3.5\%$.

### Failure Domain Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 770 424" width="770" height="424" font-family="sans-serif" font-size="12" fill="currentColor">
<text x="385" y="22" text-anchor="middle" font-weight="bold" font-size="14">Failure Domain Layers and Typical Patterns (svg_diagram)</text>
<rect x="20" y="40" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="60" font-weight="bold">1. Physical and electrical</text>
<text x="34" y="77">Damaged cable, dirty fiber, EMI, shield and ground faults, supply sag</text>
<rect x="20" y="92" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="112" font-weight="bold">2. Link layer (Layer 2)</text>
<text x="34" y="129">Duplex mismatch, loops, broadcast storms, MAC flapping, VLAN and trunk errors</text>
<rect x="20" y="144" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="164" font-weight="bold">3. Network layer (Layer 3)</text>
<text x="34" y="181">Duplicate IP, wrong gateway or route, MTU black hole, multicast not forwarded</text>
<rect x="20" y="196" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="216" font-weight="bold">4. Transport layer</text>
<text x="34" y="233">Retransmissions, zero window, connection exhaustion, idle-timeout resets</text>
<rect x="20" y="248" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="268" font-weight="bold">5. Industrial protocol</text>
<text x="34" y="285">Keying or name mismatch, RPI and watchdog limits, WKC loss, exception codes</text>
<rect x="20" y="300" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="320" font-weight="bold">6. Application and data</text>
<text x="34" y="337">Word order, scaling, stale data, certificate and time errors, program logic</text>
<rect x="20" y="352" width="680" height="46" rx="6" fill="none" stroke="currentColor" stroke-width="2" />
<text x="34" y="372" font-weight="bold">7. Process and human factors</text>
<text x="34" y="389">Configuration drift, untested changes, replacement-device errors, no baseline</text>
<line x1="735" y1="388" x2="735" y2="52" stroke="currentColor" stroke-width="2" marker-end="url(#fdarrow)" />
<text x="757" y="220" text-anchor="middle" transform="rotate(90 757 220)">symptoms usually appear here</text>
</svg>

Symptoms usually appear in the upper layers, while many causes sit in the lower layers. Start diagnosis near the symptom and move downward when the upper layers prove healthy. Always ask what *changed* at the process layer.

### Symptom Signatures

Time, scope, and load behavior narrow the hypothesis space quickly, often before any tool is attached.

#### Time Signatures

| Observed pattern | Likely mechanism (verify defaults for the product) |
| --- | --- |
| Fixed period of about 260 s | IGMPv2 group membership timeout with no querier (2 x 125 s query interval + 10 s response interval) |
| Fixed period of about 300 s | Common default MAC address aging time, with asymmetric flows causing flooding or loss |
| Outages of 30 to 50 s after a topology event | Legacy STP reconvergence (listening plus learning, up to max age plus forward delays) |
| Half of the lease time, or loss at lease end | DHCP renewal (T1 = 50 %, T2 = 87.5 % of lease) failing because the server is unreachable |
| About one hour, or other round-number periods | Firewall or NAT idle timeouts, scheduled jobs, token or certificate renewal |
| About 2 h 11 min after idle | TCP keepalive on common OS defaults (7200 s idle plus 9 probes at 75 s) |
| Same time every day | Scheduled backup, scan, patch, shift start, or temperature cycle |
| Aligned with machine events (drive start, welding, crane) | EMI coupling, supply sag, ground potential shifts |
| Frequency increasing over weeks | Degrading connector, cable, or optics; memory leak; capacity growth |
| Failure after about 24.9 or 49.7 days of uptime | 31-bit or 32-bit millisecond counter overflow (2^31 ms = 24.9 days, 2^32 ms = 49.7 days) [Inference: classic firmware bug class, confirm with vendor] |
| Random with mean interval consistent with a loss model | Independent frame loss (see trip rate model) |

#### Scope Signatures

| Scope | Likely domain |
| --- | --- |
| One device, always | Device configuration, power, port, cable, name or address |
| One device, intermittent | Connector or cable fault, firmware, duplex mismatch, power |
| All devices on one switch | Switch fault, uplink, power feed, local loop, VLAN |
| All devices in one VLAN or subnet | Gateway, DHCP, IGMP querier, VLAN configuration, storm |
| All devices network-wide | STP root change, loop, DNS or DHCP outage, time service failure, broadcast storm |
| One protocol only | ACL or firewall rule, QoS class, multicast configuration, protocol settings |
| One direction only | Asymmetric routing, duplex mismatch, unidirectional fiber, one-way ACL |
| Small packets work, large packets fail | MTU mismatch or blocked ICMP path MTU discovery |
| Works at idle, fails under load | Duplex mismatch, congestion, buffer exhaustion, load-correlated EMC |
| Fine after power cycle, fails later | Resource leak, thermal drift, table overflow, counter wrap |

**Key Points**

- Record *when* and *how often*. Periodicity usually points to a timer; randomness points to a loss process.
- Record *who is affected*. The smallest common scope is the best place to start looking.
- Record *what changed* since the last known-good state, including people, firmware, configuration, load, and environment.

### Failure Pattern Catalog

The tables list each pattern with its typical signature, common root causes, and the discriminating check with remedy.

#### Physical and Electrical

| Pattern | Typical signature | Common root causes | Discriminating check and remedy |
| --- | --- | --- | --- |
| Damaged or aging copper | FCS errors, link flaps, speed downshift (for example 1 Gbit/s to 100 Mbit/s), loss during machine motion | Broken pair, flex fatigue, crushed cable, bad crimp, non-flex cable in a drag chain | Counter deltas; cable certifier or TDR; wiggle test while watching counters; replace with flex-rated cable and strain relief |
| EMC and grounding | Error bursts correlated with drives, relays, or welders; CRC bursts; random dropouts | Network cable beside power cable, wrong shield termination, poor equipotential bonding, VFD noise | Correlate error timestamps with machine events; reroute and separate cables; fix shield and bonding per the installation guideline of the protocol |
| Fiber and optics | Rx power low or drifting, CRC errors, link flaps | Dirty or damaged connector, tight bend, aged SFP, multimode and single-mode mixed, receiver overload on short single-mode links | DOM trend; inspect and clean connectors; optical power meter; verify link budget |
| Unidirectional link | One end shows up, the other down; sometimes an STP loop | One broken fiber strand, faulty transceiver | Check both ends; enable unidirectional link detection or loop guard where available |
| Power supply sag or noise | Several devices reboot together; "power-up" entries in device logs | Overloaded 24 V supply, loose terminal, brownout, motor inrush, exceeded PoE budget | Log supply voltage at the device with a scope or logger; check terminals; separate or buffer supplies |
| Environmental stress | Failures track temperature, humidity, or vibration | Overheated cabinet, clogged filter, condensation, corrosion | Device temperature diagnostics; thermal imaging; cabinet cooling and sealing |
| Wrong cable pair count | Gigabit link negotiates 100 Mbit/s or fails | Two-pair M12 cable on a gigabit port, or one damaged pair on a four-pair cable | Check negotiated speed against expectation; test all pairs |

#### Link Layer

| Pattern | Typical signature | Common root causes | Discriminating check and remedy |
| --- | --- | --- | --- |
| Duplex or speed mismatch | Works at light load, degrades under load; CRC and collision counters | One side hard-set, other side auto-negotiating | Compare negotiated state at both ends; use auto on both or identical fixed settings (see deep dive) |
| Layer 2 loop and broadcast storm | Whole network stalls; link LEDs flash constantly; high CPU on all devices | Looped patch cable, unmanaged switch loop, STP disabled or blocked BPDUs | Port counters show huge broadcast rates; MAC flapping in logs; remove the loop; enable loop protection and storm control |
| MAC flapping and table churn | Intermittent unicast flooding, random loss | Duplicate MAC, loop, device moved, STP topology changes | Switch log for MAC move events; identify the two ports involved |
| Spanning tree root change | Brief outage, flooding after TCNs, new root bridge | New switch with lower bridge priority (default priority 32768) | Check root bridge identity and TCN counters; set explicit priorities; enable root guard |
| VLAN or trunk misconfiguration | Device unreachable from some segments; PROFINET or tagged traffic dropped | Wrong access VLAN, VLAN missing from trunk allowed list, native VLAN mismatch | Compare VLAN membership at both ends of each trunk; verify tagging expectations |
| Port security lockout | Port goes into error-disabled state after a device swap | Sticky MAC or MAC limit violated by the replacement device | Check port state and violation log; follow a documented replacement procedure |
| MTU mismatch | Giant or oversize counters; large frames dropped | Tagged frames (1522 bytes) on ports without VLAN tag support, jumbo frame mismatch | Counter check; test with do-not-fragment pings at different sizes |
| Storm control too strict | Legitimate multicast or broadcast dropped; cyclic traffic gaps | Threshold set as a percentage of line rate below real multicast load | Compare storm control drop counters with normal traffic levels |
| No QoS, microbursts | Output drops, cyclic jitter under load | Cyclic and bulk traffic share one queue; many senders to one port | Output drop counters; classify cyclic traffic by priority; segment bulk traffic |

#### Network and Transport Layers

| Pattern | Typical signature | Common root causes | Discriminating check and remedy |
| --- | --- | --- | --- |
| Duplicate IP address | Intermittent loss of one or both devices; ARP flaps | Manual assignment overlap, DHCP pool overlap, cloned device image | Capture ARP; check ARP table MAC changes; use address conflict detection and a managed IP plan |
| Wrong mask, gateway, or return route | Local works, remote does not; one-way connectivity | PLC without default gateway, asymmetric route, wrong subnet | Trace routes in both directions; check routing tables |
| Multicast not delivered | I/O connections fail across segments or after minutes | Snooping with no querier, TTL of 1 across a router, no multicast routing | See multicast deep dive |
| MTU black hole | Small requests succeed, large responses hang | Blocked ICMP "fragmentation needed", tunnel overhead | Do-not-fragment ping at 1472 bytes; allow ICMP type 3 code 4 or fix MTU |
| TCP trouble | Latency spikes, resets, stalls | Retransmissions from loss, zero window from a slow consumer, Nagle and delayed ACK interaction (tens to hundreds of ms), half-open connections | Capture and inspect TCP analysis flags; disable Nagle on latency-sensitive clients; enable keepalive |
| Connection exhaustion | New client rejected, existing sessions dropped | Device limit on concurrent TCP or CIP connections reached (HMI, SCADA, historian, engineering tool) | Count sessions at the device; consolidate clients or use a gateway; CIP status 0x0113 means out of connections |
| Firewall and NAT effects | Long-idle sessions reset; protocol blocked or mangled | Idle session timeout (minutes to hours), ports not opened, deep inspection of unknown protocols, NAT rewriting embedded addresses | Compare timeout to the idle period; review rule hit counters; use keepalives shorter than the timeout |
| DHCP and DNS failures | Devices lose addresses or cannot resolve names after a time | Lease expiry with server down, rogue DHCP server, stale DNS cache | Check lease times and server logs; use reservations or static addresses for critical devices |
| Stale ARP cache | A swapped device is unreachable until a timer expires | MAC address change not learned by neighbors or gateway | Clear ARP entries; send gratuitous ARP; check cache timers |

#### Industrial Protocol Patterns

**PROFINET**

| Pattern | Signature | Root causes and checks |
| --- | --- | --- |
| Station name mismatch | Device not found; AR not established | Name stored in device differs from engineered name, or violates naming rules; confirm with DCP identify and reassign |
| Device replaced, not provisioned | New device unreachable by controller | Name and IP not assigned; tolerate or automate through neighborhood-based name assignment where supported |
| AR abort / station failure | Intermittent dropout | Watchdog expired from frame loss, link flaps, or overload; compute the watchdog and compare with frame gaps |
| Wrong module configuration | Module faults or "wrong module" diagnosis | Hardware differs from configured submodules or GSDML version |
| Topology mismatch | Diagnostic reports unexpected neighbor | Swapped cables; LLDP neighbors differ from engineered topology |
| MRP ring faults | Ring open, duplicate managers, frames looping | Two ring managers, no manager, or a client on the wrong port role; check ring state on every member |

**EtherNet/IP and CIP**

| Pattern | Signature | Root causes and checks |
| --- | --- | --- |
| Electronic keying fault | Connection refused (extended status 0x0114, 0x0115, 0x0116) | Vendor, product code, device type, or revision differs from the configured module |
| RPI not supported | Status 0x0111 | RPI faster than the device allows |
| Connection timeout | Status 0x0203, I/O faults after running | Packet loss, congestion, multicast issues, device overload; timeout is RPI times the multiplier |
| Multicast limited to one subnet | I/O works locally, fails across a router | Multicast TTL of 1 (a common default in the TCP/IP Interface object) or missing multicast routing |
| Address conflict | Intermittent loss at one address | Duplicate IP; check devices that implement address conflict detection |

**EtherCAT**

| Pattern | Signature | Root causes and checks |
| --- | --- | --- |
| Working counter mismatch | Master reports WKC error | Slave did not process datagram: link break, slave in wrong state, or frame loss |
| Slave drops to PreOp or SafeOp | AL status code reported | Read AL status code (for example sync manager watchdog or synchronization error) |
| Cable break splits topology | Slaves beyond the break lost | Check per-port error and lost-link counters; locate the break; use cable redundancy if required |
| Slave identity mismatch | Slave refuses to start | Revision or product code in the configuration does not match the installed slave |

**Modbus and serial buses**

| Pattern | Signature | Root causes and checks |
| --- | --- | --- |
| Exception 0x02 illegal data address | Reads or writes rejected | Register map misread; zero-based on the wire versus one-based documentation (for example 40001 notation) |
| Wrong unit ID through a gateway | Timeouts or responses from the wrong device | Gateway routing table or unit ID mismatch |
| Duplicate slave address on RS-485 | CRC errors, garbled replies | Two devices answering the same address |
| Baud, parity, or stop-bit mismatch | Framing errors, no valid replies | Device or master settings differ |
| Termination and bias | Errors increase with distance or when devices are added | Missing or doubled terminators, missing bias, long stubs, reflections |
| Gateway queueing | Slow, bursty updates | Too many serial polls per cycle; slow devices block the queue |

**OPC UA**

| Pattern | Signature | Root causes and checks |
| --- | --- | --- |
| Certificate not trusted | BadCertificateUntrusted (0x801A0000) | Server or client certificate not in the trust list |
| Certificate time invalid | BadCertificateTimeInvalid (0x80140000) | Certificate expired, or a device clock wrong |
| Security checks failed | BadSecurityChecksFailed (0x80130000) | Policy or mode mismatch, hostname or application URI not matching the certificate |
| Timeout / channel closed | BadTimeout (0x800A0000), BadSecureChannelClosed | Network interruption, idle expiry, subscription keep-alive lapse |
| Endpoint URL mismatch | Connect works by IP but not by name (or the reverse) | Endpoint URL advertised by the server differs from the address the client used |

Status code values come from the OPC UA specification and should be confirmed against the version in use.

**MQTT and similar publish-subscribe links**

- Two clients using the same client ID repeatedly disconnect each other, producing a connect and disconnect loop.
- Keepalive timers shorter than network jitter cause spurious disconnects.
- Retained messages and last-will messages can look like "stale" or "phantom" data after an outage.

#### Data Semantics

Many "communication failures" are valid communication carrying wrongly interpreted data. The network is healthy; the numbers are wrong.

| Pattern | Signature | Check |
| --- | --- | --- |
| Word or byte order mismatch | Floats appear as absurd values, 32-bit integers wrong | Swap register order or byte order; compare with a known value |
| Register address base | Off-by-one reads | Compare tool and documentation conventions |
| Scaling and units | Values consistently off by a constant factor | Check engineering unit configuration |
| Signed versus unsigned | Negative values appear as large positives | Verify data type |
| Stale data | Value looks plausible but never changes | Check data quality bits, update counters, gateway caching |
| Time zone and daylight saving | Timestamps shifted by an hour or offset | Compare UTC sources |

**Example**

The value 123.456 as an IEEE 754 single-precision float is `0x42F6E979`, sent as two 16-bit registers `0x42F6` (high word) and `0xE979` (low word). A client that assumes the opposite word order reads `0xE97942F6`, which decodes as a huge negative number on the order of $-10^{25}$. A value that is plausible when words are swapped, such as 123.456, identifies the fault immediately.

#### Time-Related Failures

- A wrong clock invalidates certificates, breaks Kerberos (default maximum skew of 5 minutes), and makes logs impossible to correlate across devices.
- Stepped clocks can disturb timers and sequence handling, and cause apparent duplicate or reversed events.
- Daylight saving changes, time-zone settings, and leap seconds produce one-hour or one-second anomalies.
- Check device clock sources and offsets *before* correlating logs from multiple devices.

#### Redundancy Failures

- **Latent loss of one path:** In parallel redundancy (PRP/HSR), one LAN or ring direction can fail silently while traffic continues on the other. The network appears healthy until the second fault. Monitor supervision frames and node tables (PRP supervision frames are typically sent every 2 s) and alarm on single-path reception.
- **Wrong manager count:** An MRP ring needs one ring manager. Zero managers leave the ring unprotected, and two cause instability.
- **Reconvergence longer than application tolerance:** RSTP recovery times can exceed a short watchdog, while MRP recovery profiles (500, 200, 30, or 10 ms depending on configuration) must fit the application's timeouts.
- **Common-cause defeat:** both paths share a power feed, conduit, or switch firmware.
- **Untested failover:** The backup path was never exercised and contains a configuration error.

#### Device-Level Failures

- Firmware defects: memory leaks, handle leaks, counter overflows, deadlocks after specific message sequences.
- Resource exhaustion: CPU saturated by broadcast or multicast load, full connection tables, full log or flash storage.
- Fragile network stacks: some legacy devices stall or reset when scanned, when sent malformed frames, or when flooded with discovery requests.
- Watchdog resets: a device reboots because its own task misses a deadline, and the network symptom is the reboot.
- Thermal throttling or shutdown, and battery or backup memory failure.

#### Security-Induced Failures

- Vulnerability or discovery scans against unprepared devices causing crashes or stalls.
- ARP spoofing, rogue DHCP servers, or rogue grandmasters and name services redirecting or disrupting traffic.
- Newly applied firewall rules, port security, or 802.1X policy blocking legitimate industrial traffic.
- Certificate expiry or revocation silently ending secured sessions.
- Patches that change protocol behavior, ports, or default settings.

#### Human and Process Failures

| Pattern | Example |
| --- | --- |
| Configuration drift | Device settings diverge from the engineered baseline after ad hoc fixes |
| Replacement device not provisioned | New hardware has the wrong name, IP, firmware, or parameters |
| Undocumented change | A "temporary" unmanaged switch or patch cable becomes permanent |
| No post-maintenance verification | A re-terminated connector is never tested |
| Missing baseline | Nobody knows what "normal" counters or traffic look like |
| Alarm fatigue | Meaningful alerts are lost among noise |
| Spare mismatch | Spares carry a different firmware or revision than installed units |

Many technical root causes trace to a process root cause. A bad cable is the proximate cause, and the absence of a post-maintenance cable test is the root cause that allows the next one.

### Deep Dives on Frequent Patterns

#### Duplex Mismatch

If one side is hard-set to full duplex and the other is left on auto-negotiation, the auto side cannot see the negotiation and typically falls back to half duplex at the detected speed (on 10 and 100 Mbit/s links). The full-duplex side transmits whenever it likes, while the half-duplex side detects collisions.

- The **half-duplex side** counts collisions and late collisions.
- The **full-duplex side** counts CRC, alignment, and runt errors.
- At low load, few collisions occur and everything appears healthy. Under load, throughput collapses and TCP shows retransmissions.

Gigabit copper requires auto-negotiation. Configure both ends to auto, or both to identical fixed settings, and compare the negotiated state at both ends.

#### Loops and Broadcast Storms

A Layer 2 loop causes broadcast, multicast, and unknown-unicast frames to circulate and multiply because Ethernet frames carry no hop count. Within seconds the loop can saturate links and exhaust device CPUs.

- **Signatures:** every device slow or unreachable, all switch ports reporting high broadcast counts, MAC addresses flapping between ports, STP topology changes.
- **Causes:** a patch cable between two ports of the same unmanaged switch, an unmanaged switch added to a ring, STP disabled or BPDUs filtered, mis-cabled redundancy.
- **Prevention:** loop or BPDU protection on edge ports, storm control with sensible thresholds, managed switches in ring topologies, documented cabling changes.

#### Multicast Failures

EtherNet/IP implicit I/O and other multicast-based protocols commonly fail in three ways:

1. **Flooding:** snooping disabled, so multicast goes to every port and overloads slow devices.
2. **No querier:** snooping enabled with no IGMP querier. Group memberships expire after the IGMPv2 membership interval (2 x 125 s + 10 s = 260 s by default), producing a dropout roughly every 4 to 5 minutes. Run exactly one querier per VLAN.
3. **TTL and routing:** multicast with a TTL of 1 never crosses a router, and routed multicast needs multicast routing configured.

**Example**

Check the TTL of multicast I/O packets from a capture:

```bash
tshark -r plant.pcapng -Y "ip.dst == 239.192.0.0/16 && ip.ttl == 1" -T fields -e ip.src -e ip.dst -e ip.ttl | sort | uniq -c
```

#### Serial Bus Faults

Check in this order: addresses unique, baud, parity, and stop bits identical on all nodes, termination only at the two physical ends, bias present once, stubs short, shields and grounds per the cabling guideline, cable type correct, and a protocol analyzer or oscilloscope on the bus to confirm signal quality.

### Counter Interpretation

Counters are cumulative, so always compare deltas over an interval against a baseline.

| Counter | Typical meaning |
| --- | --- |
| FCS / CRC errors | Corrupted frames: cable, connector, EMC, optics, duplex mismatch (on the full-duplex side) |
| Alignment errors | Duplex mismatch or bad cable |
| Runts / fragments | Collisions, duplex mismatch, faulty transmitter |
| Late collisions | Duplex mismatch, over-length half-duplex segment |
| Giants / oversize | MTU or VLAN tag mismatch, faulty device |
| Input discards or overruns | Ingress congestion or switch resource limits |
| Output drops | Egress congestion, microbursts, missing QoS |
| Link up/down count | Cable, SFP, power, flapping device |
| Symbol or PCS errors | Physical layer signal problems |
| Broadcast / multicast rate | Storms, discovery traffic, multicast flooding |
| TCN / topology change count | Spanning tree instability |

**Example**

```bash
# Linux host counters
ip -s link show eth0
ethtool -S eth0 | grep -Ei 'crc|err|drop|fifo|miss'

# Do-not-fragment path MTU test (payload 1472 + 28 header bytes = 1500)
ping -M do -s 1472 192.168.10.20

# Duplicate address check (any reply means another host owns the address)
sudo arping -D -I eth0 -c 3 192.168.10.50
```

### RCA Methodology

#### Process

```mermaid
flowchart TD
    A["1. Define the problem: what, where, when, extent, impact"] --> B["2. Contain and preserve evidence"]
    B --> C["3. Build a timeline and compare with baseline"]
    C --> D["4. Generate hypotheses by layer and by change"]
    D --> E["5. Run discriminating tests, cheapest first"]
    E --> F{"Hypothesis confirmed?"}
    F -->|"No"| D
    F -->|"Yes"| G["6. Separate proximate, root, and contributing causes"]
    G --> H["7. Fix and verify: reproduce, correct, re-measure"]
    H --> I{"Symptom gone and counters clean?"}
    I -->|"No"| D
    I -->|"Yes"| J["8. Corrective and preventive actions"]
    J --> K["9. Document and update runbooks and monitoring"]
```

1. **Define the problem precisely.** A good problem statement names the affected devices, the observable symptom, the first and last occurrence, the frequency, and the impact. "Line 3 drive 4 lost its PROFINET connection 14 times between 08:00 and 16:00 on 3 October" is testable. "The network is flaky" is not.
2. **Contain and preserve evidence.** Restore service if safety or production requires it, but first export diagnostic buffers, logs, counters, and configurations. Rebooting and clearing faults destroy evidence.
3. **Build a timeline.** Merge device logs, switch logs, process alarms, and change records on a common time base. Check clock offsets first.
4. **Generate hypotheses** from the failure domain layers and from the change list. Write them down with the evidence that would confirm or refute each one.
5. **Test discriminating hypotheses.** Prefer tests that separate competing hypotheses and are cheap, safe, and reversible (read counters, swap a cable, move a device to another port) before disruptive ones.
6. **Classify causes.** Distinguish the proximate trigger, the root cause, and contributing factors. Stop only at a cause that is correctable and whose removal would have prevented the failure.
7. **Fix and verify** with the same measurement that exposed the problem.
8. **Prevent recurrence** with corrective actions (fix this fault) and preventive actions (make the class of fault less likely or easier to detect).
9. **Document** the findings in a form the next engineer can use.

#### Core Techniques

**5 Whys**

Ask "why" repeatedly until reaching a cause that is correctable, within your control, and systemic. Pitfalls: following a single causal chain when several contribute, stopping at human error instead of asking why the system allowed it, and answering from assumptions instead of evidence. Each answer should be backed by data.

**Ishikawa (Fishbone) Diagram**

Use the 6M categories to prompt hypotheses:

| Category | Industrial network examples |
| --- | --- |
| Machine (equipment) | Devices, firmware, switches, SFPs, power supplies |
| Method | Configuration standards, replacement procedures, change management |
| Material | Cable and connector types, spare parts quality |
| Man (people) | Training, handover, access rights |
| Measurement | Monitoring blind spots, tool accuracy, clock sync |
| Mother nature (environment) | EMI, temperature, vibration, humidity, dust |

**Fault Tree Analysis**

Work top-down from the failure and decompose it with AND and OR gates until reaching basic events. Combine with the probability formulas above to rank where to look first and where redundancy is truly effective.

```mermaid
flowchart TD
    T["Top event: cyclic I/O connection lost"] --> G{"OR"}
    G --> P["Physical path failure"]
    G --> C["Configuration fault"]
    G --> D["Device fault"]
    G --> L["Load or timing fault"]
    P --> P1["Cable or connector"]
    P --> P2["SFP or fiber"]
    P --> P3["Port or switch power"]
    C --> C1["Name or IP mismatch"]
    C --> C2["Keying or module mismatch"]
    C --> C3["VLAN, multicast, or QoS setting"]
    D --> D1["Firmware fault or reboot"]
    D --> D2["Connection limit reached"]
    D --> D3["Supply sag"]
    L --> L1["Congestion or microburst"]
    L --> L2["Broadcast or multicast flood"]
    L --> L3["Loop or topology change"]
```

**Change Analysis**

Compare the last-known-good state with the first-bad state across firmware, configuration, topology, personnel activity, environment, load, and calendar events. Because most failures follow a change, this is often the fastest technique. Version-controlled configuration backups make it practical.

**Is / Is Not Analysis**

| Dimension | Is | Is not | Distinction (what is unique about "is") |
| --- | --- | --- | --- |
| What (device) | Drive 4 | Drives 1 to 3, 5 | Different port, cable run, firmware? |
| Where | Cabinet B, port 6 | Cabinet A | Near the VFD cable tray |
| When | Mostly 08:00 to 16:00 | Nights, weekends | Machine running |
| How much | 14 events per day | Constant | Load- or motion-correlated |

The "distinction" column produces testable hypotheses.

**Bisection (Half-Split)**

Divide the path between two endpoints, test the midpoint, and discard the half that works. Eight hops need about three tests. Examples: loopback tests at each hop, moving a known-good device to successive points, or capturing at the midpoint tap.

**Pareto Analysis**

Count incidents by cause category over months. A small number of causes (often cabling, configuration, and power) typically account for most incidents, so prevention effort is best aimed there.

**FMEA (Failure Mode and Effects Analysis)**

A proactive companion to RCA. For each component or function list failure modes, effects, causes, and detection methods, and score severity ($S$), occurrence ($O$), and detection ($D$) on 1 to 10 scales, with the classical risk priority number

$$RPN = S \times O \times D$$

Newer FMEA guidance often uses action priority rules instead of a bare RPN, so follow your organization's standard.

#### Hypothesis Tracking Template

| # | Hypothesis | Supporting evidence | Contradicting evidence | Discriminating test | Result |
| --- | --- | --- | --- | --- | --- |
| H1 | Cable fault on drive 4 port | FCS errors rising, only drive 4 affected | None | Swap cable, watch counter delta | Pending |
| H2 | Controller overload | Cycle time normal | Only one device affected | Check CPU and cycle time | Rejected |

### Evidence Collection and Preservation

Collect before changing anything:

- Device identity (model, serial, firmware, hardware revision, description file version) and mode.
- Diagnostic buffers, event logs, and fault records, exported with timestamps.
- Switch data: port counters, link history, MAC and ARP tables, spanning tree and ring state, IGMP groups, optical levels, logs.
- Configurations of switches, controllers, and gateways (for change comparison).
- Packet captures with the capture point documented, ideally from a ring buffer so rare events are retained.
- Clock source and offset of each device, so timestamps correlate.
- A baseline snapshot from a healthy period.

**Example**

```bash
# Continuous ring-buffer capture: 50 files of about 200 MB, oldest overwritten
sudo dumpcap -i eth1 -B 64 -b filesize:200000 -b files:50 -w /var/captures/ring.pcapng

# Triage a capture
tshark -r ring.pcapng -q -z expert
tshark -r ring.pcapng -Y "tcp.analysis.retransmission || tcp.analysis.zero_window || tcp.flags.reset == 1"
tshark -r ring.pcapng -Y "arp.duplicate-address-detected"
tshark -r ring.pcapng -Y "stp.type == 0x80 || stp.flags.tc == 1"
tshark -r ring.pcapng -Y "icmp.type == 3 && icmp.code == 4"
tshark -r ring.pcapng -q -z io,stat,1,"udp.port==2222"
```

Confirm display filter field names for your Wireshark version.

### Analysis Scripts

#### Failure Timing Analyzer

This script reads failure timestamps, computes inter-event statistics, and flags periodic behavior. The coefficient of variation (CV, standard deviation divided by mean) separates timer-driven failures (CV near 0) from independent random failures (CV near 1, as for a Poisson process) and clustered bursts (CV above 1).

```python
#!/usr/bin/env python3
"""Analyze failure timestamps for periodicity and time-of-day clustering.
Input: text file, one ISO-8601 timestamp per line; '#' starts a comment.
All timestamps must use one convention (all naive, or all with UTC offsets).
Requires Python 3.8+ (a trailing 'Z' in timestamps needs Python 3.11+)."""
import statistics
import sys
from collections import Counter
from datetime import datetime

# (seconds, explanation) - leads to investigate, not proof; verify against your devices
KNOWN_TIMERS = [
    (260, "IGMPv2 default membership timeout with a 125 s query interval (no querier?)"),
    (300, "common default MAC address aging time"),
    (3600, "hourly job, session or token renewal, firewall idle timeout"),
    (7875, "TCP keepalive on Linux defaults: 7200 s idle + 9 probes x 75 s"),
    (86400, "daily schedule, shift pattern, or temperature cycle"),
    (2147484, "2^31 ms counter overflow (24.9 days of uptime)"),
    (4294967, "2^32 ms counter overflow (49.7 days of uptime)"),
]


def load(path):
    events = []
    with open(path, encoding="utf-8") as fh:
        for raw in fh:
            line = raw.split("#", 1)[0].strip()
            if line:
                events.append(datetime.fromisoformat(line))
    return sorted(events)


def main(path):
    ts = load(path)
    if len(ts) < 4:
        sys.exit("need at least 4 events")
    gaps = [(b - a).total_seconds() for a, b in zip(ts, ts[1:])]
    mean = statistics.fmean(gaps)
    median = statistics.median(gaps)
    stdev = statistics.pstdev(gaps)
    cv = stdev / mean if mean else float("inf")
    span = (ts[-1] - ts[0]).total_seconds()
    print(f"events={len(ts)} span={span:.0f}s")
    print(f"interval mean={mean:.1f}s median={median:.1f}s stdev={stdev:.1f}s cv={cv:.2f}")
    if cv < 0.15:
        print("PERIODIC: tightly clustered intervals; look for a timer or schedule")
    elif cv < 0.7:
        print("SEMI-PERIODIC: jittered timer or load-dependent trigger")
    elif cv <= 1.3:
        print("RANDOM-LIKE: consistent with independent events (e.g., random frame loss)")
    else:
        print("BURSTY: events cluster; look for a common trigger or cascading failure")
    for period, why in KNOWN_TIMERS:
        if period * 0.9 <= median <= period * 1.1:
            print(f"  candidate: ~{period}s -> {why}")
    hours = Counter(t.hour for t in ts)
    print("events by hour:")
    for h in range(24):
        if hours[h]:
            print(f"  {h:02d}:00 {'#' * hours[h]} {hours[h]}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        sys.exit("usage: timing_analyzer.py events.txt")
    main(sys.argv[1])
```

**Output** (illustrative, for eight events spaced about 300 s apart)

```text
events=8 span=2110s
interval mean=301.4s median=300.0s stdev=3.2s cv=0.01
PERIODIC: tightly clustered intervals; look for a timer or schedule
  candidate: ~300s -> common default MAC address aging time
events by hour:
  08:00 ######## 8
```

#### Quick Calculators

```python
def fer(ber, bits):          # frame error rate from bit error rate
    return 1 - (1 - ber) ** bits

def mtbt(p, k, f_cyc):       # mean time between trips (s), independent-loss model
    return 1.0 / (f_cyc * p ** k)

def availability(mtbf, mttr):
    return mtbf / (mtbf + mttr)

print(f"FER at BER 1e-6, 12000 bits: {fer(1e-6, 12000):.2%}")
print(f"MTBT at p=1%, k=3, 1 kHz: {mtbt(0.01, 3, 1000):.0f} s")
print(f"Availability: {availability(100000, 4):.5f}")
```

```text
FER at BER 1e-6, 12000 bits: 1.19%
MTBT at p=1%, k=3, 1 kHz: 1000 s
Availability: 0.99996
```

### Worked RCA Examples

#### Example 1: PROFINET Device Drops About Every 17 Minutes

**Problem statement:** Drive 4 on a PROFINET segment (1 ms update time, data hold factor 3, so a 3 ms watchdog) reports station failure and recovers about 5 seconds later, roughly every 17 minutes.

**Evidence**

- Controller diagnostic buffer shows "station failure" entries with random-looking intervals (CV near 1 from the timing analyzer).
- The switch port facing drive 4 shows FCS errors incrementing at about 1 % of frames; other ports are clean.
- Errors rise when the machine's spindle runs.
- The model gives $MTBT \approx 1000\ \text{s}$ for $p = 0.01$ and $k = 3$, which matches the observed rate.

**5 Whys**

1. Why did the drive fault? The controller declared station failure.
2. Why? Three consecutive cyclic frames were not received within the watchdog.
3. Why? FCS errors discarded about 1 % of frames at the drive port.
4. Why? The cable had a damaged shield termination near the spindle drive cable tray, allowing noise coupling.
5. Why? Maintenance replaced the connector last month with no cable test after the work.

**Root cause:** The absence of a mandatory post-maintenance cable test. **Proximate cause:** Corrupted frames from a poor shield connection. **Contributing factor:** Shared cable tray with the spindle drive power cable.

**Fix and verification:** Re-terminate and re-test the cable, reroute away from power cables, and add a post-maintenance test step. Monitor the port error counter deltas. The earlier failure rate was once per 17 minutes, so three times that, about an hour of clean operation under load, provides roughly 95 % confidence the rate has fallen below the old one; verify over a full shift.

#### Example 2: EtherNet/IP I/O Drops About Every 4.5 Minutes

**Symptoms:** Multicast I/O connections time out (status 0x0203) at intervals near 260 to 270 seconds, then recover when connections re-establish.

**Evidence**

- The timing analyzer reports a periodic pattern with a median near 260 s and flags the IGMP membership timeout candidate.
- The switch's multicast group table shows group entries aging out and reappearing.
- A capture shows no IGMP general queries on the VLAN.

**Root cause:** The IGMP querier ran on a core switch that had been replaced; its replacement was not configured as a querier, and the change record did not list this dependency. **Fix:** Configure one querier per VLAN and add the querier to the switch replacement checklist. **Verification:** Group entries remain stable across several multiples of 260 s, and queries appear in a capture every query interval.

#### Example 3: Gateway Reports Impossible Temperatures

**Symptoms:** A SCADA system shows temperatures near $-10^{25}$ from a Modbus TCP gateway, while the local display is correct.

**Evidence:** A capture shows normal Modbus transactions with no exceptions. The register pair `0x42F6, 0xE979` decodes correctly as 123.456 only when the words are read high-word first, while the SCADA driver assumed the low word first.

**Root cause:** Driver word order setting not matching the device data format, with no commissioning test comparing values against a known reference. **Fix:** Set the correct word order and add a commissioning checklist item comparing the displayed value with the local reading.

#### Example 4: Plant-Wide Stall After a Maintenance Visit

**Symptoms:** Every device in an area becomes slow or unreachable minutes after a technician adds a small unmanaged switch to extend a cabinet.

**Evidence:** Port counters on all managed switches show broadcast counts rising by millions per second; MAC addresses flap between two ports; the new unmanaged switch has two patch cables connected to the same upstream switch.

**Root cause:** A redundant patch cable created a Layer 2 loop that the unmanaged switch could not block, and edge ports had no loop protection or storm control. **Fix:** Remove the loop cable, replace the unmanaged switch with a managed one, enable loop protection and storm control on edge ports, and require approval for any topology change.

### Verification and Prevention

#### Verify the Fix

- Reproduce the failure condition (load, motion, schedule) while measuring the same quantity that exposed the fault.
- Compare counters, logs, and timing against the baseline.
- Observe for at least three times the previous mean failure interval for a 95 % confidence of improvement; for rare failures also use targeted stress tests, such as induced failover or load.
- Confirm that no other symptom appeared as a side effect.

#### Design for Diagnosability

- Provide tap or mirror points at key segments and enough mirror capacity to capture the traffic.
- Synchronize all device clocks and centralize logs, with retention long enough to cover rare events.
- Poll error counters, optical levels, and topology state, and alarm on deltas rather than absolute values.
- Keep a baseline of counters, traffic rates, and configurations from a healthy period.
- Segment networks so one fault has a limited blast radius.
- Standardize device naming, addressing, and labeling.

#### Standard Preventive Practices

| Area | Practice |
| --- | --- |
| Cabling | Test after installation and after any maintenance; use cable types rated for motion and environment; separate from power cables; document shield and bonding |
| Layer 2 | Auto-negotiation on both ends or identical fixed settings; loop and BPDU protection on edge ports; explicit spanning tree priorities; tuned storm control |
| Multicast | Snooping enabled with exactly one querier per VLAN; verify TTL where routing is needed |
| Addressing | Managed IP plan, reservations, address conflict detection where supported |
| Redundancy | Alarm on loss of any single path; test failover on a schedule; avoid common-cause dependencies |
| Change control | Backups and configuration diffs, rollback plans, post-change verification, replacement procedures for devices |
| Security | Test scanners on nonproduction hardware first; document port security and 802.1X exceptions |
| Spares | Keep spares at matching firmware, with tested images and parameters |

#### RCA Report Template

```markdown
# Incident RCA: <short title>

## Summary
Impact, duration, affected systems, current status.

## Problem Statement
What, where, when, how often, how much.

## Timeline
| Time (UTC) | Source | Event |
|---|---|---|

## Evidence
Logs, counters, captures, configuration diffs (with locations).

## Analysis
Hypotheses tested, results, techniques used (5 Whys, fault tree, change analysis).

## Causes
- Proximate cause:
- Root cause:
- Contributing factors:
- Latent conditions:

## Corrective Actions (fix this fault)
| Action | Owner | Due | Verification |
|---|---|---|---|

## Preventive Actions (reduce the class of fault)
| Action | Owner | Due | Verification |
|---|---|---|---|

## Detection and Response Review
Time to detect, time to repair, what would have shortened both.

## Lessons Learned
```

Write it as a blameless review: ask how the system allowed the human action to cause a failure, not who made the mistake.

### Common Pitfalls

- Stopping at the proximate cause (a bad cable) and never asking why the process allowed it.
- Clearing logs, rebooting, or reconfiguring before collecting evidence.
- Comparing logs across devices without checking clock offsets.
- Reading cumulative counters as absolute numbers instead of deltas against a baseline.
- Assuming one cause when several contributing factors combined.
- Testing only at idle when the failure appears under load or motion.
- Fixing a symptom (extending a timeout) so the underlying fault stays hidden and grows.
- Trusting "healthy" indicators from the same device that is failing.
- Running disruptive tests (scans, resets, firmware updates) on a live process without a plan.
- Assuming redundancy works without testing, and ignoring common-cause failures.
- Declaring success after one clean hour for a fault that occurs weekly.
- Blaming "the network" when valid frames carry misinterpreted data.

Commands, defaults, timers, and status codes vary by product, firmware, and software version. Validate any value against current vendor documentation before relying on it.

**Key Points**

- Most incidents come from a modest set of recurring patterns; time, scope, and load signatures identify them quickly.
- Quantitative models (trip rates, queuing delay, availability, common-cause fractions) convert intermittent symptoms into testable predictions.
- Preserve evidence first, then build a timeline, form falsifiable hypotheses, and run discriminating tests.
- Separate proximate cause, root cause, and contributing factors; many root causes are process conditions.
- Verify fixes with the same measurement that revealed the fault, over a duration scaled to the old failure interval.
- Design for diagnosability: synchronized clocks, central logs, counter baselines, taps, and tested failover.

**Conclusion**

Reliable diagnosis combines knowledge of how industrial networks fail with a repeatable analysis method. Recognizing a pattern such as duplex mismatch, a missing IGMP querier, or a degraded cable narrows the search in minutes, and RCA techniques prove the cause and turn the incident into a lasting improvement. Teams that preserve evidence, keep baselines, and fix process gaps along with technical faults see fewer repeat incidents and shorter recovery times.

**Related Topics**

- Packet capture strategy: tap placement, mirror port limits, and timestamp accuracy
- Switch and device counter monitoring with SNMP, syslog, and streaming telemetry
- Redundancy protocol design and failover testing (RSTP, MRP, PRP, HSR)
- EMC, grounding, and cabling installation practice for industrial Ethernet
- Fiber inspection, cleaning, and optical link budget analysis
- Time synchronization verification and its effect on log correlation
- FMEA, reliability engineering, and safety-related availability calculations
- Configuration management, backup, and change control for automation networks
- Incident response and blameless postmortem practice