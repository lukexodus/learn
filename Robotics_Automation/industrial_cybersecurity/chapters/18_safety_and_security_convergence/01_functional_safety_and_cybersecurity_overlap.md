## Functional Safety and Cybersecurity Overlap


### Overview

**Functional safety (FS)** is the discipline of ensuring that a system performs its safety functions correctly in response to inputs and failures, so that risk of harm to people, environment, and assets is reduced to a tolerable level. **Cybersecurity (CS)** is the discipline of protecting systems from intentional, malicious compromise of confidentiality, integrity, and availability (the CIA triad). In Industrial Control Systems (ICS) and Operational Technology (OT), the two disciplines meet at a single point: a safety function is implemented by programmable, networked electronic equipment, and that equipment can be attacked.

The classical assumption behind functional safety standards was that hazards arise from random hardware failures and systematic (design) faults. Cybersecurity introduces a third source: **deliberate, intelligent, adaptive adversaries**, whose actions are neither random nor statistically predictable. This breaks the probabilistic foundation of many safety calculations.

### Foundational Definitions

| Term | Definition |
| --- | --- |
| Safety Instrumented System (SIS) | An independent layer of sensors, logic solvers, and final elements that performs one or more Safety Instrumented Functions (SIFs) |
| Safety Instrumented Function (SIF) | A specific protective action (e.g., emergency shutdown on high pressure) with an assigned Safety Integrity Level |
| Safety Integrity Level (SIL) | A discrete level (1 to 4) of required risk reduction for a safety function, defined in IEC 61508 and IEC 61511 |
| Security Level (SL) | A discrete level (1 to 4) of required protection against attackers of increasing capability, defined in IEC 62443 |
| Security Level Target (SL-T) | The desired security level for a zone or conduit |
| Security Level Achieved (SL-A) | The security level actually delivered by the implemented design |
| Safety Integrity | Probability of a safety function performing satisfactorily under stated conditions |
| Security Integrity | Assurance that data and functions are not altered by unauthorized parties |

**Key Points**

- Safety protects **the world from the system**; security protects **the system from the world**. In OT, a security failure frequently becomes a safety failure.
- SIL and SL are **not interchangeable** and **not numerically equivalent**. A SIL 3 function does not imply SL 3, and vice versa.
- Both disciplines are lifecycle-based, risk-driven, and produce layered defenses, which is why they can be integrated.

### Relevant Standards Landscape

| Standard | Scope | Relevance to the Overlap |
| --- | --- | --- |
| IEC 61508 | Generic functional safety of E/E/PE systems | Parent safety standard; edition 2 (2010) is the current published edition as of this writing (verify against the IEC catalog for updates) |
| IEC 61511 | Functional safety in the process industry (SIS) | Requires a security risk assessment for SIS (clause 8.2.4 in the 2016 edition) |
| IEC 62443 | Security for Industrial Automation and Control Systems (IACS) | Defines zones, conduits, security levels, and secure development lifecycle |
| ISA-TR84.00.09 | Cybersecurity related to the functional safety lifecycle | Technical report mapping security activities onto the SIS lifecycle |
| IEC TR 63069 | Framework for functional safety and security in industrial automation | Introduces the concept of addressing security threats that can affect safety |
| IEC TR 63074 | Security aspects related to functional safety of safety-related control systems | Machinery-oriented guidance on security influencing safety functions |
| ISO 21434 | Road vehicle cybersecurity engineering | Automotive analogue; paired with ISO 26262 |
| NIST SP 800-82 | Guide to ICS security | General ICS security guidance including safety considerations |

**Note:** Clause numbers and edition details differ between editions and should be verified against the current text before citing in formal documentation.

### Why the Overlap Exists

Modern safety systems share characteristics with general IT systems that create shared attack surface:

1. **Programmable logic solvers** running firmware and configuration logic
2. **Engineering workstations** that download logic and parameters
3. **Networked communication** (OPC, Modbus TCP, PROFINET/PROFIsafe, Ethernet/IP CIP Safety, HART-IP)
4. **Integration with the Basic Process Control System (BPCS)** for shared data, alarms, and historians
5. **Remote access and vendor maintenance** channels
6. **Supply chain dependencies** on third-party firmware, libraries, and components

Historically, safety systems relied on isolation ("air gap") and obscurity. Convergence, remote maintenance, and digitalization have eroded that assumption.

### Comparative Analysis: Safety vs Security

| Dimension | Functional Safety | Cybersecurity |
| --- | --- | --- |
| Primary concern | Prevent harm from hazards | Prevent unauthorized compromise |
| Failure model | Random hardware faults, systematic faults | Intentional attacks, exploited vulnerabilities |
| Threat source | Component aging, design error, human error | Adversaries with intent and capability |
| Risk quantification | Probabilistic (PFDavg, PFH, failure rates) | Largely qualitative or semi-quantitative (threat, vulnerability, consequence) |
| Predictability | Statistically characterizable | Adaptive; changes as attackers learn |
| Fail state preference | Fail-safe (de-energize to trip) | Fail-secure (deny access) or fail-open depending on context |
| Change management | Rigorous, infrequent (Management of Change) | Frequent (patching, updates) |
| Typical lifecycle | Decades of stable operation | Continuous threat evolution |
| Availability stance | Often accepts spurious trips for safety | Availability is a CIA property to preserve |
| Documentation | Safety Requirement Specification (SRS), safety manual | Security policy, security requirements, threat model |

### Areas of Conflict and Tension

Understanding where the disciplines pull in opposite directions is essential for co-engineering.

**1. Patching vs. Proof-Testing and Certification**

Security demands timely patching. Safety-certified firmware is validated for a specific version; changing it can invalidate the certification and requires re-validation and Management of Change (MOC).

**2. Fail-Safe vs. Fail-Secure**

- A door on a chemical plant control room that must **fail open** for evacuation (safety) conflicts with a physical access control that must **fail closed** (security).
- In logic terms, a safety function may need to accept a trip command from any authorized source without delay, while security may add authentication latency.

**3. Timing and Determinism**

Safety functions have strict response-time budgets (process safety time). Security controls such as deep packet inspection, encryption, or authentication handshakes add latency and jitter that can violate timing assumptions.

**4. Availability vs. Confidentiality**

Security in IT often prioritizes confidentiality. In OT safety, availability and integrity dominate. A security control that locks out an operator during an emergency is a hazard.

**5. Access Control vs. Emergency Access**

Strong authentication and lockout policies can block operators in emergencies. Break-glass procedures reconcile this but must themselves be secured and audited.

**6. Independence vs. Integration**

IEC 61511 emphasizes **independence** of the SIS from the BPCS to avoid common-cause failure. Security-driven centralization (single sign-on, shared logging, unified patch management) can reintroduce common cause paths.

**7. Diagnostics and Monitoring**

Security monitoring wants visibility into SIS traffic. Safety wants to avoid any active scanning or unexpected traffic to safety controllers, which can cause spurious trips or degrade performance.

### Areas of Synergy

- **Shared risk-based lifecycle:** Both use hazard/threat identification, risk assessment, requirement allocation, verification, validation, operation, and decommissioning.
- **Defense in depth:** The layers of protection concept (LOPA) in safety has a direct parallel in layered security controls.
- **Segregation:** Zoning and conduits (IEC 62443) support safety independence.
- **Integrity mechanisms:** CRC checks, sequence counters, and watchdogs in safety protocols (the "black channel" principle) also provide some tamper evidence, though they are **not** security controls.
- **Change control:** Safety MOC processes can be extended to cover security-relevant changes.
- **Competence management:** Both require defined roles, training, and independence of assessment.

### The Black Channel Principle and Its Security Limits

Safety communication protocols such as **PROFIsafe** and **CIP Safety** use the **black channel** approach: the safety layer does not trust the underlying transport and adds its own error-detection mechanisms.

Typical safety-layer defenses include:

- Sequence numbering (detect loss, repetition, insertion, incorrect sequence)
- Time expectation via watchdogs (detect delay)
- Connection authentication via unique identifiers (detect masquerade in the sense of misrouted frames)
- Data integrity via CRC (detect corruption)

**Critical limitation:** These mechanisms are designed against **random** communication errors, not against a **malicious** actor. CRCs are not cryptographic; an attacker who understands the protocol can compute valid CRCs and sequence numbers. Therefore, the black channel does **not** provide security. Security must be layered around it (segmentation, authenticated channels, access control), and behavior may vary by vendor implementation.

### Threat Scenarios Where Security Compromise Causes Safety Impact

| Scenario | Attack Vector | Safety Consequence |
| --- | --- | --- |
| Logic modification | Compromised engineering workstation downloads altered SIS logic | SIF fails to trip or trips inappropriately |
| Bypass abuse | Attacker sets maintenance override or bypass | Safety function silently disabled |
| Sensor spoofing | Manipulated field signals or transmitter configuration | Logic solver receives false process values |
| Setpoint tampering | Trip setpoints or alarm limits altered via network | Protection acts too late or too early |
| Denial of service | Flooding safety network or controller | Loss of communication, spurious trip, or loss of view |
| Firmware tampering | Malicious firmware uploaded to logic solver | Persistent, hard-to-detect defeat of safety function |
| Common-cause exploit | Same vulnerable component in BPCS and SIS | Simultaneous loss of control and protection layers |
| Remote access abuse | Compromised vendor VPN account | Attacker reaches SIS network |

**Real-world reference: TRITON/TRISIS (2017).** Malware targeted Schneider Electric Triconex safety controllers at a petrochemical facility. The attackers aimed to reprogram the SIS, and a fault in their code caused a safe shutdown that exposed the intrusion. It is widely cited as the first publicly documented malware specifically engineered to attack a safety system. Details of attribution and technical specifics should be cross-checked against primary reports (for example, published analyses by Mandiant and Dragos) [Unverified: precise technical details vary across public reports].

### Integrated Lifecycle Model

The safety lifecycle (IEC 61511) and security lifecycle (IEC 62443) can be aligned phase by phase.

| Safety Lifecycle Phase | Aligned Security Activity |
| --- | --- |
| Hazard and risk analysis (HAZOP, LOPA) | Cyber-informed threat identification; consider cyber causes of hazardous scenarios |
| Allocation of safety functions to layers | Zone and conduit design; assign SL-T to SIS zone |
| Safety Requirements Specification | Security requirements specification for the SIS zone |
| Design and engineering | Secure architecture; hardening; secure development practices |
| Installation, commissioning, validation | Security configuration verification; penetration/vulnerability testing (carefully, in a test environment) |
| Operation and maintenance | Patch management, monitoring, access control, backup, incident response |
| Modification (MOC) | Security impact analysis on every change |
| Decommissioning | Secure disposal, credential revocation, data sanitization |

```mermaid
flowchart TD
    A[Hazard and Risk Assessment<br/>HAZOP / LOPA] --> B[Cyber Risk Assessment<br/>Threats and Vulnerabilities]
    B --> C{Cyber cause of<br/>hazardous event credible?}
    C -- Yes --> D[Add cyber-related scenarios<br/>to LOPA / safety case]
    C -- No --> E[Document rationale]
    D --> F[Allocate SIL to SIFs]
    E --> F
    F --> G[Define zones and conduits<br/>Assign SL-T to SIS zone]
    G --> H[Safety Requirements Spec<br/>+ Security Requirements Spec]
    H --> I[Design, Engineer, Harden]
    I --> J[Validate: FAT / SAT<br/>Safety + Security verification]
    J --> K[Operate and Maintain<br/>Monitor, Patch, Proof-test]
    K --> L{Change requested?}
    L -- Yes --> M[MOC with<br/>Security Impact Analysis]
    M --> I
    L -- No --> K
```

### Integrating Cyber Risk into Process Hazard Analysis

A recommended practice is to ask, during HAZOP or LOPA, whether each hazardous deviation could be **caused or enabled by a cyber event**, and whether the **independent protection layers (IPLs)** remain independent under an attacker model.

**Example: Cyber-informed LOPA**

Consider a reactor overpressure scenario.

| Element | Conventional LOPA | Cyber-Informed Consideration |
| --- | --- | --- |
| Initiating event | BPCS pressure loop failure, frequency $f_{IE}$ | Attacker manipulates BPCS setpoint or blocks control |
| IPL 1: BPCS alarm and operator response | PFD 0.1 | Alarm suppressed or spoofed by the same attacker |
| IPL 2: SIS high-pressure trip | PFD 0.01 (SIL 2) | SIS logic altered or bypassed |
| IPL 3: Pressure relief valve | PFD 0.01 | Mechanical, independent of cyber compromise |

The conventional mitigated event frequency is:

$$f_{mitigated} = f_{IE} \times PFD_{IPL1} \times PFD_{IPL2} \times PFD_{IPL3}$$

For $f_{IE} = 0.1\ \text{yr}^{-1}$:

$$f_{mitigated} = 0.1 \times 0.1 \times 0.01 \times 0.01 = 1 \times 10^{-6}\ \text{yr}^{-1}$$

**Cyber-informed observation:** If a single attacker can defeat IPL 1 and IPL 2 together (because they share a network, workstation, or credentials), the assumption of **independent** PFDs is invalid. The realistic residual protection may rest almost entirely on the **mechanical relief valve**, which highlights why non-programmable, inherently secure safeguards remain highly valuable. [Inference: the degree of degradation depends on the specific architecture and attacker capability.]

### Security Levels vs. Safety Integrity Levels

| Attribute | SIL (IEC 61508/61511) | SL (IEC 62443) |
| --- | --- | --- |
| Protects against | Random and systematic faults | Intentional attack |
| Basis | Probability of failure on demand | Attacker capability, resources, motivation |
| Levels | SIL 1 to SIL 4 | SL 1 to SL 4 |
| Metric | PFDavg (low demand), PFH (high demand) | Qualitative capability mapping |
| Applied to | Safety function | Zone or conduit |

**IEC 62443 Security Level definitions (simplified):**

- **SL 1:** Protection against casual or coincidental violation
- **SL 2:** Protection against intentional violation using simple means, low resources, generic skills, low motivation
- **SL 3:** Protection against intentional violation using sophisticated means, moderate resources, IACS-specific skills, moderate motivation
- **SL 4:** Protection against intentional violation using sophisticated means, extended resources, IACS-specific skills, high motivation

**Important:** Do not equate SIL 3 with SL 3. A SIS zone's SL-T should be derived from a **cyber risk assessment** that considers the consequence of SIF failure, not copied from the SIL.

### Zones, Conduits, and SIS Segregation

IEC 62443-3-2 introduces partitioning the system into **zones** (groupings of assets with common security requirements) connected by **conduits** (communication paths). For safety systems, a widely recommended pattern is to place the SIS in its own dedicated zone.

```mermaid
flowchart LR
    subgraph L4[Enterprise Zone]
        ERP[Business Systems]
    end
    subgraph DMZ[Industrial DMZ]
        HIST[Historian Mirror]
        JUMP[Jump Host / Remote Access]
    end
    subgraph L2[Control Zone - BPCS]
        HMI[HMI / SCADA]
        PLC[BPCS Controllers]
    end
    subgraph SISZ[Safety Zone - SIS]
        SISLS[SIS Logic Solver]
        SISEWS[SIS Engineering Workstation]
    end
    subgraph L0[Field Zone]
        SENS[Sensors]
        FE[Final Elements]
    end

    ERP --> DMZ
    DMZ -->|Firewall Conduit| L2
    L2 -->|Restricted Conduit<br/>Read-only where possible| SISZ
    SISZ --> SENS
    SISZ --> FE
    PLC --> SENS
    PLC --> FE
    SISEWS -.->|Dedicated, controlled path| SISLS
```

**Key design rules for the SIS zone:**

- Default deny at the zone boundary; explicitly permit only required protocols and directions.
- Prefer **unidirectional** or **read-only** data flow from SIS to BPCS/historian where feasible (for example, data diodes or read-only communication configurations).
- Restrict SIS programming access to a dedicated engineering workstation, ideally not permanently connected.
- Avoid using the SIS network for general-purpose traffic.
- Physically protect the SIS logic solver with key-switch modes (for example, "RUN" vs "PROGRAM" mode) and monitor mode changes. Vendor implementations differ, and the behavior of key-switches should be verified in the vendor safety manual.

### Countermeasures That Serve Both Disciplines

**Technical controls**

- **Network segmentation and firewalls** with allow-listed industrial protocol inspection
- **Hardware key-switches / mode locks** on safety controllers
- **Application allow-listing** on engineering workstations
- **Cryptographic signing** of firmware and logic (where vendor supports it)
- **Integrity monitoring** of SIS logic, comparing running logic against a known-good baseline (hash comparison)
- **Secure remote access** with multi-factor authentication, session recording, and just-in-time approval
- **Physical security** of cabinets, junction boxes, and engineering ports
- **Passive network monitoring** (avoid active scanning of safety devices)
- **Independent, non-programmable safeguards** (mechanical relief, hardwired trips) as last-resort layers

**Procedural controls**

- Bypass management with authorization, time limits, and compensating measures
- Security-aware MOC
- Coordinated incident response between process safety, operations, and cybersecurity teams
- Joint competence and cross-training
- Periodic proof testing that includes verification of logic integrity, not only sensor and valve function
- Backup and verified restore of SIS configuration, stored offline

### Example: Logic Integrity Verification

A practical control is to periodically compare the SIS logic on the controller against a trusted, offline reference. The snippet below illustrates a conceptual hash comparison workflow. It is a **generic illustration** and not vendor-specific; real safety controllers expose logic identifiers, checksums, or "application CRC/signature" values through vendor tooling, and the exact mechanism varies.

```python
import hashlib
import hmac
from pathlib import Path

def sha256_file(path: str) -> str:
    """Compute SHA-256 of a file in chunks."""
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()

def verify_sis_logic(exported_logic: str, baseline_hash_file: str) -> bool:
    """
    Compare an exported SIS logic archive against a stored baseline hash.
    The baseline hash should be stored offline / on read-only, access-controlled media.
    """
    current = sha256_file(exported_logic)
    baseline = Path(baseline_hash_file).read_text().strip().lower()
    # constant-time comparison to avoid trivial timing side channels
    return hmac.compare_digest(current, baseline)

if __name__ == "__main__":
    ok = verify_sis_logic("sis_logic_export.bin", "baseline_sha256.txt")
    print("Logic integrity verified" if ok else "MISMATCH - initiate incident and MOC review")
```

**Output**



```
Logic integrity verified
```

or, when the export differs from the baseline:



```
MISMATCH - initiate incident and MOC review
```

**Key Points**

- The baseline must be created at commissioning or after an approved MOC, and stored where an attacker on the OT network cannot modify it.
- The export mechanism itself must be trusted; a compromised workstation could export a clean-looking file. Behavior varies by vendor.
- A hash mismatch is a trigger for investigation, not proof of an attack (legitimate uncontrolled change is also possible).

### Example: Firewall Rule Concept for a SIS Conduit

The following is a **conceptual** default-deny policy expressed as a table rather than vendor syntax, since firewall implementations differ.

| Rule | Source | Destination | Protocol/Port | Action | Rationale |
| --- | --- | --- | --- | --- | --- |
| 1 | SIS Zone | Historian (DMZ) | Vendor read-only data protocol | Allow (outbound only) | Export diagnostics and events |
| 2 | SIS EWS | SIS Logic Solver | Vendor programming protocol | Allow, time-window, logged | Controlled maintenance |
| 3 | BPCS Zone | SIS Zone | Minimal process data exchange | Allow, read-only | Alarm/status only |
| 4 | Any | SIS Zone | Any | **Deny and log** | Default deny |
| 5 | SIS Zone | Internet | Any | **Deny** | No direct external connectivity |

### Cyber-Related Failure Modes to Address in the Safety Case

A safety case (or Safety Requirements Specification) can be extended with a cyber-related view:

- **Loss of safety function** (SIF fails to act on demand)
- **Spurious activation** (SIF acts without a real demand, causing shutdown and secondary hazards)
- **Degraded performance** (response time exceeds process safety time)
- **Undetected dangerous failure** (attacker hides the defeat from diagnostics and operators)
- **Loss of visibility** (operators cannot see safety status)
- **Common-cause compromise** (BPCS and SIS defeated together)

For each, document: the credible cyber initiating cause, existing preventive controls, detection capability, and response.

### Roles and Governance

| Role | Responsibility in the Overlap |
| --- | --- |
| Process safety engineer | Owns HAZOP/LOPA, SIL determination, SRS; identifies cyber-enabled hazard scenarios |
| Control system engineer | Implements SIS and BPCS; applies secure configuration |
| OT security engineer | Owns threat modeling, zone/conduit design, monitoring |
| Operations | Executes bypass procedures, responds to alarms, first responder |
| Management | Resolves safety-security trade-offs; accountable for risk acceptance |
| Vendor / integrator | Provides safety manual, secure development evidence, patch guidance |

**Recommended practice:** Establish a joint safety-security review board or embed security representation into existing HAZOP, MOC, and incident review meetings so trade-offs are decided with both perspectives present.

### Decision Framework for Trade-Offs

When a security control conflicts with a safety requirement, use a structured approach:

1. **Identify** the specific safety function and its process safety time.
2. **Quantify or characterize** the security control's effect (latency, availability, access impact).
3. **Evaluate alternatives** (e.g., compensating controls, alternate placement, out-of-band monitoring).
4. **Apply the principle:** *safety function must not be degraded by a security control without an accepted, documented risk decision.*
5. **Document** the decision, residual risk, and review triggers.
6. **Verify** by testing in a representative (non-production) environment where possible.

### Common Pitfalls

- Treating SIL and SL as equivalent or deriving one directly from the other
- Assuming the black channel provides security
- Running active vulnerability scans against live safety controllers
- Leaving the safety controller key-switch in PROGRAM mode
- Sharing credentials or engineering workstations between BPCS and SIS
- Omitting cyber scenarios from HAZOP and LOPA, thereby overstating IPL independence
- Applying patches without MOC and safety re-validation
- Relying solely on the air gap concept despite USB media, laptops, and vendor remote access
- Keeping only online backups that an attacker could also corrupt

### Verification and Validation Considerations

- **Factory and site acceptance testing** should include security configuration checks (hardening baselines, disabled services, credential changes from defaults).
- **Proof testing** intervals in safety are set by SIL calculations; add periodic **security testing** (configuration audit, integrity check) on a risk-based schedule.
- **Penetration testing** of safety-related systems should be limited to test/staging replicas or heavily controlled windows with safety oversight, because aggressive testing can cause spurious trips. [Inference: acceptable testing intensity depends on the device and vendor guidance.]
- **Assurance evidence** may combine functional safety assessment (for example, IEC 61508 assessment) with security certification (for example, IEC 62443-4-1 for development processes and IEC 62443-4-2 for component requirements). Certification schemes and scope vary by certification body.

### Conclusion

Functional safety and cybersecurity overlap wherever a programmable, connected system performs a protective function. The disciplines share risk-based lifecycles and layered-defense philosophies, but differ in threat model, quantification approach, and change tolerance. Effective convergence requires that cyber-caused scenarios be examined in process hazard analysis, that safety systems live in dedicated, tightly controlled security zones, that the black channel not be mistaken for a security control, and that governance forces safety and security teams to resolve trade-offs jointly. Non-programmable, inherently independent safeguards remain a critical backstop when digital layers may be compromised.

### Next Steps

- Deepen threat modeling for SIS using STRIDE or attack trees, and map results into LOPA
- Study IEC 62443-3-2 zone and conduit risk assessment procedures in detail
- Study IEC 62443-4-2 component requirements and IEC 62443-4-1 secure development lifecycle
- Review ISA-TR84.00.09 for lifecycle-aligned security activities in SIS
- Analyze the TRITON/TRISIS incident from primary vendor and researcher reports
- Learn safety protocol internals (PROFIsafe, CIP Safety) and their security limitations
- Explore Security Level determination (SL-T, SL-C, SL-A) and gap analysis
- Investigate STPA-Sec and Cyber PHA (CPHA) as integrated hazard and security analysis methods
- Practice cyber-informed HAZOP workshops using a sample process scenario
- Study bypass management, MOC, and incident response integration between safety and security

**Related Topics**

- Safety Instrumented Systems architecture and SIL verification
- Layers of Protection Analysis (LOPA)
- IEC 62443 zones, conduits, and security levels
- Cyber PHA and STPA-Sec
- Secure remote access for OT vendors
- Management of Change with security impact analysis
- TRITON/TRISIS case study
- Industrial DMZ design and unidirectional gateways
- ICS incident response and coordinated safety-security drills