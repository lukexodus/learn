## Hardware Security Modules and Trusted Execution


### Overview

A robot is a networked computer with actuators. Compromised software can move a manipulator, disable a safety function, steal proprietary models, or impersonate a fleet member. Software-only defenses fail whenever the operating system, a library, or a container is compromised, and robots are often deployed in places where attackers have physical access. Hardware-rooted security moves the most sensitive assets (keys, identity, boot integrity, policy enforcement) into components that stay trustworthy even when the main software stack is not.

This topic covers threat models, roots and chains of trust, hardware security modules (HSMs), trusted platform modules (TPMs), secure elements, trusted execution environments (TEEs), confidential computing, remote attestation, key provisioning, physical attack resistance, and integration into real-time robotic systems.

### Threat Model

A security architecture is only meaningful relative to an explicit threat model.

| Attacker class | Capabilities | Typical robotic scenario |
| --- | --- | --- |
| Remote software | Exploits network services, malicious packages, compromised cloud | Attacker pivots from a fleet dashboard into robot controllers |
| Local software | Code execution in a container or unprivileged process | Malicious third-party plugin or ROS 2 node |
| Privileged software | Root or kernel compromise | Attacker who has a kernel exploit and wants keys |
| Physical, non-invasive | Debug ports, bus sniffing, side channels, fault injection | Stolen robot, field-service tampering |
| Physical, invasive | Decapsulation, probing, FIB editing | High-value targets, extraction of fleet-wide secrets |
| Supply chain | Modified firmware or hardware before delivery | Counterfeit modules, malicious updates |
| Insider | Has legitimate signing or provisioning access | Rogue engineer signs a malicious release |

**Trusted Computing Base (TCB).** The set of hardware, firmware, and software that must be correct for a security property to hold. The security goal is to make the TCB small, isolated, and verifiable. Everything outside it is assumed potentially hostile.

**Core security properties**

- **Confidentiality:** secrets such as private keys and proprietary models are not disclosed.
- **Integrity:** code and data are not modified without detection.
- **Authenticity:** a device or software image proves its origin.
- **Freshness:** evidence and commands cannot be replayed from an earlier time.
- **Availability:** security mechanisms do not themselves create unsafe denial of service. This matters for robots because a failed verification must lead to a defined safe state.

### Hardware Security Building Blocks

| Component | Location | Primary role | Typical interface |
| --- | --- | --- | --- |
| Hardware Security Module (HSM) | Network appliance, PCIe card, USB token, cloud service | Central key generation, storage, signing, and policy enforcement | PKCS#11, KMIP, vendor APIs |
| Trusted Platform Module (TPM 2.0) | Discrete chip, firmware TPM, or integrated | Platform measurements, sealed storage, attestation keys | TPM2 command interface over SPI/I2C/LPC |
| Secure Element (SE) | Discrete chip near the main processor or on a peripheral | Tamper-resistant key storage, device identity, authentication | I2C/SPI, APDU or vendor commands |
| Embedded hardware security subsystem | On the SoC | Key ladder, crypto engines, OTP fuses, secure boot | Memory-mapped, often only reachable by secure firmware |
| TEE (TrustZone and similar) | On-CPU isolation | Run sensitive code beside a rich OS | SMC or secure-gateway calls |
| Confidential VM / enclave | On-CPU with memory encryption | Protect workloads from the hypervisor and cloud operator | Platform-specific attestation |
| Physically Unclonable Function (PUF) | SoC or security chip | Derive device-unique secrets from manufacturing variation | Internal key derivation |
| eFuse / OTP memory | SoC | Store root key hashes, lifecycle state, debug-lock bits, anti-rollback counters | Controlled by boot ROM |

Robotic platforms usually combine several of these. A common pattern is an SoC with secure boot and a TEE, a discrete TPM or secure element for identity, and a fleet-side HSM that signs firmware and issues certificates.

### Roots of Trust and Chain of Trust

A **root of trust (RoT)** is a component whose correct behavior is assumed rather than verified, typically immutable boot ROM plus a key or key hash burned into one-time-programmable fuses. A **chain of trust** extends trust stage by stage: each stage verifies or measures the next before handing over control.

#### Secure Boot vs. Measured Boot

| Aspect | Secure boot (verified boot) | Measured boot |
| --- | --- | --- |
| Action | Verify a signature and refuse to run untrusted code | Record a hash of each stage, without blocking |
| Enforcement | Local, at boot time | Deferred, decided by a verifier (local policy or remote) |
| Evidence | None retained | Measurement log plus register values (for example TPM PCRs) |
| Failure response | Halt, fall back to a recovery image | Report a mismatch, deny secrets, deny network admission |
| Strength | Prevents booting unauthorized code | Proves to others what booted |

The two are complementary. Secure boot stops known-bad code from starting. Measured boot lets the device prove what actually started.

```mermaid
flowchart TD
    ROM["Boot ROM - immutable, holds trust anchor"] -->|"verify signature against OTP root key hash, then measure"| BL2["Second Stage Bootloader"]
    BL2 -->|"verify and measure"| MON["Secure Monitor and TEE OS"]
    BL2 -->|"verify and measure"| UB["Normal World Bootloader"]
    UB -->|"verify and measure"| KRN["Kernel and initramfs"]
    KRN -->|"dm-verity root hash check"| RFS["Root Filesystem"]
    RFS -->|"integrity policy"| APP["Robot Application Stack"]
    ROM -.->|"extend"| MR[("Measurement Register or TPM PCR")]
    BL2 -.->|"extend"| MR
    UB -.->|"extend"| MR
    KRN -.->|"extend"| MR
    ROM -->|"signature invalid"| REC["Halt or Recovery Image"]
    BL2 -->|"signature invalid"| REC
```

**PCR extend operation.** A TPM measurement register cannot be written directly. It can only be extended, which makes the final value depend on every measurement and their order:

$$PCR_{new} = H\left(PCR_{old} \,\|\, H(\text{data})\right)$$

Here $H$ is the bank's hash function (commonly SHA-256) and $\|$ is concatenation. A verifier replays the event log and compares the result with the reported register. The property relies on collision and second-preimage resistance of $H$, so an attacker cannot craft a different sequence that produces the same final value.

**Anti-rollback.** An attacker may install an older, validly signed firmware with a known vulnerability. Defenses include monotonic counters in fuses or TPM NV storage, secure version numbers in image headers, and rejecting images whose version is below the counter. Fuse-based counters are finite, so the design must budget a limited number of increments over the product lifetime.

**Signature algorithm considerations**

- RSA-3072 or ECDSA P-256/P-384 are typical today.
- Hash-based signatures (LMS/XMSS, standardized in NIST SP 800-208) suit firmware signing because they are conservative against quantum attacks, but they are stateful, so signing infrastructure must guarantee one-time key use.
- NIST's 2024 post-quantum standards (ML-DSA, SLH-DSA, ML-KEM) are relevant for long-lived robots. Boot ROM cannot be updated after fabrication, so **crypto agility** (the ability to change algorithms or keys) must be designed in early. [Inference] Products with 10 to 20 year field lives should plan for at least one algorithm transition.

### Hardware Security Modules

An HSM is a tamper-resistant device that generates, stores, and uses cryptographic keys, exposing operations (sign, decrypt, wrap) but never the private key in clear form.

#### Form Factors

| Form factor | Characteristics | Robotics use |
| --- | --- | --- |
| Network-attached appliance | High throughput, clustering, strong audit | Fleet PKI, firmware signing service |
| PCIe card | Low latency to the host | Edge servers that terminate many robot sessions |
| USB/smartcard token | Low cost, portable, limited throughput | Developer release signing, small fleets |
| Cloud-managed HSM | Provider-operated | Cloud backend of a fleet platform |
| On-device module | See secure elements and TPM | Per-robot identity and keys |

#### Key Hierarchy

HSMs typically implement hierarchical key management to limit exposure:

```plaintext
Root CA key (offline HSM, key ceremony, quorum access)
 └── Intermediate CA keys (online HSM)
      ├── Device certificate issuance
      ├── Firmware signing key(s)
      └── Service/TLS keys
           └── Data encryption keys (DEKs), wrapped by key encryption keys (KEKs)
```

**Envelope encryption.** Bulk data is encrypted with a DEK, and the DEK is wrapped by a KEK held in the HSM:

$$W = \text{Wrap}_{KEK}(DEK), \qquad C = \text{AEAD}_{DEK}(P)$$

Rotating the KEK only requires rewrapping DEKs, not re-encrypting the data.

**Key derivation.** Many designs derive per-purpose keys from a parent secret so that one key is never used for two purposes:

$$K_{purpose} = \text{HKDF}(K_{parent},\ \text{salt},\ \text{info}=\text{"purpose label"})$$

#### Interfaces and Standards

- **PKCS#11 (Cryptoki):** the dominant C API for token access (sessions, objects, mechanisms). Keys are referenced by handle or by a `pkcs11:` URI.
- **KMIP:** a protocol for key lifecycle management across key servers.
- **FIPS 140-3** (based on ISO/IEC 19790) defines four security levels. Level 1 covers basic requirements, Level 2 adds tamper evidence, Level 3 adds tamper resistance with response (zeroization) and identity-based authentication, and Level 4 adds protection against environmental attacks.
- **Common Criteria** evaluates against protection profiles, reported as EAL levels.

#### Operational Controls

- **Key ceremony:** scripted, witnessed generation of root keys, with split knowledge (m-of-n smartcards or Shamir secret sharing).
- **Dual control and separation of duties:** no single operator can sign a release alone.
- **Audit logging:** every key operation is logged to tamper-evident storage.
- **Backup and recovery:** keys are exported only in wrapped form to another HSM, with a documented procedure.
- **Rate and policy limits:** restrict which payloads an automated signing service will sign (for example, only artifacts produced by a verified CI pipeline).

**Robotics relevance.** The HSM anchors the fleet trust hierarchy. It signs firmware and OTA manifests, issues per-robot certificates, and protects cloud service keys. An HSM is rarely on the robot's real-time path. Its latency (network round trips, typically milliseconds [Unverified: device and deployment dependent]) fits provisioning and update workflows, not control loops.

### Trusted Platform Module

A TPM is a small security chip (specified by the Trusted Computing Group, ISO/IEC 11889) that provides measured boot support, key storage, and attestation.

**Implementation types:** discrete (tamper-resistant chip on SPI or I2C), firmware TPM (implemented in a TEE or security processor), and integrated TPM (in the SoC's security subsystem). Discrete TPMs offer the strongest physical resistance. Firmware TPMs offer convenience but inherit the TEE's security properties.

**Key concepts**

| Concept | Meaning |
| --- | --- |
| PCRs | Registers updated only by extend, holding boot measurements |
| Hierarchies | Platform, storage (owner), endorsement, and null hierarchies, each with its own authorization and primary seed |
| Endorsement Key (EK) | Unique key tied to TPM identity, certified by the manufacturer |
| Attestation Key (AK) | Restricted signing key used to sign quotes, never the EK directly (for privacy) |
| Sealing | Encrypt data under a policy, so it can only be unsealed when PCRs have expected values |
| NV indices | Non-volatile storage, including monotonic counters and policy-protected data |
| Policy sessions | Composable authorization (PCR values, time, counters, password, signature by an authorized party) |
| Quote | Signed statement of selected PCR values plus a verifier-supplied nonce |

**Sealing for robotics.** A disk encryption key or a credential for the fleet backend can be sealed so that it is released only if the robot booted the expected firmware. If an attacker replaces the kernel, the PCR values change and unsealing fails.

**Performance.** TPM asymmetric operations are slow because the chips are low-power devices, commonly tens to hundreds of milliseconds for ECC signing [Unverified: varies widely by device]. The TPM is therefore used to establish identity and to protect root secrets, not for per-message cryptography in a control loop. The recommended pattern is **root once, use symmetric in the loop**: authenticate with the TPM-resident key during session establishment, then derive ephemeral session keys and use hardware-accelerated AEAD (for example AES-GCM) for real-time traffic.

**Limits.** A TPM only reports measurements it was given. If early boot code is not measured or an attacker modifies code after measurement (a time-of-check to time-of-use gap), the evidence can be misleading. Measured boot also does not detect runtime compromise after boot unless it is extended with runtime integrity monitoring (for example Linux IMA).

### Secure Elements and Embedded Security Subsystems

**Secure element (SE).** A small tamper-resistant chip (often Common Criteria EAL5+ certified [Unverified: varies by product]) that stores keys and performs signing, key agreement, and authentication. SEs are used for device identity, licensing, and authenticating accessories. A robot may authenticate removable modules (battery packs, end effectors, sensor heads) with challenge-response against an SE in each module. This prevents counterfeit or tampered parts from being accepted.

**On-SoC security subsystems.** Modern SoCs often include a dedicated security processor or key-management block with:

- OTP fuses for the root key hash, lifecycle state, and debug lock.
- A **hardware unique key (HUK)** that is never readable by software and is used through a key ladder to derive per-purpose keys.
- Hardware crypto accelerators (AES, SHA, public-key engines) and a true random number generator (TRNG).
- Access controls so keys can be used but not exported.
- An open-source example of this style is the OpenTitan silicon root-of-trust project. [Unverified] Product integration status varies.

**Lifecycle states.** Security silicon typically moves through states such as development, provisioned or production, and return-for-analysis. Production devices lock debug interfaces. Incorrect lifecycle configuration at the factory (debug left enabled) is a common real-world failure.

**PUF-based keys.** A PUF derives a device-unique value from manufacturing variation, avoiding permanent key storage. The raw response is noisy, so a helper-data scheme with error correction is required to reproduce the same key reliably. Aging, temperature, and voltage affect reliability.

### Trusted Execution Environments

A TEE provides an isolated execution context whose confidentiality and integrity are enforced by hardware, separate from the rich operating system.

#### Arm TrustZone for Application Processors (A-profile)

TrustZone splits the processor and system into a **secure world** and a **normal (non-secure) world**. A non-secure (NS) bit travels with bus transactions, and peripherals and memory controllers filter access based on it.

| Element | Role |
| --- | --- |
| Exception levels | EL0 to EL2 exist in each world, EL3 holds the secure monitor |
| Secure monitor (EL3) | Switches worlds, entered via the Secure Monitor Call (SMC) instruction. Trusted Firmware-A is a common reference implementation |
| TZASC | Partitions DRAM into secure and non-secure regions |
| TZPC and peripheral firewalls | Assign peripherals to the secure or normal world |
| Secure interrupts | Route specific interrupts to the secure world |
| TEE OS | Secure-world kernel (for example OP-TEE) hosting Trusted Applications (TAs) |
| GlobalPlatform TEE APIs | Standard client (TEE Client API) and internal (TEE Internal Core API) interfaces |

Typical boot stage naming in Trusted Firmware-A is BL1 (ROM), BL2 (loader), BL31 (EL3 runtime monitor), BL32 (secure payload such as OP-TEE), and BL33 (normal world bootloader such as U-Boot).

#### Arm TrustZone for Microcontrollers (M-profile)

Armv8-M cores (for example Cortex-M23, M33, M55, M85) implement security states without a separate monitor. The Security Attribution Unit (SAU) and Implementation Defined Attribution Unit (IDAU) mark address ranges as secure, non-secure callable, or non-secure. Non-secure code enters secure functions through **non-secure callable (NSC)** regions that begin with a `SG` (secure gateway) instruction, which narrows the attack surface to explicit entry points. Trusted Firmware-M is a reference secure-world implementation providing services such as secure storage, crypto, and attestation. Switching is fast and deterministic compared with A-profile world switches, which suits motor controllers and sensor nodes.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 450" width="740" height="450" font-family="sans-serif" font-size="11">
<rect width="100%" height="100%" fill="#ffffff" />
<text x="370" y="22" text-anchor="middle" font-size="13" font-weight="bold" fill="#000000">Trust Domains on a Robot Compute Platform (svg_diagram)</text>
<rect x="20" y="40" width="520" height="390" rx="8" fill="#f7f7f7" stroke="#333333" />
<text x="280" y="60" text-anchor="middle" font-weight="bold" fill="#000000">Application SoC</text>
<rect x="40" y="75" width="230" height="200" rx="6" fill="#eef3fb" stroke="#333333" />
<text x="155" y="95" text-anchor="middle" font-weight="bold" fill="#000000">Normal World</text>
<rect x="55" y="108" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="155" y="131" text-anchor="middle" fill="#000000">Linux + ROS 2 nodes</text>
<rect x="55" y="156" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="155" y="179" text-anchor="middle" fill="#000000">Perception / planning / drivers</text>
<rect x="55" y="204" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="155" y="227" text-anchor="middle" fill="#000000">Network stack + OTA client</text>
<text x="155" y="262" text-anchor="middle" fill="#555555">assumed attackable</text>
<rect x="290" y="75" width="230" height="200" rx="6" fill="#e9f6ea" stroke="#333333" />
<text x="405" y="95" text-anchor="middle" font-weight="bold" fill="#000000">Secure World (TEE)</text>
<rect x="305" y="108" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="405" y="131" text-anchor="middle" fill="#000000">TEE OS (for example OP-TEE)</text>
<rect x="305" y="156" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="405" y="179" text-anchor="middle" fill="#000000">Trusted Apps: keys, attest, storage</text>
<rect x="305" y="204" width="200" height="38" rx="4" fill="#ffffff" stroke="#333333" />
<text x="405" y="227" text-anchor="middle" fill="#000000">Secure drivers: RNG, fuses, crypto</text>
<text x="405" y="262" text-anchor="middle" fill="#555555">small, audited TCB</text>
<line x1="270" y1="175" x2="288" y2="175" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<text x="279" y="168" text-anchor="middle" fill="#000000" font-size="9">SMC</text>
<rect x="40" y="285" width="480" height="34" rx="4" fill="#fff8d6" stroke="#333333" />
<text x="280" y="307" text-anchor="middle" fill="#000000">Secure Monitor (EL3) - world switch gateway</text>
<rect x="40" y="330" width="480" height="84" rx="4" fill="#fdf1e3" stroke="#333333" />
<text x="280" y="352" text-anchor="middle" font-weight="bold" fill="#000000">Hardware Root of Trust</text>
<text x="280" y="372" text-anchor="middle" fill="#000000">Boot ROM | OTP fuses (root key hash, counters)</text>
<text x="280" y="390" text-anchor="middle" fill="#000000">Hardware unique key | crypto engines | TRNG | debug lock</text>
<rect x="580" y="75" width="140" height="80" rx="6" fill="#fdf1e3" stroke="#333333" />
<text x="650" y="105" text-anchor="middle" fill="#000000">Discrete TPM or</text>
<text x="650" y="122" text-anchor="middle" fill="#000000">Secure Element</text>
<text x="650" y="142" text-anchor="middle" fill="#555555">SPI / I2C</text>
<line x1="540" y1="115" x2="578" y2="115" stroke="#333333" stroke-width="1.5" marker-end="url(#a2)" />
<rect x="580" y="230" width="140" height="90" rx="6" fill="#fdf1e3" stroke="#333333" />
<text x="650" y="262" text-anchor="middle" fill="#000000">Fleet HSM + PKI</text>
<text x="650" y="280" text-anchor="middle" fill="#000000">(off-device)</text>
<text x="650" y="302" text-anchor="middle" fill="#555555">signing, certificates</text>
<line x1="540" y1="275" x2="578" y2="275" stroke="#333333" stroke-width="1.5" stroke-dasharray="5,3" marker-end="url(#a2)" />
<text x="560" y="262" text-anchor="middle" fill="#555555" font-size="9">TLS</text>
</svg>

#### Confidential Computing Architectures

These technologies protect workloads from the platform owner or hypervisor, mainly for edge servers, cloud backends, and high-end robot compute.

| Technology | Isolation unit | Memory protection | Notes |
| --- | --- | --- | --- |
| Intel SGX | Enclave (process-level) | Encrypted enclave page cache, integrity checked | Small TCB, but known side-channel attack history. [Unverified] Availability differs between client and server processor generations |
| Intel TDX | Trust Domain (whole VM) | Memory encryption and integrity, isolated via a TDX module | Lift-and-shift of VMs |
| AMD SEV / SEV-ES / SEV-SNP | Encrypted VM | Memory encryption; ES protects register state; SNP adds integrity against hypervisor remapping | SNP is the strongest of the family |
| Arm CCA | Realm (VM) | Realm Management Extension with granule protection tables, managed by a Realm Management Monitor | Armv9-A. [Unverified] Silicon availability is still maturing |
| RISC-V PMP and enclave frameworks | Enclave or confidential VM | Physical Memory Protection, optional memory encryption | Research and emerging standards (for example Keystone, confidential VM extensions). [Unverified] Standardization status evolves |

**Shared limitations.** None of these technologies fully defends against all side channels, physical attacks on DRAM (except when memory encryption and integrity are present), or vulnerabilities inside the trusted code itself. The enclave or TEE OS is a TCB, and bugs in trusted applications are a major real-world risk.

### Remote Attestation

Attestation lets a device convince a remote party of its identity and software state.

#### Roles (IETF RATS Architecture, RFC 9334)

- **Attester:** the robot, producing *evidence*.
- **Verifier:** evaluates evidence against reference values and policy, producing an *attestation result*.
- **Relying Party:** uses the result to make a decision (grant network access, release secrets, accept telemetry).
- **Endorser and Reference Value Provider:** supply certificates and expected measurements.

```mermaid
sequenceDiagram
    participant V as Verifier
    participant A as Attester - Robot
    participant R as Root of Trust - TPM or TEE
    participant P as Relying Party - Fleet Service
    V->>A: Challenge with fresh nonce
    A->>R: Request signed evidence over selected registers and nonce
    R-->>A: Quote signed by attestation key
    A->>V: Evidence - quote, event log, certificate chain
    V->>V: Validate certificate chain to manufacturer or fleet CA
    V->>V: Check signature and nonce freshness
    V->>V: Replay event log and compare to reference values
    V-->>P: Attestation result - trusted or untrusted
    P-->>A: Release credential or grant access if trusted
```

**Freshness.** The nonce binds the evidence to a specific request. Without it, an attacker could replay a valid quote captured earlier from a healthy robot. Timestamps or epoch counters serve the same purpose when a live challenge is not possible.

**Evidence binding.** The quote is worth something only if the signing key is protected by hardware and its certificate chain is verifiable. Two further properties are often required:

- **Key binding:** the attested measurements should also vouch for a TLS or session key, so a verified device and the connection it opens are provably the same entity.
- **Privacy:** a device-unique, permanent identifier can be used to track robots. Mechanisms such as a restricted attestation key certified through an enrollment process limit correlation.

#### DICE (Device Identifier Composition Engine)

DICE is a TCG architecture for low-cost devices without a full TPM. A **Unique Device Secret (UDS)** in hardware is available only to the first boot layer. Each layer derives a **Compound Device Identifier (CDI)** for the next layer:

$$CDI_{n+1} = \text{KDF}\left(CDI_{n},\ H(\text{code}_{n+1})\right)$$

Because the CDI depends on the measurement of each layer, modified code derives different keys and cannot reproduce the identity or sealed secrets of the original. DICE is well suited to microcontroller-class robot peripherals. Each layer's identity key is derived from its CDI, and certificates chain from the device identity to the running firmware.

#### Entity Attestation Tokens

Entity Attestation Tokens (EAT) provide a standard CBOR/JWT-based claim format for attestation evidence and results. [Unverified] Toolchain support varies by vendor.

### Secure Storage and Key Provisioning

#### Device Identity

Industrial deployments follow IEEE 802.1AR **Secure Device Identity**: a factory-installed **IDevID** certificate, plus operational **LDevID** certificates issued by the owner's PKI after onboarding. The private key should be generated inside the secure element, TPM, or TEE and never exported. The device produces a certificate signing request, and the CA signs it.

**Provisioning flow**

1. **Secure manufacturing environment:** fuse programming, key injection or on-device key generation, lifecycle lock, debug disable.
2. **CSR-based enrollment:** the device generates the key pair internally and submits a CSR, so the private key never appears in the factory's systems.
3. **Onboarding:** first connection is authenticated with the IDevID, then the fleet service issues an LDevID (for example over EST or a vendor protocol).
4. **Rotation and revocation:** define certificate lifetimes, renewal, and a revocation or deny-list path, because a stolen robot must be removable from the fleet.

#### Protected Storage

| Mechanism | Protection |
| --- | --- |
| Sealed TPM objects | Bound to PCR policy |
| TEE secure storage | Encrypted with keys derived from the HUK, stored in normal-world flash |
| Replay-Protected Memory Block (RPMB) in eMMC/UFS | Authenticated writes with a write counter, which blocks rollback of stored state |
| Secure element NV memory | Tamper-resistant, policy-controlled |
| Filesystem encryption (dm-crypt, fscrypt) | Volume key sealed or derived from a hardware-protected secret |

TEE secure storage that lives in untrusted flash is confidential and integrity-protected, but without a hardware counter (such as RPMB) an attacker could restore an older copy. Anti-rollback of persistent state requires a trusted monotonic counter.

### Physical Attack Resistance

| Attack | Mechanism | Countermeasures |
| --- | --- | --- |
| Debug port access | JTAG/SWD extracts memory or halts cores | Fuse-locked or authenticated debug, lifecycle states |
| Bus probing | Sniffing external DRAM or flash | Memory encryption and integrity, on-package memory, secure elements |
| Side channel (timing) | Variable execution time leaks secrets | Constant-time implementations |
| Side channel (power or EM) | SPA/DPA/CPA correlates consumption with key bits | Masking, hiding (noise, randomization), shielding, hardware crypto engines designed for it |
| Fault injection | Voltage, clock, EM, or laser glitches skip checks or corrupt computations | Glitch detectors, redundancy in critical checks, double verification of signature results, random delays |
| Cold boot / remanence | Read DRAM after power cycle | Memory encryption, clearing secrets, zeroization |
| Invasive probing | Decapsulation, microprobing, FIB editing | Active shields, meshes, tamper sensors, zeroization |
| Supply chain | Counterfeit parts, implanted firmware | Authenticated hardware, attested provisioning, reproducible builds |

**Fault injection and safety.** Fault injection attacks resemble the random faults that safety mechanisms (lockstep, ECC) detect. [Inference] Safety-rated redundancy raises the attack cost but does not replace security countermeasures, because an attacker can deliberately inject correlated faults that random-fault models assume are rare.

**Tamper response.** A high-assurance module may zeroize keys when tamper sensors trigger. In a robot this trades security against availability, so false tamper triggers from vibration, temperature, or shock must be analyzed.

### Integration into Robotic Systems

#### Real-Time and Safety Interactions

- **World-switch latency.** Entering the secure world costs time and may block interrupts. Keep secure-world calls out of hard real-time control loops, or bound their worst-case execution time and account for them in schedulability analysis. Cost is platform dependent [Unverified], so measure it on the target.
- **Root once, use symmetric in the loop.** Use the TPM, SE, or TEE to authenticate and establish keys. Run the real-time data path on hardware-accelerated AEAD with session keys.
- **Secure failure must map to a safe state.** A secure boot failure or attestation mismatch on a robot with stored energy must result in a defined behavior (hold brakes, disable drives, enter recovery mode), not an undefined halt that leaves an axis uncontrolled.
- **Security must not undermine safety.** A TEE or secure-boot update path that prevents recovery, or a tamper response that erases calibration data, can itself become a hazard.
- **Freedom from interference.** Isolation for security can also support isolation between safety and non-safety software, but the two analyses differ. Safety partitioning requires timing and fault containment guarantees that security isolation alone does not provide.
- **Secure time.** Certificate validation, freshness, and log integrity depend on trustworthy time. Consider a hardware RTC protected from normal-world writes, or authenticated time synchronization.

#### Communication Authentication

- **DDS-Security and SROS2 (ROS 2).** DDS-Security provides authentication (X.509 identity), access control (signed permissions documents), and cryptographic protection (encryption and message authentication). Keeping participant private keys in a TPM, SE, or HSM through `pkcs11:` URIs is possible in some DDS implementations. [Unverified] Support depends on the DDS vendor, the ROS middleware layer, and the version.
- **Automotive and industrial buses.** Classic CAN has no authentication. AUTOSAR SecOC adds a truncated MAC and a freshness value per message. A MAC truncated to $t$ bits lets a blind forger succeed with probability $2^{-t}$ per attempt, so the number of attempts an attacker can make over the message rate and lifetime determines the required $t$. Freshness counters defeat replay. Key management for these MAC keys needs a secure provisioning path.
- **Black-channel safety protocols** provide integrity for safety data, not authentication against malicious attackers. Safety protocols and security protocols should be layered, not assumed equivalent. [Inference] A protocol designed to detect random corruption may not resist an adversary who can recompute a checksum.

#### Secure Update (OTA)

1. **Signed manifests and images:** signatures verified by the device against a trust anchor in hardware or a fuse-backed root.
2. **Separation of roles:** frameworks such as Uptane (used in automotive) separate the image repository from the director that decides which robot gets which update, limiting the impact of a single key compromise. Update tools such as RAUC, SWUpdate, and Mender implement signed A/B update flows.
3. **A/B partitions and atomic switch** with automatic rollback if the new image fails a health check.
4. **Anti-rollback counters** so a valid but vulnerable old image cannot be reinstalled.
5. **Key revocation and rotation** through a root key hierarchy with an offline root and online delegated keys.

#### Hardware Selection Guide

| Need | Suitable mechanism |
| --- | --- |
| Fleet-wide signing and PKI | Networked or cloud HSM with dual control |
| Per-robot identity, strong physical protection | Discrete TPM or secure element |
| Verify boot integrity and prove it remotely | Secure boot plus measured boot with TPM or DICE |
| Protect keys and small services from a compromised OS | TrustZone TEE or secure-world firmware |
| Microcontroller peripheral or sensor node | TrustZone-M, DICE, or an on-board secure element |
| Protect AI models or data from an untrusted host | Confidential VM or enclave on an edge or cloud server |
| Authenticate removable accessories | Secure element per accessory with challenge-response |

### Code Examples

Behavior of this code varies with library version, hardware, and platform configuration. The code is illustrative and does not replace a security review or qualified toolchain.

**Example** — TPM 2.0 key creation and signing with `tpm2-tools` (shell):

```bash
# Create a primary key in the owner (storage) hierarchy
tpm2_createprimary -C o -g sha256 -G ecc -c primary.ctx

# Create a signing key under the primary, load it
tpm2_create -C primary.ctx -G ecc256:ecdsa-sha256 -u dev.pub -r dev.priv
tpm2_load   -C primary.ctx -u dev.pub -r dev.priv -c dev.ctx

# Sign a message; the private key never leaves the TPM
echo -n "robot-telemetry-frame" > msg.bin
tpm2_sign -c dev.ctx -g sha256 -o sig.bin msg.bin

# Verify using the TPM-held public part
tpm2_verifysignature -c dev.ctx -g sha256 -s sig.bin -m msg.bin
```

**Example** — Sealing a secret to PCR state, then unsealing (shell):

```bash
# Read the boot-measurement registers to bind to (selection is platform dependent)
tpm2_pcrread sha256:0,2,4,7

# Build a policy that requires the current PCR values
tpm2_createpolicy --policy-pcr -l sha256:0,2,4,7 -L pcr.policy

# Seal a secret under that policy
echo -n "fleet-backend-credential" > secret.txt
tpm2_create -C primary.ctx -L pcr.policy -i secret.txt -u seal.pub -r seal.priv
tpm2_load   -C primary.ctx -u seal.pub -r seal.priv -c seal.ctx

# Unseal succeeds only if the PCRs still match; if the kernel or bootloader
# changed, the policy fails and the command returns an error
tpm2_unseal -c seal.ctx -p pcr:sha256:0,2,4,7
```

**Example** — Trusted Application signing skeleton, GlobalPlatform internal API as implemented by OP-TEE (C):

```c
#include <tee_internal_api.h>
#include <tee_internal_api_extensions.h>

#define CMD_SIGN_DIGEST 1

static TEE_ObjectHandle g_key = TEE_HANDLE_NULL;
static const char KEY_ID[] = "device_key_v1";

TEE_Result TA_CreateEntryPoint(void) { return TEE_SUCCESS; }
void TA_DestroyEntryPoint(void) {}
TEE_Result TA_OpenSessionEntryPoint(uint32_t pt, TEE_Param p[4], void **ctx)
{ (void)pt; (void)p; (void)ctx; return TEE_SUCCESS; }
void TA_CloseSessionEntryPoint(void *ctx) { (void)ctx; }

/* Load the persistent key, or generate it once inside the secure world. */
static TEE_Result load_or_create_key(void)
{
    TEE_Result res = TEE_OpenPersistentObject(TEE_STORAGE_PRIVATE,
            KEY_ID, sizeof(KEY_ID) - 1, TEE_DATA_FLAG_ACCESS_READ, &g_key);
    if (res != TEE_ERROR_ITEM_NOT_FOUND)
        return res;

    TEE_ObjectHandle tmp = TEE_HANDLE_NULL;
    TEE_Attribute attr;
    res = TEE_AllocateTransientObject(TEE_TYPE_ECDSA_KEYPAIR, 256, &tmp);
    if (res != TEE_SUCCESS) return res;

    TEE_InitValueAttribute(&attr, TEE_ATTR_ECC_CURVE, TEE_ECC_CURVE_NIST_P256, 0);
    res = TEE_GenerateKey(tmp, 256, &attr, 1);
    if (res == TEE_SUCCESS)
        res = TEE_CreatePersistentObject(TEE_STORAGE_PRIVATE, KEY_ID,
                sizeof(KEY_ID) - 1, TEE_DATA_FLAG_ACCESS_READ, tmp,
                NULL, 0, &g_key);
    TEE_FreeTransientObject(tmp);
    return res;
}

/* WARNING: a TA that signs any digest the normal world supplies is a signing
 * oracle. A compromised OS could obtain valid signatures for arbitrary data.
 * Real designs bind the signature to a fixed purpose, compute the digest
 * inside the TA from validated inputs, or check a policy before signing. */
static TEE_Result sign_digest(uint32_t pt, TEE_Param p[4])
{
    const uint32_t exp = TEE_PARAM_TYPES(TEE_PARAM_TYPE_MEMREF_INPUT,
                                         TEE_PARAM_TYPE_MEMREF_OUTPUT,
                                         TEE_PARAM_TYPE_NONE,
                                         TEE_PARAM_TYPE_NONE);
    if (pt != exp || p[0].memref.size != 32)
        return TEE_ERROR_BAD_PARAMETERS;

    if (g_key == TEE_HANDLE_NULL) {
        TEE_Result r = load_or_create_key();
        if (r != TEE_SUCCESS) return r;
    }

    TEE_OperationHandle op = TEE_HANDLE_NULL;
    size_t sig_len = p[1].memref.size;
    TEE_Result res = TEE_AllocateOperation(&op, TEE_ALG_ECDSA_P256,
                                           TEE_MODE_SIGN, 256);
    if (res != TEE_SUCCESS) return res;

    res = TEE_SetOperationKey(op, g_key);
    if (res == TEE_SUCCESS)
        res = TEE_AsymmetricSignDigest(op, NULL, 0, p[0].memref.buffer, 32,
                                       p[1].memref.buffer, &sig_len);
    p[1].memref.size = sig_len;
    TEE_FreeOperation(op);
    return res;
}

TEE_Result TA_InvokeCommandEntryPoint(void *ctx, uint32_t cmd,
                                      uint32_t pt, TEE_Param p[4])
{
    (void)ctx;
    return (cmd == CMD_SIGN_DIGEST) ? sign_digest(pt, p) : TEE_ERROR_NOT_SUPPORTED;
}
```

The algorithm identifier name (`TEE_ALG_ECDSA_P256` versus older `TEE_ALG_ECDSA_SHA256` spellings) depends on the GlobalPlatform specification version and the OP-TEE release. [Unverified] Check the headers of the version in use.

**Example** — Simplified measured-boot replay and attestation check (Python, `cryptography` package):

```python
import os
import hashlib
import hmac
from cryptography.hazmat.primitives.asymmetric import ec
from cryptography.hazmat.primitives import hashes
from cryptography.exceptions import InvalidSignature


def extend(pcr: bytes, data: bytes) -> bytes:
    """PCR_new = H(PCR_old || H(data))"""
    return hashlib.sha256(pcr + hashlib.sha256(data).digest()).digest()


def replay(events):
    pcr = bytes(32)                       # registers reset to zero at power-on
    for ev in events:
        pcr = extend(pcr, ev)
    return pcr


# --- Device side (stand-in for the TPM/TEE signing a quote) ---
attest_key = ec.generate_private_key(ec.SECP256R1())


def make_quote(events, nonce):
    pcr = replay(events)
    sig = attest_key.sign(nonce + pcr, ec.ECDSA(hashes.SHA256()))
    return nonce, pcr, sig


# --- Verifier side ---
GOOD = [b"bootloader-v1", b"kernel-v1", b"rootfs-hash-A", b"ros-stack-v1"]
PUB = attest_key.public_key()


def check(expected_nonce, quote_nonce, pcr, sig):
    try:
        PUB.verify(sig, quote_nonce + pcr, ec.ECDSA(hashes.SHA256()))
        sig_ok = True
    except InvalidSignature:
        sig_ok = False
    nonce_ok = hmac.compare_digest(expected_nonce, quote_nonce)
    pcr_ok = hmac.compare_digest(pcr, replay(GOOD))
    return sig_ok, nonce_ok, pcr_ok


# Nominal: healthy robot answers a fresh challenge
n1 = os.urandom(16)
print("nominal:  signature=%s nonce_fresh=%s pcr_match=%s" % check(n1, *make_quote(GOOD, n1)))

# Tampered kernel: valid signature, but the measurements differ
tampered = [b"bootloader-v1", b"kernel-EVIL", b"rootfs-hash-A", b"ros-stack-v1"]
n2 = os.urandom(16)
print("tampered: signature=%s nonce_fresh=%s pcr_match=%s" % check(n2, *make_quote(tampered, n2)))

# Replay: an old, valid quote presented against a new challenge
old = make_quote(GOOD, os.urandom(16))
n3 = os.urandom(16)
print("replayed: signature=%s nonce_fresh=%s pcr_match=%s" % check(n3, *old))
```

**Output**

```text
nominal:  signature=True nonce_fresh=True pcr_match=True
tampered: signature=True nonce_fresh=True pcr_match=False
replayed: signature=True nonce_fresh=False pcr_match=True
```

The tampered case shows why a valid signature is not enough: the verifier must also compare the measurements with reference values. The replayed case shows why the nonce check is required. In a real system the signing key lives in the TPM or TEE, the quote has a defined binary structure, and the verifier also validates the certificate chain of the attestation key.

### Common Design Pitfalls

- Treating secure boot as complete security. Without anti-rollback, debug lock, and update protection, it is easy to bypass.
- Leaving debug interfaces enabled, or production lifecycle states unset, after manufacturing.
- Building a TEE service that signs or decrypts arbitrary normal-world input (a signing or decryption oracle).
- Putting large, complex code (network stacks, parsers) in the secure world, which enlarges the TCB.
- Sealing secrets to PCRs that change legitimately (for example after a routine update) without a re-sealing plan, which locks the robot out of its own data.
- Using a TPM for per-message cryptography in a real-time loop, where its latency is prohibitive.
- Attestation without nonces, or without comparison against reference values from a trusted source.
- Storing private keys in the normal-world filesystem because HSM or TPM integration seemed difficult.
- Ignoring side channels and fault injection because the threat model assumed only remote attackers.
- Weak key-ceremony practice, such as a single person holding a root key or unaudited signing automation.
- No revocation or rotation path, so one extracted device key compromises the fleet.
- Security failure modes that do not map to a safe state, or that erase safety-critical calibration.
- Assuming a hardware TEE makes the code inside it bug-free. Vulnerabilities in trusted applications remain exploitable.

**Key Points**

- Hardware-rooted security protects keys, identity, and boot integrity even when the operating system is compromised. The design starts from an explicit threat model and a minimal TCB.
- Secure boot enforces what may run. Measured boot records what did run. Together with attestation they let a fleet decide which robots to trust.
- PCR extension, $PCR_{new} = H(PCR_{old}\,\|\,H(\text{data}))$, makes boot evidence order-dependent and tamper-evident.
- HSMs anchor fleet PKI and firmware signing with dual control and audited key ceremonies. TPMs and secure elements give each robot a tamper-resistant identity. TEEs isolate sensitive services on the application processor.
- Confidential computing (SGX, TDX, SEV-SNP, Arm CCA) protects workloads from the host, but side channels and TCB bugs remain.
- Remote attestation needs fresh nonces, a verifiable attestation key chain, and comparison with trusted reference values.
- Physical attacks (debug ports, side channels, fault injection) need matching countermeasures. Safety mechanisms alone do not stop adversarial fault injection.
- In real-time robots, use hardware roots to establish trust once and symmetric cryptography in the control path. Bound and measure secure-world latency.
- Every security failure must lead to a defined, safe robot state, and security mechanisms must not remove the ability to recover.

**Conclusion**

Hardware security modules and trusted execution technologies give robotic systems a foundation that software alone cannot provide. HSMs protect the keys that define the fleet's trust hierarchy, TPMs and secure elements give each machine a hardware-bound identity and boot evidence, and TEEs isolate critical services on the main processor. Their value depends on how they are combined: an immutable root of trust, verified and measured boot, carefully scoped trusted code, attestation with freshness, protected key provisioning, resistance to physical attacks, and an update path that supports revocation, rollback protection, and recovery. In robots, these mechanisms must also respect real-time deadlines and safety behavior, so that a detected compromise results in a controlled safe state rather than an uncontrolled failure.

**Related Topics**

- Secure boot chain implementation with Trusted Firmware-A and U-Boot verified boot
- TPM 2.0 policy authorization, key hierarchies, and event log formats
- OP-TEE development, GlobalPlatform TEE APIs, and Trusted Application design
- Trusted Firmware-M and TrustZone-M partitioning for microcontrollers
- DICE and layered device identity for constrained devices
- Remote attestation protocols and the IETF RATS architecture
- PKI design for robot fleets (IEEE 802.1AR, EST, certificate lifecycle)
- Secure OTA frameworks (Uptane, RAUC, SWUpdate, Mender)
- DDS-Security and SROS2 key management
- SecOC and authenticated automotive and industrial buses
- Side-channel analysis and fault injection countermeasures
- Post-quantum migration and crypto agility for long-lived devices
- Confidential computing on edge and cloud backends (TDX, SEV-SNP, Arm CCA)
- Safety and security co-engineering (ISO 26262 with ISO/SAE 21434, IEC 61508 with IEC 62443)