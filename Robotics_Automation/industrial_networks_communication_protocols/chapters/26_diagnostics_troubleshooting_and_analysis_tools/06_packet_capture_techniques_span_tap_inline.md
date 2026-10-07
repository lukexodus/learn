## Packet Capture Techniques (SPAN, TAP, Inline)

### Overview

Packet capture techniques determine how a monitoring or analysis tool actually gains access to network traffic — the mechanical "how" underlying every protocol analysis and security monitoring activity covered throughout this chapter and the preceding Network Management and Monitoring chapter. The three primary techniques — SPAN/mirror ports, network TAPs, and inline placement — differ significantly in fidelity, risk profile, and operational impact, making the choice of capture method itself an important design decision in ICS environments where availability is paramount.

### The Three Core Techniques

```mermaid
flowchart TD
    A[Need to Capture Network Traffic] --> B{Capture Method}
    B --> C[SPAN/Mirror Port]
    B --> D[Network TAP]
    B --> E[Inline Placement]
    C --> C1[Switch copies traffic to monitor port]
    D --> D1[Dedicated hardware splits/copies signal]
    E --> E1[Capture device sits directly in traffic path]
    C1 --> F[Passive - no path disruption]
    D1 --> F
    E1 --> G[Active - traffic flows through device]
```

### SPAN / Mirror Ports

**Key Points**

- **Mechanism**: A switch feature (Switched Port Analyzer, or "mirror port" in non-Cisco terminology) configured to copy traffic from one or more source ports/VLANs to a designated destination port, where a capture device (running Wireshark, per Wireshark for Industrial Protocols, or a passive monitoring sensor) is connected.
- **Zero physical topology change**: Because SPAN is a software/configuration feature on an existing switch, no new hardware needs to be inserted into the traffic path — the technique favored throughout this material's passive-first reconnaissance guidance (established under Security Auditing and Penetration Testing in ICS Environments) precisely because it introduces no new physical point of failure.
- **Oversubscription risk**: A switch's internal mirroring capacity is finite; mirroring multiple high-traffic source ports to a single destination port can exceed that port's bandwidth capacity, causing the switch to silently drop mirrored frames — meaning a SPAN-based capture can have **gaps that are not obvious to the analyst**, a significant limitation when forensic completeness matters.
- **CPU/switch resource impact**: On some switch models, SPAN configuration consumes shared switching resources, and sustained high-volume mirroring could, in principle, affect the switch's primary forwarding performance — a consideration meriting evaluation against the specific switch model's documented capability before deploying extensive mirroring on a critical production switch.
- **Error/malformed frame handling**: Some switch SPAN implementations do not faithfully mirror certain error conditions (e.g., frames with CRC errors may be dropped rather than mirrored), which can limit visibility precisely when physical-layer fault diagnosis (per Physical Layer Troubleshooting and Cable Testers) depends on seeing exactly what's happening at the frame level.
- **Common ICS use case**: The default, lowest-risk choice for most troubleshooting and security monitoring scenarios on existing production switches, given its lack of physical intrusion into the traffic path.

### Network TAPs (Test Access Points)

**Key Points**

- **Mechanism**: A dedicated hardware device physically inserted into the cable path between two network devices, which passively copies (or, for optical, physically splits) the signal to a monitoring port without participating in the forwarding/switching logic itself.
- **Full-fidelity capture**: Unlike SPAN, a properly specified TAP captures every bit on the wire, including physical-layer errors and frames a switch's SPAN implementation might drop or deprioritize — providing a more complete and forensically reliable capture, particularly valuable when investigating subtle physical-layer issues (per Physical Layer Troubleshooting and Cable Testers) or when an investigation's findings may need to withstand scrutiny (e.g., supporting the kind of audit evidence discussed under Security Auditing and Penetration Testing in ICS Environments).
- **No bandwidth oversubscription risk**: Because a TAP (particularly a full-duplex TAP with separate monitor ports for each direction) dedicates capture capacity to the single link it's inserted on, it avoids the multi-source oversubscription risk inherent to SPAN.
- **Physical insertion required**: Deploying a TAP requires physically breaking the link to insert the device — a brief, planned interruption to that specific link, which for a production ICS link means this insertion itself requires change-control scheduling (per the maintenance-window discipline established under Configuration Management and Backup) even though the TAP's ongoing operation afterward is passive.
- **Fail-safe/fail-open design**: Quality network TAPs are specifically engineered to maintain the link's pass-through functionality even if the TAP itself loses power or fails — critical for ICS deployment, since a TAP that could take down the monitored link on its own failure would introduce an unacceptable new availability risk onto a control path. [Inference] This fail-open property should be explicitly verified against vendor specifications before deploying a TAP on any critical control path, rather than assumed as a universal characteristic of all TAP products.
- **Aggregation/regeneration TAPs**: Some TAP products can aggregate multiple monitored links into a single analysis feed, or regenerate (duplicate) a single captured feed to multiple analysis tools simultaneously — useful when both a security monitoring platform and an ad hoc troubleshooting capture need access to the same traffic.
- **Common ICS use case**: Preferred over SPAN for permanent, mission-critical monitoring deployments (e.g., a continuously operating OT-specialized passive monitoring platform, as referenced under Network Monitoring Systems and Dashboards) where capture completeness and independence from switch configuration/resource constraints matter more than the minor inconvenience of initial physical installation.

### Inline Placement

**Key Points**

- **Mechanism**: Unlike SPAN and TAP (both passive, observing a copy of traffic), an inline device sits directly in the traffic's actual path — all traffic physically passes through the device itself, which can then inspect, and in some implementations actively block or modify, traffic in real time.
- **Active capability, active risk**: Because an inline device is part of the actual forwarding path, its failure, misconfiguration, or performance limitation can directly disrupt or block legitimate traffic — fundamentally different risk profile from the passive techniques above, and a primary reason inline deployment is approached with particular caution in availability-first ICS environments.
- **Primary use case — active prevention, not just observation**: Inline deployment is typically chosen specifically when the device needs to *act* on traffic in real time (e.g., an inline intrusion prevention system capable of blocking a detected malicious flow), rather than purely for passive visibility — if the goal is only observation, SPAN or TAP achieves that with substantially lower availability risk.
- **Latency introduction**: Any inline device adds at least some processing latency to every packet traversing it — a relevant consideration for latency-sensitive control traffic (per the latency/jitter KPIs discussed under Key Performance Indicators for Industrial Networks), where even small added delay could matter for tightly timed control loops.
- **Bypass/fail-open hardware considerations**: Similar to TAP fail-open design, inline security appliances intended for critical-path deployment often include a hardware bypass capability that allows traffic to continue flowing directly through the physical link if the inline device itself fails or loses power — without this capability, the inline device becomes a new single point of failure on a path that, per the availability-first priority established throughout this material, may be unacceptable for most OT control paths.
- **Change-control weight**: Given its direct participation in the traffic path, inline deployment (and any subsequent configuration change to an inline device) warrants the full rigor of the Management of Change process referenced throughout this material — materially more scrutiny than deploying a passive SPAN or TAP capture.

### Comparative Summary

| Attribute | SPAN/Mirror | Network TAP | Inline |
| --- | --- | --- | --- |
| Traffic path impact | None (copy only) | None in normal operation (passive copy) | Direct (traffic flows through device) |
| Capture completeness | Can drop frames under oversubscription or certain error conditions | Full-fidelity, including physical-layer errors | Full visibility, since device sees every packet directly |
| Physical installation | No new hardware; switch configuration only | Requires brief link interruption to insert | Requires brief link interruption to insert |
| Failure risk to monitored link | None (switch continues forwarding normally) | Low, if TAP is fail-open by design | Potentially high without hardware bypass capability |
| Typical ICS use case | Ad hoc troubleshooting, flexible ongoing monitoring | Permanent, mission-critical passive monitoring | Active prevention (IPS) where blocking capability is the actual requirement |
| Change-control weight | Low (configuration-only change) | Moderate (physical insertion, otherwise passive) | High (ongoing participation in traffic path) |

### Selecting a Capture Technique for a Given Scenario

**Key Points**

- **Ad hoc troubleshooting investigation**: SPAN is typically the fastest and lowest-risk option — most managed industrial switches already support it, requiring only configuration rather than physical change, aligning with the "smallest, least disruptive test" principle from Structured Troubleshooting Methodology.
- **Permanent security/operational monitoring on a critical link**: A TAP is often preferred over a permanently configured SPAN session, since it guarantees capture completeness independent of switch load and doesn't consume ongoing switch mirroring resources that might otherwise be needed for other diagnostic purposes.
- **Active threat prevention requirement**: Only inline deployment provides the ability to actually block malicious or anomalous traffic in real time — but this capability should be deployed only where the organization has specifically assessed and accepted the associated availability risk, with hardware bypass as a near-mandatory safeguard on any ICS critical path.
- **Formal audit/forensic evidence needs**: Where captured traffic may need to withstand scrutiny as audit evidence (per Security Auditing and Penetration Testing in ICS Environments) or support a regulatory incident report (per Regulatory Compliance), a TAP's full-fidelity, drop-resistant capture is generally preferable to SPAN's potential for silent, undocumented gaps.

### Worked Example: Choosing a Capture Method for Continuous OT Monitoring

**Example**

A plant evaluates how to deploy a continuous passive monitoring platform (per Network Monitoring Systems and Dashboards) on the critical link between the Industrial DMZ and the Level 3 operations network.

1. **Initial approach considered**: SPAN configuration on the existing DMZ firewall/switch — attractive for its zero-hardware-change simplicity.
2. **Risk assessment**: The team notes this link already carries substantial aggregate traffic from multiple Level 2 segments feeding upward, raising concern about SPAN oversubscription silently dropping frames during peak periods — precisely when a security-relevant event might also be most likely to occur.
3. **Decision**: Given the link's criticality and the stated goal of continuous, forensically reliable monitoring (rather than occasional troubleshooting), the team selects a fail-open network TAP instead, scheduling its physical insertion during a planned maintenance window (per Configuration Management and Backup change-control practice) despite the brief associated interruption.
4. **Outcome**: The TAP provides full-fidelity capture feeding the OT monitoring platform continuously, with the fail-open hardware design verified against vendor specification to confirm the link itself remains unaffected even in the event of TAP power loss — directly addressing the single-point-of-failure concern that would have been unacceptable on this critical path.

### Conclusion

SPAN, TAP, and inline capture techniques offer progressively greater traffic-path involvement — from SPAN's pure configuration-based copy, through TAP's dedicated passive hardware, to inline's direct participation in the forwarding path — with correspondingly different trade-offs between capture fidelity, deployment simplicity, and availability risk. In ICS environments, this choice should be deliberate rather than default: SPAN serves most ad hoc troubleshooting needs well, TAPs are generally preferred for permanent critical-path monitoring given their completeness and independence from switch resource constraints, and inline deployment should be reserved specifically for scenarios requiring active traffic blocking, with hardware bypass capability treated as a near-mandatory safeguard given the availability-first priority established throughout this material.

**Next Steps / Related Topics**

- Wireshark for Industrial Protocols (the typical analysis tool consuming SPAN/TAP-captured traffic)
- Security Auditing and Penetration Testing in ICS Environments (passive capture methodology for security assessment)
- Protocol Analyzers and Bus Monitors (general analysis discipline applied once traffic is captured)
- Network Monitoring Systems and Dashboards (continuous platforms typically fed via TAP for critical links)
- Structured Troubleshooting Methodology (choosing capture technique as part of the information-gathering step)
- Intrusion prevention system (IPS) deployment architecture and hardware bypass design