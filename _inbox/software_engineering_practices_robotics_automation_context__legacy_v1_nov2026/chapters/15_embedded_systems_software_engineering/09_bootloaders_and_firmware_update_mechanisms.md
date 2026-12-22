## Bootloaders and Firmware Update Mechanisms


### Purpose and Scope

A **bootloader** is the first mutable code that runs after reset (or the first code the vendor ROM hands control to). It initializes the minimum hardware, decides *which* software image to run, verifies that image, and transfers control. A **firmware update mechanism** is the end-to-end system (image format, transport, storage strategy, verification, activation, and rollback) that replaces the running software on a deployed device without bricking it.

In robotics and automation, this matters more than in many consumer products:

- Devices are physically distributed (fleets of AMRs, arm controllers, motor drives, sensor nodes) and are expensive to service by hand.
- An update interrupted by a power loss, a bus-off event, or a battery brownout must not leave an actuator controller unbootable.
- A wrong or malicious image can drive actuators, so authenticity and safe-state behavior are safety concerns, not only security concerns.
- Systems are heterogeneous: bare-metal or RTOS microcontrollers (motor drivers, IMU boards) alongside Linux-class compute modules running ROS 2.

**Key Points**

- The bootloader is the root of trust and the recovery path. Bugs in it are the most expensive bugs in the product.
- A safe update has four properties: **integrity** (image is intact), **authenticity** (image is from the vendor), **atomicity** (the device is always in a bootable state, even if power is lost at any instant), and **recoverability** (a bad image can be rolled back or replaced).
- Behavior described here varies by silicon, HAL, RTOS, and library version. Validate against your target's reference manual and the tool's documentation.

---

### The Boot Chain

Most systems boot through a chain of stages. Each stage authenticates the next before running it, forming a **chain of trust**.

```mermaid
flowchart TD
    A["Power-on / Reset"] --> B["Immutable ROM code (vendor mask ROM)"]
    B --> C{"Boot source selected by pins or fuses"}
    C --> D["First-stage loader: MCU bootloader or SoC SPL / BL2"]
    D --> E["Verify next stage: hash + signature"]
    E -->|valid| F["Second stage: U-Boot / TF-A BL31, or MCU application slot"]
    E -->|invalid| G["Fallback slot or recovery mode: DFU, serial, USB"]
    F --> H["Kernel + device tree, or bare-metal / RTOS application"]
    H --> I["Robot application: motor control, ROS 2 nodes, safety monitor"]
```

**Cortex-M (microcontroller) boot facts**

- On reset, the core reads two words from the vector table: word 0 is the initial main stack pointer (MSP), word 1 is the reset handler address (with the Thumb bit set).
- The vector table location is set by hardware (often flash base or an aliased address chosen by boot pins) and can be relocated by writing `SCB->VTOR` on cores that implement it (Cortex-M3/M4/M7/M33; optional on M0+, absent on M0).
- A bootloader "boots" an application by loading that application's MSP, setting `VTOR`, and branching to its reset handler.

**Cortex-A / Linux-class boot facts**

- Typical chain: ROM → SPL or TF-A BL2 (initializes DRAM) → secure monitor (TF-A BL31) → U-Boot → kernel + device tree (+ initramfs) → root filesystem → init system → robot software.
- U-Boot commonly loads a **FIT image** (Flattened Image Tree) that bundles kernel, device tree, and optional ramdisk, with hashes and signatures per component.

---

### Bootloader Categories

| Category | Examples | Typical use | Notes |
| --- | --- | --- | --- |
| Vendor ROM bootloader | STM32 system bootloader, NXP ROM bootloaders, i.MX/AM335x ROM | First-time programming, recovery | Immutable; interfaces (UART, USB DFU, CAN, SPI) vary by part. Often can be disabled or restricted via fuses/option bytes |
| Custom minimal bootloader | In-house C code | Simple A/B or single-slot systems | Full control, full responsibility for security and power-fail safety |
| Secure MCU bootloader | MCUboot, vendor secure-boot suites | Production MCU firmware | MCUboot is used by Zephyr, and TF-M uses it as its second-stage bootloader (BL2) |
| USB/serial DFU bootloaders | USB DFU, UF2, Nordic DFU | Field or bench programming | Convenient; must be authenticated or physically gated in production |
| Linux bootloader | U-Boot, barebox, GRUB, systemd-boot | Robot compute modules, gateways | U-Boot dominates embedded ARM; supports environment variables, boot counters, verified boot |
| UEFI firmware | EDK II-based | x86 industrial PCs | Secure Boot with PK/KEK/db keys |

---

### Flash Layout and Memory Budgeting

#### Typical dual-slot layout

The following is an illustrative 512 KiB internal flash layout with two application slots. Adapt sector boundaries to the erase granularity of your part.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 200" width="700" height="200" role="img">
<title>Dual-slot flash layout (svg_diagram)</title>
<text x="350" y="22" text-anchor="middle" font-family="sans-serif" font-size="14" font-weight="bold">Dual-Slot Flash Layout, 512 KiB (svg_diagram)</text>
<text x="20" y="44" font-family="sans-serif" font-size="10">Bootloader 32K</text>
<rect x="20" y="50" width="40" height="60" fill="#f4cccc" stroke="#333" />
<rect x="60" y="50" width="10" height="60" fill="#fff2cc" stroke="#333" />
<rect x="70" y="50" width="290" height="60" fill="#cfe2f3" stroke="#333" />
<text x="215" y="75" text-anchor="middle" font-family="sans-serif" font-size="12">Slot A (232 KiB)</text>
<text x="215" y="93" text-anchor="middle" font-family="sans-serif" font-size="10">header | vector table | code | signature</text>
<rect x="360" y="50" width="290" height="60" fill="#d9ead3" stroke="#333" />
<text x="505" y="75" text-anchor="middle" font-family="sans-serif" font-size="12">Slot B (232 KiB)</text>
<text x="505" y="93" text-anchor="middle" font-family="sans-serif" font-size="10">header | vector table | code | signature</text>
<rect x="650" y="50" width="10" height="60" fill="#ead1dc" stroke="#333" />
<line x1="65" y1="110" x2="65" y2="165" stroke="#666" stroke-dasharray="3,2" />
<text x="65" y="178" text-anchor="middle" font-family="sans-serif" font-size="10">Boot control (2 x 4K, redundant)</text>
<line x1="655" y1="110" x2="655" y2="165" stroke="#666" stroke-dasharray="3,2" />
<text x="655" y="178" text-anchor="end" font-family="sans-serif" font-size="10">Config / calibration 8K</text>
<text x="20" y="128" font-family="sans-serif" font-size="9">0x08000000</text>
<text x="70" y="140" font-family="sans-serif" font-size="9">0x0800A000</text>
<text x="360" y="128" text-anchor="middle" font-family="sans-serif" font-size="9">0x08044000</text>
<text x="650" y="128" text-anchor="middle" font-family="sans-serif" font-size="9">0x0807E000</text>
</svg>

#### Budget equations

For a dual-slot (A/B) scheme:

$$S_{flash} \ge S_{boot} + S_{ctl} + 2\,S_{slot} + S_{cfg}$$

Here $S_{ctl}$ is the boot-control area and $S_{cfg}$ is persistent configuration. For the layout above: $32 + 8 + 2 \times 232 + 8 = 512$ KiB.

For a swap-based scheme (as used by MCUboot's swap modes) with a scratch region:

$$S_{flash} \ge S_{boot} + 2\,S_{slot} + S_{scratch} + S_{cfg}$$

The maximum application size is bounded by the slot size minus the header and trailer, so **an A/B layout roughly halves usable flash**. Single-slot designs with an external staging area (QSPI NOR, SD card) trade internal flash for external storage.

#### Flash characteristics that shape the design

- **Erase-before-write:** NOR flash bits go from 1 to 0 on program and back to 1 only by erasing a whole sector. Writes must respect the device's program granularity (for example 4, 8, 16, or 32 bytes depending on the part).
- **Erase granularity:** may be non-uniform (for example small sectors near the start, large ones later). Slot boundaries and control blocks must align to erase sectors.
- **Write-while-read stalls:** on single-bank MCUs, erasing or programming flash can stall instruction fetch from the same bank. Flash routines may need to run from RAM, or the design needs dual-bank hardware.
- **Endurance:** internal flash endurance is device-specific and typically on the order of thousands to hundreds of thousands of cycles; check the datasheet. Scratch or control regions that are rewritten often wear fastest.
- **NAND/eMMC/SD:** use wear leveling and bad-block management (UBI/UBIFS on raw NAND; the flash translation layer inside eMMC/SD). A/B partitions at the block-device level are the norm.
- **XIP vs. copy-to-RAM:** code executing in place from a slot must be linked for that slot's address (see Update Strategies).

#### Application linker script (slot A, header-aware)

```ld
/* App linked to run from slot A. Slot base 0x0800A000, 0x200-byte image header precedes vectors. */
MEMORY
{
  FLASH (rx)  : ORIGIN = 0x0800A200, LENGTH = 0x39E00
  RAM   (rwx) : ORIGIN = 0x20000000, LENGTH = 128K
}
SECTIONS
{
  .isr_vector : { KEEP(*(.isr_vector)) } > FLASH
  /* ... remaining standard sections ... */
}
```

The vector table address must satisfy the core's `VTOR` alignment requirement (a power of two at least as large as the table, minimum 128 bytes). Padding the header to 0x200 bytes is a common way to satisfy this.

---

### Handing Off Control to the Application

The jump sequence must leave the CPU and peripherals in a state the application can assume is "post-reset-like".

```c
#include <stdint.h>
#include "stm32xx_hal.h"   /* or any CMSIS device header providing SCB, NVIC, SysTick */

typedef void (*app_entry_t)(void);

#define RAM_BASE  0x20000000u
#define RAM_END   0x20020000u   /* 128 KiB, adjust per device */

static void jump_to_app(uint32_t vector_table_addr)
{
    uint32_t msp   = *(volatile uint32_t *)(vector_table_addr + 0u);
    uint32_t reset = *(volatile uint32_t *)(vector_table_addr + 4u);

    /* Sanity: stack pointer within RAM, reset handler has Thumb bit set. */
    if (msp < RAM_BASE || msp > RAM_END || (reset & 1u) == 0u) {
        return; /* caller falls back */
    }

    __disable_irq();

    /* Quiesce anything the bootloader used. */
    SysTick->CTRL = 0; SysTick->LOAD = 0; SysTick->VAL = 0;
    for (uint32_t i = 0; i < sizeof(NVIC->ICER) / sizeof(NVIC->ICER[0]); i++) {
        NVIC->ICER[i] = 0xFFFFFFFFu;   /* disable */
        NVIC->ICPR[i] = 0xFFFFFFFFu;   /* clear pending */
    }

    /* On cores with caches (e.g., Cortex-M7): SCB_DisableICache(); SCB_DisableDCache(); */
    /* Disable/reconfigure the MPU if the bootloader enabled it. */
    /* De-initialize clocks/peripherals so the app's init sees reset defaults where it assumes them. */

    SCB->VTOR = vector_table_addr;     /* not available on Cortex-M0 */
    __set_CONTROL(0);                  /* use MSP, privileged */
    __set_MSP(msp);
    __DSB(); __ISB();

    ((app_entry_t)reset)();
    for (;;) { }
}
```

**Robotics-specific:** the bootloader must drive actuator-related pins to a **safe default** (motor driver enable low, brakes engaged, PWM outputs off) as the first thing it does, and hardware pull-resistors should enforce the same state during reset, before any code runs.

---

### Image Format, Integrity, and Authenticity

An update image needs metadata the bootloader can verify *before* executing anything.

```c
#define IMG_MAGIC 0x31474D49u   /* "IMG1" little-endian */

typedef struct __attribute__((packed)) {
    uint32_t magic;
    uint16_t hdr_size;              /* bytes; also offset of the vector table */
    uint16_t hdr_version;
    uint32_t img_size;              /* payload bytes following the header */
    uint32_t link_addr;             /* address the payload was linked to run at */
    uint8_t  ver_major, ver_minor;
    uint16_t ver_patch;
    uint32_t security_counter;      /* anti-rollback counter, monotonic */
    uint32_t hw_compat_id;          /* hardware/board family this image targets */
    uint8_t  payload_sha256[32];
    uint8_t  signature[64];         /* ECDSA P-256 r||s over SHA-256 of all bytes before this field */
    uint32_t hdr_crc32;             /* quick sanity check only, NOT a security control */
} image_header_t;
```

**Verification order (cheap to expensive)**

1. Magic, header size, version fields, and length bounds (`img_size` fits in the slot).
2. Header CRC32 (catches accidental corruption quickly).
3. `hw_compat_id` and `link_addr` match this device and this slot.
4. `security_counter` is not lower than the device's stored minimum (anti-rollback).
5. SHA-256 over the payload matches `payload_sha256`.
6. Signature over the header fields (which include the payload hash) verifies against the embedded public key.

Because the signed header includes the payload hash, verifying the signature plus the hash authenticates the whole image.

**Hash vs. CRC vs. signature**

| Mechanism | Detects accidental corruption | Resists malicious modification | Notes |
| --- | --- | --- | --- |
| CRC32 | Yes | No | Fast; attacker can recompute |
| SHA-256 | Yes | Only if the hash itself is authenticated | Cheap on MCUs with hardware hash |
| Digital signature (ECDSA, RSA, Ed25519) | Yes | Yes (given key secrecy) | Public key lives in the bootloader (immutable or protected) |
| MAC (HMAC/CMAC) | Yes | Yes, but symmetric key is on the device | Weaker if devices share one key; extraction of one device compromises all |

---

### Secure Boot and Chain of Trust

**Root of trust.** The first verifier must be immutable or write-protected: the ROM code, or a bootloader in write-protected flash whose integrity is anchored by fuses/OTP.

**Key handling**

- The **private signing key** never leaves an HSM or cloud KMS; CI requests signatures but never sees the key material.
- The **public key (or its hash)** is embedded in the bootloader or burned into OTP fuses. Many SoCs support storing a hash of the root public key in fuses, so the key can be shipped in the boot image.
- Plan for **key rotation and revocation** from day one: multiple key slots, a key ID in the header, and a revocation bitmap or counter.

**Anti-rollback.** A signed-but-old image with a known vulnerability is still a valid image. Defend with a **security counter** (distinct from the human-readable version) stored in OTP fuses, a monotonic counter, or replay-protected storage (for example eMMC RPMB). The bootloader refuses images whose counter is below the stored minimum and advances the stored minimum only after an image is *confirmed*, not merely installed.

**Device lockdown.** Production units typically enable read-out protection, write-protect the bootloader sectors, and restrict or lock the debug port. Keep an authenticated path for RMA and return-to-vendor recovery so lockdown does not become a support dead end.

**Linux-class extras.** Signed FIT images in U-Boot, a read-only root filesystem with dm-verity (verified block device), and a separate writable data partition. On ARM, TF-A provides a trusted boot flow with certificate-based authentication of each stage.

---

### Update Strategies

The central design choice is where the new image is written and how it becomes active.

| Strategy | How it works | Flash cost | Power-fail behavior | Notes |
| --- | --- | --- | --- | --- |
| In-place (bootloader overwrites app) | Bootloader receives the image and erases/writes the app area directly | 1x app | **Unsafe**: power loss mid-write leaves no valid app | Only acceptable with a guaranteed recovery mode and a small image; avoid for field devices |
| Overwrite-only with staging | New image staged in a secondary slot or external flash, then copied over the primary by the bootloader | 2x app | Copy can be resumed if progress is tracked | No automatic rollback: old image is destroyed |
| Swap (test/confirm) | Bootloader swaps primary and secondary slot contents; new image runs from the primary slot on trial; if not confirmed, swap back | 2x app + scratch/trailer | Swap is journaled and resumable | Image always executes from the same address, so **one build works for both slots** |
| A/B with XIP (direct execution) | Bootloader picks slot A or B and jumps to it | 2x app | Old slot untouched until confirmed | Each image must be **linked for its own slot** (two builds), or use position-independent code, or hardware bank remap |
| Dual-bank hardware swap | Some MCUs remap the two flash banks via an option bit | 2x app | Atomic at the hardware level | Availability and procedure are silicon-specific |
| RAM-load | Bootloader copies the image from flash/external storage into RAM and runs it | Storage + RAM | Depends on storage layout | Used on some larger MCUs and MPUs |
| Linux A/B rootfs | Two root partitions; bootloader chooses by environment variable or metadata | 2x rootfs | Old partition untouched | Standard for U-Boot + RAUC, SWUpdate, Mender |

**Why linking matters.** With XIP from two slots, an image linked for slot A cannot run from slot B unless it is position-independent. This is why swap-based schemes, which always run from one fixed primary address, are popular on MCUs. The trade-off is extra flash writes (wear) and a longer first boot after update.

**Swap variants (MCUboot terminology, version-dependent):** swap-using-scratch (a dedicated scratch area is used to swap sector-by-sector and heavily wears the scratch sectors), swap-using-move (slides sectors instead of using scratch, reducing scratch wear at the cost of some slot space), and swap-using-offset in newer releases. Also available are overwrite-only, direct-XIP, and RAM-load modes. [Unverified] Confirm which modes your MCUboot version supports and their exact configuration option names.

---

### MCUboot as a Reference Design

MCUboot is a widely used open-source secure bootloader for 32-bit MCUs and is the default bootloader for Zephyr. It defines an image header, a TLV (type-length-value) trailer carrying the hash and signature, and a "trailer" region at the end of each slot that records swap progress and image state.

**Key generation and signing (host side)**

```bash
# Generate an ECDSA P-256 signing key (keep this in an HSM/KMS in production)
imgtool keygen -k root-ec-p256.pem -t ecdsa-p256

# Sign an application binary
imgtool sign \
  --key root-ec-p256.pem \
  --header-size 0x200 \
  --align 8 \
  --version 1.2.3 \
  --slot-size 0x39000 \
  --security-counter 5 \
  --pad-header \
  app.bin app_signed.bin
```

Flag names are from the `imgtool` command-line interface as commonly documented. [Unverified] Options can differ between MCUboot releases; check `imgtool sign --help` for your version.

**Application-side test/confirm flow in Zephyr**

```c
#include <zephyr/dfu/mcuboot.h>

/* After a new image has been written to the secondary slot and verified: */
int request_trial_boot(void)
{
    return boot_request_upgrade(BOOT_UPGRADE_TEST);   /* swap on next reboot, revert if unconfirmed */
}

/* Early in the new image's life, after self-checks pass: */
int confirm_if_healthy(bool healthy)
{
    if (!healthy) {
        return -1;          /* do nothing; bootloader reverts on next reset */
    }
    if (!boot_is_img_confirmed()) {
        return boot_write_img_confirmed();   /* make the swap permanent */
    }
    return 0;
}
```

**Transport with the management protocol (SMP via `mcumgr`)**

```bash
mcumgr --conntype serial --connstring "dev=/dev/ttyACM0,baud=115200" image upload app_signed.bin
mcumgr --conntype serial --connstring "dev=/dev/ttyACM0,baud=115200" image list
mcumgr --conntype serial --connstring "dev=/dev/ttyACM0,baud=115200" image test <hash>
mcumgr --conntype serial --connstring "dev=/dev/ttyACM0,baud=115200" reset
# After the new image boots and passes health checks:
mcumgr --conntype serial --connstring "dev=/dev/ttyACM0,baud=115200" image confirm
```

---

### Update Transports

| Transport | Typical use in robotics | Considerations |
| --- | --- | --- |
| UART / RS-485 | Bench programming, simple daisy-chained drives | Add framing, per-block CRC, and retransmit; XMODEM/YMODEM or custom |
| CAN / CAN FD | Motor drivers, battery management, joint controllers | Low bandwidth and shared with control traffic; use ISO-TP (ISO 15765-2) with UDS services (ISO 14229-1) |
| USB DFU / UF2 | Development and service ports | Gate by physical access or authentication in production |
| SWD/JTAG | Factory programming | Disable or lock in the field |
| BLE / Wi-Fi | Sensor nodes, service tools | Authenticate the peer; images are still verified by the bootloader |
| Ethernet / EtherCAT (file-over-EtherCAT) | Industrial drives | Fieldbus-specific firmware-update profiles exist; check your stack |
| HTTPS / MQTT / CoAP / LwM2M | Cloud-managed robot fleets | TLS with mutual authentication; resumable downloads |
| SD card / USB stick | Offline maintenance | Verify image signature exactly as for network updates |

**Transport is not a trust boundary.** The bootloader verifies the signed image regardless of how it arrived. TLS protects confidentiality and endpoint authenticity in transit but does not replace image signing.

#### UDS-style reprogramming sequence over CAN

The service IDs below follow ISO 14229-1; exact session, security-access levels, and routine identifiers are OEM-defined.

1. `0x10` DiagnosticSessionControl → programming session
2. `0x27` SecurityAccess → seed/key unlock
3. `0x31` RoutineControl → erase memory (commonly routine ID `0xFF00`)
4. `0x34` RequestDownload → address, length, and negotiated max block size
5. `0x36` TransferData → repeated blocks with a block sequence counter
6. `0x37` RequestTransferExit
7. `0x31` RoutineControl → check/verify (integrity and signature)
8. `0x11` ECUReset → boot into the new image

#### Transfer-time estimate

$$t_{xfer} \approx \frac{8\,S_{img}}{R_{link}\,\eta}$$

where $\eta$ is protocol efficiency. **Example (best case):** 512 KiB over classical CAN at 1 Mbit/s with ISO-TP consecutive frames carrying 7 payload bytes each. That is about 74,900 frames; with roughly 111 bits per frame on the wire (no bit-stuffing), the floor is about 8.3 s. [Inference] Real-world times are typically much longer once flow control, flash erase/program stalls, and competing control traffic are included; measure on your bus.

---

### Linux-Class Compute Modules

For robot compute boards running Linux, the update problem is usually solved at the **root filesystem** level with a robust update framework.

#### U-Boot A/B with boot counting

U-Boot supports a boot-count mechanism (`bootcount`, `bootlimit`, `altbootcmd`, `upgrade_available`) that switches to an alternate boot command after too many failed boots. Configuration options and variable names depend on U-Boot version and board config, so treat the following as an illustrative pattern.

```text
# U-Boot environment (illustrative)
bootlimit=3
bootcount=0
upgrade_available=0
mmcpart=2

bootcmd=setenv bootargs root=/dev/mmcblk0p${mmcpart} rootwait ro; \
        load mmc 0:${mmcpart} ${kernel_addr_r} /boot/Image; \
        load mmc 0:${mmcpart} ${fdt_addr_r} /boot/board.dtb; \
        booti ${kernel_addr_r} - ${fdt_addr_r}

altbootcmd=if test ${mmcpart} = 2; then setenv mmcpart 3; else setenv mmcpart 2; fi; \
           setenv bootcount 0; setenv upgrade_available 0; saveenv; run bootcmd
```

**Update flow:** the update agent writes the new rootfs to the inactive partition, sets `mmcpart` to it, sets `upgrade_available=1` and `bootcount=0`, then reboots. After boot, a health service confirms by resetting the counter (for example `fw_setenv upgrade_available 0` and `fw_setenv bootcount 0` from Linux using `libubootenv` tools). If the new system fails to confirm within `bootlimit` boots, `altbootcmd` flips back.

#### Update frameworks

| Framework | Model | Notes |
| --- | --- | --- |
| RAUC | Signed bundles, A/B slots, bootloader integration (U-Boot, GRUB, barebox, EFI) | `rauc install bundle.raucb`, `rauc status mark-good` after health checks |
| SWUpdate | `.swu` archives described by `sw-description`, handlers for partitions, files, bootloader env | Flexible, supports local and remote (hawkBit, Suricatta) sources |
| Mender | Client plus management server, A/B rootfs, state scripts | Integrates fleet management, phased rollouts |
| OSTree / rpm-ostree | Content-addressed, atomic filesystem trees with deployments | File-level deltas; rollback by selecting the previous deployment |
| Delta-capable options | Binary or block-level deltas from several frameworks | Reduce bandwidth for cellular-connected robots; require the exact base version |

**Robotics guidance**

- Keep **calibration data, maps, and logs** on a separate persistent data partition that is *not* replaced during an update; version and migrate its schema explicitly.
- Define a **health check** that includes the robot's critical services (motor controller link up, safety monitor alive, sensor drivers running), not just "the kernel booted".
- Mount the root filesystem read-only and use an overlay or dedicated writable paths.

---

### Rollback, Confirmation, and Watchdogs

The update lifecycle is a state machine. The design goal: **every state, and every transition interrupted by power loss, resolves to a bootable image.**

```mermaid
stateDiagram-v2
    [*] --> RunningConfirmed
    RunningConfirmed --> Downloading : update offered
    Downloading --> Verifying : image fully written to inactive slot
    Downloading --> RunningConfirmed : transfer aborted
    Verifying --> RunningConfirmed : hash or signature check failed
    Verifying --> PendingTest : slot marked for trial boot
    PendingTest --> TrialBoot : reboot
    TrialBoot --> RunningConfirmed : health checks pass and image confirmed
    TrialBoot --> Rollback : crash, watchdog reset, or tries exhausted
    Rollback --> RunningConfirmed : previous slot restored as active
```

**Mechanisms that make rollback reliable**

- **Trial boot with a try counter:** the bootloader decrements the counter and *persists it before jumping*. A crash or hang then still counts as a failed attempt.
- **Independent hardware watchdog:** a watchdog that cannot be disabled once started guarantees a reset if the new image hangs before confirming. Decide who owns feeding it (bootloader until handoff, then application).
- **Confirm only after real health checks:** for a robot this may mean the motor bus is enumerated, encoders read sane values, and the safety monitor reports healthy. Confirming at the first line of `main()` defeats the purpose.
- **Redundant control metadata:** two copies with a sequence number and CRC, always overwriting the *older* copy, so a power loss during a metadata write leaves the other copy intact.
- **Recovery mode:** a last-resort path (DFU, serial, or a recovery partition) entered when no slot validates, or requested by the application through a value in retained RAM or a backup register.

---

### Manifests, Delta Updates, and Compression

#### Manifests

A manifest describes what an update is, where it applies, and how to validate it, and is itself signed. A simplified JSON illustration (standards-based manifests such as SUIT use CBOR with COSE signatures instead):

```json
{
  "component": "motor-driver-fw",
  "version": "2.4.1",
  "security_counter": 17,
  "hardware_compat": ["mdrv-rev-c", "mdrv-rev-d"],
  "min_bootloader_version": "1.3.0",
  "payload": { "size": 183412, "sha256": "<hex digest>", "compression": "lz4" },
  "depends_on": [{ "component": "controller-fw", "range": ">=3.0.0 <4.0.0" }]
}
```

Multi-component robots need a **compatibility matrix**: a motor-driver firmware version may require a minimum controller firmware version and vice versa. The update agent must validate dependencies and order updates accordingly, or ship a signed "system release" that pins a known-good set.

#### Delta and compressed updates

- **Compression** (LZ4, zlib/deflate, heatshrink, zstd) reduces transfer size but needs decompression buffers or streaming support on the device.
- **Binary delta** (bsdiff/bspatch or format-specific deltas) sends only differences relative to a specific base image. The device must verify the **base version/hash before applying the patch**, and verify the **resulting** image's hash and signature afterward.
- If the base does not match, fall back to a full image. Deltas across large version gaps often lose their size advantage.

---

### Fleet OTA Architecture for Robots

```mermaid
sequenceDiagram
    participant Op as Operator
    participant Srv as Update Server
    participant Ag as Robot Update Agent
    participant BL as Bootloader
    participant HM as Health Monitor
    Op->>Srv: Create campaign (canary group first)
    Ag->>Srv: Poll for manifest over mutual TLS
    Srv-->>Ag: Signed manifest and payload URL
    Ag->>Ag: Check preconditions (docked, battery level, e-stop engaged)
    Ag->>Srv: Download payload (resumable)
    Ag->>Ag: Verify hash and signature, write inactive slot
    Ag->>BL: Mark slot for trial boot and reboot
    BL->>BL: Verify image, decrement try counter
    BL->>HM: Boot new image
    HM->>Ag: Health checks passed
    Ag->>BL: Confirm image
    Ag->>Srv: Report success and new version
    Srv->>Op: Campaign metrics, promote to wider rollout
```

**Operational safeguards**

- **Preconditions before activation:** robot stationary and in a safe state, actuators de-energized or in a controlled hold, sufficient battery or on charger, no active mission. Download can happen while operating; **activation** (reboot) waits for a safe window.
- **Staged rollout:** canary subset → small percentage → fleet, with automatic halt if failure or rollback rates cross a threshold.
- **Telemetry:** report current version, active slot, last update result, and rollback reason codes.
- **Resumable, bandwidth-aware downloads** for cellular or intermittent Wi-Fi links.
- **Change management:** firmware in safety-related functions can fall under functional-safety and machinery standards that require controlled change and revalidation. Consult the standards applicable to your product (for example the IEC 61508 and ISO 13849 families for functional safety, ISO 10218 for industrial robots, IEC 62443 for industrial cybersecurity).

---

### Threat Model and Mitigations

| Threat | Example | Mitigation |
| --- | --- | --- |
| Malicious image | Attacker pushes modified firmware | Signature verification against a protected public key; signing key in an HSM |
| Downgrade | Reinstall a signed but vulnerable old version | Security counter in fuses/RPMB; reject lower counters |
| Man-in-the-middle | Tampered download | Signed images plus TLS with certificate validation |
| Power loss mid-update | Battery dies during flash write | A/B or swap with journaled state; never erase the only valid image |
| Corrupted transfer | Bit errors on a noisy bus | Per-block CRC, final SHA-256, retransmit |
| Key compromise | Leaked signing key | Key IDs, revocation, rotation plan, multiple key slots |
| Debug-port abuse | Extract or replace firmware via SWD | Read-out protection and debug lock, with an authenticated RMA path |
| Wrong-target image | Firmware for a different board revision | `hw_compat_id` check, link address check |
| Fault injection / glitching | Skip the signature check with a voltage glitch | Redundant checks, hardened comparison logic, secure elements where warranted [Inference: effectiveness depends on attacker capability and silicon] |
| Timing side channels | Leaky tag comparison | Constant-time comparison for digests and MACs |

---

### Worked Example: Minimal A/B Bootloader for a Cortex-M MCU

This example combines redundant boot-control metadata, trial boots with a try counter, image validation, and fallback. It assumes each slot's image is linked for its own address (`link_addr` is checked), that the vendor HAL provides `flash_read/erase/program`, and that hash/signature/CRC helpers exist (for example from mbedTLS, TinyCrypt, or a hardware accelerator). Sizes and sector granularity follow the earlier layout. Adapt to your device's erase and program granularity.

```c
#include <stdint.h>
#include <stdbool.h>
#include <stddef.h>
#include <string.h>

/* ---- Layout (matches the flash map above) ---- */
#define SLOT_A_BASE   0x0800A000u
#define SLOT_B_BASE   0x08044000u
#define SLOT_SIZE     0x0003A000u
#define CTL0_BASE     0x08008000u
#define CTL1_BASE     0x08009000u
#define CTL_SECTOR    0x1000u

#define BOOT_CTL_MAGIC   0x43544C31u
#define NO_TRIAL         0xFFu
#define BOOT_REQ_RECOVERY 0xB00710ADu

/* Survives a soft reset; not initialized by startup code. */
__attribute__((section(".noinit"))) volatile uint32_t g_boot_request;

/* ---- Boot-control block (two redundant copies) ---- */
typedef struct __attribute__((packed)) {
    uint32_t magic;
    uint32_t seq;          /* highest valid seq wins */
    uint8_t  active_slot;  /* 0 = A, 1 = B: last CONFIRMED slot */
    uint8_t  trial_slot;   /* NO_TRIAL or slot currently on trial */
    uint8_t  tries_left;
    uint8_t  reserved;
    uint32_t crc32;
} boot_ctl_t;

/* Provided elsewhere */
extern void     flash_read(uint32_t addr, void *dst, size_t n);
extern int      flash_erase(uint32_t addr, size_t n);
extern int      flash_program(uint32_t addr, const void *src, size_t n);
extern uint32_t crc32_calc(const void *p, size_t n);
extern void     sha256_flash(uint32_t addr, size_t n, uint8_t out[32]);
extern void     sha256_buf(const void *p, size_t n, uint8_t out[32]);
extern bool     ecdsa_p256_verify(const uint8_t hash[32], const uint8_t sig[64]);
extern int      memcmp_ct(const void *a, const void *b, size_t n);   /* constant-time */
extern uint32_t otp_min_security_counter(void);
extern uint32_t THIS_HW_COMPAT_ID;
extern void     hw_init_minimal(void);       /* clocks, safe GPIO state, watchdog start */
extern bool     recovery_pin_asserted(void);
extern void     recovery_mode(void) __attribute__((noreturn));

static uint32_t slot_base(uint8_t s) { return s == 0 ? SLOT_A_BASE : SLOT_B_BASE; }
static uint8_t  other(uint8_t s)     { return s == 0 ? 1 : 0; }

static bool ctl_read(uint32_t addr, boot_ctl_t *out)
{
    flash_read(addr, out, sizeof *out);
    return out->magic == BOOT_CTL_MAGIC &&
           out->crc32 == crc32_calc(out, offsetof(boot_ctl_t, crc32));
}

static bool ctl_load(boot_ctl_t *out)
{
    boot_ctl_t a, b;
    bool va = ctl_read(CTL0_BASE, &a);
    bool vb = ctl_read(CTL1_BASE, &b);
    if (va && vb) { *out = (a.seq >= b.seq) ? a : b; return true; }
    if (va)       { *out = a; return true; }
    if (vb)       { *out = b; return true; }
    return false;
}

/* Overwrite the OLDER (or invalid) copy so one valid copy always survives a power cut. */
static void ctl_commit(boot_ctl_t *c)
{
    boot_ctl_t a, b;
    bool va = ctl_read(CTL0_BASE, &a);
    bool vb = ctl_read(CTL1_BASE, &b);
    uint32_t target;
    if (!va)      target = CTL0_BASE;
    else if (!vb) target = CTL1_BASE;
    else          target = (a.seq <= b.seq) ? CTL0_BASE : CTL1_BASE;

    c->magic = BOOT_CTL_MAGIC;
    c->seq  += 1;
    c->crc32 = crc32_calc(c, offsetof(boot_ctl_t, crc32));

    flash_erase(target, CTL_SECTOR);
    flash_program(target, c, sizeof *c);   /* pad to the device's program granularity if required */
}

/* ---- Image header (see "Image Format" above) ---- */
#define IMG_MAGIC 0x31474D49u
typedef struct __attribute__((packed)) {
    uint32_t magic;
    uint16_t hdr_size;
    uint16_t hdr_version;
    uint32_t img_size;
    uint32_t link_addr;
    uint8_t  ver_major, ver_minor;
    uint16_t ver_patch;
    uint32_t security_counter;
    uint32_t hw_compat_id;
    uint8_t  payload_sha256[32];
    uint8_t  signature[64];
    uint32_t hdr_crc32;
} image_header_t;

static bool slot_valid(uint32_t base, image_header_t *h)
{
    flash_read(base, h, sizeof *h);

    if (h->magic != IMG_MAGIC || h->hdr_size != sizeof *h)          return false;
    if (h->img_size == 0 || h->img_size > SLOT_SIZE - h->hdr_size)  return false;
    if (crc32_calc(h, offsetof(image_header_t, hdr_crc32)) != h->hdr_crc32) return false;
    if (h->hw_compat_id != THIS_HW_COMPAT_ID)                       return false;
    if (h->link_addr != base + h->hdr_size)                         return false;
    if (h->security_counter < otp_min_security_counter())           return false;

    uint8_t digest[32];
    sha256_flash(base + h->hdr_size, h->img_size, digest);
    if (memcmp_ct(digest, h->payload_sha256, 32) != 0)              return false;

    uint8_t hdr_hash[32];
    sha256_buf(h, offsetof(image_header_t, signature), hdr_hash);   /* covers payload hash */
    return ecdsa_p256_verify(hdr_hash, h->signature);
}

static void boot_slot(uint8_t slot)   /* returns only on failure */
{
    image_header_t h;
    uint32_t base = slot_base(slot);
    if (!slot_valid(base, &h)) return;
    jump_to_app(base + h.hdr_size);   /* defined in the hand-off section */
}

int main(void)
{
    hw_init_minimal();

    boot_ctl_t ctl;
    if (!ctl_load(&ctl)) {
        memset(&ctl, 0, sizeof ctl);
        ctl.active_slot = 0;
        ctl.trial_slot  = NO_TRIAL;
    }

    if (g_boot_request == BOOT_REQ_RECOVERY || recovery_pin_asserted()) {
        g_boot_request = 0;
        recovery_mode();
    }

    /* Trial boot of a newly installed image */
    if (ctl.trial_slot != NO_TRIAL) {
        uint8_t trial = ctl.trial_slot;
        if (ctl.tries_left > 0) {
            ctl.tries_left--;
            ctl_commit(&ctl);      /* persist BEFORE jumping: a crash counts as a failed try */
            boot_slot(trial);      /* returns only if validation failed */
        }
        /* Tries exhausted or image invalid: roll back to last confirmed slot. */
        ctl.trial_slot  = NO_TRIAL;
        ctl.tries_left  = 0;
        ctl_commit(&ctl);
    }

    boot_slot(ctl.active_slot);          /* normal path */
    boot_slot(other(ctl.active_slot));   /* last-resort fallback */
    recovery_mode();                     /* nothing valid */
}
```

**Update agent responsibilities (running in the application)**

1. Choose the inactive slot (`other(active_slot)`), erase it, and stream the new image into it.
2. Re-validate hash and signature locally (defense in depth), then set `trial_slot = inactive`, `tries_left = 3`, commit via the same redundant-copy routine, and reset.
3. After health checks pass in the new image, **confirm**: set `active_slot = trial_slot`, `trial_slot = NO_TRIAL`, commit.

**Design notes**

- The bootloader itself is treated as immutable in this sketch. If it must be updatable, use a two-stage scheme (an immutable stage 0 that verifies an updatable stage 1) with the same power-fail discipline. [Unverified] Support and procedure differ between vendors and secure-boot suites.
- Never erase the slot you are currently executing from, and never erase the only valid image.
- Keep the watchdog running across the hand-off so a hung new image resets and consumes a try.

---

### Worked Example: Host-Side Signing and Packaging

A minimal packager that produces a signed manifest plus payload. This illustrates the concept with Ed25519 from the Python `cryptography` package; production pipelines should sign inside an HSM or KMS and use a standardized manifest format where possible.

```python
import hashlib
import json
import struct
from pathlib import Path

from cryptography.hazmat.primitives import serialization
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey

MAGIC = b"FWPK"

def generate_dev_key(path: str) -> None:
    key = Ed25519PrivateKey.generate()
    pem = key.private_bytes(
        encoding=serialization.Encoding.PEM,
        format=serialization.PrivateFormat.PKCS8,
        encryption_algorithm=serialization.NoEncryption(),  # development only
    )
    Path(path).write_bytes(pem)

def build_package(fw_path, key_pem_path, out_path, version, hw_compat, security_counter):
    payload = Path(fw_path).read_bytes()
    manifest = {
        "version": version,
        "hardware_compat": hw_compat,
        "security_counter": security_counter,
        "payload_size": len(payload),
        "payload_sha256": hashlib.sha256(payload).hexdigest(),
    }
    canonical = json.dumps(manifest, sort_keys=True, separators=(",", ":")).encode()

    key = serialization.load_pem_private_key(Path(key_pem_path).read_bytes(), password=None)
    signature = key.sign(canonical)

    blob = MAGIC + struct.pack("<II", len(canonical), len(signature)) + canonical + signature + payload
    Path(out_path).write_bytes(blob)

def verify_package(pkg_path, public_key):
    blob = Path(pkg_path).read_bytes()
    assert blob[:4] == MAGIC
    m_len, s_len = struct.unpack("<II", blob[4:12])
    canonical = blob[12:12 + m_len]
    signature = blob[12 + m_len:12 + m_len + s_len]
    payload = blob[12 + m_len + s_len:]

    public_key.verify(signature, canonical)          # raises InvalidSignature on failure
    manifest = json.loads(canonical)
    assert len(payload) == manifest["payload_size"]
    assert hashlib.sha256(payload).hexdigest() == manifest["payload_sha256"]
    return manifest
```

---

### Testing and Validation

Bootloaders are only trustworthy if failure paths are tested as thoroughly as the success path.

**Test matrix**

- **Power-cut injection** at every flash operation (erase, program, metadata commit) and at every transport step. Use a programmable power supply or a fault-injecting flash simulator.
- **Bad images:** truncated, bit-flipped header, bit-flipped payload, wrong signature, wrong hardware ID, wrong link address, oversized, lower security counter.
- **Trial-boot failures:** image that crashes immediately, image that hangs (watchdog), image that runs but never confirms.
- **Transport faults:** dropped/duplicated/reordered blocks, bus-off, link loss and resume.
- **Version skew:** every supported upgrade path (N-1 → N, N-2 → N) and the dependency matrix across components.
- **Hardware-in-the-loop:** real target, real flash, real brownouts; include cold and low-battery conditions.
- **Long soak:** repeated update/rollback cycles to expose flash wear or metadata bugs.

MCUboot's repository includes a simulator-based test suite that exercises swap logic under interrupted operations. [Unverified] Check the current repository layout and coverage for your release.

#### Exhaustive power-loss simulation of an A/B update

A small model that injects a power cut at every step and asserts the device still boots a valid image. It models `finalize` and `set_active` as atomic single operations, which real flash does not guarantee, so real metadata writes must be made atomic with CRCs and redundant copies as shown earlier.

```python
class PowerLoss(Exception):
    pass

class Flash:
    def __init__(self, cut_at=None):
        self.slot = {"A": {"ver": 1, "state": "valid"},
                     "B": {"ver": 0, "state": "empty"}}
        self.active = "A"
        self.cut_at = cut_at
        self.ops = 0

    def _tick(self):
        if self.cut_at is not None and self.ops == self.cut_at:
            raise PowerLoss()
        self.ops += 1

    def erase(self, s):              self._tick(); self.slot[s] = {"ver": 0, "state": "empty"}
    def write_partial(self, s, ver): self._tick(); self.slot[s] = {"ver": ver, "state": "partial"}
    def finalize(self, s):           self._tick(); self.slot[s]["state"] = "valid"
    def set_active(self, s):         self._tick(); self.active = s

def update(flash, new_ver):
    target = "B" if flash.active == "A" else "A"
    flash.erase(target)
    flash.write_partial(target, new_ver)
    flash.finalize(target)
    flash.set_active(target)

def boot(flash):
    order = (flash.active, "A" if flash.active == "B" else "B")
    for s in order:
        if flash.slot[s]["state"] == "valid":
            return s, flash.slot[s]["ver"]
    return None

for cut in range(5):                 # 4 operations, plus one run with no cut
    f = Flash(cut_at=cut)
    try:
        update(f, 2)
    except PowerLoss:
        pass
    f.cut_at = None                  # power restored
    result = boot(f)
    assert result is not None, "device bricked"
    print(f"cut_at={cut} -> {result}")
```

**Output**

```text
cut_at=0 -> ('A', 1)
cut_at=1 -> ('A', 1)
cut_at=2 -> ('A', 1)
cut_at=3 -> ('A', 1)
cut_at=4 -> ('B', 2)
```

Every interruption boots the old image; only the fully completed update boots the new one. The invariant "at least one valid image is always reachable" holds at every cut point.

---

### Common Pitfalls

- **Confirming too early:** marking an image good before real health checks makes rollback useless.
- **Verifying CRC instead of a signature:** CRC catches noise, not attackers.
- **Non-atomic metadata:** a single control block rewritten in place can be corrupted by a power loss; use redundant copies with sequence numbers.
- **Erasing before validating:** validate the incoming image (or at least its header) before destroying the previous image.
- **Forgetting the link address** in XIP A/B designs; an image built for slot A will fault in slot B.
- **Leaving peripherals and interrupts enabled** at handoff, causing spurious faults in the application.
- **Anti-rollback advanced at install time** instead of at confirmation, which strands devices whose new image fails.
- **Shared symmetric keys** across a fleet, which turn one extracted key into a fleet-wide compromise.
- **No recovery path** after lockdown, so a bad bootloader or metadata fault becomes a truck roll or a scrapped unit.
- **Updating while actuators are energized** or the robot is moving.
- **Untested resume logic:** interrupted-transfer resume is a frequent source of corruption bugs.

---

### Standards and Reference Material

- **RFC 9019**, "A Firmware Update Architecture for Internet of Things" (IETF SUIT working group), describes a general architecture for IoT firmware updates. **RFC 9124** defines an information model for firmware update manifests.
- The **SUIT manifest format** specification (CBOR-based, COSE-signed) is developed by the IETF SUIT working group. [Unverified] Publication status and the exact RFC number should be checked at the IETF datatracker.
- **The Update Framework (TUF)** and its automotive derivative **Uptane** define repository-level security designs for update distribution, including compromise resilience and key separation.
- **NIST SP 800-193**, "Platform Firmware Resiliency Guidelines," frames firmware security as protection, detection, and recovery.
- **MCUboot** documentation (design, image format, `imgtool`), **U-Boot** documentation (verified boot, boot count), **RAUC**, **SWUpdate**, and **Mender** project documentation are the authoritative sources for their configuration options.
- Automotive analogues that influence robotics practice: **UNECE R156** and **ISO 24089** on software update engineering. Applicability to your product depends on its regulatory domain.
- Silicon reference manuals are authoritative for boot ROM behavior, flash geometry, option bytes, fuses, and debug-lock features.

---

**Conclusion**

A dependable update system is built on a small number of principles: verify everything before running it, never destroy the only good image, make every state transition resilient to power loss, confirm success only after meaningful health checks, and always preserve a recovery path. For microcontroller-class robot components these principles are implemented in a compact bootloader (MCUboot or a custom A/B design) with signed images and trial boots; for Linux-class compute they are implemented with A/B root filesystems, boot counting, and frameworks such as RAUC, SWUpdate, or Mender. Fleet operations add staged rollouts, dependency-aware manifests, safe-state preconditions, and telemetry. Test the failure paths (power cuts, bad images, hung firmware) as rigorously as the happy path.

**Related Topics**

- Secure boot internals: ROM boot flows, fuse/OTP provisioning, and key ceremonies
- Trusted execution environments (TrustZone-M, TF-M, TF-A) and measured boot
- Watchdog and brownout design for actuator controllers
- Flash file systems and wear leveling (LittleFS, UBI/UBIFS, FTLs)
- ISO-TP and UDS diagnostics on CAN/CAN FD
- SUIT manifests and COSE signatures in detail
- Delta update algorithms and streaming decompression on constrained devices
- Fleet management platforms (Mender, hawkBit, AWS IoT Jobs, Azure Device Update)
- ROS 2 lifecycle nodes and health monitoring for update confirmation
- Functional safety change management for updatable firmware
- Reproducible builds and supply-chain security (SBOMs, signed CI artifacts)