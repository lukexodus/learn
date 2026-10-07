## Secure by Design Product Development


Secure by Design is an approach in which manufacturers of hardware, firmware, and software take ownership of customer security outcomes by building security into the product from concept through end of life, rather than shifting the burden of securing a product onto the operators who deploy it. For industrial products (PLCs, RTUs, protection relays, drives, HMIs, gateways, engineering software, and network appliances), the approach matters more than in general IT because these products remain in service for 15 to 30 years, are rarely patched on IT timelines, control physical processes, and are procured by asset owners who cannot inspect or rebuild them.

The concept has several converging sources. CISA's "Secure by Design" initiative (with the joint international guidance "Shifting the Balance of Cybersecurity Risk: Principles and Approaches for Secure by Design Software," first published in 2023 and updated since) defines three core principles for manufacturers. The NIST Secure Software Development Framework (SSDF, SP 800-218) provides a task-level practice catalog. ISA/IEC 62443-4-1 defines a Secure Product Development Lifecycle (SDL) for industrial automation and control system (IACS) products, and IEC 62443-4-2 defines technical security requirements for components. The EU Cyber Resilience Act (CRA) adds a regulatory dimension for products with digital elements sold in the EU. Specific clause numbers, dates, and obligations differ between revisions and jurisdictions and should be confirmed against current editions.

### Why Secure by Design Matters for Industrial Products

| Characteristic of OT Products | Security Consequence |
| --- | --- |
| Decades-long service life | Vulnerabilities discovered years after release must be addressable, and cryptography chosen today must remain sound or be replaceable |
| Infrequent patching due to availability and safety validation | Insecure defaults and latent flaws persist in the field; secure defaults and minimal attack surface are the primary defenses |
| Deterministic, resource-constrained embedded platforms | Limited capacity for heavyweight security features; design must budget for security from the start |
| Legacy protocols without authentication | Products that implement them must offer secure alternatives and safe-by-default configurations |
| Asset owners cannot inspect firmware | Trust depends on manufacturer practices, provenance, and verifiable evidence |
| Physical consequence of compromise | Security defects can become safety events; the security and safety lifecycles must be coordinated |
| Vendor-managed remote access | Product design determines whether support access is secure or a standing backdoor |

**Key Points**

- Retrofit security is expensive and often impossible in certified, long-lived products; design-stage decisions dominate the outcome.
- The manufacturer is best positioned to eliminate whole classes of vulnerabilities, whereas the operator can only compensate around them.
- Secure by Design does not mean defect-free; it means systematically reducing the likelihood and impact of defects and being transparent and responsive when they occur.

### Core Principles

CISA's guidance frames three overarching principles, which map naturally to industrial product practice:

1. **Take ownership of customer security outcomes.** The manufacturer, not the customer, is accountable for making the product secure in typical deployments. Examples: shipping without default passwords, providing security features at no extra license cost, publishing vulnerability data promptly.
2. **Embrace radical transparency and accountability.** Publish vulnerability disclosures (including CVE and CWE identification), provide software bills of materials (SBOMs), share secure-development evidence, and report honestly on security metrics.
3. **Build organizational structure and leadership to achieve these goals.** Executive ownership, dedicated product security resources, and incentives that reward security outcomes rather than only features and schedule.

These principles complement the related concept of **Secure by Default**: the product is secure in its out-of-the-box configuration, and less-secure options require deliberate, informed opt-in rather than the reverse.

### Secure Product Development Lifecycle (SDL)

ISA/IEC 62443-4-1 organizes secure development into practices spanning the full lifecycle. The grouping below reflects the standard's structure; verify practice numbering against the current edition.

| Practice Area | Purpose | Representative Activities |
| --- | --- | --- |
| Security management | Establish process, roles, and competence | Defined SDL, training, security responsibilities, process verification |
| Specification of security requirements | Define what the product must protect and how | Threat-informed requirements, target Security Level (SL-C) for components, deployment assumptions |
| Secure by design | Make sound architectural and design choices | Threat modeling, defense in depth, least privilege, attack-surface minimization, secure design review |
| Secure implementation | Write secure code | Secure coding standards, static analysis, code review, dependency control |
| Verification and validation | Demonstrate requirements are met | Security testing, fuzzing, vulnerability scanning, penetration testing, independent testing |
| Management of security-related issues | Handle discovered defects | Vulnerability intake, triage, remediation, coordinated disclosure |
| Security update management | Deliver fixes safely | Patch qualification, signed updates, customer notification, compatibility guidance |
| Security guidelines | Enable secure deployment and operation | Hardening guides, secure configuration, end-of-life and decommissioning guidance |

```mermaid
flowchart LR
    A[Concept and<br/>Requirements<br/>Threat-informed<br/>security requirements] --> B[Architecture and<br/>Design<br/>Threat modeling,<br/>secure design review]
    B --> C[Implementation<br/>Secure coding, SAST,<br/>dependency control]
    C --> D[Verification<br/>Fuzzing, pen testing,<br/>vulnerability scanning]
    D --> E[Release<br/>Signed builds, SBOM,<br/>hardening guide]
    E --> F[Operation and<br/>Maintenance<br/>PSIRT, patching,<br/>coordinated disclosure]
    F --> G[End of Life<br/>Support notice,<br/>secure decommissioning]
    F -.field findings.-> A
    D -.defects.-> C
    D -.design flaws.-> B
```

### Threat Modeling for Industrial Products

Threat modeling identifies how an adversary could attack the product and what should be done about it, before code is written. Common methods include STRIDE (Spoofing, Tampering, Repudiation, Information disclosure, Denial of service, Elevation of privilege), attack trees, and data-flow-diagram-based analysis. Industrial products require adding physical and safety dimensions to the analysis.

#### Threat Modeling Steps

1. **Define scope and assets:** What is being protected (firmware integrity, control logic, credentials, process data, availability of the control function)?
2. **Model the architecture:** Data-flow diagram showing components, trust boundaries, interfaces (network, fieldbus, serial, USB, debug ports, wireless), and external entities.
3. **Enumerate threats:** Apply STRIDE per element and interface, and add ICS-specific threats (unauthorized command messages, logic manipulation, safety-function impairment) drawn from sources such as MITRE ATT&CK for ICS.
4. **Determine mitigations:** Select design-level controls, ideally eliminating the threat rather than merely detecting it.
5. **Validate:** Verify mitigations through tests and review; feed results into the security requirements.
6. **Maintain:** Update when the design, deployment assumptions, or threat landscape change.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Example PLC Threat Model Data Flow and Trust Boundaries (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold">Example PLC Threat Model Data Flow and Trust Boundaries (svg_diagram)</text>
<rect x="20" y="50" width="250" height="450" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="145" y="72" text-anchor="middle" font-weight="bold">External / Untrusted</text>
<rect x="45" y="95" width="200" height="60" fill="#fff" stroke="#374151" />
<text x="145" y="120" text-anchor="middle">Engineering Workstation</text>
<text x="145" y="140" text-anchor="middle" font-size="11">Spoofing, tampering</text>
<rect x="45" y="185" width="200" height="60" fill="#fff" stroke="#374151" />
<text x="145" y="210" text-anchor="middle">SCADA / HMI Client</text>
<text x="145" y="230" text-anchor="middle" font-size="11">Unauthorized commands</text>
<rect x="45" y="275" width="200" height="60" fill="#fff" stroke="#374151" />
<text x="145" y="300" text-anchor="middle">Update / Firmware Source</text>
<text x="145" y="320" text-anchor="middle" font-size="11">Malicious or altered image</text>
<rect x="45" y="365" width="200" height="60" fill="#fff" stroke="#374151" />
<text x="145" y="390" text-anchor="middle">Physical Access</text>
<text x="145" y="410" text-anchor="middle" font-size="11">USB, debug port, cabinet</text>
<rect x="300" y="50" width="330" height="450" fill="#eff6ff" stroke="#1d4ed8" stroke-width="2" />
<text x="465" y="72" text-anchor="middle" font-weight="bold">Product Boundary (Controller)</text>
<rect x="325" y="95" width="280" height="55" fill="#fff" stroke="#374151" />
<text x="465" y="118" text-anchor="middle">Network Services</text>
<text x="465" y="136" text-anchor="middle" font-size="11">Authn, authz, TLS, rate limit</text>
<rect x="325" y="170" width="280" height="55" fill="#fff" stroke="#374151" />
<text x="465" y="193" text-anchor="middle">Update Manager</text>
<text x="465" y="211" text-anchor="middle" font-size="11">Signature check, rollback</text>
<rect x="325" y="245" width="280" height="55" fill="#fff" stroke="#374151" />
<text x="465" y="268" text-anchor="middle">Logic Engine and Runtime</text>
<text x="465" y="286" text-anchor="middle" font-size="11">Integrity protected, sandboxed</text>
<rect x="325" y="320" width="280" height="55" fill="#fff" stroke="#374151" />
<text x="465" y="343" text-anchor="middle">Secure Boot / Root of Trust</text>
<text x="465" y="361" text-anchor="middle" font-size="11">Verified chain, key storage</text>
<rect x="325" y="395" width="280" height="55" fill="#fff" stroke="#374151" />
<text x="465" y="418" text-anchor="middle">Logging and Audit</text>
<text x="465" y="436" text-anchor="middle" font-size="11">Tamper-evident events</text>
<rect x="660" y="50" width="220" height="450" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="770" y="72" text-anchor="middle" font-weight="bold">Process / Safety Side</text>
<rect x="680" y="120" width="180" height="70" fill="#fff" stroke="#374151" />
<text x="770" y="150" text-anchor="middle">I/O and Field Devices</text>
<text x="770" y="170" text-anchor="middle" font-size="11">Physical consequence</text>
<rect x="680" y="240" width="180" height="70" fill="#fff" stroke="#b91c1c" stroke-width="2" />
<text x="770" y="270" text-anchor="middle">Safety Function</text>
<text x="770" y="290" text-anchor="middle" font-size="11">Must not depend on security</text>
<line x1="245" y1="125" x2="325" y2="122" stroke="#111" stroke-width="2" />
<line x1="245" y1="215" x2="325" y2="122" stroke="#111" stroke-width="2" />
<line x1="245" y1="305" x2="325" y2="197" stroke="#111" stroke-width="2" />
<line x1="245" y1="395" x2="325" y2="347" stroke="#111" stroke-width="2" />
<line x1="605" y1="272" x2="680" y2="155" stroke="#111" stroke-width="2" />
<line x1="605" y1="272" x2="680" y2="275" stroke="#111" stroke-width="2" />
</svg>

#### Example STRIDE Table for a Controller Firmware Update Interface

| Threat | STRIDE Category | Example | Design Mitigation |
| --- | --- | --- | --- |
| Attacker uploads a malicious firmware image | Tampering / Elevation of privilege | Unsigned image accepted | Cryptographic signature verification against an on-device root of trust before installation |
| Attacker replays an older vulnerable firmware | Tampering | Downgrade to a version with known flaws | Anti-rollback version counters in protected storage |
| Update triggered by an unauthenticated client | Spoofing | Any network peer can initiate | Authenticated, authorized update sessions; physical mode switch for critical devices |
| Update interrupted causing brick or unsafe state | Denial of service | Power loss mid-update | Dual-bank (A/B) images, atomic swap, verified rollback |
| Update activity not recorded | Repudiation | No audit trail | Tamper-evident logging of update events |
| Signing key exposed | Information disclosure | Key in the build server or firmware | HSM-protected signing keys, separation of duties, key rotation plan |

### Secure Design Principles for Industrial Products

| Principle | Meaning | Industrial Product Example |
| --- | --- | --- |
| Secure by default | Safest configuration out of the box | Unused services disabled; no default or shared credentials; secure protocol modes enabled |
| Least privilege | Minimum rights for each component and role | Role-based access separating operator, engineer, and administrator functions; process isolation in firmware |
| Minimal attack surface | Remove what is not needed | Disable or omit unused ports, protocols, debug interfaces, and services |
| Defense in depth | Independent layers of protection | Secure boot plus signed updates plus authenticated engineering plus logging |
| Fail secure / fail safe | Predictable, safe behavior on failure | Watchdog reset to a known state; safe outputs on fault; no fail-open authentication |
| Complete mediation | Check authorization on every access | Every command to change logic or setpoints is authorized |
| Separation of duties and privilege | Prevent single-point abuse | Distinct roles for logic download vs. mode change vs. user administration |
| Secure communication | Protect data in transit | Authenticated and encrypted protocol options (for example, OPC UA security modes, TLS-based management) |
| Economy of mechanism | Keep design simple and verifiable | Small, auditable trusted computing base; avoid unnecessary features |
| Open design | Security does not depend on secrecy of the design | Standard cryptography, published algorithms, no "security through obscurity" |
| Crypto agility | Ability to replace algorithms and keys | Updatable cryptographic libraries and certificate stores for multi-decade lifetime |
| Safety-security coordination | Security must not degrade safety | Security features must not add unbounded latency or failure modes to protective functions |

**Key Points**

- Eliminating a vulnerability class by design (for example, memory-safe languages, removing a legacy service) is more effective than detecting and patching individual instances.
- Defaults matter most: the majority of deployed devices are never reconfigured after installation.

### Component-Level Technical Requirements

IEC 62443-4-2 groups technical requirements for embedded devices, network devices, host devices, and software applications under the foundational requirements (FR). The foundational requirement names below are standard; individual requirement identifiers and applicability by Security Level differ by component type and revision.

| Foundational Requirement | Product-Level Expectations (illustrative) |
| --- | --- |
| FR 1: Identification and authentication control | Unique user identification, strong authenticator management, multifactor support where applicable, no hard-coded credentials, secure credential storage |
| FR 2: Use control | Role-based authorization, least privilege, session lock and timeout, control of mobile code, audit of privileged actions |
| FR 3: System integrity | Secure boot, signed firmware and configuration, communication integrity, input validation, deterministic error handling |
| FR 4: Data confidentiality | Encryption of sensitive data in transit and at rest where required, protected key storage, secure erase on decommissioning |
| FR 5: Restricted data flow | Ability to segment, configurable interfaces and services, support for zones and conduits |
| FR 6: Timely response to events | Audit logging, tamper-evident logs, log export, alerting hooks, time synchronization |
| FR 7: Resource availability | Denial-of-service resilience, rate limiting, resource management, backup and restore, graceful degradation |

### Key Technical Controls in Detail

#### Hardware Root of Trust and Secure Boot

A secure boot chain ensures that only authorized code executes on the device. The root of trust (immutable boot ROM plus protected key storage in a secure element, TPM, or hardware security module) verifies each stage before handing over control.

```text
Secure boot chain (conceptual)

  [Immutable Boot ROM]  -- holds root public key hash (fused / write-protected)
|
        v  verify signature(BL1) with root key
  [First-stage Bootloader]
|
        v  verify signature(BL2) using key from BL1 manifest
  [Second-stage Bootloader]
|
        v  verify signature(Firmware image) + version >= anti-rollback counter
  [Application Firmware / RTOS]
|
        v  optional: measured boot -> attestation of state
  [Runtime: integrity monitoring, sandboxed control logic]
```

Design considerations:

- Root keys must be protected against extraction; fuse-based or secure-element storage is typical.
- Provide a key revocation and rotation strategy, since devices may live for decades. A single non-updatable root key is a long-term risk [Inference: the tolerance for this risk depends on the threat model and lifetime].
- Disable or authenticate JTAG, SWD, UART consoles, and factory test modes in production units.
- Use anti-rollback counters to prevent downgrade to vulnerable firmware.

#### Signed and Verified Updates

Update mechanisms are a prime attack target and a prerequisite for fixing vulnerabilities. Sound design includes:

- Signature verification with a key chain independent of transport security.
- Dual-bank or A/B partitions to allow atomic switch and rollback.
- Version and compatibility checks, including rollback protection.
- Authenticated, authorized initiation, with an optional physical confirmation (key-switch) for high-consequence products.
- Offline update support for air-gapped or restricted environments.
- Integrity verification before applying and a post-update self-test.

Illustrative signing and verification workflow using OpenSSL (a simplified educational example; production systems use HSM-protected keys and formal manifests):

```bash
# --- Build server (signing side; private key resides in an HSM in production) ---
# Generate an ECDSA P-256 key pair (example only)
openssl ecparam -name prime256v1 -genkey -noout -out fw_sign_priv.pem
openssl ec -in fw_sign_priv.pem -pubout -out fw_sign_pub.pem

# Compute digest and sign the firmware image
openssl dgst -sha256 -sign fw_sign_priv.pem -out firmware_v2.3.bin.sig firmware_v2.3.bin

# --- Device or verification side ---
# Verify signature with the trusted public key (embedded in the device root of trust)
openssl dgst -sha256 -verify fw_sign_pub.pem -signature firmware_v2.3.bin.sig firmware_v2.3.bin
```

**Output**

```text
Verified OK
```

A failed verification prints `Verification Failure`, and the device must refuse the image. On embedded devices this verification is performed by the bootloader or update manager using an embedded public key (or key hash), not by OpenSSL command-line tools.

#### Authentication and Credential Design

- **No default or hard-coded credentials.** Force credential creation or unique per-device credentials at first use. Device-unique credentials printed on labels or delivered via secure provisioning are better than a shared factory default.
- **Strong authentication options:** Certificate-based device authentication, support for integration with enterprise or OT identity providers, and MFA for privileged operations where interfaces allow.
- **Secure credential storage:** Store secrets in protected hardware where possible; hash passwords with a memory-hard or adaptive algorithm.
- **Lockout and rate limiting** to resist brute force without creating easy denial of service against operators.
- **Emergency access:** Provide a documented, auditable break-glass path that is physically controlled rather than a permanent backdoor.

#### Secure Communications

- Offer authenticated and encrypted protocol variants (for example, OPC UA with Sign and Encrypt modes, TLS for management interfaces, SSH instead of Telnet, HTTPS instead of HTTP) and make them the default.
- Validate certificates properly (chain, expiry, revocation strategy suited to disconnected environments).
- Where legacy protocols must be supported, provide an easy way to disable them and document compensating controls.
- Support certificate and key lifecycle management appropriate to constrained devices.

#### Memory Safety and Secure Coding

A large share of exploitable vulnerabilities in embedded products are memory-safety defects (buffer overflows, use-after-free). Industry and government guidance encourages reducing this class of defect:

- Prefer memory-safe languages (for example, Rust) for new components where toolchain and platform support allow, and adopt safer subsets and coding standards for C and C++ (for example, MISRA C, CERT C).
- Apply compiler hardening (stack protectors, position-independent executables, control-flow protections, fortified libraries) where supported by the target.
- Use hardware features such as MPUs/MMUs to isolate tasks and enforce least privilege at runtime.
- Validate all external input, including fieldbus frames and file formats, against strict specifications.

Example of hardened compile flags for a GCC-based embedded Linux component (availability depends on toolchain and target):

```bash
CFLAGS="-O2 -fstack-protector-strong -D_FORTIFY_SOURCE=2 -fPIE -Wformat -Wformat-security -Werror=format-security"
LDFLAGS="-pie -Wl,-z,relro -Wl,-z,now -Wl,-z,noexecstack"
```

#### Logging, Auditing, and Diagnostics

- Record security-relevant events (authentication, authorization failures, configuration and logic changes, firmware updates, mode changes, time changes).
- Protect logs against tampering; forward to external collectors using standard formats (syslog, structured events).
- Avoid leaking secrets or sensitive process data in logs and diagnostics.
- Provide hooks for OT-aware monitoring, such as exposing configuration and logic hash values for integrity comparison.

### Supply Chain Security and Transparency

Secure by Design extends to the components the manufacturer incorporates and the way the product is built and delivered.

| Practice | Description |
| --- | --- |
| Software Bill of Materials (SBOM) | Machine-readable inventory of components and dependencies (SPDX or CycloneDX formats) delivered to customers |
| Dependency and license governance | Track third-party and open-source components; monitor for vulnerabilities and end-of-support |
| Secure build pipeline | Hardened, reproducible builds; isolated build environments; protected signing keys; provenance records |
| Artifact integrity | Signed artifacts and published hashes; verification instructions for customers |
| Provenance and attestation | Frameworks such as SLSA and in-toto describe build provenance and supply-chain integrity levels |
| Vendor and component vetting | Security requirements for suppliers, chips, and libraries; evaluation of hardware counterfeit and tamper risk |
| Vulnerability Exploitability eXchange (VEX) | Statements clarifying whether a known vulnerability in a component actually affects the product |

Example minimal SBOM fragment in CycloneDX JSON (abbreviated for illustration):

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "version": 1,
  "metadata": {
    "component": {
      "type": "firmware",
      "name": "example-controller-fw",
      "version": "2.3.0"
    }
  },
  "components": [
    {
      "type": "library",
      "name": "mbedtls",
      "version": "3.6.0",
      "purl": "pkg:generic/mbedtls@3.6.0"
    },
    {
      "type": "library",
      "name": "freertos-kernel",
      "version": "10.6.2",
      "purl": "pkg:generic/freertos-kernel@10.6.2"
    }
  ]
}
```

Component names and versions above are illustrative placeholders.

### Verification and Validation

Security assurance requires evidence, not assertion. A layered verification program typically includes:

| Technique | Purpose | Notes |
| --- | --- | --- |
| Static Application Security Testing (SAST) | Find defects in source without executing | Integrate into CI; tune rules to reduce noise |
| Software Composition Analysis (SCA) | Identify vulnerable third-party components | Continuous monitoring after release |
| Fuzz testing | Find parsing and robustness flaws by feeding malformed inputs | High value for industrial protocol stacks; use protocol-aware fuzzers |
| Dynamic analysis / sanitizers | Detect memory errors and undefined behavior at runtime | May be limited on constrained targets; use on simulation or test builds |
| Vulnerability scanning | Identify known weaknesses in the deployed configuration | Use safe, OT-aware scanning against test units, not production |
| Penetration testing | Adversarial evaluation by internal or independent testers | Include hardware and physical attack surfaces |
| Robustness / communication testing | Test resilience to malformed and flooding traffic | Certification programs (for example, ISASecure's Embedded Device Security Assurance, EDSA, and Communication Robustness Testing) provide standardized evaluation |
| Design and code review | Human review of security-critical logic | Focus on authentication, update, and parsing code |
| Hardware security testing | Probe debug interfaces, side channels, fault injection | Relevant where physical access is in the threat model |

Third-party certification schemes (for example, ISASecure or IECEE-based IEC 62443 certification programs) provide independent attestation that a product or development process conforms to IEC 62443-4-1 or -4-2 requirements. Coverage and program details vary by certification body.

### Vulnerability Management and Coordinated Disclosure

A Product Security Incident Response Team (PSIRT) function is a hallmark of a mature program:

1. **Intake:** Publish a security contact and a vulnerability disclosure policy (for example, security.txt, a web form, PGP key). Commit to not pursuing legal action against good-faith researchers.
2. **Triage:** Validate reports, assess severity (CVSS is common; consider OT-specific consequences, and use environmental and safety context), and track in a defensible process.
3. **Remediation:** Develop fixes or mitigations, considering products in the field that cannot be updated quickly.
4. **Coordination:** Work with reporters, national CERTs, and CISA (for example, through ICS advisories) on coordinated disclosure timelines.
5. **Advisory publication:** Issue advisories with affected versions, CVE identifiers, CWE classification, mitigations, and update instructions. Publish accurate CVE records including root-cause CWE information.
6. **Root-cause analysis:** Feed lessons into design, coding standards, and testing so that vulnerability classes are eliminated, not just individual instances.
7. **Metrics and transparency:** Track time to remediate, recurrence of vulnerability classes, and customer adoption of fixes.

**Key Points**

- Treating vulnerabilities as opportunities to improve the process, rather than as reputational threats to be minimized, is a core Secure by Design attitude.
- OT-specific severity considerations (safety impact, exposure assumptions, compensating controls) should accompany the base CVSS score to help operators prioritize.

### Long-Term Support, Lifecycle, and End of Life

Because industrial products are deployed for decades, lifecycle commitments are part of security:

- **Published support policy:** State how long security updates will be provided and define notice periods before end of support.
- **Backward-compatible security updates** where feasible, so that customers can patch without a full re-validation of process behavior; provide guidance on qualification testing.
- **Crypto and key lifecycle planning:** Support algorithm and key rotation, and consider post-quantum cryptography migration for very long-lived products [Inference: timelines for quantum-relevant threats are uncertain, but long device lifetimes motivate early planning].
- **Secure decommissioning:** Provide procedures and features to wipe credentials, keys, and sensitive configuration when a device is retired or repurposed.
- **End-of-life communication:** Clear notices, migration paths, and mitigation advice for unsupported products still in service.

### Secure Deployment Enablement

The manufacturer's responsibility includes making the product easy to deploy securely:

- **Hardening guides** with explicit secure configuration baselines, port and service lists, and recommended zone-and-conduit placement.
- **Security features included at no additional cost,** such as logging, MFA support, SSO integration, and secure protocols. Charging extra for baseline security discourages adoption.
- **Documentation of deployment assumptions:** Intended network environment, physical protections, and dependencies, so that asset owners understand the security context (a requirement of IEC 62443-4-1 documentation practices).
- **Integration support:** Standard interfaces for identity systems, syslog/SIEM, configuration management, and asset inventory.
- **Configuration integrity features:** Ability to export and compare configuration and logic hashes.

Illustrative secure-default configuration excerpt (conceptual):

```yaml
# Device factory default profile (secure by default)
network:
  management_interface:
    protocols_enabled: [https, ssh]        # telnet and http disabled
    tls_min_version: "1.2"
    remote_management: disabled            # must be explicitly enabled
  industrial_protocols:
    opcua: { security_mode: SignAndEncrypt, anonymous: false }
    legacy_modbus_tcp: disabled            # opt-in with warning
authentication:
  default_accounts: none                   # force account creation at commissioning
  password_policy: { min_length: 14, lockout_threshold: 5 }
  mfa_supported: true
updates:
  require_signed_images: true
  anti_rollback: true
logging:
  security_events: enabled
  forward_syslog: configurable
debug:
  jtag_swd: locked
  serial_console: disabled
```

### Organizational and Governance Aspects

| Element | Description |
| --- | --- |
| Executive accountability | Named senior owner for product security; security outcomes included in performance objectives |
| Dedicated product security team | Specialists supporting design reviews, threat modeling, testing, and PSIRT |
| Security champions | Embedded developers who advocate practices within each product team |
| Training and competence | Role-based secure development training and periodic refreshers |
| Secure development metrics | Coverage of threat models, static analysis findings closed, fuzzing coverage, time to patch, memory-safety adoption |
| Process assurance | Internal audits and third-party assessment against IEC 62443-4-1 |
| Cross-functional coordination | Product security, functional safety, quality, and regulatory teams working together |
| Incentives | Schedule and feature pressure balanced by security gates that can block release |

### Safety and Security Coordination

For products with safety functions, the security and functional safety lifecycles must be reconciled:

- Assess the effect of every security mechanism on timing, determinism, and availability, especially in protective functions.
- Avoid introducing security dependencies (remote authentication, certificate validation over the network) into the protective action path.
- Treat security-induced spurious trips and security-induced failure to trip as distinct hazard scenarios.
- Coordinate changes through the manufacturer's change control so that security patches do not invalidate safety certification without reassessment.
- Reference IEC 61508 and IEC 61511 for functional safety, and ISA-TR84.00.09 for the intersection of cybersecurity and the safety lifecycle.

### Regulatory and Standards Landscape

| Source | Relevance |
| --- | --- |
| ISA/IEC 62443-4-1 | Secure product development lifecycle requirements for IACS product suppliers |
| ISA/IEC 62443-4-2 | Technical security requirements for IACS components |
| ISA/IEC 62443-3-3 | System-level requirements the product must help asset owners satisfy |
| NIST SP 800-218 (SSDF) | Secure software development practices; basis for U.S. federal software supplier attestation |
| CISA Secure by Design guidance and Secure by Demand guidance | Principles for manufacturers and procurement questions for customers |
| EU Cyber Resilience Act (CRA) | Cybersecurity requirements for products with digital elements sold in the EU, including vulnerability handling and support duties; obligations phase in over time |
| NIS2 and sector regulations | Obligations on operators that influence supplier requirements |
| ETSI EN 303 645 / IEC 62443 certification schemes | Baseline and certification frameworks (consumer IoT and IACS respectively) |
| SLSA, in-toto, SPDX, CycloneDX, VEX | Supply chain integrity and transparency specifications |
| MITRE ATT&CK for ICS, CWE, CAPEC | Threat and weakness taxonomies supporting threat modeling and root-cause analysis |

Effective dates, scope, and specific obligations differ by jurisdiction and change with regulatory updates; consult current official texts for compliance planning.

### Common Pitfalls and Anti-Patterns

| Anti-Pattern | Risk | Corrective Practice |
| --- | --- | --- |
| Default or shared credentials | Trivial mass compromise | Unique per-device credentials or forced creation at first use |
| Security as a bolt-on before release | Structural flaws that cannot be fixed cheaply | Threat modeling and security requirements at concept stage |
| Unsigned or weakly verified updates | Malicious firmware installation | Signed images, secure boot, anti-rollback |
| Charging extra for baseline security features | Low adoption; insecure deployments | Include logging, MFA, secure protocols by default |
| Hidden backdoors or undocumented service accounts | Exploitable by anyone who discovers them | No undocumented access; auditable break-glass with physical control |
| Reliance on obscurity | Fails once reverse engineered | Open, standard cryptography and design |
| Ignoring memory safety | Recurring exploitable defects | Memory-safe languages or hardening; fuzzing; static analysis |
| No SBOM or dependency tracking | Unknown exposure when third-party flaws emerge | Maintain SBOM and continuous component monitoring |
| No PSIRT or disclosure policy | Researchers cannot report; vulnerabilities remain hidden | Publish policy, staff intake, commit to coordinated disclosure |
| Long-lived single root key with no rotation path | Irreversible compromise | Key hierarchy, revocation, and rotation strategy |
| Security features that break real-time or safety behavior | Operators disable them or safety degrades | Validate timing impact; keep protective paths independent |
| Patching unsupported without guidance | Customers avoid updates | Provide qualification guidance, compatibility statements, offline updates |
| Vendor remote access left always-on | Persistent, unmonitored attack path | Support on-demand, authenticated, logged, customer-controlled access |

### Implementation Checklist

1. Establish executive ownership and a documented SDL aligned with IEC 62443-4-1 and NIST SSDF; assign a product security lead.
2. Define security requirements from threat models, intended deployment context, and target Security Levels for components (IEC 62443-4-2).
3. Perform threat modeling early and on every significant design change; record mitigations as traceable requirements.
4. Design a hardware root of trust, secure boot chain, and signed, rollback-protected update mechanism with a key management and rotation plan.
5. Eliminate default credentials; implement role-based access, strong authentication options, and secure credential storage.
6. Make secure communications and secure configurations the defaults; disable unused services, protocols, and debug interfaces in production units.
7. Adopt secure coding standards, memory-safe languages where feasible, compiler hardening, and runtime isolation.
8. Integrate SAST, SCA, fuzzing, and code review into the build pipeline; conduct independent penetration and robustness testing before release.
9. Secure the build and release pipeline: protected signing keys, reproducible builds where possible, provenance records, signed artifacts.
10. Produce and maintain SBOMs (and VEX statements) for each release; monitor components for new vulnerabilities.
11. Stand up a PSIRT with a public disclosure policy, coordinated disclosure, CVE and CWE-quality advisories, and root-cause feedback loops.
12. Publish hardening guides, deployment assumptions, and security features at no extra charge; support integration with logging, identity, and asset management.
13. Coordinate security with functional safety; verify that security mechanisms do not introduce unacceptable latency or failure modes in protective functions.
14. Publish a support and end-of-life policy; plan cryptographic agility and secure decommissioning.
15. Measure and report security outcomes, seek third-party assessment or certification, and iterate based on field findings.

### Conclusion

Secure by Design product development moves responsibility for baseline security from asset owners to manufacturers, who can eliminate vulnerability classes and insecure defaults at the source. For industrial products with decades-long lifetimes, safety implications, and constrained update options, this means integrating threat modeling, hardware roots of trust, signed and rollback-protected updates, secure defaults, memory-safe and hardened code, verified supply chains, and rigorous verification into a governed lifecycle such as IEC 62443-4-1, supported by transparent vulnerability handling, SBOMs, and honest lifecycle commitments. Combined with Zero Trust architectures and engineering-based protections on the operator side, products built this way give asset owners a trustworthy foundation, so that defense in depth starts from components that are secure in their default state rather than components that must be defended around.

**Related Topics**

- ISA/IEC 62443-4-1 Secure Product Development Lifecycle in depth
- ISA/IEC 62443-4-2 component technical requirements and Security Level mapping
- Threat modeling methods for embedded and ICS products (STRIDE, attack trees, MITRE ATT&CK for ICS)
- Hardware roots of trust, secure boot, and firmware update architectures
- SBOM, VEX, SLSA, and software supply chain integrity for OT
- Product Security Incident Response Team (PSIRT) operations and coordinated vulnerability disclosure
- Fuzzing and robustness testing of industrial protocol stacks
- Memory-safe languages and secure coding standards for embedded systems
- EU Cyber Resilience Act and product regulation impacts on industrial manufacturers
- Procurement security requirements and Secure by Demand for asset owners