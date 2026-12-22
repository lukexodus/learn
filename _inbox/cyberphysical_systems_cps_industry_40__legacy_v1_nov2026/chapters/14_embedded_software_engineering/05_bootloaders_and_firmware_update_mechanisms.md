## Bootloaders and Firmware Update Mechanisms


A **bootloader** is the small program that runs first after reset. It prepares the minimum hardware, decides which firmware image to run, verifies that image, and transfers control to it. A **firmware update mechanism** is the combination of bootloader logic, image formats, storage layout, transport protocols, and back-end infrastructure that replaces the firmware on a deployed device safely. In Cyber-Physical Systems (CPS) and Industry 4.0, devices (drives, remote I/O modules, sensors, gateways, robot controllers) are deployed for years or decades, sit inside physical processes that cannot simply be switched off, and must resist both accidental failures (power loss mid-update) and malicious ones (tampered or downgraded firmware). The bootloader is therefore the anchor of reliability, recoverability, and security for the whole device.

> Note: addresses, register-level details, API names, and tool options in the examples are illustrative. Verify against the target device's reference manual, the exact bootloader/RTOS/tool release, and applicable standards. Behavior may vary between silicon vendors, toolchains, and software versions.

**Key Points**

- A boot chain is a sequence of stages; each stage verifies the next, rooted in immutable code (boot ROM or protected flash) and, where available, hardware-protected keys.
- Reliable updates require **atomicity** (the device always boots either the old or the new complete image), **power-loss tolerance**, and a **rollback** path when the new image misbehaves.
- Secure updates require **authenticity** (cryptographic signature), **integrity**, **anti-rollback** (protection against downgrade), and optional **confidentiality** (encryption).
- Integrity checks such as CRC detect accidental corruption only; they provide no protection against a malicious actor.
- Industry 4.0 adds fleet-level concerns: staged rollouts, compatibility matrices, maintenance windows, safe states for machinery, audit trails, and long product lifetimes.
- Everything about the update path (power-cut points, corrupted images, downgrade attempts) must be tested deliberately with fault injection.

---

### 1. Why Bootloaders and Updates Matter in CPS

| Driver | Consequence for design |
| --- | --- |
| Long lifetime (10 to 20+ years in plants) | Vulnerabilities and defects will be found after deployment; updates are unavoidable |
| Physical consequences | A bad update can damage equipment or endanger people; updates must be controlled, verifiable, and reversible |
| Availability demands | Downtime is expensive; A/B schemes and short maintenance windows are valued |
| Remote and inaccessible devices | Devices cannot be physically reflashed; recovery must be automatic |
| Regulation and standards | Industrial security (IEC 62443), automotive update management (UNECE R156, ISO 24089), and product cybersecurity regulations increasingly expect secure, supportable update capability (verify the current applicability and dates for your product and market) |
| Heterogeneous fleets | Many hardware revisions, bootloader versions, and application versions coexist |

---

### 2. Boot Process Fundamentals

#### 2.1 Reset and the First Instructions

On reset, a processor fetches its first instructions from a fixed, hardware-defined location.

- **Arm Cortex-M:** the core reads the **initial stack pointer** from the first word of the vector table and the **reset handler address** from the second word (Thumb bit set), then starts executing. The vector table base is held in the `VTOR` register (on cores that have it), which software can relocate.
- **Application-class processors (Cortex-A, RISC-V, x86):** a mask-programmed **boot ROM** starts first, reads boot-mode configuration (pins, fuses), loads the next stage from a boot medium (eMMC, SD, NOR/NAND, QSPI, USB, network), and executes it.

#### 2.2 Typical Boot Chains

| Platform class | Typical chain |
| --- | --- |
| Microcontroller (Cortex-M) | Optional ROM bootloader, then user bootloader, then application |
| Microcontroller with secure boot | Immutable boot ROM, then signed first-stage bootloader, then signed application (possibly in a Secure world, then Non-secure world with TrustZone-M) |
| Embedded Linux SoC | Boot ROM, then SPL (secondary program loader), then secure monitor/TEE (for example TF-A, OP-TEE), then U-Boot, then Linux kernel, then init/userspace |
| x86 industrial PC | Firmware (UEFI), then boot manager/OS loader, then OS |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="100%" role="img" aria-labelledby="t2">
<title id="t2">Chain of Trust Boot Flow (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Chain of Trust Boot Flow (svg_diagram)</text>
<rect x="20" y="70" width="170" height="90" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="105" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Boot ROM</text>
<text x="105" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Immutable</text>
<text x="105" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Root of trust</text>
<text x="105" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Key hash in OTP/fuses</text>
<rect x="225" y="70" width="170" height="90" rx="6" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="310" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">First-stage Loader</text>
<text x="310" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Minimal, rarely updated</text>
<text x="310" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Verifies next stage</text>
<text x="310" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Selects A/B slot</text>
<rect x="430" y="70" width="170" height="90" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="515" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Second-stage Loader</text>
<text x="515" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Update agent, recovery</text>
<text x="515" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rollback logic</text>
<text x="515" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Updatable</text>
<rect x="635" y="70" width="165" height="90" rx="6" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="717" y="98" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Application / OS</text>
<text x="717" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control logic, stacks</text>
<text x="717" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Confirms healthy boot</text>
<text x="717" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fed by update client</text>
<line x1="190" y1="115" x2="223" y2="115" stroke="#111111" stroke-width="2" />
<polygon points="225,115 215,110 215,120" fill="#111111" />
<line x1="395" y1="115" x2="428" y2="115" stroke="#111111" stroke-width="2" />
<polygon points="430,115 420,110 420,120" fill="#111111" />
<line x1="600" y1="115" x2="633" y2="115" stroke="#111111" stroke-width="2" />
<polygon points="635,115 625,110 625,120" fill="#111111" />
<text x="207" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">verify</text>
<text x="412" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">verify</text>
<text x="617" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">verify</text>
<rect x="20" y="200" width="780" height="70" rx="6" fill="#f3f4f6" stroke="#6b7280" stroke-width="1" />
<text x="410" y="224" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Trust anchor propagates left to right</text>
<text x="410" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Each stage authenticates the next using a public key or hash that the previous, already trusted stage holds.</text>
<text x="410" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">A failed check sends the device to a recovery path instead of executing untrusted code.</text>
</svg>

#### 2.3 Boot Modes and ROM Bootloaders

Many MCUs include a **ROM bootloader** that can program flash over UART, USB DFU (Device Firmware Upgrade), CAN, or SPI, selected by boot pins or option bits. It is immutable and valuable as a last-resort recovery path, but its protocol is fixed by the vendor and usually provides no authenticity checking unless the device's secure-boot features are enabled and configured. Production designs therefore often lock or disable unneeded ROM boot paths.

#### 2.4 Memory Types Relevant to Booting

| Memory | Properties | Implications |
| --- | --- | --- |
| Internal NOR flash | Execute-in-place (XIP), sector erase (typically 2 KiB to 128 KiB sectors), word/page programming, limited endurance | Erase before write; erased state reads as 0xFF; program granularity and alignment must be respected |
| External QSPI/OSPI NOR | Larger, XIP through memory-mapped mode possible, slower | Common for staging slots and large images |
| NAND / eMMC / SD | Block devices with bad-block management or internal controller | Used by Linux-class systems; wear-leveling and filesystem layer involved |
| SRAM | Fast, volatile | Used for stack, RAM-loaded images, and scratch work |
| OTP / eFuses | Write-once bits | Hold key hashes, lifecycle state, anti-rollback counters |
| Option bytes / protection registers | Configure read/write protection, boot address, debug lock | Protect the bootloader region from accidental or malicious modification |

#### 2.5 Flash Write Rules That Drive Design

1. A flash bit can be programmed from 1 to 0, but only an erase (of a whole sector) returns it to 1.
2. Programming granularity is device-specific (for example 4, 8, or 16 bytes); writes must be aligned and sized accordingly, and partial rewrites of a programmed unit are usually forbidden.
3. Erase and program operations are slow (milliseconds to hundreds of milliseconds per sector); executing from the same flash bank while erasing can stall the CPU unless the device supports read-while-write (dual-bank) or code runs from RAM.
4. Endurance is finite (often quoted in the order of thousands to hundreds of thousands of erase cycles per sector, depending on device).
5. Power loss during erase or program leaves the sector in an undefined or partially written state, and on ECC-protected flash reading such a region may raise an ECC error or bus fault on some devices.

---

### 3. Bootloader Architectures

| Architecture | Description | Pros | Cons |
| --- | --- | --- | --- |
| Single-stage bootloader | One bootloader region plus application | Simple | Bootloader update risks bricking unless protected |
| Immutable core + updatable second stage | Tiny protected first stage verifies and launches an updatable second stage and application | Recoverable; smallest attack surface in the immutable part | More complexity and flash use |
| Bootloader in application (IAP) | Application itself downloads and programs a new image into another region, then a bootloader swaps or selects | Uses the application's network stack and connectivity | Application must be trusted for download; larger attack surface |
| In-System Programming (ISP) via ROM bootloader or debug port | External tool writes flash through vendor protocol or SWD/JTAG | Available from day one, useful in factory | Must be disabled or protected in the field |
| Two-slot (A/B) | Two complete application slots, one active and one inactive | Atomic update, instant rollback | Double flash |
| Staging + swap | Download to a secondary slot (internal or external flash), bootloader swaps or copies | Works with one executable slot and external storage | Swap time, scratch wear, more bootloader logic |
| RAM-load | Bootloader copies and verifies the image into RAM then executes | Allows encrypted or compressed storage, XIP-less flash | Limited by RAM size, slower boot |

**Design guidance:** keep the immutable portion as small and simple as possible, because bugs in it cannot be patched. Make everything else updatable, with the update of the updater itself protected by the same atomicity and rollback rules.

---

### 4. Memory Layout and Jumping to the Application

#### 4.1 Flash Partitioning

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 470" width="100%" role="img" aria-labelledby="t3">
<title id="t3">Dual-Slot Flash Layout (svg_diagram)</title>
<rect x="0" y="0" width="640" height="470" fill="#ffffff" />
<text x="320" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Dual-Slot Flash Layout (svg_diagram)</text>
<rect x="150" y="44" width="340" height="56" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="320" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Bootloader (write-protected)</text>
<text x="320" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Trust anchor public key, slot selection, swap/verify logic</text>
<rect x="150" y="100" width="340" height="44" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="320" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Boot metadata: copy 1 and copy 2 (sequence + CRC)</text>
<rect x="150" y="144" width="340" height="104" fill="#dbeafe" stroke="#1e40af" stroke-width="1.5" />
<text x="320" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Slot A (primary)</text>
<text x="320" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Image header (version, size, hash, flags)</text>
<text x="320" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vector table and application code/data</text>
<text x="320" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Signature / trailer (swap state, confirm flag)</text>
<text x="320" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Executes from here in a swap design</text>
<rect x="150" y="248" width="340" height="104" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="320" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Slot B (secondary / staging)</text>
<text x="320" y="290" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Receives the downloaded candidate image</text>
<text x="320" y="306" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Same header and trailer structure as Slot A</text>
<text x="320" y="322" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">May live in external flash</text>
<rect x="150" y="352" width="340" height="40" fill="#ede9fe" stroke="#5b21b6" stroke-width="1.5" />
<text x="320" y="377" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Scratch area (optional, for swap with scratch)</text>
<rect x="150" y="392" width="340" height="44" fill="#ffedd5" stroke="#9a3412" stroke-width="1.5" />
<text x="320" y="419" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Persistent configuration / calibration data</text>
<text x="320" y="458" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Sizes are illustrative; real layouts follow sector sizes and image sizes.</text>
</svg>

Rules for a robust layout:

1. Align slot boundaries to erase-sector boundaries.
2. Keep persistent configuration and calibration data outside the slots so that an update never erases it, and version the data format so old and new firmware can both read it.
3. Place the image header so that the vector table that follows it meets the alignment required by `VTOR` (the required alignment is the next power of two at or above the vector table size, which depends on the number of interrupts the device supports; a 512-byte header is a common choice).
4. Protect the bootloader region with hardware write protection (option bytes, flash protection registers, or MPU rules), and lock debug access in production units.

#### 4.2 Linker Script Fragment

```ld
/* Application linked to run from slot A, after a 0x200-byte image header (illustrative) */
MEMORY
{
    BOOT   (rx)  : ORIGIN = 0x08000000, LENGTH = 64K
    META   (r)   : ORIGIN = 0x08010000, LENGTH = 8K
    SLOT_A (rx)  : ORIGIN = 0x08012000, LENGTH = 440K
    SLOT_B (rx)  : ORIGIN = 0x08080000, LENGTH = 440K   /* or external flash */
    RAM    (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}

/* Application region starts after the header so the vector table is aligned */
__app_header_size = 0x200;
__app_origin      = ORIGIN(SLOT_A) + __app_header_size;
```

The application's own linker script then places `.isr_vector` at `__app_origin`, and build tooling prepends or fills the header and appends the signature.

#### 4.3 Jumping to the Application (Cortex-M)

Before transferring control, the bootloader must validate the vector table, quiesce every resource it used, and set up the core state the application expects.

**Example**

```c
#include <stdint.h>
/* CMSIS device header provides SCB, SysTick, NVIC, __set_MSP, __disable_irq, __DSB, __ISB */

typedef void (*app_entry_t)(void);

#define SRAM_BASE_ADDR  0x20000000UL   /* illustrative */
#define SRAM_END_ADDR   0x20020000UL   /* illustrative: 128 KiB */
#define APP_MAX_SIZE    0x00070000UL   /* illustrative */

static int app_vectors_plausible(uint32_t app_base)
{
    uint32_t sp = *(const volatile uint32_t *)(app_base + 0u);
    uint32_t rv = *(const volatile uint32_t *)(app_base + 4u);

    if (sp < SRAM_BASE_ADDR || sp > SRAM_END_ADDR) return 0;  /* stack top must lie in SRAM */
    if ((rv & 1u) == 0u)                           return 0;  /* Thumb bit must be set       */
    if ((rv & ~1u) < app_base || (rv & ~1u) >= app_base + APP_MAX_SIZE) return 0;
    return 1;
}

void boot_jump_to_app(uint32_t app_base)
{
    uint32_t sp = *(const volatile uint32_t *)(app_base + 0u);
    uint32_t rv = *(const volatile uint32_t *)(app_base + 4u);

    __disable_irq();

    /* Stop SysTick and clear any pending/enabled interrupts inherited from the bootloader.
     * The number of NVIC registers depends on the device. */
    SysTick->CTRL = 0u;
    SysTick->LOAD = 0u;
    SysTick->VAL  = 0u;
    for (unsigned i = 0; i < (sizeof(NVIC->ICER) / sizeof(NVIC->ICER[0])); i++) {
        NVIC->ICER[i] = 0xFFFFFFFFu;
        NVIC->ICPR[i] = 0xFFFFFFFFu;
    }

    bsp_deinit_peripherals();   /* board-specific: stop DMA, disable UART/CAN/timers used by the bootloader,
                                   return clocks to a documented state */

    SCB->VTOR = app_base;       /* relocate the vector table (where supported) */
    __DSB();
    __ISB();

    __set_CONTROL(0u);          /* use MSP in privileged thread mode if the bootloader changed it */
    __set_MSP(sp);

    ((app_entry_t)rv)();        /* does not return */
    for (;;) { }
}
```

**Key Points**

- Skipping peripheral de-initialization is a classic source of "works after power-on but not after update" bugs, since the application inherits running DMA, pending interrupts, or an altered clock tree.
- Validate the stack pointer and reset vector before jumping; an erased (all 0xFF) slot yields values that fail these checks, which is a cheap first filter (not a security check).

---

### 5. Image Format, Integrity, and Authenticity

#### 5.1 Image Header and Trailer

An image carries metadata so the bootloader can make decisions without executing the image.

```c
#include <stdint.h>

#define IMG_MAGIC  0x464D5747u   /* illustrative constant */

typedef struct {
    uint32_t magic;            /* identifies a valid header                          */
    uint16_t hdr_version;      /* header format version                              */
    uint16_t hdr_size;         /* bytes; payload starts here                         */
    uint32_t img_size;         /* payload size in bytes                              */
    uint32_t load_addr;        /* 0 for execute-in-place, else RAM load address      */
    uint16_t ver_major;
    uint16_t ver_minor;
    uint16_t ver_patch;
    uint16_t reserved0;
    uint32_t build_num;
    uint32_t sec_version;      /* monotonic security version for anti-rollback       */
    uint32_t hw_compat_id;     /* target hardware/product family identifier          */
    uint32_t flags;            /* encrypted, compressed, recovery-capable, ...       */
    uint8_t  payload_sha256[32];
} img_header_t;                /* signature follows the payload (trailer / TLV area) */

_Static_assert(sizeof(img_header_t) == 72u, "unexpected header padding");
```

The signature must cover the **header and payload** (for example by signing the header plus the payload hash). If the security version or flags were outside the signed region, an attacker could edit them freely.

#### 5.2 Integrity vs. Authenticity

| Mechanism | Detects accidental corruption | Resists malicious modification | Typical use |
| --- | --- | --- | --- |
| CRC-16/CRC-32 | Yes | No (attacker can recompute) | Transport framing, quick sanity check, metadata |
| Cryptographic hash (SHA-256) | Yes | Only if the hash itself is protected | Part of signed manifest |
| Message Authentication Code (HMAC, CMAC) | Yes | Yes, with a shared secret key | Devices with secure key storage; symmetric key compromise risk across a fleet |
| Digital signature (ECDSA P-256, Ed25519, RSA) | Yes | Yes; device holds only the public key | Standard for firmware authenticity |

Digital signatures are preferred because compromising one device does not reveal a key that can sign firmware for the fleet. Verification cost in software on Cortex-M class devices is commonly in the range of tens to a few hundred milliseconds depending on algorithm, library, and clock speed [Inference; benchmark on the target].

#### 5.3 Image Validation Flow

```c
typedef enum { IMG_OK = 0, IMG_ERR_HDR, IMG_ERR_HW, IMG_ERR_HASH,
               IMG_ERR_SIG, IMG_ERR_ROLLBACK } img_status_t;

img_status_t image_verify(uint32_t slot_base, uint32_t min_sec_version)
{
    const img_header_t *h = (const img_header_t *)slot_base;

    if (h->magic != IMG_MAGIC || h->hdr_size < sizeof *h || h->img_size == 0u ||
        h->img_size > APP_MAX_SIZE) {
        return IMG_ERR_HDR;
    }
    if (h->hw_compat_id != PRODUCT_HW_ID) {
        return IMG_ERR_HW;                              /* wrong product or hardware family */
    }
    if (h->sec_version < min_sec_version) {
        return IMG_ERR_ROLLBACK;                        /* downgrade attempt */
    }

    uint8_t digest[32];
    sha256_flash(slot_base + h->hdr_size, h->img_size, digest);   /* streaming hash over the payload */
    if (ct_memcmp(digest, h->payload_sha256, sizeof digest) != 0) {  /* constant-time compare */
        return IMG_ERR_HASH;
    }

    const uint8_t *sig = (const uint8_t *)(slot_base + h->hdr_size + h->img_size);
    /* Signature is computed over header bytes (with payload_sha256 inside). */
    if (!ecdsa_p256_verify(TRUSTED_PUBKEY, (const uint8_t *)h, sizeof *h, sig)) {
        return IMG_ERR_SIG;
    }
    return IMG_OK;
}
```

**Key Points**

- Check **hardware compatibility** and **security version** before spending time on cryptography.
- Verify the signature over data that is **already in its final location** and read from trusted storage, to avoid time-of-check/time-of-use (TOCTOU) attacks where an attacker swaps contents (for example on an external flash bus) between verification and use.
- Use constant-time comparison for digests and MACs.
- Where fault-injection (voltage or clock glitching) is in the threat model, critical decisions are commonly made with redundant checks, complementary-value flags, and randomized timing; consult the device vendor's hardening guidance.

---

### 6. Update Strategies

#### 6.1 Comparison

| Strategy | How it works | Atomic? | Flash cost | Notes |
| --- | --- | --- | --- | --- |
| Overwrite in place (single slot) | Erase and program the running image directly | No | 1x | Power loss yields a bricked device unless a recovery loader exists; acceptable only with a robust recovery path |
| Overwrite from staging | Download to staging area, verify, then bootloader erases and copies over the primary slot | Only if copy is resumable and metadata-driven | 2x | Simple and common ("overwrite-only" mode) but no automatic revert to old image |
| Swap with scratch / swap with move | Bootloader exchanges contents of primary and secondary slots sector by sector using a scratch area or a one-sector move, with progress recorded in a trailer | Yes (resumable) | 2x (+ scratch) | Supports test/revert because old image remains in the secondary slot |
| Dual-bank / A/B with direct execution (XIP from either slot) | Both slots are linked to execute from their own address (or position-independent); bootloader simply selects one | Yes | 2x | No copy time; needs relocatable or per-slot-linked builds, or bank-swap hardware |
| RAM load | Verify and copy image to RAM, then execute | Yes | 2x flash + RAM | Allows encrypted/compressed storage |
| Delta (differential) | Transfer only the difference from the running version, reconstruct new image in staging | Depends on apply step | 2x | Saves bandwidth; needs exact base version; tooling such as bsdiff-family or MCU-oriented patchers |
| Modular / partial updates | Update individual modules (for example a communication stack, parameter set, or FPGA bitstream) | Per module | Varies | Requires a version/compatibility matrix across modules |
| Filesystem/rootfs A/B (Linux) | Write whole root filesystem to the inactive partition, switch boot target | Yes | 2x storage | Used by RAUC, SWUpdate, Mender, and similar frameworks |
| Image-based with content addressing (for example OSTree) | Transactional deployment of filesystem trees with atomic switch | Yes | Shared content saves space | Suitable for larger Linux-based gateways |

#### 6.2 Update Sequence

```mermaid
flowchart TD
    A["Update service publishes signed manifest + image"] --> B["Device checks compatibility and version policy"]
    B -->|reject| Z["Report failure reason"]
    B -->|accept| C["Download to staging slot (resumable)"]
    C --> D["Verify hash and signature in staging"]
    D -->|fail| Z
    D -->|ok| E["Write boot metadata: pending, trial boots = N"]
    E --> F["Reboot at safe moment"]
    F --> G["Bootloader verifies pending image again"]
    G -->|fail| H["Revert to previous image"]
    G -->|ok| I["Boot new image in trial mode"]
    I --> J["Application self-test and health checks"]
    J -->|pass| K["Application confirms image"]
    J -->|fail or watchdog reset| H
    K --> L["New image permanent, report success"]
    H --> M["Report rollback to update service"]
```

#### 6.3 Image Lifecycle State Machine

```mermaid
stateDiagram-v2
    [*] --> Empty
    Empty --> Downloading: start transfer
    Downloading --> Staged: transfer complete
    Downloading --> Empty: abort or error
    Staged --> Rejected: signature, version or hardware check fails
    Staged --> Pending: verified and scheduled for trial boot
    Pending --> Confirmed: application confirms after self-test
    Pending --> Reverted: watchdog reset, boot limit or no confirmation
    Reverted --> Empty: slot erased or reused
    Rejected --> Empty: slot erased
    Confirmed --> Superseded: newer image confirmed
    Superseded --> Empty: slot reclaimed
```

---

### 7. Rollback, Recovery, and Power-Loss Safety

#### 7.1 Trial Boot and Confirmation

A newly installed image is first run in a **trial** (test) mode. It becomes permanent only when the application explicitly **confirms** it after self-tests (for example: communications up, sensors plausible, control loop running, peer handshake completed). If the image crashes, hangs (watchdog reset), or simply never confirms within a bounded number of boots, the bootloader **reverts** to the previous image.

A **watchdog timer** is an independent hardware timer that resets the processor if software does not service it in time. It turns a hang into a reset, which a boot-counter then converts into a rollback.

#### 7.2 Boot Metadata With Power-Fail Tolerance

Boot state must survive a power cut at any instant. A widely used approach keeps **two copies** of the metadata in different sectors, each with a sequence number and CRC; the bootloader uses the valid copy with the highest sequence number, and updates always write the *other* copy.

```c
#include <stdint.h>
#include <stdbool.h>

#define SLOT_NONE 0xFFu

typedef struct {
    uint32_t seq;               /* increments on every commit                       */
    uint8_t  active_slot;       /* confirmed slot                                   */
    uint8_t  pending_slot;      /* slot under trial, or SLOT_NONE                   */
    uint8_t  trial_boots_left;  /* remaining trial attempts                         */
    uint8_t  reserved;
    uint32_t min_sec_version;   /* anti-rollback floor (mirrored in OTP/counter)    */
    uint32_t crc32;             /* over all preceding fields                        */
} boot_meta_t;

static bool meta_valid(const boot_meta_t *m)
{
    return m->crc32 == crc32_compute(m, offsetof(boot_meta_t, crc32));
}

/* Serial-number arithmetic tolerates sequence wrap-around. */
static bool seq_newer(uint32_t a, uint32_t b) { return (int32_t)(a - b) > 0; }

bool meta_load(boot_meta_t *out)
{
    const boot_meta_t *c0 = (const boot_meta_t *)META_SECTOR_0;
    const boot_meta_t *c1 = (const boot_meta_t *)META_SECTOR_1;
    bool v0 = meta_valid(c0), v1 = meta_valid(c1);

    if (v0 && v1) { *out = seq_newer(c1->seq, c0->seq) ? *c1 : *c0; return true; }
    if (v0)       { *out = *c0; return true; }
    if (v1)       { *out = *c1; return true; }
    return false;   /* first boot or both corrupted: fall back to factory defaults */
}

void meta_store(const boot_meta_t *current, boot_meta_t next)
{
    next.seq  = current->seq + 1u;
    next.crc32 = crc32_compute(&next, offsetof(boot_meta_t, crc32));
    uint32_t target = (current == (const boot_meta_t *)META_SECTOR_0) ? META_SECTOR_1 : META_SECTOR_0;
    flash_erase_sector(target);
    flash_program_verified(target, &next, sizeof next);   /* commit only counts once CRC is valid */
}
```

#### 7.3 Boot Decision Logic

```c
void boot_main(void)
{
    boot_meta_t m;
    if (!meta_load(&m)) { meta_factory_default(&m); }

    if (m.pending_slot != SLOT_NONE) {
        if (m.trial_boots_left > 0u &&
            image_verify(slot_base(m.pending_slot), m.min_sec_version) == IMG_OK) {
            boot_meta_t n = m;
            n.trial_boots_left--;              /* consume a trial before running it */
            meta_store(&m, n);
            boot_jump_to_app(slot_base(m.pending_slot) + IMG_HDR_SIZE);
        }
        /* trial exhausted or image invalid: revert */
        boot_meta_t n = m;
        n.pending_slot = SLOT_NONE;
        meta_store(&m, n);
        m = n;
    }

    if (image_verify(slot_base(m.active_slot), m.min_sec_version) == IMG_OK) {
        boot_jump_to_app(slot_base(m.active_slot) + IMG_HDR_SIZE);
    }
    uint8_t other = (uint8_t)(1u - m.active_slot);
    if (image_verify(slot_base(other), m.min_sec_version) == IMG_OK) {
        boot_jump_to_app(slot_base(other) + IMG_HDR_SIZE);   /* last-known alternative */
    }
    enter_recovery_mode();   /* no valid image: wait for a new one over a trusted transport */
}
```

The application confirms success by setting `active_slot = pending_slot`, `pending_slot = SLOT_NONE` through the same two-copy commit routine.

#### 7.4 Atomicity Techniques

| Technique | Purpose |
| --- | --- |
| Commit flag written last | The state change becomes effective only after all data is in place and verified |
| Two-copy metadata with sequence and CRC | Survives power loss while writing metadata |
| Swap progress recorded in trailer | Lets an interrupted swap resume without losing either image |
| Erase-before-write verified by read-back | Detects marginal flash and incomplete erase |
| Brown-out detection and supply monitoring | Avoids starting erase/program when supply is unstable |
| Watchdog serviced during long erase/copy | Prevents reset during legitimate long operations (watchdog behavior and reconfigurability vary by device; some independent watchdogs cannot be stopped once started) |
| Never erase the only valid image before a replacement is verified | Preserves recoverability |

#### 7.5 Recovery Paths

- **Second valid slot** (automatic fallback).
- **Golden (factory) image** stored read-only, used when both slots fail.
- **Recovery mode in the bootloader** that accepts a signed image over UART, USB, CAN, or Ethernet.
- **ROM bootloader/DFU** as last resort (protected by secure-boot configuration where available).

---

### 8. Security Architecture for Updates

#### 8.1 Threat Model

| Threat | Example | Countermeasure |
| --- | --- | --- |
| Malicious firmware | Attacker pushes modified image through an exposed interface | Digital signature verified by immutable/trusted code; public key (or its hash) in protected memory |
| Downgrade | Reinstall an older signed image with a known vulnerability | Security version enforced with monotonic counter or OTP fuses |
| Tampering in storage | Modify image in external flash | Verify after staging and again at boot; encrypt and authenticate; bind to device where appropriate |
| TOCTOU | Swap content between check and use | Verify from the final location; avoid untrusted shared buffers |
| Key compromise | Signing key leaked | Offline root key in HSM, separate release keys, key rotation and revocation strategy |
| Extraction of firmware (IP theft) | Reading flash via debug port or sniffing update | Read-out protection, debug lock, encrypted images |
| Fault injection | Glitching the signature check | Redundant checks, hardware secure-boot features, randomized delays |
| Rogue update server / man-in-the-middle | Attacker impersonates server | Mutual TLS for transport plus end-to-end signed manifests independent of transport |
| Bootloader compromise | Attacker replaces the bootloader | Hardware write protection, immutable first stage, signed second stage |
| Supply-chain attack | Malicious component in build | Reproducible builds, SBOM, signed build provenance, hardened CI/CD |

#### 8.2 Chain of Trust and Key Management

1. The **root of trust** is immutable: boot ROM plus a public-key hash programmed in OTP/fuses (or immutable flash).
2. Each stage verifies the next using keys carried in or derived from the trusted previous stage.
3. Private keys never reside on devices; they are held in HSMs, with signing performed in controlled release pipelines requiring approvals.
4. Use separate keys for separate purposes (bootloader, application, configuration), support **multiple key slots** for rotation, and plan revocation (for example, by key-index counters in OTP).
5. Protect the update path itself with a strict policy: which versions may replace which, and under what conditions (hardware ID, customer ID, feature flags).

#### 8.3 Confidentiality of Images

Encrypting images protects intellectual property and hides vulnerabilities from casual inspection. Common designs use a symmetric cipher (for example AES in CTR or GCM mode) with a per-image key that is wrapped for the target device (for example with ECIES or RSA-OAEP), or device-unique keys. Encryption never replaces signing: **authenticate first, then decrypt and use.** Some bootloader frameworks support encrypted image slots in particular update modes; check the documentation for your version.

#### 8.4 Measured Boot and Attestation

**Measured boot** records a cryptographic measurement (hash) of each boot stage into a protected register or secure element; a remote verifier can later request signed evidence (**attestation**) to decide whether a device runs approved software. Device-identity frameworks such as DICE (Device Identifier Composition Engine) derive stage-specific identities from measurements, which is useful for MCU-class devices without a full TPM.

#### 8.5 Hardware Support

| Feature | Role |
| --- | --- |
| Secure boot ROM with OTP key hash | Authenticates first-stage code |
| TrustZone-M (Armv8-M) / secure world | Isolates keys and update verification from application code |
| Hardware crypto accelerators, PUF, secure elements | Speed and protect key material |
| Flash read/write protection, execute-only regions, MPU | Protect bootloader and secrets |
| Debug authentication or lock | Prevents runtime tampering via SWD/JTAG |
| Monotonic counters / fuses | Anti-rollback |

#### 8.6 Standards and Frameworks (Verify Current Editions)

- **IETF SUIT** (Software Updates for Internet of Things): RFC 9019 describes an update architecture for IoT devices, RFC 9124 a manifest information model, and a manifest format specification defines the signed metadata that drives an update.
- **Uptane**: security framework for automotive over-the-air updates, built on principles from The Update Framework (TUF) with compromise resilience.
- **IEC 62443-4-1 / 62443-4-2**: secure development lifecycle and component security requirements for industrial automation, including requirements on update authenticity and boot integrity.
- **NIST SP 800-193**: platform firmware resiliency guidelines (protection, detection, recovery).
- **UNECE R156 / ISO 24089**: software update management for road vehicles.
- **OMA LwM2M Firmware Update object**, **TR-069**, and vendor device-management protocols for remote orchestration.

---

### 9. Transport Mechanisms and Protocols

| Transport | Typical use | Notes |
| --- | --- | --- |
| UART with XMODEM/YMODEM or custom framing | Factory and service access | Needs CRC, sequence numbers, retries, timeouts |
| USB DFU | Service tools, desktop programming | Standard USB class; often vendor ROM support |
| CAN / CAN-FD with ISO-TP (ISO 15765-2) and UDS (ISO 14229) | Automotive and mobile machinery ECUs | Standard flash programming service sequence |
| CANopen (SDO/object dictionary firmware download) | Industrial CAN devices | Device-profile dependent |
| Modbus/serial file transfer | Legacy industrial devices | Slow, vendor-specific |
| EtherCAT File access over EtherCAT (FoE) | EtherCAT sub-devices | Bootstrap state used for firmware download |
| PROFINET / Ethernet/IP vendor mechanisms | PLC-managed device updates | Often engineered via the control system's tooling |
| TFTP / HTTP(S) / MQTT / CoAP | Connected devices and gateways | Use TLS/DTLS and signed manifests |
| LwM2M, OPC UA based device management | Device-management platforms | Orchestration and status reporting |
| Bluetooth LE DFU, Zephyr MCUmgr/SMP | Commissioning and field service via mobile apps | Image upload, test, confirm commands |
| USB stick or SD card | Air-gapped plants | Offline signed package; operator-driven |

#### 9.1 UDS Flash Programming Sequence

The following is the general shape of a UDS-based programming flow. Exact sequence, identifiers, and security access algorithms are defined per OEM and per ECU specification.

```mermaid
sequenceDiagram
    participant T as Tester (flash tool)
    participant E as ECU bootloader
    T->>E: 0x10 DiagnosticSessionControl (programming session)
    E-->>T: positive response
    T->>E: 0x27 SecurityAccess (request seed)
    E-->>T: seed
    T->>E: 0x27 SecurityAccess (send key)
    E-->>T: access granted
    T->>E: 0x31 RoutineControl (EraseMemory 0xFF00)
    E-->>T: erase complete
    T->>E: 0x34 RequestDownload (address, size)
    E-->>T: max block length
    loop every data block
        T->>E: 0x36 TransferData (block counter, data)
        E-->>T: 0x76 acknowledge
    end
    T->>E: 0x37 RequestTransferExit
    E-->>T: positive response
    T->>E: 0x31 RoutineControl (check / verify 0xFF01)
    E-->>T: verification result
    T->>E: 0x11 ECUReset
```

**Key Points**

- UDS seed-and-key access control limits who may start a programming session, but it is typically not a substitute for signature verification of the image; the bootloader should still authenticate the received image cryptographically.
- Transport-level CRC or checksums protect against corruption on the wire only.

#### 9.2 Custom Serial Bootloader Protocol

A minimal framed protocol for a UART or RS-485 bootloader:

| Field | Size | Purpose |
| --- | --- | --- |
| SOF | 1 byte | Start-of-frame marker |
| Command | 1 byte | `INFO`, `ERASE`, `WRITE`, `VERIFY`, `ACTIVATE`, `RESET` |
| Sequence | 1 to 2 bytes | Detect lost/duplicate frames |
| Length | 2 bytes | Payload size (bounded) |
| Payload | N bytes | Address/size or data chunk |
| CRC | 2 or 4 bytes | Detect corruption |

```c
typedef enum { CMD_INFO = 1, CMD_ERASE, CMD_WRITE, CMD_VERIFY, CMD_ACTIVATE, CMD_RESET } cmd_t;

static resp_t handle_frame(const frame_t *f)
{
    if (!frame_crc_ok(f) || f->len > MAX_PAYLOAD) return RESP_BAD_FRAME;
    if (f->seq != expected_seq && f->seq != expected_seq - 1u) return RESP_BAD_SEQ;  /* allow retransmit */

    switch (f->cmd) {
    case CMD_INFO:     return reply_info();                  /* bootloader version, slot sizes, HW ID */
    case CMD_ERASE:    return erase_staging_slot();
    case CMD_WRITE: {
        uint32_t off = rd_u32(f->payload);
        if (off > STAGING_SIZE || off + f->len - 4u > STAGING_SIZE) return RESP_RANGE;
        return flash_write_verified(STAGING_BASE + off, f->payload + 4u, f->len - 4u) == HAL_OK
               ? RESP_OK : RESP_FLASH_ERR;                   /* write-through, read-back compare */
    }
    case CMD_VERIFY:   return image_verify(STAGING_BASE, min_sec_version()) == IMG_OK
                              ? RESP_OK : RESP_AUTH_FAIL;    /* authenticity is decided here, not by the CRC */
    case CMD_ACTIVATE: return schedule_trial_boot();         /* write metadata, then reset on command */
    case CMD_RESET:    system_reset();                       /* does not return */
    default:           return RESP_UNKNOWN;
    }
}
```

#### 9.3 Flash Programming With Read-Back Verification

```c
hal_status_t flash_write_verified(uint32_t addr, const void *data, size_t len)
{
    const uint8_t *src = (const uint8_t *)data;
    uint8_t unit[FLASH_PROG_UNIT];                       /* device programming granularity, e.g. 8 or 16 */

    if ((addr % FLASH_PROG_UNIT) != 0u) return HAL_ERR_PARAM;

    for (size_t off = 0; off < len; off += FLASH_PROG_UNIT) {
        size_t n = (len - off < FLASH_PROG_UNIT) ? (len - off) : FLASH_PROG_UNIT;
        memset(unit, 0xFF, sizeof unit);                  /* pad last partial unit with the erased value */
        memcpy(unit, src + off, n);

        if (flash_program_unit(addr + off, unit) != HAL_OK) return HAL_ERR_IO;
        if (memcmp((const void *)(addr + off), unit, FLASH_PROG_UNIT) != 0) return HAL_ERR_IO;
    }
    return HAL_OK;
}
```

---

### 10. Worked Example: MCUboot With Zephyr

MCUboot is an open-source secure bootloader widely used with Zephyr and other RTOSes. It supports signed images (for example ECDSA P-256, Ed25519, RSA), image headers with TLV (type-length-value) trailers, and several update modes (for example overwrite-only, swap with scratch, swap with move, direct execute-in-place, and RAM load, depending on version and port). Option names and APIs differ between releases; consult the documentation for the version in use.

**Example**

Key generation and signing with `imgtool`:



```
imgtool keygen -k root-ec-p256.pem -t ecdsa-p256

imgtool sign --key root-ec-p256.pem \
             --header-size 0x200 --align 8 \
             --version 1.2.3+0 --slot-size 0x60000 \
             --pad-header app.bin app_signed.bin
```

Application code that performs a trial-boot self-test and confirms the image:

```c
#include <zephyr/kernel.h>
#include <zephyr/dfu/mcuboot.h>
#include <zephyr/sys/reboot.h>

static int self_test(void)
{
    /* Examples: fieldbus link up, sensor plausibility, actuator safe state reachable,
     * configuration readable, time sync established. Return 0 on success. */
    return 0;
}

int main(void)
{
    if (!boot_is_img_confirmed()) {           /* we are running a test image */
        if (self_test() == 0) {
            boot_write_img_confirmed();       /* make this image permanent */
        } else {
            sys_reboot(SYS_REBOOT_COLD);      /* unconfirmed image: bootloader reverts on next boot */
        }
    }
    /* ... normal application start ... */
    return 0;
}
```

Requesting an update after a new image was uploaded into the secondary slot (for example through an MCUmgr/SMP transport):

```c
#include <zephyr/dfu/mcuboot.h>

int activate_uploaded_image(void)
{
    int rc = boot_request_upgrade(BOOT_UPGRADE_TEST);   /* test = revert unless confirmed; PERMANENT skips the trial */
    if (rc == 0) {
        sys_reboot(SYS_REBOOT_COLD);
    }
    return rc;
}
```

**Output** (conceptual sequence): the device reboots, MCUboot verifies the secondary image and swaps it into the primary slot, the new application runs, confirms itself after the self-test, and the swap becomes permanent. If the application crashes or never confirms, the next reset causes MCUboot to swap back to the old image.

#### 10.1 Other Real-World Schemes

| Platform | Mechanism (summary) |
| --- | --- |
| ESP-IDF | Two OTA application partitions plus an OTA data partition; new image boots as "pending verify" and the application calls `esp_ota_mark_app_valid_cancel_rollback()` to confirm (or triggers rollback) when the rollback feature is enabled |
| Vendor dual-bank MCUs | Hardware bank swap: the new image is written to the inactive bank and a register/option bit swaps the banks at reset |
| Nordic and other BLE SoCs | Bootloader with DFU over BLE/serial, signed packages, bank layouts with dual-bank or single-bank modes |
| Embedded Linux | U-Boot with A/B scheme, boot counters, and frameworks such as RAUC, SWUpdate, or Mender |

---

### 11. Embedded Linux Boot and Update

#### 11.1 Verified Boot Chain

1. **Boot ROM** loads and authenticates the SPL (using a key hash in fuses).
2. **SPL** initializes DRAM and loads the secure monitor/TEE and U-Boot, authenticating them.
3. **U-Boot** loads a **FIT image** (Flattened Image Tree, a container that can hold kernel, device tree, and initramfs with hashes and signatures) and verifies its signature against a public key embedded in U-Boot's device tree.
4. **Kernel** mounts the root filesystem; **dm-verity** (device-mapper verity) can verify blocks of a read-only root filesystem against a signed Merkle-tree root hash at read time.
5. Userspace update agent manages later updates.

#### 11.2 A/B Root Filesystem With Boot Counter

U-Boot environment variables implement trial booting. Details (variable names, whether `upgrade_available` gates the counter, persistence backend) depend on the U-Boot version and configuration.



```
# Conceptual environment (simplified)
setenv bootlimit 3
setenv upgrade_available 0
setenv boot_slot a
setenv boot_a 'setenv bootargs root=/dev/mmcblk0p2 rootwait ro; load mmc 0:2 ${loadaddr} /boot/fitImage; bootm ${loadaddr}'
setenv boot_b 'setenv bootargs root=/dev/mmcblk0p3 rootwait ro; load mmc 0:3 ${loadaddr} /boot/fitImage; bootm ${loadaddr}'
setenv bootcmd 'run boot_${boot_slot}'
setenv altbootcmd 'if test ${boot_slot} = a; then setenv boot_slot b; else setenv boot_slot a; fi; setenv upgrade_available 0; saveenv; run bootcmd'
```

The update agent, after writing the inactive partition, sets `boot_slot` to the new slot and `upgrade_available` to 1. Each boot increments `bootcount`; when `bootcount` exceeds `bootlimit` the bootloader runs `altbootcmd`, returning to the old slot. After a successful health check, userspace resets `bootcount` and `upgrade_available` (for example with `fw_setenv`).

#### 11.3 Linux Update Frameworks

| Framework | Characteristics |
| --- | --- |
| RAUC | Signed bundles, slot-based A/B, hooks, integration with U-Boot/GRUB/barebox |
| SWUpdate | Flexible `.swu` images, handlers for partitions/files/scripts, Lua extensibility, suricatta client for back-end integration |
| Mender | Client plus hosted or self-hosted server, artifacts, deployments, rollback |
| OSTree-based (for example via Yocto layers) | Atomic filesystem tree deployments with deltas |
| Container/OCI-based | Application-level updates on top of a stable host OS; host OS still needs a bootloader-level update path |

---

### 12. Fleet-Level Over-the-Air Architecture for Industry 4.0

```mermaid
flowchart LR
    A["CI/CD build (reproducible, SBOM)"] --> B["Test: unit, HIL, fault injection"]
    B --> C["Sign release (HSM, approvals)"]
    C --> D["Release repository + manifest"]
    D --> E["Campaign manager (cohorts, windows, policy)"]
    E --> F["Update server / device management"]
    F --> G["Gateway or device update client"]
    G --> H["Bootloader: verify, trial boot, confirm or roll back"]
    H --> I["Telemetry: status, versions, failures"]
    I --> E
```

Fleet concerns specific to CPS:

1. **Compatibility matrix:** map hardware revision, bootloader version, and application version to permitted update paths; block unsafe combinations (for example, an application that needs a newer bootloader feature).
2. **Multi-component consistency:** a machine may contain drive, safety controller, HMI, and I/O modules whose versions must be compatible; use atomic or coordinated campaigns with a manifest that lists all components, or define explicit version ranges.
3. **Safe-state preconditions:** update only when the machine is in a defined safe state (motion stopped, process idle, interlocks engaged), and refuse updates otherwise. Safety-related software changes normally require impact analysis and re-verification under the applicable functional-safety process (for example IEC 61508 or ISO 13849 derived procedures).
4. **Staged rollout:** canary cohort, then progressively larger cohorts, with automatic halt criteria (failure rate, rollback rate, telemetry anomalies).
5. **Offline and air-gapped sites:** signed update packages delivered by service laptop or removable media, with the same verification rules as online updates.
6. **Gateways as update proxies:** a gateway downloads once and distributes to downstream fieldbus devices; the gateway should forward signed artifacts, not re-sign them blindly, so end devices can verify the original publisher.
7. **Audit and traceability:** log who approved, what was deployed where, and with what result, supporting regulatory and incident-response needs.
8. **Bandwidth and data costs:** for constrained links, delta updates and compression matter.

**Example (bandwidth):** a fleet of 10,000 devices each receiving a 512 KiB full image transfers about $10000 \cdot 524288 \approx 5.24\,\text{GB}$. If a delta patch is about 10% of the image size, the campaign transfers roughly 0.52 GB, at the price of requiring each device to hold the exact base version and apply the patch correctly.

---

### 13. Timing, Endurance, and Capacity Calculations

#### 13.1 Update Duration

$$t_{update} = t_{transfer} + t_{erase} + t_{program} + t_{verify}, \qquad t_{transfer} = \frac{S}{R_{eff}}$$

where $S$ is the image size and $R_{eff}$ is the **effective** application-level throughput (well below the raw bit rate because of protocol overhead, flow control, and flash programming stalls).

**Example (CAN):** classic CAN at 500 kbit/s, 11-bit identifiers, 8-byte frames, with ISO-TP consecutive frames carrying 7 payload bytes each. A standard data frame with 8 data bytes is about 111 bits without bit stuffing, so the frame rate is at most $500000 / 111 \approx 4505$ frames/s, giving at most $4505 \cdot 7 \approx 31.5\,\text{KB/s}$. A 512 KiB image therefore needs at least $524288 / 31531 \approx 16.6$ s; allowing for worst-case bit stuffing the lower bound grows to about 20 s. Real programming sessions are typically several times longer because of flow-control waits, flash erase and program time, and verification; measure on the target.

#### 13.2 Boot Time Budget

$$t_{boot} = t_{rom} + t_{bl} + t_{hash} + t_{sig} + t_{app}, \qquad t_{hash} = \frac{S}{\theta_{hash}}$$

with $\theta_{hash}$ the hash throughput (software or hardware accelerated). A design trade-off exists between **verifying the full image and signature at every boot** (strongest guarantee, longest boot) and **verifying the signature only at install time** and later relying on a protected hash or MAC check (faster boot, but the integrity of the stored reference value must then be protected). Machines with tight restart-time requirements often use hardware hash acceleration or authenticated flash features [design choice; evaluate against the threat model].

#### 13.3 Flash Wear

If the most-erased sector (for example a scratch sector) is erased $n$ times per update and its endurance is $E$ cycles, then

$$N_{updates} \le \frac{E}{n}$$

**Example:** in a swap-with-scratch design where the scratch sector is erased about once per swapped sector, a 512 KiB image on 4 KiB sectors means $n \approx 128$ erases of the scratch sector per update. With $E = 10000$, the scratch sector would wear out after only about 78 updates (or about 39 update-plus-revert pairs). [Inference: approximate, depends on the exact algorithm and on whether the swap is repeated for revert; mitigate with swap-using-move style algorithms, larger endurance flash, or spreading scratch usage.] Metadata sectors also need an endurance budget: a two-copy scheme writing on every boot-state change wears each copy at about half the commit rate.

---

### 14. Testing and Validation

The update path is the most failure-prone part of a product and deserves systematic fault injection.

| Test | Method | Expected result |
| --- | --- | --- |
| Power cut at every flash operation | Emulator or programmable supply interrupting at each erase/program step | Device always boots a valid complete image (old or new) |
| Truncated or interrupted download | Drop link at random offsets | Partial image never activated; transfer resumable or restartable |
| Corrupted payload / header bit flips | Flip bits in staged image | Hash/signature check fails; image rejected |
| Wrong signature, wrong key, expired or revoked key | Sign with unauthorized key | Rejected |
| Downgrade attempt | Install older signed version with lower security version | Rejected by anti-rollback |
| Wrong hardware ID | Image for different product | Rejected |
| Crashing new image | Image that faults early or hangs | Watchdog reset, boot-count exhaustion, automatic rollback |
| Image that never confirms | Omit confirmation | Automatic revert after the trial limit |
| Both slots invalid | Erase both | Recovery mode reachable via trusted transport |
| Metadata corruption | Corrupt one or both copies | Fallback to valid copy or factory defaults |
| Bootloader self-update interruption | Cut power during second-stage update | Immutable first stage recovers |
| Long-duration soak | Repeated update/rollback cycles | No leaks, no excessive wear, no state drift |
| Timing tests | Measure boot and update time on target | Within budgets |

Tooling options: instruction-level simulators and emulators (for example QEMU, Renode) with fault injection hooks, hardware-in-the-loop rigs with programmable power supplies, automated CI runs of the full update sequence, and static analysis plus coding standards (MISRA C) for the bootloader code. Fuzzing the image parser and the transport protocol handlers is particularly valuable because they process attacker-controlled input before any authentication has succeeded.

---

### 15. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Relying on CRC for security | Anyone can forge an image | Use digital signatures |
| Erasing the running image before the new one is verified | Bricked device on failure | Stage first, verify, then switch |
| No rollback or confirmation mechanism | A faulty release strands the entire fleet | Trial boot, watchdog, confirm |
| Unsigned or weakly protected metadata | Attacker flips flags or versions | Sign everything that influences decisions; protect anti-rollback state in OTP/monotonic counters |
| Verification of a copy, execution of the original | TOCTOU window | Verify where it runs, or from protected memory |
| Vector table or stack mis-validation | Hard fault at jump | Validate SP/reset vector, align VTOR |
| Not de-initializing peripherals before jump | Application starts in unexpected state | Explicit hand-off contract and de-init |
| Ignoring flash alignment and granularity | Program errors, silent corruption | Align, pad with erased value, read back |
| Watchdog resets during long erase | Endless reset loop | Service or configure watchdog for worst-case operations |
| Metadata in a single sector | Power loss corrupts state | Two-copy with sequence and CRC |
| Forgetting to version persistent configuration | New firmware cannot read old config or vice versa | Versioned, migratable config with rollback-compatible format |
| Leaving debug and ROM boot paths open | Bypass of secure boot | Lock debug; restrict boot modes; use authenticated ROM paths |
| Shared private signing key on build servers | Fleet-wide compromise | HSM-backed signing, approvals, key hierarchy |
| Updating safety-related software without change control | Safety case invalidated | Integrate updates into functional-safety change management |
| Untested bootloader update | Unrecoverable devices | Keep the first stage immutable and test its update path |
| No telemetry on update outcomes | Silent fleet degradation | Report states, versions, and failure reasons |

---

### 16. Design Checklist

- Is there an immutable (or hardware-protected) root of trust, and does each stage authenticate the next?
- Does the device always retain a bootable image, even if power fails at any instant?
- Are image headers, versions, flags, and hardware IDs covered by the signature?
- Is there anti-rollback with state protected in fuses or monotonic counters?
- Are trial boot, confirmation, watchdog-driven revert, and a recovery path implemented and tested?
- Are debug ports, ROM bootloaders, and unused update interfaces locked down in production?
- Are keys managed in an HSM-backed pipeline with rotation and revocation plans?
- Are updates constrained by safe-state preconditions and compatibility rules?
- Are flash endurance, update time, and boot time calculated and measured on target hardware?
- Are all fault-injection tests automated in CI, including power-cut testing?
- Is there an observability loop (campaign status, rollback rates) with halt criteria?
- Are the relevant standards (IEC 62443, functional safety, sector regulations) mapped to the design and verified for the current editions?

**Conclusion**

Bootloaders and firmware update mechanisms turn a deployed device from a static product into a maintainable, securable, and recoverable system. The essential engineering principles are a minimal immutable root of trust, atomic and power-fail-safe state transitions, cryptographic authenticity with anti-rollback, trial-boot-and-confirm semantics with automatic rollback, and rigorous fault-injection testing. At fleet scale, these device-level guarantees must be complemented by compatibility management, staged rollouts, safe-state gating, and traceable release processes. Decisions about slot layout, swap strategy, transport, and boot-time verification are trade-offs among flash cost, boot time, update duration, flash wear, and security strength, and they should be made from explicit calculations and measurements on the target hardware.

**Related Topics**

- Secure boot, hardware roots of trust, and TrustZone-M/TF-M
- Cryptography for embedded systems (ECDSA, Ed25519, AES-GCM, key wrapping, hardware accelerators)
- MCUboot configuration and porting (swap modes, image trailers, encrypted images)
- U-Boot, FIT images, dm-verity, and Yocto-based update frameworks (RAUC, SWUpdate, Mender)
- IETF SUIT manifests and Uptane for over-the-air updates
- UDS (ISO 14229) and ISO-TP diagnostics for ECU reprogramming
- Flash memory management, wear leveling, and filesystems for embedded storage
- Watchdogs, fault detection, and safe-state design
- Device management protocols (LwM2M, OPC UA, TR-069) and fleet orchestration
- Functional safety change management (IEC 61508, ISO 26262) for software updates
- Supply-chain security, reproducible builds, and SBOM
- Fault-injection testing and hardware-in-the-loop validation of update paths