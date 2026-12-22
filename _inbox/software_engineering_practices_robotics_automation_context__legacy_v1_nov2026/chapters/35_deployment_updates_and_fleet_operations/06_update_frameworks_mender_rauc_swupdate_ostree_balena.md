## Update Frameworks (Mender, RAUC, SWUpdate, OSTree, balena)


### Purpose and Scope

An **update framework** is the on-device agent, packaging format, and (optionally) server-side infrastructure that moves a new software version onto a device safely. A robot cannot be reflashed by hand once it is deployed in a warehouse, farm, or hospital. The update path therefore has to survive power loss mid-write, bad releases, flaky networks, and operators who are not engineers.

The five frameworks covered here sit at different layers:

| Framework | Primary update unit | Primary layer | Server component |
| --- | --- | --- | --- |
| Mender | Artifact (`.mender`) with pluggable Update Modules | OS image and application | Mender Server (hosted or self-hosted) |
| RAUC | Signed bundle (`.raucb`) | OS image (slots) | None built in (pair with hawkBit, custom backend) |
| SWUpdate | Signed CPIO archive (`.swu`) with `sw-description` | OS image, files, bootloader, anything via handlers | None built in (suricatta client for hawkBit and others) |
| OSTree | Content-addressed filesystem commit | Whole root filesystem tree | None built in (plain HTTP repo; wrapped by rpm-ostree, aktualizr, etc.) |
| balena | Container image deltas (apps) plus balenaOS host updates | Containers first, host OS second | balenaCloud or openBalena |

**Key Points**

- Update frameworks are not interchangeable. OSTree is a storage and deployment model, RAUC and SWUpdate are on-device installers, Mender is an installer plus fleet server, and balena is a container-centric platform.
- Every robust framework combines four properties: **atomicity** (an update either fully applies or does not), **verifiability** (cryptographic signatures), **recoverability** (automatic rollback), and **persistence** (state and data survive).
- The framework choice constrains the build system, bootloader, partition layout, and fleet backend, so it is an architectural decision rather than a late-stage tooling choice.

---

### Core Concepts

#### Update Strategies

| Strategy | How it works | Pros | Cons |
| --- | --- | --- | --- |
| **A/B (dual-slot) rootfs** | Two root partitions; write the inactive one, switch the bootloader, reboot | Atomic, simple rollback, large coverage | 2x rootfs storage |
| **Single partition with recovery** | A small recovery OS rewrites the main rootfs | Less storage | Device is offline and fragile during update |
| **Atomic tree deployment (OSTree)** | Multiple deployments of a hardlinked tree share content | Efficient storage, fast switch | Requires OSTree-aware build and boot |
| **Container/app-only updates** | Replace containers while the host OS stays | Fast, small, frequent | Host OS and kernel update separately |
| **Hybrid** | Slow-moving OS via A/B plus fast-moving apps via containers or files | Best operational fit for robots | More moving parts |

#### A/B Update Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Running_A
    Running_A --> Downloading: update available
    Downloading --> Verifying: artifact received
    Verifying --> Writing_B: signature + compatibility OK
    Verifying --> Running_A: verification failed
    Writing_B --> Marked_B_Trial: bootloader set to try B
    Marked_B_Trial --> Rebooting
    Rebooting --> Running_B_Trial
    Running_B_Trial --> Committed: health checks pass, mark good
    Running_B_Trial --> Rollback: health check fails or boot count exceeded
    Rollback --> Running_A
    Committed --> [*]
```

#### Slot and Partition Layout

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 260" width="720" height="260" role="img">
<title>A/B Update Partition Layout (svg_diagram)</title>
<rect x="0" y="0" width="720" height="260" fill="#ffffff" />
<text x="360" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold">A/B Update Partition Layout (svg_diagram)</text>
<rect x="20" y="50" width="120" height="70" fill="#e8e8e8" stroke="#333" />
<text x="80" y="82" text-anchor="middle" font-family="sans-serif" font-size="13">Bootloader</text>
<text x="80" y="100" text-anchor="middle" font-family="sans-serif" font-size="11">(U-Boot/GRUB)</text>
<rect x="160" y="50" width="120" height="70" fill="#e8e8e8" stroke="#333" />
<text x="220" y="82" text-anchor="middle" font-family="sans-serif" font-size="13">Boot state</text>
<text x="220" y="100" text-anchor="middle" font-family="sans-serif" font-size="11">env / EFI vars</text>
<rect x="300" y="50" width="140" height="70" fill="#cfe8cf" stroke="#333" />
<text x="370" y="82" text-anchor="middle" font-family="sans-serif" font-size="13">Rootfs slot A</text>
<text x="370" y="100" text-anchor="middle" font-family="sans-serif" font-size="11">ACTIVE (good)</text>
<rect x="460" y="50" width="140" height="70" fill="#f6e3b4" stroke="#333" />
<text x="530" y="82" text-anchor="middle" font-family="sans-serif" font-size="13">Rootfs slot B</text>
<text x="530" y="100" text-anchor="middle" font-family="sans-serif" font-size="11">INACTIVE (target)</text>
<rect x="620" y="50" width="80" height="70" fill="#cfd8f0" stroke="#333" />
<text x="660" y="82" text-anchor="middle" font-family="sans-serif" font-size="13">Data</text>
<text x="660" y="100" text-anchor="middle" font-family="sans-serif" font-size="11">persistent</text>
<line x1="530" y1="150" x2="530" y2="124" stroke="#333" stroke-width="2" />
<text x="530" y="170" text-anchor="middle" font-family="sans-serif" font-size="12">1. Updater writes new image here</text>
<line x1="220" y1="150" x2="220" y2="124" stroke="#333" stroke-width="2" />
<text x="220" y="170" text-anchor="middle" font-family="sans-serif" font-size="12">2. Flag B as "try once"</text>
<text x="360" y="215" text-anchor="middle" font-family="sans-serif" font-size="12">3. Reboot, run health checks, then commit B or fall back to A</text>
<text x="660" y="140" text-anchor="middle" font-family="sans-serif" font-size="11">survives swaps</text>
</svg>

#### Foundational Mechanisms

**Signed artifacts.** Each framework verifies a signature (RSA, ECDSA, or Ed25519 depending on framework) against a trusted key or certificate stored on the device. Verification should happen before any write to the target slot.

**Boot counting and trial boots.** The bootloader decrements a counter before each boot of a newly installed slot. If the OS does not mark itself good before the counter reaches zero, the bootloader reverts to the previous slot. If each trial boot fails independently with probability $q$, then the chance a bad release survives $n$ attempts without rollback logic is irrelevant; instead the bound that matters is the time to fall back:

$$T_{rollback} \le n \cdot (T_{boot} + T_{health\_timeout})$$

**Delta updates.** Delta updates reduce transfer size. The saving ratio is:

$$r = 1 - \frac{S_{delta}}{S_{full}}$$

and the download time is $t_{dl} = \frac{S}{B_{eff}}$, where $B_{eff}$ is the effective bandwidth. On metered cellular links the cost scales linearly with $S$, so deltas directly cut operating cost.

**Staged rollout.** If a release has an unknown per-device failure probability $p$, a canary group of size $n$ detects at least one failure with probability:

$$P_{detect} = 1 - (1-p)^n$$

For $p = 0.02$ and $n = 100$, $P_{detect} \approx 0.867$, so a 1% to 5% canary is a statistical gate rather than a ritual.

**Persistence boundaries.** Calibration data, maps, logs, credentials, and learned parameters must live on a partition (or OSTree `/var`) that no update ever overwrites. Configuration under `/etc` needs an explicit merge or migration strategy.

---

### Mender

#### Architecture

Mender has three parts:

1. **Client** on the device (a C++ client in the 4.x line, Go in earlier releases). It polls the server, downloads artifacts, and drives the install state machine.
2. **Mender Server**, offered as a hosted service or open-source/enterprise self-hosted deployment. It handles device authentication (device identity plus public key accepted by an operator), artifact storage, deployments, inventory, and audit logs.
3. **Artifacts**: tar-based `.mender` files carrying metadata, optional scripts, signed manifests, and payload handled by an **Update Module**.

**Update Modules** are executables that implement a defined set of states (download, install, reboot, commit, rollback, and so on). The built-in `rootfs-image` module performs A/B rootfs updates. Other modules cover single files, directories, Docker Compose, packages (apt/rpm), and custom needs. This makes Mender usable for both OS and application updates.

**Integration paths.**

- **Yocto**: the `meta-mender` layer produces partitioned images, integrates with U-Boot or GRUB, and emits `.mender` artifacts.
- **Debian and other distributions**: a "convert existing image" flow (`mender-convert`) transforms a stock image into a Mender-ready layout.

#### Workflow

```mermaid
sequenceDiagram
    participant Dev as Build/CI
    participant Srv as Mender Server
    participant Cli as Mender Client
    participant BL as Bootloader
    Dev->>Srv: Upload signed artifact
    Srv->>Srv: Create deployment for device group
    Cli->>Srv: Poll for deployment
    Srv-->>Cli: Artifact URL + metadata
    Cli->>Cli: Verify signature + device-type compatibility
    Cli->>Cli: Write to inactive rootfs
    Cli->>BL: Mark inactive slot as trial
    Cli->>Cli: Reboot
    Cli->>Srv: Report success after commit
    Note over Cli,BL: On failure: bootloader reverts to previous slot
```

**Example**

Yocto configuration (names and variables follow `meta-mender`; verify against the release branch you use):

```bash
# conf/local.conf
INHERIT += "mender-full"
MENDER_ARTIFACT_NAME = "robot-os-1.4.0"
MENDER_FEATURES_ENABLE:append = " mender-uboot mender-image-sd"
MENDER_STORAGE_TOTAL_SIZE_MB = "8192"
MENDER_DATA_PART_SIZE_MB = "4096"
```

Create and sign an artifact manually from a root filesystem image:

```bash
mender-artifact write rootfs-image \
  -t raspberrypi4 \
  -n robot-os-1.4.0 \
  -f rootfs.ext4 \
  -o robot-os-1.4.0.mender

mender-artifact sign robot-os-1.4.0.mender -k private.key
```

Standalone install on a device (no server), which is useful for factory flashing or lab testing:

```bash
# Mender client 4.x
mender-update install ./robot-os-1.4.0.mender
reboot
mender-update commit

# Mender client 3.x equivalent
mender install ./robot-os-1.4.0.mender
reboot
mender commit
```

State scripts let you gate updates on robot state. This one defers the download while the robot is moving:

```bash
#!/bin/sh
# Download_Enter_01_check_idle
# Exit code 21 requests "retry later" in states that support it
# (behavior may vary by client version).
if [ "$(cat /run/robot/motion_state 2>/dev/null)" != "idle" ]; then
  exit 21
fi
exit 0
```

**Strengths:** end-to-end solution (client, server, UI, API), group-based deployments, update modules for non-OS payloads, mature Yocto integration.

**Limitations:** commercial licensing for some features (delta updates, advanced RBAC, and similar are Enterprise-tier [Unverified: tiering changes over time]); full rootfs slot cost; server operations if self-hosted.

---

### RAUC

#### Architecture

RAUC (Robust Auto-Update Controller) is an on-device update controller written in C. It focuses on one job: verify a bundle and install it into slots with bootloader integration. It exposes a D-Bus API and a CLI, with no mandatory server.

- **Slots**: any updatable target (rootfs, bootloader, firmware partition, kernel). Each slot has a device, a type (ext4, raw, UBI, vfat, and so on), and a `bootname` if it is bootable.
- **Slot classes and groups**: slots share a class (`rootfs`, `appfs`). A manifest image targets a class, and RAUC picks the inactive slot automatically.
- **Bundles**: signed archives. The `verity` format uses dm-verity to protect the bundle, which enables safe streaming and verification before use. A `crypt` format adds encryption. A legacy `plain` format exists and is deprecated.
- **Bootloader backends**: U-Boot, GRUB, barebox, EFI, and a custom backend that calls your own script.
- **Hooks and handlers**: pre/post-install handlers and slot hooks in shell for migrations and extra checks.
- **Adaptive/streaming updates**: newer releases support HTTP streaming install and hash-index-based "adaptive" updates that download only changed blocks [Unverified: exact version availability and feature maturity; check release notes for your RAUC version].

#### Server Integration

RAUC itself does not poll a server. Common patterns:

- **Eclipse hawkBit** with `rauc-hawkbit-updater` (a C client that polls hawkBit and invokes RAUC over D-Bus).
- **Custom service** that triggers `rauc install <url>` through D-Bus.
- **Commercial or in-house backends** (for example Pengutronix-style tooling or a cloud service wrapping RAUC).

**Example**

`/etc/rauc/system.conf`:

```ini
[system]
compatible=acme-robot-v2
bootloader=uboot
mountprefix=/run/rauc
data-directory=/data/rauc

[keyring]
path=/etc/rauc/ca.cert.pem

[slot.rootfs.0]
device=/dev/mmcblk0p2
type=ext4
bootname=A

[slot.rootfs.1]
device=/dev/mmcblk0p3
type=ext4
bootname=B
```

Bundle `manifest.raucm`:

```ini
[update]
compatible=acme-robot-v2
version=1.4.0

[bundle]
format=verity

[image.rootfs]
filename=rootfs.ext4
```

Build, install, and commit:

```bash
rauc bundle --cert=release.cert.pem --key=release.key.pem bundle-dir/ robot-1.4.0.raucb

# On the device
rauc info robot-1.4.0.raucb
rauc install robot-1.4.0.raucb
reboot
rauc status
rauc status mark-good        # run only after application health checks succeed
```

A typical pattern is to run `mark-good` from a systemd unit ordered after the robot's critical services, so the slot is committed only when the stack is healthy:

```ini
# /etc/systemd/system/robot-mark-good.service
[Unit]
Description=Commit RAUC slot after robot stack is healthy
After=robot-core.target
Requires=robot-core.target

[Service]
Type=oneshot
ExecStartPre=/usr/bin/robot-selftest --quick
ExecStart=/usr/bin/rauc status mark-good

[Install]
WantedBy=multi-user.target
```

**Strengths:** small, focused, well-audited design; strong bundle security model; excellent Yocto and Buildroot support; flexible custom backends.

**Limitations:** no built-in fleet management; you integrate or build the server side; application-level (container) updates are out of scope.

---

### SWUpdate

#### Architecture

SWUpdate is a flexible update agent for embedded Linux. Its defining trait is a **handler-based pipeline** that can write almost any kind of target.

- **`.swu` image**: a CPIO archive whose first entry is `sw-description` (libconfig syntax or JSON), followed by `sw-description.sig` and the payload files.
- **`sw-description`**: describes version, hardware compatibility, images, files, scripts, and boot environment changes, organized into selectable sections (for example `stable.copy1` and `stable.copy2`).
- **Handlers**: `raw`, `rawfile`, `archive`, `ubivol`, `diskpart`, `lua`, `shellscript`, `bootloader`, `delta` (librsync/zchunk-based), and others. Custom handlers can be added in C or Lua.
- **Signature and encryption**: CMS or RSA signature verification of `sw-description`, per-image SHA-256, and optional AES encryption of payloads.
- **Interfaces**: local file or stdin, built-in web server (Mongoose), and the **suricatta** daemon, a server-polling mode with backends for hawkBit and a generic HTTP interface, plus a Lua-based mode for custom servers.
- **Streaming install**: images are processed directly from the network stream without staging a full copy in RAM or flash, which suits low-storage devices.
- **Bootloader integration**: U-Boot environment, GRUB environment, and EFI Boot Guard (EBG), with an `ustate`-style trial flag convention.

**Example**

`sw-description` (libconfig). The `@file` hash placeholders are filled in by a build-time preprocessing step such as the one `meta-swupdate` provides:



```
software =
{
    version = "1.4.0";
    hardware-compatibility: [ "1.0", "1.1" ];

    stable = {
        copy1 = {
            images: (
                {
                    filename = "rootfs.ext4.gz";
                    device = "/dev/mmcblk0p2";
                    type = "raw";
                    compressed = "zlib";
                    sha256 = "@rootfs.ext4.gz";
                }
            );
            bootenv: (
                { name = "boot_part"; value = "2"; },
                { name = "upgrade_available"; value = "1"; }
            );
        };
        copy2 = {
            images: (
                {
                    filename = "rootfs.ext4.gz";
                    device = "/dev/mmcblk0p3";
                    type = "raw";
                    compressed = "zlib";
                    sha256 = "@rootfs.ext4.gz";
                }
            );
            bootenv: (
                { name = "boot_part"; value = "3"; },
                { name = "upgrade_available"; value = "1"; }
            );
        };
    };
}
```

Package, sign, and apply:

```bash
# Sign sw-description (CMS example)
openssl cms -sign -in sw-description -out sw-description.sig \
  -signer release.cert.pem -inkey release.key.pem \
  -outform DER -nosmimecap -binary

# Archive: sw-description MUST be first
for f in sw-description sw-description.sig rootfs.ext4.gz; do echo "$f"; done \
| cpio -ov -H crc > robot-1.4.0.swu

# On the device: install into the inactive copy
swupdate -v -i robot-1.4.0.swu -e stable,copy2 -k /etc/swupdate/public.pem
```

The section selector (`-e stable,copy2`) is normally chosen by a small wrapper script that inspects which slot is currently running. After reboot, the application (or an init script) clears `upgrade_available` once healthy, and the bootloader's `bootcount` logic reverts if it is never cleared.

**Strengths:** most flexible handler model; works on tiny devices and raw NAND/UBI; streaming install; strong signature and encryption options; hawkBit integration.

**Limitations:** more assembly required (you design slot selection, rollback conventions, and server flow); configuration syntax has a learning curve; fleet UI is external.

---

### OSTree

#### Architecture

OSTree ("libostree") is **"git for operating system binaries"**: a content-addressed object store for filesystem trees, with a deployment mechanism that boots a chosen tree.

- **Repository**: stores objects (files, dirmeta, dirtree, commits) keyed by checksum. Repos have modes (`archive` for serving, `bare` for on-device).
- **Commits and refs**: a ref such as `acme/robot/x86_64/stable` points to a commit, like a Git branch.
- **Deployments**: a checked-out tree under `/ostree/deploy/<osname>/deploy/<checksum>.<serial>`, built from **hardlinks** into the object store. Unchanged files cost no extra space, so several deployments coexist cheaply.
- **Filesystem model**: `/usr` is read-only and comes from the deployment; `/etc` gets a **three-way merge** (old default, new default, local changes) on each update; `/var` is shared and persistent across deployments.
- **Boot**: bootloader entries (BLS-style) are written for each deployment. The switch to a new deployment is an atomic rename of the boot configuration.
- **Delta updates**: *static deltas* precompute differences between commits to reduce round trips and bytes. Without them, OSTree already transfers only missing objects.
- **Signing**: GPG signatures or Ed25519 via `ostree sign`; remotes can enforce verification.

**Important positioning:** OSTree handles *what is on disk and how it boots*. It does not decide *when* to update or *who* gets what. Higher-level stacks add that:

- **rpm-ostree**: combines libostree with RPM package layering (Fedora CoreOS, Silverblue).
- **Aktualizr/libaktualizr + meta-updater**: Uptane-compliant client that pulls OSTree commits (used by Foundries.io and Toradex Torizon, among others).
- **Flatpak**: uses OSTree for application distribution.
- **Automotive Grade Linux and others**: use OSTree-based OS updates.

**Example**

Server side (publishing):

```bash
ostree --repo=repo init --mode=archive

ostree --repo=repo commit \
  --branch=acme/robot/x86_64/stable \
  --tree=dir=./rootfs-tree \
  --subject="robot-os 1.4.0" \
  --gpg-sign=ABCD1234

ostree --repo=repo summary -u --gpg-sign=ABCD1234
ostree --repo=repo static-delta generate acme/robot/x86_64/stable
# Serve ./repo as static files over HTTPS
```

Device side (consuming):

```bash
ostree remote add robot https://updates.example.com/repo --gpg-import=/etc/ostree/release.gpg
ostree pull robot acme/robot/x86_64/stable
ostree admin deploy --os=robot robot:acme/robot/x86_64/stable
ostree admin status
reboot

# If the new deployment is bad, make the previous deployment the default
ostree admin set-default 1
```

Because OSTree does not itself implement health-checked automatic rollback, the surrounding system (initramfs hooks, a boot-counting bootloader setup, or an aktualizr-style client) typically provides it.

**Strengths:** very efficient storage and bandwidth for incremental updates; atomic switch; multiple deployments; clean `/usr` immutability; large ecosystem.

**Limitations:** requires OSTree-aware image construction and boot flow; `/etc` merge semantics need attention; kernel and bootloader updates remain tricky and platform-specific; no fleet server by itself.

---

### balena

#### Architecture

balena is a container-based fleet platform for edge devices.

- **balenaOS**: a minimal Yocto-based Linux with **balenaEngine** (a Moby-derived container engine) and the **Supervisor**, an agent that manages containers, variables, and host OS updates.
- **balenaCloud / openBalena**: balenaCloud is the hosted platform (dashboard, device management, VPN access, logs). openBalena is the open-source self-hosted core with a reduced feature set.
- **Fleets and releases**: devices belong to a fleet. A `git push`-style flow or `balena deploy` builds a multi-container release (`docker-compose.yml`) and devices converge to the fleet's target release.
- **Delta updates**: the Supervisor can download layer-level binary deltas between the running image and the new one, which reduces transfer size substantially for incremental application changes.
- **Update strategies** (set per service with labels): `download-then-kill` (default), `kill-then-download`, `delete-then-download`, and `hand-over` (start the new container, hand over, then stop the old one).
- **Update locks**: an application can take a lock file so the Supervisor defers killing its services during critical operations.
- **Host OS updates**: balenaOS uses an A/B root layout (`resin-rootA`/`resin-rootB`) and supports remote host OS updates from the dashboard or CLI with rollback on failure.
- **Release pinning and device targeting**: pin devices to a specific release, or roll a release to a subset of devices.

**Example**

`docker-compose.yml` with update behavior controlled by labels:

```yaml
version: "2.1"
services:
  navigation:
    build: ./navigation
    network_mode: host
    restart: always
    labels:
      io.balena.features.supervisor-api: "1"
      io.balena.update.strategy: "download-then-kill"
    volumes:
      - "robot-data:/data"

  perception:
    build: ./perception
    privileged: true
    restart: always
    labels:
      io.balena.update.strategy: "hand-over"
      io.balena.update.handover-timeout: "60000"

volumes:
  robot-data: {}
```

CLI workflow:

```bash
balena login
balena push acme-robots              # build on balena builders and release
balena deploy acme-robots --build    # alternative: build locally and deploy
balena device pin <device-uuid> <release-commit>
balena os download raspberrypi4-64 --version 5.x.x -o balena.img
```

Protecting a critical operation with an update lock (Python; the lock path is the documented balena convention):

```python
import fcntl, os

LOCK_PATH = "/tmp/balena/updates.lock"

def with_update_lock(critical_fn):
    os.makedirs(os.path.dirname(LOCK_PATH), exist_ok=True)
    with open(LOCK_PATH, "w") as f:
        fcntl.lockf(f, fcntl.LOCK_EX | fcntl.LOCK_NB)  # raises if already locked
        try:
            critical_fn()          # e.g., finish a pick-and-place cycle
        finally:
            fcntl.lockf(f, fcntl.LOCK_UN)
```

**Strengths:** fastest iteration for application code; excellent developer experience; built-in fleet tooling, remote access, and delta downloads; multi-container architecture suits ROS 2 node separation.

**Limitations:** containers share the host kernel, so kernel, driver, and real-time constraints are tied to balenaOS releases; platform dependence (hosted pricing, supported boards); host OS customization is more constrained than a bespoke Yocto build.

---

### Comparative Analysis

| Dimension | Mender | RAUC | SWUpdate | OSTree | balena |
| --- | --- | --- | --- | --- | --- |
| Role | Installer + server | Installer | Installer + handlers | Deployment model | Platform |
| Update granularity | Image or module payload | Image per slot | Image, file, script, any handler | Per-file objects | Container layers; host OS image |
| Rollback | A/B with trial boot | A/B with bootloader state | Convention with bootloader env | Previous deployments (needs boot logic) | Container restart; host A/B |
| Delta updates | Enterprise feature [Unverified: tiering] | Adaptive/streaming (newer versions) | Delta handler (rdiff/zchunk) | Static deltas, object-level dedup | Layer deltas |
| Built-in server | Yes | No | No (suricatta client) | No | Yes (balenaCloud/openBalena) |
| Primary build integration | Yocto, mender-convert | Yocto, Buildroot, others | Yocto, Buildroot | Yocto (meta-updater), distro tooling | balenaOS images, Docker |
| Signing | Artifact signing | X.509 bundle signing | CMS/RSA signing | GPG / Ed25519 | Platform-managed |
| Storage overhead | 2x rootfs | 2x rootfs | Depends on layout | Shared via hardlinks | Container store plus A/B host |
| Best fit | Turnkey OS+app fleet | Minimal, auditable OS updates | Heterogeneous or constrained targets | Immutable-OS designs | Container-first robot software |

#### Selection Flow

```mermaid
flowchart TD
    A[Need to update deployed robots] --> B{Is robot software containerized and iterated often?}
    B -- Yes --> C{Need full control of OS and kernel?}
    C -- No --> D[balena]
    C -- Yes --> E[Hybrid: A/B OS update plus containers]
    B -- No --> F{Need turnkey fleet server and UI?}
    F -- Yes --> G[Mender]
    F -- No --> H{Immutable OS and tree-level dedup desired?}
    H -- Yes --> I[OSTree via aktualizr or rpm-ostree]
    H -- No --> J{Constrained flash, NAND, or custom targets?}
    J -- Yes --> K[SWUpdate]
    J -- No --> L[RAUC]
    E --> M[RAUC or Mender rootfs plus container runtime]
```

---

### Cross-Cutting Design Concerns

#### Bootloader and Health Commit Contract

All A/B designs rely on a contract between bootloader and OS:

1. The installer marks the target slot as *pending/trial* with a bounded try counter.
2. The bootloader decrements the counter on each boot attempt.
3. A userspace commit step marks the slot *good* only after health checks pass.
4. If the counter hits zero, the bootloader selects the previous slot.

A hardware watchdog should remain enabled during trial boots so that hangs (not just crashes) trigger a reset and consume an attempt. Health checks must verify the robot's actual function (sensor drivers, middleware, actuator controller reachable), not just that `systemd` reached `multi-user.target`.

#### Security Chain

- **Secure boot** verifies the bootloader and kernel; **dm-verity** or signed bundles protect the rootfs; **update signatures** protect the transport.
- Store only public verification keys on the device. Keep signing keys in an HSM or CI secret store, and use separate keys for release and development.
- **Anti-rollback**: enforce monotonic version counters (fuses, RPMB, or signed metadata) so attackers cannot reinstall old vulnerable releases. Balance this against the need to roll back a bad release; a common compromise is a security-version counter distinct from the product version.
- **Uptane** adds role separation and compromise-resilient metadata for automotive-grade threat models, and is implemented by aktualizr.

#### State, Data, and Configuration Migration

- Put mutable data on a dedicated partition or `/var`.
- Version your on-disk schemas and ship forward migrations in post-install hooks. Because a rollback returns older code to newer data, make migrations either reversible or backward-compatible for at least one release (expand/contract pattern).
- Treat calibration data and maps as first-class assets with their own backup and restore path.

#### Rollout Safety

- Use device groups, canaries (see the detection probability $P_{detect} = 1-(1-p)^n$), and automatic pause on failure-rate thresholds.
- Define a compatibility matrix (hardware revision, bootloader version, kernel ABI) and encode it in artifact or bundle metadata (`device-type`, `compatible`, `hardware-compatibility`).
- Retain a recovery path (serial console, recovery partition, or on-site USB reflash) for devices that fail even A/B protection, such as a corrupted bootloader.

---

### Robotics and Automation Considerations

**Safety interlocks.** Never apply an update while the robot is moving, carrying a payload, or in a safety-rated state. Gate downloads or installs on an "idle and docked" signal using Mender state scripts, RAUC hooks, SWUpdate scripts, or balena update locks. Reboots must be scheduled, not opportunistic.

**Functional-safety boundaries.** Safety controllers (certified PLCs, safety MCUs) usually have their own update procedures and certification constraints. Keep them in a separate update domain from the Linux compute stack, and enforce version compatibility between the two at runtime.

**GPU and accelerator stacks.** NVIDIA Jetson, vendor NPUs, and custom kernel modules couple kernel, driver, and user-space libraries tightly. Prefer whole-image updates (A/B) for these, since container-only updates cannot change the kernel or drivers. Verify vendor BSP support for your chosen framework and bootloader.

**ROS 2 application layer.** A common split is a stable A/B base image (kernel, drivers, middleware) with ROS 2 nodes shipped as containers or overlay packages, so that frequent application releases do not require reboots.

**Connectivity.** Cellular and warehouse Wi-Fi are intermittent. Use resumable downloads, delta or streaming updates, bandwidth scheduling, and off-peak windows. Estimate fleet transfer cost as $N \cdot S_{update} \cdot c_{byte}$ and compare full versus delta cases using the saving ratio $r$.

**Heterogeneous fleets.** Mixed hardware revisions and sensor configurations require per-class artifacts and strict compatibility metadata so that a release never reaches an unsupported unit.

**Post-update validation.** After reboot, run a quick self-test (sensor presence, actuator homing, time sync, localization sanity) before committing. Report results to the fleet backend so rollout automation can act on real signals.

**Offline and factory flows.** Support USB or local-network update paths (`mender-update install`, `rauc install`, `swupdate -i`) for sites without connectivity, and factory provisioning that installs a known-good slot A with unique device identity and keys.

---

### Common Pitfalls

- Committing the slot too early (for example, at boot rather than after application health), which defeats rollback.
- Forgetting a watchdog, so a hung trial boot never falls back.
- Letting an update overwrite calibration or map data, or running migrations that old code cannot read after rollback.
- Shipping updates signed with development keys, or embedding private keys in images.
- Underestimating storage: A/B doubles rootfs size, and logs or caches can fill the data partition and block updates.
- Testing only the happy path. Inject power loss during write, corrupted downloads, and failed health checks in CI or hardware-in-the-loop rigs.
- Assuming container updates cover kernel or driver changes.
- Mixing two update agents on the same slots without clear ownership of the bootloader state.

Behavior of specific options, flags, and feature availability varies by framework version, distribution, and bootloader integration, so verify against the documentation for the exact releases in your build.

**Key Points**

- Pick the framework from constraints: OS control, container workflow, fleet-server needs, storage budget, and bootloader or BSP support.
- A/B slots plus a health-gated commit and a watchdog are the minimum viable safe-update pattern.
- Treat signing, compatibility metadata, data persistence, and staged rollout as part of the update system, not add-ons.
- For robots, update gating on physical state and post-update functional validation are as important as the transport mechanism.

**Conclusion**

Mender provides a turnkey installer-plus-server, RAUC provides a minimal and rigorous slot installer, SWUpdate provides the most flexible handler pipeline, OSTree provides an efficient atomic tree model that other tools build upon, and balena provides a container-first fleet platform. Most production robotic fleets end up combining an A/B-protected base OS with a faster application delivery channel, wrapped in staged rollouts and health-gated commits.

**Related Topics**

- Eclipse hawkBit server setup and device integration
- Uptane and aktualizr for compromise-resilient updates
- Secure boot, dm-verity, and measured boot chains
- U-Boot and GRUB boot counting and environment management
- Yocto layers for update frameworks (meta-mender, meta-rauc, meta-swupdate, meta-updater)
- Delta update algorithms (bsdiff, rsync/librsync, zchunk, casync)
- Fleet rollout strategies: canaries, rings, and automatic rollback criteria
- Container runtimes on embedded Linux (balenaEngine, Docker, containerd, Podman)
- Fault-injection testing for update robustness
- Device identity, provisioning, and key management at scale