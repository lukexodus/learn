## Dataset Management and Versioning


In a robotics system, a dataset is a recorded history of interactions between an embodied agent and its environment. It holds camera frames, depth and LiDAR scans, joint states, force/torque readings, commands, and the human or automatic annotations attached to them. A **world model** is a learned model that predicts how the environment's state or observations evolve given the robot's actions, for example $\hat{o}_{t+1} = f_\theta(o_{\le t}, a_{\le t})$. Such a model can only represent the physics, scenes, and failure modes present in its training data. The dataset therefore functions as source code for the learned system and deserves the same discipline as source code: version control, review, testing, provenance, and reproducible builds.

A trained artifact is a function of its data, code, configuration, and randomness:

$$\theta = \mathcal{T}\left(\mathcal{D}_v,\ c,\ \xi\right)$$

Here $\mathcal{D}_v$ is the dataset at version $v$, $c$ is the code and configuration, and $\xi$ is the random seed. If $\mathcal{D}_v$ cannot be reconstructed exactly, the result cannot be reproduced, audited, or debugged.

**Key Points**

- Treat raw robot logs as immutable. Every derived dataset is a reproducible function of raw data plus a versioned transformation.
- Version the **manifest** (which episodes, which labels, which transforms), not only the bytes.
- Use content addressing (hashes) for integrity, deduplication, and cheap snapshots.
- Define train/validation/test splits deterministically at the group level (scene, site, day), and freeze evaluation sets.
- Tie every trained model to an exact dataset version, split definition, and normalization statistics.
- Record provenance (robot, calibration, software, operator, environment) as first-class metadata.
- Plan for scale, privacy, retention, and deletion from the start. Raw robotics data is large and often contains personal data.

---

### What Makes Robotics Data Hard to Manage

| Property | Consequence | Management implication |
| --- | --- | --- |
| Multimodal, high bandwidth | Terabytes per day per fleet | Tiered storage, selective logging, compression-aware formats |
| Asynchronous sensors | Streams have different rates and clocks | Store raw timestamps; version the alignment algorithm |
| Embodiment and calibration dependence | Data is only meaningful with the right kinematics and intrinsics/extrinsics | Store URDF/calibration hashes with each episode |
| Episodic temporal structure | Frames inside an episode are highly correlated | Split by group, not by frame; sample by episode |
| Long-tail events | Rare failures matter most | Retain failure episodes; tag and index events |
| Mixed real and simulated data | Different noise, fidelity, and labels | Tag the source; record simulator version, seeds, randomization |
| Privacy exposure | Faces, voices, and homes may be captured | Versioned anonymization, access control, retention policy |
| Label and taxonomy drift | Task definitions change over time | Treat labels as a separate versioned layer |

#### Data Rate Examples

| Source | Assumption | Approximate rate |
| --- | --- | --- |
| RGB camera, uncompressed | 1920×1080, 3 bytes/pixel, 30 fps | $1920 \times 1080 \times 3 \times 30 \approx 186.6$ MB/s |
| RGB camera, H.264 | about 8 Mbit/s (varies with settings) | about 1 MB/s |
| 3D LiDAR | 1.3 M points/s, 16 bytes/point | about 20.8 MB/s |
| Joint state | 7 DoF × (position, velocity, effort) × 8 bytes × 1 kHz | 168 KB/s |

**Fleet-scale estimate (illustrative assumptions):** at roughly 15 MB/s per robot after compression and 8 hours of operation per day, one robot produces $15 \times 28{,}800 \approx 432$ GB/day. Fifty robots produce about 21.6 TB/day. Storing everything forever is rarely viable, which makes retention policy, event-triggered logging, and tiered storage core architectural concerns.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Episode** | One contiguous recording or rollout, such as a single pick-and-place attempt. |
| **Step / frame** | One time-indexed sample inside an episode. |
| **Shard** | A physical file or object that holds a group of episodes or steps for efficient loading. |
| **Manifest** | A machine-readable list of the exact objects (with hashes) and metadata that define a dataset version. |
| **Snapshot / commit** | An immutable, addressable state of a dataset. |
| **Tag** | A human-readable pointer to a snapshot (for example `v2.1.0`). |
| **Content-addressable storage (CAS)** | Storage where an object's identifier is a hash of its bytes. |
| **Lineage / provenance** | The recorded chain of inputs, code, and parameters that produced a dataset. |
| **Split** | A partition into train, validation, and test subsets. |
| **Schema** | The declared structure, types, units, and frames of the data. |
| **Derived cache** | Precomputed artifacts (resized frames, latent tokens) that depend on both raw data and a processing version. |

---

### Layered Data Architecture

A layered ("medallion"-style) layout separates mutability and retention concerns.

| Zone | Content | Mutability | Typical versioning mechanism |
| --- | --- | --- | --- |
| **Raw** | Original logs (MCAP/ROS 2 bags, videos, sensor dumps) | Append-only, immutable | Content hashes, object-store versioning |
| **Standardized** | Decoded, time-aligned, unit-normalized episodes | Rebuilt by pipeline | Pipeline version plus input hashes |
| **Curated** | Filtered, labeled, split, training-ready data | New version per change | Manifest plus tags (DVC, lakeFS, table snapshots) |
| **Derived caches** | Latents, tokenized frames, resized video | Disposable, regenerable | Cache key from input hash and processor version |
| **Evaluation** | Frozen benchmark episodes and scenarios | Frozen | Separate lineage, strict review to change |

(svg_diagram) The following architecture shows the flywheel from capture to deployment and back to targeted collection.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 850 400" width="100%" role="img" aria-label="Dataset management data flywheel architecture">
<title>Dataset Management Data Flywheel Architecture (svg_diagram)</title>
<rect x="0" y="0" width="850" height="400" fill="#ffffff" />
<text x="425" y="28" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Dataset Management Data Flywheel (svg_diagram)</text>
<rect x="20" y="50" width="130" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="85" y="81" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge Logger</text>
<text x="85" y="101" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">MCAP + checksums</text>
<rect x="190" y="50" width="130" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="255" y="81" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ingestion Gateway</text>
<text x="255" y="101" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">resumable upload</text>
<rect x="360" y="50" width="130" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="425" y="81" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Raw Zone</text>
<text x="425" y="101" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">immutable objects</text>
<rect x="530" y="50" width="130" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="595" y="81" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Validate + ETL</text>
<text x="595" y="101" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">quality gates</text>
<rect x="700" y="50" width="130" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="765" y="81" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Dataset Registry</text>
<text x="765" y="101" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">versions + manifests</text>
<line x1="150" y1="85" x2="188" y2="85" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="320" y1="85" x2="358" y2="85" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="490" y1="85" x2="528" y2="85" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="660" y1="85" x2="698" y2="85" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="765" y1="120" x2="765" y2="218" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<rect x="700" y="220" width="130" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="765" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Training</text>
<text x="765" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">world model + policy</text>
<rect x="530" y="220" width="130" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="595" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Evaluation</text>
<text x="595" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">frozen benchmarks</text>
<rect x="360" y="220" width="130" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="425" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Deployment</text>
<text x="425" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">model release</text>
<rect x="190" y="220" width="130" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="255" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Failure Triage</text>
<text x="255" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">fleet telemetry</text>
<rect x="20" y="220" width="130" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="85" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Collection Policy</text>
<text x="85" y="271" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">triggers + targets</text>
<line x1="700" y1="255" x2="662" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="530" y1="255" x2="492" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="360" y1="255" x2="322" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="190" y1="255" x2="152" y2="255" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<line x1="85" y1="220" x2="85" y2="122" stroke="#37474f" stroke-width="2" marker-end="url(#ah)" />
<rect x="20" y="325" width="810" height="50" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="425" y="355" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Cross-cutting: Metadata Catalog · Lineage Store · Access Control · Retention and Deletion Policy</text>
</svg>

---

### Dataset Lifecycle

```mermaid
flowchart LR
    A["Capture<br/>robot or simulator"] --> B["Ingest<br/>checksum and upload"]
    B --> C[("Raw zone<br/>immutable")]
    C --> D["Validate<br/>schema and quality gates"]
    D -->|pass| E["Standardize<br/>align and convert"]
    D -->|fail| Q["Quarantine<br/>and report"]
    E --> F["Curate<br/>filter, label, split"]
    F --> G["Version<br/>manifest and tag"]
    G --> H["Train<br/>world model or policy"]
    H --> I["Evaluate<br/>frozen benchmarks"]
    I --> J["Deploy"]
    J --> K["Fleet telemetry<br/>and failure triage"]
    K --> A
```

Each arrow should be an automated, logged, idempotent step. Re-running a step with identical inputs and parameters must produce an identical (or provably equivalent) output.

---

### Storage Formats and Containers

No single format fits every layer. Raw logs favor append-friendly, self-describing containers. Training data favors random access and efficient parallel reads.

| Format | Strengths | Weaknesses | Typical role |
| --- | --- | --- | --- |
| **ROS 2 bag (rosbag2)** with SQLite3 or MCAP storage plugins | Native to ROS 2, preserves topics and message types | SQLite storage is less suited to cloud streaming; tooling varies by distribution | Raw capture |
| **MCAP** | Chunked, indexed, schema-embedded, supports zstd/lz4 compression, works over object storage, ROS-independent | Needs a reader library per language | Raw and standardized logs |
| **HDF5** | Hierarchical arrays, popular in imitation learning | Poor concurrent write/cloud access, single-file corruption risk | Small to medium episode sets |
| **Zarr** | Chunked N-d arrays, cloud-native, parallel reads | Many small objects if chunks are poorly sized | Large array data |
| **Parquet / Arrow** | Columnar, compressible, excellent for tabular state/action data | Not suited to raw video or point clouds | Episode tables, indexes |
| **MP4/AV1/H.264 video files** | Large reduction in image storage | Lossy; random access depends on keyframe interval; decode cost | Camera streams |
| **WebDataset (tar shards)** | Sequential streaming, simple | Poor random access | Large-scale streaming training |
| **TFRecord / RLDS (via TFDS)** | Standard step/episode schema for RL and imitation | TensorFlow-centric tooling | Cross-embodiment sharing |
| **LeRobotDataset** | Parquet for state/action plus MP4 video plus JSON metadata, hosted on a git-based hub | Layout changed across format versions [version-dependent] | Imitation learning datasets |
| **Lance / Delta Lake / Iceberg tables** | Table snapshots, time travel, schema evolution | Need a table engine or library | Indexes, metadata, columnar datasets |

#### The Pointer-Table Pattern

A robust architecture separates bulk binary objects from versioned metadata:

- **Blob store:** large immutable objects (MCAP files, MP4 files) keyed by content hash.
- **Metadata tables:** Parquet or table-format records that point to blobs by hash, URI, and optional byte or time range.

```text
episodes (table, versioned with snapshots)
  episode_id        string      -- stable unique ID
  blob_sha256       string      -- content address of the log
  blob_uri          string      -- s3://.../sha256/ab/cd/<hash>.mcap
  t_start_ns        int64
  t_end_ns          int64
  robot_id          string
  embodiment        string
  calibration_hash  string
  task_label        string
  success           bool
  split_group       string      -- e.g. "site03:2026-10-12"
```

Because new dataset versions mostly add or relabel rows rather than rewriting blobs, versioning costs only metadata plus genuinely new bytes.

#### Practical MCAP/ROS 2 Commands

```bash
# Record selected topics into MCAP storage
ros2 bag record -s mcap -o run_0001 /camera/image_raw /joint_states /tf

# Inspect a bag or an MCAP file
ros2 bag info run_0001
mcap info run_0001/run_0001_0.mcap

# Check structural integrity of an MCAP file
mcap doctor run_0001/run_0001_0.mcap
```

[Version-dependent] Default storage plugins and CLI flags differ between ROS 2 distributions and `mcap` CLI releases. Verify against the installed versions.

#### Video Storage Trade-offs

Compressed video is typically the dominant storage saver for image streams, but it affects training:

- **Keyframe interval (GOP size):** long intervals compress better but make random frame access costlier, since the decoder must start at the preceding keyframe.
- **Lossy artifacts:** a world model trained on compressed frames may learn compression artifacts. Record the codec, bitrate, and encoder version in metadata, and keep decode settings consistent between training and deployment.
- **Frame-accurate timestamps:** store explicit per-frame timestamps rather than assuming a constant frame rate.

---

### Metadata, Schema, and Provenance

#### Episode-Level Metadata

Every episode should carry enough context to be interpreted years later:

```yaml
episode_id: ep_2026-10-12_site03_000417
dataset_family: pickplace-tabletop
robot:
  id: arm-07
  embodiment: 7dof-franka-like-arm        # descriptive tag
  urdf_sha256: 4be1...c90
  firmware: 3.2.1
  controller_git_sha: a1f09c2
calibration:
  camera_wrist_intrinsics_id: cal-2026-10-01-wrist
  hand_eye_extrinsics_id: cal-2026-10-01-he
  valid_from: 2026-10-01T00:00:00Z
sensors:
  - {name: wrist_cam, type: rgb, rate_hz: 30, codec: h264}
  - {name: base_cam,  type: rgb, rate_hz: 30, codec: h264}
  - {name: joint_state, type: joint, rate_hz: 500}
collection:
  mode: teleoperation                      # teleoperation | autonomous | scripted | simulation
  operator_id: op_14
  site: site03
  start_utc: 2026-10-12T05:21:09Z
task:
  instruction: "put the red cube in the bowl"
  success: true
  failure_mode: null
frames:
  convention: "REP-103 (x forward, y left, z up)"
  time_base: "CLOCK_REALTIME, PTP-synchronized"
```

#### Datasheets and Dataset Cards

Maintain a human-readable dataset card for every dataset family. It should state the motivation, collection protocol, covered environments and embodiments, known biases and gaps, label definitions, intended and out-of-scope uses, consent and licensing terms, and the maintenance plan. This follows the "datasheets for datasets" documentation practice.

#### Schema Evolution Rules

| Change | Backward compatible? | Recommended action |
| --- | --- | --- |
| Add an optional column or topic | Yes | Minor version |
| Rename a field | No | Major version, keep an alias for a transition period |
| Change units or frame convention | No (silent corruption risk) | Major version, add a validation check |
| Change dtype precision | Possibly | Treat as major unless proven benign |
| Remove a modality | No | Major version |

Units and coordinate frames deserve explicit schema fields. A meters-versus-millimeters mismatch rarely raises an error and instead quietly degrades the model.

---

### Versioning Strategies

#### 1. Immutable Snapshots (Copy)

Each version is a full copy. This is simple and robust but wastes storage at scale.

#### 2. Content-Addressed Pointers (DVC, git-annex)

Large files are stored in a cache or remote keyed by hash. Git tracks small pointer files. Branching, tagging, and diffing use ordinary Git.

#### 3. Git-like Branching over Object Storage (lakeFS)

A versioning layer over an object store provides branches, commits, merges, and tags without copying data (metadata-level copy-on-write).

#### 4. Table-Format Time Travel (Delta Lake, Iceberg, Lance)

Tabular and columnar data gets snapshot isolation, atomic commits, schema evolution, and queries "as of" a version or timestamp.

#### 5. Manifest-Based Versioning

A dataset version is a manifest listing episode IDs, hashes, labels, and filters. Bytes live in a shared CAS, and the manifest is committed to Git. This is tool-agnostic and works well with the pointer-table pattern.

| Strategy | Storage overhead | Branching | Best for |
| --- | --- | --- | --- |
| Full snapshot | High | Manual | Tiny datasets, audits |
| DVC / git-annex | Low (deduplicated) | Git branches | Research teams, pipelines tied to Git |
| lakeFS | Low | Native, atomic | Large object-store datasets, multi-team ingestion |
| Table formats | Low | Limited or tag-based | Tabular/columnar episode indexes |
| Manifest + CAS | Lowest | Via Git | Custom platforms, cross-tool portability |

#### Content Addressing and Merkle Roots

An object's identifier is a cryptographic hash of its bytes, for example SHA-256. A dataset version can be summarized by a Merkle root over its episodes:

$$h_{\text{leaf}}(e) = H\left(\text{id}(e)\,\Vert\,H(\text{bytes}(e))\right)$$



$$h_{\text{parent}} = H\left(h_{\text{left}}\,\Vert\,h_{\text{right}}\right), \qquad V_{\text{root}} = h_{\text{root}}$$

Here $\Vert$ denotes concatenation. Any change to any episode changes $V_{\text{root}}$, so a single short string verifies the entire dataset. Unchanged objects keep the same hash across versions, which deduplicates storage:

$$S_{\text{total}} = \sum_{o \in \bigcup_{v} O_v} \text{size}(o)$$

The union runs over unique objects across all versions $v$, not the sum over versions.

#### Dataset Semantic Versioning (Convention)

Semantic versioning is a team convention rather than a formal standard for datasets. A workable policy:

| Bump | Trigger | Example |
| --- | --- | --- |
| **MAJOR** | Schema, unit, frame, or taxonomy change; removal of episodes that changes benchmark results; changed split definition | Switching from 7 to 9 task labels |
| **MINOR** | Additive, backward-compatible content | Adding 412 new episodes |
| **PATCH** | Metadata or label corrections that don't change the data's meaning | Fixing mislabeled success flags |

Also record a **build identifier** such as the pipeline git SHA, since two builds of the same logical version should be bit-identical or have a documented reason for differing.

#### A Version Is More Than Bytes

A reproducible dataset version identifier combines several components:

$$\text{ID}_v = H\left(V_{\text{root}}\,\Vert\,h_{\text{code}}\,\Vert\,h_{\text{params}}\,\Vert\,\text{schema}_v\right)$$

where $h_{\text{code}}$ is the transformation code hash (such as a git commit or container image digest) and $h_{\text{params}}$ is the hash of the configuration (alignment tolerance, target rate, filters).

---

### Hands-On Tooling

#### DVC: Data Version Control Tied to Git

```bash
git init && dvc init
dvc remote add -d storage s3://robot-datasets/dvc-store

# Track raw data
dvc add data/raw/bags
git add data/raw/bags.dvc data/raw/.gitignore .dvc/config
git commit -m "Add raw bags for batch 2026-10"
git tag -a raw-v1.0.0 -m "Raw bags, batch 2026-10"
dvc push

# Reproduce on another machine
git checkout raw-v1.0.0
dvc pull
```

A pipeline definition (`dvc.yaml`) that links stages, parameters, and outputs:

```yaml
stages:
  extract:
    cmd: python scripts/extract_episodes.py --in data/raw/bags --out data/interim/episodes
    deps:
      - scripts/extract_episodes.py
      - data/raw/bags
    params:
      - extract.target_hz
      - extract.sync_tolerance_ms
    outs:
      - data/interim/episodes

  validate:
    cmd: python scripts/validate.py --in data/interim/episodes --report reports/validation.json
    deps:
      - scripts/validate.py
      - data/interim/episodes
    metrics:
      - reports/validation.json:
          cache: false

  build_dataset:
    cmd: python scripts/build_dataset.py --in data/interim/episodes --out data/curated
    deps:
      - scripts/build_dataset.py
      - data/interim/episodes
    params:
      - curate.min_episode_seconds
      - curate.split_salt
    outs:
      - data/curated
```

```yaml
# params.yaml
extract:
  target_hz: 30
  sync_tolerance_ms: 15
curate:
  min_episode_seconds: 3.0
  split_salt: split-v1
```

```bash
dvc repro          # rebuild only stages whose inputs or params changed
dvc dag            # show the stage graph
dvc import <repo-url> data/curated -o data/curated   # use another repo's dataset as a registry
```

#### lakeFS: Branch, Commit, Merge on Object Storage

```bash
# Create an ingestion branch from main
lakectl branch create lakefs://robot-data/ingest-2026-10-24 \
  --source lakefs://robot-data/main

# Upload new episodes
lakectl fs upload -s ./new_episodes/ \
  lakefs://robot-data/ingest-2026-10-24/raw/ --recursive

# Commit, run validation hooks/jobs, then merge atomically
lakectl commit lakefs://robot-data/ingest-2026-10-24 -m "Ingest batch 2026-10-24"
lakectl merge lakefs://robot-data/ingest-2026-10-24 lakefs://robot-data/main

# Tag a release
lakectl tag create lakefs://robot-data/v1.1.0 lakefs://robot-data/main
```

The key benefit is isolation: ingestion and experimental curation happen on branches, and failed validation never contaminates `main`. [Version-dependent] CLI flags and argument order may differ across lakeFS releases.

#### Pinning Versions at Load Time

```python
# Hugging Face Hub: datasets are git repositories; pin a tag, branch, or commit
from datasets import load_dataset
ds = load_dataset("my-org/pickplace-tabletop", revision="v2.1.0")

# TensorFlow Datasets / RLDS: builders carry an explicit semantic version
import tensorflow_datasets as tfds
ds = tfds.load("my_robot_dataset:2.1.0")

# Delta Lake time travel (Spark)
df = (spark.read.format("delta")
      .option("versionAsOf", 12)
      .load("s3://robot-data/tables/episodes"))

# Lance time travel
import lance
ds = lance.dataset("s3://robot-data/lance/episodes", version=7)
```

Never load `latest` or an unpinned branch in a training job. Pin an immutable tag or hash.

---

### Manifest-Based Versioning: Reference Implementation

The following script builds a content-addressed manifest, computes a Merkle root, and diffs two manifests.

```python
#!/usr/bin/env python3
"""manifest.py - build and diff content-addressed dataset manifests."""
from __future__ import annotations

import argparse
import hashlib
import json
import pathlib
from datetime import datetime, timezone

CHUNK = 1 << 20  # 1 MiB reads keep memory use flat for large files


def sha256_file(path: pathlib.Path) -> str:
    h = hashlib.sha256()
    with path.open("rb") as f:
        while chunk := f.read(CHUNK):
            h.update(chunk)
    return h.hexdigest()


def leaf_hash(episode_id: str, file_hash: str) -> bytes:
    return hashlib.sha256(f"{episode_id}:{file_hash}".encode()).digest()


def merkle_root(leaves: list[bytes]) -> str:
    if not leaves:
        return hashlib.sha256(b"").hexdigest()
    level = leaves
    while len(level) > 1:
        if len(level) % 2 == 1:
            level = level + [level[-1]]  # duplicate the last node on odd levels
        level = [
            hashlib.sha256(level[i] + level[i + 1]).digest()
            for i in range(0, len(level), 2)
        ]
    return level[0].hex()


def build_manifest(root: pathlib.Path, version: str, schema_version: str,
                   parent_root: str | None = None) -> dict:
    episodes = []
    for path in sorted(root.glob("*.mcap")):
        episodes.append({
            "episode_id": path.stem,
            "path": path.name,
            "size_bytes": path.stat().st_size,
            "sha256": sha256_file(path),
        })
    leaves = [leaf_hash(e["episode_id"], e["sha256"]) for e in episodes]
    return {
        "version": version,
        "schema_version": schema_version,
        "parent_root": parent_root,
        "created_utc": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "num_episodes": len(episodes),
        "root_hash": merkle_root(leaves),
        "episodes": episodes,
    }


def diff_manifests(old: dict, new: dict) -> dict:
    o = {e["episode_id"]: e["sha256"] for e in old["episodes"]}
    n = {e["episode_id"]: e["sha256"] for e in new["episodes"]}
    return {
        "added": sorted(n.keys() - o.keys()),
        "removed": sorted(o.keys() - n.keys()),
        "modified": sorted(k for k in o.keys() & n.keys() if o[k] != n[k]),
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    sub = ap.add_subparsers(dest="cmd", required=True)

    b = sub.add_parser("build")
    b.add_argument("root", type=pathlib.Path)
    b.add_argument("--version", required=True)
    b.add_argument("--schema-version", default="1.0.0")
    b.add_argument("--parent-root")
    b.add_argument("--out", type=pathlib.Path, required=True)

    d = sub.add_parser("diff")
    d.add_argument("old", type=pathlib.Path)
    d.add_argument("new", type=pathlib.Path)

    args = ap.parse_args()
    if args.cmd == "build":
        m = build_manifest(args.root, args.version, args.schema_version, args.parent_root)
        args.out.write_text(json.dumps(m, indent=2))
        print(f"{m['version']}  episodes={m['num_episodes']}  root={m['root_hash'][:16]}")
    else:
        old = json.loads(args.old.read_text())
        new = json.loads(args.new.read_text())
        print(json.dumps(diff_manifests(old, new), indent=2))


if __name__ == "__main__":
    main()
```

**Example**

```bash
python manifest.py build data/raw --version 1.0.0 --out manifests/v1.0.0.json
# ... new episodes are added; one existing episode is re-exported ...
python manifest.py build data/raw --version 1.1.0 \
  --parent-root <root_hash_of_v1.0.0> --out manifests/v1.1.0.json
python manifest.py diff manifests/v1.0.0.json manifests/v1.1.0.json
```

**Output** (illustrative; hashes and IDs will differ)

```text
1.0.0  episodes=3  root=7c1e5a09b2d4f813
1.1.0  episodes=5  root=e90b34c1aa2178de
{
  "added": ["ep_000004", "ep_000005"],
  "removed": [],
  "modified": ["ep_000002"]
}
```

A version bump policy can then be enforced automatically: a non-empty `removed` or `modified` list on a frozen evaluation set should fail CI.

**Security note:** duplicating the last node on odd levels is a common Merkle construction but admits distinct leaf lists that yield the same root. For integrity against adversarial inputs, add domain-separation prefixes for leaf versus internal nodes and include the leaf count in the root.

---

### Splits, Leakage, and Frozen Evaluation Sets

Consecutive frames in an episode are nearly identical, and episodes recorded in the same scene on the same day share lighting, objects, and operator behavior. Random frame-level splits therefore leak information and inflate test metrics.

**Rules**

1. Assign splits at the **group** level (scene, site, day, object set, or operator), chosen to match the generalization the system must achieve.
2. Make assignment **deterministic and stable under dataset growth**, so adding data never moves existing groups across splits.
3. Keep the test and benchmark sets **frozen** under a separate lineage and review process.
4. Store the split rule, salt, and group definitions in the versioned configuration.

Hash-based bucketing satisfies rules 1 and 2:

$$\text{bucket}(g) = \operatorname{int}\left(H(\text{salt}\,\Vert\,g)\right) \bmod 100$$

```python
import hashlib

def bucket(group_id: str, salt: str = "split-v1") -> int:
    digest = hashlib.sha256(f"{salt}:{group_id}".encode()).digest()
    return int.from_bytes(digest[:8], "big") % 100

def assign_split(group_id: str, train: int = 80, val: int = 10) -> str:
    b = bucket(group_id)
    if b < train:
        return "train"
    if b < train + val:
        return "val"
    return "test"

# Example: group by site and date
print(assign_split("site03:2026-10-12"))
```

Hash-based assignment gives approximate target proportions that converge as the number of groups grows. With few groups, the realized proportions can deviate noticeably, so verify the counts and consider stratifying when group counts are small.

For generalization testing, deliberately hold out entire environments, robots, or objects ("out-of-distribution" splits), and version those split definitions like any other artifact.

---

### Time Synchronization and Alignment

Sensors publish at different rates with different latencies. A standardized dataset typically resamples to a common rate. The alignment procedure is itself a dataset-defining transformation, so version it.

For a state signal sampled at times $t_i$ and $t_{i+1}$, the value at a target time $t_k$ is obtained by linear interpolation:

$$s(t_k) = (1-\alpha)\,s_i + \alpha\,s_{i+1}, \qquad \alpha = \frac{t_k - t_i}{t_{i+1} - t_i}$$

For orientations, use spherical linear interpolation (slerp) on unit quaternions rather than component-wise interpolation. Images are normally not interpolated and instead use nearest-timestamp selection within a tolerance.

**Practices**

- Store raw timestamps alongside aligned ones so alignment can be redone.
- Record clock source and synchronization method (for example PTP) and measured offsets.
- Reject or flag samples whose nearest neighbor exceeds the configured tolerance (`sync_tolerance_ms`).
- Define the action convention explicitly: whether $a_t$ is the command issued at $t$ or the measured motion between $t$ and $t+1$ changes what a world model learns.

---

### Data Quality Validation

Place automated checks between zones and fail closed. Failing episodes go to quarantine with a machine-readable reason.

| Check category | Examples |
| --- | --- |
| **Structural** | Schema conformance, required topics present, file integrity (`mcap doctor`) |
| **Temporal** | Monotonic timestamps, maximum gap, drop rate, sensor skew |
| **Physical plausibility** | Joint limits, velocity/acceleration bounds, NaN/Inf, unit sanity |
| **Calibration** | Calibration exists and is valid for the episode's date |
| **Media** | Decodable video, frame count matches timestamps, no frozen frames |
| **Semantic** | Task label in taxonomy, success flag consistent with end state |
| **Duplicates** | Near-duplicate episodes by hash or embedding |
| **Privacy** | Faces/people detected, restricted-site flags |

Frame drop rate over an episode of duration $T$ with nominal rate $f_{\text{nom}}$ and $N_{\text{recv}}$ received samples:

$$r_{\text{drop}} = 1 - \frac{N_{\text{recv}}}{f_{\text{nom}}\,T + 1}$$

```python
import numpy as np

def validate_timestamps(ts_ns: np.ndarray, nominal_hz: float,
                        max_gap_factor: float = 2.5,
                        max_drop_rate: float = 0.02) -> list[str]:
    errors: list[str] = []
    if ts_ns.size < 2:
        return ["too_few_samples"]
    dt = np.diff(ts_ns) / 1e9
    if np.any(dt <= 0):
        errors.append("non_monotonic_or_duplicate_timestamps")
    nominal_dt = 1.0 / nominal_hz
    if np.any(dt > max_gap_factor * nominal_dt):
        errors.append(f"gap_exceeds_{max_gap_factor}x_nominal")
    duration = (ts_ns[-1] - ts_ns[0]) / 1e9
    expected = duration * nominal_hz + 1
    drop_rate = max(0.0, 1.0 - ts_ns.size / expected)
    if drop_rate > max_drop_rate:
        errors.append(f"drop_rate_{drop_rate:.3f}")
    return errors

# 30 Hz stream with one 100 ms hole
ts = (np.arange(0, 90) / 30.0 * 1e9).astype(np.int64)
ts[45:] += int(0.1 * 1e9)
print(validate_timestamps(ts, nominal_hz=30.0))
```

**Output** (illustrative)

```text
['gap_exceeds_2.5x_nominal']
```

Record validation results as versioned reports and track dataset-level quality metrics over time (rejection rate, drop rate distribution, label coverage) so regressions in the collection pipeline are visible.

---

### Annotation and Label Versioning

Keep labels in a **separate layer** keyed by stable episode (and optionally time-range) IDs, not embedded in the raw data. Relabeling then creates a new label version without touching the raw bytes.

**Practices**

- Version the **annotation guidelines** and taxonomy together with the labels.
- Record annotator identity (pseudonymous), tool version, and timestamp.
- Measure agreement. For two annotators, Cohen's kappa is $\kappa = \dfrac{p_o - p_e}{1 - p_e}$, where $p_o$ is observed agreement and $p_e$ is expected chance agreement.
- Keep a gold subset for audits and annotator calibration.
- When automatic labelers (vision-language models, success classifiers) generate labels, record the labeler model version. A model change invalidates previous labels the same way a guideline change does.

---

### Curation, Mixtures, and Sampling

Training sets are usually assembled from multiple sources: real teleoperation, autonomous rollouts, public cross-embodiment collections, and simulation. Declare the mixture explicitly and version it:

```yaml
mixture:
  version: 3.0.0
  sources:
    - name: teleop_pickplace
      dataset: robot-pickplace@2.1.0
      weight: 0.55
    - name: autonomous_recoveries
      dataset: robot-recovery@1.4.0
      weight: 0.20
    - name: sim_randomized
      dataset: sim-pickplace@5.0.2
      weight: 0.20
      tags: [simulation, domain_randomized]
    - name: public_xembodiment
      dataset: external-xembodiment@1.0.0
      weight: 0.05
  filters:
    min_episode_seconds: 3.0
    exclude_flags: [privacy_hold, calibration_invalid]
  sampling_unit: episode
```

If source $i$ has weight $w_i$, the probability of drawing the next sample from it is

$$p_i = \frac{w_i}{\sum_j w_j}$$

**Curation considerations**

- **Keep failures:** failed and recovery episodes teach a world model about dynamics outside the success path. Filtering only successes introduces survivorship bias.
- **Deduplicate:** exact via hash, near-duplicate via embeddings or perceptual hashes.
- **Balance and stratify:** by task, scene, and embodiment to avoid dominance by the easiest-to-collect data.
- **Hard-example mining:** use deployed-model failures and high-uncertainty states to guide additional collection.
- **Log every filter:** the count of episodes removed by each rule belongs in the build report, otherwise silent filtering becomes untraceable bias.

---

### Dataset Considerations Specific to World Models

1. **Sequence integrity:** world models train on contiguous windows, for example $(o_t, a_t, o_{t+1})$ or longer clips of $L$ frames. Filters and shard boundaries must not cut episodes into fragments that break temporal context. Store episode boundaries explicitly.
2. **Action semantics:** record the control mode (joint position, joint velocity, end-effector delta, torque), controller frequency, and normalization. The same numeric action vector means different physical effects under different controllers.
3. **Derived caches:** many pipelines precompute latent codes or tokens from a frozen encoder (for example an image autoencoder or tokenizer). Cached latents are valid only for the exact encoder and preprocessing that produced them. Use a cache key:

$$k = H\left(h_{\text{raw}}\,\Vert\,\text{enc}\,\Vert\,h_{\text{pre}}\right)$$

where $h_{\text{raw}}$ is the raw object hash, $\text{enc}$ is the encoder identifier and weights hash, and $h_{\text{pre}}$ is the preprocessing parameter hash. Changing the encoder produces new keys and avoids silently training on stale latents.

4. **Normalization statistics:** compute means and standard deviations on the **training split only**, store them as versioned artifacts bound to the dataset version, and load the same statistics at inference time. When statistics are computed across shards in parallel, partial results merge exactly (parallel variance algorithm). For two partitions $a$ and $b$ with counts $n$, means $\mu$, and sums of squared deviations $M_2$, let $\delta = \mu_b - \mu_a$:

$$n = n_a + n_b,\qquad \mu = \frac{n_a\mu_a + n_b\mu_b}{n},\qquad M_2 = M_{2,a} + M_{2,b} + \delta^2\,\frac{n_a n_b}{n}$$

The variance is $M_2 / n$ (population) or $M_2/(n-1)$ (sample).

5. **Simulation data:** record simulator and engine version, asset versions, randomization ranges, and random seeds so synthetic episodes are reproducible. Tag simulated episodes so evaluation can report real-world and simulated performance separately.
6. **Distribution shift tracking:** compute and store summary statistics per version (state coverage, action histograms, scene diversity) to compare versions quantitatively and detect when a new batch differs from earlier data.
7. **Model-dataset contract:** every model checkpoint's card should reference the dataset ID, split definition, normalization statistics version, and preprocessing version used to train it.

---

### Fleet Ingestion and the Data Flywheel

**Edge capture**

- Log locally with an MCAP writer or bag recorder, split into bounded-size files, and compute a checksum at close.
- Use **event-triggered logging** (anomalies, interventions, low model confidence, near-collisions) plus low-rate continuous sampling, rather than recording everything at full rate.
- Maintain an on-device ring buffer so the seconds before a trigger are preserved.

**Transfer**

- Store-and-forward with resumable, chunked uploads, since connectivity is intermittent.
- Make ingestion **idempotent**: the object key derives from the content hash, so retries and duplicates are harmless.
- Verify the checksum server-side before acknowledging, then allow the edge to delete the local copy.
- Handle late-arriving data by keying on capture time, not arrival time.

**Cloud**

- Land files in the raw zone, register them in the catalog, and trigger validation jobs.
- Apply bandwidth and cost budgets per robot, and prioritize uploads (failures and interventions first).

**Closing the loop**

- Triage failures from deployment, convert them into collection requests or curation filters, and push updated trigger policies to robots. Version these policies, because they determine what data the next dataset contains.

---

### Storage Tiering, Retention, and Cost

| Tier | Data | Access pattern | Policy example |
| --- | --- | --- | --- |
| **Hot** | Current training datasets, recent derived caches | Frequent random reads | Fast object storage or local NVMe cache |
| **Warm** | Recent raw logs, previous dataset versions | Occasional | Standard object storage |
| **Cold/archive** | Old raw logs, audit snapshots | Rare | Archive class with lifecycle rules |
| **Disposable** | Derived caches | Regenerable | Expire on a schedule, rebuild on demand |

**Practices**

- Retain raw logs longer than derived data, because derived data can be regenerated but raw data cannot.
- Keep manifests and metadata permanently, since they are small and enable reconstruction.
- Garbage-collect unreferenced objects only after confirming no tagged version or model card references them.
- [Inference] Compression and deduplication savings are workload-dependent. Measure before committing to capacity plans.

---

### Governance, Privacy, and Security

- **Access control:** role-based access at dataset and zone level. Restrict raw data (which may contain people or private spaces) more tightly than derived, anonymized data.
- **Privacy:** detect and blur faces and license plates in video and consider audio redaction, as a **versioned transformation** applied before wider distribution. Record the consent basis and applicable regulations for each collection site.
- **Right to erasure versus immutability:** immutable stores conflict with deletion obligations. Use tombstone records in the manifest and a controlled physical-deletion process for the underlying blobs, and document how dependent models and caches are handled.
- **Encryption:** encrypt at rest and in transit, and sign manifests so tampering is detectable.
- **Licensing:** record the license and usage restrictions of every source, especially external datasets, and propagate them into mixtures.
- **Audit:** log who accessed or exported what and which model was trained on which dataset version.

---

### Reproducibility in Training and CI

Reference the dataset immutably in the training configuration and verify it at startup:

```yaml
data:
  dataset_family: robot-pickplace
  version: 2.1.0
  root_hash: 9f2c4d5e...          # Merkle root of the manifest
  split:
    rule: group_hash
    salt: split-v1
  stats_version: 2.1.0-stats-r1
  preprocessing_version: 1.7.0
```

```python
def verify_dataset(manifest: dict, expected_root: str) -> None:
    if manifest["root_hash"] != expected_root:
        raise RuntimeError(
            f"Dataset mismatch: expected {expected_root[:12]}, got {manifest['root_hash'][:12]}"
        )
```

**CI checks for dataset changes**

- Schema validation passes for every new episode.
- No change to frozen evaluation sets unless explicitly approved.
- Split assignments for existing groups are unchanged.
- Quality metrics stay within thresholds (rejection rate, drop rate, label coverage).
- A regression run on a fixed small benchmark detects unexpected performance changes.
- The dataset card and changelog are updated.

**Experiment tracking:** log the dataset ID, manifest hash, code SHA, container digest, and seeds with every run, using an experiment tracker (such as MLflow, Weights & Biases, or ClearML) or a custom registry.

---

### Data Loading Performance

Training throughput can be limited by the data pipeline rather than the accelerator. The required input bandwidth is approximately

$$B_{\text{req}} = \frac{N_b \cdot s}{t_{\text{step}}}$$

where $N_b$ is the batch size, $s$ is the bytes per sample, and $t_{\text{step}}$ is the target step time.

**Example:** a batch of 64 samples, each with two 224×224×3 images ($2 \times 150{,}528 = 301{,}056$ bytes decoded), at 0.25 s per step requires

$$B_{\text{req}} = \frac{64 \times 301{,}056}{0.25} \approx 77\ \text{MB/s (decoded)}$$

A world model that consumes 16-frame clips needs roughly 16 times that, about 1.2 GB/s of decoded pixels, so video decode throughput and caching become design constraints.

**Techniques**

- Shard data so each shard is large enough for efficient sequential reads. [Inference] Sizes in the hundreds of megabytes to a few gigabytes are commonly used, but the best value depends on the storage backend and access pattern.
- Use episode-aware sampling to avoid decoding entire videos for a few frames, and align keyframe intervals with clip lengths.
- Prefetch and cache on local NVMe, and decode on GPU where supported.
- Store pre-resized or pre-tokenized derived data, keyed by the cache key above.
- Shard deterministically across workers and ranks, and seed shuffling so runs are reproducible.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Mutable `latest` folder | Irreproducible experiments | Immutable tags, pinned hashes |
| Random frame-level splits | Leakage, inflated metrics | Group-level deterministic splits |
| In-place relabeling | Lost history, silent metric changes | Separate versioned label layer |
| Unversioned preprocessing | Training/serving skew | Hash code and params into the version ID |
| Normalization stats from all data | Test leakage | Compute on train split only, version them |
| Unrecorded filtering | Hidden bias | Log counts per filter in build reports |
| Discarding failures | Survivorship bias, fragile world model | Keep and tag failure and recovery episodes |
| Ignoring calibration changes | Geometry errors | Store calibration IDs with validity intervals |
| Mixed units or frames | Silent corruption | Explicit schema fields plus validation |
| Stale derived caches | Training on wrong latents | Cache keys include encoder and preprocessing hashes |
| Unbounded raw growth | Runaway cost | Event-triggered logging, tiering, retention rules |
| Edited evaluation sets | Meaningless comparisons across time | Freeze and separately govern benchmarks |

---

### Worked Example: Evolving a Pick-and-Place Dataset

```mermaid
gitGraph
    commit id: "raw-batch-01"
    commit id: "build v1.0.0" tag: "v1.0.0"
    branch ingest-batch-02
    checkout ingest-batch-02
    commit id: "add 412 episodes"
    commit id: "fix timestamp offsets"
    checkout main
    merge ingest-batch-02 tag: "v1.1.0"
    branch relabel-taxonomy-v2
    checkout relabel-taxonomy-v2
    commit id: "new task labels"
    commit id: "regenerate splits report"
    checkout main
    merge relabel-taxonomy-v2 tag: "v2.0.0"
```

| Version | Change | Bump rationale | Model impact |
| --- | --- | --- | --- |
| `1.0.0` | Initial 1,200 teleoperated episodes, 7 task labels | Baseline | World model v1 trained |
| `1.1.0` | +412 episodes from a new site; clock-offset correction applied only to new data | Additive, compatible | Retrain; compare on frozen test set |
| `1.1.1` | Corrected 9 mislabeled success flags | Label fix, no semantic change to schema | Re-evaluate; no retraining required |
| `2.0.0` | Taxonomy expanded to 12 labels; split salt changed to rebalance groups | Breaking: labels and splits changed | Old results not directly comparable; re-baseline on the new benchmark |

At `2.0.0`, the previous frozen evaluation set remains available as a **legacy benchmark** so cross-version comparisons stay possible, while a new benchmark reflects the new taxonomy.

---

### Implementation Checklist

1. Define the zones (raw, standardized, curated, derived, evaluation) and their mutability rules.
2. Choose container formats per layer and document the schema, units, frames, and time base.
3. Implement checksum-based, idempotent ingestion with a metadata catalog.
4. Add automated quality gates with a quarantine path and machine-readable reports.
5. Choose a versioning mechanism (DVC, lakeFS, table snapshots, or manifest + CAS) and a version-bump policy.
6. Make splits deterministic and group-aware, and freeze evaluation sets.
7. Version labels, taxonomy, preprocessing, normalization statistics, and mixtures alongside the data.
8. Bind every model checkpoint to a dataset ID, root hash, and processing version.
9. Define retention, tiering, privacy, and deletion procedures.
10. Add CI checks and dataset cards, and review dataset changes like code changes.

---

**Conclusion**

Dataset management and versioning turn robot recordings into trustworthy engineering artifacts. The core ideas are immutable raw data, content-addressed storage, manifests that define exactly what a version contains, deterministic group-level splits, validated and documented transformations, and explicit bindings between datasets and the models trained on them. For world models, the ties between data and learned dynamics are especially strong. Action semantics, alignment, encoders, normalization, and sampling all shape what the model learns, so each must be versioned and reproducible. Teams that invest in this infrastructure early can compare experiments reliably, debug regressions by tracing them to data changes, meet privacy obligations, and scale data collection through a closed fleet feedback loop.

**Related Topics**

- Time synchronization and sensor fusion pipelines (PTP, hardware triggering, latency compensation)
- Episode and trajectory data schemas (RLDS, LeRobotDataset, Open X-Embodiment conventions)
- Lakehouse table formats for robotics (Delta Lake, Iceberg, Lance)
- Data quality engineering and automated data validation frameworks
- Annotation platforms, label QA, and inter-annotator agreement
- Synthetic data generation, sim-to-real gap analysis, and domain randomization provenance
- Privacy-preserving data collection (anonymization, consent management, differential privacy)
- Experiment tracking, model registries, and model-dataset lineage
- Streaming data loaders and large-scale video decoding for world model training
- Fleet telemetry, event-triggered logging, and active data selection