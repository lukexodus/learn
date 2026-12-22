## Filesystems and Storage Management


### Overview

A **filesystem** is the kernel-managed structure that organizes data on a storage device into files, directories, and metadata, and exposes it through a uniform API (`open`, `read`, `write`, `close`, `stat`). **Storage management** covers the layers beneath and around it: block devices, partitions, volume managers, RAID, mount policies, quotas, caching, and health monitoring.

For robotics and automation systems, storage is a frequent source of field failures. Robots log high-rate sensor data (camera frames, LiDAR, IMU, bag files), lose power without warning, run on flash media with finite write endurance, and often need fleet-wide reproducible images. Sound filesystem choices and storage policies determine data integrity, boot reliability, logging throughput, and real-time jitter.

**Key Points**

- Linux exposes all storage through the Virtual File System (VFS) layer, so applications use one API regardless of the underlying filesystem.
- Journaling, copy-on-write, and log-structured designs each trade off crash consistency, performance, and write amplification differently.
- Flash media (eMMC, SD, NVMe) requires wear-aware design: limit writes, use appropriate filesystems, and monitor health.
- Unexpected power loss is the norm for mobile robots; read-only root filesystems with overlays and explicit `fsync` policies are standard mitigations.
- High-rate logging can cause writeback bursts that disturb real-time tasks. Behavior varies by kernel version, storage device, and configuration.

---

### The Linux Storage Stack

Data written by an application passes through multiple layers before reaching the medium.

```mermaid
flowchart TB
    APP["Application: write(), read(), mmap()"] --> VFS["VFS: inodes, dentries, file objects"]
    VFS --> PC["Page cache"]
    PC --> FS["Filesystem: ext4, XFS, Btrfs, F2FS, ..."]
    FS --> BL["Block layer: request queues, I/O scheduler (blk-mq)"]
    BL --> DM["Device mapper / MD RAID / LVM (optional)"]
    DM --> DRV["Device driver: NVMe, SCSI/SATA, MMC/SD, UFS"]
    DRV --> HW["Physical media: SSD, eMMC, SD card, HDD"]
```

| Layer | Responsibility |
| --- | --- |
| **VFS** | Common abstractions (inode, dentry, superblock, file) and the system-call interface |
| **Page cache** | Caches file data in RAM; buffers writes as dirty pages |
| **Filesystem** | Maps files and directories to blocks; manages metadata, journaling, allocation |
| **Block layer** | Queues, merges, and schedules I/O requests |
| **Device mapper / MD** | Logical volumes, encryption (dm-crypt), RAID, snapshots, caching |
| **Driver** | Translates requests to hardware commands |
| **Media** | Stores bits; characteristics (latency, endurance) drive design choices |

---

### Block Devices, Partitions, and Naming

A **block device** provides random access to fixed-size blocks. Common device node names:

| Device | Typical Hardware |
| --- | --- |
| `/dev/sdX` | SATA, SAS, USB mass storage |
| `/dev/nvmeXnY` | NVMe SSDs (namespace Y on controller X) |
| `/dev/mmcblkX` | eMMC and SD cards (Raspberry Pi, Jetson, i.MX) |
| `/dev/mtdX` | Raw NAND/NOR flash (MTD subsystem) |
| `/dev/loopX` | Loopback devices backed by files |
| `/dev/dm-X`, `/dev/mapper/*` | Device-mapper volumes (LVM, dm-crypt) |

Because device names can change across boots, prefer persistent identifiers.

```bash
# List block devices with filesystems, UUIDs, and mount points
lsblk -f

# Persistent names
ls -l /dev/disk/by-uuid /dev/disk/by-label /dev/disk/by-id /dev/disk/by-partuuid

# Detailed identification
sudo blkid
```

#### Partition Tables

- **MBR (msdos)**: Legacy, up to 2 TiB, four primary partitions.
- **GPT**: Modern, supports very large disks, many partitions, and redundant headers. Required for UEFI boot from most disks.

```bash
# Create a GPT layout (destructive; verify the device first)
sudo parted /dev/nvme0n1 --script \
  mklabel gpt \
  mkpart ESP fat32 1MiB 513MiB \
  set 1 esp on \
  mkpart rootfs ext4 513MiB 60GiB \
  mkpart data   ext4 60GiB 100%

# Interactive alternatives
sudo fdisk /dev/nvme0n1
sudo gdisk /dev/nvme0n1
```

Align partitions to the device's erase/page boundary (1 MiB alignment is a safe default on modern tools).

---

### Filesystem Fundamentals

#### Core Concepts

- **Inode**: Metadata record for a file (owner, mode, timestamps, size, block pointers or extents). File names live in directory entries that reference inodes.
- **Data block / extent**: Unit of file content storage. Extents describe contiguous ranges and reduce metadata overhead versus per-block pointers.
- **Superblock**: Filesystem-wide metadata (size, block size, feature flags, state).
- **Directory**: A file mapping names to inode numbers.
- **Hard link**: Additional directory entry pointing to the same inode. **Symbolic link**: A file containing a path.
- **Mount point**: A directory where a filesystem is attached to the tree.

```bash
# Inspect inode and file metadata
stat /var/log/syslog
ls -li /etc/hostname

# Inode usage (running out of inodes fails writes even with free space)
df -i

# Space usage
df -hT
du -sh /var/log/* | sort -h
```

#### Crash Consistency Strategies

| Strategy | Mechanism | Examples |
| --- | --- | --- |
| **Journaling** | Write intent to a journal before applying to the main structure; replay on recovery | ext4, XFS, JFS |
| **Copy-on-write (COW)** | Never overwrite live data; write new blocks and atomically switch pointers | Btrfs, ZFS |
| **Log-structured** | Append writes sequentially into a log; garbage-collect later | F2FS, UBIFS, LogFS |
| **Soft updates / ordered writes** | Careful ordering of metadata writes | BSD UFS (historically) |

ext4's default `data=ordered` journaling mode protects metadata consistency and ensures data blocks are written before the associated metadata is committed, but it does not guarantee that the latest application data survives a crash unless the application calls `fsync`.

---

### Common Linux Filesystems

| Filesystem | Type | Strengths | Considerations for Robotics |
| --- | --- | --- | --- |
| **ext4** | Journaling | Mature, stable, broad tooling, default on many distros | Good general-purpose choice for root and data partitions |
| **XFS** | Journaling | Excellent parallel throughput, large files, online growth | Cannot shrink; good for high-rate sequential logging on servers |
| **Btrfs** | COW | Snapshots, checksums, compression, subvolumes, send/receive | Snapshot-based rollback for OTA updates; maintenance (balance/scrub) needed |
| **F2FS** | Log-structured | Designed for NAND flash (eMMC, SD, SSD), reduced write amplification | Good candidate for flash-based robot storage |
| **ZFS** | COW + volume manager | End-to-end checksums, snapshots, RAID-Z | Out-of-tree module on Linux; higher RAM use; suits fleet servers and NAS |
| **SquashFS** | Compressed read-only | Small, immutable images | Ideal for read-only root filesystems and firmware images |
| **UBIFS / JFFS2** | Flash-specific (raw NAND) | Wear leveling and bad-block handling on MTD | Only for raw flash, not eMMC or SD |
| **tmpfs** | RAM-backed | Very fast, no wear | Volatile; consumes RAM; use for `/tmp`, `/run`, transient buffers |
| **OverlayFS** | Union | Layers writable upper over read-only lower | Container images, read-only root with writable overlay |
| **FAT32 / exFAT** | Simple | Interoperability with other OSes, UEFI ESP | No permissions, no journaling; use only for boot partitions or exchange media |
| **NFS / SMB / CIFS** | Network | Central data sharing across robots and servers | Latency and network dependency; not for real-time paths |
| **FUSE** (e.g., `sshfs`, `s3fs`) | User-space | Flexible remote mounts | Extra context switches; performance varies |
| **procfs / sysfs / debugfs** | Pseudo | Kernel introspection and tuning | Not persistent storage |

#### Creating and Mounting Filesystems

```bash
# ext4 with a label and reduced reserved blocks (default reserves 5% for root)
sudo mkfs.ext4 -L robot-data -m 1 /dev/nvme0n1p3

# XFS
sudo mkfs.xfs -L robot-logs /dev/nvme0n1p4

# F2FS (requires f2fs-tools)
sudo mkfs.f2fs -l robot-emmc /dev/mmcblk0p3

# Btrfs
sudo mkfs.btrfs -L robot-btrfs /dev/nvme0n1p5

# Mount
sudo mkdir -p /data
sudo mount -o noatime /dev/disk/by-label/robot-data /data

# Unmount
sudo umount /data

# Show mount options
findmnt /data
```

#### `/etc/fstab`

```plaintext
# <device>                       <mount>  <type> <options>                        <dump> <pass>
UUID=1b2c3d4e-...                /        ext4   defaults,noatime,errors=remount-ro  0      1
UUID=5f6a7b8c-...                /data    ext4   defaults,noatime,commit=30,nofail   0      2
tmpfs                            /tmp     tmpfs  defaults,noatime,size=256m,mode=1777 0     0
LABEL=EFI                        /boot/efi vfat  umask=0077                          0      1
```

Useful mount options:

| Option | Effect |
| --- | --- |
| `noatime` / `relatime` | Avoid or reduce access-time metadata writes (reduces wear and I/O) |
| `commit=N` (ext4) | Interval in seconds for journal commit; longer reduces writes but increases potential data loss window |
| `discard` | Issue TRIM on delete (may add latency; periodic `fstrim` is often preferred) |
| `errors=remount-ro` | Remount read-only on filesystem errors |
| `nofail` | Do not block boot if the device is absent (useful for removable logging media) |
| `ro` | Mount read-only |
| `sync` | Synchronous writes (very slow; rarely appropriate) |
| `x-systemd.device-timeout=` | Limit wait time for missing devices at boot |

---

### Page Cache, Writeback, and Durability

Writes from applications normally land in the page cache and are flushed later. Durability requires explicit synchronization.

| Call | Guarantee |
| --- | --- |
| `write()` | Data copied into kernel buffers; not necessarily on disk |
| `fsync(fd)` | File data and required metadata are flushed to stable storage |
| `fdatasync(fd)` | Data (and metadata needed to retrieve it) flushed; may skip timestamps |
| `sync_file_range()` | Linux-specific partial flush control; weaker guarantees |
| `O_SYNC` / `O_DSYNC` | Each write is synchronous |
| `O_DIRECT` | Bypasses the page cache (alignment requirements apply) |
| `rename()` | Atomic replace within the same filesystem |

**Example**: Atomic, durable file replacement (for configuration or calibration data)

```c
#include <fcntl.h>
#include <stdio.h>
#include <string.h>
#include <unistd.h>

int atomic_write(const char *dir, const char *final_name,
                 const char *tmp_name, const void *buf, size_t len)
{
    int dfd = open(dir, O_RDONLY | O_DIRECTORY);
    if (dfd < 0) return -1;

    int fd = openat(dfd, tmp_name, O_WRONLY | O_CREAT | O_TRUNC, 0644);
    if (fd < 0) { close(dfd); return -1; }

    if (write(fd, buf, len) != (ssize_t)len) goto fail;
    if (fsync(fd) != 0) goto fail;          // flush file contents
    close(fd);

    if (renameat(dfd, tmp_name, dfd, final_name) != 0) { close(dfd); return -1; }
    if (fsync(dfd) != 0) { close(dfd); return -1; }  // persist directory entry
    close(dfd);
    return 0;

fail:
    close(fd);
    close(dfd);
    return -1;
}
```

The write-to-temp, `fsync`, `rename`, `fsync(directory)` sequence prevents a reader from observing a partially written file after a power loss (assuming the storage device honors flush commands).

#### Writeback Tuning

```bash
# Current thresholds
sysctl vm.dirty_background_ratio vm.dirty_ratio vm.dirty_expire_centisecs vm.dirty_writeback_centisecs

# Byte-based limits are more predictable on large-RAM systems
sudo sysctl vm.dirty_background_bytes=$((64*1024*1024))
sudo sysctl vm.dirty_bytes=$((256*1024*1024))
```

Large dirty-page accumulations followed by bulk flushes can stall writers and other I/O. Smaller, steadier limits typically smooth latency at some cost to throughput [Inference: verify per workload].

---

### I/O Schedulers and Performance

Modern kernels use the multi-queue block layer (`blk-mq`) with schedulers such as:

| Scheduler | Notes |
| --- | --- |
| `none` | No reordering; typical for NVMe and fast SSDs |
| `mq-deadline` | Bounds request latency using deadlines; common default for SATA and eMMC |
| `bfq` | Fairness and interactive responsiveness; higher CPU overhead |
| `kyber` | Latency-target-based; lightweight |

```bash
# Show and change the scheduler for a device
cat /sys/block/nvme0n1/queue/scheduler
echo mq-deadline | sudo tee /sys/block/sda/queue/scheduler

# Read-ahead (KiB)
cat /sys/block/sda/queue/read_ahead_kb
```

I/O priorities can be set per process:

```bash
# Real-time class (requires scheduler/cgroup support), best-effort, or idle
sudo ionice -c 2 -n 0 -p <PID>
ionice -c 3 ./bag_compressor   # idle class for background jobs
```

#### Benchmarking

```bash
# Sequential write throughput and latency with fio
fio --name=seqwrite --filename=/data/testfile --rw=write --bs=1M \
    --size=4G --ioengine=libaio --direct=1 --iodepth=16 --group_reporting

# Random read latency profile (4 KiB)
fio --name=randread --filename=/data/testfile --rw=randread --bs=4k \
    --size=4G --direct=1 --iodepth=1 --runtime=60 --time_based --lat_percentiles=1

# Quick per-device stats
iostat -xz 1
```

Measure on the target hardware, since sustained write performance on SD cards and low-end eMMC can drop sharply after the device's SLC cache or spare blocks are exhausted.

---

### Flash Storage: SD, eMMC, SSD, and NVMe

Flash cells wear with program/erase cycles. Devices use a **Flash Translation Layer (FTL)** that provides wear leveling, garbage collection, and bad-block management.

**Write amplification factor (WAF)**:

$$WAF = \frac{\text{data written to flash}}{\text{data written by the host}}$$

A WAF greater than 1 means the device writes more internally than the host requested. Small random writes, full drives, and no TRIM tend to raise WAF.

**Estimated lifetime** from endurance rating (TBW, terabytes written) and daily host writes:

$$T_{life} \approx \frac{TBW}{W_{day} \cdot WAF_{adj}}$$

where $W_{day}$ is host data written per day and $WAF_{adj}$ accounts for amplification if the TBW is specified in host writes and actual behavior deviates from the rating workload [Inference: manufacturer TBW figures are workload-dependent estimates].

#### Practices for Flash-Based Robots

- Use industrial or high-endurance SD/eMMC parts for continuous logging.
- Mount with `noatime`; move volatile directories (`/tmp`, `/var/tmp`, `/run`, ROS logs) to `tmpfs`.
- Run `fstrim` periodically instead of continuous `discard`:

```bash
sudo systemctl enable --now fstrim.timer
sudo fstrim -av
```

- Reduce journal and log write frequency (`journald` `Storage=volatile` or `RuntimeMaxUse=`, `SystemMaxUse=`).
- Keep 10 to 20 percent of the device unallocated (over-provisioning) to lower write amplification.
- Monitor health:

```bash
# NVMe
sudo nvme smart-log /dev/nvme0
# SATA/SAS SSDs and HDDs
sudo smartctl -a /dev/sda
# eMMC extended CSD (wear estimation registers) via mmc-utils
sudo mmc extcsd read /dev/mmcblk0 | grep -i life
```

SMART attributes such as media wear indicator, reallocated sectors, and percentage used help schedule preventive replacement.

---

### Read-Only Root and Overlay Strategies

Robots deployed in the field benefit from an **immutable base system** with limited writable areas. This prevents corruption of the OS after power loss and simplifies fleet consistency.

```mermaid
flowchart TB
    subgraph Persistent Storage
        RO["Read-only root partition (ext4 ro / SquashFS)"]
        DATA["Writable data partition (/data): logs, maps, calibration"]
    end
    subgraph RAM
        TMP["tmpfs upper layer (volatile)"]
    end
    RO --> OVL["OverlayFS merged root"]
    TMP --> OVL
    OVL --> SYS["Running system view: / (writable, changes lost on reboot)"]
    DATA --> APP["Application persistent data at /data"]
```

**Example**: OverlayFS with a tmpfs upper layer

```bash
sudo mkdir -p /overlay/upper /overlay/work /merged
sudo mount -t tmpfs tmpfs /overlay -o size=512m
sudo mkdir -p /overlay/upper /overlay/work
sudo mount -t overlay overlay \
    -o lowerdir=/,upperdir=/overlay/upper,workdir=/overlay/work \
    /merged
```

Production systems typically implement this during early boot (initramfs) so that the overlay becomes the real root. Distribution tools and frameworks offer variants, for example Raspberry Pi OS `overlayroot`, Ubuntu's `overlayroot` package, Yocto's read-only-rootfs image feature, and OSTree-based systems.

**Read-only root in `fstab`**:

```plaintext
UUID=<root-uuid>  /      ext4  ro,noatime  0 1
UUID=<data-uuid>  /data  ext4  rw,noatime,commit=30  0 2
tmpfs             /tmp   tmpfs size=128m,mode=1777    0 0
tmpfs             /var/log tmpfs size=64m             0 0
```

Remount temporarily writable for maintenance:

```bash
sudo mount -o remount,rw /
# ... make changes ...
sudo mount -o remount,ro /
```

---

### A/B Partitioning and Over-the-Air (OTA) Updates

To update robot software safely, maintain two root partitions (slot A and slot B). The system runs from one slot while the update is written to the inactive slot; after verification, the bootloader switches slots and can roll back on failure.

```mermaid
flowchart LR
    S["Running from slot A"] --> D["Download update image"]
    D --> W["Write image to slot B (verify hash/signature)"]
    W --> M["Mark slot B as next boot (bootloader variable)"]
    M --> R["Reboot into slot B"]
    R --> H{"Health check passed?"}
    H -- Yes --> C["Commit: slot B is now active"]
    H -- No --> B["Bootloader falls back to slot A"]
```

Common frameworks include RAUC, SWUpdate, Mender, and OSTree/libostree (behavior and configuration vary by project and version). Btrfs snapshots offer an alternative rollback mechanism on systems that use it.

**Example**: Writing and verifying an image to the inactive slot

```bash
IMG=/tmp/rootfs-v2.ext4
sha256sum -c rootfs-v2.ext4.sha256
sudo dd if=$IMG of=/dev/disk/by-partlabel/rootfs_b bs=4M conv=fsync status=progress
sudo e2fsck -fn /dev/disk/by-partlabel/rootfs_b
```

---

### Logical Volume Management, RAID, and Encryption

#### LVM (Logical Volume Manager)

LVM abstracts physical devices into **physical volumes (PV)**, **volume groups (VG)**, and **logical volumes (LV)**, enabling resizing, striping, and snapshots.

```bash
sudo pvcreate /dev/nvme0n1p3 /dev/nvme1n1p1
sudo vgcreate vg_robot /dev/nvme0n1p3 /dev/nvme1n1p1
sudo lvcreate -L 200G -n lv_logs vg_robot
sudo mkfs.xfs /dev/vg_robot/lv_logs

# Grow online
sudo lvextend -L +100G /dev/vg_robot/lv_logs
sudo xfs_growfs /mount/point       # XFS
# sudo resize2fs /dev/vg_robot/lv_logs   # ext4

# Snapshot for consistent backup
sudo lvcreate -s -L 20G -n lv_logs_snap /dev/vg_robot/lv_logs
```

#### RAID

| Level | Behavior | Notes |
| --- | --- | --- |
| RAID 0 | Striping | Higher throughput, no redundancy |
| RAID 1 | Mirroring | Survives one disk failure |
| RAID 5 | Striping with single parity | Needs at least 3 disks |
| RAID 6 | Double parity | Needs at least 4 disks |
| RAID 10 | Mirrored stripes | Good performance and redundancy |

```bash
sudo mdadm --create /dev/md0 --level=1 --raid-devices=2 /dev/sdb1 /dev/sdc1
cat /proc/mdstat
sudo mdadm --detail /dev/md0
```

RAID is not a backup. It protects against device failure, not accidental deletion, corruption propagated to both copies, or site loss.

#### Encryption

```bash
# LUKS2 encryption of a data partition
sudo cryptsetup luksFormat /dev/nvme0n1p3
sudo cryptsetup open /dev/nvme0n1p3 robotdata
sudo mkfs.ext4 /dev/mapper/robotdata
sudo mount /dev/mapper/robotdata /data
```

Encryption protects data at rest on lost or stolen robots. Unattended boot requires key management (TPM2 sealing, hardware secure elements, or network-bound keys via Clevis/Tang); these introduce their own operational considerations.

---

### Btrfs and Snapshot Workflows

```bash
sudo mkfs.btrfs -L robot /dev/nvme0n1p5
sudo mount -o noatime,compress=zstd:3 /dev/nvme0n1p5 /mnt/btrfs

# Subvolumes
sudo btrfs subvolume create /mnt/btrfs/@root
sudo btrfs subvolume create /mnt/btrfs/@data

# Read-only snapshot before an update
sudo btrfs subvolume snapshot -r /mnt/btrfs/@root /mnt/btrfs/@root-pre-update

# Integrity and maintenance
sudo btrfs scrub start /mnt/btrfs
sudo btrfs filesystem usage /mnt/btrfs
sudo btrfs balance start -dusage=50 /mnt/btrfs
```

Btrfs checksums data and metadata, so silent corruption is detectable, and with redundant profiles (e.g., `raid1`) can be repaired. COW behavior can fragment files that are modified in place (databases, VM images). Setting `chattr +C` on a directory disables COW for new files, at the cost of losing checksums and compression for them.

---

### Quotas, Permissions, and Access Control

#### Permissions and ACLs

```bash
# Standard permissions and ownership
chmod 750 /data/recordings
chown robot:robotics /data/recordings

# POSIX ACLs for finer-grained sharing
sudo setfacl -m u:analyst:rx /data/recordings
getfacl /data/recordings

# Extended attributes and immutability
sudo chattr +i /etc/robot/safety_limits.yaml    # immutable
lsattr /etc/robot/safety_limits.yaml
```

#### Disk Quotas

Quotas prevent a runaway logger from consuming all space and starving critical processes.

```bash
# ext4 user/group quota
sudo mount -o usrquota,grpquota /dev/nvme0n1p3 /data
sudo quotacheck -cug /data
sudo quotaon /data
sudo setquota -u logger 50G 60G 0 0 /data
sudo repquota /data

# XFS project quota (directory-tree limits)
# mount with -o prjquota, then:
sudo xfs_quota -x -c 'project -s -p /data/rosbags 42' /data
sudo xfs_quota -x -c 'limit -p bhard=200g 42' /data
```

Reserve space for the system (`tune2fs -m` reserved-blocks percentage on ext4) and put logs on a separate partition so a full log volume cannot break the OS or safety monitor.

---

### Filesystem Health, Checking, and Recovery

```bash
# Check an UNMOUNTED ext4 filesystem
sudo e2fsck -f /dev/nvme0n1p3

# Inspect and tune ext4 parameters
sudo tune2fs -l /dev/nvme0n1p3
sudo tune2fs -c 30 -i 1m /dev/nvme0n1p3   # periodic check policy

# XFS
sudo xfs_repair /dev/nvme0n1p4            # unmounted only
sudo xfs_repair -n /dev/nvme0n1p4         # dry run

# Btrfs (use with care; consult documentation before --repair)
sudo btrfs check --readonly /dev/nvme0n1p5

# Kernel messages about storage errors
dmesg | egrep -i 'ext4|xfs|btrfs|nvme|mmc|I/O error|blk_update_request'
journalctl -k -p err
```

**Recovery workflow after unexpected power loss**

1. Journaling filesystems replay their journal automatically at mount, which restores metadata consistency.
2. If mount fails or `errors=remount-ro` triggers, boot to a recovery environment and run the filesystem's checker on the unmounted device.
3. For suspected media failure, image the device first (`ddrescue`) and repair the copy.
4. Restore from backup or the previous OTA slot if corruption persists.

```bash
sudo ddrescue -d -r3 /dev/mmcblk0 /mnt/backup/emmc.img /mnt/backup/emmc.map
```

Application-level defenses include write-ahead logs, checksummed records, sequence numbers in log files, and recovery scans that discard truncated trailing records.

---

### Logging and Data Recording for Robotics

High-rate recording (camera, LiDAR, IMU, joint states) stresses storage. Common formats are ROS 2 bag storage plugins (`sqlite3`, `mcap`), custom binary logs, and append-only ring buffers.

**Design considerations**

- **Isolate the log volume**: Dedicated partition or device so logging cannot fill the root filesystem.
- **Bound retention**: Rotate by size or age; delete oldest recordings first; enforce quotas.
- **Buffer in RAM, flush in chunks**: Large sequential writes achieve better flash and HDD efficiency than many small writes.
- **Decouple from real-time threads**: Use a separate non-real-time writer thread or process fed by a lock-free queue; never call `fsync` or write to disk from a hard real-time loop.
- **Compress selectively**: Zstd or LZ4 compression trades CPU for storage and write volume.
- **Tolerate truncation**: Formats like MCAP write chunk indexes so a partially written file is still readable up to the last complete chunk [behavior depends on writer configuration and version].

**Example**: Configuring rotation and compression for `ros2 bag` (ROS 2)

```bash
ros2 bag record -a \
    --storage mcap \
    --max-bag-size 2147483648 \
    --compression-mode file \
    --compression-format zstd \
    -o /data/rosbags/run_$(date +%Y%m%d_%H%M%S)
```

**Example**: Simple size-bounded rotating writer in Python

```python
import os
import time
from pathlib import Path

class RotatingBinaryLog:
    def __init__(self, directory, max_file_bytes=256 * 1024 * 1024, max_total_bytes=10 * 1024**3):
        self.dir = Path(directory)
        self.dir.mkdir(parents=True, exist_ok=True)
        self.max_file_bytes = max_file_bytes
        self.max_total_bytes = max_total_bytes
        self._open_new()

    def _open_new(self):
        name = self.dir / f"log_{time.strftime('%Y%m%d_%H%M%S')}_{int(time.time_ns() % 1_000_000)}.bin"
        self.f = open(name, "ab", buffering=1024 * 1024)   # 1 MiB user-space buffer
        self.size = 0

    def write(self, payload: bytes):
        self.f.write(payload)
        self.size += len(payload)
        if self.size >= self.max_file_bytes:
            self.f.flush()
            os.fsync(self.f.fileno())      # durability at file boundary only
            self.f.close()
            self._enforce_quota()
            self._open_new()

    def _enforce_quota(self):
        files = sorted(self.dir.glob("log_*.bin"), key=lambda p: p.stat().st_mtime)
        total = sum(p.stat().st_size for p in files)
        while total > self.max_total_bytes and len(files) > 1:
            victim = files.pop(0)
            total -= victim.stat().st_size
            victim.unlink()

    def close(self):
        self.f.flush()
        os.fsync(self.f.fileno())
        self.f.close()
```

**Systemd journal limits** (reduce log writes on constrained storage):

```ini
# /etc/systemd/journald.conf.d/robot.conf
[Journal]
Storage=persistent
SystemMaxUse=200M
SystemKeepFree=1G
RuntimeMaxUse=50M
MaxFileSec=1day
SyncIntervalSec=5m
```

---

### Real-Time Considerations

Filesystem and storage activity can introduce latency through page-cache writeback, journal commits, direct reclaim, and shared device queues. For deterministic control loops:

- Keep control-loop code free of file I/O, `fsync`, `mmap` faults on file-backed pages, and logging calls that can block. Use lock-free ring buffers to pass data to a lower-priority writer.
- Pin storage interrupts and I/O threads to non-isolated CPUs (`irqbalance` policy, `/proc/irq/*/smp_affinity`).
- Place logs on a separate physical device from the boot and control-critical storage where possible.
- Preload configuration and calibration data into memory at startup; use `mlockall` for the process.
- Use `cgroup v2` `io.max`, `io.weight`, and `io.latency` to limit background I/O.

```bash
# cgroup v2 I/O limits for a recorder service (device major:minor from lsblk)
lsblk -o NAME,MAJ:MIN
echo "259:0 wbps=209715200 riops=max wiops=5000" | sudo tee /sys/fs/cgroup/recorder/io.max

# systemd equivalent
systemd-run --scope -p IOWriteBandwidthMax="/dev/nvme0n1 200M" ./bag_recorder
```

Validate with `cyclictest` while a `fio` or bag-recording workload runs, and inspect block-layer latency with `biolatency`/`biosnoop` (bcc-tools) or `blktrace`.

---

### Directory Layout and the Filesystem Hierarchy Standard

| Path | Purpose | Robotics Usage |
| --- | --- | --- |
| `/` | Root | Read-only in hardened deployments |
| `/boot` | Kernel, initramfs, bootloader files | Separate small partition |
| `/etc` | System configuration | Node configs, network, udev rules |
| `/opt` | Add-on packages | Vendor SDKs, ROS distributions (`/opt/ros/<distro>`) |
| `/usr` | Installed software | Binaries, libraries |
| `/var` | Variable data | Logs, package state, spool |
| `/tmp`, `/run` | Temporary, runtime data | Usually tmpfs |
| `/dev` | Device nodes (devtmpfs, udev) | Serial ports, cameras, GPIO, sensors |
| `/proc`, `/sys` | Kernel interfaces | Diagnostics, tuning, hardware control |
| `/home` | User data | Development accounts |
| `/data` or `/mnt/data` (convention) | Site-specific writable data | Recordings, maps, calibration, models |

#### Device Nodes and udev

Robot peripherals appear as device nodes managed by `udev`. Stable naming and permissions are commonly set with rules:

```plaintext
# /etc/udev/rules.d/99-robot.rules
SUBSYSTEM=="tty", ATTRS{idVendor}=="0403", ATTRS{idProduct}=="6001", SYMLINK+="ttyMOTOR", MODE="0660", GROUP="dialout"
SUBSYSTEM=="block", ENV{ID_FS_LABEL}=="ROBOT_LOGS", ENV{UDISKS_AUTO}="0"
```

```bash
sudo udevadm control --reload
sudo udevadm trigger
udevadm info -a -n /dev/ttyUSB0
```

---

### Removable Media and Automounting

Field robots often use USB drives to export logs or import maps.

```bash
# systemd automount unit via fstab options
# UUID=ABCD-1234  /mnt/usb  vfat  noauto,x-systemd.automount,x-systemd.idle-timeout=30,nofail,uid=1000  0  0

# Manual, safe removal
sync
sudo umount /mnt/usb
sudo udisksctl power-off -b /dev/sdb
```

Treat data from removable media as untrusted input: mount with `nodev,nosuid,noexec` where feasible and validate file contents before use.

```bash
sudo mount -o nodev,nosuid,noexec,ro /dev/sdb1 /mnt/usb
```

---

### Network and Distributed Storage

| Technology | Use Case | Considerations |
| --- | --- | --- |
| **NFS** | Shared build trees, map servers, model repositories | Hard vs soft mounts, timeouts, and stale handles matter; avoid on real-time paths |
| **SMB/CIFS** | Interoperability with Windows workstations | Permissions mapping differs from POSIX |
| **SSHFS (FUSE)** | Ad hoc remote access | Simple, lower performance |
| **rsync / rclone** | Batch transfer of recordings to servers or cloud | Suitable for opportunistic upload when Wi-Fi is available |
| **Object storage (S3-compatible)** | Fleet-wide data lakes | Use resumable, chunked uploads; expect intermittent connectivity |
| **Ceph, GlusterFS, MinIO** | Scalable backend storage for fleet servers | Operationally heavier; usually server-side, not on robots |

```bash
# NFS mount with sensible robustness options
sudo mount -t nfs4 -o rw,noatime,hard,timeo=600,retrans=3,vers=4.2 server:/exports/maps /mnt/maps

# Resumable, bandwidth-limited sync of recordings
rsync -av --partial --append-verify --bwlimit=5000 /data/rosbags/ user@fleet-server:/archive/robot42/
```

Design uploads as **store-and-forward**: write locally, verify checksums, upload when connectivity allows, and delete local copies only after remote confirmation.

---

### Backup, Integrity, and Data Lifecycle

- **3-2-1 rule**: Three copies, two media types, one off-site.
- **Snapshots** (Btrfs, LVM, ZFS) provide point-in-time consistency but are not standalone backups.
- **Checksums**: Store SHA-256 for critical files (calibration, models, firmware) and verify on load.
- **Configuration management**: Keep robot configuration in version control and provision through images or tools such as Ansible, so state is reproducible.
- **Image-based backup**: Capture golden images for rapid replacement of failed units.

```bash
# Generate and verify checksums
sha256sum /data/calibration/*.yaml > /data/calibration/SHA256SUMS
sha256sum -c /data/calibration/SHA256SUMS

# Deduplicating, encrypted backups with restic
restic -r /mnt/backup/repo init
restic -r /mnt/backup/repo backup /data --exclude '/data/rosbags/tmp'
restic -r /mnt/backup/repo check
```

Define data retention policies (how long to keep raw sensor data versus derived data), and account for privacy regulations when recordings include people.

---

### Troubleshooting Guide

| Symptom | Likely Causes | Diagnostics |
| --- | --- | --- |
| `No space left on device` with free space in `df -h` | Inode exhaustion, quota, reserved blocks, deleted-but-open files | `df -i`, `repquota`, `lsof +L1` |
| Filesystem became read-only | Detected errors with `errors=remount-ro`, media failure | `dmesg`, `smartctl`, `mount |
| Periodic latency spikes | Writeback bursts, journal commits, `fstrim`, THP compaction, background scrub | `iostat -x`, `vmstat`, `perf trace`, `biolatency` |
| Slow writes on SD card | Card FTL exhaustion, small random writes, non-high-endurance card | `fio`, replace with industrial media |
| Boot fails after power loss | Corrupted filesystem or bootloader, incomplete update | Recovery shell, `fsck`, rollback slot |
| Mount hangs at boot | Missing device in `fstab` without `nofail`, network mount unavailable | `systemctl status`, `x-systemd.device-timeout=` |
| `Device or resource busy` on unmount | Open files or working directories | `lsof +f -- /mnt/x`, `fuser -vm /mnt/x` |
| Data missing after reboot | Written only to tmpfs or unsynced page cache | Check mount type, add `fsync` policy |

```bash
# Deleted-but-open files consuming space
sudo lsof +L1

# Who is writing to disk right now
sudo iotop -oPa

# Filesystem-level tracing
sudo perf trace -e 'syscalls:sys_enter_fsync' -p <PID>
```

---

### Security Considerations

- Mount data and removable volumes with `nodev,nosuid,noexec` when executables are not expected.
- Use least-privilege ownership; avoid world-writable directories except with the sticky bit.
- Protect calibration and safety-limit files with `chattr +i` or read-only mounts, and verify integrity at startup.
- Consider `dm-verity` for verified read-only root filesystems, `fs-verity` for file-level authenticity, and secure boot chains for tamper detection.
- Encrypt data at rest when robots operate in uncontrolled environments; securely erase decommissioned media (`blkdiscard`, ATA/NVMe secure erase, or cryptographic erase by destroying keys).
- Restrict access to raw block devices and `/dev/mem`.

```bash
# Example: dm-verity hash tree generation for a read-only rootfs image
veritysetup format rootfs.img rootfs.hash
# Outputs the root hash used by the bootloader/initramfs to verify blocks at read time
```

---

### Design Guidelines for Robotics Software

**Key Points**

1. **Partition by role**: Separate boot, root (read-only when possible), persistent configuration, and high-volume logs.
2. **Choose the filesystem by medium and workload**: ext4 as a conservative default, F2FS for flash, XFS for large sequential data on servers, Btrfs or ZFS where snapshots and checksums are required.
3. **Design for power loss**: Use atomic write patterns (temp file, `fsync`, `rename`), journaling, read-only root, and A/B updates.
4. **Keep storage off the real-time path**: Buffer, queue, and write from non-real-time contexts with bounded resource usage.
5. **Protect the medium**: Use `noatime`, tmpfs for volatile data, periodic TRIM, over-provisioning, and endurance-rated devices.
6. **Bound everything**: Quotas, rotation, retention limits, and free-space watchdogs prevent storage exhaustion from cascading into control failures.
7. **Monitor health**: Track SMART/NVMe wear, filesystem errors, free space, inode use, and I/O latency in diagnostics.
8. **Verify and test**: Perform power-cut testing, fault injection, fill-disk tests, and recovery drills on real hardware.

**Example**: A free-space watchdog using systemd

```ini
# /etc/systemd/system/disk-guard.service
[Unit]
Description=Free space guard for /data

[Service]
Type=oneshot
ExecStart=/usr/local/bin/disk-guard.sh

# /etc/systemd/system/disk-guard.timer
[Unit]
Description=Run disk guard every minute

[Timer]
OnBootSec=1min
OnUnitActiveSec=1min

[Install]
WantedBy=timers.target
```

```bash
#!/bin/bash
# /usr/local/bin/disk-guard.sh
THRESHOLD=90
USAGE=$(df --output=pcent /data | tail -1 | tr -dc '0-9')
if [ "$USAGE" -ge "$THRESHOLD" ]; then
    logger -p user.warning "disk-guard: /data at ${USAGE}%, pruning oldest recordings"
    ls -1tr /data/rosbags/* 2>/dev/null | head -n 5 | xargs -r rm -rf --
fi
```

**Conclusion**

Filesystems and storage management determine whether a robot boots reliably, records trustworthy data, survives power loss, and meets timing requirements. The Linux VFS and block layer provide a consistent interface over diverse media, while the choice of filesystem, mount options, caching policy, and update strategy must reflect the characteristics of flash storage and the operational realities of field robotics. Combining read-only or verified root filesystems, A/B updates, isolated and bounded logging volumes, atomic write patterns, and continuous health monitoring yields resilient systems. Specific performance and durability behavior varies by kernel version, device firmware, and configuration, so validate designs through measurement and power-loss testing on the target hardware.

---

**Related Topics**

- Boot process, bootloaders, and initramfs for embedded robotics
- Yocto, Buildroot, and reproducible robot OS images
- OTA update frameworks (RAUC, SWUpdate, Mender, OSTree)
- Containers, OverlayFS, and image layering for robot software
- ROS 2 bag formats (SQLite3, MCAP) and data pipelines
- Memory management and virtual memory interaction with the page cache
- Kernel tracing of I/O (`blktrace`, `bpftrace`, `perf`)
- Secure boot, dm-verity, and TPM-based key management
- Fleet data management, telemetry, and cloud upload strategies
- Real-time Linux (PREEMPT_RT) and I/O latency isolation