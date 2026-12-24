## Firmware Update and Bootloader Strategies


### Overview

A bootloader is the first code that runs on power-up or reset, responsible for initializing minimal hardware and deciding which application image to execute — and, in systems requiring field updates, for safely receiving and installing new firmware. Firmware update strategy design is fundamentally a risk-management exercise: a robot or embedded device deployed in the field that fails mid-update, or accepts a corrupted image, can become unreachable and require physical recovery, so the mechanisms covered here exist primarily to make update failure recoverable rather than catastrophic.

### Boot Sequence and Bootloader Role

```mermaid
flowchart TD
    A[Power-on / Reset] --> B[Boot ROM — fixed, vendor-programmed, unchangeable]
    B --> C{Boot ROM checks boot pins/fuses}
    C --> D[First-stage Bootloader — flash, minimal hardware init]
    D --> E{Valid application image present and verified?}
    E -->|Yes| F[Jump to Application Firmware]
    E -->|No / update pending| G[Enter update mode: await new image]
    G --> H[Receive + validate new image]
    H --> F
```

**Key Points**

- **Boot ROM**: on many MCUs, a small, immutable, factory-programmed first-stage loader baked into silicon at manufacture, whose job is typically limited to selecting a boot source (internal flash, external flash, UART/USB recovery mode) based on hardware pin state or fuse configuration — this stage is not field-updatable and represents the ultimate recovery fallback
- **First-stage / application bootloader**: the field-updatable (or at least distinct-from-application) code that decides which application image to run, and typically handles the actual firmware update protocol — this is the component most bootloader design discussion addresses directly
- The distinction between an immutable boot ROM and an updatable bootloader matters because it defines the true worst-case recovery path: as long as the boot ROM's fallback recovery mode (e.g., UART bootloader mode entered via a strapping pin) remains functional, a bricked application-level bootloader is still recoverable, typically requiring physical access

### Update Strategy: Single-Slot vs. A/B (Dual-Bank)

```mermaid
flowchart LR
    subgraph SingleSlot["Single-Slot Update"]
        S1[Application Slot] -->|erase + overwrite| S1
    end
    subgraph DualBank["A/B (Dual-Bank) Update"]
        A1[Slot A — currently running] 
        A2[Slot B — receives new image while A still runs]
        A2 -->|validated, switch boot target| A1B[Slot B becomes active on next boot]
    end
```

**Key Points**

- **Single-slot update**: the new firmware image overwrites the only application storage region in place — simplest to implement and requires the least flash budget, but a power loss or corruption during the write leaves the device with no valid application to boot, typically requiring the boot-ROM-level recovery fallback (if any) to recover
- **A/B (dual-bank) update**: two full application storage regions exist; the currently running image occupies one bank while a new image is written to the other, and only after the new image is fully received and validated does the bootloader switch its boot target to the new bank — this means the currently running application remains untouched and bootable throughout the entire update process, and a failed/corrupted update simply leaves the device running its prior, still-valid image
- A/B roughly doubles the flash budget required for application storage (two full application-sized regions instead of one), which is the direct tradeoff against its substantially stronger failure-safety guarantee — for flash-constrained targets (per the constraints discussed under memory-constrained embedded software design) this tradeoff is not automatic and must be weighed against the specific target's flash budget and the cost of a field recovery event

### Update Validation and Integrity

**Key Points**

- **Checksum/hash verification**: a CRC32 or cryptographic hash (SHA-256 or similar) computed over the received image and compared against an expected value transmitted alongside it, catching transmission corruption before the bootloader attempts to boot the new image
- **Digital signature verification**: for security-sensitive deployments, the new image is signed by a private key held only by the firmware publisher, and the bootloader verifies that signature using an embedded public key before accepting the image — this protects against a malicious or unauthorized firmware image being accepted, which a checksum alone does not address (a checksum only detects accidental corruption, not deliberate tampering)
- **Rollback protection / version monotonicity**: some secure bootloader designs additionally enforce that a new image's declared version number cannot be lower than the currently installed version, preventing an attacker from "upgrading" a device to a known-vulnerable older signed image (a downgrade attack) — this is a distinct concern from signature verification alone, since an older image can still carry a entirely valid signature
- Verification must complete, and the bootloader must confirm the result, before the application is ever booted from a newly written slot — checking only after boot has already begun defeats the purpose, since a corrupted or malicious image may have already begun executing by that point

### Boot Confirmation and Automatic Rollback

**Key Points**

- A common refinement on the A/B pattern adds a **boot confirmation** step: after switching to the new image, the bootloader marks that slot as "pending confirmation" rather than immediately permanent, and the new application must explicitly signal successful startup (e.g., completing its own self-test and calling a "confirm this image" bootloader API) within a bounded time or attempt count
- If confirmation does not occur — because the new firmware crashes, hangs, or fails its own self-check — the bootloader automatically reverts to the previous known-good slot on the next boot attempt, providing an automatic safety net against a new image that passed validation but is nonetheless functionally broken (a case checksum/signature verification alone cannot catch, since those only verify the image arrived intact and from a trusted source, not that it actually works correctly)
- This pattern directly parallels the watchdog timer concept introduced under interrupt handling and hardware timers: both provide an automatic, hardware-or-bootloader-enforced recovery mechanism triggered by the absence of an expected "I am healthy" signal within a bounded window, rather than relying on the faulty component to detect and report its own failure

### Update Delivery Mechanisms

**Key Points**

- **Wired (UART/USB/JTAG-SWD via debug probe)**: the simplest and most robust delivery path, commonly used for initial factory programming and bench-level development, but requiring physical access, making it unsuitable as the sole update path for widely field-deployed devices
- **Over-the-air (OTA) via Wi-Fi/cellular/Bluetooth**: necessary for devices without convenient physical access post-deployment, but introduces additional failure modes beyond the update mechanism itself — a connection dropped mid-transfer, or an update triggered while the device is performing a safety-critical task, both require explicit handling in the overall update strategy
- **Bridged via a companion computer**: in a robotics system with a micro-ROS MCU node (as introduced under micro-ROS for microcontroller integration) connected to a more capable companion computer, firmware updates for the MCU are commonly delivered by the companion computer acting as an intermediary, downloading the new image from a remote source and transferring it to the MCU over the existing serial/UDP link rather than requiring the MCU to manage its own independent network connectivity for updates
- Update timing/scheduling policy (e.g., only accepting an update when the device is idle and not mid-task, or requiring an explicit operator confirmation for safety-critical robotics deployments) is a system-level design decision layered on top of the bootloader mechanism itself, and is frequently as consequential to overall update safety as the bootloader's own integrity checks

### Bootloader Size and the Immutable/Updatable Boundary

**Key Points**

- The bootloader itself is typically placed in a protected, write-restricted flash region (often enforced via MCU-specific memory protection unit or flash write-protection configuration) so that a failed application update cannot accidentally corrupt the bootloader that would otherwise be needed to recover from it — this protected region is the practical, field-updatable analog to the boot ROM's factory-immutable guarantee
- Bootloader code itself should be kept minimal and thoroughly tested relative to application code, precisely because a bug in the bootloader is far more consequential (potentially unrecoverable without physical access) than an equivalent bug in application code that the bootloader's own update/rollback mechanisms could otherwise correct
- Some designs additionally version and update the bootloader itself, but this requires special care: a bootloader updating itself is the one case in this whole architecture where the safety net (the bootloader) is also the thing being modified, so bootloader self-update mechanisms typically rely on the boot-ROM-level fallback as their ultimate safety net, mirroring the layered dependency structure of the overall boot sequence

### Strategy Comparison

**Example**

| Strategy | Flash Overhead | Power-Loss Safety | Rollback on Bad Firmware | Typical Fit |
| --- | --- | --- | --- | --- |
| Single-slot, checksum only | Lowest | Poor — failed write can brick device | None | Bench/prototype devices, physically accessible for recovery |
| Single-slot, signed | Lowest | Poor | None | Security-conscious but flash-constrained, physically accessible |
| A/B, checksum/signed, no confirmation | ~2x application size | Strong — prior image remains bootable | Only for failed transfer, not for a validated-but-broken image | Field-deployed devices with moderate flash budget |
| A/B, signed, with boot confirmation and rollback | ~2x application size | Strong | Strong — also catches a validated-but-functionally-broken image | Field-deployed robotics/automation devices where remote recovery access is limited or costly |

[Inference] For any device where a failed update would require a costly field service visit or cannot be physically accessed at all, the additional flash cost of A/B with boot confirmation is generally justified by the failure modes it eliminates, though the specific threshold at which this tradeoff favors A/B depends on the target's available flash budget and the deployment's actual recovery cost.

---

**Related Topics**

- Digital signature schemes and public-key infrastructure for embedded firmware signing
- MCU-level flash write-protection and memory protection unit (MPU) configuration for bootloader isolation
- OTA update protocol design for bandwidth- and connectivity-constrained deployments
- Watchdog timer integration with boot confirmation logic (introduced under interrupt handling and hardware timers)
- Fleet-wide firmware version management and staged rollout strategies for multi-device robotics deployments