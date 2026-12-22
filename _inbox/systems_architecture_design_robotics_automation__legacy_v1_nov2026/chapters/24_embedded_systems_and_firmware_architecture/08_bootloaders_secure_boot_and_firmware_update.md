## Bootloaders, Secure Boot and Firmware Update


### Scope and Architectural Role

A robot or automation controller deployed in the field must be able to start reliably, prove that the code it is about to run is authentic, and accept new firmware without risk of bricking the device or admitting malicious code. Three tightly coupled mechanisms provide this:

| Mechanism | Primary job | Failure it prevents |
| --- | --- | --- |
| **Bootloader** | Initialize minimal hardware, select an image, hand over control, and optionally receive new images | Device that cannot start or cannot be updated |
| **Secure boot** | Verify authenticity and integrity of each stage before executing it, anchored in an immutable root of trust | Execution of tampered, counterfeit, or corrupted firmware |
| **Firmware update (DFU/OTA)** | Deliver, stage, verify, install, and confirm new images with rollback | Bricked devices after interrupted or faulty updates, and unauthorized downgrades |

**Key Points**

- The **root of trust** must be immutable (mask ROM, one-time-programmable fuses, or hardware-locked flash). Every later trust decision derives from it.
- Security properties compose by chaining: each stage verifies the next before transferring control (a **chain of trust**).
- Update safety (never brick) and update security (never run untrusted code) are separate requirements. A design must satisfy both, and they sometimes pull against each other (for example rollback for safety versus anti-rollback for security).
- Update atomicity depends on *power-fail-safe state transitions*, not on the update succeeding. Assume power loss at every instruction.
- In robotics, an update also changes physical behavior. Update policy must therefore be gated by the machine's safety state (stationary, actuators de-energized, battery above a threshold).
- Capabilities, register names, and key-management features differ across devices and vendors. Verify against the target's reference manual and the version of any bootloader library used.

### Foundational Concepts

- **Boot ROM:** immutable code in the SoC/MCU executed first after reset. Selects the boot source and, on secure parts, may verify the first mutable stage.
- **First-stage bootloader (FSBL / immutable bootloader):** small, rarely updated code that verifies and launches the next stage. Frequently the root-of-trust extension.
- **Second-stage bootloader / application bootloader:** richer logic (image selection, update handling, recovery) that verifies and launches the application.
- **Application image:** the operational firmware, including an image header or trailer carrying metadata.
- **Root of Trust (RoT):** the minimal set of hardware and code that is trusted unconditionally (public-key hash in fuses, boot ROM, secure element).
- **Chain of Trust:** each stage cryptographically verifies the next before execution.
- **Measured boot:** each stage *measures* (hashes) the next and records the digest in a protected register or TPM-style log, enabling later attestation, as opposed to *verified boot*, which enforces policy at boot time.
- **DFU (Device Firmware Update):** a mechanism (USB DFU, UART, CAN, JTAG-less serial) to load new firmware locally. **OTA (Over-The-Air):** remote delivery through a network.
- **A/B (dual-slot) update:** two image slots, where one runs while the other is written. **Swap update:** the bootloader exchanges slot contents. **Single-slot / in-place update:** the bootloader overwrites the application and therefore cannot offer rollback without external storage.
- **Anti-rollback (downgrade protection):** a monotonic counter prevents installing older, potentially vulnerable images.
- **Provisioning:** injecting per-device secrets, identities, and public keys during manufacture.

### Boot Flow Architecture

```mermaid
flowchart TD
    RST["Power-on / reset"] --> ROM["Boot ROM (immutable)"]
    ROM --> RKEY{"Public key hash in fuses/OTP?"}
    RKEY -- "no (open device)" --> OPEN["Policy: development mode or reject (device-dependent)"]
    RKEY -- "yes" --> V1["Verify FSBL signature / hash"]
    V1 -- "fail" --> HALT1["Recovery boot source or halt"]
    V1 -- "pass" --> FSBL["First-stage bootloader"]
    FSBL --> SEL["Select slot (A/B) from metadata"]
    SEL --> V2["Verify application: header, version, signature, hash"]
    V2 -- "fail" --> ALT["Try alternate slot or enter recovery"]
    V2 -- "pass" --> AR{"Version >= anti-rollback counter?"}
    AR -- "no" --> ALT
    AR -- "yes" --> HAND["Configure vector table, stack, MPU; jump to app"]
    HAND --> APP["Application runs"]
    APP --> CONF{"Self-test passed, image confirmed?"}
    CONF -- "yes" --> OK["Mark image permanent; advance rollback counter if policy requires"]
    CONF -- "no / watchdog reset" --> REV["Bootloader reverts to previous slot"]
```

Design implications:

1. The verification step must occur **after the image is fully in place and immutable** with respect to the entity that could modify it (TOCTOU hazard). Verify from the memory that will execute, or from a copy that no untrusted bus master can modify.
2. A failed verification must lead to a **defined recovery path**, never to executing the unverified image.
3. Hand-over must put the processor in a clean, documented state: interrupts masked, peripherals quiesced, caches handled, vector table pointing at the new image, and any secrets in RAM erased.

### Bootloader Design

#### Responsibilities and Minimalism

A bootloader should do as little as possible, because it is hard to update and its defects persist for the product lifetime. Typical duties:

1. Minimal clock and memory initialization
2. Image discovery and selection
3. Image verification (integrity, authenticity, version policy)
4. Update reception and installation (if hosted in the bootloader)
5. Recovery mode when no valid image exists
6. Jump to the application

Exclude from the bootloader: application logic, large protocol stacks, dynamic memory, and anything that expands the attack surface. Where a full network stack is needed for OTA, a common architecture places download logic in the *application* (which is updatable) and keeps the bootloader to staging verification and installation only.

#### Flash Memory Layout

```mermaid
flowchart LR
    subgraph FL["Internal flash (example partitioning)"]
        BL["Bootloader (write-protected)"]
        META["Boot metadata / swap state (2 copies)"]
        SA["Slot A: image header + application"]
        SB["Slot B: image header + application (staging)"]
        PAR["Parameter store"]
        SCR["Scratch (swap only)"]
    end
    BL --> META --> SA --> SB --> SCR --> PAR
```

| Region | Size guidance | Notes |
| --- | --- | --- |
| **Bootloader** | As small as feasible | Align to erase-sector boundaries. Apply hardware write-protection or lock bits after provisioning, where the device supports it |
| **Boot metadata** | One or two sectors | Records active slot, trial or confirmed flags, attempt counters. Use redundant copies with CRC and sequence numbers |
| **Slots** | Equal size, each aligned to sector boundaries | Slot size must hold the largest future image, plus a header, plus trailer |
| **Scratch** | Required by swap-with-scratch designs | Sized for the swap granularity |
| **Parameters** | Separate from slots | Updates must not erase calibration or configuration |

Memory arithmetic for dual-slot designs: if the device has total flash $F$, bootloader $B$, metadata $M$, and parameters $P$, each slot can be at most:

$$S_{slot} = \left\lfloor \frac{F - B - M - P - S_{scratch}}{2 \cdot S_{sector}} \right\rfloor \cdot S_{sector}$$

where $S_{sector}$ is the erase granularity, and the slot size is rounded down to whole sectors. Dual-slot designs halve usable application flash. Devices with tight flash use a **compressed, delta, or single-slot with external storage** strategy (see update strategies below).

#### Vector Table Relocation and Jump

On Cortex-M, the bootloader transfers control by loading the application's initial stack pointer and reset vector, relocating the vector table, and branching.

```c
#include <stdint.h>

typedef void (*entry_fn)(void);

__attribute__((noreturn))
void boot_jump(uint32_t app_base)
{
    const uint32_t *vt = (const uint32_t *)app_base;
    uint32_t msp   = vt[0];
    uint32_t reset = vt[1];

    /* Sanity: stack pointer must point into RAM, reset vector into the app slot with Thumb bit set */
    if (!ram_contains(msp) || !slot_contains(reset & ~1U) || !(reset & 1U)) {
        boot_fatal(BOOT_ERR_BAD_VECTOR);
    }

    __disable_irq();
    SysTick->CTRL = 0U;                       /* stop bootloader timers */
    for (uint32_t i = 0; i < 8U; i++) {       /* clear pending and enabled NVIC IRQs (size is device-specific) */
        NVIC->ICER[i] = 0xFFFFFFFFU;
        NVIC->ICPR[i] = 0xFFFFFFFFU;
    }
    peripherals_quiesce();                    /* DMA stop, clocks off, GPIO safe state */
    secrets_wipe();                           /* clear keys and scratch buffers in RAM */

    SCB->VTOR = app_base;                     /* relocate vector table (alignment is device-specific) */
    __set_MSP(msp);
    __DSB(); __ISB();
    ((entry_fn)reset)();
    for (;;) { }
}
```

The application's linker script must place its vector table at the slot base (plus any header offset), and the application's startup code must not assume it is at address zero.

**Hand-off rules:**

- Disable or reset any peripheral or DMA the bootloader used, so stale transfers cannot corrupt the application.
- Invalidate or clean caches before jumping on cached cores, since the application region may have been written through the data path.
- Keep **robot actuators in a safe, de-energized state** across the jump. The bootloader must not leave PWM outputs, brakes, or gate drivers in an undefined state.

#### Image Header Format

A self-describing header lets the bootloader validate and select images without parsing the executable.

```c
#define IMG_MAGIC 0x42544C44U      /* project-defined */

typedef struct __attribute__((packed)) {
    uint32_t magic;           /* IMG_MAGIC */
    uint16_t header_version;  /* schema version of this header */
    uint16_t header_size;
    uint32_t image_size;      /* bytes of payload following the header */
    uint32_t load_addr;       /* execution address (XIP) or RAM load address */
    struct { uint8_t major, minor; uint16_t patch; uint32_t build; } version;
    uint32_t security_counter;/* monotonic anti-rollback value */
    uint32_t hw_compat_id;    /* board / hardware revision this image supports */
    uint8_t  payload_hash[32];/* SHA-256 over payload */
    uint8_t  signature[64];   /* e.g. Ed25519, or ECDSA P-256 r||s over header (minus signature) + hash */
    uint32_t header_crc;      /* optional quick integrity check; NOT a security control */
} image_header_t;
```

A CRC detects accidental corruption only. Authenticity requires a digital signature or MAC. Do not treat a CRC match as evidence of authenticity.

### Secure Boot

#### Threat Model

Define adversaries before choosing mechanisms:

| Adversary capability | Example attack | Primary mitigations |
| --- | --- | --- |
| **Remote network attacker** | Push malicious firmware via OTA channel | Signed images, authenticated transport, anti-rollback |
| **Local physical attacker with ports** | Flash via debug port or UART bootloader | Debug lock (readout protection), authenticated DFU, disabled ROM bootloader |
| **Supply-chain attacker** | Substitute counterfeit firmware at manufacturing or distribution | Signature verification rooted in fuses, secure provisioning, signing-key custody |
| **Fault-injection attacker** | Voltage or clock glitching to skip the verification branch | Redundant checks, randomized delays, glitch detectors (device-dependent) |
| **Side-channel attacker** | Extract keys from power or EM traces | Hardware crypto with side-channel resistance, avoiding key-dependent timing |
| **Insider / key compromise** | Leaked signing key | Offline HSM key storage, key rotation, revocation mechanism |
| **Downgrade attacker** | Reinstall an old image with a known vulnerability | Monotonic counters and minimum-version policy |

Secure boot does not by itself protect against vulnerabilities in the (signed) firmware, runtime memory corruption, or a compromised build pipeline. It ensures only *authorized* code runs.

#### Cryptographic Building Blocks

| Primitive | Role | Practical notes |
| --- | --- | --- |
| **Cryptographic hash (SHA-256, SHA-384/512, SHA-3)** | Image digest | Hardware hash engines speed verification |
| **Digital signature (ECDSA P-256, Ed25519, RSA-2048/3072)** | Authenticity of images | Asymmetric: the device holds only the public key. ECDSA requires a good nonce source at *signing* time only. Ed25519 has deterministic signatures. Signature algorithm availability depends on the bootloader library and hardware |
| **HMAC / CMAC** | Authentication with a shared symmetric key | Every device holds a secret that could forge images, so compromise of one device may compromise the fleet unless keys are per-device |
| **AES-GCM / AES-CTR + MAC** | Image confidentiality plus authenticity | Protects intellectual property in transit and at rest. Encryption alone provides no authenticity |
| **KDF (HKDF)** | Derive per-device or per-purpose keys from a root | Avoids reusing a single key across purposes |
| **TRNG / DRBG** | Entropy for nonces and keys | Must be validated on the target. Poor entropy undermines key generation and ECDSA signing |
| **Post-quantum signatures (LMS/HSS, XMSS, ML-DSA)** | Quantum-resistant verification | Hash-based signatures (LMS/XMSS) are stateful and suit firmware signing for long-lived devices. Verify standards status and library support for the target |

Digest and signature relationship, where $H$ is the hash function, $\text{Sign}_{sk}$ signing with the private key, and $\text{Verify}_{pk}$ verification with the public key:

$$\sigma = \text{Sign}_{sk}\big(H(\text{header} \,\|\, H(\text{payload}))\big), \qquad \text{accept} \iff \text{Verify}_{pk}\big(\sigma,\, H(\text{header} \,\|\, H(\text{payload}))\big)$$

The signature must cover the **header** (version, security counter, hardware ID, load address) and not only the payload, otherwise an attacker can alter metadata (for example the version or load address) without invalidating the signature.

#### Root of Trust and Key Storage

| Option | Description | Considerations |
| --- | --- | --- |
| **Boot ROM + OTP/fuse key hash** | Public-key hash burned into fuses. ROM verifies the first stage | Strongest common anchor. Irreversible, so provisioning errors are permanent |
| **Write-protected bootloader flash** | Bootloader sector locked by option bytes. Public key embedded in it | Locking mechanisms vary and some can be reversed by a mass erase if debug is open. Verify the device's protection levels |
| **Secure element / TPM (external)** | Dedicated tamper-resistant chip stores keys and performs verification or attestation | Adds BOM cost and bus attack surface. Strong key protection |
| **TrustZone-M / secure world (ARMv8-M)** | Secure partition holds keys and the update service, isolated from the non-secure application | Requires careful secure/non-secure interface design. Arm's reference is Trusted Firmware-M (TF-M). Verify the version and platform support |
| **Hardware key manager / PUF** | Device-unique key derived from silicon characteristics | Availability and recovery behavior are device-specific |

**Key hierarchy practice:**

- **Root signing key:** kept offline (ideally in an HSM, with split custody). Used only to sign intermediate keys.
- **Intermediate/release signing keys:** used for routine image signing. Compromise is limited and can be revoked.
- **Device public-key slots:** devices may store multiple key hashes (for rotation and revocation). Understand the device's revocation semantics, since some fuse schemes support revoking a slot irreversibly.
- **Build-pipeline signing:** performed in a controlled environment (HSM-backed signing service, with audit logging). Do not store private keys in repositories or on developer machines.

#### Verification Implementation Pattern

```c
typedef enum { VERIFY_OK = 0, VERIFY_BAD_MAGIC, VERIFY_BAD_SIZE, VERIFY_BAD_HW,
               VERIFY_ROLLBACK, VERIFY_BAD_HASH, VERIFY_BAD_SIG } verify_t;

verify_t verify_image(const image_header_t *h, const uint8_t *payload,
                      const uint8_t pubkey[32], uint32_t min_counter)
{
    if (h->magic != IMG_MAGIC)                       return VERIFY_BAD_MAGIC;
    if (h->image_size == 0 || h->image_size > SLOT_PAYLOAD_MAX)
                                                     return VERIFY_BAD_SIZE;
    if (h->hw_compat_id != BOARD_HW_ID)              return VERIFY_BAD_HW;
    if (h->security_counter < min_counter)           return VERIFY_ROLLBACK;

    uint8_t digest[32];
    sha256(payload, h->image_size, digest);          /* hardware engine where available */
    if (ct_memcmp(digest, h->payload_hash, 32) != 0) return VERIFY_BAD_HASH;

    /* Signature covers header (excluding the signature and crc fields) and payload hash */
    if (!ed25519_verify(h->signature, header_signed_bytes(h), header_signed_len(h), pubkey))
                                                     return VERIFY_BAD_SIG;
    return VERIFY_OK;
}
```

Implementation rules:

1. **Bounds-check every header field before use.** Lengths and offsets come from untrusted data until the signature is verified, and parsing code is attack surface.
2. **Constant-time comparison** (`ct_memcmp`) for digests and MACs.
3. **Verify, then use, from the same immutable bytes.** Do not read a field, verify, and then re-read it from writable memory.
4. **Fail closed.** Any unexpected return value or error is a rejection.
5. **Prefer a vetted library** (for example mbedTLS, wolfSSL, TinyCrypt, BearSSL, libsodium-derived implementations, or the vendor's hardware crypto driver) over a hand-written implementation. Confirm the license and the algorithm support.

#### Fault-Injection Hardening

Voltage or clock glitches can skip the instruction that tests a verification result. Mitigations (the strength achieved depends on the device and must be evaluated by specialists):

```c
/* Redundant, complementary check pattern (illustrative) */
#define OK_A  0x5AA5C33CU
#define OK_B  0xA55A3CC3U

volatile uint32_t gate_a = 0U, gate_b = 0U;

if (verify_image(...) == VERIFY_OK) { gate_a = OK_A; }
random_delay();                                    /* timing decorrelation */
if (verify_image(...) == VERIFY_OK) { gate_b = OK_B; }   /* repeat the whole verification */

if (gate_a == OK_A && gate_b == OK_B && (gate_a ^ gate_b) == 0xFFFFFFFFU) {
    boot_jump(app_base);
}
boot_fatal(BOOT_ERR_VERIFY);
```

Additional measures: use hardware that offers glitch detectors, enable brownout resets at safe thresholds, do not leave debug interfaces open on production units, use control-flow integrity counters across the verification path, and treat unexpected resets during boot as a possible attack indicator (rate-limit retries). These mitigations raise attacker cost and do not provide guarantees.

#### Debug and Manufacturing Interface Lockdown

| Surface | Risk | Control |
| --- | --- | --- |
| **SWD/JTAG** | Read or write flash and RAM, bypass boot logic | Readout protection or debug lock, with authenticated debug re-enable where the device supports it |
| **ROM serial/USB bootloader** | Unauthenticated flashing | Disable via fuses or option bytes, or require signed images |
| **UART / CAN diagnostic commands** | Memory read/write primitives | Remove from production builds or authenticate sessions |
| **Test modes and manufacturing commands** | Backdoors left in production | Gate by fuse state, remove from release builds |

Some devices make readout-protection level changes **irreversible** or trigger a mass erase on downgrade. Test the protection workflow on sacrificial units first, and record procedures for failure analysis and RMA flows.

### Firmware Update Architecture

#### Update Pipeline

```mermaid
sequenceDiagram
    participant SRV as Update server / host tool
    participant APP as Application (update client)
    participant FLS as Staging slot / external flash
    participant BL as Bootloader
    participant SAFE as Safety supervisor
    SRV->>APP: manifest (version, hash, size, signature, constraints)
    APP->>APP: verify manifest signature, check version policy
    APP->>SAFE: request update permission (robot stationary, battery ok)
    SAFE-->>APP: granted
    loop chunks
        SRV->>APP: image chunk (+ per-chunk integrity)
        APP->>FLS: write to inactive slot
    end
    APP->>APP: verify full image hash and signature in staging
    APP->>BL: set boot metadata: "test image, 1 attempt"
    APP->>APP: safe-stop, reset
    BL->>BL: verify staged image, select it for trial boot
    BL->>FLS: (swap design) exchange slots, power-fail-safe
    BL->>APP: jump to new image
    APP->>APP: self-test (sensors, comms, actuators enabled only after checks)
    alt self-test passes
        APP->>BL: confirm image (mark permanent)
    else failure or watchdog reset
        BL->>BL: revert to previous slot at next boot
    end
```

#### Update Strategies

| Strategy | Mechanism | Rollback | Flash cost | Notes |
| --- | --- | --- | --- | --- |
| **A/B with execute-in-place (XIP) from either slot** | Two slots, each linked for its own address (or position-independent). Bootloader jumps to the selected slot | Yes (flip pointer) | $2\times$ app size | No data copying at boot. Requires position-independent code or per-slot builds |
| **Swap with scratch (MCUboot-style)** | Primary executes at fixed address. Bootloader swaps primary and secondary sector by sector with progress tracking | Yes (swap back) | $2\times$ app size + scratch | Single link address. Swap progress must be power-fail-safe |
| **Overwrite-only (upgrade-only)** | Bootloader copies secondary over primary and erases secondary | No | $2\times$ app size | Simplest. A bad image needs another update to recover |
| **Single slot with in-place update** | Bootloader reads the new image from external storage and overwrites the app | Only if the previous image is retained externally | $1\times$ internal + external staging | Window of vulnerability while overwriting. Needs external storage or a recovery path |
| **Staging in external flash** | New image downloaded to external SPI flash, verified, then installed | Possible with a backup copy | External flash size | Attack surface on the external bus. Encrypt or authenticate contents |
| **Delta / differential update** | Transmit only a patch against the installed image | Typically a rollback copy is still required | Smaller transfer, extra RAM or flash for patching | Patch application must verify base-image identity and resulting hash |
| **Compressed images** | Decompress while installing | As above | Reduced storage | Decompressor is attack surface. Bound output size |
| **Dual-bank hardware swap** | Device supports remapping banks in hardware | Yes | $2\times$ | Fast and simple where hardware supports it (device-specific) |

Choose based on flash budget, link-time constraints, transfer bandwidth (wireless links, CAN), and the cost of a field recovery visit.

#### Power-Fail-Safe Swap State Machine

Swap-based updates must resume correctly after power loss at any point. The bootloader records swap progress in a trailer written with atomic-enough steps.

```c
typedef struct {
    uint32_t magic;
    uint32_t seq;
    uint8_t  copy_done;      /* image_ok / swap_info encoded with erased-state-friendly flags */
    uint8_t  swap_type;      /* NONE, TEST, PERM, REVERT */
    uint16_t sector_progress;/* last fully swapped sector index */
    uint32_t crc;
} swap_state_t;

/* Illustrative swap loop: per sector, rotate (primary <-> scratch <-> secondary) with progress marks */
for (uint16_t i = st.sector_progress; i < n_sectors; i++) {
    copy_sector(SCRATCH, PRIMARY, i);         /* 1. save primary sector to scratch */
    erase_sector(PRIMARY, i);
    copy_sector(PRIMARY, SECONDARY, i);       /* 2. write new image sector into primary */
    erase_sector(SECONDARY, i);
    copy_sector(SECONDARY, SCRATCH, i);       /* 3. write old sector into secondary (enables revert) */
    st.sector_progress = i + 1U;
    swap_state_commit(&st);                   /* durable progress mark after each sector */
}
```

On reboot, the bootloader reads `swap_state_t` and resumes from `sector_progress`. A sector in an ambiguous state (interrupted between erase and write) is recoverable because its content still exists in either scratch or the other slot. Verify the recovery argument for the specific order of operations used. The exact ordering is where bugs hide, so exhaustively test power loss at every flash operation (see testing).

Most flash devices require programming in aligned words and allow bit transitions only from 1 to 0 without erase, which is why progress flags are encoded as bits that clear monotonically. Check write-granularity and re-programming rules for the device.

#### Trial Boot, Confirmation, and Rollback

```mermaid
stateDiagram-v2
    [*] --> Confirmed
    Confirmed --> Staged: new image verified in secondary slot
    Staged --> Trial: bootloader installs and boots (attempt_count = 1)
    Trial --> Confirmed: application self-test OK and calls confirm()
    Trial --> Reverting: reset before confirm / watchdog / attempts exhausted
    Reverting --> Confirmed: previous image restored and verified
    Reverting --> Recovery: previous image also invalid
    Recovery --> Staged: valid image delivered via recovery channel
```

Rules:

1. **The new image is on probation until it confirms itself.** Confirmation occurs only after the application has validated its critical functions (communication with the control network established, sensors responsive, safety checks passed).
2. **A reset or watchdog timeout during trial triggers revert**, with a bounded attempt counter so that a crash loop cannot continue indefinitely.
3. **Confirmation must not be automatic at boot.** The application calls an explicit `confirm()` after self-test. An automatic confirm defeats rollback.
4. **Recovery mode** (reachable if both slots are invalid) accepts a signed image through a minimal, authenticated channel (wired DFU with signature verification, not open access).

#### Anti-Rollback and Version Policy

```c
bool version_acceptable(const image_header_t *h, uint32_t hw_min_counter)
{
    /* Security counter increases only when a security fix is released; stored in OTP/fuses or a protected NV counter */
    return h->security_counter >= hw_min_counter;
}

void confirm_and_advance(const image_header_t *running)
{
    if (running->security_counter > nv_counter_read()) {
        nv_counter_advance(running->security_counter);     /* irreversible in hardware counters */
    }
}
```

Design tension: anti-rollback prevents attacker downgrades but also blocks legitimate emergency rollback to an older image if the new one is faulty *after confirmation*. Mitigation: advance the hardware counter only for security-relevant releases, and only after the new image is confirmed healthy (preferably after a longer soak period). Hardware counters are finite (a limited number of fuse bits), so budget the number of increments over the product lifetime.

### Update Transport and Delivery

| Concern | Guidance |
| --- | --- |
| **Channel authentication** | TLS 1.2/1.3 or DTLS with server (and ideally client) certificate authentication, or an equivalent authenticated channel for CAN/serial. Transport security supplements, and never replaces, image signatures |
| **Manifest** | A signed metadata document (version, size, hash, hardware compatibility, dependencies, minimum previous version, security counter, expiry). The IETF **SUIT** manifest (RFC 9124 architecture, and the SUIT manifest specification) is a standardized format. Verify the current RFC status |
| **Resumability** | Chunked download with offsets and per-chunk or running hash, so interrupted transfers resume without restarting |
| **Bandwidth constraints** | Compression and delta updates for low-rate links (LoRa, sub-GHz, CAN at 500 kbit/s). Compute transfer time and plan fragment sizes accordingly |
| **Fleet orchestration** | Staged rollouts (canary groups), health telemetry, automatic halt on elevated failure rates |
| **Update protocols** | Eclipse hawkBit, Mender, Uptane (automotive), LwM2M firmware object, and custom schemes. Match to operational and regulatory needs |
| **Replay and freshness** | Manifests carry version or timestamp. The device rejects stale manifests |
| **Denial-of-service resistance** | Rate-limit update attempts. Reject oversized images before downloading the whole file. Do not erase the running slot before the replacement verifies |

Transfer time estimate for an image of size $S$ bytes over a link with effective throughput $R$ bytes/s and overhead factor $\eta \ge 1$:

$$T_{transfer} \approx \eta \cdot \frac{S}{R}$$

For example, a 256 KiB image over a link with an effective 20 kB/s and $\eta = 1.2$ takes about $1.2 \times 262144 / 20000 \approx 15.7$ s. Real links add retransmission, handshake, and flash-write time (page programming can dominate), so measure end to end.

**Image encryption** (optional): encrypt the payload with a per-image symmetric key, wrapped for the target device or fleet, to protect proprietary algorithms in transit and at rest. Authenticate the *ciphertext and metadata* (encrypt-then-sign, or authenticated encryption), so tampering is detected before decryption output is trusted. Key distribution, device-unique keys, and the decryption-on-the-fly implementation within the bootloader increase complexity and attack surface. Decide whether confidentiality is a genuine requirement.

### Application-Side Update Client

**Example: chunked download into the inactive slot with running hash**

```c
typedef struct {
    uint32_t total, received;
    sha256_ctx_t hash;
    uint32_t flash_addr;       /* next write position in the inactive slot */
} fw_dl_t;

hal_status_t fw_dl_begin(fw_dl_t *d, const manifest_t *m)
{
    if (!manifest_verify(m, TRUSTED_PUBKEY))        return HAL_ERR_PARAM;
    if (m->size > SLOT_PAYLOAD_MAX)                 return HAL_ERR_PARAM;
    if (m->hw_compat_id != BOARD_HW_ID)             return HAL_ERR_PARAM;
    if (m->security_counter < nv_counter_read())    return HAL_ERR_PARAM;
    if (!safety_update_permitted())                 return HAL_ERR_BUSY;   /* robot stationary, battery ok */

    d->total = m->size; d->received = 0; d->flash_addr = INACTIVE_SLOT_BASE;
    sha256_init(&d->hash);
    return flash_erase_range(INACTIVE_SLOT_BASE, m->size);   /* never touches the running slot */
}

hal_status_t fw_dl_chunk(fw_dl_t *d, const uint8_t *buf, size_t n)
{
    if (d->received + n > d->total) return HAL_ERR_PARAM;      /* reject overlong data */
    sha256_update(&d->hash, buf, n);
    hal_status_t st = flash_program(d->flash_addr, buf, n);    /* handle alignment, verify read-back */
    if (st != HAL_OK) return st;
    d->flash_addr += (uint32_t)n; d->received += (uint32_t)n;
    return HAL_OK;
}

hal_status_t fw_dl_finish(fw_dl_t *d, const manifest_t *m)
{
    uint8_t digest[32];
    sha256_final(&d->hash, digest);
    if (d->received != d->total || ct_memcmp(digest, m->hash, 32) != 0) return HAL_ERR_IO;
    return boot_request_test_image();        /* sets metadata, then the caller performs a safe reset */
}
```

The final trust decision belongs to the **bootloader**, which re-verifies the staged image after reset. The application-level check is an early filter that avoids rebooting into a rejected image.

**Self-test and confirmation in the new image:**

```c
void post_update_selftest_and_confirm(void)
{
    if (!boot_is_trial_image()) return;

    bool ok = comms_link_up_within(5000)
           && imu_self_test()
           && motor_driver_fault_free()
           && estop_circuit_healthy();

    if (ok) {
        boot_confirm_image();          /* writes "permanent" flag in boot metadata */
    } else {
        fault_report(FAULT_UPDATE_SELFTEST, 0U);
        boot_request_revert();         /* or simply reset: bootloader reverts when unconfirmed */
        NVIC_SystemReset();
    }
}
```

### Robotics-Specific Update Considerations

| Concern | Guidance |
| --- | --- |
| **Physical safety during update** | Permit updates only when actuators are disabled, brakes engaged (or loads in a safe configuration), and the machine is stationary. Enforce in the bootloader and the update client, not only the UI |
| **Safe state across reset** | De-energize drivers and engage brakes before the reset. Gate-driver inputs should default to a safe state while the MCU is in reset or in the bootloader (hardware pull-downs) |
| **Battery and power budget** | Require a minimum state of charge (or external power) before starting. A brownout mid-flash causes the worst failure modes |
| **Multi-MCU systems** | Updates must be **coordinated across controllers** (motor drivers, sensor hubs, main compute). Define compatibility matrices and a system-level update manifest. Avoid mixed-version states where protocols differ |
| **Fieldbus-connected nodes** | Updating nodes over CAN, CANopen, or EtherCAT needs a bootloader protocol on the node (for example CANopen object dictionary download or vendor DFU). Throttle bus traffic so the update does not starve real-time messages |
| **Calibration and parameters** | Preserve calibration data across updates (separate flash region, versioned schema, migration code). A new image must handle older parameter versions |
| **Functional safety** | Updating safety-related software typically triggers re-verification obligations under standards such as IEC 61508 or ISO 13849 and, in some domains, regulatory notification (for example ISO 10218 and ISO 13482 contexts, machinery regulation, or cybersecurity regulation such as the EU Cyber Resilience Act and IEC 62443 for industrial systems). Requirements are jurisdiction- and product-specific, so confirm with compliance specialists |
| **Fleet heterogeneity** | Hardware revisions differ. `hw_compat_id` and per-revision images prevent installing incompatible firmware |
| **Remote sites** | Prefer designs where an update failure still leaves a bootable, recoverable device (A/B plus recovery) to avoid truck rolls |
| **Logging and audit** | Record update events (version, time, result, operator or system identity) for traceability |

### Existing Frameworks and Reference Implementations

| Project | Description | Notes |
| --- | --- | --- |
| **MCUboot** | Open-source secure bootloader for 32-bit MCUs. Supports swap and direct-XIP modes, image signing (RSA, ECDSA, Ed25519), optional encryption, and rollback protection | Integrated with Zephyr and used with other RTOSes. Verify supported modes and the version in use |
| **Trusted Firmware-M (TF-M)** | Arm's reference implementation of secure processing environment services for ARMv8-M (secure boot, secure storage, crypto, attestation) | Platform support varies |
| **Trusted Firmware-A** | Reference secure boot and runtime services for Armv8-A application processors | For application-class SoCs |
| **U-Boot (with verified boot)** | Common bootloader for Linux-class systems, with FIT image signature verification | For application processors running Linux |
| **Das U-Boot / SPL, ATF, OP-TEE chain** | Staged boot with secure world | Linux-based robot computers |
| **Vendor secure boot solutions** (for example STM32 SBSFU/secure manager, NXP HAB/AHAB and MCUXpresso secure provisioning, Nordic nRF Secure Immutable Bootloader, Espressif secure boot v2 and flash encryption, TI MSP/Sitara solutions) | Hardware-integrated implementations | Feature sets, fuse behavior, and licensing differ. Consult vendor documentation for the exact device |
| **Mender, RAUC, SWUpdate, OSTree** | Update frameworks for Linux-based systems with A/B and rollback | Common for robot onboard computers |
| **ROS-based fleet tools** | Application-level deployment (containers, packages) on Linux robots | Distinct from firmware-level secure boot |
| **Uptane** | Update security framework designed for vehicles, with compromise-resilience through role separation | Relevant to automotive and large mobile platforms |

**Example: MCUboot-style image signing workflow (illustrative; check tool options for the version in use)**

```bash
# Generate a key pair once, store the private key in an HSM or offline vault
imgtool keygen -k signing-key.pem -t ed25519

# Sign an application image, set version, header size, slot size, and security counter
imgtool sign \
    --key signing-key.pem \
    --header-size 0x200 --align 8 \
    --slot-size 0x40000 \
    --version 1.4.2 \
    --security-counter 7 \
    app.bin app-signed.bin

# Verify the result
imgtool verify --key signing-key.pem app-signed.bin
```

### Manufacturing and Provisioning

1. **Secure key injection:** per-device identity keys or certificates are generated on-device or injected in a controlled facility. Avoid shared secrets across the fleet.
2. **Fuse programming sequence:** program the public-key hash, enable secure boot enforcement, disable ROM bootloader and debug as appropriate. **The sequence is often irreversible and order-dependent.** Validate on engineering samples and automate with checks.
3. **Initial image flashing:** the factory image is signed and verified before locking the device.
4. **Records:** store per-device provisioning records (serial, certificate, fuse state, image hashes) for traceability and recall.
5. **Return merchandise (RMA) and failure analysis:** decide beforehand how locked devices can be diagnosed without weakening production security (for example authenticated debug unlock with a device-specific token).
6. **Key ceremonies:** root key generation, backup, and split custody follow documented, audited procedures.

### Testing and Verification

| Test | Purpose |
| --- | --- |
| **Power-loss injection** | Cut power (or reset) at every flash operation boundary during staging, swap, metadata update, and confirm. Automate with a programmable supply or fault-injection harness |
| **Corrupted-image tests** | Flip bits in header, payload, hash, and signature. Truncate images. Oversize fields. Confirm rejection and recovery |
| **Wrong-key and downgrade tests** | Images signed by an untrusted key, expired manifests, and lower security counters must be rejected |
| **Fuzzing of header and manifest parsers** | Run the parsing code on a host build under sanitizers (ASan, UBSan) with coverage-guided fuzzers |
| **Interrupted download and resume** | Network drop, duplicate chunks, out-of-order chunks, and slow links |
| **Trial-boot failure paths** | Application that crashes, hangs, or never confirms must trigger revert within the attempt limit |
| **Both-slots-invalid** | Confirm recovery mode accepts only authenticated images |
| **Debug-port and ROM-bootloader access** | Verify that production units reject unauthorized access paths |
| **Fault-injection assessment** | Voltage and clock glitching on verification paths, performed by qualified labs for higher assurance levels |
| **Timing and size budgets** | Boot time with verification (hash speed on the target), maximum image size, flash-erase time |
| **Interoperability** | Old bootloader with new image format, new bootloader with old images, and multi-node version-skew scenarios |
| **Long-run soak** | Repeated update cycles to confirm that wear counters, metadata handling, and state machines behave over thousands of cycles |

Boot-time budget: verification cost scales with image size. For hash throughput $T_h$ bytes/s and signature verification time $t_{sig}$:

$$t_{boot,verify} \approx \frac{S}{T_h} + t_{sig}$$

A 512 KiB image hashed at 4 MB/s takes about 0.13 s, plus the asymmetric verification time (tens to hundreds of milliseconds on small cores without acceleration, device-dependent). Because boot time may be a product requirement (a robot that must be operational quickly after a brownout), measure it and consider hardware acceleration or verifying only on update (with integrity checks, such as hash comparison against a trusted stored digest, at ordinary boots). Skipping signature verification at every boot weakens protection against offline flash tampering, so the choice is a deliberate security trade-off.

### Common Pitfalls

| Pitfall | Symptom or risk | Remedy |
| --- | --- | --- |
| CRC treated as authentication | Attacker recomputes CRC for modified image | Digital signature over header and payload hash |
| Signature covers payload but not header | Attacker alters version, load address, or flags | Sign the header fields and the payload digest |
| Verify-then-use from writable memory (TOCTOU) | Image modified after verification | Verify in place from immutable storage, or lock the region before verify and keep it locked |
| Erasing the running image before the new one verifies | Bricked device on failed download | Write to inactive slot, verify, then switch |
| Auto-confirm at boot | Faulty image becomes permanent, no rollback | Explicit confirmation after self-test |
| Unbounded retry loop | Crash loop drains battery, hides faults | Attempt counter and fall back to previous image or recovery |
| Non-atomic metadata updates | Corrupt boot state after power loss | Redundant metadata copies with sequence number and CRC, monotonic-bit flags |
| Swap state not power-fail-safe | Half-swapped images, unbootable device | Progress trailer with durable per-sector marks and exhaustive power-cut testing |
| Open debug port in production | Full firmware readout or modification | Readout protection, fuse-based debug lock, authenticated debug unlock |
| ROM bootloader left enabled | Unsigned code via UART/USB | Disable, or require signature verification |
| Shared symmetric key across the fleet | One extracted key compromises all devices | Asymmetric signatures, per-device keys for any symmetric use |
| Private signing key on developer machine or in CI secrets | Supply-chain compromise | HSM-backed signing, role separation, audit trail |
| No key rotation or revocation plan | A leaked key cannot be retired | Multiple key slots, intermediate keys, tested rotation procedure |
| Anti-rollback counter exhausted or advanced prematurely | Cannot update, or cannot roll back from a bad release | Budget increments, advance after confirmation, only for security fixes |
| Missing hardware-compatibility check | Image for revision A flashed to revision B | `hw_compat_id` in the signed header, checked by the bootloader |
| Unvalidated header lengths | Buffer overflow or out-of-range flash write | Bounds-check before use, fuzz the parser |
| Poor entropy or non-constant-time crypto | Key leakage | Hardware TRNG validation, constant-time primitives, vetted libraries |
| Cache or DMA state left dirty across jump | Application misbehaves intermittently | Quiesce DMA, clean/invalidate caches, reset peripherals |
| Actuator outputs undefined in bootloader | Unexpected motion during update | Hardware safe defaults and explicit safe-state initialization |
| Flash erase stalls the bus during critical operation | Missed control deadlines | Update only in a safe state, or run flash code from RAM or the other bank |
| Mixed firmware versions across nodes | Protocol mismatch, unsafe interactions | Compatibility matrix and coordinated multi-node updates |
| Update logic untested under power loss | Field bricks | Automated power-cut harness in CI |
| Secure boot assumed to eliminate runtime vulnerabilities | Signed but exploitable firmware | Combine with memory protection, secure coding, and a patch pipeline |

### Design Checklist

- [ ] Threat model written, with adversary capabilities and assets (keys, firmware IP, actuator authority) listed
- [ ] Immutable root of trust defined (ROM and fuses, or equivalent), with a documented chain of trust
- [ ] Signature scheme chosen, covering header and payload hash, with a vetted library or hardware accelerator
- [ ] Key hierarchy defined: offline root key, release keys in an HSM, rotation and revocation procedures tested
- [ ] Debug ports and ROM bootloader locked or authenticated on production devices
- [ ] Flash layout documented, with bootloader write-protected and metadata redundant
- [ ] Update strategy matches flash budget and recovery requirements, and never overwrites the only valid image before the replacement verifies
- [ ] Trial boot with explicit confirmation, bounded attempts, and automatic revert
- [ ] Anti-rollback policy defined, with counter budget and advancement rules
- [ ] Recovery path exists when both slots are invalid, and it requires authentication
- [ ] Transport is authenticated and encrypted where applicable, and the manifest is signed and fresh
- [ ] Update permission is gated by the robot's safety state (stationary, actuators disabled, adequate power)
- [ ] Actuator outputs are safe across reset, bootloader execution, and jump
- [ ] Multi-node compatibility matrix and coordinated rollout procedure defined
- [ ] Parameter and calibration data preserved and migrated across updates
- [ ] Parsers fuzzed, power-loss testing automated, and boot-time budget measured
- [ ] Provisioning, fuse programming, and RMA procedures documented and rehearsed
- [ ] Compliance obligations (functional safety, cybersecurity regulation) reviewed for update processes
- [ ] Update events logged for audit, with fleet-level monitoring and staged rollouts

**Conclusion**

Bootloaders, secure boot, and firmware update form a single trust-and-recovery system. The boot ROM and fused key material anchor a chain of verification, each stage authenticating the next from immutable bytes before executing it. The update pipeline stages new firmware in an inactive slot, verifies it against a signed manifest and monotonic version policy, installs it through power-fail-safe state transitions, and keeps it on probation until the new image proves itself and confirms, otherwise reverting automatically. For robotic and automation systems, these mechanisms must also respect physical safety: updates are gated by machine state, actuators remain in a safe configuration across every reset and hand-off, and multi-controller systems update in coordinated, compatibility-checked sets. Backed by hardened debug interfaces, disciplined key management, exhaustive power-loss and fault-injection testing, and fleet-level rollout controls, this architecture lets devices be patched in the field for years without bricking them or opening a path for unauthorized code.

**Related Topics**

- MCUboot internals: image trailers, swap algorithms, direct-XIP, and encrypted images
- Trusted Firmware-M and ARMv8-M TrustZone partitioning for secure services
- SUIT manifests (IETF) and update-protocol design (hawkBit, Mender, LwM2M, Uptane)
- Hardware roots of trust: secure elements, TPMs, PUFs, and device attestation (DICE, remote attestation)
- Fault-injection and side-channel resistance for boot code
- Post-quantum signatures for firmware (LMS/HSS, XMSS, ML-DSA) and crypto-agility
- Flash memory management, wear leveling, and power-fail-safe storage
- Linux-based robot computers: U-Boot verified boot, dm-verity, A/B root filesystems, and OTA frameworks
- Functional safety and cybersecurity compliance for updatable products (IEC 61508, ISO 13849, IEC 62443, EU Cyber Resilience Act)
- Fleet management, staged rollouts, and update telemetry for deployed robots