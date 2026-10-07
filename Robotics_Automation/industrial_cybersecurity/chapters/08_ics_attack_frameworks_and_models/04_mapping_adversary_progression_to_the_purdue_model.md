## Mapping Adversary Progression to the Purdue Model


### Overview

The Purdue Enterprise Reference Architecture (PERA), commonly referred to as the Purdue Model, is a hierarchical network segmentation framework originally developed for enterprise and industrial computer integration, widely adopted in Industrial Control System (ICS) security as the standard reference architecture for structuring IT/OT network zones. When combined with an understanding of documented adversary progression patterns — as seen across the case studies of BlackEnergy3, Havex, Industroyer/CrashOverride, Triton/Trisis, and Industroyer2 — the Purdue Model provides a structural lens for understanding precisely which network boundaries an adversary must cross to move from an initial IT-layer foothold to a physical-consequence outcome, and which segmentation controls at each boundary have historically been inadequate or bypassed.

### The Purdue Model Levels

**Key Points**

- **Level 5 — Enterprise Network**: corporate IT systems, including email, general business applications, and internet-facing infrastructure — this is the level at which nearly every documented ICS case study's initial access occurred (spear-phishing in the 2015 Ukraine attack, trojanized vendor installers in Havex).
- **Level 4 — Business/IT Systems**: business planning and logistics systems, including Enterprise Resource Planning (ERP) systems, scheduling, and billing — this level was the primary point of impact in the Colonial Pipeline incident, where IT billing and business system compromise triggered a precautionary OT shutdown without the adversary ever reaching lower levels.
- **Level 3.5 — Demilitarized Zone (DMZ)**: an intermediate buffer zone, containing historians, patch management servers, and jump hosts, specifically designed to broker and monitor any necessary communication between the IT and OT domains rather than allowing direct connectivity — a properly implemented DMZ is the primary architectural control point intended to prevent Level 4/5 compromise from directly reaching Level 3 and below.
- **Level 3 — Site/Operations Management**: OT-side supervisory systems, including plant historians, engineering workstations used for programming controllers, and SCADA/HMI supervisory servers — this level was the target of the SIS engineering workstation compromise in Triton/Trisis, and the general lateral-movement destination described across most case studies as the boundary between "IT-side" and "OT-side" access.
- **Level 2 — Area Supervisory Control**: control room HMIs and supervisory control systems providing operator visibility and control over a specific process area — this is the level manually operated by attackers in the 2015 Ukraine attack, where compromised legitimate SCADA access was used interactively to open circuit breakers.
- **Level 1 — Basic Control**: the layer of controllers directly interacting with the physical process, including PLCs, RTUs, and Safety Instrumented System (SIS) controllers — this is the level directly reprogrammed in Stuxnet (PLC logic manipulation) and the level natively addressed via protocol commands in Industroyer/CrashOverride and Industroyer2 (IEC 60870-5-104 commands to protection relays), and the level where the Triton/Trisis RAT was implanted directly onto a safety controller.
- **Level 0 — Physical Process**: the actual physical equipment and process itself — sensors, actuators, motors, valves, and the industrial process they monitor and control — this is the level at which the ultimate physical consequence is realized, such as centrifuge rotor damage in Stuxnet or the loss of heating service in the FrostyGoop-affected district heating system.

### Purdue Model Level Diagram with Case Study Mapping

```mermaid
flowchart TD
    L5[Level 5: Enterprise Network<br/>Email, business applications] 
    L4[Level 4: Business/IT Systems<br/>ERP, billing, scheduling]
    DMZ[Level 3.5: DMZ<br/>Historians, jump hosts, patch servers]
    L3[Level 3: Site/Operations Management<br/>Engineering workstations, SCADA servers]
    L2[Level 2: Area Supervisory Control<br/>Control room HMIs]
    L1[Level 1: Basic Control<br/>PLCs, RTUs, SIS controllers]
    L0[Level 0: Physical Process<br/>Sensors, actuators, motors, valves]

    L5 -->|Spear-phishing entry point<br/>2015 Ukraine attack, BlackEnergy3| L4
    L4 -->|Precautionary shutdown decision<br/>Colonial Pipeline pattern| L4B[OT shutdown decision<br/>without deeper penetration]
    L4 -->|Should be brokered by DMZ,<br/>often bypassed via misconfiguration| DMZ
    DMZ -->|Inadequate segmentation<br/>FrostyGoop, Havex OPC reconnaissance| L3
    L3 -->|Triton/Trisis: reached<br/>SIS engineering workstation| L2
    L2 -->|2015 Ukraine attack:<br/>manual SCADA breaker manipulation| L1
    L1 -->|Stuxnet: PLC logic reprogrammed<br/>Industroyer/Industroyer2: native protocol commands<br/>Triton/Trisis: RAT implanted on SIS controller| L0
    L0 -->|Physical consequence realized:<br/>centrifuge damage, power outage,<br/>heating loss, safety system disablement| Outcome[Physical/Operational Impact]
```

### Where Documented Case Studies Crossed (or Bypassed) Segmentation Boundaries

**Key Points**

- **Level 5-to-4 transition (Enterprise to Business/IT)**: nearly universal across case studies as the initial access point — spear-phishing (BlackEnergy3), trojanized software updates (Havex), and exposed router vulnerabilities (FrostyGoop) all achieved this first transition through conventional IT-focused intrusion techniques rather than any ICS-specific method, reinforcing that Level 5/4 defenses (email security, patch management, credential hygiene) remain foundational even for attacks with an eventual OT objective.
- **Level 4-to-3.5/3 transition (crossing into OT-adjacent territory)**: this transition is where the DMZ is architecturally intended to provide the primary chokepoint, but multiple documented cases reveal this boundary was inadequately enforced — the FrostyGoop-affected Lviv heating company was specifically noted to have inadequate network segmentation, allowing lateral movement from an initial router compromise all the way to heating system controllers without an effective intermediate barrier.
- **Level 3-to-2/1 transition (reaching supervisory and basic control)**: the Triton/Trisis case specifically illustrates this transition, where lateral movement from IT/OT networks reached the SIS engineering workstation (Level 3), from which the attackers then directly implanted their RAT onto the Level 1 safety controller itself — demonstrating that once Level 3 is reached, the boundary to Level 1 controllers may be comparatively thin if engineering workstation access is not itself tightly restricted and monitored.
- **Level 1-to-0 transition (controller to physical process)**: this final transition is where the ICS Cyber Kill Chain's Stage 2 "Execute ICS Attack" and "Impact" phases are realized — Stuxnet's centrifuge manipulation, Industroyer/CrashOverride's breaker commands, and FrostyGoop's malicious Modbus register writes to heating controllers all represent this final crossing from digital control-layer manipulation into an actual physical-world outcome.

### Mapping the ICS Cyber Kill Chain and MITRE ATT&CK Lateral Movement to Purdue Levels

**Key Points**

- The ICS Cyber Kill Chain's **Stage 1** (Reconnaissance through Actions on Objectives) typically corresponds to activity occurring at and being contained within Levels 5 through 3/3.5 — establishing IT network access, and potentially reaching OT-adjacent supervisory systems, without yet developing or deploying ICS-specific physical-manipulation capability.
- The Kill Chain's **Stage 2** (Develop through Impact) corresponds to activity specifically targeting Levels 3 through 0 — developing and testing a capability tailored to the specific Level 1 controllers or Level 0 process present at the target, then delivering and executing that capability to cross the final boundaries down to physical consequence.
- MITRE ATT&CK for ICS's **Lateral Movement** tactic (TA0109) directly corresponds to the techniques an adversary uses to traverse the Purdue Model's level boundaries — from crossing Level 5/4 into the DMZ and Level 3, and from Level 3 down into Level 2 and Level 1 — meaning detection content mapped to this specific tactic is often the most directly actionable for identifying an adversary's progression through the Purdue hierarchy in near-real-time.
- This layered correspondence means a security team can use the Purdue Model as the architectural/topological map, the Kill Chain as the temporal/staged narrative, and ATT&CK for ICS as the technique-level detail — three complementary lenses on the same underlying adversary progression.

### Comparative Summary: Case Studies by Deepest Purdue Level Reached

| Case Study | Deepest Level Reached | Outcome at That Level |
| --- | --- | --- |
| Colonial Pipeline (2021) | Level 4 (Business/IT) | Precautionary OT shutdown; no confirmed direct OT compromise |
| Havex | Level 3 (via OPC/DCOM reconnaissance) | Reconnaissance and data exfiltration only; no confirmed control manipulation |
| 2015 Ukraine Attack (BlackEnergy3) | Level 2 (manual SCADA operation) → Level 1 (breaker state) | Manual breaker manipulation, power outage |
| Industroyer/CrashOverride (2016) | Level 1 (native protocol commands to protection relays) | Automated breaker manipulation, power outage |
| Triton/Trisis (2017) | Level 1 (RAT implanted on SIS controller) | Attempted safety-function disablement; unintended safe shutdown |
| Industroyer2 (2022) | Level 1 (prepared, target-specific IEC-104 payload) | Detected and disrupted before execution |
| FrostyGoop (2024) | Level 1 (Modbus TCP commands to ENCO controllers) | Heating system malfunction, 48-hour outage |
| Fuxnet (2024) | Level 0/1 boundary (sensor gateways) | Physical hardware damage (NAND flash), sensor communication disabled |

### Implications for OT Defense Architecture

**Key Points**

- **DMZ enforcement as the highest-leverage architectural control**: because the Level 4-to-3 transition is both architecturally intended to be the primary IT/OT chokepoint and repeatedly documented as inadequately enforced in real incidents (FrostyGoop, and implicitly in cases involving broader IT/OT convergence), investment in properly implemented and monitored DMZ infrastructure — rather than direct IT-to-OT connectivity — represents a disproportionately high-leverage defensive control relative to its cost.
- **Engineering workstation access as a critical control point**: because Level 3 engineering workstations have repeatedly served as the pivot point from which Level 1 controllers are directly reprogrammed or implanted (Stuxnet, Triton/Trisis), these systems warrant security controls (application whitelisting, restricted network access, removable media control) commensurate with their function as the practical last line of defense before physical-layer compromise.
- **Segmentation between Level 2 and Level 1**: given that both manual (2015 Ukraine attack) and automated (Industroyer/CrashOverride, Industroyer2) attacks have successfully or nearly successfully crossed from supervisory control into basic control, monitoring and access control specifically at this boundary — including protocol-aware anomaly detection for commands reaching Level 1 controllers — is directly informed by this repeated pattern.
- **Recognizing that Level 4 compromise alone can produce Level 0 consequence**: the Colonial Pipeline pattern demonstrates that a precautionary shutdown decision can produce a Level 0 physical/operational consequence (a pipeline outage) even without the adversary ever technically penetrating below Level 4 — meaning Purdue-Model-based risk assessment should account for this indirect consequence pathway, not solely the direct technical penetration depth an adversary achieves.
- **Level 1 controllers as an increasingly direct target**: the trend across the more recent case studies (Industroyer/CrashOverride, Industroyer2, Triton/Trisis, FrostyGoop) toward malware capable of directly and often natively addressing Level 1 controllers via their own communication protocols — rather than requiring an attacker to manually operate a Level 2/3 HMI — reinforces that defensive architecture should assume Level 1 devices may be directly targeted by protocol-native tooling, not solely reached through supervisory-layer intermediation.

**Next Steps**

**Related Topics**

- Purdue Enterprise Reference Architecture: detailed level definitions and DMZ design principles
- The ICS Cyber Kill Chain and its two-stage model of adversary progression
- MITRE ATT&CK for ICS Lateral Movement tactic and technique-level detection mapping
- DMZ architecture design: historians, jump hosts, and patch management server placement
- Engineering workstation hardening and access control for Level 3 environments
- Protocol-aware anomaly detection for Level 2-to-Level 1 boundary monitoring
- Case study cross-reference: mapping Colonial Pipeline, Triton/Trisis, and Industroyer to Purdue levels