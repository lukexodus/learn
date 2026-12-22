## Read Only Root Filesystems and Overlay Filesystems


### Overview

Robots and automation controllers are frequently deployed in environments where power can be cut without warning, storage media (SD cards, eMMC) has limited write endurance, and field devices must return to a known-good state after a fault. Two complementary Linux techniques address these constraints:

- **Read-only root filesystem (RO rootfs):** the root partition (`/`) is mounted with the `ro` option so the kernel never writes to it during normal operation.
- **Overlay filesystem (OverlayFS):** a union filesystem that stacks a writable *upper* layer over a read-only *lower* layer, presenting a single merged view. Writes land in the upper layer (often a `tmpfs` or a separate partition), leaving the lower layer untouched.

Combined, they yield a system that behaves as though it is writable (so applications such as ROS 2 nodes, logging daemons, and package caches keep working) while the underlying root image stays immutable and corruption-resistant.

**Key Points**

- A RO rootfs prevents filesystem corruption from unclean shutdowns because no metadata journal or block writes are in flight on that partition.
- OverlayFS provides copy-up semantics: a file from the lower layer is copied to the upper layer on first modification.
- Persistent data (calibration, maps, configuration, logs) needs an explicit writable location, typically a dedicated data partition.
- Immutable roots enable atomic A/B updates, reproducible fleet images, and simple factory-reset semantics.

---

### Motivation in Robotics and Automation

| Concern | How RO root / overlay helps |
| --- | --- |
| Sudden power loss (battery brownout, e-stop cutting power) | No writes to rootfs, so no journal replay or corruption on the OS partition |
| SD/eMMC wear | Frequent log/temp writes redirected to `tmpfs` or a wear-managed data partition |
| Fleet consistency | Every unit boots the identical, checksummed image |
| Security hardening | Malware or misconfiguration cannot persistently modify system binaries |
| Recoverability | Reboot discards the tmpfs upper layer, restoring the known-good state |
| Safety certification | A stable, verifiable software image simplifies audit and traceability |

---

### Core Concepts

#### Mount Options and the Kernel View

A filesystem is mounted read-only with the `ro` flag. The kernel then rejects write operations with `EROFS` (Read-only file system).

```bash
# Inspect current mount options for /
findmnt -no OPTIONS /

# Remount root read-only (requires no open files for write)
sudo mount -o remount,ro /

# Remount root read-write (for maintenance)
sudo mount -o remount,rw /
```

A remount to `ro` fails with `mount: / is busy` if any process holds a file open for writing. Use `lsof +f -- / | grep -E 'REG.*[0-9]+w'` (or `fuser -vm /`) to identify offenders.

#### Filesystem Types Suitable for Read-Only Roots

| Filesystem | Nature | Typical use |
| --- | --- | --- |
| SquashFS | Compressed, inherently read-only | Live images, embedded rootfs, Snap packages |
| EROFS | Enhanced Read-Only FS, low-overhead compression, fast random reads | Android, modern embedded images |
| ext4 mounted `ro` | Writable FS mounted read-only | Simple embedded setups |
| dm-verity over ext4/EROFS | Block-level integrity verification | Verified boot, secure robots |
| Btrfs/ZFS snapshots | Read-only snapshots of subvolumes | Rollback-capable systems |

#### OverlayFS Layers

OverlayFS (mainline since Linux 3.18) merges directories:

- **lowerdir:** one or more read-only layers (colon-separated; leftmost has highest priority among lowers).
- **upperdir:** the writable layer receiving all modifications.
- **workdir:** a scratch directory on the *same filesystem* as `upperdir`, required by the kernel for atomic operations.
- **merged:** the mount point exposing the union view.



```
(svg_diagram) placeholder replaced below
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 330" width="640" height="330" font-family="monospace" font-size="13">
<title>OverlayFS Layer Model (svg_diagram)</title>
<text x="320" y="22" text-anchor="middle" font-weight="bold">OverlayFS Layer Model (svg_diagram)</text>
<rect x="200" y="40" width="240" height="50" fill="#dff0d8" stroke="#3c763d" />
<text x="320" y="70" text-anchor="middle">merged (unified view, mount point)</text>
<line x1="260" y1="90" x2="260" y2="130" stroke="#333" marker-end="url(#a)" />
<line x1="380" y1="90" x2="380" y2="130" stroke="#333" marker-end="url(#a)" />
<rect x="60" y="130" width="240" height="60" fill="#fcf8e3" stroke="#8a6d3b" />
<text x="180" y="155" text-anchor="middle">upperdir (read-write)</text>
<text x="180" y="175" text-anchor="middle">tmpfs or data partition</text>
<rect x="340" y="130" width="240" height="60" fill="#f2dede" stroke="#a94442" />
<text x="460" y="155" text-anchor="middle">lowerdir (read-only)</text>
<text x="460" y="175" text-anchor="middle">squashfs / ro ext4 rootfs</text>
<rect x="60" y="215" width="240" height="40" fill="#eee" stroke="#666" />
<text x="180" y="240" text-anchor="middle">workdir (same FS as upper)</text>
<text x="320" y="290" text-anchor="middle">Reads: upper first, then lower. Writes: always to upper (copy-up).</text>
<text x="320" y="310" text-anchor="middle">Deletes: whiteout entries in upper mask lower files.</text>
</svg>

#### Key Overlay Semantics

- **Lookup:** for a path, OverlayFS checks `upperdir` first, then each `lowerdir`. Directories are merged; for files, the topmost instance wins.
- **Copy-up:** modifying a lower-layer file first copies it (data and metadata) into `upperdir`. Large files incur a one-time copy cost.
- **Whiteouts:** deleting a lower file creates a character device with device number 0/0 in `upperdir`, masking the lower entry.
- **Opaque directories:** a directory replaced in the upper layer can be marked opaque (via the `trusted.overlay.opaque` xattr) so lower contents are hidden.
- **Metadata-only copy-up:** with `metacopy=on` (kernel 4.19+), metadata changes (chmod/chown) avoid copying file data. [Inference] Behavior and safety implications vary by kernel version and use of untrusted layers; verify against your kernel documentation.
- **Rename of directories** across layers may return `EXDEV` unless `redirect_dir=on` is enabled.

---

### Practical Examples

#### Example 1: Manual OverlayFS Mount

```bash
sudo mkdir -p /mnt/lower /mnt/upper /mnt/work /mnt/merged

# Prepare a lower layer
echo "factory-config" | sudo tee /mnt/lower/config.txt
echo "static-binary"  | sudo tee /mnt/lower/tool.sh

# Mount the overlay
sudo mount -t overlay overlay \
  -o lowerdir=/mnt/lower,upperdir=/mnt/upper,workdir=/mnt/work \
  /mnt/merged

# Modify a file through the merged view
echo "field-tuned-config" | sudo tee /mnt/merged/config.txt

# Delete a file through the merged view
sudo rm /mnt/merged/tool.sh
```

**Output**

```bash
$ cat /mnt/lower/config.txt
factory-config              # lower layer untouched

$ cat /mnt/upper/config.txt
field-tuned-config          # copy-up result

$ ls -l /mnt/upper/tool.sh
c--------- 1 root root 0, 0 ... tool.sh   # whiteout (char device 0/0)

$ ls /mnt/merged
config.txt                  # tool.sh masked
```

#### Example 2: Read-Only Root with tmpfs Overlay (Manual Initramfs-Style Script)

The following illustrates the core logic used by many read-only root setups (Raspberry Pi `overlayroot`, Debian `overlayroot`, custom initramfs hooks). Run inside an initramfs before `switch_root`.

```sh
#!/bin/sh
# /init fragment: build overlay root  [illustrative, adapt to your initramfs]
set -eu

mkdir -p /ro /rw /newroot

# 1. Mount the real root read-only
mount -t ext4 -o ro /dev/mmcblk0p2 /ro

# 2. Mount a tmpfs for volatile writes (size-limited to protect RAM)
mount -t tmpfs -o size=128M,mode=0755 tmpfs /rw
mkdir -p /rw/upper /rw/work

# 3. Assemble the overlay
mount -t overlay overlay \
  -o lowerdir=/ro,upperdir=/rw/upper,workdir=/rw/work \
  /newroot

# 4. Keep access to the underlying layers after the pivot
mkdir -p /newroot/ro /newroot/rw
mount --move /ro /newroot/ro
mount --move /rw /newroot/rw

# 5. Hand control to the real init
exec switch_root /newroot /sbin/init
```

**Conclusion of the example:** the OS sees a normal writable `/`, yet the SD card partition `/dev/mmcblk0p2` is never written. A reboot discards `/rw` and returns to the factory state.

#### Example 3: Debian/Ubuntu `overlayroot` Package

```bash
sudo apt install overlayroot
sudoedit /etc/overlayroot.conf
```

```ini
# tmpfs upper layer, discarded on reboot
overlayroot="tmpfs:swap=1,recurse=0"

# Alternative: upper layer on a dedicated persistent partition
# overlayroot="device:dev=/dev/mmcblk0p3,recurse=0"
```

```bash
sudo reboot

# After boot, verify
mount | grep overlay
overlayroot-chroot            # enter the real (lower) root writable for maintenance
```

`overlayroot-chroot` temporarily provides read-write access to the underlying root for updates. [Unverified] Exact option names (`swap`, `recurse`, `device:dev=`) can differ between distribution releases; consult `man overlayroot.conf` on the target system.

#### Example 4: Raspberry Pi OS Overlay File System

Raspberry Pi OS provides overlay support through `raspi-config`:

```bash
sudo raspi-config
# Performance Options -> Overlay File System -> Enable
# Optionally set the boot partition to read-only
sudo reboot
```

This installs an initramfs hook that mounts the root read-only with a tmpfs overlay. [Unverified] Menu labels and underlying mechanism may change between Raspberry Pi OS releases.

#### Example 5: `/etc/fstab` for a Read-Only Root with Persistent Data Partition

```fstab
# <device>            <mount>    <type>  <options>                         <dump> <pass>
/dev/mmcblk0p2        /          ext4    ro,noatime,errors=remount-ro      0      1
/dev/mmcblk0p1        /boot      vfat    ro,noatime                        0      2
/dev/mmcblk0p3        /data      ext4    rw,noatime,nodev,nosuid,commit=30 0      2
tmpfs                 /tmp       tmpfs   mode=1777,nosuid,nodev,size=64M   0      0
tmpfs                 /var/log   tmpfs   mode=0755,nosuid,nodev,size=32M   0      0
tmpfs                 /var/tmp   tmpfs   mode=1777,nosuid,nodev,size=32M   0      0
```

Design intent:

- `/` is read-only.
- `/data` holds persistent robot state (maps, calibration, mission logs).
- Volatile directories live in RAM.

---

### Making Applications Work on a Read-Only Root

Many services assume a writable filesystem. Common fixes:

| Location | Typical writer | Remedy |
| --- | --- | --- |
| `/var/log` | journald, rsyslog, ROS logs | `tmpfs`, or journald `Storage=volatile`, or forward logs off-device |
| `/var/lib/*` | systemd timers, dhcp, NetworkManager | Bind-mount from `/data` or `tmpfs` |
| `/etc/machine-id`, `/etc/resolv.conf` | systemd, resolvers | Symlink to `/run` or `/data`, or use `systemd-machine-id-setup --commit` at build time |
| `/tmp`, `/run` | Everything | `tmpfs` (standard) |
| `~/.ros/log` | ROS 2 | Set `ROS_LOG_DIR=/tmp/ros_logs` |
| `~/.cache`, `~/.config` | Various tools | Relocate via `XDG_CACHE_HOME`, `XDG_CONFIG_HOME` |
| `/var/cache/apt` | apt | Not needed at runtime; updates happen offline |

**Example: journald volatile storage**

```ini
# /etc/systemd/journald.conf
[Journal]
Storage=volatile
RuntimeMaxUse=16M
ForwardToSyslog=no
```

**Example: bind mounting persistent state**

```fstab
/data/var-lib-app     /var/lib/app     none    bind    0 0
/data/ros_params      /opt/robot/params none   bind    0 0
```

**Example: ROS 2 systemd service on a read-only root**

```ini
# /etc/systemd/system/robot-nav.service
[Unit]
Description=Robot Navigation Stack
After=network-online.target data.mount
Requires=data.mount

[Service]
User=robot
Environment=ROS_LOG_DIR=/tmp/ros_logs
Environment=ROS_HOME=/data/ros
Environment=XDG_CACHE_HOME=/tmp/cache
ExecStartPre=/usr/bin/mkdir -p /tmp/ros_logs /tmp/cache
ExecStart=/opt/ros/humble/bin/ros2 launch robot_nav bringup.launch.py
Restart=on-failure

# Additional sandboxing that composes well with an immutable root
ProtectSystem=strict
ReadWritePaths=/data/ros /tmp
PrivateTmp=false
NoNewPrivileges=yes

[Install]
WantedBy=multi-user.target
```

`ProtectSystem=strict` makes the entire filesystem hierarchy read-only for the service except for `ReadWritePaths=`, giving per-service enforcement even if the global root is writable.

---

### Architecture: Layered Robot Filesystem

```mermaid
flowchart TD
    A[Bootloader] --> B[Kernel + initramfs]
    B --> C{Mount lower: RO rootfs<br/>squashfs / ext4 ro / EROFS}
    B --> D{Mount upper backing}
    D -->|Ephemeral| E[tmpfs upper]
    D -->|Persistent| F[Data partition upper]
    C --> G[OverlayFS merged /]
    E --> G
    F --> G
    G --> H[switch_root to merged]
    H --> I[systemd]
    I --> J[Robot services / ROS 2 nodes]
    J --> K[Writes to /]
    K -->|copy-up| E
    J --> L[Persistent state /data]
```

---

### Overlay Upper Layer Strategies

| Strategy | Upper backing | Survives reboot | Wear | Best for |
| --- | --- | --- | --- | --- |
| Ephemeral | `tmpfs` | No | None | Stateless appliances, kiosks, test rigs |
| Persistent overlay | Dedicated ext4/f2fs partition | Yes | Moderate | Field-configurable robots |
| Hybrid | `tmpfs` overlay + bind mounts from `/data` for specific paths | Selective | Low | Most production robots |
| Per-service overlay | Service-scoped mount namespace | Configurable | Low | Containers, sandboxed services |

The **hybrid** approach is generally preferred: the rootfs stays immutable, general noise is discarded on reboot, and only explicitly named state persists.

---

### Integrity: dm-verity and Verified Boot

A read-only root becomes tamper-evident when combined with **dm-verity**, a device-mapper target that verifies each block against a Merkle hash tree.

$$H_{\text{parent}} = \text{hash}(H_{\text{child}_1} \,\|\, H_{\text{child}_2} \,\|\, \dots)$$

The single **root hash** authenticates the entire partition. If it is supplied through a signed kernel command line or a signed initramfs, tampering with any block causes reads to fail (or triggers a configured action such as restart or panic).

```bash
# Build the hash tree for a rootfs image
veritysetup format rootfs.img rootfs.hash
# Output includes: Root hash: <hex string>

# Activate at boot (from initramfs)
veritysetup open /dev/mmcblk0p2 vroot /dev/mmcblk0p4 <ROOT_HASH>
mount -o ro /dev/mapper/vroot /newroot_lower
```

[Inference] dm-verity provides integrity assurance only for the data it covers; the trust chain remains dependent on securing the root hash and bootloader (e.g., UEFI Secure Boot or a vendor secure-boot ROM). Overlay upper layers are *not* covered by dm-verity.

---

### Build-System Integration (Yocto and Buildroot)

#### Yocto Project

```bitbake
# conf/local.conf or image recipe
IMAGE_FEATURES += "read-only-rootfs"

# Optional: overlay support via a custom initramfs or meta-overlayfs style layer
IMAGE_INSTALL:append = " volatile-binds"
```

- `read-only-rootfs` makes the image mount `/` read-only and configures `/etc/fstab` accordingly.
- The `volatile-binds` recipe (in OpenEmbedded-Core) maps writable locations such as `/var/lib` to `/var/volatile`. [Unverified] Precise defaults vary by Yocto release; review `meta/recipes-core/volatile-binds` for your branch.
- Use `IMAGE_FSTYPES = "squashfs-xz ext4"` for compressed read-only images and `wic` for partitioned disk images.

#### Buildroot



```
BR2_TARGET_GENERIC_REMOUNT_ROOTFS_RW=n   # keep root read-only
BR2_TARGET_ROOTFS_SQUASHFS=y
BR2_TARGET_ROOTFS_SQUASHFS4_XZ=y
BR2_ROOTFS_OVERLAY="board/robot/overlay"  # NOTE: this is a build-time file overlay, not OverlayFS
```

Note the terminology collision: Buildroot's `BR2_ROOTFS_OVERLAY` copies files into the image at build time and is unrelated to the runtime OverlayFS kernel feature.

---

### A/B Updates on an Immutable Root

Immutable roots pair naturally with atomic dual-slot updates:

```mermaid
sequenceDiagram
    participant U as Update Agent
    participant A as Slot A (active, RO)
    participant B as Slot B (inactive)
    participant BL as Bootloader
    U->>B: Write new rootfs image (offline slot)
    U->>U: Verify checksum/signature
    U->>BL: Mark slot B "try once"
    BL->>B: Reboot into slot B
    alt Health check passes
        B->>BL: Confirm slot B as good
    else Boot fails or watchdog fires
        BL->>A: Automatic rollback to slot A
    end
```

Tools implementing this pattern include RAUC, SWUpdate, Mender, and OSTree-based systems. [Inference] Exact rollback semantics depend on bootloader integration (U-Boot, GRUB, systemd-boot) and configuration.

---

### Containers and Overlay Storage

Docker and containerd's `overlay2` storage driver uses OverlayFS: image layers are stacked as `lowerdir` entries and the container's writable layer is the `upperdir`.

```bash
docker info | grep -i "storage driver"
# Storage Driver: overlay2

# Run a container with a read-only root and explicit writable tmpfs
docker run --rm \
  --read-only \
  --tmpfs /tmp:rw,size=64m \
  -v robot_data:/data \
  ros:humble ros2 topic list
```

```yaml
# Kubernetes / K3s edge robot pod
apiVersion: v1
kind: Pod
metadata:
  name: nav-stack
spec:
  containers:
  - name: nav
    image: registry.local/robot/nav:1.4.2
    securityContext:
      readOnlyRootFilesystem: true
      allowPrivilegeEscalation: false
    volumeMounts:
    - name: scratch
      mountPath: /tmp
    - name: state
      mountPath: /data
  volumes:
  - name: scratch
    emptyDir:
      medium: Memory
      sizeLimit: 64Mi
  - name: state
    hostPath:
      path: /data/nav
      type: DirectoryOrCreate
```

---

### Maintenance Workflows

#### Temporary Writable Access

```bash
# Option A: remount (plain read-only root, no overlay)
sudo mount -o remount,rw /
# ... make changes ...
sync
sudo mount -o remount,ro /

# Option B: overlayroot-based systems
sudo overlayroot-chroot
apt update && apt install some-package
exit

# Option C: kernel command line toggle (set in bootloader, then reboot)
# Add "rw" to the kernel cmdline to boot writable, or disable the overlay setting
```

#### Guarding Against Accidental Persistence

```bash
# Detect whether root is currently read-only
if findmnt -no OPTIONS / | tr ',' '\n' | grep -qx ro; then
  echo "Root is read-only"
fi

# Detect an overlay root
findmnt -no FSTYPE /       # prints "overlay" when overlay root is active
```

#### Monitoring tmpfs Upper Layer Usage

Because the upper layer in RAM is bounded, a runaway logger can exhaust memory or return `ENOSPC`.

```bash
df -h /rw                         # if the upper tmpfs is exposed at /rw
du -sh /rw/upper/* 2>/dev/null | sort -h | tail
```

Set explicit `size=` on the tmpfs and alert on high usage from a health-monitoring service.

---

### Design Considerations and Pitfalls

| Pitfall | Explanation | Mitigation |
| --- | --- | --- |
| Upper layer fills up | tmpfs limited by size or RAM; writes fail with `ENOSPC` | Cap size, rotate/limit logs, monitor usage |
| Copy-up of large files | First write to a big lower file copies it entirely | Keep large mutable files (bags, models) on `/data`, not in the lower layer |
| `workdir` on a different filesystem | Overlay mount fails | Place `upperdir` and `workdir` on the same filesystem |
| Lower layer modified while mounted | Undefined behavior per kernel docs | Treat lower layers as immutable while the overlay is mounted |
| Data loss surprise on reboot | tmpfs upper discarded | Explicitly persist state to `/data`, document what is ephemeral |
| Unclean shutdown on `/data` | Writable partition can still corrupt | Use journaling FS (ext4, f2fs), `sync` at checkpoints, consider `commit=` tuning, keep the partition small and separate |
| Services failing at boot | Write attempts to `/var/lib`, `/etc` return `EROFS` | Audit with `strace -f -e trace=openat,mkdir,rename` and add bind mounts or tmpfs |
| Security assumption | RO root does not prevent runtime memory-resident attacks or writes to `/data` | Combine with `noexec`, `nosuid`, `nodev` on writable mounts, dm-verity, and least privilege |
| Hardware flash wear on `/data` | Continuous logging still wears media | Use industrial-grade flash, log rotation, or ship logs remotely |
| Time-dependent state | No RTC and read-only root prevent `fake-hwclock` saves | Persist timestamp to `/data`, or use an RTC / NTP / GNSS time |

#### Auditing Write Attempts

```bash
# Find what tries to write on a read-only root during boot
sudo journalctl -b | grep -i "read-only file system"
sudo strace -f -e trace=openat,creat,mkdir,rename,unlink -o /tmp/trace.log <command>
grep -E 'EROFS' /tmp/trace.log
```

---

### Comparison of Approaches

| Approach | Complexity | Flexibility | Recovery | Typical robotics use |
| --- | --- | --- | --- | --- |
| Plain `ro` ext4 root + bind mounts | Low | Medium | Reboot | Microcontroller-class Linux, simple sensors |
| SquashFS/EROFS root + tmpfs overlay | Medium | High | Reboot resets state | AMRs, drones, vision appliances |
| Overlay with persistent upper partition | Medium | High | Factory-reset by wiping upper | Field-configurable robots |
| dm-verity + overlay + A/B slots | High | High | Automatic rollback | Commercial fleets, safety-sensitive devices |
| Container `--read-only` + volumes | Medium | High | Redeploy container | Edge orchestration, ROS 2 microservices |

---

### Testing Strategy

1. **Boot test:** confirm the device boots with the root read-only and no `EROFS` errors in the journal.
2. **Power-cut test:** repeatedly cut power during heavy application activity (for example 500+ cycles) and verify `fsck` on `/data` reports no structural damage and the OS partition checksum is unchanged.
3. **Checksum test:** compare `sha256sum /dev/mmcblk0p2` before and after a long soak to confirm the rootfs partition was never written.
4. **Capacity test:** fill `/tmp` and `/var/log` to their limits and confirm the robot degrades safely (for example logging stops but control loops continue).
5. **Factory-reset test:** wipe the upper layer or `/data` and confirm the robot returns to default behavior.
6. **Update test:** apply an A/B update, force a failed health check, and verify rollback.

```bash
# Simple checksum-based immutability assertion
BEFORE=$(sudo sha256sum /dev/mmcblk0p2 | cut -d' ' -f1)
# ... run soak test / power cycles ...
AFTER=$(sudo sha256sum /dev/mmcblk0p2 | cut -d' ' -f1)
[ "$BEFORE" = "$AFTER" ] && echo "rootfs unchanged" || echo "rootfs MODIFIED"
```

---

### Kernel and Configuration Requirements



```
CONFIG_OVERLAY_FS=y
CONFIG_SQUASHFS=y
CONFIG_SQUASHFS_XZ=y          # or ZSTD/LZ4 as chosen
CONFIG_EROFS_FS=y             # optional
CONFIG_TMPFS=y
CONFIG_BLK_DEV_DM=y
CONFIG_DM_VERITY=y            # optional, for integrity
```

Verify on a running system:

```bash
grep overlay /proc/filesystems
zcat /proc/config.gz | grep -E 'OVERLAY_FS|SQUASHFS|DM_VERITY'
```

Availability of specific options (`metacopy`, `redirect_dir`, `index`, `volatile`) depends on kernel version. [Unverified] The `volatile` mount option (kernel 5.10+) skips sync on the upper layer and is unsafe for data requiring durability; consult kernel documentation before use.

---

### Summary

**Conclusion**

Read-only root filesystems establish an immutable, corruption-resistant OS baseline, and OverlayFS restores the *appearance* of writability by redirecting changes to a separate layer. For robotics, the recommended pattern is:

1. Immutable, compressed, optionally dm-verity-protected root image (SquashFS or EROFS).
2. `tmpfs` overlay or targeted tmpfs mounts for volatile runtime state.
3. A small, separate, journaled data partition for persistent calibration, maps, and configuration.
4. A/B slot updates with automatic rollback.
5. Systemd service hardening (`ProtectSystem=strict`) and explicit `ReadWritePaths=`.
6. Power-cut and checksum testing as part of CI/hardware-in-the-loop validation.

**Related Topics**

- dm-verity, fs-verity, and Verified Boot chains
- Yocto `read-only-rootfs` and `wic` partition layouts
- RAUC, SWUpdate, Mender, and OSTree for A/B and delta updates
- systemd sandboxing directives (`ProtectSystem`, `ProtectHome`, `StateDirectory`)
- Flash wear leveling, F2FS, and UBIFS for raw NAND
- Container runtimes on edge robots (overlay2, containerd snapshotters)
- Hardware watchdogs and boot-count-based rollback
- Logging strategies: volatile journald, remote syslog, and log forwarding for fleets
- Btrfs/ZFS snapshot-based rollback
- ROS 2 lifecycle nodes and parameter persistence on immutable systems