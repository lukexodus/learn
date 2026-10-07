## Unidirectional Gateways and Data Diodes

### Overview

A **data diode** is a network boundary device that allows data to flow in only one direction, with the one-way property enforced by **hardware** rather than by software rules. A **unidirectional gateway** (also called a unidirectional security gateway) is a data diode combined with software that replicates data and emulates industrial or IT protocols across the one-way link, so that useful services (historian replication, log forwarding, file transfer) can still operate. The two terms are often used interchangeably, but strictly speaking the diode is the physical one-way link and the gateway is the full system built around it.

In **operational technology (OT)**, the networks that monitor and control physical processes through PLCs (Programmable Logic Controllers), RTUs, SCADA servers, and safety systems, these devices protect the most critical networks from attacks that arrive over the network. An ordinary **firewall** (a device that filters traffic between networks by policy) is bidirectional by design: every permitted path can in principle be abused in both directions, and its protection depends on correct configuration and on the absence of firewall vulnerabilities. A hardware-enforced diode removes the possibility of any packet, command, or exploit travelling from the lower-trust side to the higher-trust side across the link, regardless of how the software is configured.

**Key Points**

- The defining property is **physical one-way transfer**; a firewall rule or VLAN that merely *drops* reverse traffic is a logical control, not a unidirectional gateway in this sense.
- TCP and most industrial protocols need two-way exchanges, so gateways use **protocol break and replication**: the source talks to a send-side agent, the consumer talks to a receive-side replica, and no session spans the link.
- With no feedback channel, reliability depends on **forward error correction, redundancy, and gap detection** instead of retransmission.
- Typical uses are exporting OT telemetry and logs to enterprise or cloud systems, and, in the opposite direction, delivering files and updates into highly protected enclaves.
- They protect against inbound network attack but **not** against malicious content carried in the permitted direction, insider or physical threats, or bypass paths created around the device.

### Terminology

| Term | Meaning |
| --- | --- |
| Data diode | Physical one-way link, commonly using optical fiber with a transmitter on one side and a receiver on the other |
| Unidirectional gateway | Data diode plus software proxies that replicate data and protocols across the link |
| Send side (transmit side) | The side connected to the source network; it can transmit but not receive across the link |
| Receive side | The side connected to the destination network; it can receive but not transmit across the link |
| Protocol break | Termination of the original session at the gateway, so no end-to-end connection exists |
| Replica | A copy of the source data (for example a historian or OPC server) maintained on the receive side |
| Forward error correction (FEC) | Redundant coding that lets the receiver repair lost data without asking for retransmission |
| Zone | A group of assets with common security requirements (ISA/IEC 62443 term) |
| DMZ | A buffer network between a protected network and a less-trusted one, hosting brokered services |
| Cross-domain solution | A government term for controlled information transfer between security domains, sometimes built on diodes |

### How One-Way Transfer Is Enforced

**Optical approach.** In the most common design, the send-side device has an optical transmitter (laser or LED) connected by fiber to a photodetector on the receive side. The receive side has no transmitter connected to the link, and the send side has no receiver, so light physically cannot carry information backwards. Because the property comes from the absence of a reverse optical path, it does not depend on firmware or configuration.

**Other approaches.**

| Approach | One-way basis | Assessment |
| --- | --- | --- |
| Hardware optical diode | Transmitter-only and receiver-only optical modules, no reverse path | Strongest and most widely used for high-consequence OT |
| Electrical one-way link (for example serial or modified copper cable) | Missing return conductors | Possible at low speeds; more susceptible to tampering and electrical coupling |
| Firewall rule, ACL, or VLAN dropping reverse traffic | Software policy | Logical separation only; a configuration error or vulnerability can reopen the path |
| "Software diode" on a single host | Operating-system or driver restrictions | Depends on software integrity; not hardware-enforced |
| Air gap with manual media transfer | No network connection | Strong against network attack but introduces removable-media risk and delays |

**The TCP problem.** TCP needs acknowledgments, so a plain TCP connection cannot cross a physical diode. Gateways therefore:

1. terminate the source's session at a **send-side agent**, which acts as a server (or client) toward the source;
2. extract the data and encapsulate it into one-way messages, often over UDP-like or custom framing with **sequence numbers, checksums, and FEC**;
3. transmit across the diode;
4. have the **receive-side agent** validate and reassemble the data, then present it to consumers through a freshly originated session, typically as a replica server.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 290" width="700" height="290" role="img">
<title>Unidirectional Gateway Data Path (svg_diagram)</title>
<rect x="0" y="0" width="700" height="290" fill="#ffffff" />
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Unidirectional Gateway Data Path (svg_diagram)</text>
<rect x="20" y="70" width="140" height="100" fill="#e8f5e9" stroke="#2e7d32" />
<text x="90" y="104" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Protected OT</text>
<text x="90" y="120" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">network</text>
<text x="90" y="144" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">Historian, OPC servers</text>
<line x1="160" y1="120" x2="210" y2="120" stroke="#555555" stroke-width="2" />
<polygon points="210,120 202,116 202,124" fill="#555555" />
<rect x="210" y="80" width="110" height="80" fill="#fff8e1" stroke="#b9770e" />
<text x="265" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Send gateway</text>
<text x="265" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">proxy agents</text>
<text x="265" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">TX only</text>
<line x1="320" y1="120" x2="440" y2="120" stroke="#6a1b9a" stroke-width="3" />
<polygon points="440,120 430,115 430,125" fill="#6a1b9a" />
<text x="380" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">One-way link</text>
<rect x="440" y="80" width="110" height="80" fill="#fff8e1" stroke="#b9770e" />
<text x="495" y="108" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Receive gateway</text>
<text x="495" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">re-originates data</text>
<text x="495" y="142" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">RX only</text>
<line x1="550" y1="120" x2="590" y2="120" stroke="#555555" stroke-width="2" />
<polygon points="590,120 582,116 582,124" fill="#555555" />
<rect x="590" y="70" width="90" height="100" fill="#fdebd0" stroke="#b9770e" />
<text x="635" y="100" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Less-trusted</text>
<text x="635" y="116" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">network</text>
<text x="635" y="140" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">DMZ, IT,</text>
<text x="635" y="154" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1a1a1a">cloud</text>
<line x1="440" y1="190" x2="320" y2="190" stroke="#999999" stroke-width="2" stroke-dasharray="5,3" />
<line x1="372" y1="182" x2="388" y2="198" stroke="#c0392b" stroke-width="3" />
<line x1="372" y1="198" x2="388" y2="182" stroke="#c0392b" stroke-width="3" />
<text x="380" y="218" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">No return path</text>
<text x="380" y="232" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#c0392b">(physically absent)</text>
<text x="20" y="262" font-family="sans-serif" font-size="11" fill="#1a1a1a">Sessions terminate at each gateway: consumers talk to a replica, never to the source.</text>
<text x="20" y="278" font-family="sans-serif" font-size="11" fill="#1a1a1a">Configuration is performed locally on each side, with no remote reverse channel.</text>
</svg>

```mermaid
sequenceDiagram
    participant S as Source server
    participant TX as Send gateway
    participant L as One-way link
    participant RX as Receive gateway
    participant C as Consumer
    S->>TX: Session and data (protocol terminates here)
    TX->>L: Encapsulated frames with sequence numbers and FEC
    L->>RX: Frames, no acknowledgments possible
    RX->>RX: Check, correct, reassemble, detect gaps
    RX->>C: Replica serves data over a new session
    C->>RX: Reads the replica only
    Note over TX,RX: No path from RX or the consumer back to the source
```

### Reliability Without a Return Channel

Because the receiver cannot request retransmission, loss must be handled by design:

- **Redundant transmission**: send each message more than once.
- **Forward error correction**: erasure codes (such as Reed-Solomon) that let the receiver rebuild lost packets from the rest of a block.
- **Rate limiting and pacing**: keep the sender below what the link and receive-side processing can absorb, since overruns cause drops.
- **Sequence numbers and gap detection**: the receiver knows when data is missing and raises an alarm rather than silently presenting an incomplete replica.
- **Periodic full-state refresh**: the sender rebroadcasts complete state at intervals, so a consumer that missed updates (or joined late) recovers without asking.
- **Heartbeats**: continuous keepalive messages let the receive side distinguish "the source is quiet" from "the link is broken."

**Loss mathematics.** If each packet is lost independently with probability $p$ and every packet is sent $m$ times, the probability that a given packet is lost entirely is:

$$P_{loss} = p^{m}$$

For an erasure code with block size $n$ carrying $k$ data packets, the block is recoverable if no more than $n-k$ packets are lost. The probability that a block fails is:

$$P_{fail} = \sum_{j=n-k+1}^{n} \binom{n}{j} p^{j} (1-p)^{n-j}$$

The code rate is $r = \frac{k}{n}$, so a link of line rate $R$ carries at most $r \times R$ of useful payload before protocol overhead.

**Example**

Comparing three schemes for a block of 8 data packets at an assumed independent loss probability of 1%:

```python
from math import comb

p = 0.01          # assumed independent packet loss probability
n, k = 10, 8      # RS-style block: 10 packets carrying 8 data packets

def block_fail(p, n, k):
    # block fails if more than n-k of the n packets are lost
    return sum(comb(n, j) * p**j * (1 - p)**(n - j)
               for j in range(n - k + 1, n + 1))

none = 1 - (1 - p) ** k            # any of 8 data packets lost
rep2 = 1 - (1 - p**2) ** k         # each packet sent twice
rs   = block_fail(p, n, k)

print(f"{'scheme':<14}{'overhead':>10}{'block failure':>16}")
print(f"{'none':<14}{'0%':>10}{none:>16.2e}")
print(f"{'repeat x2':<14}{'100%':>10}{rep2:>16.2e}")
print(f"{'RS(10,8)':<14}{'25%':>10}{rs:>16.2e}")
```

**Output**

```text
scheme          overhead   block failure
none                  0%        7.73e-02
repeat x2           100%        8.00e-04
RS(10,8)             25%        1.14e-04
```

The erasure-coded scheme achieves lower failure probability than simple duplication at a quarter of the overhead. These figures assume independent losses; real links often lose packets in bursts (for example when a receive buffer overflows), which erodes the benefit, so FEC block design should consider interleaving and burst length. Treat the numbers as illustrative, not as product specifications.

### Architecture

**Components**

- **Send-side gateway** connected to the protected network, hosting connectors that act as clients or servers toward the sources.
- **One-way link**: typically optical fiber, with hardware-enforced direction.
- **Receive-side gateway** connected to the destination network, hosting replica servers or forwarders.
- **Connectors** for common data types: historian and time-series data, OPC servers, Modbus and DNP3 data, file and folder transfer, syslog, SNMP traps, database replication, email, and other protocols, depending on the product.
- **Local management** on each side, with no remote administration path crossing the diode.

**Deployment directions**

| Direction | Purpose | Example flows |
| --- | --- | --- |
| Protected network to less-trusted network (outbound) | Export monitoring data while denying inbound access | Historian replication, OPC data, syslog to SIEM, alarms, video |
| Less-trusted network to protected network (inbound) | Protect the integrity of a critical enclave while letting required content in | Antivirus signatures, patches, files, time distribution |
| Two diodes, one in each direction | Limited exchange with separate, strictly validated channels | Controlled requests or commands with content inspection on each path |

**Placement in OT architecture**

- Between the **production or control zone and the industrial DMZ** (the most common location).
- Around **safety or highest-consequence zones**, exporting status while preventing any inbound path.
- Between **remote sites** and a control center, where telemetry flows one way.
- Between OT and **cloud or IIoT analytics**, usually through a broker on the receive side.
- At **government and defense boundaries** as part of cross-domain solutions.

A **two-diode design is not equivalent to a bidirectional firewall**. The channels are independent, each carries only specified message types, and the inbound channel remains a path for malicious content that must be validated. [Inference] It is generally chosen where a narrow, well-defined request or command path is needed without exposing a general two-way connection.

### What Unidirectional Gateways Protect Against, and What They Do Not

| Protects against | Does not protect against |
| --- | --- |
| Remote command injection into the protected network across the link | Malicious or malformed data in the **permitted direction** (for example an infected file sent into a protected zone) |
| Network-borne exploitation of systems on the protected side | Compromise of the **source-side** systems and agents by someone already inside the protected network |
| Command-and-control channels from outside to inside | **Bypass paths**: dual-homed hosts, modems, USB media, wireless links, or maintenance laptops that connect around the device |
| Lateral movement from the lower-trust network into the protected network through that boundary | **Insider and physical threats**, including tampering with the gateway or its cabling |
| Misconfiguration of rules opening a reverse path (because no reverse path exists) | **Supply-chain compromise** of the gateway hardware or software |
| Dependence on firewall rule correctness for the one-way property | **Confidentiality of exported data**, since data is deliberately sent out |

**Operational limits**

- **No interactive services**: remote logins, remote control, on-demand queries to the source, and two-way protocols do not work across the link.
- **Stale or incomplete replicas**: consumers must monitor replica age and gap alarms rather than assuming freshness.
- **Remote patching of the protected side** is not possible through the outbound diode; maintenance and updates use other controlled procedures or an inbound diode.
- **Time synchronization** that depends on replies (such as standard NTP) cannot cross an outbound diode; use a local time source or a one-way time distribution.
- **Source needs for acknowledgment**: if a source requires confirmations from a remote receiver, it must be satisfied by the send-side agent instead.

### Use Cases

1. **Telemetry and historian replication**: operations and business users consume near-real-time data from a replica without any connection to the control network.
2. **Log and event forwarding**: OT syslog, alarms, and security events flow to a central SIEM.
3. **Safety-system status export**: shutdown or health information leaves a safety zone, while no inbound path exists.
4. **Inbound-only delivery**: files, antivirus definitions, and approved updates enter a protected zone, with content scanning on the receive side and a clear approval workflow.
5. **Remote-site reporting**: unmanned sites send data to a control center with no return path to the site network.
6. **Cloud analytics**: data from OT reaches cloud-based analysis through a one-way path and an outbound broker.
7. **Disaster-recovery replication** of historian or database data to a secondary site.
8. **Cross-domain transfer** in government and defense contexts.

### Design Considerations

**1. Decide direction per data flow.** Start from the question "what must leave, and what must enter?" for each flow, and replicate only the necessary data (specific tags, specific log sources). Every added flow widens the exposure on the permitted side.

**2. Check protocol and version support.** The value of a gateway depends on whether it supports the actual protocols, versions, and server types in use, and how faithfully it replicates semantics (values, timestamps, quality flags, alarms, history). Custom or proprietary protocols may require custom connectors.

**3. Size bandwidth and latency.** An estimate of the required link capacity is:

$$B = N_{tags} \times f \times s \times 8 \times \frac{1}{r}$$

where $N_{tags}$ is the number of data points, $f$ the update rate per second, $s$ the bytes per update (value, timestamp, quality, framing), and $r$ the code rate. For example, 50,000 tags updated once per second at 40 bytes each gives $50{,}000 \times 1 \times 40 \times 8 = 16$ Mbit/s of payload; with a code rate of 0.8 the link must carry about 20 Mbit/s. Also account for initial synchronization, back-fill bursts after outages, and periodic full-state refreshes.

**4. Plan for redundancy.** Use redundant gateways or links in an active-active arrangement, with the receive side deduplicating by sequence number, because failover signaling cannot cross the diode.

**5. Monitor health.** Track heartbeat status, sequence gaps, loss counters, buffer utilization, and replica age; alarm on loss of heartbeat to distinguish a quiet source from a failed link.

**6. Validate content on the receive side.** Files and complex messages, particularly in inbound deployments, still need antivirus, format checks, and quarantine before use. The diode controls direction, not content.

**7. Harden and maintain the gateways.** Each side runs software with its own attack surface; apply vendor patches through local, controlled procedures, restrict administration to local or dedicated management networks, and track vendor support lifecycles. Independent security evaluation (for example Common Criteria certification in some products and countries) may be a procurement criterion.

**8. Control the physical layer.** Label fiber direction, use tamper-evident seals, disable or remove unused interfaces, and restrict access to the gateway cabinet.

**9. Control change.** Adding a flow requires configuration on both sides, reviewed and tested with operations before activation.

**10. Preserve the isolation.** Prevent bypass: no additional network interfaces, no dual-homed hosts, no side channels, and periodic audits confirming that the only connections between the zones are the intended ones.

### Verification and Acceptance Testing

- **Direction test**: with the send side captured on a monitoring port, inject traffic from the receive side and confirm that nothing arrives; repeat for several protocols and frame types.
- **Physical inspection**: confirm that the receive-side module has no transmitter connected to the link and the send-side module has no receiver (or that the product's design guarantees this), and that cabling matches documentation.
- **Functional test**: verify each replicated flow end to end, including timestamps, quality flags, and alarms.
- **Loss test**: introduce controlled loss or overload and confirm FEC recovery, gap alarms, and recovery through full-state refresh.
- **Failover test**: remove one gateway or link and confirm continuity and deduplication.
- **Bypass audit**: scan documentation and the environment for other paths between the zones.
- **Management test**: confirm that administration works only locally on each side.

### Comparison with Related Approaches

| Approach | Direction enforcement | Interactive use | Typical position |
| --- | --- | --- | --- |
| Unidirectional gateway | Hardware | No | Highest-consequence boundaries and one-way export or import |
| Industrial firewall with deep packet inspection | Software policy plus protocol filtering | Yes | Zone and cell boundaries where two-way traffic is required |
| Stateless ACL or VLAN | Logical, weakest | Yes | Coarse separation |
| Application proxy or broker in a DMZ | Software, session break | Limited | Brokered services between IT and OT |
| Air gap with manual transfer | Physical disconnection | No | Isolated enclaves with infrequent transfers |

In practice these are combined. A common pattern is a unidirectional gateway for telemetry export from the control zone, an industrial firewall protecting the DMZ and cells, and a brokered, scanned channel for any inbound files.

### Standards and Guidance

- **NIST SP 800-82** discusses unidirectional gateways among boundary-protection options for OT.
- **ISA/IEC 62443** frameworks for zones, conduits, and restricted data flow are consistent with using a one-way conduit for high-criticality zones.
- Some sector regulations and national guidance accept unidirectional boundaries as a strong control for specific protected systems; check the rules that apply to your sector and jurisdiction.

### Worked Example: Water Utility

**Scenario.** A utility has a SCADA historian holding 12,000 tags updated every 2 seconds, plus syslog from OT servers. The corporate team needs dashboards, and the vendor supplies periodic antivirus definition files.

**Design**

1. **Outbound unidirectional gateway** from the SCADA zone to the DMZ replicates the historian tags and forwards syslog. A replica historian in the DMZ serves corporate users.
2. **Sizing**: $\frac{12{,}000}{2} = 6{,}000$ updates per second at 40 bytes gives $6{,}000 \times 40 \times 8 = 1.92$ Mbit/s; at a code rate of 0.8 the link needs about 2.4 Mbit/s, comfortably within a gigabit link, with headroom for back-fill bursts.
3. **Inbound unidirectional gateway** delivers antivirus definition files into the SCADA zone from a scanning station in the DMZ, with approval and hash verification before release.
4. **Monitoring**: heartbeat and gap alarms feed the SIEM through the outbound path; a dashboard shows replica age.
5. **Governance**: a register lists every flow, its owner, and its justification; changes require dual approval.

**Output**

| Requirement | Result |
| --- | --- |
| Corporate users see process data | Served from the DMZ replica, with no session to the control network |
| Remote exploit from corporate to SCADA | No network path exists through the outbound gateway |
| Antivirus updates for the SCADA zone | Delivered through the inbound gateway after scanning and approval |
| Link failure | Heartbeat alarm, gap detection, and refresh after recovery |
| Remote administration of SCADA servers from corporate | Not available; performed through separate controlled procedures |

### Common Pitfalls

- Treating a firewall rule or VLAN as a "software data diode" and expecting hardware-grade guarantees.
- Creating **bypass paths**: a laptop on both networks, a cellular modem, a shared management network, or an engineering workstation connected to both sides.
- Choosing a gateway without confirming **protocol and version support** for the actual systems.
- Assuming the replica is always current, with no age or gap monitoring.
- Under-sizing the link, which causes drops during bursts and back-fill.
- Forgetting that inbound diodes still carry **malicious content**, and skipping scanning and validation.
- Ignoring the need for a **local time source** and other services that normally require replies.
- Leaving gateways unpatched because they sit on a "secure" boundary.
- Replicating far more data than needed, which increases exposure and complexity.
- Discovering at an incident that there is no procedure for remote support of the protected side.

**Conclusion**

Unidirectional gateways and data diodes provide a hardware-enforced one-way boundary that removes the network path an attacker would need to reach a protected OT zone, while still allowing telemetry, logs, and files to flow where needed. Their value depends on careful selection of flows and protocols, reliable replication without a return channel, vigilance against bypass paths and malicious permitted content, and disciplined operation of the gateways themselves. They are most effective as one component of a layered design with segmentation, industrial firewalls, hardened hosts, monitoring, and tested recovery.

**Related Topics**

- Network segmentation and zones and conduits
- Industrial firewalls and deep packet inspection
- Industrial DMZ architecture and brokered services
- Secure file transfer and content scanning for OT
- OT historian and OPC replication architectures
- Forward error correction and erasure codes
- Secure remote access for OT maintenance
- Cross-domain solutions and guards
- OT security monitoring and SIEM integration
- Physical security of OT network infrastructure