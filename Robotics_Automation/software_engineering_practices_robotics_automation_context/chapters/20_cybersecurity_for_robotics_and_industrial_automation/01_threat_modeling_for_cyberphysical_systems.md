## Threat Modeling for Cyber-Physical Systems


### Conceptual Overview

Threat modeling for cyber-physical systems is the structured process of identifying, analyzing, and prioritizing potential security threats against a system that bridges digital control logic and physical actuation — robots, industrial control systems, autonomous vehicles — where a successful attack can produce not just data compromise but physical consequences: unintended motion, safety system bypass, equipment damage, or harm to people. This distinguishes cyber-physical threat modeling from conventional IT security threat modeling in a foundational way: the impact analysis must extend beyond confidentiality/integrity/availability of data into the physical safety domain, meaning threat modeling and functional safety hazard analysis are closely related, complementary disciplines addressing overlapping consequences from different root causes (malicious intent versus unintentional fault).

**Key Points**

- A cyber-physical system's attack surface spans layers that traditional IT threat modeling does not typically need to consider together: network and software layers (familiar IT security territory), but also field-bus and industrial protocol layers (often with historically minimal built-in security), sensor/actuator interfaces (susceptible to signal-level spoofing or jamming, not just data-layer compromise), and the physical environment itself (physical tampering with hardware, exploiting a robot's kinematic assumptions).
- The relationship between security and safety in this domain is bidirectional and sometimes in tension: a security control (requiring authentication before an E-stop command is accepted, for instance) could, if poorly designed, introduce latency or a failure mode that undermines the safety function's own reliability requirements — meaning threat modeling for cyber-physical systems must be conducted with awareness of, and ideally in coordination with, the system's existing functional safety architecture, rather than as an entirely separate exercise.

### STRIDE Applied to Cyber-Physical Systems

**STRIDE** (Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, Elevation of Privilege), originally developed by Microsoft for general software threat modeling, remains a widely used categorization framework, but each category takes on physically consequential meanings in a cyber-physical context that differ from its typical IT interpretation:

| STRIDE Category | Cyber-Physical Manifestation |
| --- | --- |
| Spoofing | Forged sensor data, spoofed GPS/localization signals, impersonated command source |
| Tampering | Malicious firmware modification, altered calibration parameters, manipulated control gains |
| Repudiation | Inability to prove which operator or system issued a specific physical command after the fact |
| Information Disclosure | Exposure of facility layout, operational patterns, proprietary control algorithms via captured telemetry |
| Denial of Service | Jamming sensor/communication links, flooding a control network, exhausting compute resources needed for real-time control |
| Elevation of Privilege | Gaining safety-system override capability, escalating from a monitoring-only network segment to a control-issuing one |

```mermaid
flowchart TD
    A[Cyber-Physical System<br/>Data Flow Diagram] --> B[Identify trust boundaries:<br/>network segments, protocol layers,<br/>sensor/actuator interfaces]
    B --> C[Apply STRIDE per boundary crossing]
    C --> D[Spoofing: forged sensor/command data]
    C --> E[Tampering: firmware, calibration, logic]
    C --> F[DoS: jamming, flooding, resource exhaustion]
    C --> G[Elevation: safety-override, segment escalation]
    D --> H[Assess physical consequence,<br/>not just data compromise]
    E --> H
    F --> H
    G --> H
```

**Key Points**

- Spoofing in a cyber-physical context frequently occurs at the **sensor signal level** rather than purely at the network/data level — GPS spoofing against a mobile robot's localization, or LiDAR spoofing via crafted laser pulses, are threats with no direct analogue in conventional IT threat modeling, since they exploit the physics of how a sensor perceives its environment rather than exploiting a software or protocol vulnerability per se.
- Denial of Service against a real-time control system has a materially different risk profile than against a typical IT service: a control loop that misses its deadline due to resource exhaustion or network flooding may not merely become "unavailable" in the IT sense but may leave actuators in an undefined or last-commanded state, directly connecting DoS threat analysis to the fault tolerant time interval and safe-state concepts from functional safety practice.

### Attack Trees for Cyber-Physical Scenarios

Where STRIDE provides broad categorical coverage, **attack trees** provide a targeted, top-down analysis structurally similar to Fault Tree Analysis, starting from a specific undesired outcome and decomposing it into the combinations of actions an attacker would need to achieve it.

```mermaid
flowchart TD
    A[Goal: Cause unauthorized<br/>robot arm motion] --> B[AND: Gain network access<br/>to control segment]
    A --> C[AND: Bypass or spoof<br/>command authentication]
    B --> D[OR: Compromise Wi-Fi<br/>access point]
    B --> E[OR: Physical access to<br/>exposed Ethernet port]
    C --> F[OR: Exploit weak/default<br/>credentials]
    C --> G[OR: Replay captured<br/>legitimate command]
```

**Key Points**

- Attack trees are particularly well-suited to cyber-physical threat modeling because they naturally accommodate mixed physical and cyber attack steps within a single analysis (as shown above, "gain physical access to an exposed port" and "exploit a software credential weakness" appear as alternative branches toward the same goal) — a blending that purely network-centric IT threat modeling frameworks are less naturally structured to represent.
- Constructing an attack tree for a genuinely high-consequence goal (unauthorized actuation, safety system bypass, sensor spoofing sufficient to defeat collision avoidance) directly parallels Fault Tree Analysis's top-down structure from functional safety practice, and organizations that already perform FTA for safety purposes often find attack tree construction a natural extension of an existing analytical skill and mindset within the team, rather than an entirely foreign discipline requiring separate expertise from scratch.

### The Purdue Model and Network Segmentation as a Threat Modeling Input

The **Purdue Enterprise Reference Architecture** (commonly just "the Purdue Model"), long used in industrial control system security, provides a layered reference model for segmenting cyber-physical system networks by function and trust level, and is a common starting structural input to threat modeling in industrial automation contexts:

```mermaid
flowchart TD
    A[Level 5: Enterprise IT<br/>business systems] --> B[Level 4: Site business<br/>planning/logistics]
    B --> C[DMZ: Demilitarized Zone<br/>data historian, patch servers]
    C --> D[Level 3: Site operations<br/>manufacturing execution]
    D --> E[Level 2: Area supervisory control<br/>HMI, SCADA]
    E --> F[Level 1: Basic control<br/>PLC, safety controller]
    F --> G[Level 0: Physical process<br/>sensors, actuators, robots]
```

**Key Points**

- Threat modeling informed by this layered structure specifically emphasizes analyzing **trust boundary crossings between levels** — historically, industrial control networks were assumed to be physically isolated ("air-gapped") from enterprise IT and the broader internet, an assumption increasingly invalidated by the connectivity demands of modern fleet management, remote diagnostics, and predictive maintenance systems, meaning many real-world threat models must explicitly account for connectivity paths that violate the classical Purdue layering's original isolation assumptions.
- [Inference] Because remote diagnostics and fleet telemetry (as covered under observability practice) inherently require some connectivity path from field-deployed robots back to centralized infrastructure, threat modeling for a modern connected robotics fleet must treat this connectivity as a first-class attack surface to be explicitly modeled, rather than relying on an assumption of network isolation that may no longer hold in practice for the actual deployed architecture.

### Threat Modeling for Autonomous Decision-Making

**Key Points**

- Systems incorporating machine learning or autonomous decision-making components introduce threat categories with limited precedent in traditional cyber-physical threat modeling: **adversarial examples** (inputs deliberately crafted to cause a perception model to misclassify, such as a physical sticker pattern causing an object detector to misidentify an obstacle) and **data poisoning** (corrupting training data to introduce a latent, exploitable behavior into a deployed model) represent attack surfaces specific to learned components, distinct from the more conventional software/network vulnerabilities STRIDE and attack trees were originally designed around.
- [Inference] Threat modeling for these ML-specific attack surfaces is a comparatively less mature discipline than conventional cyber-physical threat modeling, with fewer standardized frameworks and less consensus on assessment methodology relative to the more established STRIDE/attack-tree approaches for conventional software and network threats — teams incorporating significant autonomous perception or decision-making should treat this as an area warranting deliberate, explicit analysis rather than assuming conventional threat modeling frameworks automatically extend to cover it.

### Prioritization: Likelihood, Impact, and the Physical Consequence Dimension

**Key Points**

- Prioritizing identified threats for mitigation effort should weigh **physical consequence severity** alongside the more conventional cyber security dimensions of likelihood and exploitability — a threat with a comparatively low likelihood of successful exploitation but catastrophic physical consequence (unauthorized actuation of a high-payload robot arm near people) may warrant mitigation priority disproportionate to its raw likelihood score, an evaluation that connects directly to the Severity/Exposure/Controllability structure of functional safety's own hazard analysis, suggesting the two analyses' outputs should inform each other rather than being conducted and prioritized in isolation.
- Threat models for cyber-physical systems benefit from being treated as living documents, revisited whenever the system's architecture, connectivity, or autonomy capability changes materially, rather than a one-time exercise performed early in development and never revisited — directly analogous to the safety lifecycle's own expectation that hazard analysis persists and is re-triggered by relevant changes, rather than being a static, pre-deployment-only artifact.

### Common Pitfalls

- **Treating cyber-physical threat modeling as a purely IT security exercise**: applying conventional network/software threat modeling frameworks without extending the impact analysis into physical consequence, or without considering sensor/actuator-layer and physical-tampering attack surfaces that have no analogue in typical enterprise IT threat modeling, produces a threat model that misses categories of risk unique to the cyber-physical domain.
- **Assuming legacy air-gap isolation still holds**: continuing to threat-model an industrial or robotics network as though it remains isolated from broader connectivity, when in practice fleet telemetry, remote diagnostics, or vendor remote-support connections have introduced real (sometimes informally or inadequately documented) connectivity paths, leaves those paths unanalyzed and unmitigated.
- **Analyzing security and safety hazards in complete isolation from one another**: conducting threat modeling and functional safety hazard analysis as fully separate exercises with no cross-referencing risks either duplicating analytical effort or, more seriously, missing a scenario where a security compromise directly produces (or a safety mechanism inadvertently creates) a consequence the other analysis alone would not have surfaced.
- **Under-prioritizing low-likelihood, high-physical-consequence threats**: applying a purely probabilistic likelihood-times-impact scoring model without appropriately weighting catastrophic physical consequences can result in under-resourcing mitigation for a rare but severe threat, mirroring a well-known pitfall in conventional risk assessment generally, but with amplified stakes given the physical harm potential specific to this domain.
- **No provision for adversarial ML and perception attack surfaces**: applying only conventional STRIDE/attack-tree analysis to a system with significant autonomous perception or decision-making capability, without separately and deliberately considering adversarial-example or data-poisoning attack surfaces, leaves an increasingly relevant and growing category of risk unaddressed.
- **Treating the threat model as a static, one-time artifact**: failing to revisit and update the threat model as system architecture, connectivity, or autonomy capability evolves means the model progressively diverges from the actual deployed system, eventually providing false assurance based on an outdated understanding of the system's real attack surface.

**Related Topics**

- IEC 62443 industrial automation and control systems cybersecurity standard series
- Adversarial machine learning: adversarial examples, data poisoning, and model extraction attacks
- Network segmentation and zero-trust architecture for industrial control systems
- Security-safety co-analysis methodologies bridging STRIDE/attack trees with FMEA/FTA
- Secure boot, firmware signing, and hardware root-of-trust for embedded robotics platforms