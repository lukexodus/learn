## Firmware Integrity and Secure Boot


### Overview

**Firmware integrity** is the assurance that the code running on an embedded or industrial device (bootloader, operating system, application firmware, FPGA bitstreams, option ROMs, and configuration images) is exactly what the legitimate supplier or asset owner authorized, and has not been modified, corrupted, rolled back, or replaced. **Secure boot** is the mechanism that enforces this at power-up: each stage of the boot process cryptographically verifies the next stage before transferring control, starting from an immutable **root of trust**. Related mechanisms extend protection beyond boot: **signed firmware updates**, **measured boot and remote attestation**, **anti-rollback protection**, **runtime integrity monitoring**, and **secure recovery**.

In operational technology (OT), firmware is a primary attack target and a primary trust assumption. PLCs, RTUs, drives, protection relays, safety controllers, industrial switches, firewalls, gateways, and HMIs all run firmware that can persist across power cycles and is rarely inspected. Compromised firmware can survive operating system reinstallation, evade network-level detection, manipulate process behavior, and remain hidden for years. Notable public cases that illustrate the risk include attacks that rewrote controller logic or firmware (such as TRITON/TRISIS targeting safety controllers), malicious firmware on serial-to-Ethernet gateways in the 2015 Ukraine grid attack, and UEFI-level implants on IT-class hosts (such as LoJax and BlackLotus-class bootkits), which are relevant to Windows-based HMIs and servers.

Relevant standards and guidance:

- **IEC 62443-4-2**: component requirements, including CR 3.1 (communication integrity), CR 3.4 (software and information integrity), CR 3.14 (integrity of the boot process, for embedded devices, host devices, and network devices), and CR 1.x authentication requirements for update mechanisms.
- **IEC 62443-4-1**: secure product development lifecycle, including SM-x (security management), SUM (security update management), and SI (secure implementation) practices.
- **IEC 62443-3-3**: system requirements, including SR 3.4 (software and information integrity) and SR 3.1 (communication integrity).
- **IEC 62443-2-3**: patch management in the IACS environment.
- **NIST SP 800-193**: Platform Firmware Resiliency Guidelines (protection, detection, and recovery).
- **NIST SP 800-147 / 800-147B**: BIOS protection guidelines (general and servers).
- **NIST SP 800-155**: BIOS integrity measurement guidelines.
- **NIST SP 800-82 Rev. 3**: Guide to OT Security.
- **NIST SP 800-208 and FIPS 186-5**: stateful hash-based signature schemes and digital signature standards. **NIST FIPS 203/204/205** specify post-quantum algorithms (ML-KEM, ML-DSA, SLH-DSA).
- **NIST SP 800-90 / 800-57**: random number generation and key management guidance.
- **TCG specifications**: TPM 2.0 Library, TCG DICE (Device Identifier Composition Engine), and PC Client platform firmware profiles.
- **IETF RFC 9019 and RFC 9124 (SUIT)**: firmware update architecture and information model for IoT; **RFC 9334 (RATS)**: remote attestation procedures architecture.
- **UEFI Secure Boot specification** (UEFI Forum), including db/dbx/KEK/PK variable hierarchy.
- **Uptane and TUF** (The Update Framework): resilient update frameworks relevant to large device fleets.
- **EU Cyber Resilience Act**, **CISA Secure by Design** guidance, and sector rules that increasingly require secure update and integrity protection.

**Key Points**

- Secure boot is only as strong as its **root of trust**, its **key management**, and its **update and recovery** design. Verification of an image signed with a leaked or shared key provides no protection.
- Integrity and authenticity are different properties. A hash detects change, while a **digital signature** proves origin as well as integrity.
- **Anti-rollback** is as important as signing: without it, an attacker can reinstall an old, validly signed, vulnerable firmware version.
- Many legacy OT devices lack secure boot. For these, compensating controls (physical protection, controlled engineering access, network segmentation, and integrity monitoring of logic and configuration) are essential.
- Secure boot can cause availability problems if keys expire, certificates are revoked incorrectly, or recovery paths are missing. Design for **recovery**, not only for protection.
- Capabilities, supported algorithms, and update procedures vary by vendor, model, and firmware version. Always consult supplier documentation and validate in a lab.

---

### Threat Model for Firmware

| Threat | Description | Primary Mitigations |
| --- | --- | --- |
| **Malicious firmware installation** | Attacker uploads a modified image through the management interface, engineering tool, or physical port | Signed images, authenticated update channel, disabled unsigned update paths |
| **Supply chain tampering** | Firmware or hardware altered before delivery (build system, distribution server, interdiction) | Supplier SDL (IEC 62443-4-1), signature and hash verification, SBOM, trusted procurement, receiving inspection |
| **Rollback / downgrade attack** | Reinstall an older, vulnerable but validly signed version | Monotonic version counters, anti-rollback fuses, signed version metadata |
| **Persistent bootkit or implant** | Malware modifies bootloader, UEFI, or option ROM to survive reinstallation | Hardware root of trust, secure boot, measured boot, write protection of boot flash |
| **Physical access attacks** | Debug port (JTAG/SWD), UART, SPI flash reprogramming, chip-off, voltage or clock glitching | Disabling or locking debug interfaces, encrypted firmware, tamper detection, secure elements |
| **Key compromise** | Signing key stolen from a build server or developer machine, or shared across products | HSM-protected keys, offline root keys, key hierarchy, per-product keys, revocation mechanisms |
| **Update channel compromise** | Man-in-the-middle or compromised update server | TLS with certificate validation, signed manifests independent of transport, TUF/Uptane-style metadata |
| **Configuration and logic tampering** | Modified PLC logic or device configuration without changing firmware | Logic hashing, signed projects, change monitoring, access protection |
| **Fault injection** | Glitching during signature verification to skip checks | Redundant verification, hardened ROM code, hardware countermeasures |
| **Denial of service via bricking** | Corrupted or malicious update renders device inoperable | Dual-bank (A/B) images, recovery mode, watchdog-based rollback |
| **Firmware extraction and reverse engineering** | Attacker analyzes firmware to find vulnerabilities or secrets | Encryption of firmware at rest, no hardcoded credentials, secure storage of secrets |

---

### Core Concepts

#### Integrity, Authenticity, and Freshness

| Property | Meaning | Mechanism |
| --- | --- | --- |
| **Integrity** | Content has not changed | Cryptographic hash (SHA-256, SHA-384, SHA-512, SHA-3) |
| **Authenticity** | Content came from the claimed signer | Digital signature (ECDSA, RSA-PSS, EdDSA) verified against a trusted public key |
| **Freshness / version binding** | Image is the latest or not older than a minimum version | Monotonic counters, signed version fields, anti-rollback fuses |
| **Confidentiality (optional)** | Image contents are hidden | Symmetric encryption (AES-GCM, AES-CTR) with protected keys |
| **Binding to device** | Image works only on intended hardware | Device-specific encryption keys, signed target identifiers in manifests |

A checksum (CRC32) detects accidental corruption only and offers no protection against a deliberate attacker. A hash stored next to the image provides no authenticity, since an attacker can replace both.

#### Digital Signature Verification

For an image $M$, the supplier computes a digest and signs it with a private key $sk$:

$$\sigma = \text{Sign}_{sk}\bigl(H(M)\bigr)$$

The device verifies using the trusted public key $pk$ stored in the root of trust:

$$\text{Verify}_{pk}\bigl(H(M),\, \sigma\bigr) \stackrel{?}{=} \text{true}$$

If verification fails, the image is rejected and the device enters a defined failure mode.

#### Hash Chain of Trust

Each boot stage verifies the next, forming a chain that begins at an immutable anchor:

$$\text{ROM} \xrightarrow{\text{verifies}} \text{Bootloader}_1 \xrightarrow{\text{verifies}} \text{Bootloader}_2 \xrightarrow{\text{verifies}} \text{OS/Kernel} \xrightarrow{\text{verifies}} \text{Application}$$

A break in any link (an unverified stage) undermines all later stages.

#### Measured Boot Extension (TPM PCRs)

In measured boot, each stage computes a hash of the next stage and **extends** it into a TPM Platform Configuration Register (PCR):

$$PCR_{new} = H\bigl(PCR_{old} \,\|\, H(\text{component})\bigr)$$

Because the extend operation is one-way and order-dependent, the final PCR value represents the entire sequence of measurements. A remote verifier can compare a signed quote of PCR values against known-good reference values. Measured boot **records** state without necessarily **blocking** boot, so it complements verified (secure) boot rather than replacing it.

#### Secure Boot vs Measured Boot vs Trusted Boot

| Term | Behavior | Result on Mismatch |
| --- | --- | --- |
| **Secure / verified boot** | Each stage verifies the signature of the next before executing | Boot halts, falls back to recovery image, or enters restricted mode |
| **Measured boot** | Each stage records measurements into a TPM | Boot continues; remote verifier or local policy evaluates the evidence |
| **Trusted boot** | Commonly used for the OS-level continuation of verified boot (for example, Windows verifying kernel and driver signatures) | Depends on platform policy |
| **Remote attestation** | Device proves its measured state to a verifier | Verifier decides trust and may restrict network access |

---

### Root of Trust and Chain of Trust

#### Roots of Trust

| Root of Trust | Function | Typical Implementation |
| --- | --- | --- |
| **Root of Trust for Measurement (RTM)** | Starts the measurement chain | Immutable boot ROM or Core RTM in firmware |
| **Root of Trust for Verification (RTV)** | Verifies signatures of the first mutable code | Boot ROM with embedded public key hash |
| **Root of Trust for Storage (RTS)** | Protects keys and measurements | TPM, secure element, or MCU secure storage |
| **Root of Trust for Reporting (RTR)** | Provides signed attestation of state | TPM Attestation Key (AK) |
| **Root of Trust for Update (RTU)** | Authenticates and applies updates | Update agent in the trusted boot stage |

#### Anchoring the Public Key

The verification key must be hard to modify. Common methods:

- **One-time programmable (OTP) fuses** or eFuses holding a hash of the root public key (or the key itself).
- **Immutable boot ROM** containing the public key.
- **Secure element or TPM** holding the key in protected storage.
- **Key revocation bits** in fuses for retiring compromised keys.

A common design stores only a **hash of the public key** in fuses (to save fuse space), and ships the full public key with the signed image header. The ROM hashes the supplied key, compares it with the fuse value, and then uses the key to verify the image.

#### Typical Embedded Secure Boot Flow

```mermaid
sequenceDiagram
    participant PWR as Power-on Reset
    participant ROM as Boot ROM (immutable, RoT)
    participant FUSE as OTP Fuses / Secure Storage
    participant BL1 as First-Stage Bootloader
    participant BL2 as Second-Stage Bootloader (e.g., U-Boot)
    participant OS as OS / RTOS Kernel
    participant APP as Application / Control Firmware
    PWR->>ROM: Execute from internal ROM
    ROM->>FUSE: Read root key hash and security configuration
    ROM->>BL1: Load image and header from flash
    ROM->>ROM: Verify BL1 signature and version counter
    alt Verification OK
        ROM->>BL1: Transfer control
        BL1->>BL2: Load and verify BL2 signature
        BL2->>OS: Load and verify kernel, device tree, initramfs
        OS->>APP: Verify application image or filesystem (dm-verity, signed package)
        APP->>APP: Start control tasks
    else Verification fails
        ROM->>ROM: Enter recovery or fail-safe mode, log event, hold outputs in safe state
    end
```

---

### Hardware Foundations

#### Components Supporting Firmware Integrity

| Component | Role | Notes |
| --- | --- | --- |
| **Boot ROM** | Immutable first code, root of trust for verification | Cannot be patched after manufacture; bugs persist for the product's life |
| **OTP / eFuses** | Store root key hash, lifecycle state, anti-rollback counters, debug lock | One-time and irreversible; plan the key and fuse strategy before production |
| **TPM 2.0** (discrete, firmware, or integrated) | Measurement storage (PCRs), key storage, attestation, sealing | Common in PCs and IPCs; increasingly in industrial gateways and controllers |
| **Secure element / HSM chip** | Hardware key storage and cryptographic operations | Used for IDevID keys, TLS keys, and signing |
| **ARM TrustZone / secure enclaves** | Isolates secure-world code and secrets from normal-world code | Used by trusted firmware (for example, ARM Trusted Firmware-A, OP-TEE) |
| **Hardware crypto accelerators** | Fast hashing and signature verification | Improves boot time for large images |
| **Hardware random number generator** | Provides entropy for key generation and nonces | Weak entropy has caused real-world key weaknesses |
| **Write-protect pins and flash lock bits** | Prevent modification of boot flash | Combined with software controls and tamper detection |
| **Tamper detection and response** | Sensors and zeroization on intrusion | Higher assurance products and secure enclosures |
| **Watchdog and fail-safe logic** | Detects failure to complete boot and triggers recovery | Essential for availability after failed update |

#### Debug and Manufacturing Interfaces

A hardware secure boot design fails if debug access remains open. Controls include:

- **Disable or lock JTAG/SWD** through fuses or lifecycle states after provisioning, or require authenticated debug unlock.
- **Disable bootloader serial or USB download modes**, or require signed images in those modes.
- **Disable UART consoles** that expose bootloader shells in production, or require authentication.
- **Protect manufacturing test modes** and factory keys, and ensure the device lifecycle state transitions from development to production irreversibly.

---

### Secure Boot Implementations by Platform Class

#### Microcontrollers and Embedded RTOS Devices (PLCs, Drives, Sensors)

- Vendor boot ROM verifies a signed bootloader, which verifies the application image. Examples of mechanisms include **MCUboot** (open-source secure bootloader widely used with Zephyr and other RTOS), vendor-specific secure boot features on microcontroller families, and **Trusted Firmware-M** for Arm Cortex-M.
- Images typically use a header with version, image hash, and signature (for example, MCUboot uses a TLV trailer with ECDSA or RSA signatures).
- Dual-slot layouts (primary and secondary) allow test-and-revert upgrades.

Illustrative MCUboot image signing workflow:

```text
# Sign an application image for MCUboot with an ECDSA P-256 key
imgtool keygen -k signing-key.pem -t ecdsa-p256
imgtool sign --key signing-key.pem --header-size 0x200 --align 8 \
  --version 2.4.1 --slot-size 0x40000 app.bin app-signed.bin
imgtool verify --key signing-key.pem app-signed.bin
```

Command options and tools vary by MCUboot version and target platform. In production the signing key must reside in an HSM or controlled signing service, not on a developer workstation.

#### Embedded Linux Devices (Gateways, Edge Controllers, Industrial PCs)

Typical chain: Boot ROM, SPL/first-stage loader, **U-Boot**, Linux kernel, root filesystem.

- **U-Boot Verified Boot** uses FIT (Flattened Image Tree) images containing signed hashes of kernel, device tree, and ramdisk, verified against a public key embedded in U-Boot's device tree.
- **dm-verity** provides block-level integrity verification of a read-only root filesystem at runtime using a Merkle hash tree.
- **IMA / EVM** (Integrity Measurement Architecture and Extended Verification Module) measures and appraises files at execution time.
- **Read-only root filesystem** with a separate writable data partition reduces persistence opportunities.
- **Encrypted data partitions** with keys sealed to a TPM or secure element protect secrets at rest.

Example of FIT image signing with U-Boot tools (illustrative):

```text
# Build a signed FIT image (its .its file describes kernel, fdt, and signature nodes)
mkimage -f fit-image.its -k /secure/keys -K u-boot.dtb -r fitImage

# U-Boot configuration options (illustrative)
# CONFIG_FIT=y
# CONFIG_FIT_SIGNATURE=y
# CONFIG_RSA=y
```

dm-verity setup example:

```text
# Create hash tree for a read-only rootfs image
veritysetup format rootfs.img rootfs.hashtree
# Output includes the root hash, which is passed to the kernel and covered by the signed boot image
veritysetup open rootfs.img rootfs rootfs.hashtree <root-hash>
```

Kernel parameters, tool versions, and option names differ across distributions and embedded build systems (Yocto, Buildroot).

#### x86 Industrial PCs, HMIs, and Servers (UEFI Secure Boot)

UEFI Secure Boot uses a hierarchy of keys and databases:

| Variable | Role |
| --- | --- |
| **PK** (Platform Key) | Top-level key; controls updates to KEK |
| **KEK** (Key Exchange Key) | Authorizes updates to db and dbx |
| **db** | Allowed signatures and hashes (trusted bootloaders, drivers, option ROMs) |
| **dbx** | Forbidden signatures and hashes (revoked components) |
| **MOK** (Machine Owner Key, via shim on Linux) | Additional owner-controlled trust |

Practices:

- Keep Secure Boot **enabled** and set a **BIOS/UEFI administrator password**.
- Apply **dbx updates** to revoke vulnerable bootloaders, noting that revocation can break boot of older media and must be tested. Past revocation campaigns for bootkit vulnerabilities required careful staged rollout. [Unverified] Specific timelines vary by OS vendor and revocation event.
- Use **TPM-backed BitLocker** (or LUKS with TPM sealing) so disk keys are released only if the measured boot state matches expectations.
- Restrict boot order, disable booting from USB and network unless needed, and protect firmware settings.
- Update UEFI firmware from the OEM through signed capsules, and enable firmware write protection.
- Verify with host tools:

```text
# Linux
mokutil --sb-state
efibootmgr -v
# Windows (PowerShell, elevated)
Confirm-SecureBootUEFI
Get-Tpm
```

Vendor DCS and SCADA suppliers may qualify specific OS and firmware versions, so check compatibility before changing Secure Boot keys, enabling BitLocker, or applying firmware updates on control-system hosts.

#### Network Devices (Switches, Routers, Firewalls)

Many modern industrial switches and firewalls implement vendor-specific secure boot, anchored in hardware (for example, trust anchor modules in some enterprise network equipment) and signed software images. Features commonly include signed image verification at boot, secure boot status reporting, and image integrity checks via CLI. Capabilities differ by vendor and platform, so consult product documentation. Verify the feature is **enabled**, since some platforms require explicit activation or specific software versions.

---

### Secure Update Architecture

Secure boot protects the image at power-up, but the update process is where new images enter the device. A weak update path negates secure boot.

#### Requirements for a Secure Update Mechanism

1. **Authentication of the update package**: signature verified against a key anchored in the device's root of trust.
2. **Integrity of the entire package**, including metadata (target model, hardware revision, version).
3. **Anti-rollback**: reject images with a version lower than the device's monotonic counter or minimum allowed version.
4. **Target binding**: manifest names the compatible device class, preventing installation on the wrong hardware.
5. **Atomicity and recoverability**: use A/B (dual-bank) or recovery partitions so a failed or interrupted update does not brick the device.
6. **Authorization**: only authenticated, authorized roles may trigger updates, with logging.
7. **Transport independence**: security should not depend solely on the channel (TLS is helpful but the signature must still be verified at the device).
8. **Key and metadata resilience**: protection against compromised signing keys, freeze attacks (stale metadata), and mix-and-match attacks, as addressed by frameworks such as TUF and Uptane.
9. **Staged rollout and health checks**: confirm the new image boots and functions before committing.

#### A/B Update with Health Check

```mermaid
flowchart TD
    A[Update package received] --> B{Signature, target binding, and version valid?}
    B -- No --> X[Reject, log event, alert]
    B -- Yes --> C[Write image to inactive slot B]
    C --> D[Verify written image hash]
    D --> E[Mark slot B as pending, reboot]
    E --> F[Boot ROM / bootloader verifies slot B signature]
    F --> G{Verification and health check pass within watchdog time?}
    G -- Yes --> H[Commit slot B as active, update anti-rollback counter]
    G -- No --> I[Revert to slot A automatically]
    I --> J[Log failure, alert operations]
    H --> K[Report new version to inventory]
```

#### Update Manifest (SUIT Concepts)

The IETF **SUIT** manifest (RFC 9124 information model) describes what to install and under which conditions. Typical fields:

| Field | Purpose |
| --- | --- |
| Manifest version and sequence number | Prevents replay of old manifests |
| Component identifier | Which firmware component the update targets |
| Image digest and size | Integrity of the payload |
| Vendor ID / class ID | Compatibility check |
| Conditions | Minimum current version, battery or state requirements |
| Directives | Fetch, copy, install, run |
| Signature (COSE) | Authenticates the manifest |
| Dependencies | Other manifests or components required |

#### Anti-Rollback Design

Anti-rollback typically uses a **monotonic counter** or **security version number (SVN)** stored in tamper-resistant storage (fuses, secure element, or replay-protected memory block). The bootloader compares the image SVN with the stored value:

$$\text{accept} \iff SVN_{image} \geq SVN_{stored}$$

After a successful, committed update, the stored value advances to the new SVN. Considerations:

- **Fuse-based counters** have limited increments (finite fuse bits), so reserve them for security-relevant fixes only.
- **Do not advance the counter until the new image is confirmed healthy**, otherwise a bad update could lock the device out of the working version.
- Separate **security version** from **marketing/feature version**, so non-security releases do not consume counter space.
- Plan the support policy for field devices that need to be restored to an older version for process reasons. Anti-rollback intentionally prevents this, so exceptions require a controlled signed procedure. [Inference]

---

### Cryptographic Choices

| Element | Common Choices | Notes |
| --- | --- | --- |
| Hash | SHA-256, SHA-384, SHA-512, SHA3-256 | Avoid MD5 and SHA-1 for security decisions |
| Signature | ECDSA P-256/P-384, RSA-3072 or larger (RSA-PSS), Ed25519 | ECDSA and EdDSA give smaller keys and signatures, helpful for constrained devices |
| Long-lived device signatures | Hash-based signatures (LMS and XMSS, per NIST SP 800-208), and post-quantum signatures (ML-DSA, SLH-DSA per FIPS 204/205) | Relevant for devices that will operate for decades and cannot easily replace root keys |
| Firmware encryption | AES-128/256 in GCM or CTR with authenticated metadata | Protects intellectual property and hinders analysis; does not replace signing |
| Key derivation | HKDF, NIST SP 800-108 KDFs | Derive per-device keys from a protected root secret |

**Post-quantum considerations.** Devices deployed today may remain in service beyond the point when large quantum computers could threaten classical signature schemes. Stateful hash-based signatures (LMS/HSS, XMSS) are standardized for firmware signing and are relatively simple to verify on small devices, but require careful state management on the signing side to avoid one-time key reuse. Algorithm agility, meaning the ability to introduce a new verification algorithm through a protected update path, should be designed in where feasible. [Speculation] The timing and practical threat from quantum computing remain uncertain.

---

### Key Management for Firmware Signing

The signing infrastructure is the most valuable target in the firmware supply chain.

| Practice | Description |
| --- | --- |
| **HSM-protected signing keys** | Private keys generated and used inside a FIPS-validated HSM; never exported |
| **Key hierarchy** | Offline root key signs intermediate or product-line keys, which sign releases; limits blast radius of compromise |
| **Per-product or per-family keys** | A leaked key affects only one product line |
| **Separation of duties and M-of-N approval** | Release signing requires multiple authorized approvers |
| **Build pipeline integrity** | Reproducible builds, hermetic build environments, signed build provenance (for example, SLSA-style attestations) |
| **Signing service with audit logging** | All signing requests are authorized, logged, and alerting on anomalies |
| **Key revocation and rotation plan** | Fuse-based revocation slots, multiple root key slots, signed revocation lists |
| **Secure key ceremonies** | Documented, witnessed procedures for root key generation and backup |
| **Test keys separate from production keys** | Development and production images use different keys and lifecycle states |

Common failure: leaked or shared test keys left trusted in production devices. Investigators have repeatedly found devices that trust well-known sample or vendor test keys. Ensure development keys are removed from production trust stores. [Unverified] Prevalence varies by device family and vendor.

---

### Firmware Integrity Verification by Asset Owners

Asset owners rarely control the signing process but can still verify and monitor firmware.

#### Receiving and Pre-Deployment Verification

- Download firmware only from the **supplier's official portal** over TLS, preferably from an authenticated account.
- Verify the **published hash** (obtained through a separate channel when possible) and **digital signature** if provided.
- Check the supplier's **security advisories and release notes**, and obtain an **SBOM** for the release.
- Validate the image in a **lab or staging device** before field deployment.
- Store verified images in an **internal, access-controlled repository** with recorded hashes, and treat that repository as critical.

Example verification workflow:

```text
sha256sum firmware_v5.1.0.bin
# Compare with the supplier-published SHA-256 value

gpg --keyserver keys.example.org --recv-keys <vendor-key-fingerprint>
gpg --verify firmware_v5.1.0.bin.asc firmware_v5.1.0.bin

# Verify an X.509 / CMS-signed package (illustrative)
openssl cms -verify -in firmware_v5.1.0.p7s -inform DER \
  -content firmware_v5.1.0.bin -CAfile vendor-ca.pem -binary -out /dev/null
```

Confirm the signing key fingerprint through an independent source (for example, the vendor's printed documentation or a verified phone call), because retrieving the key from the same compromised channel provides no assurance.

#### In-Service Verification and Monitoring

| Technique | Purpose | Notes |
| --- | --- | --- |
| **Inventory of firmware versions** | Detect devices on unexpected or vulnerable versions | Collect via passive monitoring, vendor tools, or engineering software exports |
| **Remote attestation (where supported)** | Device proves measured boot state | Needs TPM or vendor attestation features; limited in legacy OT |
| **Configuration and logic hash comparison** | Detect unauthorized logic or configuration changes | Compare running project hash to the known-good backup |
| **Network monitoring for firmware transfer protocols** | Alert on firmware update traffic outside maintenance windows | Examples: TFTP, FTP, vendor-specific download services, CIP or S7 firmware services |
| **Controller mode and change monitoring** | Detect PROGRAM mode, download, and firmware events | Device audit logs and network sensors |
| **Out-of-band verification** | Compare flash contents via vendor tools or hardware readers | Used during forensics or periodic audits for critical devices |
| **Host UEFI and boot integrity checks** | Detect unexpected changes to boot configuration or firmware | Tools such as vendor firmware management utilities and platform integrity services |

Hash comparison on the logic of a PLC:

$$\text{tamper suspected} \iff H(\text{logic}_{running}) \neq H(\text{logic}_{baseline})$$

The comparison is only meaningful if the baseline is protected and the hash is computed in a way that excludes legitimately variable fields (timestamps, runtime counters), which varies by vendor.

#### Remote Attestation Flow

```mermaid
sequenceDiagram
    participant D as Device (Attester, TPM or secure element)
    participant V as Verifier (attestation service)
    participant R as Reference Values (golden measurements)
    participant N as Network Access Control / Policy Engine
    V->>D: Challenge with fresh nonce
    D->>D: Create signed quote over PCR values plus nonce using attestation key
    D->>V: Send quote and event log
    V->>R: Retrieve expected measurements for model and firmware version
    V->>V: Verify signature, nonce freshness, and compare measurements
    alt Measurements match
        V->>N: Report trusted
        N->>D: Allow access to production zone
    else Mismatch
        V->>N: Report untrusted
        N->>D: Quarantine VLAN or block, raise alert
    end
```

The RATS architecture (RFC 9334) describes roles (Attester, Verifier, Relying Party, Endorser, Reference Value Provider). Industrial adoption of attestation is still limited, and support depends on device class. [Unverified]

---

### Secure Boot in Safety and Real-Time Contexts

- **Boot time**: signature verification and measured boot add startup latency. Controllers with strict restart requirements (for example, redundant systems that must resume quickly) need verification time included in worst-case restart analysis. Hardware accelerators and optimized hash trees help.
- **Safety certification**: changes to boot or firmware on SIL-rated devices (IEC 61508, IEC 61511) usually require functional safety assessment. A secure boot design should not create a new failure mode that prevents a safe state. Define what outputs do when verification fails: typically outputs go to a defined safe state, and the device does not run unverified code.
- **Fail-secure vs fail-operational**: halting a controller on verification failure is fail-secure but can cause a process upset. Redundant architectures may allow the healthy partner to continue. Document the intended behavior with operations and safety engineers.
- **Determinism**: runtime integrity checks (such as periodic hashing of memory) consume CPU cycles and must not violate real-time deadlines.
- **Certificate and key expiry**: embedded verification keys often have no real-time clock dependency, but any scheme using certificate validity periods needs reliable time. Prefer designs where boot verification does not depend on wall-clock time, to avoid boot failure after a battery or time-source loss.

---

### Compensating Controls for Devices Without Secure Boot

| Gap | Compensating Control |
| --- | --- |
| No signature verification of firmware | Restrict who can reach the update interface (firewall allow-list, jump host, management VLAN); control engineering workstations; verify supplier images before use; monitor firmware transfer protocols |
| No anti-rollback | Procedural controls and monitoring for version changes; version inventory with alerts on downgrades |
| Debug ports open | Physical security, tamper seals, locked cabinets, port covers or epoxy where appropriate |
| No attestation | Periodic out-of-band checks for critical devices; logic hash comparison; behavior monitoring |
| Unsigned configuration and logic | Offline baseline backups, hash comparison, change detection through network monitoring, engineering software audit logs |
| Hardware key mode switch absent | Physical control of the device; restrict programming access |
| Unsupported or end-of-life firmware | Isolation in a dedicated zone, virtual patching, enhanced monitoring, replacement roadmap |

---

### Governance and Lifecycle

| Phase | Firmware Integrity Activities |
| --- | --- |
| **Procurement** | Require IEC 62443-4-2 CR 3.14 and CR 3.4 capabilities where relevant, signed firmware, secure update, SBOM, documented key management, vulnerability disclosure and support period commitments |
| **Receiving** | Verify tamper evidence, firmware hash and signature, version against order |
| **Staging** | Factory reset, load verified firmware, confirm secure boot is enabled, lock debug features, apply baseline |
| **Commissioning** | Record firmware version and hash in inventory, back up logic and configuration with hashes |
| **Operation** | Monitor firmware versions and transfers, apply supplier-qualified updates through MOC, run periodic integrity checks |
| **Incident response** | If firmware compromise is suspected: preserve evidence, compare against known-good images, reflash from verified media, and consider replacement of hardware where persistence cannot be ruled out |
| **Decommissioning** | Sanitize or destroy storage, revoke device certificates and credentials, record disposition |

Process elements:

- **Firmware repository** with access control, integrity hashes, and retention of previous versions (for controlled rollback procedures).
- **Management of Change (MOC)** integration for all firmware updates, including safety review.
- **Supplier contracts** that require signed releases, advisory timelines, SBOM, and end-of-life notifications.
- **Exception register** for devices that cannot meet requirements, with compensating controls and expiry dates.
- **Forensic readiness**: documented procedures and tools for acquiring firmware images from critical device types, and known-good reference images.

---

### Metrics

| Metric | Definition |
| --- | --- |
| Secure boot coverage | Devices with secure boot enabled divided by devices capable of it |
| Signed-update coverage | Devices updating through signature-verified paths divided by total devices |
| Firmware version visibility | Devices with known firmware version and hash divided by total devices |
| Firmware currency | Devices on supplier-supported, non-vulnerable versions divided by total |
| Unverified image installs | Count of firmware installs lacking recorded hash verification |
| Drift detections | Unplanned firmware or logic changes detected per period |
| Debug-lock compliance | Devices with debug interfaces locked divided by those supporting locking |
| Key-management findings | Open audit findings on signing infrastructure (supplier-reported where available) |

Coverage:

$$SBC = \frac{N_{secure\text{-}boot\text{-}enabled}}{N_{capable}} \times 100\%$$

Example: 180 of 240 capable switches and gateways have secure boot enabled, so $SBC = 75\%$. Track the 60 remaining devices as remediation items, since capability without enablement gives no protection.

---

### Common Pitfalls

- **Treating a hash as authentication.** A checksum posted next to the download protects only against accidental corruption.
- **Secure boot present but disabled** or running in a development lifecycle state that trusts test keys.
- **Open debug interfaces** (JTAG, UART, bootloader shell) that allow bypassing verification.
- **No anti-rollback**, allowing reinstallation of old vulnerable firmware that still carries a valid signature.
- **Verifying only the kernel but not the rootfs, bootloader environment, or configuration**, leaving unauthenticated components that execute code (a common design gap).
- **Mutable bootloader environment variables** that can redirect boot to unsigned images.
- **Shared or leaked signing keys** and keys stored on build servers or developer laptops.
- **Time-dependent boot verification** that fails when the real-time clock is wrong.
- **No recovery design**, causing devices to brick on a failed update or key rotation mistake.
- **Revocation without testing**, such as pushing UEFI dbx updates that prevent legacy recovery media or required drivers from loading.
- **Unauthenticated update interfaces** (open TFTP, web uploads without authentication) that allow image installation even if images are signed, enabling denial of service or exploitation of parser bugs.
- **Ignoring configuration and logic integrity** while focusing only on firmware.
- **Relying on vendor claims without verification**, for example assuming secure boot is active because the datasheet lists it.
- **Failing to inventory firmware versions**, so nobody knows which devices are exposed when an advisory appears.
- **Skipping functional safety review** when changing boot or update behavior on safety-related devices.
- **Neglecting host-class assets** (HMIs, engineering workstations) where UEFI and bootloader attacks apply and Secure Boot may be disabled for legacy compatibility.

---

### Implementation Methodology

1. **Inventory firmware**: record models, hardware revisions, firmware versions, bootloader versions, and secure boot capability for each asset.
2. **Classify by capability and criticality**: group devices into those with secure boot, those with signed updates only, and those with neither.
3. **Set requirements**: define minimum integrity requirements by zone and criticality, aligned with IEC 62443-3-3 and 4-2.
4. **Verify enablement**: confirm secure boot, debug locks, and signed-update enforcement are actually active, using vendor tools or configuration review.
5. **Establish a trusted firmware repository** and verification procedure for receiving.
6. **Integrate updates with patch management and MOC**: test in staging, back up, verify post-update version and hash, and update the inventory.
7. **Apply compensating controls** for devices lacking protection, and document exceptions.
8. **Monitor**: firmware transfer events, mode changes, version drift, and logic hash changes through network sensors and the SIEM.
9. **Prepare recovery**: known-good images, reflash procedures, spare devices, and forensic acquisition methods.
10. **Engage suppliers**: demand secure boot, signed updates, SBOMs, and documented key management in contracts, and include them in vendor assessments.
11. **Review regularly**: update requirements as devices, threats, and standards evolve.

---

### Practical Examples

#### Example 1: Verifying and Deploying a Switch Firmware Update

1. The supplier publishes a signed firmware image and security advisory. The security team downloads it through the supplier portal and checks the SHA-256 value and signature against the independently confirmed vendor key.
2. The image is loaded on a bench switch of the same model. The team confirms secure boot status after the update, validates VLAN, redundancy, and port security behavior, and records the image hash.
3. Under an approved MOC, the production switches are updated one at a time in a redundant ring, verifying ring recovery after each.
4. Inventory entries are updated with the new version, and the monitoring platform confirms no unexpected firmware transfers occurred elsewhere.

#### Example 2: Detecting an Unauthorized Controller Firmware Transfer

A network sensor observes a firmware-update protocol session from an unknown workstation to a PLC outside any maintenance window. The SIEM correlates this with a recent vendor VPN login, raises a high-severity alert, and the playbook directs the team to contact operations, suspend the session, compare the controller's firmware version and logic hash with the baseline, and preserve evidence. Because the PLC supports signed firmware only, the transfer is rejected by the device, but the attempt still reveals a compromised access path.

#### Example 3: Embedded Linux Gateway with Verified Boot

A protocol gateway uses a Boot ROM that verifies a signed U-Boot, which verifies a signed FIT image containing the kernel and device tree. The root filesystem is read-only and protected by dm-verity, with the root hash embedded in the signed boot image. Application updates use A/B slots with a health check and an anti-rollback counter. A failed update triggers automatic rollback and an alert. The vendor documentation lists the key hierarchy, and production units are shipped in a locked lifecycle state with JTAG disabled.

#### Example 4: Legacy PLC Without Secure Boot

The PLC accepts unsigned firmware over a proprietary engineering protocol and has no secure boot.

- Place it in a dedicated zone, allowing the engineering protocol only from a designated engineering workstation through the jump host.
- Keep the key switch in RUN and control cabinet access.
- Configure network monitoring to alert on firmware-transfer function codes and on any new source communicating with the PLC.
- Compare logic hash and firmware version on a schedule against the baseline.
- Record a time-limited risk exception and plan replacement with a device supporting signed firmware.

#### Example 5: UEFI Secure Boot on an Engineering Workstation

An engineering workstation had Secure Boot disabled to run legacy tools. The team confirms vendor compatibility, enables Secure Boot with a UEFI administrator password, enables TPM-backed disk encryption, restricts boot media, and applies the OEM's signed UEFI update. Compliance checks (`Confirm-SecureBootUEFI`, TPM status) are added to the baseline scan. A test of recovery procedures confirms that technicians can still restore the system using approved media.

---

### Emerging Trends

- **Regulation and procurement drivers**: the EU Cyber Resilience Act, CISA Secure by Design principles, and IEC 62443-4-2 certification are pushing suppliers toward secure boot, signed updates, and SBOM delivery as baseline expectations.
- **Hardware-rooted identity and attestation** (DICE, IEEE 802.1AR IDevID) linking firmware state to network access decisions.
- **SUIT, TUF, and Uptane-style update frameworks** adapted to industrial fleets for resilient, multi-signer update metadata.
- **Reproducible builds and signed build provenance** (SLSA-style) to detect compromised build pipelines.
- **Memory-safe languages (Rust) and hardened toolchains** in firmware to reduce exploitable bugs that secure boot cannot prevent.
- **Post-quantum and hash-based signature adoption** in firmware signing for long-lived devices. [Speculation]
- **Runtime integrity and control-flow protection** (hardware features such as pointer authentication and memory tagging) on newer embedded processors.
- **Firmware analysis at scale**: automated SBOM extraction and binary analysis for received images, integrated with vulnerability management.
- **Confidential computing and TEEs at the edge** for isolating sensitive control logic. [Unverified] Industrial adoption remains early.

**Conclusion**

Firmware integrity and secure boot establish and preserve trust in the code that actually controls physical processes. A robust design anchors verification in an immutable root of trust, chains signature checks through each boot stage, binds images to devices and versions with anti-rollback protection, secures the update path with authenticated, atomic, recoverable mechanisms, and protects signing keys through hardware-backed, audited key management. Asset owners extend this protection by verifying firmware at receiving, confirming that secure boot and debug locks are enabled, monitoring firmware transfers and logic changes, maintaining known-good baselines, and preparing recovery procedures. Because much installed OT equipment lacks these features, compensating controls such as segmentation, restricted engineering access, physical security, and integrity monitoring remain essential, and supplier requirements in procurement drive long-term improvement.

**Related Topics**

- Secure device onboarding and hardening
- IEEE 802.1AR device identity, TPM, and DICE
- Remote attestation (IETF RATS) and trusted computing
- UEFI Secure Boot key management and dbx revocation
- Software Bill of Materials (SBOM), VEX, and firmware composition analysis
- SUIT, TUF, and Uptane secure update frameworks
- IEC 62443-4-1 and 4-2 component security requirements
- Patch and vulnerability management in OT
- PLC logic and configuration integrity monitoring
- Supply chain security and secure software development lifecycle
- Hardware security modules and code-signing infrastructure
- Post-quantum cryptography and hash-based signatures for firmware