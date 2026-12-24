## Firmware Update Mechanisms over Industrial Networks


**Firmware update** over an industrial network means replacing or patching the code image of a deployed device using the same fieldbus or Ethernet infrastructure that carries its control traffic. It is attractive because devices are often inaccessible, numerous, and installed in running plants. It is also risky: an interrupted or malicious update can halt production or compromise safety functions. A sound design combines a transfer protocol, an on-device update agent, a bootloader, an integrity and authenticity scheme, and a recovery strategy.

> Behavior described here depends on the protocol specification edition, stack vendor, MCU family, bootloader, and engineering tool. Object indices, service names, and command codes should be verified against the current specification and the vendor documentation before implementation.

---

### Goals and Constraints

| Goal | Meaning |
| --- | --- |
| Integrity | The received image is exactly the image that was built |
| Authenticity | The image comes from an authorized party |
| Atomicity | The device runs either the old image or the new one, never a partial mix |
| Recoverability | A failed update leaves the device able to boot a working image or accept a new update |
| Availability | Minimal downtime, with clear control over when the device leaves normal operation |
| Compatibility | The new firmware agrees with the device description file, process data layout, and identity |
| Safety | Safety-related functions are not degraded, and safety certification rules are respected |

**Key Points**

- A firmware update is a state change of a control system, not only a file copy. Plan when the device may stop, what its outputs do while it is out of service, and how the controller reacts.
- The transfer protocol is the smaller part of the problem. Image validation, rollback, and key management are where most field failures and security defects originate.
- Updates over the control network share bandwidth with real-time traffic, so they must be rate-limited or scheduled.

---

### Update Architecture

An update system has four cooperating parts:

1. **Update source**: an engineering tool, a PLC function block, a gateway, or a cloud service that holds the image.
2. **Transport**: a protocol service carrying image bytes (SDO or domain objects, FoE, TFTP, file services, a vendor record).
3. **Update agent**: application or bootloader code that receives bytes, writes them to flash, and verifies them.
4. **Bootloader**: immutable or protected code that selects which image to run and validates it before jumping.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img">
<title>Firmware Update Architecture (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="20" y="28" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Firmware Update Architecture (svg_diagram)</text>
<rect x="20" y="70" width="170" height="130" rx="6" fill="#f2d68a" stroke="#333333" />
<text x="105" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Update source</text>
<text x="105" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Engineering tool / PLC</text>
<text x="105" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Signed firmware package</text>
<text x="105" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Version and target list</text>
<rect x="285" y="70" width="170" height="130" rx="6" fill="#9ec5e8" stroke="#333333" />
<text x="370" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Network transport</text>
<text x="370" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">FoE / SDO / TFTP / vendor</text>
<text x="370" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Chunked, acknowledged</text>
<text x="370" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Rate-limited</text>
<rect x="550" y="70" width="190" height="130" rx="6" fill="#a8d5a2" stroke="#333333" />
<text x="645" y="100" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold" fill="#111111">Device</text>
<text x="645" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Update agent</text>
<text x="645" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Bootloader</text>
<text x="645" y="162" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Slot A / Slot B flash</text>
<line x1="190" y1="135" x2="283" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="455" y1="135" x2="548" y2="135" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<line x1="548" y1="175" x2="457" y2="175" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="502" y="190" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#333333">status / ack</text>
<rect x="550" y="250" width="190" height="60" rx="6" fill="#e8e8e8" stroke="#333333" stroke-dasharray="4 3" />
<text x="645" y="276" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111111">Root of trust</text>
<text x="645" y="294" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Public key, protected boot region</text>
<line x1="645" y1="250" x2="645" y2="202" stroke="#333333" stroke-width="2" marker-end="url(#a1)" />
<text x="20" y="345" font-family="sans-serif" font-size="10" fill="#555555">Conceptual layout. Each protocol maps the transport box to different services.</text>
</svg>

---

### Transport Mechanisms by Protocol

| Protocol | Common update mechanisms | Notes |
| --- | --- | --- |
| EtherCAT | **FoE** (File access over EtherCAT) through the mailbox | Standardized in ETG.1000. The device must be in **BOOT** state, which is entered from INIT and is reached only through INIT. Many vendors use a firmware file name convention. |
| CANopen | **SDO block or segmented download** to a domain object, or a bootloader profile such as CiA 302-3 program control (object `0x1F50`, `0x1F51`, `0x1F56`, `0x1F57`) | Program download uses array objects indexed by program number. The control object `0x1F51` starts, stops, resets, and clears the program. |
| PROFINET IO | Vendor-specific mechanisms over acyclic **record data** or a web interface. Many vendors use proprietary tools. | [Unverified] A standardized cross-vendor PROFINET firmware download is not universally supported. Check PI documents and each vendor's tools. |
| EtherNet/IP (CIP) | **File Object** based transfer on devices that implement it, or vendor tools using TFTP, FTP, or HTTP | ControlFLASH-style tools and vendor utilities are common. Support varies by device. |
| Modbus RTU/TCP | Vendor-defined, often a file record service (function codes 20 and 21, read and write file record), custom function codes, or a separate bootloader mode | No standard update procedure exists. |
| IO-Link | **Firmware update through the IO-Link Safety and Wireless addendum or Smart Sensor Profile**, or vendor-specific commands via the master | [Unverified] Details and standard coverage depend on the specification edition. Commonly done through the master's engineering tool. |
| OPC UA | The **Device Integration** families define methods, and the **OPC UA for Devices** companion specification includes a software update model (the `SoftwareUpdateType` family in the OPC 10000-100 / DI companion, and the Machinery specs build on it) | Version coverage varies. Confirm the information model in the current companion specification. |
| MQTT-based devices | Image URL or chunked payload on a command topic, with the device pulling from HTTPS or a broker | Patterns such as LwM2M Firmware Update or vendor schemes apply. |
| LwM2M (over CoAP, IP-based) | **Firmware Update object (`/5`)** with push (write to package resource) or pull (package URI) delivery | A standardized state machine exists, described below. |

**Key Points**

- Where a standardized mechanism exists (FoE, CANopen program download, LwM2M `/5`), prefer it so third-party tools can update the device.
- Where none exists, document the vendor procedure fully, including timeouts and error codes, and ship the tool that implements it.
- Never assume the transport is secure. Industrial fieldbuses generally provide neither confidentiality nor authentication at the update service level unless a security extension is in use.

---

### Image Layout and Bootloader Strategies

#### Single-Bank (In-Place) Update

The bootloader overwrites the application region directly. It needs little flash, but a power loss or error mid-update leaves no valid application. The bootloader itself must therefore remain intact and able to receive a new image.

| Property | Single-bank |
| --- | --- |
| Flash cost | One application slot plus bootloader |
| Failure behavior | Device stays in bootloader until a valid image is written |
| Downtime | Long, covering transfer, erase, and write |
| Risk | The bootloader and the transport path must always work |

#### Dual-Bank (A/B) Update

Two application slots exist. The running image receives the new firmware into the inactive slot, verifies it, then marks it for next boot.

| Property | Dual-bank |
| --- | --- |
| Flash cost | Roughly twice the application size, plus bootloader and metadata |
| Failure behavior | The previous image remains available for rollback |
| Downtime | Short, limited to the reboot |
| Risk | The running application must stay healthy while the transfer proceeds |

Variants:

- **True dual-bank with hardware swap**: some MCUs map either bank to the boot address through a register or option bit.
- **Execute-in-place from fixed slots**: the bootloader jumps to whichever slot is selected, which requires each image to be linked for its slot address.
- **Position-independent or swap-copy**: the new image is copied into the primary slot after verification, with a swap scratch area (the MCUboot swap mode works this way).

The relationship between flash capacity and image size is:

$$F_{total} \ge F_{boot} + F_{meta} + n_{slots}\,F_{app}$$

where $n_{slots}$ is 1 for single-bank and 2 for dual-bank, and $F_{meta}$ covers metadata and scratch or swap areas.

#### Flash Map Example

```plaintext
0x08000000  +--------------------+  Bootloader (protected, write-locked)    32 KiB
0x08008000  +--------------------+  Boot metadata (two copies)              16 KiB
0x0800C000  +--------------------+  Slot A (running image)                 224 KiB
0x08044000  +--------------------+  Slot B (update staging)                224 KiB
0x0807C000  +--------------------+  Configuration / parameters              16 KiB
0x08080000  +--------------------+  End of flash (512 KiB)
```

Sizes are illustrative. Real maps are limited by the flash sector geometry, which on many MCUs is non-uniform. Erase operations work on whole sectors, so slot boundaries must align to sector boundaries.

#### Open-Source and Standard Components

| Component | Role |
| --- | --- |
| MCUboot | Secure bootloader for MCUs, with image header, signature check, and swap or direct-XIP modes. Used with Zephyr and other RTOSes. |
| SUIT (IETF RFC 9124 information model, with the manifest format in the SUIT working group) | Manifest-based update description for constrained devices |
| IETF RFC 9019 | Architecture for firmware updates in IoT devices |
| Uptane, RAUC, SWUpdate, Mender, and OSTree | Update frameworks for Linux-class devices |
| Vendor ROM bootloaders | Often used for initial provisioning rather than field updates |

---

### Update State Machine

```mermaid
stateDiagram-v2
    [*] --> Idle
    Idle --> Preparing: Update request accepted
    Preparing --> Receiving: Target slot erased
    Preparing --> Failed: Precondition not met
    Receiving --> Receiving: Chunk written and acknowledged
    Receiving --> Verifying: Final chunk received
    Receiving --> Failed: Timeout or write error
    Verifying --> Staged: Hash and signature valid
    Verifying --> Failed: Verification failed
    Staged --> Activating: Activation command
    Activating --> Trial: Reboot into new image
    Trial --> Confirmed: Self-test passed and confirmed
    Trial --> RolledBack: Self-test failed or watchdog reset
    RolledBack --> Idle: Previous image restored
    Confirmed --> Idle: Metadata updated
    Failed --> Idle: Abort and clean up
```

State rules:

- **Preparing** checks preconditions: device mode, voltage, battery, process safe state, version compatibility, and free staging space.
- **Verifying** happens before activation, never after.
- **Trial** gives the new image a bounded time to prove it is healthy, typically by completing network initialization and passing a self-test.
- **Confirmed** is written only by the new image. If it never writes the confirmation, the bootloader reverts to the previous image.

---

### Transfer Protocol Design

#### Chunking and Acknowledgment

Images are split into chunks sized to the transport's maximum payload. Each chunk is acknowledged before the next is sent, or acknowledged in windows.

The ideal transfer time is:

$$t_{transfer} = \frac{S_{image}}{R_{eff}} + t_{erase} + t_{verify}$$

where $R_{eff}$ is the effective application-layer throughput after protocol overhead, retransmissions, and traffic shaping.

Worked example. Consider a 200 KiB image sent over classic CAN at 500 kbit/s using SDO segmented download. Each SDO segment carries 7 data bytes in an 8-byte frame, and each segment requires a server response, so there are two frames per 7 bytes. A classic CAN frame with 8 data bytes is on the order of 110 to 130 bits on the wire (depending on bit stuffing), or about 0.22 to 0.26 ms at 500 kbit/s.

- Segments: $\lceil 204800 / 7 \rceil = 29258$
- Frames: about $2 \times 29258 = 58516$
- Time: about $58516 \times 0.24\ \text{ms} \approx 14\ \text{s}$ at best [Inference], and practically longer when other traffic shares the bus and the device spends time writing flash.

The same image over a 9600 baud serial link with 11-bit characters, ignoring protocol overhead, needs about $204800 \times 11 / 9600 \approx 235\ \text{s}$, which is roughly four minutes. These estimates show why high-baud or block transfers matter for large images.

#### Rate Limiting

Update traffic must not starve cyclic control traffic:

- Use a lower priority class (low CAN identifier priority is the opposite, so assign a *high* identifier value to update frames), VLAN priority, or the acyclic channel of the protocol.
- Gap chunks with an inter-chunk delay set by the master.
- Pause updates while the controller reports a critical production state.

#### Resumption

For large images on unreliable links, include:

- A transfer offset the receiver reports back after a reconnect.
- A per-chunk or per-block checksum so a resumed transfer can detect corrupted ranges.
- A session identifier tied to the image hash, so a resumed session cannot splice chunks from a different image.

---

### Flash Programming on the Device

Flash is erased in sectors and programmed in words or pages. Writing a received stream requires buffering:

**Example: sector-aligned streaming writer**

```c
#include <stdint.h>
#include <stdbool.h>
#include <string.h>

#define FLASH_SECTOR_SIZE   4096U
#define FLASH_WRITE_UNIT    8U            /* device-specific: 4, 8, 16 or 32 bytes */

extern bool flash_erase_sector(uint32_t addr);
extern bool flash_program(uint32_t addr, const uint8_t *data, uint32_t len);

typedef struct {
    uint32_t base;                        /* start of staging slot */
    uint32_t capacity;                    /* slot size in bytes */
    uint32_t written;                     /* bytes committed to flash */
    uint32_t fill;                        /* bytes currently buffered */
    uint8_t  buf[FLASH_SECTOR_SIZE];
} fw_writer_t;

void fw_writer_init(fw_writer_t *w, uint32_t base, uint32_t capacity)
{
    memset(w, 0, sizeof(*w));
    w->base = base;
    w->capacity = capacity;
}

static bool fw_commit_sector(fw_writer_t *w)
{
    uint32_t addr = w->base + w->written;
    uint32_t len  = w->fill;
    /* Pad the tail to the programming unit with the erased value. */
    while (len % FLASH_WRITE_UNIT != 0U) { w->buf[len++] = 0xFFU; }
    if (!flash_erase_sector(addr))          { return false; }
    if (!flash_program(addr, w->buf, len))  { return false; }
    w->written += w->fill;
    w->fill = 0U;
    return true;
}

bool fw_writer_push(fw_writer_t *w, const uint8_t *data, uint32_t len)
{
    while (len > 0U) {
        if (w->written + w->fill >= w->capacity) { return false; }   /* image too large */
        uint32_t room = FLASH_SECTOR_SIZE - w->fill;
        uint32_t n = (len < room) ? len : room;
        uint32_t cap_left = w->capacity - (w->written + w->fill);
        if (n > cap_left) { n = cap_left; }
        memcpy(&w->buf[w->fill], data, n);
        w->fill += n; data += n; len -= n;
        if (w->fill == FLASH_SECTOR_SIZE) {
            if (!fw_commit_sector(w)) { return false; }
        }
    }
    return true;
}

bool fw_writer_finish(fw_writer_t *w)
{
    return (w->fill == 0U) ? true : fw_commit_sector(w);
}
```

**Key Points**

- Erase and program operations can stall instruction fetch on single-bank flash devices. Run the programming routine from RAM or from a second bank, and account for the stall in the control cycle. This depends on the MCU.
- Flash erase is slow (milliseconds per sector on many parts), so it must not run inside a real-time cycle.
- Keep the watchdog serviced during long erase operations without letting a stuck operation mask a hang.
- Track flash endurance. Frequent metadata writes can wear a sector, so use rotating metadata slots.
- The writer above checks image size against capacity and handles a partially filled final sector. A production implementation also reports flash errors with distinct codes and supports resume.

---

### Image Format and Metadata

A firmware package should carry a header that the bootloader can verify before use.

```c
#include <stdint.h>

#define FW_MAGIC 0x46574D47UL    /* 'FWMG' */

typedef struct __attribute__((packed)) {
    uint32_t magic;              /* FW_MAGIC */
    uint16_t header_version;
    uint16_t header_size;
    uint32_t image_size;         /* payload bytes, excluding header and signature */
    uint32_t load_address;       /* slot address the image is linked for */
    uint32_t version_major_minor_patch;   /* packed, for example 0x00010204 */
    uint32_t build_number;
    uint32_t min_bootloader_version;
    uint32_t vendor_id;          /* must match device identity */
    uint32_t product_code;       /* must match device identity */
    uint8_t  payload_sha256[32];
} fw_header_t;                   /* followed by payload, then signature */
```

The packed layout above is for illustration. Parse the header field by field instead of casting a received buffer to the struct, because packed access may be unaligned on some cores and byte order differs between hosts and targets.

**Header checks performed before activation**

- Magic number and header version are recognized.
- `vendor_id` and `product_code` match the device, which prevents installing a firmware built for another product.
- `image_size` and `load_address` fit the target slot.
- The version satisfies the anti-rollback policy.
- The hash of the payload equals the hash in the header, and the signature over the header and hash is valid.

---

### Integrity and Authenticity

| Mechanism | Detects accidental corruption | Prevents tampering |
| --- | --- | --- |
| CRC-32 | Yes | No |
| SHA-256 hash alone | Yes | No, because an attacker can recompute the hash |
| HMAC with shared key | Yes | Yes, but every device with the key can forge images |
| Digital signature (ECDSA, Ed25519, RSA) | Yes | Yes, and devices hold only the public key |

**Key Points**

- Use a CRC for transport-level checking and a hash plus signature for the image. A CRC alone provides no security.
- Prefer asymmetric signatures. If a device is compromised, only the public key leaks.
- The bootloader holds the public key in protected flash. If the key can be rewritten by the application, the signature check adds little.
- Verify the signature on every boot where the threat model requires it (secure boot), not only at update time. This costs boot time, so the trade-off depends on the application. Some designs verify only the hash at boot for speed and rely on the signature at update time. This is a policy decision that must be documented.
- Plan key rotation and revocation before the first release. A key that cannot be replaced is a long-term liability.

**Example: verification flow (pseudocode)**



```
1. Read header; reject if magic/version/size/identity invalid.
2. Compute SHA-256 over payload while streaming from flash.
3. Compare computed hash with header hash (constant-time compare).
4. Verify signature over (header || hash) with the embedded public key.
5. Check version >= minimum allowed version (anti-rollback counter).
6. Only if all checks pass: mark slot as bootable.
```

#### Anti-Rollback

An attacker who can install an old, vulnerable but correctly signed image defeats signing. Defenses:

- A monotonic version counter stored in one-time-programmable fuses, protected flash, or a secure element.
- A rule that the bootloader refuses images below the stored minimum version.
- A deliberate exception path for authorized downgrades, protected by additional authentication.

The tension is that anti-rollback conflicts with field recovery from a bad release. The release process should therefore test an update before raising the minimum version.

---

### Security for Network Delivery

Industrial update paths are an attractive attack surface. A summary of threats and mitigations:

| Threat | Mitigation |
| --- | --- |
| Malicious image injected by a network attacker | Signature verification on the device |
| Replay of an old image | Anti-rollback counter and version policy |
| Unauthorized update request | Authentication of the update initiator and an enabling mode (for example, a physical switch or key switch for update mode) |
| Eavesdropping on proprietary firmware | Image encryption (AES-GCM or similar) with per-device or per-fleet keys |
| Denial of service by repeated aborted updates | Rate limits and a locked-out state after repeated failures |
| Update server compromise | Signing keys held offline or in an HSM, separate from the distribution server |
| Image for the wrong product | Identity fields checked in the header |

References: IEC 62443 (industrial cybersecurity series) addresses secure development and component requirements, including software update and patch management aspects. IEC 62443-4-2 defines technical security requirements for components, and IEC 62443-4-1 defines secure product development lifecycle requirements. Check the current editions for exact requirement numbers.

For IP-based paths, protect the transfer with TLS or DTLS (HTTPS, CoAPS) where the stack supports it. On fieldbuses without a security layer, rely on end-to-end image signing and, where needed, network segmentation (zones and conduits in IEC 62443 terms).

---

### Protocol-Specific Detail

#### EtherCAT: FoE

**FoE** (File access over EtherCAT) transports file reads and writes through the mailbox channel. Its packets are small, so throughput is limited by the mailbox size. The usual flow is:

1. The MainDevice requests the SubDevice to enter **BOOT** state (from INIT).
2. The MainDevice opens a write request for a file name (vendor-defined).
3. The MainDevice sends numbered data packets. The SubDevice acknowledges each.
4. The final short packet marks end of file.
5. The SubDevice verifies and programs the image, then reboots into INIT or the new firmware as vendor-defined.

The BOOT state is optional in the EtherCAT state machine, and many devices implement FoE only in BOOT. If the ESI file declares BOOT-state mailbox settings, those apply in that state. Verify the bootstrap mailbox configuration (SyncManager start addresses and sizes for BOOT) in the ESI and SII.

#### CANopen: Program Download (CiA 302-3)

CiA 302-3 defines program control for a **Programmable device** with these objects:

| Object | Purpose |
| --- | --- |
| `0x1F50` | Download program data, one sub-index per program, a domain object |
| `0x1F51` | Program control (start, stop, reset, clear) per program |
| `0x1F56` | Program software identification (typically a checksum or signature identifier) |
| `0x1F57` | Flash status identification |

[Unverified] Exact command values and sub-index semantics should be taken from the current CiA 302-3 document. In general terms, the manager stops the program through `0x1F51`, clears the flash area if required, writes the image to `0x1F50` using SDO block download, checks status in `0x1F57`, reads the identification in `0x1F56` to confirm the version, then starts the new program through `0x1F51`.

**Example: SDO download state sketch with a block transfer**



```
Manager                                   Device
| -- write 0x1F51:01 = stop ---------->   |
| -- write 0x1F51:01 = clear --------->   |  (erase staging area)
| -- SDO block download 0x1F50:01 ---->   |  (image in blocks, each with CRC)
| <-- SDO block end, CRC checked ------   |
| -- read 0x1F57:01 flash status ----->   |  (verify status)
| -- read 0x1F56:01 identification --->   |  (verify version/signature id)
| -- write 0x1F51:01 = start --------->   |  (activate)
```

SDO block transfer, defined in CiA 301, adds optional CRC support and reduces per-segment acknowledgment, which improves throughput compared with segmented transfer. Both sides declare CRC support during initiation.

#### LwM2M Firmware Update Object

The **LwM2M Firmware Update object (ID 5)** provides a standard state machine for IP-based constrained devices. Key resources include Package (push), Package URI (pull), Update (execute), State, Update Result, and Protocol Support.

| State | Meaning |
| --- | --- |
| 0 Idle | No package, or the last update finished |
| 1 Downloading | Package is being received |
| 2 Downloaded | Package received, ready to update |
| 3 Updating | Update in progress |

Update Result values report outcomes such as success, out of storage, connection loss, integrity check failure, unsupported package type, and invalid URI. Verify the exact codes in the LwM2M specification version you target.

#### Modbus File Records

Function codes 20 (Read File Record) and 21 (Write File Record) transfer data in file-and-record addressing. Some vendors use these for firmware. The standard does not define the semantics of file numbers, so a vendor must document them. Frame size limits apply (the response of function 20 and the request of function 21 are bounded by the ADU size), so images are split into many records. A frame-level CRC protects each frame on RTU, while end-to-end integrity requires an image-level hash.

#### OPC UA Software Update

The OPC UA for Devices information model includes software update concepts, and the Machinery and related companion specifications reference them. The idea is that the server exposes the firmware state and update method calls in its address space, with separate handling for pull-based (device fetches a URL) and push-based (client writes the package) models. Confirm the model, type names, and conformance units in the specification edition supported by your SDK [Unverified for any specific release].

---

### Handling Process Impact

An update is not only a technical operation, since the device leaves service. Design the following explicitly:

| Concern | Design decision |
| --- | --- |
| Output state during update | Define safe outputs (hold, zero, or fail-safe) and make them match the device's fail-safe configuration |
| Controller reaction | Describe how the PLC sees the missing device (diagnostic alarm, station failure) and whether the update is allowed in RUN |
| Safety functions | Safety devices typically require additional procedures, such as re-validation or re-commissioning, so follow the certification body's requirements and the manufacturer's safety manual |
| Parameter retention | Decide whether parameters survive the update and how they are migrated if the layout changes |
| Network topology | In ring or line topologies, updating a device may break the data path to downstream devices (for example, a device with a reboot interrupting EtherCAT line topology) |
| Mass rollout | Stagger updates across devices, and halt a campaign automatically on an error threshold |
| Compatibility with the description file | If the new firmware changes identity or process data, ship the matching description file and handle the engineering-project impact |

**Key Points**

- Prefer an update mode that the operator enables explicitly, so the device cannot be put out of service by a stray network command.
- Never reset configuration parameters silently. If a parameter format changes, include a migration routine and test it from every supported prior version.

---

### Bootloader Decision Logic

**Example: boot selection with a trial boot flag**

```c
#include <stdint.h>
#include <stdbool.h>

typedef enum { SLOT_A = 0, SLOT_B = 1 } slot_t;

typedef struct {
    uint32_t sequence;        /* incremented on every metadata write */
    slot_t   active;          /* slot to boot */
    slot_t   previous;        /* slot to fall back to */
    uint8_t  trial_pending;   /* 1 while the new image is unconfirmed */
    uint8_t  boot_attempts;   /* incremented by bootloader before each trial boot */
    uint16_t reserved;
    uint32_t crc;             /* protects the metadata record */
} boot_meta_t;

#define MAX_TRIAL_ATTEMPTS 3U

extern bool meta_load_latest_valid(boot_meta_t *m);     /* picks newest copy with valid CRC */
extern bool meta_store(const boot_meta_t *m);           /* alternates between two copies */
extern bool slot_image_valid(slot_t s);                 /* header, hash, signature checks */
extern void jump_to_slot(slot_t s);                     /* does not return */
extern void enter_recovery_mode(void);                  /* does not return */

void bootloader_main(void)
{
    boot_meta_t m;
    if (!meta_load_latest_valid(&m)) {
        /* No valid metadata: try slot A, then slot B, then recovery. */
        if (slot_image_valid(SLOT_A)) { jump_to_slot(SLOT_A); }
        if (slot_image_valid(SLOT_B)) { jump_to_slot(SLOT_B); }
        enter_recovery_mode();
    }

    if (m.trial_pending != 0U) {
        if (m.boot_attempts >= MAX_TRIAL_ATTEMPTS || !slot_image_valid(m.active)) {
            /* Trial failed: roll back. */
            slot_t failed = m.active;
            m.active = m.previous;
            m.previous = failed;
            m.trial_pending = 0U;
            m.boot_attempts = 0U;
            (void)meta_store(&m);
        } else {
            m.boot_attempts++;
            (void)meta_store(&m);
        }
    }

    if (slot_image_valid(m.active)) { jump_to_slot(m.active); }
    if (slot_image_valid(m.previous)) { jump_to_slot(m.previous); }
    enter_recovery_mode();
}
```

The application confirms the new image after it has proven itself (network initialized, self-test passed, expected peers reachable):

```c
extern bool meta_load_latest_valid(boot_meta_t *m);
extern bool meta_store(const boot_meta_t *m);

bool app_confirm_image(void)
{
    boot_meta_t m;
    if (!meta_load_latest_valid(&m)) { return false; }
    m.trial_pending = 0U;
    m.boot_attempts = 0U;
    return meta_store(&m);
}
```

**Authoring notes**

- Metadata records need an integrity check and two alternating copies, so that a power loss during a metadata write leaves the other copy valid.
- The boot attempt counter is incremented before jumping, so a crash loop or watchdog reset counts as a failed trial without any cooperation from the faulty image.
- Define the trial window in terms the application can verify, and tie confirmation to a meaningful health check rather than to simply reaching `main()`.
- `enter_recovery_mode` should expose a minimal, authenticated transport (for example, a CAN or EtherCAT bootstrap path) so a device with two bad images can still be repaired.

---

### Testing and Validation

| Test | Purpose |
| --- | --- |
| Power-loss injection at every update stage | Confirms atomicity, so that the device boots a valid image after interruption at any point |
| Corrupted image (flipped bits, truncated, oversized) | Confirms verification rejects bad images |
| Wrong product or vendor image | Confirms identity checks |
| Old signed image | Confirms anti-rollback |
| Unsigned or wrongly signed image | Confirms signature enforcement |
| Network interruption and resumption | Confirms timeout handling and resume logic |
| Update under full cyclic load | Confirms the update does not disturb real-time traffic |
| Crash-loop new image | Confirms rollback by trial counter or watchdog |
| Upgrade from every supported prior version | Confirms parameter migration and compatibility |
| Interoperability with each supported engineering tool | Confirms third-party tools can drive the standard mechanism |
| Flash endurance and long-run campaigns | Confirms metadata wear behavior and fleet rollout controls |

**Key Points**

- Automate power-loss injection with a controllable supply or a flash-model simulator, since manual testing misses rare timing windows.
- Test the recovery path as carefully as the normal path. It is the one used when everything else has failed.
- Record the image hash in test reports so that a field image can be traced to the tested build.

---

### Release and Lifecycle Management

- Version every image with a monotonic build number and a human-readable version.
- Keep the firmware-to-description-file compatibility matrix (see the device description file authoring practice) in the release notes.
- Sign releases on an isolated build or signing system, and keep an audit trail.
- Maintain a documented procedure for emergency re-flash through a physical interface (JTAG/SWD, UART bootloader) for devices that can no longer be updated through the network. Decide in advance whether that interface is disabled in production, since leaving it open weakens the security model.
- Monitor fleet state: collect version, update result codes, and rollback counts to detect a bad release early.
- Define an end-of-support policy and communicate when security updates stop.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| CRC treated as authentication | Anyone can forge an image | Use signatures verified by the bootloader |
| Verifying after activation | A bad image already runs | Verify in the staging slot before marking it bootable |
| Single metadata copy | Power loss during metadata write bricks the device | Alternate two copies with CRC and sequence numbers |
| Public key stored in rewritable flash | Attacker replaces the key and signs their own image | Place the key in write-protected memory |
| No anti-rollback policy | Known vulnerable versions can be reinstalled | Monotonic counter plus minimum version policy |
| Update traffic competing with control traffic | Missed control cycles and station failures | Rate limit, use low priority, schedule outside critical production |
| Flash write stalls instruction fetch | Cycle overruns during programming | Run from RAM or use a second bank and do not program in the real-time path |
| Parameters reset by update | Lost configuration and an unplanned production stop | Retain parameters and add tested migration |
| No recovery mode | A device with a bad image is permanently lost | Keep a minimal, authenticated bootloader path |
| Image for wrong hardware revision installed | Misbehavior or damage | Check vendor, product, and hardware revision in the header |
| Identity or process data changed without a new description file | Engineering projects break | Ship matching description file and revision change |
| Update mode always open | Unauthorized update possible | Require explicit enablement and authentication |

---

### Pre-Release Checklist

- Transport is documented, including timeouts, packet sizes, and error codes.
- Image header carries identity, version, size, and hash, and the bootloader checks all of them.
- Images are signed, the public key is in protected memory, and the key rotation plan is written.
- Anti-rollback policy is defined and tested, including the downgrade exception path.
- Metadata is power-fail safe with two alternating copies.
- Dual-bank or recovery behavior is demonstrated by power-loss tests at every stage.
- Rollback is triggered by a trial counter and watchdog, and confirmation is tied to a health check.
- Update traffic is rate-limited and does not disturb cyclic communication under full load.
- Safe output behavior during update is defined and matches the controller's configuration.
- Description file and firmware release are consistent and versioned together.
- Update mode is explicitly enabled and authenticated.
- Emergency recovery and physical interface policy are documented.

**Conclusion**

Firmware update over an industrial network combines a transport service, an update agent, a bootloader, and a trust model. The transport differs by protocol (FoE for EtherCAT, SDO program download for CANopen, File Object or vendor tools for CIP, LwM2M objects for IP-based devices, and vendor schemes where no standard exists), but the engineering requirements are the same: verify before activating, keep a recoverable previous image, make metadata power-fail safe, authenticate images with signatures, prevent rollback to vulnerable versions, and protect real-time traffic and process safety while the update runs. Treat the recovery path and the power-loss tests as first-class features, and keep the description file, firmware, and release records consistent so that every update is traceable and reversible.

**Related Topics**

- Secure Boot and Chain of Trust on Microcontrollers
- MCUboot Configuration and Image Management
- SUIT Manifests and IETF Firmware Update Architecture
- EtherCAT FoE and Bootstrap State Handling
- CANopen Program Control (CiA 302-3) and SDO Block Transfer
- LwM2M Firmware Update Object and Device Management
- IEC 62443 Patch Management and Secure Development Lifecycle
- Flash Memory Technology, Endurance, and Wear Leveling
- Cryptographic Key Management and Hardware Security Modules
- Fleet Management, Staged Rollout, and Update Telemetry