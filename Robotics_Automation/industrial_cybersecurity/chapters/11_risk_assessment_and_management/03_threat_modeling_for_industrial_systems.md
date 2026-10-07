## Threat Modeling for Industrial Systems


### Overview

Threat modeling for industrial systems is the structured process of identifying, enumerating, and analyzing potential adversarial threats and attack paths against an Industrial Automation and Control System, performed proactively during design, integration, or as part of ongoing risk management. Unlike general IT threat modeling, which optimizes primarily around confidentiality and data-breach scenarios, industrial threat modeling must account for physical process manipulation, safety system interaction, and the unique attack surface presented by heterogeneous, long-lived OT assets.

### Why Industrial Threat Modeling Differs from IT Threat Modeling

**Key Points**

- The **impact space** extends beyond data loss to include physical consequences: equipment damage, unsafe process states, environmental release, and human safety — threat models must therefore trace attack paths through to physical outcomes, not just system compromise
- **Attacker objectives differ** — while IT attackers often seek data exfiltration or financial extortion, OT-targeting threat actors (particularly nation-state or hacktivist actors) may seek process disruption, safety system defeat, or physical destruction as the end goal itself, not merely a means to further compromise
- **Asset diversity and protocol heterogeneity** (Modbus, DNP3, EtherNet/IP, PROFINET, IEC 61850, proprietary vendor protocols) means a single generic threat model template rarely transfers cleanly across different industrial environments the way, for example, a web application threat model can generalize across many similar applications
- **Engineering/safety domain knowledge is required** alongside cybersecurity expertise — accurately modeling how a cyber attack translates into a physical consequence requires collaboration with process engineers and safety engineers, not cybersecurity analysts working in isolation

### Common Threat Modeling Methodologies Applied to OT

```mermaid
flowchart TD
    STRIDE["STRIDE (svg_diagram)<br/>Threat category enumeration"]
    ATTACK["Attack Trees<br/>Goal-oriented path analysis"]
    KILLCHAIN["ICS Cyber Kill Chain<br/>Attack lifecycle modeling"]
    CCE["Consequence-driven<br/>Cyber-informed Engineering"]
    PASTA["PASTA<br/>Risk-centric attack simulation"]
```

#### STRIDE (Adapted for OT)

- Originally developed by Microsoft for software threat modeling, STRIDE enumerates threats across six categories: **S**poofing, **T**ampering, **R**epudiation, **I**nformation disclosure, **D**enial of service, **E**levation of privilege
- Applied to OT, each category maps to concrete industrial scenarios: Spoofing (a rogue device impersonating a legitimate PLC on the network), Tampering (unauthorized modification of ladder logic or setpoint values), Denial of Service (flooding a control network segment disrupting real-time communication essential to process control), Elevation of Privilege (an engineer-level HMI account gaining unauthorized access to safety system configuration)
- [Inference] STRIDE's strength in OT contexts lies in its systematic category coverage ensuring analysts don't overlook a threat class, though its origin in software/data-flow-diagram analysis means it benefits from OT-specific extension to adequately capture physical/safety consequence, which the base STRIDE categories do not explicitly address.

#### Attack Trees

- A goal-oriented, hierarchical representation starting from a defined attacker objective (e.g., "cause unsafe overpressure in Reactor Vessel 3") and decomposing it into the specific technical and procedural steps required to achieve it
- Particularly well-suited to OT threat modeling because industrial attack objectives are often physically concrete and can be traced backward through the specific control logic, network paths, and safety interlocks that would need to be bypassed or manipulated

```mermaid
flowchart TD
    GOAL["Goal: Unsafe overpressure (svg_diagram)<br/>in Reactor Vessel 3"]
    A1["Manipulate pressure<br/>setpoint via HMI"]
    A2["Disable/spoof<br/>safety interlock"]
    A3["Compromise SIS<br/>controller directly"]

    B1["Obtain HMI credentials<br/>(phishing, weak password)"]
    B2["Exploit HMI software<br/>vulnerability"]
    C1["Compromise engineering<br/>workstation, modify SIS logic"]
    C2["Exploit unpatched SIS<br/>network protocol vulnerability"]

    GOAL --> A1
    GOAL --> A2
    GOAL --> A3
    A1 --> B1
    A1 --> B2
    A2 --> C1
    A3 --> C2
```

#### ICS Cyber Kill Chain

- An extension of the traditional Lockheed Martin Cyber Kill Chain, adapted specifically for ICS environments and formalized in analyses such as the SANS/Dragos two-stage ICS kill chain model
- **Stage 1 (Cyber Intrusion Preparation and Execution):** reconnaissance, initial compromise, and establishing persistence within the IT/enterprise environment — largely resembling traditional IT intrusion methodology
- **Stage 2 (ICS Attack Development and Execution):** ICS-specific reconnaissance (learning the process, control logic, and safety systems), developing and testing a capability against that specific environment, and executing the attack against the physical process — this stage requires attacker knowledge and effort qualitatively different from general IT exploitation
- Threat modeling using this framework explicitly separates "getting into the network" from "understanding and manipulating the physical process," recognizing that the second stage is where OT-specific expertise and often the longest dwell time is required by real-world attackers

#### Consequence-driven Cyber-informed Engineering (CCE)

- A methodology (developed originally at Idaho National Laboratory) that inverts the typical threat-modeling starting point: rather than beginning with likely threats and working forward to consequence, CCE begins with the **worst-case physical consequence** an organization must prevent, then works backward to identify the engineering and cyber pathways that could realize it
- Particularly suited to the highest-consequence, lowest-probability scenarios (major safety or environmental events) where waiting for threat-likelihood data before acting would be an inappropriate risk posture given the severity of what's being protected against
- [Speculation] CCE's consequence-first framing is sometimes viewed as complementary to, rather than a replacement for, threat/likelihood-based models — using CCE for the small set of truly catastrophic scenarios while applying more conventional threat modeling broadly across the rest of the environment.

### The Threat Modeling Process for an Industrial System

```mermaid
flowchart TD
    S1["1. Define Scope (svg_diagram)<br/>System, zone, or process under analysis"]
    S2["2. Decompose the System<br/>Data flows, trust boundaries, assets"]
    S3["3. Identify Threats<br/>Per methodology (STRIDE, attack trees, etc.)"]
    S4["4. Map to Physical Consequence<br/>Trace cyber threat to process impact"]
    S5["5. Assess Existing Controls<br/>What mitigations already exist"]
    S6["6. Identify Gaps &<br/>Prioritize Mitigations"]
    S7["7. Validate & Iterate<br/>Update as system changes"]

    S1 --> S2 --> S3 --> S4 --> S5 --> S6 --> S7
    S7 -.feedback.-> S1
```

#### 1. Define Scope

Establish clear boundaries — a specific zone/conduit (aligning with the IEC 62443-3-2 partitioning), a single system, or an entire process unit — since threat modeling an entire facility at once typically produces an unmanageably large and shallow analysis.

#### 2. Decompose the System

Document data flows, trust boundaries, and asset relationships — often visualized as a data flow diagram overlaid on the zone/conduit architecture, identifying every point where data or control commands cross a trust boundary.

#### 3. Identify Threats

Apply the chosen methodology systematically across the decomposed system, generating a candidate list of threat scenarios.

#### 4. Map to Physical Consequence

**Key Points**

This step is the most distinctively OT-specific: each identified cyber threat scenario must be traced through to its potential physical outcome, requiring direct collaboration with process/safety engineers who understand what a given control manipulation would actually cause in the physical process — a step with no clean IT analog, since IT threat modeling typically stops at "data compromised" or "system unavailable" rather than needing to model downstream physical causality.

#### 5. Assess Existing Controls

Evaluate what mitigations (technical, procedural, physical) already exist along each identified attack path — including independent safety systems that may prevent a cyber-induced unsafe state even if the control system itself is compromised, a defense-in-depth consideration unique to safety-instrumented environments.

#### 6. Identify Gaps and Prioritize

Rank identified gaps by resulting risk (informed by the qualitative/quantitative risk assessment methodologies applied to the traced consequences) to prioritize mitigation investment.

#### 7. Validate and Iterate

Threat models should be revisited when the system changes (new components, network changes, process modifications) or when new threat intelligence emerges — a static, one-time threat model becomes stale as both the environment and threat landscape evolve.

### Practical Example

**Example**

A condensed threat model excerpt for a water treatment chlorine dosing system:

| Step | Detail |
| --- | --- |
| Threat | Attacker gains HMI access via compromised remote-access VPN credentials |
| STRIDE category | Spoofing (impersonating legitimate operator), Tampering (modifying dosing setpoint) |
| Attack path | Phishing → VPN credential theft → HMI session → dosing setpoint manipulation |
| Physical consequence (via engineering collaboration) | Over-dosing could occur, but independent chlorine residual analyzer with hard-wired shutoff (SIS) would trip on out-of-range reading, physically preventing unsafe discharge |
| Existing control | Independent SIS with hard-wired trip, separate from the HMI/PLC control path |
| Residual risk | Reduced from "high" to "medium" given the independent safety layer — but VPN access control remains a gap warranting MFA enforcement |
| Recommended mitigation | Enforce multi-factor authentication on remote VPN access; add anomaly detection on setpoint change frequency/magnitude |

### Relationship to Other Risk Assessment Standards

- **IEC 62443-3-2:** threat modeling is a core input to the risk assessment process defined in this standard, feeding the identification of realistic attack scenarios used to derive SL-Targets per zone/conduit
- **IEC 62443-4-1:** requires threat modeling as an explicit practice (under the Secure by Design practice area) during product development, applied at the component/product level rather than the deployed-system level covered here
- **NIST SP 800-82:** references threat modeling concepts as part of its broader ICS risk management guidance, generally without prescribing a single mandatory methodology
- **MITRE ATT&CK for ICS:** a widely referenced knowledge base of adversary tactics and techniques specific to industrial control systems, frequently used to inform and validate threat model scenarios with real-world-observed adversary behavior rather than purely theoretical threat enumeration

### Common Pitfalls

- Conducting threat modeling exclusively within a cybersecurity team, without process/safety engineering involvement — resulting in technically plausible but physically inaccurate (or physically impossible) attack scenarios, and missing legitimate physical consequences that a purely IT-oriented analyst would not anticipate
- Treating threat modeling as a one-time compliance exercise rather than a living artifact updated as the system and threat landscape evolve
- Over-rotating on sophisticated, low-likelihood nation-state scenarios while under-prioritizing higher-likelihood, lower-sophistication threats (e.g., ransomware incidentally affecting OT via IT/OT boundary weaknesses) that in practice account for a large share of real-world industrial incidents
- Failing to account for independent safety layers (SIS) as genuine risk-reducing controls in the threat model, leading to overstated residual risk that then misallocates mitigation investment away from the actual highest-value gaps

### Conclusion

Threat modeling for industrial systems requires extending general cybersecurity threat modeling methodologies — STRIDE, attack trees, kill-chain analysis — with explicit attention to physical process consequence, safety system interaction, and the collaborative involvement of engineering expertise that pure cybersecurity analysis cannot supply alone. Whether applied through conventional threat/likelihood-driven approaches or the consequence-first CCE methodology for the highest-severity scenarios, effective industrial threat modeling directly feeds the zone/conduit risk assessment and Security Level determination processes at the heart of IEC 62443, making it a foundational rather than optional element of a mature OT security program.

**Related Topics**

- MITRE ATT&CK for ICS Framework and Adversary Technique Mapping
- Consequence-driven Cyber-informed Engineering (CCE) Methodology in Depth
- IEC 62443-3-2 Risk Assessment and Zone/Conduit Derivation
- ICS Cyber Kill Chain: Historical Incident Case Studies (Stuxnet, Industroyer, TRITON)
- Independent Safety Instrumented System (SIS) Design as a Threat Mitigation Layer
- Attack Tree Construction and Analysis Techniques
- Collaborative Threat Modeling Workshops with Process and Safety Engineering Teams