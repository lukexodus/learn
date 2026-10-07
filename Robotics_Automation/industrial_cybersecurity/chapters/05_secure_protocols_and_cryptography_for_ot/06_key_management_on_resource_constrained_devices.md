## Key Management on Resource-Constrained Devices

### Overview

Key management encompasses the generation, distribution, storage, use, rotation, and revocation of cryptographic keys across a system's lifecycle. In operational technology (OT) environments, this problem is compounded by devices — programmable logic controllers (PLCs), remote terminal units (RTUs), smart sensors, and intelligent electronic devices (IEDs) — that operate under severe constraints on compute power, memory, energy, and physical accessibility. A key management scheme designed for enterprise IT (relying on hardware security modules, abundant CPU cycles, and reliable network connectivity) frequently cannot be ported directly onto a field device with a few hundred kilobytes of RAM and an 8- or 32-bit microcontroller.

### Constraints Specific to OT Devices

**Key Points**

- **Compute constraints**: Many field devices use low-power microcontrollers (e.g., ARM Cortex-M0/M3, 8-bit AVR) without hardware acceleration for asymmetric cryptography. RSA-2048 key generation or ECDH key agreement can take seconds to tens of seconds on such hardware, which may be unacceptable for real-time control loops.
- **Memory constraints**: RAM budgets as low as 8–64 KB and flash storage in the hundreds of KB limit the size of certificate chains, key stores, and cryptographic libraries that can be resident.
- **Energy constraints**: Battery-powered or energy-harvesting sensors (common in wireless sensor networks monitoring pipelines or substations) cannot afford the energy cost of frequent asymmetric operations or long radio transmissions for key exchange.
- **Physical accessibility**: Field devices are often installed in remote, unmonitored, or physically exposed locations (substations, pump stations, pipeline right-of-ways), increasing exposure to physical tampering, side-channel attacks, and key extraction attempts.
- **Long deployment lifetimes**: OT devices commonly remain in service for 10–20+ years, far exceeding typical IT refresh cycles, meaning key management schemes must anticipate algorithm deprecation and long-term key compromise risk.
- **Limited connectivity**: Devices may be air-gapped, on low-bandwidth serial links (Modbus, DNP3 over RS-485), or only intermittently reachable, complicating online key distribution and revocation.

### Cryptographic Primitive Selection for Constrained Devices

Selecting appropriate primitives is the first key-management decision, since it determines feasible key sizes and operation costs.

**Symmetric cryptography** (AES-128/256, ChaCha20) is computationally cheap and well-suited to constrained hardware, but requires the "key distribution problem" to be solved by some other means, since both parties must share the same secret.

**Asymmetric cryptography** solves distribution and enables digital signatures, but is expensive. Elliptic Curve Cryptography (ECC) is generally preferred over RSA in constrained environments because it achieves equivalent security strength with much smaller keys: a 256-bit ECC key offers security comparable to a 3072-bit RSA key. Curves such as Curve25519 (for key exchange, via X25519) and Ed25519 (for signatures) are widely recommended in constrained-device standards because they combine small key/signature sizes with efficient constant-time implementations that resist certain side-channel attacks.

**Lightweight cryptography**: NIST concluded a dedicated Lightweight Cryptography competition and selected the **Ascon** family (Ascon-128 AEAD and Ascon-Hash) as the standard for lightweight authenticated encryption, targeting exactly this class of constrained device. [Unverified: confirm current NIST publication status for Ascon (SP 800-232) at time of implementation, as standards finalization dates can shift.]

| Primitive class | Example | Relative cost on constrained MCU | Typical OT use |
| --- | --- | --- | --- |
| Symmetric block cipher | AES-128 | Low (often hardware-accelerated) | Bulk data/telemetry encryption |
| Lightweight AEAD | Ascon-128 | Very low | Sensor-to-gateway links |
| ECC key exchange | X25519 | Moderate | Session key establishment |
| ECC signature | Ed25519 | Moderate | Firmware/config authentication |
| RSA | RSA-2048 | High | Generally avoided on constrained nodes |

### Key Generation on Constrained Devices

**Key Points**

- True randomness is foundational: a key generated from a weak or predictable seed is trivially attackable regardless of algorithm strength.
- Constrained devices frequently lack a dedicated hardware random number generator (RNG) and may fall back on low-entropy sources (uninitialized RAM, boot time, ADC noise) that produce biased or predictable output.
- Best practice is a hardware True Random Number Generator (TRNG) seeded by a physical entropy source (thermal noise, ring oscillator jitter), whitened via a cryptographic post-processing function (e.g., a hash-based extractor), feeding a Deterministic Random Bit Generator (DRBG) such as CTR_DRBG (NIST SP 800-90A) for bulk output.
- Where device-level key generation cannot be trusted (e.g., no TRNG present), keys are instead generated in a trusted external system (a secure provisioning station or Hardware Security Module) and injected during manufacturing or commissioning — this shifts risk to the provisioning process, which then requires its own physical and procedural security controls.

**Example** — CTR_DRBG-style generation flow (pseudocode; illustrates architecture, not a drop-in library):



```
entropy = trng_read_raw_noise()
seed = sha256(entropy || device_serial || counter)
drbg = ctr_drbg_instantiate(seed, aes128_ctx)
key_material = drbg.generate(32 bytes)   # e.g., an AES-256 key
```

### Key Storage: The Root-of-Trust Problem

The central storage challenge is protecting keys at rest when an attacker may gain physical access to the device.

**Options, from weakest to strongest:**

1. **Plaintext in flash/EEPROM** — no protection; any attacker with flash-read access (via JTAG, chip-off, or bus sniffing) recovers the key directly. Common in legacy and low-cost OT devices, and a frequent finding in ICS security assessments.
2. **Obfuscated storage** — keys XORed with a device-derived value or split across memory regions. Provides only marginal resistance; considered security-by-obscurity and not a substitute for hardware protection.
3. **Secure element / Trusted Platform Module (TPM)** — a physically separate, tamper-resistant chip that generates and stores keys internally, never exposing private key material outside its boundary; cryptographic operations (signing, key derivation) are requested via an API and performed inside the secure element. Adds bill-of-materials (BOM) cost and board space, which matters at scale for cost-sensitive sensor deployments.
4. **Trusted Execution Environment (TEE)**, such as Arm TrustZone-M for Cortex-M microcontrollers, partitions the MCU itself into a "Secure World" and "Non-Secure World" in hardware, allowing key storage and cryptographic operations to run isolated from the main application firmware without a separate physical chip.
5. **Physically Unclonable Function (PUF)** — derives a device-unique key from manufacturing-induced physical variations in silicon (e.g., SRAM power-up states) that are unique and difficult to replicate per chip. The key is never stored persistently in a readable form; it is regenerated on each boot from the physical characteristic plus error-correction data, which reduces exposure but requires fuzzy extractor logic to correct bit-level noise. [Inference: PUF-based schemes are an active research and early-deployment area; maturity varies significantly by vendor and PUF type.]

**Example** — key derivation using a PUF plus fuzzy extractor (conceptual):



```
puf_response = read_sram_power_on_state()          # noisy, device-unique
helper_data = fuzzy_extractor_gen(puf_response)     # generated once, stored non-secret
# On each subsequent boot:
puf_response_new = read_sram_power_on_state()       # slightly noisy each time
device_key = fuzzy_extractor_rep(puf_response_new, helper_data)  # reconstructs same key
```

### Key Distribution and Establishment

Distributing keys to constrained devices, especially over low-bandwidth or intermittently connected OT networks, requires balancing security against overhead.

**Pre-shared keys (PSK)**: Keys are provisioned during manufacturing or commissioning and never change over the air. Minimizes runtime cryptographic cost (no key-exchange protocol needed at all) but scales poorly — a compromised key requires physical device recall or field visit to replace, and unique per-device PSKs multiply the provisioning and backend storage burden.

**Key derivation from a master key**: A backend derives per-device keys from a master secret plus a device identifier, using a Key Derivation Function (KDF) such as HKDF. Reduces backend storage (the master key is stored once) but concentrates catastrophic risk: master key compromise exposes every derived device key.

**Public-key-based establishment**: Devices with sufficient headroom perform an authenticated Elliptic Curve Diffie-Hellman (ECDH) exchange, commonly wrapped in a lightweight handshake protocol, to establish a session key without transmitting the key itself over the network. DTLS (Datagram TLS) 1.2/1.3 with ECC cipher suites is the typical transport-layer mechanism where devices can afford it; **DTLS 1.3 removed several legacy cipher negotiation paths present in 1.2**, reducing implementation attack surface but requiring updated stack support.

**Group keying schemes**: For broadcast/multicast scenarios common in wireless sensor mesh networks (e.g., in substation monitoring), group keys avoid the overhead of point-to-point key establishment with every peer, but a single compromised group member exposes traffic for the entire group and complicates revocation (the whole group must re-key).

### Key Rotation and Revocation

**Key Points**

- Key rotation limits the exposure window if a key is eventually compromised and limits the volume of ciphertext available to an attacker under a single key (relevant to certain cryptanalytic attacks that improve with more ciphertext samples).
- Constrained devices complicate rotation because: (a) asymmetric operations for re-keying are expensive, (b) devices may be offline for extended periods and miss rotation events, and (c) some legacy OT devices have no field-update mechanism at all, meaning the key is fixed for the device's operational life.
- Revocation is harder still in air-gapped or intermittently connected OT networks, since Certificate Revocation Lists (CRLs) or Online Certificate Status Protocol (OCSP) queries assume connectivity that field devices may not reliably have.
- A common mitigation is **short-lived certificates** issued during periodic maintenance windows rather than relying on real-time revocation checking — the certificate simply expires rather than needing an active revocation signal, shifting the trust model from "check if revoked" to "trust until expiry."
- **Rekeying strategy trade-off**: time-based rotation (e.g., every 90 days) is predictable and easy to schedule around maintenance windows, but does not respond to an active compromise between rotations; event-based rotation (on detected anomaly or suspected compromise) is more responsive but requires the reliable compromise-detection capability that OT environments often lack.

### Standards and Frameworks

- **IEC 62351** — the primary standards series for securing IEC 61850, IEC 60870-5, and related power-system communication protocols, with IEC 62351-9 specifically addressing key management for power system equipment, defining certificate-based authentication and key-update procedures suited to substation automation devices.
- **NIST SP 800-57** — general guidance on cryptographic key management, including recommended key lengths and cryptoperiods (the time span a key is authorized for use), applicable as a baseline framework that OT-specific standards build upon.
- **NIST SP 800-82** — Guide to Industrial Control Systems (ICS) Security, providing overall security architecture guidance including key-management considerations within the broader ICS security program context.
- **IEEE 1609.2** — while primarily developed for vehicular (V2X) communications, its certificate and key-management model (compact, ECC-based certificates for constrained embedded devices) is frequently referenced as a design pattern for other constrained-device domains, including some OT sensor deployments.

### Architecture Pattern: Gateway-Mediated Key Management

Because many field devices cannot perform full PKI operations themselves, a common OT architecture places a more capable **gateway** or **aggregator** device between the constrained sensor/actuator layer and the backend, handling the heavy cryptographic lifting on the sensors' behalf.

```mermaid
flowchart LR
    subgraph Field["Field Layer (constrained devices)"]
        S1[Sensor / RTU 1]
        S2[Sensor / RTU 2]
        S3[Sensor / RTU 3]
    end
    subgraph Edge["Edge Layer"]
        GW[Gateway / Aggregator<br/>Full PKI stack, TEE/Secure Element]
    end
    subgraph Backend["Backend"]
        CA[Certificate Authority /<br/>Key Management Server]
    end
    S1 -- "Lightweight AEAD,<br/>pre-shared/derived key" --> GW
    S2 -- "Lightweight AEAD,<br/>pre-shared/derived key" --> GW
    S3 -- "Lightweight AEAD,<br/>pre-shared/derived key" --> GW
    GW <-- "DTLS 1.2/1.3,<br/>X.509 certs, ECDH" --> CA
```

In this pattern, sensors use only symmetric, lightweight operations (AES or Ascon with pre-shared or KDF-derived keys) toward the gateway, while the gateway — which has more compute headroom and can house a secure element — performs the asymmetric handshake and certificate validation with the backend Certificate Authority. This confines the most expensive and complex cryptographic operations to the layer best equipped to handle them, at the cost of making the gateway a high-value target and a single point of failure for the segment it serves.

### Common Implementation Pitfalls

- **Hardcoded keys in firmware images**: shipping identical keys across an entire product line means a single extracted key (via firmware reverse-engineering or JTAG dump) compromises every deployed unit.
- **No secure boot chain**: without verifying firmware integrity at boot via a signature check anchored in a hardware root of trust, an attacker who can write to flash can replace firmware and exfiltrate keys directly, regardless of how well the keys are otherwise protected at rest.
- **Ignoring side-channel resistance**: naive implementations of AES or ECC can leak key bits through power consumption or timing variations; constant-time and power-analysis-resistant implementations are necessary when physical access to the device cannot be ruled out.
- **Treating key management as a one-time provisioning task**: failing to plan for rotation, algorithm migration (e.g., eventual move away from a deprecated curve or cipher), and end-of-life key destruction leaves long-lived OT deployments running outdated cryptography for years past its recommended cryptoperiod.

**Next Steps**

**Related Topics**

- Physically Unclonable Functions (PUFs) and fuzzy extractors in embedded security
- Secure boot and firmware signing chains for OT devices
- IEC 62351-9 certificate lifecycle management in substation automation
- DTLS 1.3 handshake profiles for constrained IoT/OT endpoints
- Hardware security modules (HSMs) vs. secure elements: architecture trade-offs
- Side-channel attack resistance in embedded cryptographic implementations
- Post-quantum cryptography migration planning for long-lifecycle OT devices