## Provisioning Robot Compute Platforms


### Overview

**Provisioning** is the process of taking a robot compute platform from a blank or generic state to a known, secure, enrolled, and operational state. It covers everything between "the board arrives from the supplier" and "the robot is authenticated to the fleet backend and running its desired software." A robot compute platform may be a single-board computer (SBC), a system-on-module (SoM) on a carrier board, an industrial PC, or a GPU-accelerated edge module. These differ widely in boot architecture, storage, and vendor tooling.

Provisioning is distinct from **updating**. Provisioning establishes the initial state, identity, and trust anchors. Updating changes the state of a robot that is already enrolled. In practice the two share mechanisms (image formats, A/B slots, update agents), but provisioning deals with problems that updates never see: an empty disk, no identity, no network configuration, unfused security hardware, and no record in the fleet inventory.

Provisioning stages in a typical robot lifecycle:

| Stage | Where it happens | Goal |
| --- | --- | --- |
| **Hardware bring-up** | Engineering lab | Validate boards, firmware, and peripherals for a new platform |
| **Golden image creation** | Build pipeline | Produce a reproducible, tested base image |
| **Factory provisioning** | Manufacturing line or contract manufacturer | Flash the image, inject identity, record the device in inventory |
| **Enrollment** | First boot, at the customer site or factory | Authenticate to the backend, obtain site configuration and desired state |
| **Commissioning** | Deployment site | Calibrate, map, and validate the robot in its environment |
| **Reprovisioning** | Service depot or field | Recover from failure, repurpose, or replace a compute module |
| **Decommissioning** | End of life or return | Revoke credentials, wipe data, archive records |

**Key Points**

- A provisioned robot has four essentials: a known software image, a unique device identity rooted in hardware where possible, a trust chain from boot to application, and a record in the fleet inventory.
- The boot chain is vendor-specific. Provisioning tooling (recovery modes, flashing utilities, fuse programming) varies by SoC family, so always consult the vendor's documentation for the exact procedure and version.
- Separate what is the same on every robot (the golden image) from what is unique per robot (identity, calibration, serial number, site configuration). Mixing them makes images unreproducible and factory processes fragile.
- Security configuration steps such as fusing keys or enabling secure boot are often **irreversible**. Treat them as controlled, audited operations and test the procedure on sacrificial units first.
- Provisioning must be repeatable, scriptable, and verifiable at manufacturing scale. A manual procedure that works on the bench rarely survives a production line.
- Every provisioning step should produce a recorded result (pass or fail, versions, identifiers) so each unit has a traceable history.

### Robot Compute Platform Landscape

| Platform class | Examples | Typical boot and provisioning traits |
| --- | --- | --- |
| **x86-64 industrial PC** | Fanless embedded PCs, NUC-class systems | UEFI firmware; PXE or USB installer boot; TPM 2.0 commonly available; standard disk imaging works |
| **ARM SBC** | Raspberry Pi class, similar community boards | Firmware on SD, eMMC, or SPI flash; media imaged externally; limited or absent hardware root of trust on some models |
| **GPU edge module on carrier** | NVIDIA Jetson family and similar | Vendor boot chain with recovery mode over USB; vendor flashing tools; fuse-based secure boot options |
| **SoM with NXP, TI, Rockchip, or similar SoC** | i.MX, AM6x, RK35xx class | Boot ROM loads bootloader from eMMC, SD, or USB serial download mode; vendor flashing tools; HAB, AHAB, or similar secure boot features |
| **Microcontroller and real-time companion boards** | STM32, RP2040, and similar | Bootloader or debug probe for programming; separate firmware identity and update path |
| **FPGA-SoC** | Zynq, Cyclone V SoC class | Bitstream plus processor image; boot mode set by pins or fuses |

Feature availability (secure boot, fused keys, TPM, measured boot, recovery interfaces) differs by model and silicon revision, so verify against the datasheet and vendor security guide before designing the provisioning flow.

### The Boot Chain and Root of Trust

Every provisioning design starts from understanding what code runs first and what verifies it.

(svg_diagram) Secure Boot Chain of Trust

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 300" width="100%" role="img" aria-label="(svg_diagram) Secure boot chain of trust">
<title>(svg_diagram) Secure Boot Chain of Trust</title>
<text x="20" y="22" font-family="sans-serif" font-size="14" font-weight="bold" fill="#222">(svg_diagram) Secure Boot Chain of Trust</text>
<rect x="20" y="60" width="130" height="80" rx="8" fill="#ffebee" stroke="#c62828" />
<text x="85" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Boot ROM</text>
<text x="85" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">immutable</text>
<text x="85" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">holds key hash</text>
<rect x="190" y="60" width="130" height="80" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="255" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">First-stage</text>
<text x="255" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">bootloader</text>
<text x="255" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">signed</text>
<rect x="360" y="60" width="130" height="80" rx="8" fill="#fff3e0" stroke="#e65100" />
<text x="425" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">U-Boot or UEFI</text>
<text x="425" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">verifies kernel</text>
<text x="425" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">and device tree</text>
<rect x="530" y="60" width="130" height="80" rx="8" fill="#e3f2fd" stroke="#1565c0" />
<text x="595" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Kernel +</text>
<text x="595" y="108" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">initramfs</text>
<text x="595" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">verifies rootfs</text>
<rect x="700" y="60" width="180" height="80" rx="8" fill="#e8f5e9" stroke="#2e7d32" />
<text x="790" y="90" text-anchor="middle" font-family="sans-serif" font-size="13" fill="#111">Root filesystem</text>
<text x="790" y="110" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">dm-verity or signed image</text>
<text x="790" y="126" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111">then robot applications</text>
<path d="M150,100 H190" stroke="#444" stroke-width="2" fill="none" marker-end="url(#bootarrow)" />
<path d="M320,100 H360" stroke="#444" stroke-width="2" fill="none" marker-end="url(#bootarrow)" />
<path d="M490,100 H530" stroke="#444" stroke-width="2" fill="none" marker-end="url(#bootarrow)" />
<path d="M660,100 H700" stroke="#444" stroke-width="2" fill="none" marker-end="url(#bootarrow)" />
<rect x="20" y="180" width="860" height="40" rx="8" fill="#fffde7" stroke="#f9a825" />
<text x="450" y="205" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Each stage verifies the signature of the next stage before executing it (verified boot)</text>
<rect x="20" y="235" width="860" height="40" rx="8" fill="#f3e5f5" stroke="#6a1b9a" />
<text x="450" y="260" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111">Measured boot (optional): each stage also records a hash into TPM PCRs for later attestation</text>
</svg>

| Concept | Meaning |
| --- | --- |
| **Root of trust** | The immutable starting point (boot ROM plus fused or write-protected key material) that all later trust derives from |
| **Verified boot** | Each stage cryptographically verifies the next before running it; failure stops or falls back |
| **Measured boot** | Each stage records a hash (a measurement) into a tamper-evident register, typically TPM Platform Configuration Registers (PCRs), without necessarily blocking boot |
| **Remote attestation** | A device proves to a remote verifier which software it booted, using a signed quote of its measurements |
| **Secure element / TPM** | Tamper-resistant hardware that stores keys and performs cryptographic operations without exposing private keys |
| **Fuses / OTP** | One-time-programmable memory used to store key hashes, disable debug interfaces, or set security modes |
| **Debug lockdown** | Disabling JTAG, serial download, or other interfaces that would allow bypassing the chain |

Hash-based key anchoring is common: the boot ROM stores a hash of the public key (or a digest of a key table) in fuses, and verifies the first-stage bootloader's signature using the public key shipped alongside the image. Revoking a compromised signing key is possible only if the silicon supports multiple key slots or revocation fuses.

**Example** (vendor-neutral outline of the fusing decision)

```text
Development units:  secure boot OFF or "open" mode, debug ports enabled, keys not fused
Pre-production:     secure boot ON with development signing keys, fuses NOT locked where reversible
Production units:   secure boot ON with production keys held in an HSM, debug locked,
                    key hash fused, revocation slot reserved
```

Exact fuse names, lifecycle states, and reversibility depend on the SoC and its security reference manual.

### Golden Image Construction

A **golden image** is the standard, versioned software image written to every robot of a given hardware class. It should be built by a pipeline, never by hand.

#### Build Approaches

| Approach | Tooling examples | Characteristics |
| --- | --- | --- |
| **Distribution-based customization** | Ubuntu or Debian base plus cloud-init, debootstrap, image builders | Fast to start; larger images; package-manager updates |
| **Embedded Linux build system** | Yocto Project / OpenEmbedded, Buildroot | Minimal, reproducible images; SBOM and license tooling; long build times |
| **Immutable and transactional OS** | Ubuntu Core, OSTree-based systems, other read-only-root designs | Atomic updates and rollback built in; stricter application model |
| **Vendor BSP image** | Vendor-supplied images and SDKs | Fastest path to working drivers; verify update cadence, licensing, and security patch support |
| **Nix-based images** | NixOS image tooling | Strong reproducibility; smaller robotics ecosystem |

Vendor board support packages (BSPs) frequently pin an older kernel and bootloader. Plan for how security fixes reach your image over the product's lifetime, and prefer platforms with an upstream or well-maintained kernel path.

#### Contents of a Robot Golden Image

| Layer | Contents |
| --- | --- |
| **Firmware and bootloader** | Verified bootloader, device trees for each carrier board revision |
| **Kernel** | Configured for the hardware, with real-time patches if required, and needed drivers (CAN, serial, camera, GPU) |
| **Base OS** | Minimal userland, time sync (chrony), SSH hardening, firewall defaults, logging |
| **Runtime layer** | Container runtime or snap daemon, update agent, and ROS 2 base packages if installed natively |
| **Provisioning hooks** | First-boot services (enrollment, disk expansion, identity retrieval) |
| **Partition layout** | Boot, A/B root slots, persistent data partition, optional encrypted partition |

#### Partition Layout

A robot layout separates immutable system content from persistent data, so an OS update never destroys calibration or logs.

```text
/dev/mmcblk0 (or NVMe)
├── bootloader area / firmware partitions (A and B copies where supported)
├── boot-A       kernel, device tree, initramfs
├── boot-B
├── rootfs-A     read-only root filesystem (verity-protected if used)
├── rootfs-B
├── data         persistent: configuration, calibration, maps, logs, container store
└── (optional) encrypted vault partition for secrets and customer data
```

**Example** (disk usage planning)

Total storage $T = 64\ \text{GB}$. Each root slot $R = 6\ \text{GB}$, each boot slot $0.25\ \text{GB}$, firmware reserve $0.5\ \text{GB}$. The data partition receives the remainder:

$$D = T - 2R - 2B - F = 64 - 12 - 0.5 - 0.5 = 51\ \text{GB}$$

The A/B scheme costs $2R$ in storage, which is why small-flash robots sometimes choose a recovery-partition or single-slot-plus-recovery design instead. The tradeoff is a rollback path that depends on reflashing a smaller recovery image.

#### Reproducibility

- Pin all inputs: layer revisions, package versions or dated snapshot mirrors, base image digests, toolchain versions.
- Build in a clean, versioned environment (a container or ephemeral VM).
- Record the image's SBOM, the build's source revision, and a cryptographic hash of every output.
- Sign the image (or the update bundle) with a key held in an HSM or a managed signing service, separate from developer machines.
- Test the image in an emulated or hardware-in-the-loop environment before it is released to the factory.

### Flashing and Imaging Methods

| Method | How it works | Typical use |
| --- | --- | --- |
| **Removable media imaging** | Write an image to SD or USB with a block-copy tool, insert into the robot | Prototyping, SBCs, small batches |
| **Direct eMMC or NVMe programming** | Programmer or fixture writes the storage before the module is soldered or assembled | High-volume manufacturing |
| **Vendor recovery-mode flashing** | Device boots from ROM into a USB recovery or serial download mode; host tool pushes bootloader and image | SoM and edge-GPU platforms, bricked-unit recovery |
| **Network boot (PXE, HTTP boot, TFTP)** | Firmware fetches a bootloader and installer over the network | x86 industrial PCs, lab racks |
| **Installer media with automated answers** | Bootable installer with preseed, autoinstall, or kickstart-style configuration | x86 platforms with standard installers |
| **Self-flash from a provisioning stick** | USB stick boots a small provisioning OS that images the internal storage and reports completion | Service depots, small manufacturing lines |
| **Over-the-network provisioning agent** | Minimal first-boot image pulls the full image and configuration from the backend | Repurposing and large fleets with reliable connectivity |

**Example** (generic block imaging with verification; always confirm the target device name, since writing to the wrong device destroys data)

```bash
# Identify the target carefully before writing
lsblk -o NAME,SIZE,MODEL,TRAN

# Write a compressed image, then verify what was written against the source
IMG=robot-base-5.2.0-arm64.img.zst
TARGET=/dev/sdX                        # placeholder, never run with an unverified device name
zstd -dc "$IMG" | sudo dd of="$TARGET" bs=4M conv=fsync status=progress
sync

# Verify: compare the first N bytes of the device with the decompressed image
SIZE=$(zstd -dc "$IMG" | wc -c)
cmp -n "$SIZE" <(zstd -dc "$IMG") "$TARGET" && echo "verify OK"
```

**Example** (sparse images and bmap-style tools are faster for large mostly-empty images)

```bash
# bmaptool copies only mapped blocks and verifies checksums (tool and options vary by version)
sudo bmaptool copy --bmap robot-base-5.2.0.wic.bmap robot-base-5.2.0.wic.gz /dev/sdX
```

Production flashing tools differ greatly by vendor. For recovery-mode platforms the sequence is generally: put the module in recovery mode (a button, jumper, or GPIO strap), confirm that the host sees the USB recovery device, run the vendor flashing script with the correct board and carrier configuration, and verify the result. Pass or fail must be captured by the factory test system.

### Device Identity

A robot needs an identity that is unique, unforgeable, and revocable.

| Identity element | Purpose | Notes |
| --- | --- | --- |
| **Serial number** | Human and inventory reference | Assigned by manufacturing; not a secret and not authentication |
| **Hardware identifiers** | MAC addresses, SoC unique ID, TPM endorsement key | Useful for inventory binding; MAC addresses can be spoofed |
| **Device certificate and private key** | Mutual TLS authentication to the backend | Private key should be generated in and never leave a TPM or secure element where possible |
| **Enrollment token / claim code** | One-time credential for first contact | Short-lived and single-use; avoids shipping a shared long-lived secret in the image |
| **Fleet and site assignment** | Which customer, site, and ring the robot belongs to | Assigned at enrollment, not baked into the image |

#### Identity Provisioning Models

| Model | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Factory-injected certificate** | The factory generates a keypair (ideally inside the secure element), has a CA sign a certificate, and stores it | Robot is authenticated from first boot; no shared secrets in the field | Needs a secure factory PKI process and a trusted manufacturing environment |
| **On-device key generation plus CSR** | The robot generates its own key on first boot and submits a certificate signing request, authorized by a token or attestation | Private key never leaves the device; fewer factory secrets | Needs a secure bootstrap channel and an authorization decision at the backend |
| **Pre-provisioned secure element** | Chip vendor or a trusted party preloads keys and certificates in the secure element | Strong hardware binding; fast factory flow | Depends on supplier processes and certificate chain policies |
| **Zero-touch enrollment** | The robot presents a hardware-bound credential on first connection and is auto-assigned by pre-registered serial or voucher | Minimal field handling | Requires the inventory to be loaded before shipment |
| **Shared bootstrap secret** | The same credential is baked into every image | Simple | A single leak compromises the whole fleet; avoid |

#### Enrollment Flow

```mermaid
sequenceDiagram
    participant R as Robot (first boot)
    participant SE as TPM or secure element
    participant B as Provisioning service
    participant CA as Certificate authority
    participant F as Fleet backend
    R->>SE: Generate keypair (private key stays in hardware)
    SE-->>R: Public key and attestation evidence
    R->>B: Enrollment request: serial, public key, attestation, claim token
    B->>B: Verify token, serial in inventory, attestation, anti-replay
    B->>CA: Request certificate for verified public key
    CA-->>B: Signed device certificate
    B-->>R: Certificate, backend endpoints, trust bundle
    R->>F: Mutually authenticated connection (mTLS)
    F-->>R: Initial desired state: site, ring, applications, configuration
    R->>F: Report installed versions and capabilities
```

Enrollment hardening practices:

1. Tokens are single-use, short-lived, and bound to a serial number or hardware identifier.
2. The provisioning service rate-limits and logs requests, and alerts on duplicate serials or repeated failures.
3. Re-enrollment of an already-enrolled serial requires explicit authorization, since it is also how a cloned or stolen device might try to regain access.
4. The trust bundle delivered to the robot lets it verify the backend independently of public web certificate authorities where policy requires it.
5. Certificates are short- to medium-lived and rotated automatically, with a revocation or deny-list mechanism at the backend.

#### Certificate Lifetime Planning

If a certificate is valid for $L$ days and the robot renews when a fraction $\rho$ of its life has elapsed, the renewal window must exceed the longest expected offline period $O_{max}$:

$$(1-\rho)\,L > O_{max}$$

**Example**

With $L = 90$ days and $\rho = 2/3$ (renew at day 60), the renewal window is $(1 - 2/3) \times 90 = 30$ days. A robot stored in a warehouse for 45 days would find its certificate expired and would need a recovery path (a backup enrollment method or a longer-lived bootstrap certificate with restricted rights). Choose lifetimes against the realistic offline and storage periods of your fleet.

### Disk Encryption and Secrets

| Mechanism | Description | Considerations |
| --- | --- | --- |
| **Full-disk encryption (LUKS/dm-crypt)** | Encrypts a partition; key released at boot | Without a hardware-bound key, a key stored on the same disk adds no protection |
| **TPM-sealed keys** | Disk key sealed to the TPM and released only when PCR measurements match the expected boot chain | Protects against offline disk theft; breaks if the boot chain legitimately changes without resealing |
| **Secure-element or vendor key storage** | Keys held by SoC security engine or secure element | Platform-specific APIs |
| **Per-file or per-partition encryption of sensitive data only** | Encrypt customer data and secrets, leave system partitions read-only and verified | Lower overhead; clearer boundaries |
| **Secret delivery at enrollment** | Per-robot secrets issued by the backend over mTLS after authentication | Avoids baking secrets into images |

Headless robots cannot ask for a passphrase at boot, so unattended unlock needs TPM sealing, a network-bound key service, or a similar mechanism. Plan for the recovery case (TPM replaced, boot chain updated, board swapped) before the first unit ships.

**Example** (TPM-backed LUKS enrollment sketch; tool names and flags vary by distribution and version)

```bash
# Create an encrypted data partition and bind the unlock key to TPM PCR values
sudo cryptsetup luksFormat /dev/nvme0n1p5
sudo systemd-cryptenroll --tpm2-device=auto --tpm2-pcrs=0+7 /dev/nvme0n1p5
# Keep an offline recovery key escrowed in a controlled system, not on the robot
sudo systemd-cryptenroll --recovery-key /dev/nvme0n1p5
```

### First-Boot Configuration

First boot turns a generic image into a specific robot. Keep this logic in a small, idempotent set of services that run once and record completion.

| Task | Notes |
| --- | --- |
| **Expand the data partition** | Grow into the remaining storage; verify the filesystem |
| **Generate host keys and machine ID** | Never ship identical SSH host keys or machine IDs in a cloned image |
| **Set hostname and network configuration** | Derived from serial number or assigned at enrollment |
| **Discover hardware** | Probe the bus (CAN, USB, I2C, PCIe) and detect carrier board revision and attached peripherals |
| **Enroll** | Run the enrollment protocol |
| **Apply site and robot configuration** | Pull layered configuration, validate against schema |
| **Start the update agent and pull the desired state** | Install applications by digest |
| **Self-test and report** | Sensors reachable, actuators responding in a safe mode, storage healthy |

Cloud-init is widely used for this on x86 and ARM Linux images. It reads a data source (a mounted configuration partition, network metadata service, or seed file) and applies users, SSH keys, packages, files, and commands on first boot.

**Example**

```yaml
#cloud-config
# Delivered via a NoCloud seed partition on the provisioning media
hostname: robot-pending          # replaced after enrollment assigns the final name
manage_etc_hosts: true
ssh_pwauth: false
users:
  - name: svc-fleet
    groups: [sudo]
    shell: /bin/bash
    lock_passwd: true
    ssh_authorized_keys:
      - ssh-ed25519 AAAA...example provisioning-ca
write_files:
  - path: /etc/fleet/enroll.env
    permissions: "0600"
    content: |
      FLEET_PROVISIONING_URL=https://provision.example.com
      ENROLL_TOKEN_FILE=/boot/firmware/enroll-token
growpart:
  mode: auto
  devices: ["/var/lib/robot-data"]
runcmd:
  - [ systemctl, enable, --now, chrony ]
  - [ systemctl, enable, --now, fleet-enroll.service ]
```

Configuration keys, supported data sources, and module availability depend on the cloud-init version and image build.

**Example** (idempotent first-boot service skeleton)

```ini
# /etc/systemd/system/fleet-enroll.service
[Unit]
Description=Enroll robot with fleet backend (runs once)
After=network-online.target time-sync.target
Wants=network-online.target
ConditionPathExists=!/var/lib/fleet/enrolled

[Service]
Type=oneshot
ExecStart=/usr/local/sbin/fleet-enroll
ExecStartPost=/usr/bin/touch /var/lib/fleet/enrolled
RemainAfterExit=yes
Restart=on-failure
RestartSec=30

[Install]
WantedBy=multi-user.target
```

An enrollment service that depends on correct time (certificate validation needs a plausible clock) should wait for time sync, or use a time source available offline such as a battery-backed real-time clock. Many boards lack a battery-backed RTC, which commonly causes first-boot certificate failures.

### Hardware Variants and Capability Discovery

Real fleets contain several board revisions, sensor sets, and carrier boards. Provisioning must establish which variant each unit is.

| Technique | Notes |
| --- | --- |
| **EEPROM identification** | A small I2C EEPROM on the carrier or peripheral stores model, revision, and serial; written during manufacturing, read at boot |
| **Device tree overlays** | The bootloader or first-boot logic selects overlays matching detected hardware |
| **Bus probing** | Enumerate USB, PCIe, CAN nodes, and I2C addresses; compare with the expected configuration |
| **Provisioning-time declaration** | The factory station writes the bill of materials (BOM) variant to the inventory and to the device |
| **Reconciliation** | At each boot, compare detected hardware against the declared capability set and report mismatches |

The capability set derived from this process feeds the backend's scheduling decisions (which applications may run on which robots). A mismatch between declared and detected hardware (a missing camera, a swapped board) should create an alert and may block applications that depend on that capability.

### Manufacturing Provisioning Pipeline

A production line needs a deterministic, auditable process.

```mermaid
flowchart TD
    A["Compute module arrives, label scanned, serial recorded"] --> B["Flash bootloader and golden image via fixture"]
    B --> C{"Flash and verify OK?"}
    C -- "No" --> X["Quarantine: rework or scrap, record failure"]
    C -- "Yes" --> D["Program carrier EEPROM: variant, revision, serial"]
    D --> E["Inject or generate device identity in TPM or secure element"]
    E --> F["Fuse secure boot keys and lock debug (production units only)"]
    F --> G["Functional test: CPU, memory, storage, network, CAN, sensors, thermal"]
    G --> H{"All tests pass?"}
    H -- "No" --> X
    H -- "Yes" --> I["Register device in fleet inventory with certificate fingerprint and test results"]
    I --> J["Burn-in and final image verification"]
    J --> K["Pack and ship, enrollment token delivered through a separate channel"]
```

Production-line practices:

| Practice | Purpose |
| --- | --- |
| **Fixture-based flashing with automated verification** | Removes operator error; every unit gets the same process |
| **Per-unit result record** | Image version, bootloader version, test results, identity fingerprint, operator, station, timestamp |
| **Signing keys in an HSM, never on the line** | The line requests signatures or uses pre-signed images; private signing keys do not live on factory PCs |
| **Separate factory credentials from field credentials** | Factory access should not be able to impersonate a deployed robot |
| **Contract-manufacturer controls** | Define what the supplier may see and hold; limit secrets exposure; audit |
| **Golden unit regression** | Periodically run a known-good unit through the line to catch tooling drift |
| **Traceability** | Link each serial to image digest, BOM revision, and firmware versions for later recall or vulnerability analysis |

**Throughput planning.** If flashing and verification of one unit takes $t_f$ minutes, functional test $t_t$ minutes, and a station handles one unit at a time, the line is limited by the slowest stage. With $N$ parallel fixtures at the bottleneck stage, the throughput is approximately

$$\text{units/hour} \approx \frac{60\,N}{t_{bottleneck}}$$

**Example**

If flashing takes 12 minutes and testing takes 8 minutes, flashing is the bottleneck. With 6 parallel flashing fixtures, throughput is $60 \times 6 / 12 = 30$ units per hour, and testing needs at least $\lceil 30 \times 8 / 60 \rceil = 4$ parallel test stations to keep up.

### Provisioning for Development and Small Fleets

Not every team has a factory line. Lighter-weight options:

| Scenario | Approach |
| --- | --- |
| **Single developer, a few robots** | Image SD or eMMC from a build artifact; cloud-init or a script for hostname and keys |
| **Lab with many identical robots** | PXE or USB provisioning stick with automated install; inventory spreadsheet replaced by a small database |
| **Pilot deployments (tens of robots)** | Pre-built images, a scripted provisioning station, per-robot token generation, basic fleet backend enrollment |
| **Replacing a failed compute module** | Provision a new module to the same logical robot identity (see below) |

Even small teams should avoid shared passwords, avoid shipping default credentials, and record each robot's image version and identity.

### Reprovisioning, Replacement, and Recovery

| Event | Process |
| --- | --- |
| **Corrupted software, robot still reachable** | Backend commands a reinstall or rollback; update agent performs it |
| **Unbootable system** | Recovery mode, recovery partition, or removable media restores a known image; data partition may survive |
| **Compute module replaced** | New module gets a new hardware identity; the backend binds it to the existing robot record and transfers configuration, calibration, and maps from backup |
| **Robot sold or reassigned** | Revoke credentials, wipe the data and vault partitions, re-enroll under the new owner or site |
| **Suspected compromise** | Revoke certificate, isolate the robot, reimage from a verified image after forensic capture, re-enroll with fresh identity |

**Separate "robot identity" from "compute identity."** A robot (the physical machine with a serial number and calibration) outlives any single compute module. Keep the logical robot record in the backend, and treat the compute module's hardware identity as an attached credential that can be replaced.

**Backups to plan for:** calibration data (it belongs to the physical robot, not the computer), site maps, per-robot configuration, and any locally generated keys that the recovery process cannot recreate.

### Provisioning Safety

Provisioning interacts with physical hardware that can move, so:

1. **Keep actuators disabled during provisioning.** Motor power, brakes, and enable lines should default to a safe state until a verified application explicitly enables them. Flashing a microcontroller that controls motor drivers must not cause unexpected movement.
2. **Separate safety-related firmware from application provisioning.** Safety controllers and their certified firmware typically have their own change-control process. Do not let a generic fleet agent modify them.
3. **Verify after flashing and before enabling motion.** A post-provision self-test should confirm sensor ranges, encoder counts, emergency-stop circuit status, and communication with the safety controller.
4. **Provision in a controlled area.** Wheels off the ground, arms in a rest position, or the robot in a test cell.
5. **Record safety-relevant configuration** (speed limits, protective zones) as part of the provisioning record, and keep it under reviewed, signed change control.

Requirements for re-validation after software or hardware changes depend on the applicable safety standards and the product's safety case, so consult the safety engineering process for your product.

### Network Bootstrapping

A robot at first boot may have no known network. Typical solutions:

| Method | Notes |
| --- | --- |
| **Wired Ethernet with DHCP** | Most reliable; factory and depot networks usually offer it |
| **Pre-provisioned Wi-Fi credentials on provisioning media** | Credentials are in a configuration partition; per-site credentials should not be baked into a shared image |
| **Provisioning access point or captive mode** | The robot starts a temporary access point so a technician can supply site network details from a phone or laptop; protect with a one-time code and time limit |
| **Cellular modem** | Pre-configured APN and SIM profile; eSIM provisioning where supported |
| **Out-of-band technician connection** | Serial console or USB gadget networking for headless setup |
| **Bluetooth Low Energy or NFC pairing** | For on-site configuration by a technician's device; verify the pairing is authenticated |

Time and name resolution are common first-boot failures: certificate validation fails if the clock is wrong, and enrollment endpoints that depend on DNS fail on networks that block it. Include time-sync fallback (several NTP sources, an RTC) and clear, logged error output.

### Verification and Acceptance Tests

Provisioning is complete only when the unit proves it is correct.

| Test category | Checks |
| --- | --- |
| **Image integrity** | Image hash and signature match the release; bootloader and kernel versions as expected |
| **Boot chain** | Secure boot enabled and enforcing (for production units); debug interfaces locked; measured-boot PCRs match the expected values |
| **Identity** | Certificate valid and chained to the right CA; private key resides in hardware; unique serial and no duplicate in inventory |
| **Hardware** | CPU and memory stress, storage health, thermal behavior, network throughput, camera and lidar enumeration, CAN bus loopback |
| **Software** | Update agent running, desired state reachable, health checks pass |
| **Security posture** | No default credentials; unused services disabled; SSH policy as intended; firewall default-deny |
| **Time** | Clock accurate; time sync working |
| **Safety** | Actuators in safe state; e-stop chain verified |

**Example** (acceptance script outline)

```bash
#!/usr/bin/env bash
set -euo pipefail
fail() { echo "FAIL: $*" >&2; exit 1; }

# Version checks
[ "$(cat /etc/robot-image-version)" = "5.2.0" ] || fail "unexpected image version"

# Verified boot status (mechanism is platform-specific; shown schematically)
fleet-platform-tool secure-boot-status | grep -q "enforcing" || fail "secure boot not enforcing"

# Identity present and valid for at least 60 more days
openssl x509 -in /var/lib/fleet/device.crt -noout -checkend $((60*86400)) || fail "certificate expiring"

# Hardware inventory matches declared variant
fleet-hw-probe --compare /var/lib/fleet/declared-capabilities.json || fail "hardware mismatch"

# Storage health and free space
df --output=avail /var/lib/robot-data | tail -1 | awk '{ if ($1 < 10*1024*1024) exit 1 }' || fail "data partition too small"

# Backend reachability with mutual TLS
fleet-cli ping --timeout 10 || fail "backend unreachable"

echo "PASS"
```

Tool names in the script are placeholders for platform-specific commands.

### Provisioning Records and Inventory

The fleet inventory is the source of truth for what was provisioned.

| Field | Purpose |
| --- | --- |
| Serial number and hardware revision | Identification and recall scope |
| Compute module serial, carrier board revision | Replacement tracking |
| Image version and digest, bootloader and firmware versions | Vulnerability response |
| Certificate fingerprint and expiry | Trust and renewal tracking |
| Secure boot and debug-lock state | Security audit |
| Factory test results and date | Quality traceability |
| Declared capabilities and detected capabilities | Capability matching |
| Fleet, site, and ring assignment | Operations |
| Lifecycle state (manufactured, enrolled, in service, in repair, decommissioned) | Lifecycle control |

Lifecycle states form a small state machine:

```mermaid
stateDiagram-v2
    [*] --> Manufactured
    Manufactured --> Provisioned: image, identity, tests recorded
    Provisioned --> Enrolled: first contact and certificate issued
    Enrolled --> InService: commissioned at site
    InService --> InRepair: fault or module swap
    InRepair --> InService: repaired and revalidated
    InRepair --> Provisioned: reflashed and re-enrolled
    InService --> Decommissioned: end of life
    Provisioned --> Quarantined: failed audit or suspected clone
    Enrolled --> Quarantined: suspected compromise
    Quarantined --> Provisioned: reimaged with fresh identity
    Quarantined --> Decommissioned: scrapped
    Decommissioned --> [*]
```

### Common Pitfalls

1. Baking per-fleet or per-site secrets, shared passwords, or a shared bootstrap token into the golden image.
2. Cloning a disk image without regenerating SSH host keys, machine IDs, and device certificates, so many robots share one identity.
3. Locking fuses or enabling secure boot before the signing and recovery procedures are proven, producing units that cannot be updated or recovered.
4. Storing production signing keys on build servers or factory PCs instead of an HSM or managed signing service.
5. Assuming a battery-backed clock exists, then failing certificate validation after power loss.
6. Treating the MAC address or serial number as proof of identity.
7. Using full-disk encryption with a key stored on the same disk, which adds no real protection.
8. Mixing calibration and configuration into the OS image, so a reflash erases per-robot data.
9. No procedure for compute module replacement, so the robot's identity, calibration, and history are lost.
10. Letting provisioning leave actuators enabled or boards in unpredictable states.
11. Relying on vendor BSP images with no plan for security updates over the product lifetime.
12. Skipping post-flash verification and finding corrupted images only in the field.
13. Not recording per-unit provisioning data, which makes recalls and vulnerability scoping guesswork.
14. Choosing certificate lifetimes without regard to how long robots may sit powered off.
15. Provisioning flows that work only with unrestricted internet access, then fail on locked-down factory or customer networks.

### Hands-On Lab

Goal: build a minimal provisioning flow for a robot compute platform (a Raspberry Pi-class SBC, an x86 mini PC, or a VM as a stand-in), including identity, enrollment against a mock backend, and acceptance testing.

1. **Define the layout.** Decide on partitions: boot, rootfs, data. Write the layout down, including sizes, using the calculation from the partition layout section.
2. **Build the golden image.** Start from a Debian or Ubuntu base. Add `chrony`, `cloud-init`, SSH with password authentication disabled, and a placeholder update agent. Record the SBOM (for example with Syft) and the image hash.
3. **Add first-boot services.** Write the `fleet-enroll` oneshot service and a script that regenerates SSH host keys and machine ID on first boot, and expands the data partition.
4. **Write a mock provisioning service.** Implement a small HTTPS service (Python with Flask or FastAPI) that accepts a serial number, a CSR, and a claim token, validates the token (single-use), signs the CSR with a lab CA (OpenSSL or `step-ca`), and returns the certificate.
5. **Generate identity on the device.** On first boot, generate a key (use a software TPM such as `swtpm` or a real TPM if available), create a CSR, call the mock service, and store the certificate.
6. **Test mutual TLS.** Add an endpoint on the mock backend that requires a client certificate and returns the robot's desired state. Confirm the robot can fetch it and that an unenrolled client cannot.
7. **Exercise the failure cases.** Reuse a claim token and confirm rejection. Enroll the same serial twice and confirm it is flagged. Set the clock far in the past and observe the certificate validation failure, then add a time-sync dependency to fix it.
8. **Encrypt the data partition.** Use LUKS with a TPM-sealed key (or a keyfile delivered after enrollment, for a stand-in), and verify that the partition cannot be mounted on another machine.
9. **Write the acceptance script.** Adapt the example above: image version, certificate validity, hardware probe, storage space, backend reachability. Make the script produce a JSON result.
10. **Record the unit.** Have the script post its result and certificate fingerprint to the mock backend's inventory endpoint, and view the inventory.
11. **Simulate module replacement.** Wipe the device and enroll it again under a new identity, bound to the same logical robot record. Confirm that calibration data restored from backup lands on the new module.
12. **Optional hardening.** Add dm-verity to the root filesystem, or enable secure boot with your own keys in a VM using OVMF, and confirm that a modified kernel fails to boot.

**Conclusion**

Provisioning decides whether a fleet starts from a secure, uniform, and traceable baseline or from a pile of one-off machines. The reliable pattern separates the reproducible golden image from per-robot identity, anchors trust in hardware (a verified boot chain and a TPM or secure element), enrolls each robot through an authenticated and auditable flow, and records the result of every step in a fleet inventory. Manufacturing, depot, and field scenarios all draw on the same building blocks, scaled to the available process. Because many security steps are irreversible and robots can move, the procedures need careful rehearsal, safe default states, and acceptance tests that prove each unit is correct before it enters service. Design the replacement, recovery, and decommissioning paths at the same time as the first-time flow, since a long-lived robot will use them.

**Related Topics**

- Yocto, Buildroot, and image-building pipelines for robot platforms
- Vendor secure boot programming guides (NXP HAB/AHAB, NVIDIA Jetson secure boot, TI and Rockchip equivalents)
- TPM 2.0, measured boot, and remote attestation (systemd-cryptenroll, Keylime, vendor attestation services)
- Public key infrastructure for device fleets (step-ca, EJBCA, cloud IoT CA services)
- Zero-touch provisioning standards and vouchers (FIDO Device Onboard, BRSKI)
- A/B update frameworks (RAUC, Mender, SWUpdate) and recovery partition design
- dm-verity, fs-verity, and read-only root filesystem design
- cloud-init, Ignition, and first-boot configuration frameworks
- Hardware abstraction through device tree overlays and EEPROM-based board identification
- Manufacturing test systems and traceability databases
- Fleet inventory and lifecycle management
- Decommissioning, data wiping, and secure disposal of robot compute modules