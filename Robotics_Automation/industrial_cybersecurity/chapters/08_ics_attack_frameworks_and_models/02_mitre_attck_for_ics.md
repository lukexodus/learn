## MITRE ATT&CK for ICS


### Overview

MITRE ATT&CK for ICS is a specialized knowledge base that catalogs adversary tactics, techniques, and procedures (TTPs) specifically observed in real-world attacks against Industrial Control System (ICS) environments. It extends the broader MITRE ATT&CK framework — originally developed for enterprise IT threat modeling — into the distinct technical domain of industrial and operational technology (OT) environments, where adversary goals frequently include manipulating physical processes and disabling safety functions rather than solely achieving data theft or IT service disruption. The framework is maintained by the MITRE Corporation, updated through government funding and a global community of contributors, and is widely used by ICS defenders, threat intelligence teams, and security vendors to structure detection engineering, threat hunting, and adversary behavior analysis.

### Purpose and Relationship to ATT&CK for Enterprise

**Key Points**

- MITRE ATT&CK organizes observed adversary behavior around a hierarchy of **tactics** (the "why" — the adversary's tactical goal) and **techniques** (the "how" — the specific method used to achieve that goal), a structure shared across all ATT&CK domains.
- The overall ATT&CK framework currently covers three technology domains: Enterprise (covering Windows, macOS, Linux, cloud infrastructure, network devices, and containers), Mobile, and ICS — with the ICS matrix specifically extending the framework into territory where cyberattacks can produce physical consequences such as equipment destruction, safety-system compromise, or risk to human life.
- MITRE deliberately avoided duplicating most Enterprise-matrix techniques into the ICS matrix; the ICS matrix instead focuses specifically on techniques and tactical goals unique to, or meaningfully distinct within, industrial and OT environments.
- Because of this deliberate non-duplication, ATT&CK for Enterprise and ATT&CK for ICS are best understood as describing a single, continuous attacker path across a combined IT/OT attack surface rather than as two fully separate frameworks — a real-world intrusion frequently traverses Enterprise-matrix techniques (initial IT compromise, lateral movement) before or alongside ICS-matrix techniques (process manipulation, safety function inhibition). Notably, some significant OT-consequential incidents — the Colonial Pipeline ransomware incident is a frequently cited example — involved the adversary executing entirely Enterprise-matrix techniques without ever executing an ICS-specific technique, since the OT shutdown in that case was a precautionary operator decision rather than a direct ICS-layer compromise.
- The ICS matrix was first introduced as part of ATT&CK version 11, and the framework has undergone multiple structural revisions since its initial development (beginning in December 2017) to reflect an evolving understanding of adversary technical goals specific to ICS environments, including the addition of new tactics and techniques informed by newly documented case studies.

### The 12 ICS Tactics

**Key Points**

The current ATT&CK for ICS matrix organizes adversary behavior into 12 tactics, representing the sequential and often overlapping goals an adversary pursues when targeting an ICS environment:

| Tactic ID | Tactic Name | Adversary Goal |
| --- | --- | --- |
| TA0108 | Initial Access | Gaining entry into the ICS environment |
| TA0104 | Execution | Running code or manipulating system functions, parameters, and data without authorization |
| TA0110 | Persistence | Maintaining a foothold in the ICS environment |
| TA0111 | Privilege Escalation | Gaining higher-level permissions |
| TA0103 | Evasion | Avoiding security defenses |
| TA0102 | Discovery | Locating information to assess and identify targets within the environment |
| TA0109 | Lateral Movement | Moving through the ICS environment |
| TA0100 | Collection | Gathering data of interest and domain knowledge about the ICS environment |
| TA0101 | Command and Control | Communicating with and controlling compromised systems, controllers, and platforms with ICS access |
| TA0107 | Inhibit Response Function | Preventing safety, protection, quality assurance, and operator intervention functions from responding to a failure, hazard, or unsafe state |
| TA0106 | Impair Process Control | Manipulating, disabling, or damaging physical control processes |
| TA0105 | Impact | Manipulating, interrupting, or destroying ICS systems, data, and the surrounding physical environment |

### The Three Tactics Unique to ICS Environments

**Key Points**

Three of the twelve tactics — **Inhibit Response Function**, **Impair Process Control**, and **Impact** — represent the goals with no direct equivalent grouping in the Enterprise matrix, and are the tactics most clearly reflecting the ICS matrix's specific focus on physical-consequence outcomes:

- **Inhibit Response Function** captures techniques aimed specifically at disabling or degrading the systems designed to detect and respond to a hazardous condition — this directly maps to the objective demonstrated in the Triton/Trisis case study, where the malware's intended purpose was to disable Safety Instrumented System functionality specifically so that a subsequent hazardous condition would not trigger an automatic protective shutdown.
- **Impair Process Control** captures techniques that directly manipulate, disable, or damage the physical process itself — this maps to techniques such as the direct PLC logic reprogramming demonstrated in Stuxnet (manipulating centrifuge rotor speed) and the native protocol-based breaker manipulation demonstrated in Industroyer/CrashOverride and Industroyer2.
- **Impact** captures the broader consequence category of manipulating, interrupting, or destroying ICS systems, data, or the surrounding physical environment — encompassing outcomes ranging from a service disruption (a power outage) to physical equipment damage (Fuxnet's NAND flash degradation technique) to data destruction intended to hinder recovery (KillDisk, CaddyWiper).

### ICS Matrix Tactic Flow Diagram

```mermaid
flowchart TD
    A[Initial Access] --> B[Execution]
    B --> C[Persistence]
    C --> D[Privilege Escalation]
    D --> E[Evasion]
    E --> F[Discovery]
    F --> G[Lateral Movement]
    G --> H[Collection]
    H --> I[Command and Control]
    I --> J{ICS-Specific Objective}
    J --> K[Inhibit Response Function<br/>disable safety/protection systems]
    J --> L[Impair Process Control<br/>manipulate physical process]
    K --> M[Impact<br/>manipulate, interrupt, or destroy<br/>ICS systems and environment]
    L --> M
```

### Techniques, Sub-Techniques, and Structural Notes

**Key Points**

- Beneath each tactic, the framework catalogs specific **techniques** describing the method by which an adversary achieves that tactical goal — for example, under Initial Access, documented techniques include exploitation of internet-accessible devices, compromise of the software supply chain, and exploitation of remote services, each directly reflecting patterns observed in documented case studies (internet-exposed HMI exploitation, Havex's vendor supply chain compromise, and exposed remote access services respectively).
- Each technique entry in the knowledge base is tied to specific real-world examples drawn from documented incidents and threat intelligence reporting where available, connecting the abstract technique description to concrete case studies — for instance, a technique description may cite specific government advisory findings regarding how a particular threat actor used that technique against a real target.
- Unlike the Enterprise matrix, which includes an extensive layer of formally defined sub-techniques (refining broader techniques into more granular variants), the ICS matrix has historically included comparatively fewer formally structured sub-techniques, though this has been an area of continued framework development, and some documentation sources describe emerging sub-technique-level detail being incorporated into more recent structural iterations. [Unverified: the precise current extent of formal sub-technique coverage in the ICS matrix should be checked against the live MITRE ATT&CK ICS techniques page at time of use, since this is an actively evolving area of the framework's structure.]
- MITRE has also developed a related concept called **PIVOT** (Platform Independent Vectors of Techniques), intended to formally connect multiple ATT&CK matrices (Enterprise, Mobile, ICS) based on an adversary's actual path through a combined system-of-systems environment, reflecting the broader design philosophy that these matrices describe a single continuous attack surface rather than fully independent domains.

### Practical Applications of the Framework

**Key Points**

- **Threat group and campaign profiling**: MITRE ATT&CK for ICS includes documented profiles of specific known threat actor groups (such as Sandworm Team) and named campaigns (such as the 2015 Ukraine Electric Power Attack, tracked as a formal MITRE ATT&CK campaign entry), mapping each group's or campaign's observed behavior onto the tactic/technique structure — providing defenders a structured reference for which specific techniques a given real-world adversary has historically employed.
- **Detection engineering and threat intelligence platform integration**: security vendors specializing in ICS/OT threat detection commonly map their own detection content directly to ATT&CK for ICS tactics and techniques, allowing defenders to understand which stages of the adversary's tactical goals a given detection rule addresses, and to identify coverage gaps across the full tactic set.
- **Structured evaluations**: MITRE has conducted formal, publicly documented evaluations of security vendor products against ATT&CK for ICS-mapped adversary emulation scenarios (such as an evaluation exercise built around the tradecraft observed in the Triton/Trisis case), providing an independent, framework-aligned basis for comparing vendor detection capability.
- **Gap analysis and defensive prioritization**: organizations can use the framework to systematically assess which tactics and techniques their existing detection and monitoring capability actually covers, and which remain uncovered — a structured alternative to ad hoc or purely compliance-driven security control selection.

### Relationship to Other ICS Security Frameworks

**Key Points**

- **The ICS Cyber Kill Chain** and MITRE ATT&CK for ICS are complementary rather than competing frameworks: the kill chain describes the broader sequential stages and natural break points of an ICS-targeting campaign (Stage 1 network intrusion, Stage 2 ICS-specific capability development and execution), while ATT&CK for ICS provides granular, technique-level detail that can be mapped onto and within those broader stages — for example, the kill chain's Stage 2 "Develop" and "Test" activities correspond to specific technique entries under ATT&CK for ICS tactics such as Collection and Discovery, which describe how an adversary gathers the domain-specific process knowledge that Stage 2 capability development requires.
- **The Purdue Enterprise Reference Architecture** (a network segmentation model) is not itself a behavioral framework like ATT&CK, but the segmentation boundaries it defines directly correspond to the Lateral Movement tactic in ATT&CK for ICS — techniques cataloged under that tactic describe the specific methods by which an adversary traverses the boundaries a properly implemented Purdue-Model-aligned architecture is intended to restrict.
- Using these frameworks together — the kill chain for overall campaign-stage context, ATT&CK for ICS for technique-level detection and gap analysis, and the Purdue Model for architectural segmentation planning — provides a more complete analytical toolkit than any single framework applied in isolation.

**Next Steps**

**Related Topics**

- The ICS Cyber Kill Chain and its two-stage model of ICS attack progression
- Purdue Enterprise Reference Architecture and its relationship to the Lateral Movement tactic
- MITRE ATT&CK Enterprise matrix and cross-domain attack path analysis (PIVOT concept)
- Threat group and campaign profiling using ATT&CK for ICS (Sandworm Team, named campaign entries)
- Detection engineering methodology: mapping detection content to ATT&CK for ICS tactics and techniques
- MITRE Engenuity ATT&CK Evaluations for ICS/OT security products
- Case study cross-reference: mapping Stuxnet, Triton/Trisis, and Industroyer/CrashOverride to specific ATT&CK for ICS techniques