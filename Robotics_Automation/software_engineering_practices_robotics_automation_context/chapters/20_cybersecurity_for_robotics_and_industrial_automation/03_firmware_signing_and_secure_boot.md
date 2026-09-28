## Firmware Signing and Secure Boot


### Conceptual Overview

Firmware signing and secure boot address a foundational question that sits beneath every other security control covered in this material: how does a device know that the code it is about to execute is the code its manufacturer or operator actually intended to run, rather than something an attacker has substituted or modified? Without this assurance, every higher-layer security mechanism — authenticated communication, access control, encrypted data — rests on an unverified foundation, since an attacker who can replace firmware can simply disable or bypass those higher-layer controls entirely from within a compromised boot chain. This is why secure boot is frequently described as establishing a **hardware root of trust**: a foundational, difficult-to-tamper-with anchor point from which trust in everything the device subsequently loads and executes can be derived.

**Key Points**

- **Firmware signing** is the practice of cryptographically signing firmware images with a private key controlled by the manufacturer or a trusted authority, so that a verifier holding the corresponding public key can confirm both the firmware's authenticity (it was produced by the legitimate signer) and its integrity (it has not been altered since signing).
- **Secure boot** is the boot-time enforcement mechanism that uses this signature to gate execution: at each stage of the boot process, the currently-executing code verifies the signature of the next stage before transferring control to it, refusing to proceed if verification fails — a chained verification process commonly called the **chain of trust**.

### The Chain of Trust

```mermaid
flowchart TD
    A[Hardware Root of Trust:<br/>immutable boot ROM /<br/>fused public key] --> B{Verify Bootloader<br/>Stage 1 signature}
    B -->|Valid| C[Execute Bootloader Stage 1]
    B -->|Invalid| Z[Halt / recovery mode]
    C --> D{Verify Bootloader<br/>Stage 2 signature}
    D -->|Valid| E[Execute Bootloader Stage 2]
    D -->|Invalid| Z
    E --> F{Verify OS Kernel /<br/>RTOS image signature}
    F -->|Valid| G[Execute Kernel/RTOS]
    F -->|Invalid| Z
    G --> H{Verify Application<br/>firmware signature}
    H -->|Valid| I[Execute Application]
    H -->|Invalid| Z
```

**Key Points**

- The chain's security depends entirely on the **first link being immutable and hardware-anchored** — typically a public key or key hash burned into one-time-programmable fuses, or a boot ROM whose code cannot itself be modified after manufacturing — since if the very first verification step can be bypassed or its trusted key substituted, every subsequent signature check in the chain becomes meaningless regardless of how rigorously each later stage verifies the next.
- Each stage in the chain should verify **only the specific next stage it is responsible for launching**, with that verification itself implemented in code that was validated by the previous stage — this staged, incremental structure is what allows a chain of trust to extend from an immutable hardware anchor all the way up to application-level firmware without requiring the entire boot process to be a single, monolithic, unchangeable blob.

### Cryptographic Mechanics of Firmware Signing

```mermaid
flowchart LR
    A[Firmware binary] --> B[Hash function<br/>e.g. SHA-256]
    B --> C[Firmware digest]
    C --> D[Sign digest with<br/>manufacturer private key]
    D --> E[Digital signature]
    E --> F[Attached to or<br/>distributed alongside firmware]
    F --> G[Device: recompute digest,<br/>verify signature with<br/>embedded public key]
```

**Key Points**

- Signing operates on a **cryptographic hash of the firmware**, not the firmware itself, both because asymmetric signature algorithms are computationally impractical to apply directly to large binaries and because this separation allows the hash to be computed once and the (comparatively expensive) signature verification to be performed efficiently at boot time using only the public key and the received signature.
- The device-side public key used for verification must itself be protected from unauthorized modification — typically stored in one-time-programmable fuses, a dedicated secure element, or a TPM, rather than in ordinary rewritable flash memory alongside the firmware it is meant to verify, since a public key stored in the same writable location as the firmware provides no actual security benefit if an attacker can rewrite both together.

### Anti-Rollback Protection

**Key Points**

- Secure boot verifying that firmware is authentically signed does not, by itself, prevent an attacker from reinstalling an **older, legitimately-signed version** of firmware that contains a since-patched vulnerability — a valid signature from a prior version passes verification just as readily as the current version's signature, which is why **anti-rollback (version) protection** is a distinct and necessary complementary mechanism, typically implemented via a monotonic version counter stored in tamper-resistant hardware (fuses or secure element) that is checked and incremented alongside signature verification, rejecting any firmware image whose declared version is lower than the counter's current value.
- Anti-rollback protection introduces its own operational risk that must be deliberately managed: an incorrectly incremented version counter, or a legitimate need to roll back to an older version for a valid operational reason (a regression discovered post-update), can be permanently blocked by an overly rigid anti-rollback implementation — version counter management should be a deliberate part of the firmware release and signing process, not an incidental side effect.

### Secure Boot in Practice: Platform Examples

**Key Points**

- ARM-based platforms commonly implement secure boot via **ARM TrustZone** (a hardware-enforced separation between a "secure world" running trusted boot and security-sensitive code, and a "normal world" running the general-purpose OS and application code) combined with vendor-specific boot ROM verification of the first-stage bootloader.
- General-purpose embedded Linux platforms (relevant to Jetson-class or similar SBC-based robotics compute) typically layer **U-Boot** (or a vendor-specific first-stage loader) with signature verification, followed by kernel and initramfs signature verification, often integrated with **dm-verity** (a Linux kernel feature providing continuous, block-level integrity verification of the root filesystem at runtime, extending the chain of trust beyond the initial boot moment into ongoing filesystem integrity during operation) rather than only checking signatures once at boot time and then trusting the filesystem unconditionally thereafter.
- Microcontroller-class targets increasingly integrate secure boot directly into vendor silicon (e.g., STMicroelectronics' STM32 secure boot/secure firmware update features, or NXP's equivalent offerings), reducing the integration burden compared to assembling a chain of trust from more general-purpose building blocks, at the cost of tying the implementation more closely to that specific vendor's toolchain and key-provisioning workflow.

### Key Provisioning and Manufacturing-Time Considerations

**Key Points**

- The public key (or key hash) that anchors a device's hardware root of trust must be provisioned during manufacturing, before the device is ever deployed — this makes the manufacturing process itself a security-critical stage requiring its own access controls and audit trail, since an attacker able to influence key provisioning during manufacturing (substituting their own public key) could compromise the entire chain of trust for every unit produced with that substituted key, undetectable by any check performed after the fact.
- Organizations must decide, as an architectural choice made early and difficult to change later, whether every device shares the same root public key (simpler to manage, but a single compromised private signing key affects every deployed unit) or whether keys are provisioned per-device or per-batch (more complex key management infrastructure, but substantially limiting the blast radius of any single key compromise) — this tradeoff mirrors, at the firmware-signing layer, the same fleet-wide-versus-per-unit tradeoff that appears in device identity and certificate provisioning for secure communication.

```mermaid
flowchart TD
    A[Signing key compromise] --> B{Key provisioning model?}
    B -->|Single shared root key<br/>across entire fleet| C[Entire fleet's<br/>secure boot compromised]
    B -->|Per-device or<br/>per-batch keys| D[Only affected<br/>device/batch compromised]
```

### Secure Firmware Updates: Extending the Chain of Trust to Field Updates

**Key Points**

- Secure boot addresses what runs at power-on, but a complete secure firmware lifecycle must also protect the **update process** itself — a new firmware image delivered over the air or via physical connection must be signature-verified before being written to persistent storage, and ideally before being marked as the active boot image, so that a compromised or corrupted update cannot itself become a persistent foothold that secure boot would otherwise have rejected had it been present at initial manufacture.
- **A/B (dual-bank) update architectures**, where a device maintains two firmware partitions and updates the inactive one while continuing to run from the currently-active one, combined with a **fallback mechanism** that reverts to the previous known-good partition if the newly-updated image fails to boot or fails a post-update health check, provide resilience against a failed or interrupted update leaving a device unbootable — a meaningful operational concern for field-deployed robots where an unbootable unit may require costly physical recovery, connecting this practice directly to the staged-rollout and rollback principles covered under remote diagnostics and deployment practice.

### Common Pitfalls

- **Storing the verification public key in the same writable storage as the firmware it verifies**: if an attacker with write access to flash memory can modify both the firmware and the public key used to verify it, the signature check provides no actual security guarantee — the public key anchor must reside in genuinely tamper-resistant, ideally one-time-programmable, hardware.
- **Secure boot without anti-rollback protection**: verifying only that firmware carries a valid signature, without also enforcing a monotonically increasing version requirement, leaves a device vulnerable to being downgraded to an older, legitimately-signed but since-patched-vulnerable firmware version.
- **Treating secure boot as sufficient without runtime integrity protection**: verifying firmware and OS image signatures only at the moment of boot, with no subsequent mechanism (such as dm-verity) to detect tampering with the filesystem during operation, leaves a gap where a runtime exploit could modify persistent storage in a way that survives and goes undetected across a reboot, if the modified content happens to reside outside what the initial boot-time check covers.
- **Single shared signing key across an entire fleet with no compromise containment plan**: a simplified key management approach using one root key for all units creates a single point of failure whose compromise cannot be contained to a subset of the fleet, and for which there may be no practical remediation path short of recalling or physically re-provisioning every deployed unit.
- **Insecure manufacturing-time key provisioning process**: inadequate access control or audit trail during the manufacturing stage where root keys are provisioned undermines the entire chain of trust in a way that cannot be detected or corrected by any subsequent security control, since the compromise occurs before the device's operational life even begins.
- **No fallback mechanism for failed firmware updates**: an update process that writes new firmware directly over the only bootable image, without an A/B partition scheme or equivalent rollback capability, risks bricking a device if the update is corrupted, interrupted, or itself contains a boot-blocking defect — particularly costly for field-deployed robotics where physical recovery access may be limited or expensive.

**Related Topics**

- ARM TrustZone architecture and secure/normal world separation in embedded platforms
- dm-verity and runtime filesystem integrity verification for embedded Linux
- A/B partition update schemes and automated rollback health-check design
- Hardware security module (HSM) usage for manufacturing-time signing key protection
- Post-quantum signature algorithm migration considerations for long-lifecycle embedded devices