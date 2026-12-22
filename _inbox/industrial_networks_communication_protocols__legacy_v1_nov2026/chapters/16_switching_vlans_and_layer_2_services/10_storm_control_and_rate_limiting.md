## Storm Control and Rate Limiting

### Overview

**Storm control** is a switch port protection feature that monitors the rate of **broadcast**, **multicast**, and **unknown unicast** traffic (collectively called BUM traffic) entering a port and, when a configured threshold is exceeded, suppresses the excess traffic or disables the port. **Rate limiting** is the broader mechanism of constraining the traffic rate of a port, a traffic class, or a flow to a configured value, using a policer or a shaper.

A **broadcast storm** occurs when broadcast, multicast, or unknown unicast frames are replicated and flooded faster than the network can absorb them. Ethernet frames carry no Time-To-Live (TTL) field, so a Layer 2 loop can circulate and multiply these frames indefinitely. Within seconds, the storm can saturate links, exhaust switch CPU and buffer resources, flush MAC tables, and starve production traffic such as cyclic I/O.

Storm control is a **damage-limiting** safeguard. It does not remove the cause of a storm (a loop, a faulty network interface card, a misconfigured device, or a malicious host). It bounds the impact while the cause is found.

**Key Points**

- Storm control applies to BUM traffic only. Known unicast traffic is not affected by storm control thresholds on most platforms.
- Storm control is a last line of defense. Loop prevention (spanning tree, BPDU Guard, ring protocols) is the primary protection.
- Industrial networks use multicast and broadcast legitimately (PROFINET discovery, EtherNet/IP implicit I/O multicast, ARP, DHCP). Thresholds set too low cause outages of valid traffic.
- Threshold semantics, units, defaults, and actions are vendor-specific. No IEEE standard defines storm control behavior.

### Traffic Types Covered

| Traffic Type | Destination MAC | Typical Legitimate Sources in Industrial Networks |
| --- | --- | --- |
| **Broadcast** | `FF:FF:FF:FF:FF:FF` | ARP, DHCP, PROFINET DCP identify requests, NetBIOS, some legacy protocols |
| **Multicast** | Group bit set (least significant bit of the first octet is 1) | EtherNet/IP implicit I/O, PROFINET RT multicast, IEEE 1588 PTP, LLDP, GOOSE (IEC 61850), mDNS |
| **Unknown unicast** | Unicast address absent from the MAC table | Traffic to devices that aged out of the table, or flooding after a topology change |
| **Known unicast** | Unicast address present in the MAC table | Most process traffic (typically excluded from storm control) |

Note that some platforms count **all multicast**, including control-plane multicast such as BPDUs, LLDP, and PTP, against the multicast threshold, while others exclude Layer 2 control protocols. Verify behavior on the actual device.

### Causes of Storms

| Cause | Mechanism |
| --- | --- |
| **Bridging loop** | Redundant paths without working loop prevention replicate flooded frames continuously |
| **Failed or absent spanning tree** | Spanning tree disabled, misconfigured, or blocked by BPDU Filter |
| **Looped patch cable** | Both ends of a cable plugged into the same switch or into an unmanaged switch |
| **Unmanaged switch loop** | Unmanaged switches generally do not run spanning tree and do not forward BPDUs in a way that protects the topology |
| **Faulty NIC or device firmware** | A malfunctioning device transmitting continuous broadcast or multicast |
| **Multicast without snooping** | Without IGMP snooping, multicast floods every port in the VLAN |
| **MAC table flush** | Repeated topology changes flush MAC tables, turning known unicast into unknown unicast flooding |
| **Malicious traffic** | ARP flooding, DHCP starvation, or deliberate broadcast generation |
| **Misconfigured protocol** | Duplicate IP addresses, redundancy protocol misconfiguration, or discovery loops |

```mermaid
flowchart TD
    A[Frame arrives at ingress port] --> B{Frame type}
    B -- Known unicast --> C[Forward normally]
    B -- Broadcast --> D[Broadcast counter]
    B -- Multicast --> E[Multicast counter]
    B -- Unknown unicast --> F[Unknown unicast counter]
    D --> G{Rate above threshold?}
    E --> G
    F --> G
    G -- No --> H[Flood or forward normally]
    G -- Yes --> I{Configured action}
    I -- Suppress --> J[Drop excess frames, port stays up]
    I -- Shutdown --> K[Disable port, log event]
    I -- Trap --> L[Send SNMP trap or syslog, optional drop]
```

### Threshold Measurement Methods

Platforms express the storm control threshold in one of several ways.

| Method | Meaning | Notes |
| --- | --- | --- |
| **Percentage of link bandwidth** | Percent of port speed (for example 1.00 to 100.00 percent) | Common on Cisco-style and many industrial switches |
| **Packets per second (pps)** | Frames per second admitted | Independent of frame size and port speed |
| **Bits per second (bps/kbps)** | Rate in bits per second | Sensitive to frame size mix |
| **Rising and falling thresholds** | Action begins above the rising value and ends below the falling value | Provides hysteresis to avoid flapping |

For a percentage threshold $p$ on a port of speed $R$ bits/s, the admitted BUM rate is:

$$R_{allowed} = \frac{p}{100} \times R$$

For example, 5 percent of a 100 Mbit/s port allows $0.05 \times 100\ \text{Mbit/s} = 5\ \text{Mbit/s}$ of the monitored traffic type. At 1 Gbit/s, 5 percent is $50\ \text{Mbit/s}$.

To convert a rate into frames per second for a given frame size $L$ bytes, including 8 bytes of preamble/SFD and 12 bytes of inter-frame gap (20 bytes of overhead):

$$\text{pps} = \frac{R}{(L + 20) \times 8}$$

For minimum-size 64-byte frames at 100 Mbit/s:

$$\text{pps}_{max} = \frac{100 \times 10^{6}}{(64 + 20) \times 8} \approx 148{,}810\ \text{frames/s}$$

At 1 Gbit/s the figure is approximately $1{,}488{,}095$ frames/s. Percentage-based thresholds can behave differently with small versus large frames. Some platforms measure the percentage by bytes and others by packets, so confirm which.

### Monitoring Interval and Hysteresis

Storm control evaluates the rate over a **sampling interval** (platform-dependent, often around one second). Short bursts that average below the threshold over the interval are admitted, which matters for bursty industrial traffic.

| Parameter | Effect |
| --- | --- |
| **Sampling interval** | A longer interval smooths bursts but reacts more slowly |
| **Rising threshold** | Level at which suppression or shutdown starts |
| **Falling threshold** | Level below which normal forwarding resumes (hysteresis) |
| **Burst tolerance** | Some platforms use a token bucket, which allows short bursts above the average rate |

### Actions on Threshold Violation

| Action | Behavior | Industrial Consideration |
| --- | --- | --- |
| **Suppress (drop excess)** | The switch drops BUM frames above the threshold for the remainder of the interval, and the port stays up | Preferred for ports carrying legitimate production traffic, because the device stays connected |
| **Shutdown (error-disable)** | The port is disabled until manual or timed recovery | Suitable for edge ports where a storm indicates a fault, but a shutdown interrupts the connected device |
| **Trap or log only** | An SNMP trap or syslog message is generated | Useful for baselining before enforcement |
| **Combination** | Suppress and notify, or shutdown and notify | Typical production policy |

**Key Points**

- Suppression leaves the port up but silently discards legitimate BUM frames above the threshold. Applications such as ARP resolution or PROFINET discovery may fail intermittently during a storm.
- Shutdown on an inter-switch link can partition the network. Apply shutdown actions carefully, typically on edge ports rather than uplinks.
- Auto-recovery after shutdown re-enables the port after an interval (for example 300 seconds). If the storm source remains, the port cycles between enabled and disabled states.

### Rate Limiting: Policing and Shaping

Storm control is a specialized form of rate limiting. General rate limiting uses two main mechanisms.

| Mechanism | Behavior | Effect on Excess Traffic |
| --- | --- | --- |
| **Policing** | Measures the rate and drops or re-marks traffic above the limit | Excess frames are dropped immediately, no buffering |
| **Shaping** | Buffers excess traffic and releases it at the configured rate | Smooths bursts, adds delay, and drops only when the buffer overflows |

#### Token Bucket Model

Most policers use a **token bucket**, defined by the committed information rate (CIR) and committed burst size (CBS).

- Tokens are added at rate $CIR$ (bytes per second).
- The bucket holds at most $CBS$ bytes.
- A frame of length $L$ conforms if at least $L$ tokens are available, and it consumes $L$ tokens. Otherwise it is non-conforming and is dropped, marked, or queued, depending on the mechanism.

The maximum traffic admitted over an interval $T$ is bounded by:

$$B_{max}(T) = CBS + CIR \times T$$

For example, with $CIR = 1\ \text{Mbit/s}$ and $CBS = 10\ \text{kB}$, the policer admits at most $80{,}000 + 1{,}000{,}000 \times T$ bits in any interval of length $T$ seconds. Over one second that is $1.08\ \text{Mbit}$.

A **two-rate three-color marker** (trTCM, RFC 2698) adds a peak rate and peak burst size, classifying frames as green (conforming), yellow (exceeding), or red (violating).

#### Types of Rate Limits on a Switch

| Type | Scope | Typical Use |
| --- | --- | --- |
| **Storm control** | Per port, per BUM traffic type | Limit flooding impact |
| **Ingress rate limit** | Per port, all or classified traffic | Restrict an untrusted device or contractor port |
| **Egress rate limit / shaper** | Per port or per queue | Match a slower downstream link, or reserve bandwidth |
| **Class-based policing** | Per traffic class (PCP, DSCP, ACL match) | Protect high-priority queues from unbounded sources |
| **Per-stream policing (IEEE 802.1Qci)** | Per TSN stream | Enforce stream reservations in Time-Sensitive Networking |
| **Control-plane policing (CoPP)** | Traffic punted to the switch CPU | Protect the management plane from overload |
| **Broadcast domain limits** | VLAN size and segmentation | Reduce the reach of a storm |

### Related Mechanisms That Reduce Storms

| Mechanism | Role |
| --- | --- |
| **Spanning tree (RSTP/MSTP) with BPDU Guard** | Prevents and detects loops |
| **Loop protection or loop detection** | Vendor feature that sends probe frames and disables a port when its own probe returns |
| **IGMP snooping and querier** | Restricts multicast to ports with interested receivers instead of flooding the VLAN |
| **MLD snooping** | IPv6 equivalent of IGMP snooping |
| **VLAN segmentation** | Contains broadcast domains so a storm affects only one VLAN |
| **MAC address limiting and port security** | Limits the number of learned addresses and constrains unknown unicast behavior |
| **Unknown unicast flooding block** | Some platforms can block unknown unicast and multicast on specific ports |
| **Dynamic ARP Inspection and DHCP snooping** | Limit ARP and DHCP abuse |
| **Ring redundancy protocols (MRP, DLR)** | Provide a defined blocked point in ring topologies |

### Designing Thresholds for Industrial Networks

#### Baseline First

1. **Measure normal BUM rates** per port and per VLAN during typical operation, including startup, shift change, and maintenance activities such as firmware downloads or device scans.
2. **Record peak values** and add a margin. A common starting approach is a threshold at a multiple of the observed peak, validated against test conditions. [Inference: the appropriate multiple depends on the network and process tolerance.]
3. **Run in monitor-only (trap or log) mode** where supported, and review events before enabling enforcement.

#### Sample Threshold Approach

| Port Role | Broadcast | Multicast | Unknown Unicast | Action |
| --- | --- | --- | --- | --- |
| Device-facing (PLC, drive, HMI) | Low (for example 1 to 5 percent) | Based on protocol needs | Low | Suppress, and trap |
| Device sending legitimate multicast (EtherNet/IP I/O producer, PTP master) | Low | Higher or exempt, with IGMP snooping enabled | Low | Suppress, and trap |
| Uplink or inter-switch link | Higher | Higher | Higher | Suppress only, avoid shutdown |
| Port to untrusted vendor equipment | Very low | Very low | Very low | Shutdown or tight suppress |
| Monitor (mirror) destination port | Not applicable | Not applicable | Not applicable | Not applicable |

These values are **design examples** and not normative. They must be tuned to the measured traffic.

#### Worked Example: Percentage Threshold on a 100 Mbit/s Port

A drive controller on a 100 Mbit/s port sends occasional discovery broadcasts. Measurement shows a peak of 0.4 Mbit/s of broadcast traffic. The engineer sets a 2 percent broadcast threshold:

$$R_{allowed} = 0.02 \times 100\ \text{Mbit/s} = 2\ \text{Mbit/s}$$

This is five times the observed peak, so normal operation is unaffected. A fault that makes the device transmit continuous 64-byte broadcasts would attempt up to roughly $148{,}810$ frames/s (about 100 Mbit/s on the wire), and the threshold admits only $2\ \text{Mbit/s} / ((64+20) \times 8\ \text{bits}) \approx 2{,}976$ frames/s of that, so the storm is limited to about 2 percent of link capacity.

For the same percentage on a 1 Gbit/s uplink, the allowed rate would be $20\ \text{Mbit/s}$, which is ten times larger. Thresholds therefore need adjusting when port speed changes.

### Multicast and Industrial Protocol Considerations

| Protocol or Service | Storm Control Consideration |
| --- | --- |
| **EtherNet/IP implicit I/O** | UDP multicast on port 2222. Multicast volume scales with the number of producers and consumers. Without IGMP snooping, it floods the VLAN and can trigger multicast storm control |
| **PROFINET RT** | Cyclic RT frames are normally unicast. Discovery uses DCP multicast (identify requests). Alarm and discovery traffic must not be suppressed by a threshold that is too low |
| **PROFINET IRT / TSN** | Scheduled traffic is deterministic. Apply rate limits and policing carefully so scheduled streams are not affected |
| **IEEE 1588 PTP / 802.1AS** | Multicast timing frames. Suppression introduces timing errors, so exempt or set thresholds well above PTP's rate |
| **IEC 61850 GOOSE / SV** | Layer 2 multicast with very low latency requirements. Burst behavior during events is high, so thresholds must tolerate event bursts |
| **Modbus TCP, OPC UA** | Unicast TCP. Not normally affected by storm control |
| **ARP / DHCP** | Broadcast. A small threshold usually suffices, but mass startup after a power restoration can cause a burst of ARP and DHCP requests |
| **LLDP, LACP, BPDUs** | Layer 2 control multicast. Verify whether the platform counts them toward the multicast threshold |

**Key Points**

- A multicast storm control threshold set for a network that uses IGMP snooping may be wrong for one that floods multicast. Align the two features.
- After a power outage, many devices start simultaneously. The resulting burst of ARP, DHCP, and discovery frames can briefly exceed a tight broadcast threshold, and devices may fail to obtain addresses. Test startup behavior.
- Event-driven protocols such as GOOSE produce short, intense bursts. Use burst-tolerant policing and test with realistic event scenarios.

### Configuration Examples

Syntax varies by vendor and software release. These examples illustrate intent and must be adapted to the platform in use.

#### Cisco-Style CLI Illustration (Storm Control)

```text
interface GigabitEthernet1/0/10
 description PLC-Line1
 switchport mode access
 switchport access vlan 10
 spanning-tree portfast
 spanning-tree bpduguard enable
 ! Percentage thresholds: rising level, optional falling level
 storm-control broadcast level 2.00 1.00
 storm-control multicast level 5.00 2.50
 storm-control unicast level 5.00 2.50
 ! Action when exceeded: shutdown the port, or send a trap
 storm-control action shutdown
 ! storm-control action trap

! Automatic recovery for storm-control shutdowns
errdisable recovery cause storm-control
errdisable recovery interval 300
```

```text
show storm-control
show storm-control GigabitEthernet1/0/10 broadcast
show interfaces status err-disabled
```

**Output** (illustrative, abbreviated):

```text
Interface  Filter State   Upper        Lower        Current
---------  -------------  -----------  -----------  -------
Gi1/0/10   Forwarding     2.00%        1.00%        0.04%
```

An example log message when the threshold is exceeded and the shutdown action is configured:

```text
%STORM_CONTROL-3-SHUTDOWN: A packet storm was detected on Gi1/0/10. The interface has been disabled.
```

#### Packets-per-Second Style (Generic)

```text
interface 1/5
 storm-control broadcast pps 500
 storm-control multicast pps 2000
 storm-control unknown-unicast pps 500
 storm-control action drop
```

#### Generic Industrial Managed Switch Parameters

```text
port 1/5: ingress broadcast limit        = 2 percent
port 1/5: ingress multicast limit        = 5 percent
port 1/5: ingress unknown unicast limit  = 2 percent
port 1/5: action                         = drop and send trap
port 1/1: (uplink) broadcast limit       = 10 percent, action = drop only
```

#### Ingress and Egress Rate Limiting (Illustration)

```text
! Ingress policer on an untrusted contractor port
policy-map POLICE-CONTRACTOR
 class class-default
  police cir 10000000 bc 125000 conform-action transmit exceed-action drop

interface GigabitEthernet1/0/20
 service-policy input POLICE-CONTRACTOR

! Egress shaper toward a 100 Mbit/s radio link
policy-map SHAPE-RADIO
 class class-default
  shape average 100000000

interface GigabitEthernet1/0/24
 service-policy output SHAPE-RADIO
```

#### Linux: Rate Limiting with `tc`

```bash
# Token bucket filter (egress shaping): 10 Mbit/s with a 32 kB burst and 400 ms max latency
tc qdisc add dev eth0 root tbf rate 10mbit burst 32kbit latency 400ms

# Ingress policing: drop traffic above 10 Mbit/s
tc qdisc add dev eth0 handle ffff: ingress
tc filter add dev eth0 parent ffff: protocol all prio 1 u32 \
    match u32 0 0 police rate 10mbit burst 100k drop flowid :1

# Limit broadcast frames only (destination FF:FF:FF:FF:FF:FF) to 1 Mbit/s
tc filter add dev eth0 parent ffff: protocol all prio 2 u32 \
    match u16 0xffff 0xffff at -14 \
    match u32 0xffffffff 0xffffffff at -12 \
    police rate 1mbit burst 20k drop flowid :1

# Inspect and clean up
tc -s qdisc show dev eth0
tc -s filter show dev eth0 parent ffff:
tc qdisc del dev eth0 root
tc qdisc del dev eth0 ingress
```

The broadcast match offsets depend on how `tc` anchors the packet data on the interface and driver, so verify them with test traffic before relying on them. [Unverified]

#### Linux: Dropping Unwanted Broadcast with `nftables`

```bash
# Rate-limit ARP broadcasts arriving on a bridge to 100 per second
nft add table bridge filter
nft add chain bridge filter forward '{ type filter hook forward priority 0 ; }'
nft add rule bridge filter forward ether daddr ff:ff:ff:ff:ff:ff \
    limit rate over 100/second drop
```

### Verification and Testing

#### Generating Test Traffic

Test thresholds in a maintenance window or on an isolated test segment.

```bash
# Broadcast ping to generate broadcast traffic (use a lab network)
ping -b -s 1000 -i 0.001 192.168.10.255

# Scapy: send a controlled stream of broadcast frames
python3 - <<'EOF'
from scapy.all import Ether, Raw, sendp
frame = Ether(dst="ff:ff:ff:ff:ff:ff") / Raw(load=b"\x00" * 100)
sendp(frame, iface="eth0", count=5000, inter=0.0005, verbose=False)
EOF
```

#### Observing Results

```bash
# Per-interface counters on a Linux host (shows broadcast/multicast received)
ip -s link show eth0
ethtool -S eth0 | grep -i -E 'bcast|mcast|broadcast|multicast'

# tcpdump: count broadcast frames per second
sudo tcpdump -nn -e -i eth0 ether broadcast
```

On the switch, review per-port broadcast and multicast counters, storm control state, and the event log. Many platforms expose SNMP counters such as `ifInBroadcastPkts` and `ifInMulticastPkts` (IF-MIB), which can be polled and graphed to establish baselines.

### Troubleshooting

| Symptom | Likely Cause | Action |
| --- | --- | --- |
| Port suddenly error-disabled with a storm message | Threshold exceeded by a loop, faulty device, or legitimate burst | Check the logs, identify the source with port counters and a mirror capture, remove the cause, then re-enable the port |
| Devices intermittently lose discovery or ARP responses | Broadcast threshold too low, so legitimate frames are dropped | Review counters, raise the threshold, and baseline traffic |
| Multicast streams (EtherNet/IP I/O) drop out | Multicast threshold too low, or IGMP snooping missing so multicast floods | Enable IGMP snooping and a querier, then retune the threshold |
| PTP accuracy degrades | Multicast suppression drops timing frames | Exempt or raise the multicast limit for PTP ports |
| Storm continues after enabling storm control | Storm is known unicast, or the platform does not include the traffic type | Verify which traffic types are monitored, and add loop protection |
| Network collapses despite thresholds | Storm control bounds each port, but a loop across many ports still saturates the aggregate | Find and remove the loop, check spanning tree, and enable BPDU Guard and loop protection |
| High switch CPU during storm | Control-plane traffic overwhelms the CPU | Enable control-plane policing and storm control on affected ports |
| Port repeatedly flaps between enabled and disabled | Auto-recovery re-enables a port that still has the storm source | Increase the recovery interval, or disable auto-recovery and fix the source |
| Threshold has different effect after a speed change | Percentage threshold scales with port speed | Recalculate thresholds after speed or uplink changes |
| Unexpected suppression of LACP or BPDUs | Layer 2 control multicast counted in the multicast threshold | Check platform documentation and adjust the threshold or exemptions |

#### Locating the Storm Source

1. Identify ports whose broadcast or multicast counters are rising fastest.
2. Follow the trail upstream: the ingress port with the highest rate points toward the source. In a loop, several ports show high rates, so compare timestamps and counters.
3. Check recent changes: a new switch, a patch cable, or a spanning tree event.
4. Capture from a mirror port to inspect the repeated frames (source MAC, destination, EtherType).
5. Disconnect suspect links one at a time, starting with the most recently changed.

### Best Practices for Industrial Networks

1. **Layer the defenses.** Combine loop prevention (RSTP/MSTP, BPDU Guard, loop detection), IGMP snooping, VLAN segmentation, and storm control. No single mechanism is sufficient.
2. **Baseline before enforcing.** Measure BUM traffic and use monitor-only mode where available.
3. **Apply per-port-role policies.** Use tight limits on device-facing ports and moderate limits on uplinks.
4. **Prefer suppression on uplinks and shutdown only on edge ports.** Shutting down a trunk can isolate an entire cell.
5. **Account for multicast needs.** Pair multicast limits with IGMP snooping, and size thresholds for the actual producer count.
6. **Protect critical timing and event traffic.** Exempt or generously size limits for PTP, GOOSE, and scheduled TSN streams.
7. **Recalculate after changes.** Revisit thresholds whenever port speeds, device counts, or protocols change.
8. **Monitor and alert.** Poll interface counters through SNMP, collect syslog events, and alert on storm control actions.
9. **Document the policy.** Record thresholds, actions, exemptions, and recovery behavior for each port class.
10. **Test failure scenarios.** Verify behavior with a deliberate loop in a lab, a mass power-up, and a burst of legitimate events, since behavior varies by vendor, model, and firmware.

**Conclusion**

Storm control and rate limiting bound the damage that excessive broadcast, multicast, and unknown unicast traffic can do in a switched industrial network. Storm control gives per-port, per-traffic-type thresholds with suppress, shutdown, or notify actions, while general policing and shaping control traffic rates by port, class, or stream. Effective use depends on measured baselines, thresholds matched to port role and speed, awareness of legitimate multicast and event bursts, and layered protection with spanning tree, BPDU Guard, IGMP snooping, and segmentation. These features limit the impact of a fault but do not remove its cause, so monitoring and rapid source identification remain essential. Because threshold units, defaults, and actions differ by platform, validate behavior on the actual hardware during commissioning.

**Related Topics**

- Spanning tree family: STP, RSTP, and MSTP
- BPDU Guard, Root Guard, and loop detection
- IGMP snooping, MLD snooping, and multicast querier design
- VLAN segmentation and broadcast domain sizing
- Quality of Service: PCP, DSCP, queuing, and scheduling
- IEEE 802.1Qci per-stream filtering and policing
- Control-plane policing and management plane protection
- Port security, DHCP snooping, and Dynamic ARP Inspection
- SNMP monitoring of interface counters and syslog event handling
- Ring redundancy protocols: MRP, DLR, and seamless redundancy (PRP/HSR)