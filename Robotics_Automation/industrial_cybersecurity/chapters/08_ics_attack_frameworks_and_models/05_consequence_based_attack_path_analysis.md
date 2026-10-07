## Consequence-Based Attack Path Analysis


### Overview

Consequence-based attack path analysis is a risk assessment methodology for Industrial Control Systems (ICS) that inverts the traditional vulnerability-driven security assessment approach. Rather than beginning with "what vulnerabilities exist and how could they be exploited," this methodology begins with "what are the worst physical, safety, or operational consequences this facility could experience, and what are all the digital pathways — regardless of specific vulnerability — that could lead an adversary to cause them." This approach is closely associated with the **Consequence-driven Cyber-informed Engineering (CCE)** methodology developed at Idaho National Laboratory, and directly addresses a limitation observed across the ICS Cyber Kill Chain, MITRE ATT&CK for ICS, and Purdue Model frameworks: each of those frameworks describes how an adversary progresses or where they cross boundaries, but none of them, by itself, identifies which specific consequences at a given facility are most worth defending against in the first place.

### Why a Consequence-First Approach Is Needed

**Key Points**

- Traditional vulnerability-driven assessments (identifying and patching known vulnerabilities, scanning for misconfigurations) can become an unbounded and perpetually incomplete task in ICS environments, given the volume of legacy equipment, long device lifecycles, and the reality that new vulnerabilities are continuously discovered — this approach risks defenders spending disproportionate effort on vulnerabilities that, even if exploited, would not lead to the facility's most severe possible consequences.
- Several documented ICS case studies demonstrate that a sophisticated adversary does not need to exploit a specific named vulnerability at all to cause severe consequence — Pipedream/Incontroller was documented as abusing legitimate protocol functionality rather than exploiting a vulnerability, and the 2015 Ukraine grid attack achieved its breaker-manipulation objective through direct, manual use of legitimate, stolen SCADA access rather than any technical exploit.
- This illustrates a core premise of consequence-based analysis: focusing defensive effort solely on patching known vulnerabilities leaves an organization exposed to any pathway — including entirely "vulnerability-free" abuse of legitimate functionality or stolen credentials — that leads to the same severe consequence, meaning the consequence itself, not the specific technical entry point, should anchor the risk assessment.
- The Triton/Trisis case further illustrates the stakes of consequence-first thinking: the targeted consequence (safety system disablement enabling an unmitigated hazardous condition) represented a categorically more severe outcome than most vulnerability-driven risk scoring systems would typically prioritize for a "single vulnerability," because the true severity derives from the specific function (safety shutdown) that was placed at risk, not from the technical characteristics of the exploited zero-day alone.

### Core Methodology Steps

**Key Points**

Consequence-based attack path analysis, as embodied in frameworks such as CCE, generally proceeds through a structured sequence:

- **Consequence prioritization**: identifying and ranking the most severe physical, safety, environmental, or mission-critical consequences a facility could experience — not limited to cyber-caused events, but grounded in the facility's own engineering understanding of what could go catastrophically wrong (a runaway reaction, an uncontrolled release, a cascading grid failure, loss of safety shutdown capability).
- **System-of-systems analysis**: mapping every digital system, network path, and piece of equipment that has any functional relationship to the prioritized consequences — extending beyond the immediately obvious control systems to include supporting infrastructure (as the case studies demonstrate: UPS systems, Serial-to-Ethernet converters, and vendor remote-access channels have all served as either the disruption target or the pathway in documented incidents).
- **Consequence-based targeting (adversary perspective)**: analyzing, from the perspective of a capable adversary, which of the mapped digital pathways would most efficiently allow them to cause the prioritized consequence — this step explicitly does not require a specific known vulnerability to exist; it instead asks what legitimate functionality, protocol access, or trusted relationship could be abused to reach the consequence, mirroring the actual techniques observed in Pipedream/Incontroller and the 2015 Ukraine attack.
- **Mitigation and protection**: applying engineering and cybersecurity controls specifically targeted at breaking, isolating, or adding independent verification to the identified high-consequence pathways — prioritizing pathways by their consequence severity and pathway efficiency rather than by a vulnerability's generic severity score (such as a CVSS rating), which does not account for facility-specific consequence context.
- **Validation**: testing whether the implemented mitigations actually and verifiably interrupt the identified attack paths, ideally through red-team exercises or engineering-based verification rather than solely through compliance checklist review.

### Consequence-Based Analysis Flow Diagram

```mermaid
flowchart TD
    A[Identify facility's worst<br/>possible consequences<br/>engineering-grounded, not cyber-first] --> B[Map full system-of-systems:<br/>all digital pathways with functional<br/>relationship to those consequences]
    B --> C[Analyze from adversary perspective:<br/>which pathways most efficiently<br/>reach the consequence]
    C --> D{Pathway requires<br/>a specific vulnerability?}
    D -->|Yes| E[Standard vulnerability<br/>remediation applies]
    D -->|No - abuses legitimate<br/>functionality or trust| F[Requires engineering/architectural<br/>mitigation, not patching]
    E --> G[Apply targeted mitigation:<br/>isolate, break, or add<br/>independent verification]
    F --> G
    G --> H[Validate mitigation<br/>actually interrupts the<br/>identified attack path]
```

### Distinguishing Consequence-Based Analysis from Vulnerability-Driven Assessment

| Characteristic | Vulnerability-Driven Assessment | Consequence-Based Attack Path Analysis |
| --- | --- | --- |
| Starting point | Known vulnerabilities and misconfigurations | Facility's worst possible physical/safety consequences |
| Scope boundary | Systems with identifiable technical flaws | Any system with a functional relationship to a prioritized consequence |
| Addresses "vulnerability-free" abuse (legitimate functionality, stolen credentials) | Generally not directly | Yes — explicitly included, since Pipedream/Incontroller and the 2015 Ukraine attack demonstrate this pathway class |
| Prioritization basis | Generic severity scoring (e.g., CVSS) | Facility-specific consequence severity |
| Primary mitigation type | Patching, configuration hardening | Engineering/architectural isolation, independent verification, segmentation |
| Risk of "unbounded" scope | High — new vulnerabilities continuously discovered | Bounded by the finite set of prioritized worst-case consequences |

### Application to Documented Case Studies

**Key Points**

- **Triton/Trisis**: a consequence-based analysis of the targeted petrochemical facility would have identified "loss of Safety Instrumented System shutdown capability during a hazardous process excursion" as one of the facility's most severe possible consequences, and would have specifically examined the SIS engineering workstation's network reachability and the physical key-switch discipline governing programming access as high-priority pathways — independent of whether any specific zero-day vulnerability was yet known to exist in the Triconex firmware.
- **2015 Ukraine grid attack**: a consequence-based analysis focused on "loss of grid segment availability" would have identified direct, interactive SCADA control access as a critical pathway regardless of the absence of a specific software exploit, and would similarly have flagged UPS remote management and Serial-to-Ethernet converter firmware as consequence-relevant supporting infrastructure — precisely the systems the attackers targeted for anti-recovery sabotage.
- **Colonial Pipeline**: a consequence-based analysis examining "loss of pipeline operational confidence leading to precautionary shutdown" as a prioritized consequence would extend the analysis scope to include Level 4 billing and business systems as a legitimate pathway to an OT-consequential outcome, even though those systems are not themselves part of the physical control system — directly addressing the gap that a narrowly OT-scoped vulnerability assessment would have missed entirely.
- **FrostyGoop**: a consequence-based analysis of "loss of heating service during extreme cold" as a prioritized consequence would have flagged the direct internet exposure of Modbus TCP port 502 on ENCO controllers, and the absence of network segmentation between the compromised router and the heating controllers, as critical pathway elements — independent of any specific malware signature, since the underlying pathway (unauthenticated Modbus access) predated and does not depend on FrostyGoop's existence as a named threat.

### Relationship to Other ICS Security Frameworks

**Key Points**

- **Complementary to, not a replacement for, the ICS Cyber Kill Chain**: where the Kill Chain describes the sequential stages an adversary follows once a campaign is underway, consequence-based attack path analysis is fundamentally a proactive, pre-incident planning methodology — it identifies which Stage 2 "Develop/Test/Deliver" targets would be most consequential *before* any adversary has begun a campaign, informing where Stage 1-to-Stage 2 transition defenses should be most heavily concentrated.
- **Complementary to MITRE ATT&CK for ICS**: once a consequence-based analysis has identified the highest-priority pathways and systems, ATT&CK for ICS provides the technique-level detail for building specific detection content targeted at those particular pathways, effectively allowing consequence prioritization to drive detection engineering resource allocation rather than attempting comprehensive coverage across the entire technique catalog uniformly.
- **Complementary to the Purdue Model**: the Purdue Model's level structure provides the architectural map of where systems sit in the IT/OT hierarchy; consequence-based analysis uses this map to identify which specific level-crossing pathways are most consequence-relevant for a given facility, informing where segmentation and monitoring investment should be concentrated rather than applying uniform controls at every level boundary regardless of the specific consequences those boundaries protect.
- **A natural pairing with the Diamond Model's Victim feature**: consequence-based analysis effectively provides the detailed, engineering-grounded understanding of the Victim feature (the specific facility, equipment, and process at risk) that the Diamond Model's structure calls for but does not itself generate — informing more precise Victim-feature detail when documenting and analyzing a specific intrusion event.

### Implications for OT Defense Prioritization

**Key Points**

- **Bounding an otherwise unbounded problem**: because consequence-based analysis starts from a finite set of facility-specific worst-case outcomes rather than an ever-growing vulnerability list, it provides a naturally bounded and prioritizable scope for defensive investment, addressing a practical resource-allocation challenge that purely vulnerability-driven programs often struggle with.
- **Capturing "vulnerability-free" risk**: because the methodology explicitly considers legitimate-functionality abuse and stolen-credential pathways (not solely exploitable software flaws), it captures risk categories that several major documented case studies (Pipedream/Incontroller, the 2015 Ukraine attack) demonstrate are genuinely and repeatedly used by capable adversaries, and that vulnerability scanning alone would never surface.
- **Engineering and cybersecurity collaboration requirement**: because prioritizing "worst possible consequences" requires deep process engineering knowledge (what physical outcomes are actually possible given this facility's specific equipment and process design) alongside cybersecurity expertise (which digital pathways could lead there), this methodology inherently requires close collaboration between engineering and security teams — a organizational coordination requirement distinct from typical IT-focused vulnerability management programs.
- **Supporting defensible resource allocation decisions**: by grounding prioritization in facility-specific consequence severity rather than generic vulnerability scores, this methodology supports more defensible justification for security investment decisions to organizational leadership, since the connection between a specific control and a specific, named, severe consequence is made explicit rather than relying on abstract technical risk framing.

**Next Steps**

**Related Topics**

- Consequence-driven Cyber-informed Engineering (CCE) methodology, Idaho National Laboratory
- The ICS Cyber Kill Chain and its two-stage model of adversary progression
- Purdue Enterprise Reference Architecture and level-specific consequence pathway mapping
- MITRE ATT&CK for ICS: technique-level detection engineering informed by consequence prioritization
- Engineering-cybersecurity collaboration models for ICS risk assessment
- Case study cross-reference: applying consequence-based analysis to Triton/Trisis, Colonial Pipeline, and FrostyGoop
- Red-team and validation methodologies for confirming attack path mitigation effectiveness