## Industrial versus Commercial Networking Requirements

### Framing the Comparison

Commercial (enterprise IT) networks and industrial (OT) networks both often run over similar physical media — commonly Ethernet — but are optimized for fundamentally different priorities. Comparing them directly clarifies why industrial networks impose constraints that would be considered unusual or unnecessary in a typical office environment.

### Priority Inversion: CIA vs. AIC

**Key Points**

- Commercial IT security commonly follows the **CIA triad** priority ordering: **C**onfidentiality first, then **I**ntegrity, then **A**vailability.
- Industrial control systems commonly invert this to **AIC**: **A**vailability first, then **I**ntegrity, then **C**onfidentiality.

This inversion reflects consequence severity: in an office network, a confidentiality breach (data leak) is typically the most damaging outcome. In a control system, an availability failure (the network going down) can halt production, damage equipment, or in safety-critical contexts, endanger personnel — consequences generally considered more severe than data exposure. [Inference: this prioritization is a widely cited industry framing rather than a universally codified rule; specific installations may weight these differently based on risk assessment.]

### Comparative Requirements Table

| Dimension | Commercial IT Networks | Industrial Networks |
| --- | --- | --- |
| Primary concern | Confidentiality, data integrity | Availability, real-time determinism |
| Latency tolerance | Hundreds of ms typically acceptable | Sub-millisecond to low-millisecond required for control |
| Jitter tolerance | Generally not a design driver | Critical; often specified in microseconds |
| Uptime expectation | High, but scheduled downtime routine | Continuous operation; unplanned downtime costly |
| Patch/update cadence | Regular, often automated | Infrequent, tightly controlled, scheduled around production windows |
| Device lifecycle | 3–5 years | 15–25 years |
| Environmental conditions | Climate-controlled server rooms | Temperature extremes, vibration, EMI, moisture |
| Physical security model | Building access control | Often physically accessible on plant floor |
| Protocol diversity | Largely converged on IP/Ethernet/Wi-Fi | Fragmented: multiple fieldbus and industrial Ethernet variants coexist |
| Failure mode | Retry, degrade gracefully | Must fail to a defined safe state |
| Bandwidth pattern | Bursty, large payloads (files, video, web) | Frequent small payloads (I/O updates) |

### Patch Management Divergence

Commercial IT environments generally apply security patches promptly, often through automated update cycles, because the risk of running unpatched software is judged to outweigh the disruption of updates. Industrial environments frequently defer patching because:

- Controllers often run **validated firmware/software configurations** — in regulated industries (e.g., pharmaceutical manufacturing), a software change may require re-validation of the entire control system before being applied.
- Rebooting a controller to apply a patch can require halting production, which may only be feasible during planned maintenance windows that occur infrequently (sometimes annually).
- Vendor certification of a specific firmware version against a specific hardware configuration means an unvalidated patch could introduce unexpected behavior in a safety-relevant system.

This creates the well-documented reality that many industrial systems run outdated software versions relative to IT norms, which is a significant driver behind the **IEC 62443** approach of compensating with network segmentation rather than assuming endpoint patching. [Inference: the degree of patch deferral varies widely by industry, regulatory regime, and individual organizational risk tolerance.]

### Physical Security and Access

Commercial network equipment (servers, core switches) is typically housed in access-controlled data centers or wiring closets. Industrial network equipment — switches, PLCs, remote I/O — is frequently mounted in cabinets on an open plant floor, machine enclosures, or outdoor installations, making it physically reachable by anyone with facility access. This changes the threat model: physical tampering, unauthorized device connection, and environmental exposure become first-order concerns rather than edge cases.

### Convergence Pressure and the DMZ Response

As industrial systems increasingly connect to enterprise systems for reporting, remote monitoring, and predictive maintenance, purely air-gapped OT networks have become less common, increasing exposure to IT-style threats (malware, ransomware) that OT protocols were not originally designed to resist. The common architectural response is a layered segmentation model:

```mermaid
flowchart TD
    A[Enterprise Network - Level 4/5] --> B[DMZ - Demilitarized Zone]
    B --> C[Manufacturing Operations - Level 3]
    C --> D[Supervisory Control - Level 2]
    D --> E[Basic Control - Level 1]
    E --> F[Physical Process - Level 0]
    B -.->|Data historian mirror, patch servers| C
```

The DMZ acts as a controlled buffer: data can flow from OT to IT (e.g., production metrics to a historian) without exposing Level 0-2 control networks directly to enterprise-network-originated traffic.

### Illustration: Divergent Priority Stacks (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 260">
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold">CIA vs AIC Priority Inversion (svg_diagram)</text>

<text x="160" y="55" text-anchor="middle" font-size="13" font-weight="bold">Commercial IT (CIA)</text>

<rect x="70" y="70" width="180" height="40" fill="`#dbe9ff`" stroke="`#2b5797`" />

<text x="160" y="95" text-anchor="middle" font-size="12">1. Confidentiality</text>

<rect x="70" y="115" width="180" height="40" fill="`#b9d6ff`" stroke="`#2b5797`" />

<text x="160" y="140" text-anchor="middle" font-size="12">2. Integrity</text>

<rect x="70" y="160" width="180" height="40" fill="`#8bbcff`" stroke="`#2b5797`" />

<text x="160" y="185" text-anchor="middle" font-size="12">3. Availability</text>

<text x="480" y="55" text-anchor="middle" font-size="13" font-weight="bold">Industrial OT (AIC)</text>

<rect x="390" y="70" width="180" height="40" fill="`#dbe9ff`" stroke="`#2b5797`" />

<text x="480" y="95" text-anchor="middle" font-size="12">1. Availability</text>

<rect x="390" y="115" width="180" height="40" fill="`#b9d6ff`" stroke="`#2b5797`" />

<text x="480" y="140" text-anchor="middle" font-size="12">2. Integrity</text>

<rect x="390" y="160" width="180" height="40" fill="`#8bbcff`" stroke="`#2b5797`" />

<text x="480" y="185" text-anchor="middle" font-size="12">3. Confidentiality</text>

</svg>

### Practical Example: Downtime Cost Comparison

Suppose an enterprise email server outage costs an organization an estimated $500/minute in lost productivity, while a stopped automotive assembly line costs an estimated $20,000/minute in idle labor, missed throughput, and potential contractual penalties:

$$\text{Relative severity ratio} = \frac{\$20{,}000}{\$500} = 40\times$$

While these figures are illustrative rather than universal, they demonstrate why industrial network design tolerates far less unplanned downtime risk and invests heavily in redundancy (ring topologies, redundant power, hot-standby controllers) relative to typical office network design. [Speculation: actual downtime costs vary enormously by industry, facility, and specific failure scope; the figures above are illustrative, not benchmarked values.]

### Common Pitfalls

- Applying standard IT security practices (frequent patching, aggressive automated scanning) directly to OT networks without accounting for validation requirements and availability sensitivity, which can itself cause the outage the security measure was meant to prevent.
- Assuming physical isolation still exists in a modern facility; many "air-gapped" networks have undocumented connections (contractor laptops, cellular modems for remote support) that break the isolation assumption.
- Treating IT and OT teams' differing priorities as a communication failure rather than a legitimate difference in risk models — effective governance frameworks (e.g., IEC 62443) explicitly reconcile both perspectives rather than favoring one.

**Related Topics**

- IEC 62443 Security Zones and Conduits
- Purdue Enterprise Reference Architecture (PERA) in Depth
- Network Redundancy Protocols (MRP, PRP, HSR)
- IT/OT Convergence Architecture
- Industrial Control System (ICS) Threat Landscape