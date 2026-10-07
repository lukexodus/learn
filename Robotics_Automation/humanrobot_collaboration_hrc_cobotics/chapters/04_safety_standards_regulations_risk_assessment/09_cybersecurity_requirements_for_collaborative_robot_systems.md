## Cybersecurity Requirements for Collaborative Robot Systems

### Overview

Cybersecurity requirements are one of the genuinely new additions in the 2025 revision of ISO 10218-1 and ISO 10218-2, with no equivalent provision in the 2011 editions. The addition reflects the reality that modern industrial and collaborative robots are frequently networked systems, and that unauthorized access or manipulation of a robot's control system is now explicitly treated as a pathway to a physical safety hazard, not merely an information-security concern separate from the machine's functional safety case. This item covers what the standards actually mandate, what they merely suggest, and how cybersecurity provisions interact with the rest of the robot's functional safety architecture.

### Why Cybersecurity Was Added to a Safety Standard

**Key Points**

- The revision was driven by recognition that the possible applications and technical complexity of industrial robotics have developed rapidly since 2011, and that millions of networked industrial robots worldwide made it only a matter of time before the governing safety standard needed to address cybersecurity directly.
- Because a compromised network packet can trigger physical kinetic motion in a robot, the standard treats IT/OT (information technology/operational technology) convergence as a functional safety concern: unauthorized firmware changes, unprotected remote access, or manipulation of network communications must be accounted for in the risk assessment and addressed through secure design, authentication, event logging, and integrity checks.
- This reflects a broader conceptual shift the standard's revision represents — from a purely mechanical and functional safety framework toward a more holistic cyber-physical safety framework, where digital integrity of the control system is treated as inseparable from the physical safety functions it implements.

### The Core Mandatory Requirement: Cybersecurity Threat Assessment

**Key Points**

- According to ISO 10218-1:2025 Section 5.1.16 and ISO 10218-2:2025 Section 5.2.26, the only mandatory cybersecurity measure specified by the standards is a **Cybersecurity Threat Assessment**.
- This threat assessment is structurally similar to the well-known risk assessment methodology of ISO 12100 — it is used to analyze possible threats, assess their associated risk, and derive appropriate protective measures, applying the same iterative risk assessment logic to the cybersecurity domain that ISO 12100 applies to physical hazards generally.
- Critically, the standard's approach is **risk-based rather than prescriptive**: it does not mandate a fixed list of specific technical controls (such as a specific encryption algorithm or authentication protocol) but instead requires that the manufacturer or integrator identify and assess cybersecurity threats specific to their system and then apply appropriate protective measures based on that assessment's findings — should the cybersecurity assessment reveal that unauthorized access to the control system presents security risks, appropriate protective measures must then be taken.

### Informative (Non-Mandatory) Protective Measures Listed as Notes

**Key Points**

- Beyond the mandatory threat assessment itself, the standard lists several protective measures against unauthorized access, but explicitly as explanatory notes rather than as standard requirements — meaning these specific measures are illustrative guidance for satisfying the threat assessment's findings, not independently mandatory items to be checked off regardless of assessment outcome.
- The noted measures include: the ability to disable access to communications ports (e.g., TCP/UDP ports); the ability to change the default TCP/UDP port number for a given logical connection; authenticated protection of the safety configuration; and the ability to change default configuration values such as usernames, passwords, IP addresses, and safety authentication settings.
- This note-versus-requirement distinction is practically significant: an auditor or integrator should not treat the absence of any single listed measure as automatic non-compliance, since the actual compliance obligation is the threat assessment process and the resulting risk-appropriate protective measures, which may or may not match the specific illustrative list depending on the system's actual threat profile.

### Reference to IEC 62443

**Key Points**

- ISO 10218-1 makes reference to the IEC 62443 series of standards, which specifies security measures for industrial automation and control systems, for further information and detailed requirements beyond what ISO 10218-1 itself specifies.
- This reference pattern mirrors how ISO 10218 relates to ISO 13849-1 for functional safety performance levels: ISO 10218 establishes that a requirement exists and points to the more detailed, domain-specific standard (IEC 62443 for cybersecurity, ISO 13849-1 for functional safety) for the technical depth needed to actually implement and validate that requirement.
- Organizations already familiar with IEC 62443's security levels and zone/conduit segmentation model for industrial control systems will find this the natural technical framework to apply when conducting the cybersecurity threat assessment mandated by ISO 10218, rather than needing to develop a robot-specific cybersecurity methodology from first principles.

### Scoping: What Falls Inside the Safety Consideration

**Key Points**

- A key scoping principle: protective measures are only necessary if the safety of the robot system is actually threatened — the robot's user program (the application-specific task logic) is generally considered outside the safety consideration, since a malfunction of the user program, regardless of its cause, should have no consequence for the safety of the system as a whole.
- This reflects the standard's foundational architecture: safety functions such as restricted space and speed monitoring, or emergency stop, must remain effective regardless of the user program's behavior, or even in the event of a faulty or maliciously altered program — meaning the safety-rated control functions are architecturally isolated from and take precedence over the general-purpose application logic layer.
- Because industrial robot systems already typically implement high-grade functional safety (commonly Performance Level d, Category 3 per ISO 13849-1) for their core safety functions, this existing functional safety architecture is generally also good protection against many cyber threats targeting the safety-critical control path specifically — meaning cybersecurity threat assessment substantially concerns securing the boundary and communication layers around this already-hardened safety core, rather than requiring the safety functions themselves to be independently re-secured from scratch. [Inference: this is a reasonable interpretation of why existing PL d/Cat 3 architectures were cited as helpful, though the exact scope of what the threat assessment must independently examine beyond this baseline is not fully detailed in available sources.]

### Illustration: Cybersecurity Threat Assessment Within the Broader Safety Architecture (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Cybersecurity Threat Assessment Within the Broader Safety Architecture (svg_diagram)</text>
<rect x="60" y="60" width="580" height="90" fill="#fecaca" stroke="#1f2937" stroke-width="1.5" />
<text x="350" y="80" text-anchor="middle" font-size="11" font-weight="bold" fill="#991b1b">Network / Application Layer (User Program, Remote Access, Connectivity)</text>
<text x="350" y="100" text-anchor="middle" font-size="10" fill="#7f1d1d">Threat surface: firmware, ports, credentials, remote comms</text>
<text x="350" y="118" text-anchor="middle" font-size="10" fill="#7f1d1d">Governed by: Cybersecurity Threat Assessment (§5.1.16 / §5.2.26)</text>
<text x="350" y="136" text-anchor="middle" font-size="10" fill="#7f1d1d">Reference: IEC 62443 series</text>
<rect x="100" y="180" width="500" height="90" fill="#bbf7d0" stroke="#1f2937" stroke-width="1.5" />
<text x="350" y="200" text-anchor="middle" font-size="11" font-weight="bold" fill="#166534">Safety-Rated Control Function Core</text>
<text x="350" y="220" text-anchor="middle" font-size="10" fill="#14532d">STO, SS1, SS2, SLS, SLP — independent of user program</text>
<text x="350" y="238" text-anchor="middle" font-size="10" fill="#14532d">Typically PL d, Category 3 per ISO 13849-1</text>
<text x="350" y="256" text-anchor="middle" font-size="10" fill="#14532d">Must remain effective even if application layer is compromised</text>
<path d="M 350 150 L 350 180" stroke="#1f2937" stroke-width="2" marker-end="url(#a14)" />
<text x="450" y="168" text-anchor="middle" font-size="9" fill="black">must not defeat</text>
</svg>

### Cybersecurity Compliance Process Flow

```mermaid
flowchart TD
    A[Manufacturer/Integrator: Conduct Cybersecurity Threat Assessment] --> B[Identify Possible Threats: Network Access, Firmware, Credentials]
    B --> C[Assess Risk of Each Identified Threat to Safety Functions]
    C --> D{Does Threat Present Actual Safety Risk?}
    D -- No --> E[Document Rationale; No Mandatory Measure Required]
    D -- Yes --> F[Select Appropriate Protective Measures]
    F --> G[Consider Noted Measures: Port Disable/Change, Authenticated Config, Credential Changes]
    F --> H[Reference IEC 62443 for Detailed Technical Controls]
    G --> I[Verify Safety-Rated Functions Remain Independent of User Program]
    H --> I
    I --> J[Document Assessment and Measures Taken]
    J --> K[Integrate into Overall ISO 12100-Style Risk Assessment Record]
```

### Practical Example: Applying the Threat Assessment to a Networked Cobot Cell

Consider an integrator deploying a networked collaborative robot cell where the robot controller is connected to the plant's IT network for production monitoring and remote diagnostics.

Following the mandated threat assessment process: the integrator first identifies possible threats specific to this configuration — unauthorized remote access to the controller's configuration interface, potential man-in-the-middle interception of network communications, and the possibility of unauthorized firmware updates being pushed to the controller. The assessment then evaluates whether each threat could actually compromise a safety function (e.g., could a network-based attack disable the SLS or SLP safety-rated monitoring functions) versus merely affecting the user program or production data (e.g., could an attacker corrupt the part program, which per the standard's scoping principle does not itself constitute a safety hazard provided the safety-rated functions remain independent and unaffected).

Where the assessment concludes a genuine safety-relevant risk exists — for instance, if the configuration interface controlling safety-rated speed limits is found to be accessible without authentication over the network — the integrator would apply appropriate protective measures, potentially drawing on the standard's noted examples (disabling unused communication ports, requiring authenticated access specifically to the safety configuration) and referencing IEC 62443 for the detailed technical implementation of those controls. Threats assessed as not presenting an actual safety risk (such as unauthorized access to non-safety-critical production logging data) may be documented as assessed but not requiring the same mandatory protective response, since the standard's protective measure requirement is explicitly triggered by risk to safety, not by any unauthorized access whatsoever. [Inference: this worked example synthesizes the described threat assessment methodology and scoping principle into an illustrative scenario; it is not a specific case drawn directly from the standard's own text.]

### Trade-offs and Constraints

**Key Points**

- **Risk-based flexibility vs. compliance ambiguity:** The threat-assessment-driven approach (rather than a fixed checklist) allows protective measures to be proportionate to actual risk, but creates more interpretive latitude than a prescriptive standard would, meaning two organizations' assessments of similar systems could reasonably reach different conclusions about what protective measures are "appropriate."
- **Scoping boundary vs. defense-in-depth philosophy:** Excluding the user program from the core safety consideration (provided safety-rated functions remain independently effective) simplifies the compliance boundary, but some security practitioners may argue this creates a gap if an attacker's goal is production disruption or data manipulation rather than defeating safety functions specifically — the standard's cybersecurity provisions are explicitly safety-scoped, not a general industrial cybersecurity mandate.
- **Reliance on existing functional safety hardening vs. genuinely new threat vectors:** While existing high-Performance-Level safety architectures provide substantial protection against many cyber threats to the safety-critical path, this reliance should not be assumed to fully address novel threat vectors specific to networked, software-updatable robot controllers, which the 2025 revision's cybersecurity addition specifically anticipates.
- **Reference-standard dependency:** Relying on IEC 62443 for detailed technical implementation means organizations must maintain competency in two standards frameworks (ISO 10218 for the safety-triggering requirement, IEC 62443 for the technical security controls) rather than finding complete cybersecurity implementation guidance within ISO 10218 alone.

### Related Topics / Next Steps

- ISO 10218-1:2025 and ISO 10218-2:2025 Overview (parent standard structure)
- IEC 62443 Security Levels and Zone/Conduit Segmentation for Industrial Control Systems
- ISO 12100 Risk Assessment Methodology (structural basis for the threat assessment)
- Safety-Rated Control Function Independence from Application/User Program Logic
- Robot Class I and Class II Functional Safety Classification
- Secure Boot, Firmware Integrity, and Authenticated Configuration for Robot Controllers
- Network Segmentation Strategies for OT/IT Convergence in Robotic Cells