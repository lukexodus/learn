## Intrusion Detection and Anomaly Detection for OT Networks


### Overview

Intrusion detection and anomaly detection for OT networks provide the visibility layer that complements preventive controls such as segmentation, firewalls, and access control. Where a firewall enforces what traffic is permitted at a conduit, detection systems observe what is actually happening across the network and identify activity that may indicate compromise, misconfiguration, or an operational fault—closing the gap for threats that bypass or originate inside preventive boundaries. OT-specific detection differs meaningfully from IT intrusion detection because it must understand industrial protocol semantics and the physical process context, rather than relying solely on signatures and traffic patterns developed for enterprise IT environments.

### Why Standard IT Intrusion Detection Falls Short in OT

**Key Points**

- Conventional IT intrusion detection systems (IDS) are built around signatures and behavioral baselines derived from enterprise traffic patterns (web, email, standard application protocols); they generally lack native understanding of industrial protocols such as Modbus, DNP3, EtherNet/IP, or PROFINET, and cannot distinguish a legitimate engineering write command from a malicious one at the protocol semantic level.
- OT networks exhibit highly repetitive, predictable traffic patterns (the same PLC polling the same I/O at the same interval, day after day) which is actually an advantage for anomaly detection—deviations from this baseline are often more starkly identifiable than in the more variable traffic patterns typical of IT networks, provided the detection tool is built to recognize OT-specific baselines rather than IT-oriented ones.
- Active scanning techniques common in IT vulnerability assessment and some IDS deployment models can destabilize sensitive legacy OT devices not designed to handle unexpected or high-volume network probing, meaning OT detection is generally implemented passively (via traffic monitoring/mirroring) rather than through active network scanning.

### Passive Network Monitoring Architecture

**Key Points**

- OT intrusion/anomaly detection systems are typically deployed passively, receiving a copy of network traffic via a **SPAN port (switch port mirroring)** or a **network TAP (Test Access Point)**, rather than sitting inline in the traffic path—this ensures the detection system cannot itself introduce latency or become a point of failure for actual control traffic.
- **SPAN ports** are a switch feature that mirrors traffic from one or more source ports to a designated monitoring port; they are simple to configure but can drop packets under high switch load and depend on the switch's mirroring capacity.
- **Network TAPs** are dedicated hardware devices inserted inline in a physical link that passively copy all traffic to a monitoring port without relying on switch CPU resources, generally providing more reliable full-fidelity capture than SPAN ports, particularly for high-traffic or latency-sensitive links.
- Strategic placement of monitoring points—at conduit boundaries between zones, at the IDMZ, and within critical process zones—ensures visibility into the traffic that matters most, since monitoring every single network segment in a large facility is often impractical from both a cost and data-volume perspective.

```mermaid
flowchart TD
    SW[Switch at Conduit Boundary] -->|Mirrored Traffic| TAP[Network TAP / SPAN Port]
    TAP --> IDS[OT-Aware Detection Platform]
    IDS --> SOC[Security Monitoring / SOC]
    SW --> PROD[Production Traffic - Unaffected]
```

### Detection Approaches

**Key Points**

- **Signature-based detection**: identifies known-malicious patterns (specific malware communication signatures, known exploit attempts against specific industrial protocol vulnerabilities) by matching observed traffic against a database of known threat indicators, effective against previously identified threats but inherently limited against novel or customized attacks.
- **Anomaly-based/behavioral detection**: builds a baseline of "normal" network behavior (which devices communicate with which, what protocols and commands are typically used, expected traffic volume and timing) and flags deviations from that baseline—well-suited to OT's characteristically stable and repetitive traffic patterns, and capable of detecting novel threats that don't match any known signature.
- **Asset discovery and inventory**: many OT detection platforms perform passive asset discovery as a byproduct of traffic monitoring, automatically building and maintaining an inventory of devices, their communication relationships, firmware versions (where discoverable), and vulnerabilities—valuable given the general difficulty of maintaining accurate OT asset inventories through other means.
- **Protocol-aware deep packet inspection**: parsing industrial protocols to the function-code or command level enables detection of specific concerning actions (an unexpected firmware upload command, a write operation to a safety-related register from an unauthorized source) rather than only detecting anomalies at the level of IP addresses and ports.

### What OT Anomaly Detection Commonly Identifies

**Key Points**

- **New or unexpected devices**: a previously unseen MAC address or IP address appearing on the network, potentially indicating an unauthorized device connection (rogue engineering laptop, unauthorized wireless access point) or, alternatively, simply an undocumented legitimate addition worth investigating and updating in asset records.
- **Unusual communication patterns**: a device communicating with a new destination it has never contacted before, or communication occurring outside normal patterns (e.g., a PLC receiving configuration commands at an unusual time or from an unusual source), which can indicate compromise, misconfiguration, or unauthorized activity.
- **Abnormal protocol commands**: specific industrial protocol function codes or commands that are atypical for a given conduit or device relationship—for example, a device that has only ever performed read operations suddenly issuing a write or configuration command.
- **Firmware and configuration changes**: detection of firmware upload activity, configuration downloads, or program changes to a PLC or controller, which—whether malicious or an unannounced legitimate maintenance activity—represents an event worth logging and, in many cases, alerting on given its potential operational significance.
- **Traffic volume anomalies**: unusual spikes or drops in traffic volume that could indicate a denial-of-service condition, a malfunctioning device, or reconnaissance/scanning activity.

### Integration with Broader Security Operations

**Key Points**

- **SIEM integration**: OT detection platform alerts and logs are commonly forwarded to a Security Information and Event Management (SIEM) system, ideally one capable of correlating OT-specific events with IT-side security events to provide a unified view across a converged security operations function.
- **Alert triage and false-positive management**: because OT anomaly detection can generate alerts for legitimate but infrequent activities (a rare but authorized maintenance procedure, a planned firmware update), effective operational use requires a triage process—often involving both security and OT engineering personnel—to distinguish genuine security concerns from expected operational events.
- **Incident response coordination**: alerts from OT detection systems should feed into an incident response process that accounts for OT-specific considerations (potential safety implications, the need for engineering input before taking containment actions that could affect a running process) rather than applying generic IT incident response playbooks unmodified.

```mermaid
flowchart LR
    IDS[OT Detection Platform] --> ALERT[Alert Generated]
    ALERT --> TRIAGE[Triage: Security + OT Engineering]
    TRIAGE -->|False Positive| CLOSE[Documented and Closed]
    TRIAGE -->|Genuine Concern| IR[Incident Response Process]
    IDS --> SIEM[SIEM - Correlated with IT Events]
```

### Deployment Considerations

**Key Points**

- **Network capacity planning for mirroring**: SPAN port or TAP deployment must account for the aggregate bandwidth being mirrored, ensuring the monitoring infrastructure (switch capacity, TAP throughput, detection platform ingestion capacity) can handle the actual traffic volume without dropping packets and losing visibility.
- **Baseline establishment period**: anomaly-based detection systems typically require an initial learning/baselining period after deployment during which the tool observes normal traffic patterns before it can reliably flag deviations; alerts generated during this period may be less reliable and require additional scrutiny.
- **Coverage prioritization**: given practical constraints on monitoring every segment, prioritizing conduit boundaries, the IDMZ, and the most critical process zones for monitoring coverage generally provides the greatest security value relative to the deployment effort involved.
- **Passive-only architecture preservation**: care should be taken that OT detection deployment does not inadvertently introduce active scanning behavior or inline dependencies that could affect production traffic, preserving the passive, non-disruptive nature that makes OT detection safe to deploy on sensitive control networks.

### Common Pitfalls

- Deploying standard IT-oriented IDS/IPS tools without OT protocol awareness, resulting in either an overwhelming volume of low-value alerts or a complete inability to detect OT-specific malicious activity.
- Configuring detection systems inline (in the direct traffic path) rather than passively via SPAN/TAP, introducing an unnecessary point of failure or latency into the production control network.
- Failing to account for the baselining period, either dismissing early alerts as unreliable noise or over-trusting an incompletely baselined system's anomaly detection.
- Generating detection alerts without an established triage process involving OT engineering expertise, leading to either alert fatigue from unaddressed false positives or delayed response to genuine incidents.
- Underestimating mirrored traffic bandwidth requirements, resulting in dropped packets at the monitoring point and incomplete visibility into actual network activity.

**Related Topics**

- Network Segmentation and Demilitarized Zone Architecture
- Industrial Firewalls, VPNs, and Unidirectional Gateways
- OT Asset Inventory and Discovery Techniques
- Foundational Requirements and Component-Level Security
- Incident Response Planning for Industrial Control Systems
- Network Documentation and As-Built Standards