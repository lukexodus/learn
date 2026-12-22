## gPTP and IEEE 802.1AS

**IEEE 802.1AS**, "Timing and Synchronization for Time-Sensitive Applications", defines **gPTP (generalized Precision Time Protocol)**. gPTP is a profile of IEEE 1588 that distributes a common time base across bridged IEEE 802 networks. It is the timing foundation of Time-Sensitive Networking (TSN), Audio Video Bridging (AVB), automotive in-vehicle Ethernet, and industrial automation networks.

Refreshers for terms used throughout:

- **IEEE 1588 (Precision Time Protocol, PTP):** a protocol that synchronizes clocks by exchanging hardware-timestamped messages. It defines clock roles, the Best Master Clock Algorithm (BMCA) for grandmaster selection, and message formats.
- **Time-Aware Shaper (TAS, IEEE 802.1Qbv):** a TSN mechanism that opens and closes egress queue gates on a cyclic schedule. It needs every bridge to share the same time.
- **Peer delay mechanism:** each node measures the propagation delay of the link to each neighbor with a timestamped request/response exchange, so delay is known hop by hop.

### Standards Landscape and Evolution

| Document | Content |
| --- | --- |
| IEEE 802.1AS-2011 | First edition, developed for AVB; single domain, Ethernet focus |
| IEEE 802.1AS-2020 | Major revision: multiple domains, common link delay measurement, external port configuration, one-step operation, broader media support |
| IEEE 802.1AS-2020/Cor 1-2021 | Corrigendum |
| IEEE 802.1ASdr-2024 | Inclusive terminology, aligning with the alternative terminology of IEEE 1588 |
| IEEE 802.1ASdm-2024 | Hot standby and clock drift error reduction |
| IEEE 802.1ASdn-2024 | YANG data model |

Standards bodies describe 802.1ASdr-2024 as the inclusive-terminology amendment, 802.1ASdm-2024 as the hot standby amendment, and 802.1ASdn as the YANG data model amendment for 802.1AS-2020 and 802.1ASdr-2024. A roll-up revision of IEEE 802.1AS-2020 is planned, which will merge the corrigendum and these amendments, along with further new amendments, among them one for fault-tolerant timing with time integrity (802.1ASed). [Unverified] The publication status of the roll-up revision and its additional amendments should be confirmed with IEEE before relying on them.

IEEE 1588 supplies the base protocol, IEEE 802.1AS selects and constrains its options for bridged LANs, and the IEC/IEEE 60802 industrial automation profile builds on 802.1AS.

### How gPTP Differs from the IEEE 1588 Default Profile

| Aspect | IEEE 1588 default profile | gPTP (IEEE 802.1AS) |
| --- | --- | --- |
| Transport | UDP/IPv4, UDP/IPv6, or layer 2 | Layer 2 only (EtherType 0x88F7) |
| Multicast address | 01-1B-19-00-00-00 (L2) or IP multicast | 01-80-C2-00-00-0E (link-local) |
| Delay mechanism | End-to-end or peer-to-peer | Peer-to-peer only |
| Intermediate devices | Boundary clocks, transparent clocks, or unaware switches | Every bridge must be a **time-aware relay**; no transparent clocks |
| Frequency transfer | Servo estimates frequency from sync intervals | Cumulative rate ratio measured per link and carried in every Follow_Up |
| Grandmaster selection | BMCA with Announce messages | Own BMCA with path trace and port priority vectors, or static roles (external port configuration) |
| Domains | Application-defined | A gPTP domain model with multiple domains (2020) |
| Media | UDP/IP-capable networks | Full-duplex IEEE 802.3, IEEE 802.11 (timing measurement), EPON, and other media via media-dependent layers |
| SDO identification | Not required | `transportSpecific`/`majorSdoId` = 1 in the header |
| Management | Management messages and datasets | Datasets and YANG (802.1ASdn) |

Because the peer delay address is in the IEEE 802.1 reserved link-local range, ordinary bridges do not forward gPTP frames. A non-time-aware bridge therefore breaks the synchronization path (the ports on either side of it cannot measure a link delay across it and will declare themselves not gPTP-capable), which enforces the rule that every intermediate bridge must be time-aware.

**Key Points**

- Two-step operation (Sync followed by Follow_Up) is the baseline. One-step operation, where the timestamp is inserted on the fly, is supported in the 2020 edition.
- Only peer delay is used, so there is no end-to-end `Delay_Req`/`Delay_Resp` exchange and no load on the grandmaster that scales with the number of clients.
- Each time-aware relay terminates and regenerates Sync messages; it behaves like a boundary clock with a per-port link delay measurement and a servo-free (computed) forwarding path.

### Architecture of a Time-Aware System

A **time-aware system** is a bridge or end station that implements gPTP. It contains one or more **PTP Instances**, one per gPTP domain. Within an instance, the standard separates a **media-independent** layer from a **media-dependent** layer, so the same synchronization logic works across different link types.

```mermaid
flowchart TB
    subgraph TAS["Time-aware bridge (one gPTP domain)"]
        CS["ClockSource / local PHC"]
        SS["SiteSync entity<br/>(combines port information per domain)"]
        CSL["ClockSlave<br/>(disciplines local clock)"]
        subgraph PA["Port A: SlavePort"]
            MIA["Media-independent<br/>PortSync receive"]
            MDA["Media-dependent<br/>MDSyncReceive + MDPdelayReq/Resp"]
        end
        subgraph PB["Port B: MasterPort"]
            MIB["Media-independent<br/>PortSync send"]
            MDB["Media-dependent<br/>MDSyncSend + MDPdelayResp"]
        end
    end
    UP["Upstream neighbor"] --> MDA
    MDA --> MIA
    MIA --> SS
    SS --> CSL
    CSL --> CS
    SS --> MIB
    MIB --> MDB
    MDB --> DOWN["Downstream neighbor"]
```

Port roles in the 2020 edition are `MasterPort` (sends Sync toward downstream), `SlavePort` (receives Sync from the best upstream), `PassivePort` (redundant path, no Sync), and `DisabledPort` (not gPTP-capable). The alternative terminology introduced by the inclusive-terminology amendment renames master and slave as time transmitter and time receiver respectively. [Unverified] Verify the exact role names in the edition and amendments you are implementing.

Key entities:

- **Local clock and ClockSource:** the clock being disciplined and, on a grandmaster-capable system, the interface to a reference such as GNSS or an application clock.
- **SiteSync:** combines the time information received on the slave port with local state and distributes it to all master ports.
- **ClockSlave:** adjusts the local clock based on the received time information, typically through a servo.
- **LinkDelay service:** runs the peer delay exchange and computes link delay and the neighbor rate ratio for each port.

### Peer Delay and Link Measurement

(svg_diagram) The peer delay exchange between a requester and a responder:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" width="680" height="300" font-family="sans-serif" font-size="12">
<title>gPTP Peer Delay Exchange (svg_diagram)</title>
<text x="340" y="18" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">gPTP Peer Delay Exchange (svg_diagram)</text>
<text x="140" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Requester</text>
<text x="540" y="46" text-anchor="middle" font-weight="bold" fill="currentColor">Responder</text>
<line x1="140" y1="56" x2="140" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="540" y1="56" x2="540" y2="250" stroke="currentColor" stroke-width="2" />
<line x1="140" y1="80" x2="540" y2="110" stroke="#1f77b4" stroke-width="2" marker-end="url(#parr)" />
<text x="340" y="86" text-anchor="middle" fill="currentColor">Pdelay_Req</text>
<line x1="540" y1="150" x2="140" y2="180" stroke="#e8742a" stroke-width="2" marker-end="url(#parr)" />
<text x="340" y="150" text-anchor="middle" fill="currentColor">Pdelay_Resp (carries t2)</text>
<line x1="540" y1="190" x2="140" y2="220" stroke="#e8742a" stroke-width="2" stroke-dasharray="6 3" marker-end="url(#parr)" />
<text x="340" y="228" text-anchor="middle" fill="currentColor">Pdelay_Resp_Follow_Up (carries t3)</text>
<text x="128" y="84" text-anchor="end" fill="currentColor">t1</text>
<text x="552" y="114" fill="currentColor">t2</text>
<text x="552" y="154" fill="currentColor">t3</text>
<text x="128" y="184" text-anchor="end" fill="currentColor">t4</text>
<text x="340" y="282" text-anchor="middle" fill="currentColor">D = ( r · (t4 − t1) − (t3 − t2) ) / 2 ; r = neighborRateRatio</text>
</svg>

- $t_1$: requester sends `Pdelay_Req`. $t_2$: responder receives it.
- $t_3$: responder sends `Pdelay_Resp`. $t_4$: requester receives it.
- In two-step operation `Pdelay_Resp` carries $t_2$ and `Pdelay_Resp_Follow_Up` carries $t_3$.

The **neighbor rate ratio** $r_n$ is the ratio of the responder's clock frequency to the requester's, estimated from successive exchanges. Using exchange $0$ and a later exchange $N$:

$$r_n = \frac{t_{3,N} - t_{3,0}}{t_{4,N} - t_{4,0}}$$

The **mean link delay**, expressed in the responder's time units, is:

$$D = \frac{r_n\,(t_4 - t_1) - (t_3 - t_2)}{2}$$

Delay computed this way assumes the forward and reverse propagation times are equal; any asymmetry appears as a time error of half its value. gPTP provides a per-port `delayAsymmetry` parameter to compensate for known asymmetry.

**Example**

```python
O = 123_456          # responder clock offset (ns)
PPM = 10e-6          # responder clock runs 10 ppm fast
D_TRUE, TURN = 500, 2_000   # real link delay and responder turnaround (ns)

def exchange(T):
    resp = lambda real: O + (1 + PPM) * real     # responder's local time
    t1 = T
    t2 = resp(T + D_TRUE)
    t3 = resp(T + D_TRUE + TURN)
    t4 = T + 2 * D_TRUE + TURN
    return t1, t2, t3, t4

e0 = exchange(0)
e1 = exchange(1_000_000_000)                     # one second later

r = (e1[2] - e0[2]) / (e1[3] - e0[3])            # delta t3 / delta t4
t1, t2, t3, t4 = e1
d = (r * (t4 - t1) - (t3 - t2)) / 2

print(f"neighborRateRatio = {r:.8f}")
print(f"rate offset       = {(r - 1) * 1e6:.2f} ppm")
print(f"meanLinkDelay     = {d:.3f} ns")
```

**Output**

```plaintext
neighborRateRatio = 1.00001000
rate offset       = 10.00 ppm
meanLinkDelay     = 500.005 ns
```

The responder's clock offset cancels out of the delay calculation, and the 10 ppm frequency difference is recovered from the two exchanges. The result is the true 500 ns delay expressed in the responder's (slightly faster) time units.

#### Peer Delay Behavior and Timing

- The initial peer delay request interval is 1 s (`logPdelayReqInterval` = 0).
- A port is considered **gPTP-capable** (`asCapable`) only if it receives valid peer delay responses, the measured neighbor delay is below a threshold, and a limited number of consecutive responses are not lost. A port that is not `asCapable` does not participate in synchronization. This detects links to non-time-aware devices, excessive delay, and unresponsive neighbors.
- The default neighbor propagation delay threshold in common implementations is 800 ns, which corresponds to roughly 160 m of cable at about 5 ns per meter. Long fiber links must raise this threshold. [Unverified] Confirm the default value and parameter name for your edition (`neighborPropDelayThresh` in the 2011 edition and implementations derived from it).
- In the 2020 edition, the **Common Mean Link Delay Service (CMLDS)** lets all gPTP domains on a port share a single peer delay measurement, so adding domains does not multiply the peer delay traffic.

```mermaid
flowchart TD
    A[Link comes up] --> B[Send Pdelay_Req periodically]
    B --> C{Valid Pdelay_Resp and Pdelay_Resp_Follow_Up received?}
    C -- no --> D{Lost responses over the allowed limit?}
    D -- yes --> X[asCapable = FALSE]
    D -- no --> B
    C -- yes --> E[Compute neighborRateRatio and meanLinkDelay]
    E --> F{meanLinkDelay below threshold?}
    F -- no --> X
    F -- yes --> G{Peer is another gPTP-capable time-aware system?}
    G -- no --> X
    G -- yes --> Y[asCapable = TRUE: port may take part in synchronization]
```

### Time Propagation Through Time-Aware Relays

Time information flows downstream hop by hop. Each hop receives `Sync` and `Follow_Up` from its upstream neighbor, updates the accumulated information, and sends new `Sync` and `Follow_Up` messages out of its master ports. Peer delay measurements run independently on every link.

```mermaid
sequenceDiagram
    participant GM as Grandmaster
    participant BR as Time-aware bridge
    participant ES as End station
    GM->>BR: Sync (t_tx at GM)
    GM->>BR: Follow_Up (preciseOriginTimestamp, correctionField,<br/>Follow_Up Information TLV)
    Note over BR: Add upstream link delay D1 and residence time R<br/>(both converted to GM time with the rate ratio)<br/>Update cumulative rate ratio
    BR->>ES: Sync
    BR->>ES: Follow_Up (updated correctionField and TLV)
    Note over ES: Time = preciseOriginTimestamp + correctionField<br/>Frequency = local clock vs cumulative rate ratio
    ES-->>BR: Pdelay exchange (independent, per link)
    BR-->>GM: Pdelay exchange (independent, per link)
```

The `Follow_Up` message carries a **Follow_Up Information TLV**:

| Field | Purpose |
| --- | --- |
| `cumulativeScaledRateOffset` | Rate ratio of the grandmaster relative to the sending port's local clock, scaled by $2^{41}$ and offset by 1; tells the receiver how fast the grandmaster time runs in local clock units |
| `gmTimeBaseIndicator` | Counter that changes when the grandmaster's time base changes, so clients know a change of source or time base occurred |
| `lastGmPhaseChange` | The size of the last phase change at the grandmaster |
| `scaledLastGmFreqChange` | The size of the last frequency change at the grandmaster |

As the message crosses each relay, the accumulated correction grows by the upstream link delay plus the relay's residence time, each converted to grandmaster time units using the cumulative rate ratio:

$$c_{out} = c_{in} + rr_{GM}\,(D_{link} + R_{res})$$

[Inference] This expression simplifies the exact reference-clock scaling defined in the standard but captures the structure of the calculation.

The cumulative rate ratio multiplies hop by hop:

$$rr_{GM}^{(k)} = rr_{GM}^{(k-1)} \cdot r_n^{(k)}$$

Residence time on a relay can be milliseconds on software-forwarding implementations. Without rate scaling, a residence time of 500 µs on a clock with a 10 ppm frequency error would contribute $500\,\mu s \times 10^{-5} = 5$ ns of error per hop, which is why the rate ratio is carried and applied.

#### Message Set

| Message | Use in gPTP | Notes |
| --- | --- | --- |
| `Pdelay_Req`, `Pdelay_Resp`, `Pdelay_Resp_Follow_Up` | Link delay and rate ratio measurement | Per port, not forwarded |
| `Sync` and `Follow_Up` | Time and frequency distribution | Follow_Up carries the Follow_Up Information TLV |
| `Announce` | Grandmaster selection | Carries a **path trace TLV** that lists the clock identities traversed, to detect loops |
| `Signaling` | Interval and capability negotiation | Message interval request TLV (change Sync, Announce, Pdelay rates) and gPTP-capable TLVs |

Default intervals in the 2020 edition: `Sync` every 125 ms (`logSyncInterval` = −3), `Announce` every 1 s, `Pdelay_Req` every 1 s, and a receipt timeout of 3 intervals for loss detection. These can be changed through Signaling or by profile.

### Grandmaster Selection and Port Roles

The gPTP BMCA differs in mechanics from the IEEE 1588 default BMCA. Each time-aware system computes a **system priority vector** from its clock attributes (priority1, clock class, clock accuracy, offset scaled log variance, priority2, clock identity) and compares it with the priority vectors received on each port, together with `stepsRemoved` and the port identity. The result is a port role for every port and a unique spanning tree rooted at the grandmaster. Announce messages carry a path trace so that a system can detect and discard information that has looped.

A key 2020-edition feature is **external port configuration** (`externalPortConfiguration`): the BMCA is disabled and the port roles are set statically by management. This makes the synchronization tree deterministic, which is preferred in automotive and industrial systems, and it is the basis for hot standby.

### Multiple Domains and Hot Standby

The 2020 edition supports multiple gPTP domains operating simultaneously on the same network, each with its own grandmaster, messages, and port roles. Uses include:

- **Global time versus working clocks:** one domain distributes a global time (typically on the PTP timescale), while another distributes a working clock for an application that needs its own time base. [Unverified] Confirm the exact terminology in the edition.
- **Redundancy:** two domains with different grandmasters run in parallel so a client can fall back to the second one if the first fails.

Hot standby, specified by IEEE 802.1ASdm-2024, formalizes this redundancy. The project describes it as hot standby without using the BMCA for time-aware systems, including mechanisms that determine whether a gPTP domain has sufficient quality to be used for hot standby. It has a YANG module, `ieee802-dot1as-hs`, published as part of the amendment, which defines the managed objects and the possible states of a hot-standby system.

| Approach | Failover | Complexity | Typical use |
| --- | --- | --- | --- |
| BMCA with a single domain | Reconvergence after Announce timeout and re-selection (hundreds of ms to seconds) | Low | Small, dynamic networks |
| External port configuration with one domain | Management-driven | Medium | Deterministic trees |
| Hot standby (two domains) | Fast: both time sources already distributed | Higher | Safety- and availability-critical control |

### Time Error and Accuracy

AVB-era requirements for gPTP target a time error of at most 1 µs relative to the grandmaster across a path of up to seven hops. Industrial profiles typically tighten this. A budget for $N$ hops can be examined two ways:

$$\text{Linear (worst case): } \epsilon_{hop} = \frac{\epsilon_{total}}{N} \qquad \text{Independent errors (RSS): } \epsilon_{hop} = \frac{\epsilon_{total}}{\sqrt{N}}$$

For $\epsilon_{total} = 1\,\mu s$ and $N = 7$, the linear bound gives about 143 ns per hop and the root-sum-square estimate about 378 ns per hop. [Inference] The RSS figure assumes independent, zero-mean errors on each hop, which is optimistic; constant biases such as cable asymmetry add linearly, so the linear bound is the safe design figure.

Contributors to error:

- **Timestamp resolution and jitter:** the clock tick (for example 8 ns at 125 MHz) and variations in the timestamping unit.
- **Link asymmetry:** cable length mismatch and differing PHY transmit and receive latencies.
- **PHY latency variation:** latency changes with link speed, energy-efficient Ethernet low-power transitions, and re-negotiation.
- **Rate ratio estimation noise:** a short or noisy estimate window adds noise to residence time and link delay conversions.
- **Servo and oscillator quality:** wander between corrections.
- **Residence time measurement:** timestamp error between ingress and egress.

**Example**

A TSN network with a 1 ms cycle has two scheduled windows. With a maximum time error of 200 ns between the farthest bridges, each window boundary needs at least $2 \times 200 = 400$ ns of margin (one error for the opening bridge and one for the closing bridge). If a 14 µs window is placed at that boundary, only about 13.2 µs is usable if both edges need margin. A tighter time error recovers usable window time directly.

### Application to TSN Scheduling

TSN schedule parameters such as the Time-Aware Shaper's base time and cycle time are defined against the PTP time of the device. On Linux, a typical arrangement is:

1. `ptp4l` synchronizes the NIC's PTP Hardware Clock (PHC) using gPTP.
2. `phc2sys` keeps the system clock aligned with the PHC.
3. TSN software references the TAI clock (`CLOCK_TAI`) so that leap seconds do not disturb schedules.

The PTP timescale is based on TAI, so a schedule base time expressed in PTP time is unambiguous. If the system clock (`CLOCK_REALTIME`) is UTC, the 37 s TAI offset must be set correctly, which `phc2sys` can do from the value carried in the PTP time properties (verify the current offset with the IERS bulletins).

### Implementation on Linux

`linuxptp` ships a gPTP configuration template. The relevant options, as commonly used (names and defaults vary by version):

```ini
[global]
twoStepFlag            1
domainNumber           0
transportSpecific      0x1
network_transport      L2
delay_mechanism        P2P
ptp_dst_mac            01:80:C2:00:00:0E
time_stamping          hardware
priority1              248
priority2              248
clockClass             248
logAnnounceInterval    0
logSyncInterval        -3
syncReceiptTimeout     3
logMinPdelayReqInterval 0
neighborPropDelayThresh 800
follow_up_info         1
assume_two_step        1
```

Run, monitor, and query:

```bash
# End station (single port)
ptp4l -i eth0 -f gPTP.cfg -m

# Bridge: multiple ports from one PHC
ptp4l -i swp1 -i swp2 -f gPTP.cfg -m

# Keep the system clock aligned with the PHC
phc2sys -s eth0 -c CLOCK_REALTIME -w -m

# Query state (transportSpecific 1 for gPTP)
pmc -u -b 0 -t 1 'GET PORT_DATA_SET'
pmc -u -b 0 -t 1 'GET PARENT_DATA_SET'
```

**Output**

```plaintext
ptp4l[512.1]: port 1: LISTENING to UNCALIBRATED on RS_SLAVE
ptp4l[514.2]: selected best master clock 001122.fffe.334455
ptp4l[514.3]: port 1: UNCALIBRATED to SLAVE on MASTER_CLOCK_SELECTED
ptp4l[515.2]: rms   35 max   82 freq +1204 +/-  15 delay   512 +/-   1
```

This log is illustrative. A delay around a few hundred nanoseconds corresponds to a short cable plus PHY latency. `rms` and `max` give the offset statistics in nanoseconds; a stable lock typically shows low tens of nanoseconds on well-behaved hardware timestamping systems. Behavior varies across hardware and `linuxptp` versions.

### Management and Data Models

IEEE 802.1ASdn-2024 defines a YANG data model for IEEE 802.1AS (including its inclusive-terminology amendment) so gPTP can be configured and monitored through NETCONF or RESTCONF. It covers the clock datasets (default, current, parent, time properties) and per-port and per-domain parameters, such as port roles, intervals, link delay, rate ratio, and `asCapable`. The hot standby module adds objects for the hot-standby state. Centralized configuration (a TSN configuration entity) can use these models to set static port roles, intervals, and domains consistently across a network.

### Security and Robustness

gPTP has no built-in authentication or encryption of timing messages, so its exposure is similar to other layer-2 control protocols:

- **Rogue grandmaster:** a device that advertises a better priority vector can take over the domain unless static roles or port filtering prevent it.
- **Peer delay manipulation:** an on-path device can bias link delay and therefore the time at every downstream device.
- **Denial of service:** flooding or suppressing gPTP frames can make ports not gPTP-capable and break schedules.

Mitigations:

- Use external port configuration to fix the tree, and disable BMCA on ports facing untrusted equipment.
- Enable port access control (IEEE 802.1X) and link protection such as MACsec (IEEE 802.1AE), taking its latency and asymmetry into account.
- Monitor offset, link delay, grandmaster identity, and `gmTimeBaseIndicator` for unexpected changes.
- Use redundant domains (hot standby) so a faulty domain can be detected by comparing the two.

Work on fault-tolerant timing with time integrity is in progress in the standards community and is intended to address these concerns at the protocol level.

### Profiles that Build on gPTP

| Profile | Domain | Use of gPTP |
| --- | --- | --- |
| IEEE 802.1BA | Audio Video Bridging | Defines AVB system requirements around gPTP |
| IEEE 802.1DG | Automotive in-vehicle Ethernet | Selects gPTP options and constraints, including time synchronization |
| IEC/IEEE 60802 | Industrial automation | Selects TSN features and gPTP options for factory networks |
| IEEE 802.1DP | Aerospace onboard Ethernet | TSN profile for aerospace networks (gPTP-based timing) |

### Design Guidelines for Robotics and Automation

1. Use hardware timestamping on every time-aware system; software timestamping cannot support sub-microsecond requirements.
2. Make every bridge on the path time-aware; a non-time-aware bridge does not forward gPTP frames and splits the synchronization tree.
3. Keep paths short and homogeneous, and place the grandmaster centrally to minimize hop count to the farthest device.
4. Choose a redundancy strategy early: BMCA reconvergence for simple systems, static roles for determinism, or hot standby with two domains for high availability.
5. Calibrate known asymmetries (long cable runs, mixed media, PHY latency) with the per-port delay asymmetry setting.
6. Raise the neighbor delay threshold for long links (for example fiber runs beyond about 160 m).
7. Avoid link-level features that change PHY latency unpredictably (energy-efficient Ethernet low-power modes, speed re-negotiation) on time-critical links, or verify their effect on accuracy.
8. Give gPTP traffic a high-priority traffic class so queueing does not delay it, following the applicable profile's requirement.
9. Let applications consume time from `CLOCK_TAI` or a dedicated PHC, and avoid stepping the system clock during operation.

### Troubleshooting

| Symptom | Likely causes |
| --- | --- |
| Port never becomes `asCapable` | No Pdelay responses (neighbor not time-aware or filtering the multicast address), delay above threshold (long link), mismatched `transportSpecific` or domain, timestamping disabled |
| Synchronization stops after a bridge is inserted | The bridge is not time-aware and drops the link-local frames |
| Constant offset with a stable servo | Uncompensated link asymmetry or a PHY latency difference |
| Offset jumps when the grandmaster changes | Different grandmaster time base; check `gmTimeBaseIndicator` and `lastGmPhaseChange` |
| Excess jitter | Short rate-ratio estimation window, software timestamping, or interference from other traffic with gPTP in a low-priority queue |
| Time differs by 37 s | UTC versus TAI mismatch between the PTP timescale and the system clock |
| Failover is slow | BMCA with long Announce timeouts; consider static roles or hot standby |

**Conclusion**

gPTP specializes IEEE 1588 for bridged IEEE 802 networks: layer-2 transport, peer-to-peer delay measurement on every link, time-aware relays that regenerate Sync messages, and a cumulative rate ratio that carries frequency information along the path. This design makes timing predictable enough to support TSN scheduling in robotics and automation. The 2020 edition and its recent amendments add multiple domains, hot standby, a YANG data model, and inclusive terminology, while ongoing work addresses fault tolerance and time integrity. Reliable results depend on hardware timestamping, time-aware devices throughout, asymmetry calibration, and a deliberate redundancy strategy.

**Related Topics**

- IEEE 1588 PTP mechanisms: BMCA, delay request-response, and transparent clocks
- Hardware timestamping and PTP Hardware Clock (PHC) architecture
- Time-Aware Shaper (IEEE 802.1Qbv) schedule synthesis and base time alignment
- Hot standby time distribution and redundant gPTP domains
- IEEE 802.1AS YANG model and centralized TSN configuration
- Time error metrics: cTE, dTE, MTIE, and TDEV
- gPTP over IEEE 802.11 (timing measurement) and other media
- Security for time synchronization: MACsec, port access control, and time integrity
- Automotive and industrial TSN profiles (IEEE 802.1DG, IEC/IEEE 60802)