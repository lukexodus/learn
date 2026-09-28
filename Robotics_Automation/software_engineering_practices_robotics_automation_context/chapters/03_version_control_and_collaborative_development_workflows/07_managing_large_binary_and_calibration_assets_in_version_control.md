## Managing Large Binary and Calibration Assets in Version Control

### Overview

Robotics repositories accumulate large binary assets—firmware images, ML model weights, point-cloud maps, rosbag recordings, CAD exports, and per-device calibration data—that don't fit the assumptions native version control systems (Git in particular) were designed around. Git computes diffs and stores full history for every version of every file; for large binaries this leads to bloated repository size, slow clone/fetch times, and unusable diffs. Managing these assets correctly requires deliberate tooling choices and workflow discipline distinct from source-code versioning.

### Why Naive Git Storage Fails for Binary Assets

**Key Points**

- Git's delta compression is effective for text but largely ineffective for binary formats (compiled firmware images, compressed model weights)—each version is often stored close to its full size.
- Repository size grows unboundedly as binaries accumulate across history, even if old versions are never checked out again.
- Diffing binary files provides no meaningful review information ("Binary files differ" is the extent of feedback), undermining code review workflows.
- Clone time for new team members or CI runners scales with total historical binary volume, not just current tree size—directly slowing onboarding and pipeline cold-starts.

### Git LFS (Large File Storage)

**Git LFS** is the most widely adopted solution for keeping large files versioned alongside source without bloating the core Git object store. It replaces large files with lightweight pointer files in the Git history, storing actual content in a separate LFS store.

**Setup example**

```bash
git lfs install
git lfs track "*.bin"
git lfs track "*.onnx"
git lfs track "calibration/**/*.yaml.gz"
git add .gitattributes
git commit -m "Configure LFS tracking for firmware binaries and calibration archives"
```

**What a tracked file looks like in Git history**



```
version https://git-lfs.github.com/spec/v1
oid sha256:9f86d081884c7d659a2feaa0c55ad015a3bf4f1b2b0b822cd15d6c15b0f00a08
size 45231616
```

**Key Points**

- Only the pointer (a few hundred bytes) is stored in Git's own history; the binary content lives in the LFS store, fetched on demand.
- `git lfs fetch`/`git lfs pull` retrieve actual content; a shallow/partial clone can skip historical binary versions entirely, dramatically reducing clone time.
- LFS storage is typically billed/limited separately from repository hosting (GitHub, GitLab, etc.), so bandwidth and storage quotas need monitoring for large robotics datasets.

**Limitations**

- LFS still stores every tracked version historically unless explicitly pruned—repository LFS storage grows over time just as raw Git storage would, just in a separate store.
- Not ideal for very large datasets (multi-GB rosbags, large point-cloud maps) where a dedicated data/artifact store is a better fit than LFS.

### Dedicated Artifact/Data Stores

For firmware binaries, model weights, and especially large recorded datasets (rosbags, camera/LIDAR captures), many robotics teams separate "code" version control (Git) from "data/artifact" version control (a purpose-built system):

- **Artifact repositories** (Artifactory, Nexus, S3-backed buckets): store compiled firmware images and release binaries, referenced from the source repo by version tag and checksum rather than being committed directly.
- **DVC (Data Version Control)**: Git-integrated tool designed specifically for ML datasets and model weights; tracks large files via lightweight `.dvc` metadata files committed to Git, with actual data in cloud storage (S3, GCS, Azure Blob) or a local/remote cache.
- **Bag file management tools** (e.g., `rosbag` storage conventions, or MCAP-based pipelines with cloud object storage): rosbags used for replay/testing are typically stored outside Git entirely, indexed by metadata (timestamp, robot ID, scenario tags) in a separate catalog or database.

**Example DVC workflow**

```bash
dvc init
dvc add models/grasp_detector_v3.onnx
git add models/grasp_detector_v3.onnx.dvc .gitignore
git commit -m "Track grasp detector model v3 via DVC"
dvc push   # uploads actual binary to configured remote storage
```

```mermaid
graph LR
    A[Source Repo - Git] -->|.dvc pointer file| B[DVC Metadata]
    B -->|dvc pull/push| C[Remote Storage: S3/GCS]
    A -->|LFS pointer| D[Git LFS Store]
    A -->|version tag + checksum| E[Artifact Repo: Artifactory/Nexus]
```

### Calibration Data: A Special Case

Calibration/configuration assets differ from firmware or ML model binaries in an important way: they are frequently **per-device**, not per-release. A naive approach of committing all robots' calibration files into one shared repository creates several problems:

- Calibration for `robot-0042` changing shouldn't trigger review/merge activity relevant to `robot-0017`'s history.
- Recalibration events happen on a device-specific cadence (after maintenance, sensor replacement), decoupled from software release cycles.
- Sensitive site-specific calibration (e.g., deployment-specific extrinsics) may need different access control than the shared source tree.

**Common patterns**

- **Per-device calibration store separate from source repo**: a dedicated small repository (or database/object-store entry) per robot or per fleet, referenced by device serial number, versioned independently of software releases.
- **Schema-versioned calibration files**: each calibration file embeds a schema version so loaders can detect and reject stale/incompatible formats (see the versioning bundle approach used for firmware/software/config triads).
- **Immutable calibration snapshots tied to telemetry**: when a robot reports a fault, its telemetry payload includes a reference (hash or version ID) to the exact calibration snapshot active at the time, enabling later reproduction of the fault condition.

**Example calibration reference in fault telemetry**

```json
{
  "robot_id": "RBT-0042",
  "fault_code": "IMU_DRIFT_EXCEEDED",
  "active_calibration_ref": "cal-store://RBT-0042/2024-05-14T08:00:00Z/sha256:7a3f...",
  "software_bundle_version": "3.4.0"
}
```

### Repository Hygiene Practices

- **`.gitattributes`-driven enforcement**: configure LFS tracking patterns broadly enough to catch new binary file types by extension, and enforce via a pre-commit hook or CI check that rejects large files committed outside LFS/DVC tracking.
- **Periodic history rewriting for legacy bloat**: for repositories that accumulated binaries in raw Git history before adopting LFS/DVC, tools like `git filter-repo` (preferred over the deprecated `BFG`/`filter-branch` in most current guidance) can retroactively strip large blobs from history—this is a disruptive, coordinated operation requiring all collaborators to re-clone.
- **Retention and pruning policy**: define how many historical binary versions must be retained (often driven by certification/audit requirements for firmware images) versus which can be pruned from LFS/artifact storage to control cost.
- **CI enforcement of tracking rules**:

```yaml
# Example CI check (conceptual)
- name: Reject untracked large files
  run: |
    git lfs ls-files > /tmp/lfs_tracked.txt
    find . -type f -size +5M ! -path "./.git/*" | while read f; do
      grep -qF "$f" /tmp/lfs_tracked.txt || (echo "Untracked large file: $f" && exit 1)
    done
```

### Decision Guide

| Asset Type | Typical Approach |
| --- | --- |
| Compiled firmware binaries (small, versioned per release) | Git LFS or artifact repo (Artifactory/Nexus) with checksum reference |
| ML model weights | DVC or Git LFS, depending on team's existing ML tooling |
| Rosbags / large sensor recordings | Dedicated object storage + metadata catalog, generally outside Git entirely |
| Per-device calibration data | Separate per-device store or database, schema-versioned, referenced (not embedded) from main repo |
| CAD/hardware description exports | Git LFS if versioned alongside firmware source; PDM/PLM system if managed by a separate hardware team |

### Common Anti-Patterns

- **Committing multi-gigabyte rosbags directly into the main source repository**, causing clone times to balloon for every contributor regardless of whether they need that data.
- **Mixing per-device calibration commits into the shared software repo's history**, creating noisy, largely irrelevant commit traffic and merge conflicts between unrelated robots' recalibration events.
- **No pruning strategy for LFS/DVC remotes**, leading to unbounded storage cost growth as every historical model/firmware version accumulates indefinitely.
- **Treating a `.dvc` or LFS pointer file as equivalent to having the data**—CI or deployment scripts that assume the actual binary is present without an explicit `pull`/`fetch` step will fail confusingly.

**Conclusion**

Large binary and calibration assets in robotics codebases need handling distinct from source code: Git LFS addresses moderate-sized versioned binaries (firmware, models) reasonably well, dedicated data-versioning tools like DVC or artifact repositories suit large or frequently-changing datasets better, and per-device calibration data generally warrants its own storage and versioning scheme entirely separate from the shared software repository. [Inference] The right combination of these tools is typically driven by fleet size, dataset volume, and existing ML/data infrastructure rather than a single correct architecture applicable to all robotics organizations.

**Related Topics**

- Versioning Firmware, Software, and Configuration Together
- DVC and MLOps pipelines for robotics perception models
- `git filter-repo` for retroactive repository history cleanup
- MCAP and rosbag data management at fleet scale
- Branching Strategies for Hardware-Coupled Codebases
- Access control and data governance for per-device calibration records