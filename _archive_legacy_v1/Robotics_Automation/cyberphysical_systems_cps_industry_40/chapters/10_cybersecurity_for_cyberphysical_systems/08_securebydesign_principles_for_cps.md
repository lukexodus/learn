## Secure-by-Design Principles for CPS


### Overview and Conceptual Foundation

Secure-by-design is an engineering philosophy in which cybersecurity is treated as a fundamental design requirement integrated from the earliest stages of a Cyber-Physical System's lifecycle, rather than as a set of controls layered on after deployment. This represents a deliberate contrast to the historical pattern in industrial automation, where control systems were often designed purely for functional and safety performance, with security addressed reactively—if at all—only after vulnerabilities were discovered in operational environments. Secure-by-design principles apply across the full CPS supply chain: component manufacturers, system integrators, and asset owners each bear responsibility for embedding security considerations appropriate to their role.

### Why Retrofitting Security Is Insufficient

Attempting to add security controls to a CPS after design and deployment faces structural limitations that secure-by-design approaches are intended to avoid:

- **Architectural constraints**: a control system architected without security in mind may lack the processing headroom, memory, or communication bandwidth needed to support cryptographic operations or authentication mechanisms added later.
- **Compensating control dependency**: retrofit security frequently relies on external compensating controls (network segmentation, monitoring) rather than controls native to the device or system itself, leaving residual risk if those external controls fail or are bypassed.
- **Cost asymmetry**: security defects addressed during design are substantially less costly to remediate than the same defects discovered after a system has been deployed across many installations, particularly for embedded field devices with long service lifespans.

```mermaid
flowchart LR
    A[Requirements & Threat Modeling] --> B[Secure Architecture Design]
    B --> C[Secure Implementation]
    C --> D[Security Verification & Testing]
    D --> E[Secure Deployment & Commissioning]
    E --> F[Ongoing Vulnerability Management]
    F -.->|Feedback into Future Designs| A
```

### Core Secure-by-Design Principles

**Least Privilege**

Every component, process, and user account should operate with the minimum set of permissions necessary to perform its intended function. In CPS contexts, this extends to device-level design: a sensor node should be architected such that even if compromised, its access to the broader network and its ability to issue commands to other devices is inherently limited by design rather than solely by external firewall rules.

**Defense in Depth**

Security should not rely on any single control; multiple independent layers of protection should be designed such that the failure of one layer does not result in total system compromise. For CPS, this typically spans network segmentation, device-level authentication, application-layer integrity checks, and independent safety interlocks that operate regardless of the state of the cybersecurity controls above them.

**Secure Defaults**

Systems should ship with security-enabling configurations active by default, rather than requiring the asset owner to actively enable security features. Historically, many industrial devices shipped with default credentials, open diagnostic ports, or unauthenticated protocol modes enabled by default—a pattern secure-by-design practices explicitly reverse by requiring explicit, informed action to weaken security rather than to enable it.

**Minimal Attack Surface**

Unnecessary functionality, open network ports, and unused communication protocols should be disabled or removed entirely rather than left present but unused, since every enabled feature represents a potential entry point regardless of whether it is actively used in a given deployment.

**Fail-Safe Design**

When a security mechanism fails or a fault condition is detected, the system should default to a safe state rather than an insecure or hazardous one. This principle intersects directly with functional safety engineering: a CPS security failure should never itself become the cause of an unsafe physical outcome, meaning safety-relevant fail-safe behavior must be architecturally independent of the cybersecurity control layer's own failure modes.

**Cryptographic Agility**

Given the multi-decade service lifespans common to CPS field devices, secure-by-design architectures increasingly emphasize designing systems with the ability to update cryptographic algorithms and keys over time, rather than hardcoding algorithm choices that may become obsolete or vulnerable well before the device's operational life ends.

### Secure Development Lifecycle (SDL) for CPS Components

Component vendors implementing secure-by-design principles typically follow a structured Secure Development Lifecycle, reflected in standards such as IEC 62443-4-1, which specifies process requirements including:

- **Security requirements definition**: explicitly defining security requirements alongside functional requirements at project inception, rather than treating security as an unstated implicit expectation.
- **Threat modeling**: systematically identifying potential attack vectors and adversary capabilities relevant to the component's intended deployment context before implementation begins.
- **Secure coding practices**: applying defensive coding standards specifically relevant to embedded and real-time systems, including careful memory management practices given the prevalence of memory-safety vulnerabilities in historically documented ICS component flaws.
- **Security testing**: incorporating static analysis, fuzz testing of protocol implementations, and penetration testing as a standard part of the verification process rather than an optional or post-hoc activity.
- **Vulnerability disclosure and patch management processes**: establishing a defined process for receiving, triaging, and remediating vulnerabilities discovered after release, including coordinated disclosure practices with security researchers.

### Threat Modeling as a Design Input

Secure-by-design approaches treat threat modeling as an integral design activity rather than a compliance checkbox. Common structured approaches include:

- **STRIDE**: categorizing threats by Spoofing, Tampering, Repudiation, Information Disclosure, Denial of Service, and Elevation of Privilege, applied systematically against each system component and data flow.
- **Attack trees**: modeling the discrete steps an adversary would need to take to achieve a specific malicious objective (e.g., manipulating a safety-critical setpoint), helping designers identify and harden the most consequential attack paths.
- **CPS-specific threat modeling**: extending traditional IT threat modeling frameworks to explicitly account for the physical consequences of cyber compromise, since a CPS threat model that stops at "data is disclosed or altered" without considering the resulting physical process impact provides an incomplete risk picture.

### Architectural Patterns Supporting Secure-by-Design

**Zero Trust Principles Adapted for OT**

While full Zero Trust Architecture (as commonly implemented in IT) assumes ubiquitous strong authentication and continuous verification, OT-adapted zero trust principles emphasize never implicitly trusting a device or communication solely because of its network location, instead requiring explicit verification at zone and conduit boundaries—an approach that complements rather than replaces the Purdue Model's segmentation structure.

**Hardware Root of Trust**

Embedding a hardware-based root of trust (a secure element, TPM, or similar) at the device level provides a tamper-resistant foundation for device identity, secure boot verification, and cryptographic key storage that cannot be easily subverted by software-only attacks, addressing the key management challenges inherent to resource-constrained CPS devices.

**Secure Boot and Firmware Integrity Verification**

Devices designed with secure boot verify the cryptographic integrity and authenticity of firmware before execution at every startup, preventing persistence of unauthorized firmware modifications even if an attacker gains temporary write access to device storage.

**Immutable and Minimal Firmware Design**

Where operationally feasible, designing device firmware to be immutable (read-only in normal operation, updatable only through an explicit, authenticated update process) reduces the attack surface available for persistent malware installation compared to architectures that permit arbitrary runtime code modification.

### Practical Example: Secure-by-Design Redesign of a Remote Terminal Unit Product Line

**Example**

An RTU manufacturer redesigns its product line to incorporate secure-by-design principles following a review that found several instances of default, unauthenticated Modbus access across its deployed installed base:

1. **Requirements phase**: security requirements are explicitly documented alongside functional requirements, including a decision to disable unauthenticated Modbus write access by default and require explicit configuration to enable it, reversing the previous default-open posture.
2. **Threat modeling**: a STRIDE-based analysis identifies that the engineering configuration interface represents the highest-risk attack surface, given its authority to modify control logic, leading to a design decision to require hardware-based multi-factor confirmation for configuration changes.
3. **Hardware root of trust integration**: the new RTU design incorporates a secure element for device identity and firmware signing key storage, enabling secure boot verification that was absent in the prior product generation.
4. **Secure development lifecycle**: the firmware codebase undergoes static analysis and protocol fuzz testing as a mandatory pre-release gate, catching several memory-safety defects in the protocol parsing code before release rather than after field deployment.
5. **Outcome**: the redesigned RTU ships with secure defaults, a documented vulnerability disclosure process, and cryptographic agility built into its firmware update mechanism, substantially reducing the retrofit security burden asset owners would otherwise face when deploying the device.

### Common Challenges

- **Backward compatibility pressure**: secure-by-design changes (disabling legacy unauthenticated protocol modes by default, for example) can break compatibility with existing installations or older peer devices, creating commercial pressure to maintain insecure defaults for compatibility reasons.
- **Real-time performance constraints**: security mechanisms such as authentication and cryptographic verification introduce processing overhead that must be carefully balanced against the deterministic timing requirements of real-time control loops, requiring security design choices informed by the resource constraints discussed in cryptography-for-constrained-devices contexts.
- **Organizational and cultural resistance**: shifting from a reactive to a design-integrated security culture often requires significant organizational change within engineering teams historically focused primarily on functional and safety performance, and the pace of this cultural shift varies considerably across vendors and sectors [Inference].
- **Long product lifecycles limiting iteration**: because CPS components remain in service for many years, secure-by-design improvements incorporated into new product generations take a correspondingly long time to propagate through the installed base, meaning legacy insecure-by-default devices will coexist with newer secure-by-design products for an extended transition period.

### Related Topics

- Security standards: IEC 62443, NIST frameworks
- Cryptography constraints in resource-limited devices
- Safety Instrumented Systems (SIS) and their security implications
- Supply chain security for industrial hardware and firmware
- Purdue Enterprise Reference Architecture and network segmentation
- Vulnerability disclosure and patch management for industrial products