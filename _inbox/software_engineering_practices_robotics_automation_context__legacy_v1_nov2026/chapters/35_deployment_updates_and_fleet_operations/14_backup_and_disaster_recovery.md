## Backup and Disaster Recovery


### Overview

Backup and Disaster Recovery (DR) is the discipline of making sure a robot fleet's data, identity, configuration, and services can be restored to a known-good, safe operating state after loss, corruption, compromise, or outage. Robot fleets differ from ordinary server estates in several ways:

- **State lives at the edge.** Calibration offsets, maps, and site configuration are often stored only on the robot.
- **State is bound to hardware.** Encoder zero positions, camera extrinsics, and TPM-bound keys belong to one physical unit.
- **Connectivity is intermittent.** Warehouse Wi-Fi dead zones, cellular fleets, and air-gapped sites limit when and how fast backups can move.
- **Recovery has physical consequences.** Restoring a wrong or stale parameter set can move a 500 kg machine in an unexpected way.
- **The world keeps moving.** Missions, inventory, and orders continue while a system is down, so restored state can be stale relative to reality.

**Key Points**

- Backup is a *copy* mechanism. DR is the *end-to-end capability* to resume service, including people, runbooks, dependency ordering, and verification.
- Design from recovery targets (RPO and RTO) backward, never from the backup tool forward.
- Prefer reproducibility (immutable images, GitOps, infrastructure as code) for everything that can be rebuilt. Spend backup effort on what cannot be rebuilt.
- An untested backup is a hypothesis, not a backup.
- A restored robot must pass a verification gate before motion is re-enabled.
- Tool flags, defaults, and behaviors vary by version and platform. Validate every command in this reference against the documentation of the versions you deploy.

---

### Foundational Concepts

#### Terminology

| Term | Definition |
| --- | --- |
| **RPO** (Recovery Point Objective) | Maximum tolerable amount of data loss, measured in time (for example, "no more than 15 minutes of fleet DB changes"). |
| **RTO** (Recovery Time Objective) | Maximum tolerable time to restore a service or asset to operation after an incident begins. |
| **MTD / MTPD** (Maximum Tolerable Downtime) | The point at which downtime causes unacceptable business harm. RTO must be shorter than MTD. |
| **WRT** (Work Recovery Time) | Time after technical restoration to verify, reconcile, and resume normal operations. $\text{MTD} \ge \text{RTO} + \text{WRT}$. |
| **MTBF / MTTR** | Mean time between failures / mean time to repair. DR work primarily reduces MTTR. |
| **HA** (High Availability) | Redundancy that masks failures with little or no interruption. It does not protect against corruption, deletion, or compromise. |
| **BCP** (Business Continuity Plan) | The broader plan covering operations, people, and communications. DR is its technical component. |
| **PITR** (Point-in-Time Recovery) | Restoring a database to an arbitrary moment by replaying a continuous log (for example, PostgreSQL's write-ahead log, WAL) over a base backup. |
| **WORM / Object Lock** | Write-once-read-many storage semantics that prevent deletion or overwrite until a retention period expires. |

Replication is not backup. Replication faithfully copies a corrupted table, a deleted bucket, or an encrypted-by-ransomware volume to every replica.

#### Core Relationships

Availability depends on how long repairs take:

$$A = \frac{\text{MTBF}}{\text{MTBF} + \text{MTTR}}$$

For periodic backups, the worst-case data loss includes the backup interval, the time for a backup to become durable off-device, and any time the robot is offline and unable to upload:

$$\text{RPO}_{\text{worst}} = T_{\text{interval}} + T_{\text{commit}} + T_{\text{offline}}$$

Recovery time is the sum of its phases, and transfer time often dominates:

$$\text{RTO} \ge T_{\text{detect}} + T_{\text{decide}} + T_{\text{provision}} + \frac{S}{B_{\text{eff}}} + T_{\text{verify}}$$

where $S$ is the restore payload size and $B_{\text{eff}}$ is effective throughput.

When many robots restore through a shared link, the fleet-level time scales with $N$:

$$T_{\text{fleet}} \approx \frac{N \cdot S}{B_{\text{shared}} \cdot \eta}$$

where $N$ is the number of robots, $B_{\text{shared}}$ is link capacity, and $\eta$ is link efficiency (protocol overhead, contention).

**Example**

A fleet of $N = 500$ robots restores through a shared 1 Gbps egress (125 MB/s). With $\eta = 0.7$, the usable rate is about 87.5 MB/s.

- Full 8 GB image per robot: $500 \times 8000\ \text{MB} / 87.5\ \text{MB/s} \approx 45{,}700\ \text{s} \approx 12.7\ \text{h}$.
- Delta restore of 0.5 GB per robot (persistent data only, with a pre-staged base image): $\approx 2{,}860\ \text{s} \approx 48\ \text{min}$.

This is why the architecture should separate small, irreplaceable persistent data from large, reproducible base images.

For independent copies, the probability that all are lost is the product of individual loss probabilities:

$$P_{\text{all lost}} = \prod_{i=1}^{k} p_i$$

Three copies with a 1% annual loss probability each would give $10^{-6}$ *if* failures were independent. In practice they rarely are. Shared credentials, a shared software bug, a shared administrator account, or a single ransomware event correlate failures, which is why copies must differ in *failure domain*, not just count.

#### The 3-2-1-1-0 Rule

- **3** copies of data (production plus two backups).
- **2** different storage media or technologies.
- **1** copy off-site (different site or region).
- **1** copy offline, air-gapped, or immutable.
- **0** unverified backups. Every backup is checked, and restores are tested regularly.

---

### Asset Classification for a Robot Fleet

Classify assets before choosing tools, since targets differ by orders of magnitude.

| Tier | Asset class | Examples | Impact if lost | Strategy |
| --- | --- | --- | --- | --- |
| **0** | Trust anchors | Root and intermediate CA keys, OTA and configuration signing keys, KMS and HSM material, fleet secrets | Fleet-wide loss of authenticity. Everything must be re-provisioned. | Offline escrow, HSM, split knowledge (for example, Shamir secret sharing), documented key ceremony |
| **1** | Irreplaceable state | Calibration (intrinsics, extrinsics, joint zero offsets), maps and zones, safety parameter sets, licenses, fleet registry DB, device-to-identity mapping | Days of recommissioning per robot. Safety validation required. | Frequent versioned backups, signed manifests, off-device copies |
| **2** | Valuable data | Rosbags, telemetry, logs, datasets, annotations, model checkpoints, incident recordings | Lost diagnostics, ML rework, compliance gaps | Object storage with lifecycle tiers, replication, retention policies |
| **3** | Reproducible | OS images, container images, build artifacts, source, infrastructure definitions | Rebuild time only, *if* the source of truth survives | Git and registry as source of truth, mirror the registry and build pipeline config |
| **4** | Ephemeral | Caches, temp files, regenerable indices | None | Exclude from backups |

#### Physical-World State

Some state is not data at rest but a *claim about the world*: in-flight missions, inventory locations, door reservations, and charging queues. Restoring it blindly can replay completed tasks or act on stale assumptions. Treat restored mission state as *untrusted until reconciled* with the authoritative system (for example, a warehouse management system) and with the robots' actual reported state. Design operations to be idempotent, with unique mission IDs and "already done" detection.

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" width="100%" role="img" aria-label="Fleet backup topology (svg_diagram)">
<title>Fleet Backup Topology (svg_diagram)</title>
<rect width="900" height="400" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Fleet Backup Topology (svg_diagram)</text>
<rect x="20" y="60" width="170" height="140" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="105" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Robot (edge)</text>
<text x="105" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">A/B read-only rootfs</text>
<text x="105" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">/data: calib, maps, config</text>
<text x="105" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Local snapshot ring</text>
<text x="105" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Append-only backup agent</text>
<rect x="250" y="60" width="170" height="140" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="2" />
<text x="335" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Site gateway</text>
<text x="335" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Backup cache + forwarder</text>
<text x="335" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">OTA artifact mirror</text>
<text x="335" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Store-and-forward queue</text>
<text x="335" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Edge autonomy services</text>
<rect x="480" y="60" width="170" height="140" rx="8" fill="#fef9c3" stroke="#a16207" stroke-width="2" />
<text x="565" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Primary region</text>
<text x="565" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Versioned object store</text>
<text x="565" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">PostgreSQL + WAL archive</text>
<text x="565" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Kubernetes + Velero</text>
<text x="565" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Fleet registry + PKI</text>
<rect x="710" y="60" width="170" height="140" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="795" y="84" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">DR region</text>
<text x="795" y="108" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Cross-region replicas</text>
<text x="795" y="128" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Standby database</text>
<text x="795" y="148" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">IaC to rebuild the stack</text>
<text x="795" y="168" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Pilot light or warm standby</text>
<line x1="190" y1="130" x2="250" y2="130" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="420" y1="130" x2="480" y2="130" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="650" y1="130" x2="710" y2="130" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="220" y="120" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">backup</text>
<text x="450" y="120" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">forward</text>
<text x="680" y="120" text-anchor="middle" font-family="sans-serif" font-size="10" fill="#111827">replicate</text>
<rect x="480" y="250" width="400" height="70" rx="8" fill="#ede9fe" stroke="#6d28d9" stroke-width="2" />
<text x="680" y="276" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111827">Immutable vault tier</text>
<text x="680" y="296" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">Object Lock in a separate account, offline CA root keys,</text>
<text x="680" y="311" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111827">escrowed secrets</text>
<line x1="565" y1="200" x2="565" y2="250" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="795" y1="200" x2="795" y2="250" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<text x="572" y="231" font-family="sans-serif" font-size="10" fill="#111827">WORM copy</text>
<text x="802" y="231" font-family="sans-serif" font-size="10" fill="#111827">snapshots</text>
<text x="20" y="360" font-family="sans-serif" font-size="12" fill="#111827">Restore path runs in reverse. Every restored robot passes a verification gate before motion is re-enabled.</text>
<text x="20" y="380" font-family="sans-serif" font-size="12" fill="#111827">Retention, encryption, and RPO/RTO targets are set per data tier.</text>
</svg>

#### Incident Triage and Recovery Flow

```mermaid
flowchart TD
    A["Alert or incident reported"] --> B{"Blast radius?"}
    B -->|"One robot"| C["Quarantine robot, swap or reflash"]
    B -->|"Subset after update"| D["Halt rollout, roll back to previous slot"]
    B -->|"Site or network"| E["Run site in edge autonomy, use gateway cache"]
    B -->|"Cloud region"| F["Fail over to DR region"]
    B -->|"Credential or CA compromise"| G["Revoke, rotate, re-provision identities"]
    C --> H["Restore persistent data from backup"]
    D --> H
    E --> I["Resume sync when link recovers"]
    F --> J["Promote standby DB, repoint DNS and brokers"]
    G --> K["Issue new certs from restored CA"]
    H --> L["Run verification gate"]
    I --> L
    J --> L
    K --> L
    L --> M{"Checks pass?"}
    M -->|"Yes"| N["Return to service in staged waves"]
    M -->|"No"| O["Keep quarantined, escalate"]
```

---

### Edge Layer: The Robot

#### Partition Layout

A robust robot filesystem separates *replaceable* from *irreplaceable* content so that each can be restored independently.

| Partition | Mount | Mode | Contents | Recovery approach |
| --- | --- | --- | --- | --- |
| bootloader | n/a | protected | Bootloader and its environment | Vendor flashing tools |
| rootfs A / rootfs B | `/` | read-only | OS, ROS 2 workspace, containers | Reflash or switch slot |
| recovery | n/a | read-only | Minimal rescue OS and network stack | Factory-style reprovision |
| data | `/data` | read-write | Calibration, maps, parameters, DBs, identity | Backup and restore |
| scratch | `/var/tmp` | tmpfs or separate | Caches, staging | Not backed up |

Keeping `/data` small and well-defined makes restores fast and keeps the backup payload meaningful. On eMMC or SD storage, minimize write amplification. Stage backups on tmpfs or limit staging size to avoid wearing out flash.

#### A/B Slot Rollback (Refresher)

An **A/B (dual-slot) update** keeps two root filesystem slots. The updater writes the inactive slot, switches the boot target, and boots it in a "trial" state. A health check must confirm success. If the new slot fails to boot or fails the health check within a bounded number of attempts, the bootloader reverts to the previous slot. Frameworks such as Mender, RAUC, SWUpdate, and OSTree-based systems implement variants of this pattern.

This acts as a *local disaster recovery mechanism* for bad software. It does not protect `/data`: a bad release can migrate or corrupt persistent data before the rollback occurs. Take a snapshot of `/data` before applying a schema-changing update, and make migrations reversible or version-tagged.

An illustrative bootloader environment using common U-Boot bootcount conventions (variable names and behavior depend on the board support package and updater):



```
# Illustrative U-Boot environment
bootlimit=3
upgrade_available=1
altbootcmd=run swap_slot; saveenv; reset
# Userspace clears the counters after a successful health check, for example:
#   fw_setenv bootcount 0
#   fw_setenv upgrade_available 0
```

#### Application-Consistent Backups

File-level copies of a live database or an active recording can be inconsistent. Use application-aware export steps:

- **SQLite:** use the online backup command (`sqlite3 db ".backup 'dest'"`) rather than copying the file, especially with write-ahead logging enabled.
- **ROS 2 parameters:** `ros2 param dump <node>` exports current runtime parameter values to YAML. Output format and options can vary by ROS 2 distribution. Prefer storing *authoritative* parameters in version-controlled files and treating runtime dumps as supplementary.
- **Rosbags:** bound them with rotation (`ros2 bag record --max-bag-size` / `--max-bag-duration`) and finalize or close bags before upload. Active files are incomplete.
- **Snapshot-capable filesystems:** Btrfs, ZFS, or LVM snapshots give a crash-consistent point-in-time view, which can then be backed up while the robot continues working.

#### Example: Encrypted, Deduplicated, Bandwidth-Limited Backup Agent

The following pattern uses `restic` against a REST backend operated in append-only mode, so a compromised robot cannot delete its own history.

**Example**

```bash
#!/usr/bin/env bash
# /usr/local/bin/robot-backup.sh
set -euo pipefail

source /etc/robot/robot.env   # defines ROBOT_ID, FW_VERSION

export RESTIC_REPOSITORY="rest:https://backup.fleet.example.com/robots/${ROBOT_ID}"
export RESTIC_PASSWORD_FILE=/etc/robot/backup/repo.key

STAGE=/var/tmp/backup-stage
rm -rf "$STAGE"; mkdir -p "$STAGE/params"

# 1. Application-consistent exports
sqlite3 /data/app/state.db ".backup '$STAGE/state.db'"
set +u; source "/opt/ros/${ROS_DISTRO:-humble}/setup.bash"; set -u
ros2 param dump /nav2_controller --output-dir "$STAGE/params" || echo "param dump skipped"

# 2. Backup irreplaceable state only
restic backup \
  --one-file-system \
  --tag "robot=${ROBOT_ID}" --tag "fw=${FW_VERSION}" \
  --limit-upload 2048 \
  --exclude-file /etc/robot/backup/excludes.txt \
  /data/calibration /data/maps /data/config "$STAGE"

# 3. Publish freshness metric (atomic write for node_exporter textfile collector)
TMP=$(mktemp)
echo "robot_backup_last_success_timestamp_seconds $(date +%s)" > "$TMP"
mv "$TMP" /var/lib/node_exporter/textfile/robot_backup.prom

rm -rf "$STAGE"
```

```ini
# /etc/systemd/system/robot-backup.service
[Unit]
Description=Robot persistent data backup
After=network-online.target
Wants=network-online.target

[Service]
Type=oneshot
EnvironmentFile=/etc/robot/robot.env
# Only run when docked or idle (custom check; ConditionACPower= may not reflect dock charging)
ExecCondition=/usr/local/bin/robot-is-docked
ExecStart=/usr/local/bin/robot-backup.sh
Nice=19
IOSchedulingClass=idle
TimeoutStartSec=2h

# /etc/systemd/system/robot-backup.timer
[Timer]
OnCalendar=*-*-* 01:00:00
RandomizedDelaySec=45min
Persistent=true

[Install]
WantedBy=timers.target
```

**Key Points**

- `RandomizedDelaySec` spreads load across the fleet and avoids a synchronized upload spike at the same minute.
- `--limit-upload` (KiB/s) prevents backups from starving telemetry and control traffic on a shared link.
- Retention (`restic forget --keep-daily 7 --keep-weekly 4 --keep-monthly 6 --prune`) and deep integrity checks (`restic check --read-data-subset=5%`) should run *server-side* with separate administrative credentials, since the robot's credential is append-only.
- Whether `ConditionACPower=` correctly detects "docked and charging" depends on how the platform exposes power state. Many fleets need a custom docked-state check as shown.

#### Calibration, Maps, and Configuration

**Calibration** data is tied to a specific physical unit and is the hardest class to recreate. Store it with metadata so a restore can be validated:

```json
{
  "robot_serial": "AMR-00421",
  "hardware_revision": "C2",
  "calibration_version": 17,
  "created_at": "2026-09-14T08:12:44Z",
  "files": {
    "camera_front_extrinsics.yaml": "sha256:9f2c...e1a4",
    "joint_zero_offsets.yaml": "sha256:41bd...77c0",
    "lidar_mount.yaml": "sha256:c803...02ff"
  },
  "residual_check": { "reprojection_px_rms": 0.41, "threshold_px_rms": 0.8 },
  "signature": "ed25519:MEQCI..."
}
```

```python
import hashlib
import json
from pathlib import Path
from cryptography.exceptions import InvalidSignature
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PublicKey

def verify_calibration(manifest_path: Path, pubkey_bytes: bytes, sig: bytes) -> bool:
    manifest = json.loads(manifest_path.read_text())
    # Verify every file digest listed in the manifest
    for name, digest in manifest["files"].items():
        algo, expected = digest.split(":")
        actual = hashlib.new(algo, (manifest_path.parent / name).read_bytes()).hexdigest()
        if not actual.startswith(expected[:4]) and actual != expected:
            return False
    # Verify the manifest signature (signature field excluded from signed bytes)
    unsigned = {k: v for k, v in manifest.items() if k != "signature"}
    payload = json.dumps(unsigned, sort_keys=True, separators=(",", ":")).encode()
    try:
        Ed25519PublicKey.from_public_bytes(pubkey_bytes).verify(sig, payload)
        return True
    except InvalidSignature:
        return False
```

The digest comparison above is shown abbreviated for readability. In production, compare full digests with a constant-time comparison.

A restored calibration may be *valid but no longer correct*, because mechanical wear, a replaced camera, or a re-seated sensor can invalidate it. After a restore, run a calibration residual check (for example, reprojection error or known-target pose error) against a threshold. Treat a failing result as a trigger for recalibration.

**Maps and zones** (SLAM maps, keep-out zones, speed-limit regions) should be versioned and content-addressed. A corrupt map pushed fleet-wide is a classic fleet-scale incident, so keep the previous N versions and support one-command fleet rollback.

**Configuration** should be declarative and held in version control (GitOps): a desired-state repository is applied by a reconciler. Restoring a robot's configuration then means re-reconciling against the repository rather than restoring a file blob. Backups hold only *local deviations*, such as per-robot overrides.

#### Identity, Secrets, and PKI

- **Device identity** is typically an X.509 certificate with a private key, ideally generated and held in a TPM, secure element, or HSM so the key never leaves hardware. Such keys *cannot be backed up by design*. The recovery path for a lost device identity is **re-provisioning**: authenticate the hardware through an independent trust path (factory-registered certificate, manufacturing enrollment record, or a technician-approved onboarding flow), then issue a fresh certificate.
- Maintain a **logical robot ID** separate from hardware serial and certificate, so a replacement unit can inherit a robot's configuration, fleet group, and history.
- **CA root keys** belong offline in an HSM or vault with documented key ceremonies. Use Shamir secret sharing (a threshold of $k$ out of $n$ shares) so no single person holds the full key, and test recovery of the shares.
- **Fleet secrets** (API tokens, broker credentials) should be rotatable by design. Rotation capability is itself a DR capability, since it is the response to compromise.

---

### Site Layer: Gateways and Edge Autonomy

Sites with unreliable WAN links benefit from a local gateway or edge server:

- **Backup cache and forwarder:** robots back up to the gateway over the local network. The gateway forwards to the cloud when bandwidth allows, with resumable, deduplicated transfers.
- **Artifact mirror:** caches OS images, container images, maps, and models locally so site-wide restores run at LAN speed, not WAN speed.
- **Store-and-forward queues:** buffer telemetry and events during outages.
- **Edge autonomy:** robots and the local fleet manager continue core operations (navigation, task execution, safe-stop behavior) when cloud connectivity is lost. Define the *degraded modes* explicitly: what continues, what pauses, what triggers a safe stop, and how long autonomy is permitted without a cloud heartbeat.
- **Gateway protection:** the gateway holds recovery-critical caches, so it needs its own backup or a documented rebuild procedure from the cloud, and a spare unit for single-point-of-failure sites.

For clusters running at the edge (for example, K3s), include the datastore in backups. K3s offers etcd snapshot commands when running embedded etcd, and different procedures apply when using its default SQLite datastore. Verify against the documentation for your distribution and version.

---

### Backend Layer: Cloud and Data Center Services

#### Relational Databases (Fleet Registry, Missions, Configuration)

Use **base backups plus continuous WAL archiving** for PITR. This gives RPO measured in seconds to minutes and lets you recover to just before an erroneous change.

```ini
# postgresql.conf (WAL-G example; pgBackRest is a common alternative)
wal_level = replica
archive_mode = on
archive_command = 'wal-g wal-push %p'
archive_timeout = 60            # force a WAL switch at least every 60 s
```

```bash
# Environment for WAL-G
export WALG_S3_PREFIX="s3://acme-fleet-backups-use1/pg/fleet-registry"
export AWS_REGION="us-east-1"
export WALG_LIBSODIUM_KEY_PATH=/etc/wal-g/libsodium.key   # client-side encryption

# Nightly full base backup
wal-g backup-push "$PGDATA"

# Retention
wal-g delete retain FULL 7 --confirm

# --- Point-in-time restore (PostgreSQL 12+) ---
wal-g backup-fetch "$PGDATA" LATEST
cat >> "$PGDATA/postgresql.auto.conf" <<'EOF'
restore_command = 'wal-g wal-fetch %f %p'
recovery_target_time = '2026-10-05 14:32:00+00'
recovery_target_action = 'promote'
EOF
touch "$PGDATA/recovery.signal"
pg_ctl -D "$PGDATA" start
```

Managed database services offer automated backups and PITR with their own retention limits and failure semantics. Confirm cross-region and cross-account behavior, and test the restore path, rather than assuming it.

#### Object Storage (Rosbags, Models, Maps, Artifacts)

Enable **versioning**, **cross-region replication**, **lifecycle tiers**, and **Object Lock** for the vault copy. Keep the immutable copy in a *separate account or project* with distinct credentials so a compromised production account cannot erase it.

```hcl
resource "aws_s3_bucket" "vault" {
  bucket              = "acme-fleet-vault-use1"
  object_lock_enabled = true
}

resource "aws_s3_bucket_versioning" "vault" {
  bucket = aws_s3_bucket.vault.id
  versioning_configuration { status = "Enabled" }
}

resource "aws_s3_bucket_object_lock_configuration" "vault" {
  bucket = aws_s3_bucket.vault.id
  rule {
    default_retention {
      mode = "GOVERNANCE"   # use COMPLIANCE only after validating retention; it cannot be shortened
      days = 30
    }
  }
}
```

**Caution:** COMPLIANCE mode retention cannot be shortened or removed by anyone, including the account root, so a misconfigured retention period can create unrecoverable cost. Pilot with GOVERNANCE mode.

#### Kubernetes and Platform State

- **Cluster state:** back up etcd for self-managed clusters (`etcdctl snapshot save`). Managed control planes handle this differently, so review the provider's guarantees.
- **Workload resources and volumes:** tools such as Velero back up Kubernetes objects and trigger volume snapshots on a schedule.
- **Rebuild over restore:** the cluster itself should be reproducible from infrastructure as code, with backups focused on persistent volumes and custom resources.

```yaml
apiVersion: velero.io/v1
kind: Schedule
metadata:
  name: fleet-core-daily
  namespace: velero
spec:
  schedule: "0 2 * * *"
  template:
    includedNamespaces: ["fleet-core"]
    snapshotVolumes: true
    ttl: 720h0m0s
    storageLocation: default
```

#### Messaging, Time-Series, and Derived Stores

- **MQTT/AMQP brokers:** persistent sessions and retained messages are state. Configure broker persistence, and design devices to *republish their current state on reconnect* (device-shadow or desired/reported state patterns) so broker state is reconstructable from the robots themselves.
- **Time-series and log stores:** use tiered retention. Hot data gets frequent snapshots. Cold data lands in object storage in open formats.
- **Derived data** (indexes, caches, dashboards) should be rebuilt from sources. Exclude it from backup unless rebuild time exceeds RTO.

#### Design for Reconstructability

The more backend state that can be re-derived from (a) Git, (b) the robots' own reports, or (c) immutable event logs, the less the DR plan depends on backup freshness. Prefer **event-sourced or append-only records** for fleet history, **declarative desired state** for configuration, and **device-reported actual state** for inventory.

---

### Disaster Recovery Strategies

| Strategy | Description | Typical RTO / RPO range | Relative cost |
| --- | --- | --- | --- |
| **Backup and restore** | Backups in another region. Infrastructure rebuilt from IaC on demand. | Hours to days / minutes to hours | Lowest |
| **Pilot light** | Minimal core (databases replicating, images ready). Compute scaled up on failover. | Tens of minutes to hours / seconds to minutes | Low to moderate |
| **Warm standby** | Scaled-down but running copy of the full stack. Scaled up on failover. | Minutes / seconds | Moderate to high |
| **Multi-site active/active** | Multiple regions serve traffic concurrently. | Near zero / near zero | Highest, plus complexity |

These ranges describe a commonly used spectrum, not guarantees. Actual results depend on architecture, data volume, and rehearsal.

**Selecting a strategy:** assign a strategy *per service*, not per company. A reasonable pattern is warm standby for the fleet command and control plane (robots need it to receive missions), pilot light for analytics and dashboards, and backup-and-restore for historical data lakes. Robots with edge autonomy tolerate a longer control plane RTO than robots that depend on a cloud planner.

#### Recovery Ordering

Recover in dependency order. Starting services before their dependencies creates cascading failures.

1. Identity, PKI, secrets, and KMS
2. Networking, DNS, certificates, and message brokers
3. Databases and object storage
4. Fleet manager, APIs, and authentication services
5. Artifact registry and OTA service
6. Site gateways
7. Robots, in staged waves
8. Analytics, dashboards, and ML pipelines

---

### Fleet-Scale Restore Mechanics

#### Thundering Herd Control

Restoring or reconnecting hundreds of robots simultaneously can overwhelm brokers, registries, and links. Apply:

- **Concurrency limits** (semaphores) at the orchestrator.
- **Jittered exponential backoff** on retries.
- **Wave-based rollout** with a **circuit breaker** that halts further waves if the failure rate crosses a threshold. This mirrors the staged (canary) rollout practice used for software updates.
- **Local mirrors and peer caching** to shift traffic from the WAN to the LAN.

**Example**

```python
import asyncio
import random

async def restore_one(robot_id: str) -> bool:
    # Placeholder: call the fleet API to start the restore and poll until completion.
    await asyncio.sleep(random.uniform(0.1, 0.3))
    return random.random() > 0.05

async def verify_one(robot_id: str) -> bool:
    # Placeholder: checksum validation, calibration residual check, safety-parameter signature check.
    await asyncio.sleep(0.05)
    return random.random() > 0.02

async def restore_with_retry(robot_id: str, sem: asyncio.Semaphore, max_retries: int = 4):
    await asyncio.sleep(random.uniform(0, 5))                    # initial jitter
    for attempt in range(1, max_retries + 1):
        async with sem:                                          # concurrency limit
            try:
                if await restore_one(robot_id):
                    ok = await verify_one(robot_id)
                    return robot_id, "VERIFIED" if ok else "QUARANTINED"
            except Exception:
                pass
        await asyncio.sleep(min(60, 2 ** attempt) + random.random())  # backoff outside the semaphore
    return robot_id, "FAILED"

async def orchestrate(robot_ids, concurrency=20, wave_size=50, max_fail_rate=0.10):
    states = {}
    for start in range(0, len(robot_ids), wave_size):
        wave = robot_ids[start:start + wave_size]
        sem = asyncio.Semaphore(concurrency)
        results = await asyncio.gather(*(restore_with_retry(r, sem) for r in wave))
        states.update(dict(results))
        bad = sum(1 for _, s in results if s != "VERIFIED")
        print(f"wave {start // wave_size + 1}: {len(wave) - bad}/{len(wave)} verified")
        if bad / len(wave) > max_fail_rate:
            print("Circuit breaker tripped; halting further waves")
            break
    return states

if __name__ == "__main__":
    asyncio.run(orchestrate([f"AMR-{i:05d}" for i in range(200)]))
```

**Output**

Illustrative only, since the placeholder functions are randomized:



```
wave 1: 49/50 verified
wave 2: 50/50 verified
wave 3: 47/50 verified
wave 4: 50/50 verified
```

#### Post-Restore Verification Gate and Safety

A restored robot must not resume motion automatically. Place it in a **quarantined or commissioning state** until it passes automated and, where required, human-attested checks:

1. **Integrity:** all restored files match signed manifests and digests.
2. **Version compatibility:** restored data schema matches the running firmware version, or a migration is applied and validated.
3. **Calibration residuals:** sensor and kinematic checks fall within thresholds.
4. **Safety configuration:** safety-rated parameters (speed limits, protective field sizes, zone definitions) match the approved, signed set. Restores must never silently weaken them.
5. **Functional smoke test:** a low-speed, supervised movement or a dry-run in simulation.
6. **State reconciliation:** missions, inventory, and locations are reconciled against the authoritative systems.

Changes to safety-related parameters generally require formal verification and validation under the applicable functional safety standards and site safety procedures. Consult your safety engineers and the standards that apply to your machine and region.

#### Hardware Replacement and Identity Migration

```mermaid
sequenceDiagram
    participant Tech as Technician
    participant FM as Fleet Manager
    participant R as Replacement Robot
    participant BK as Backup Store
    Tech->>FM: Register new serial, link to logical robot ID
    FM->>R: Provision identity and base image
    R->>FM: Request restore plan
    FM->>BK: Resolve latest verified snapshot
    BK-->>R: Stream encrypted data, resumable
    R->>R: Verify checksums and signatures
    R->>FM: Report restore result
    FM->>Tech: Prompt for commissioning checks
    Tech->>R: Run calibration verification
    R->>FM: Report ready
```

Hardware-bound data, such as encoder offsets and sensor extrinsics, usually should *not* be copied from the failed unit to a replacement. The replacement has different mechanics. Restore logical configuration (zones, mission profiles, parameters) and recalibrate hardware-bound values.

---

### Securing the Backup System

Backups concentrate sensitive data and are a prime target. Ransomware operators routinely try to destroy backups first.

- **Encryption in transit and at rest**, preferably *client-side* so storage operators cannot read data. Keep encryption keys separate from the data and back them up independently, because a lost key means unrecoverable backups.
- **Append-only credentials on robots.** A compromised robot should be able to add snapshots but not delete or overwrite them.
- **Separation of duties.** Different identities for writing backups, managing retention, and administering the vault. Require multi-person approval for destructive actions on the vault tier.
- **Immutability.** Object Lock or equivalent for at least one copy, plus an offline or logically air-gapped copy.
- **Isolated failure domain.** The vault lives in a separate account or project with separate identity federation, so a compromised primary cloud admin cannot reach it.
- **Backup of the backup system itself.** Catalogs, repository passwords, IaC state, and runbooks must be recoverable when the primary environment is gone, so store a copy of runbooks outside the infrastructure they describe.
- **Anomaly detection.** Alert on sudden changes in backup size, deduplication ratio, or deletion API calls. These can indicate encryption or tampering.

---

### Disaster Scenarios and Runbooks

| Scenario | Detection | Primary recovery mechanism | Notes |
| --- | --- | --- | --- |
| Single robot storage failure | Health telemetry, boot failure | Replace storage, reflash, restore `/data` | Per-robot, low blast radius |
| Bad OTA update | Canary health metrics, boot-loop rate | Halt rollout, automatic slot rollback, pause campaign | Check persistent data migration effects |
| Corrupt map or config push | Localization errors, navigation faults | Fleet-wide rollback to prior versioned artifact | Requires retained versions |
| Site network outage | Heartbeat loss | Edge autonomy, gateway cache, store-and-forward | Define safe degraded mode |
| Cloud region outage | Provider status, synthetic probes | DR region failover per strategy | Rehearse DNS and broker repointing |
| Accidental deletion | User report, audit log | Object versioning, PITR | RPO bounded by log continuity |
| Ransomware or malicious insider | Anomaly alerts, integrity failures | Restore from immutable copy, rotate credentials | Isolate before restoring |
| CA or signing key compromise | Security alert | Revoke, rotate, re-provision identities | Needs offline root and tested ceremony |
| Fleet-wide firmware defect | Telemetry, incident reports | Roll back, fix forward, staged recovery | Recovery path must not depend on the broken firmware |

#### Runbook: Bad Update Halting a Portion of the Fleet

1. **Declare the incident** and assign an incident commander and communications lead.
2. **Halt the campaign.** Pause the rollout in the update service so no further robots receive the release.
3. **Assess blast radius.** Identify affected robots and the failure mode (boot failure versus runtime fault).
4. **Stabilize.** Allow automatic slot rollback for boot failures. For runtime faults, trigger a managed rollback to the previous release and move affected robots to a safe stop.
5. **Protect data.** Snapshot `/data` on affected robots before rollback if schema migrations ran.
6. **Verify.** Run the verification gate on rolled-back robots, then re-enable in waves.
7. **Review.** Conduct a blameless postmortem and update canary criteria and rollback tests.

#### Runbook: Primary Region Loss

1. Confirm the outage scope and declare the DR event.
2. Freeze deployments and configuration changes.
3. Promote the standby database (or perform PITR restore into the DR region). Record the last replicated transaction for RPO accounting.
4. Bring up dependency layers in order: identity and secrets, broker, API services, OTA service.
5. Repoint DNS, brokers, and certificates. Use short DNS TTLs prepared in advance.
6. Allow robots to reconnect with jittered backoff. Watch broker and API saturation.
7. Reconcile mission and inventory state against the authoritative systems and robot-reported state.
8. Plan the failback with the same care as the failover, since replication direction and divergent writes need resolution.

#### Runbook: Credential or CA Compromise

1. Isolate: revoke affected credentials and rotate secrets.
2. Preserve evidence: forensic copies of logs and affected hosts.
3. Restore the CA hierarchy from the offline root (key ceremony with threshold shares). Issue new intermediates.
4. Re-provision robot identities in waves, using the hardware-rooted trust path.
5. Rebuild or verify backup repositories. Treat any backup taken after the suspected compromise date as potentially tainted until validated.

---

### Testing and Verification

Backups fail silently. Test continuously at escalating depth.

| Level | What it proves | Example | Illustrative cadence |
| --- | --- | --- | --- |
| Job monitoring | Backups ran | Last-success timestamp per robot, per DB | Continuous |
| Integrity checks | Data is intact | `restic check` subsets, checksum validation, manifest signature checks | Daily to weekly |
| Automated restore test | Data is usable | Restore a random sample of robots or databases into a sandbox and run smoke tests | Weekly to monthly |
| Lab robot drill | Whole device recovery works | Wipe a lab robot and rebuild it from nothing, then time it | Quarterly |
| Game day | People and process work | Simulated region loss with timed runbook execution | Semiannually |
| Chaos experiments | Resilience under fault | Kill the broker, sever a site WAN link, corrupt a map in staging | Ongoing |

Cadences are illustrative starting points. Derive yours from risk and change rate.

**Measure what matters:**

- Backup freshness: fraction of robots whose last good backup is younger than the RPO target.
- Restore success rate and restore time (p50, p95), compared with RTO.
- Time to detect an incident.
- Verification-gate pass rate after restore.
- Cost per recovered robot or per recovered TB.

Record results from every drill. Where measured RTO exceeds the target, treat the gap as a defect to fix.

---

### Monitoring and Alerting

```yaml
groups:
  - name: backup-slo
    rules:
      - alert: RobotBackupStale
        expr: time() - robot_backup_last_success_timestamp_seconds > 2 * 86400
        for: 30m
        labels:
          severity: warning
        annotations:
          summary: "Robot {{ $labels.robot_id }} has had no good backup for 48h"

      - alert: FleetBackupCoverageLow
        expr: |
          count((time() - robot_backup_last_success_timestamp_seconds) < 86400)
            / count(robot_backup_last_success_timestamp_seconds) < 0.95
        for: 1h
        labels:
          severity: critical
        annotations:
          summary: "Under 95% of reporting robots have a backup newer than 24h"
```

**Caveat:** robots that stop reporting disappear from the metric, so the ratio can look healthy while a segment is silent. Compute coverage against an authoritative inventory (the fleet registry) as the denominator, and add a "dead man's switch" that alerts when the backup metric pipeline itself goes quiet.

---

### Governance: Retention, Privacy, and Compliance

- **Retention policy** per tier: how long to keep daily, weekly, and monthly points, driven by operational need, audit requirements, and storage cost.
- **Personal data:** cameras and microphones may capture people. Classify these datasets, minimize retention, and apply access controls. Immutable retention can conflict with deletion obligations (for example, erasure requests under data protection laws). A common mitigation is **crypto-shredding**, where data is encrypted with scoped keys that are destroyed to render it unreadable. Confirm approach with legal counsel.
- **Data residency:** replication to another region may violate residency requirements. Check before choosing a DR region.
- **Auditability:** log backup, restore, and deletion operations, and retain logs outside the system being audited.
- **Cost control:** use lifecycle tiering, deduplication, and compression. Avoid backing up what is cheaper to regenerate.

---

### The DR Plan Document

A usable plan is short enough to follow under stress. Include:

1. **Scope and service catalog** with tiers, owners, and RPO/RTO per service.
2. **Roles:** incident commander, technical leads, communications lead, safety officer, vendor contacts, and escalation paths with out-of-band contact methods.
3. **Declaration criteria:** what qualifies as a disaster and who may declare one.
4. **Dependency map and recovery order.**
5. **Runbooks** per scenario with exact commands, access methods, and expected durations.
6. **Break-glass access:** how to authenticate when the primary identity provider is down.
7. **Communication templates** for customers, operators on the floor, and regulators.
8. **Verification and return-to-service criteria**, including safety sign-off.
9. **Contact and vendor list, and offline copies** of the plan stored outside the infrastructure it protects.
10. **Review schedule** and change log, updated after every drill and every significant architecture change.

---

### Common Pitfalls

- **Backing up everything equally.** Large low-value data crowds out small critical data and inflates restore time.
- **Confusing replication or RAID with backup.** Both propagate corruption and deletion.
- **No restore testing.** Backup jobs report success while the data is unusable (wrong paths, missing keys, inconsistent database copies).
- **Lost encryption keys or repository passwords.** The backups exist but are unreadable.
- **Robot credentials that can delete backups.** One compromised robot erases its own history, or the whole repository.
- **Restoring stale mission state without reconciliation.** Causes duplicate or contradictory physical operations.
- **Copying hardware-bound calibration to replacement hardware.** Produces subtly wrong kinematics.
- **Restore path that depends on the failed system.** For example, the recovery tool lives in the registry that is down, or the runbook is stored in the wiki hosted on the failed cluster.
- **Unthrottled fleet restore.** Self-inflicted outage from broker and WAN saturation.
- **Migration without a rollback path.** A/B rollback restores software but not a schema that moved forward.
- **Ignoring flash wear.** Heavy staging or frequent snapshots on eMMC and SD media shorten device life.
- **Single-person knowledge.** Key ceremonies and procedures that only one engineer understands.

---

### Implementation Checklist

- [ ] Assets inventoried and classified into tiers with owners.
- [ ] RPO and RTO defined per service, validated against MTD.
- [ ] Robots use separated partitions: read-only A/B root, dedicated `/data`, recovery path.
- [ ] Application-consistent export steps for databases and parameters.
- [ ] Off-device encrypted, deduplicated, bandwidth-limited backups with jittered schedules.
- [ ] Append-only agent credentials. Retention and pruning performed server-side.
- [ ] At least one immutable or offline copy in a separate failure domain.
- [ ] Backend DBs have PITR. Object storage has versioning and replication.
- [ ] Infrastructure and configuration as code, reproducible in a second region.
- [ ] Calibration, maps, and safety parameters versioned, signed, and verifiable.
- [ ] Offline CA root, tested key ceremony, and a hardware-rooted re-provisioning path.
- [ ] Edge autonomy defined and tested for WAN and cloud loss.
- [ ] Staged restore orchestration with concurrency limits and a circuit breaker.
- [ ] Verification gate and safety sign-off before motion resumes.
- [ ] Monitoring of backup freshness against an authoritative inventory.
- [ ] Scheduled restore tests, lab drills, and game days with recorded results.
- [ ] DR plan stored out-of-band, reviewed after every drill and architecture change.

**Conclusion**

Effective backup and disaster recovery for a robot fleet comes from deliberate separation and rehearsal. Reproducible components (images, containers, configuration) are rebuilt from source. Irreplaceable state (calibration, maps, identity, fleet registry) is backed up frequently, signed, verified, and stored in independent failure domains with at least one immutable copy. Recovery is orchestrated, throttled, and gated by safety verification rather than treated as a file-copy task. Targets expressed as RPO and RTO give the work measurable goals, and regular restore drills turn those targets from assumptions into evidence.

**Related Topics**

- Staged (canary) rollouts and automated rollback criteria for OTA updates
- A/B partition schemes, bootloader fallback, and recovery partitions (Mender, RAUC, SWUpdate, OSTree)
- Secure boot, TPM-based device identity, and zero-touch provisioning
- PKI operations: key ceremonies, certificate rotation, and revocation at fleet scale
- GitOps and declarative fleet configuration management
- Edge computing resilience: store-and-forward, degraded-mode design, and local clusters
- Database PITR tooling: WAL-G, pgBackRest, and managed-service backups
- Kubernetes backup and restore: etcd snapshots and Velero
- Immutable storage, ransomware resilience, and air-gapped vaults
- Chaos engineering and game-day design for robotics fleets
- Observability: SLOs, SLIs, and alerting for fleet health
- Functional safety considerations for restoring and validating safety parameters
- Data governance for sensor data: privacy, retention, and crypto-shredding