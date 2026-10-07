## The ICS Cyber Kill Chain


### Overview

The ICS Cyber Kill Chain is an analytical framework, developed by researchers at SANS and the U.S. Department of Energy's Idaho National Laboratory (specifically Michael J. Assante and Robert M. Lee), for describing and structuring the stages of a cyberattack targeting Industrial Control Systems. It extends the original Lockheed Martin Cyber Kill Chain — developed primarily for conventional IT intrusion analysis — into a two-stage model that explicitly accounts for the distinct nature of ICS/OT environments, where achieving a physical or process-level consequence typically requires substantially more attacker effort and domain-specific knowledge than achieving initial network access alone.

### Why a Separate ICS-Specific Kill Chain Was Needed

**Key Points**

- The original Lockheed Martin Cyber Kill Chain (Reconnaissance, Weaponization, Delivery, Exploitation, Installation, Command and Control, Actions on Objectives) was designed primarily to describe IT-focused intrusions where the "objective" is typically data theft, espionage, or IT service disruption — objectives achievable largely through network and system-level actions alone.
- ICS/OT attacks with a physical consequence objective (such as manipulating a physical process, damaging equipment, or causing a safety event) require an additional layer of process-specific knowledge, engineering understanding, and often bespoke tooling beyond what is needed to simply gain and maintain network access — the case studies of Stuxnet, Triton/Trisis, and Industroyer/CrashOverride each illustrate this gap between "network access achieved" and "physical consequence achieved."
- This distinction motivated the development of a two-stage model that separates the achievement of IT/OT network access (Stage 1) from the development and execution of a capability to manipulate the physical process itself (Stage 2), reflecting the observed reality that many ICS-targeting intrusions accomplish Stage 1 without ever progressing to Stage 2, either because the attacker's objective was reconnaissance/espionage only, or because Stage 2 capability development proved a substantially higher barrier.

### Stage 1: Cyber Intrusion Preparation and Execution

**Key Points**

This stage closely mirrors the original IT-focused Lockheed Martin kill chain and covers the steps required to gain and establish persistent access within a target organization's network, without yet requiring any ICS/OT-specific manipulation capability.

- **Reconnaissance**: gathering information about the target organization, including its network architecture, personnel, vendor relationships, and publicly available information (a case such as Havex's supply chain compromise of specific ICS vendors reflects reconnaissance extending to identifying viable vendor-based access paths, not solely the target organization itself).
- **Weaponization**: preparing a delivery mechanism and payload — such as a malicious document with an embedded macro (used in the BlackEnergy3-associated 2015 Ukraine attack) or a trojanized legitimate software installer (used in the Havex campaign).
- **Delivery**: transmitting the weaponized payload to the target, via spear-phishing email, a compromised software update channel, infected removable media (as in Stuxnet), or a compromised website.
- **Exploitation**: triggering execution of the malicious payload on a target system, often via a software vulnerability or, as in several documented cases, via social engineering that induces a user to directly enable malicious content (such as enabling a malicious macro).
- **Installation**: establishing a persistent foothold on the compromised system, typically via a backdoor or remote access trojan (RAT), such as the BlackEnergy3 backdoor or the Havex RAT.
- **Command and Control (C2)**: establishing a reliable communication channel back to attacker-controlled infrastructure, enabling ongoing remote interaction with the compromised environment.
- **Actions on Objectives (Stage 1 sense)**: within Stage 1, this refers to achieving the attacker's IT-network-level goals — which may include lateral movement toward OT-adjacent systems, credential harvesting, or data exfiltration — and, critically, is the stage at which the attacker determines whether a Stage 2 physical-consequence attack is warranted, feasible, and worth the additional investment required.

### Stage 2: ICS Attack Development and Execution

**Key Points**

Stage 2 is the component unique to the ICS Cyber Kill Chain and has no direct equivalent in the original IT-focused model. It describes the additional cycle of activity required to translate established network access into an actual physical-process manipulation capability and outcome.

- **Develop**: designing and building the specific capability required to interact with and manipulate the target's particular ICS environment — this typically requires detailed knowledge of the specific protocols, vendor equipment, and process configuration in use at the target facility, which is often not fully knowable until Stage 1 reconnaissance and access have already revealed these details.
- **Test**: validating the developed capability, ideally against an identical or similar equipment setup obtained by the attacker independently (as reportedly done in the Triton/Trisis case, where attackers are assessed to have likely acquired an identical Schneider Triconex system to test their framework before deployment), to increase confidence the capability will function correctly against the live target without prematurely revealing the attacker's presence through a failed attempt.
- **Deliver**: deploying the validated ICS-specific capability into the target's OT environment, building on the network access and lateral movement pathway already established in Stage 1.
- **Install/Modify**: implanting the ICS-specific payload or modifying target device configuration/logic — for example, reprogramming PLC logic (Stuxnet), installing a RAT directly on a safety controller (Triton/Trisis), or implanting protocol-native attack modules (Industroyer/CrashOverride).
- **Execute ICS Attack**: triggering the physical-process manipulation itself — inducing centrifuge over/under-speed cycling (Stuxnet), opening circuit breakers via native protocol commands (Industroyer/CrashOverride), or attempting to disable safety shutdown functionality (Triton/Trisis).
- **Deny, Manipulate, Destroy, or other Impact**: the ultimate physical or operational consequence achieved — ranging from equipment damage, to service disruption (a power outage), to a deceptive falsification of operator-visible data (Stuxnet's HMI deception), to physical destruction of field hardware (Fuxnet's NAND flash degradation technique).

### Two-Stage Model Diagram

```mermaid
flowchart TD
    subgraph S1["Stage 1: Cyber Intrusion Preparation and Execution"]
        A1[Reconnaissance] --> A2[Weaponization]
        A2 --> A3[Delivery]
        A3 --> A4[Exploitation]
        A4 --> A5[Installation]
        A5 --> A6[Command and Control]
        A6 --> A7[Actions on Objectives<br/>IT-network level]
    end
    subgraph S2["Stage 2: ICS Attack Development and Execution"]
        B1[Develop<br/>ICS-specific capability] --> B2[Test<br/>against similar equipment]
        B2 --> B3[Deliver<br/>into OT environment]
        B3 --> B4[Install / Modify<br/>device logic or configuration]
        B4 --> B5[Execute ICS Attack]
        B5 --> B6[Deny / Manipulate /<br/>Destroy / Impact]
    end
    A7 -->|Attacker decides whether<br/>Stage 2 is warranted/feasible| B1
    A7 -.->|Objective was espionage/<br/>reconnaissance only| C[Campaign concludes<br/>without physical impact]
```

### Applying the Framework to Documented Case Studies

| Case | Stage 1 Summary | Stage 2 Summary |
| --- | --- | --- |
| Stuxnet | USB-based delivery, Windows zero-day exploitation, Step7/WinCC targeting | Reprogrammed PLC logic, falsified HMI feedback, centrifuge sabotage |
| Havex | Trojanized vendor installers, RAT installation, C2 established | Not reached — OPC reconnaissance only, no confirmed control manipulation |
| 2015 Ukraine (BlackEnergy3) | Spear-phishing, macro execution, backdoor installation, lateral movement | Manual SCADA breaker manipulation, KillDisk, firmware corruption |
| Industroyer/CrashOverride | (Consistent with prior Sandworm access pattern) | Native IEC 60870-5-101/104, IEC 61850, OPC DA payload execution, breaker manipulation |
| Triton/Trisis | Lateral movement to SIS engineering workstation | Zero-day exploitation, RAT implant on controller, attempted safety-function disablement (execution flawed) |
| Industroyer2 | IT network compromise, lateral movement to ICS environment | Compiled target-specific IEC-104 payload; disrupted before Stage 2 execution completed |
| FrostyGoop | Router vulnerability exploited, lateral movement due to inadequate segmentation | Malicious Modbus TCP commands to ENCO controllers |

### Key Insights the Framework Provides for Defenders

**Key Points**

- **Stage 1 disruption is disproportionately valuable**: because Stage 2 (ICS-specific capability development) typically requires substantially more attacker time, resource investment, and target-specific knowledge than Stage 1, successfully detecting and disrupting an intrusion during Stage 1 — before any ICS-specific tooling is developed or deployed — prevents the attacker from ever reaching the physical-consequence stage, regardless of how sophisticated their eventual Stage 2 capability might have become.
- **The "left of boom" defensive principle**: this framework is frequently cited as the basis for prioritizing defensive investment in detecting and disrupting Stage 1 activity (phishing defense, network segmentation preventing IT-to-OT lateral movement, credential hygiene) rather than concentrating defensive resources solely on the more narrowly scoped, harder-to-generalize Stage 2 activity, since a successful Stage 1 disruption is effective regardless of what Stage 2 capability the attacker might have developed.
- **Explains observed case diversity**: the framework's two-stage structure explains why some well-documented ICS-relevant intrusions (such as Havex) never produced a physical-consequence outcome despite substantial Stage 1 sophistication — the attacker's objective in that case was reconnaissance/espionage, meaning Stage 2 was never attempted, not merely that it failed.
- **Not every Stage 1 intrusion is a precursor to Stage 2**: the framework explicitly does not assume every successful network intrusion will progress to a physical attack; distinguishing between an intrusion aimed at Stage 1 objectives alone (data theft, general espionage) versus one that also aims at Stage 2 is a necessary part of accurate threat assessment for a given observed intrusion.
- **Stage 2's higher barrier does not mean low priority**: while Stage 2 capability development is harder to achieve, the case studies (Stuxnet, Industroyer, Triton) demonstrate it is achievable by sufficiently resourced actors, and the consequence severity once Stage 2 is reached (equipment destruction, safety-system compromise, extended service outage) justifies continued defensive investment specific to Stage 2 detection and prevention, layered on top of Stage 1 defenses rather than as a substitute for them.

### Relationship to Other ICS Security Frameworks

**Key Points**

- The ICS Cyber Kill Chain is complementary to, rather than a replacement for, other widely used ICS security frameworks: **MITRE ATT&CK for ICS** provides a granular, technique-level catalog of specific attacker behaviors that can be mapped onto the broader stages of the kill chain, offering more actionable, technique-specific detection and mitigation guidance within each kill chain stage.
- The **Purdue Enterprise Reference Architecture** (a network segmentation model dividing IT and OT into distinct hierarchical zones) is frequently discussed alongside the kill chain because segmentation controls aligned with the Purdue Model directly target the Stage 1-to-Stage 2 transition point — the lateral movement from IT/business network zones into OT/process control zones that nearly every documented case study required in some form.
- Together, these frameworks support a layered analytical approach: the kill chain describes the overall attack progression and its natural break points, MITRE ATT&CK for ICS provides technique-level detail for detection engineering within each stage, and the Purdue Model informs the architectural segmentation controls that specifically target the highest-leverage disruption point in the overall chain.

**Next Steps**

**Related Topics**

- MITRE ATT&CK for ICS: technique-level mapping within kill chain stages
- Purdue Enterprise Reference Architecture and IT/OT segmentation as a Stage 1-to-Stage 2 disruption control
- Case study cross-reference: Stuxnet, Industroyer/CrashOverride, and Triton/Trisis mapped to the two-stage model
- Threat hunting methodologies for detecting Stage 1 activity before Stage 2 capability development
- Detection engineering priorities: Stage 1 network-layer versus Stage 2 process-layer defenses
- Diamond Model of Intrusion Analysis as a complementary attacker-victim-capability-infrastructure framework