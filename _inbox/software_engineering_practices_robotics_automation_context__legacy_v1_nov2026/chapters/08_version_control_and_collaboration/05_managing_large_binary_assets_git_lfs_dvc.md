## Managing Large Binary Assets (Git LFS, DVC)


### Overview

Git was designed for text: source code that diffs, merges, and compresses well. Robotics and automation projects also produce and depend on large **binary assets**: ROS bag recordings, point-cloud maps, CAD and mesh files (STL, STEP, glTF), simulation worlds, compiled firmware images, trained model weights, calibration captures, and datasets. Committing these directly to a Git repository causes bloated clones, slow operations, and history that cannot be cleaned up without rewriting.

Two widely used approaches move large content out of the Git object database while keeping it tied to Git history:

- **Git LFS (Large File Storage)**: replaces large files in the repository with small **pointer files** and stores the real content on a separate LFS server. It is transparent to most Git workflows.
- **DVC (Data Version Control)**: tracks large files and datasets with small **metafiles** (`.dvc` files or `dvc.lock`) committed to Git, stores content in a **content-addressed cache** synced to remote storage (S3-compatible, GCS, Azure, SSH, NAS, and others), and adds **pipeline** definitions for reproducible data and model workflows.

**Key Points**

- Both tools keep Git small by committing **references to content**, not the content itself. Git history records *which version* of an asset applies to each commit.
- **Git LFS** suits versioned binary files that behave like source assets (meshes, firmware images, textures, vendor SDK binaries).
- **DVC** suits datasets, ML models, and multi-stage pipelines, where lineage, parameters, and metrics matter as much as the files.
- Neither tool makes large binaries diffable or mergeable. Concurrent edits to the same binary still require locking or coordination.
- Exact command options, hosting limits, and pricing vary by tool version and provider, so consult current documentation **[Unverified: provider quotas and version-specific behavior]**.

---

### Foundational Concepts

#### Why Binaries Strain Git

Git stores every version of every file. For text, packfiles use **delta compression** to store only differences. Already-compressed binaries (video, images, compiled artifacts, compressed bags) delta poorly, so each revision adds close to its full size.

If a file of size $S$ is modified $n$ times and deltas save little, the approximate repository growth is:

$$G \approx S \times n$$

For example, a 200 MB map file revised 30 times can add roughly 6 GB to every clone, because every clone receives the complete history by default.

| Problem | Cause |
| --- | --- |
| Slow clone and fetch | Full history includes every binary revision |
| Large `.git` directory | Loose objects and poorly delta-compressed packs |
| Slow `git status`, `gc`, and `repack` | Large objects must be hashed, scanned, and packed |
| Hosting limits | Many Git hosts cap file size or repository size |
| Permanent bloat | Removing a committed binary requires rewriting history |
| Merge conflicts | Binary files cannot be merged textually |

#### Refresher: Content-Addressable Storage

**Content-addressable storage** stores an object under an identifier derived from a hash of its content. Identical content always maps to the same identifier, so duplicates are stored once, and any change produces a new identifier. Git uses this model for its object database. Git LFS and DVC apply the same idea to large files stored outside Git.

#### Refresher: Pointer and Metafile Pattern

Both tools replace a large file in Git with a **small text file** describing the content (hash and size). Git versions the small text file. The actual bytes are fetched from external storage on demand, using the hash as the key.

```mermaid
flowchart LR
    subgraph GIT[Git repository - small]
        P[Pointer or metafile<br/>hash + size]
    end
    subgraph STORE[External storage - large]
        O[(Content-addressed<br/>binary objects)]
    end
    WT[Working tree<br/>real file] -- add / commit --> P
    WT -- push content --> O
    P -- hash lookup --> O
    O -- pull / checkout --> WT
```

#### Terminology

| Term | Meaning |
| --- | --- |
| **Pointer file** | Small text file committed to Git in place of the real file (Git LFS) |
| **Metafile** | Small YAML file (`.dvc`) describing tracked data, committed to Git (DVC) |
| **LFS server / store** | Service holding the real content for Git LFS |
| **DVC remote** | Storage backend holding DVC-tracked content |
| **Cache** | Local content-addressed store of objects |
| **Smudge / clean filter** | Git filter hooks that swap real content and pointers on checkout and add |
| **Pipeline stage** | A DVC step with declared inputs (dependencies), command, and outputs |
| **Lock file** | Record of the exact hashes used when a pipeline last ran (`dvc.lock`) |
| **Lock (file locking)** | Advisory mechanism to prevent concurrent edits of an unmergeable file |

---

### Git LFS

#### Concept

Git LFS integrates with Git through **filters** and **hooks**. When a tracked file is staged, the *clean* filter replaces its content with a pointer file and stores the real content in the local LFS cache (`.git/lfs`). When the branch is pushed, a **pre-push hook** uploads the referenced content to the LFS server. When files are checked out, the *smudge* filter reads the pointer and downloads the real content.

**Example**: a pointer file

```text
version https://git-lfs.github.com/spec/v1
oid sha256:4d7a214614ab2935c943f9e0ff69d22eadbb8f32b1258daaa5e2ca24d17e2393
size 148293712
```

The pointer records the version of the spec, the SHA-256 object ID, and the size in bytes. It is a few hundred bytes regardless of the real file size.

```mermaid
sequenceDiagram
    participant D as Developer
    participant G as Git (local)
    participant L as LFS local cache
    participant R as Git remote
    participant S as LFS server
    D->>G: git add map.pcd
    G->>L: clean filter stores real content
    G->>G: stages pointer file
    D->>G: git commit
    D->>R: git push
    G->>S: pre-push hook uploads objects
    G->>R: pushes commits with pointers
    Note over R,S: Later, on another machine
    D->>R: git clone / git pull
    R-->>G: commits with pointer files
    G->>S: smudge filter downloads objects
    S-->>G: real content
    G->>D: working tree has real files
```

#### Installation and Setup

```bash
# Install the client (package manager varies by OS)
sudo apt install git-lfs          # Debian/Ubuntu
brew install git-lfs              # macOS

# One-time per user: install the filters and hooks
git lfs install
```

#### Tracking Files

**Example**

```bash
# Track patterns; this writes rules to .gitattributes
git lfs track "*.bag"
git lfs track "*.pcd"
git lfs track "*.stl" "*.step"
git lfs track "models/**/*.onnx"

# Commit the attributes file so all contributors share the rules
git add .gitattributes
git commit -m "chore: track large binaries with Git LFS"

# Add and commit assets as usual
git add maps/warehouse.pcd
git commit -m "feat(maps): add warehouse point-cloud map"
git push origin main
```

**Example**: resulting `.gitattributes`

```text
*.bag filter=lfs diff=lfs merge=lfs -text
*.pcd filter=lfs diff=lfs merge=lfs -text
*.stl filter=lfs diff=lfs merge=lfs -text
*.step filter=lfs diff=lfs merge=lfs -text
models/**/*.onnx filter=lfs diff=lfs merge=lfs -text
```

Track rules must be committed **before** the large files are added. Files committed earlier as ordinary blobs remain in history until migrated.

#### Inspecting State

```bash
git lfs ls-files              # list LFS-tracked files in the current checkout
git lfs status                # LFS-specific staging state
git lfs env                   # configuration, endpoint, and storage paths
git lfs track                 # show current tracking patterns
git lfs pointer --file=maps/warehouse.pcd    # show the pointer for a file
```

**Output** (representative of `git lfs ls-files`)

```text
4d7a214614 * maps/warehouse.pcd
9b1e33c07a * models/detector/yolo.onnx
c02f5e8d11 - firmware/bootloader.bin
```

An asterisk (`*`) means the real file content is present locally. A minus (`-`) means only the pointer is present.

#### Selective Download

Large repositories often need only a subset of assets, especially in CI.

```bash
# Clone without downloading LFS content
GIT_LFS_SKIP_SMUDGE=1 git clone https://example.com/org/robot-assets.git

# Download only specific paths afterward
git lfs pull --include="maps/warehouse.pcd"
git lfs pull --include="models/detector/*" --exclude="models/detector/old/*"

# Persistent filter for this clone
git config lfs.fetchinclude "maps/,models/detector/"
git config lfs.fetchexclude "simulation/"

# Fetch content for recent commits only, not all history
git lfs fetch --recent
```

#### Migrating Existing History

Binaries committed before LFS was adopted remain in history. `git lfs migrate` rewrites history to convert them.

```bash
# Preview which large files exist and their sizes
git lfs migrate info --everything --above=10MB

# Rewrite history so matching files become LFS pointers
git lfs migrate import --everything --include="*.bag,*.pcd,*.stl"

# Force-push rewritten history (coordinate with the team first)
git push --force-with-lease --all
git push --force-with-lease --tags
```

Migration **rewrites commit hashes**. Coordinate a maintenance window, ask contributors to re-clone, and update references to old hashes (tickets, documentation, release records). Back up the repository first.

#### File Locking

Binary files cannot be merged. Git LFS provides **advisory file locks** so that only one person edits a file at a time, on servers that support the locking API.

```bash
git lfs track "*.blend" --lockable      # marks files lockable (read-only until locked)
git lfs lock assets/robot_arm.blend
git lfs locks                            # list current locks
git lfs unlock assets/robot_arm.blend
```

Lockable files are checked out read-only until locked, which reminds contributors to acquire a lock first. Server support for locking varies **[Unverified: locking support on specific hosts]**.

#### Storage and Hosting Considerations

| Consideration | Detail |
| --- | --- |
| **Storage location** | Hosted Git providers offer LFS storage, or you can run your own LFS server or S3-backed implementation |
| **Quotas and bandwidth** | Hosted providers may cap storage and monthly bandwidth, and pricing changes over time **[Unverified: current limits]** |
| **Forks** | Fork behavior for LFS objects differs across providers |
| **Mirrors and backups** | Mirroring the Git repository does not automatically mirror LFS objects, so include them explicitly (`git lfs fetch --all`, `git lfs push --all`) |
| **Deletion** | Removing a file from history does not always free server storage, so check the provider's prune options |
| **Air-gapped networks** | Point `lfs.url` at an internal LFS server, or transfer objects offline |

```bash
# Mirror all LFS objects to a new remote
git lfs fetch --all origin
git lfs push --all new-origin

# Clean up local cache
git lfs prune
```

#### Strengths

- Integrates transparently with normal `git add`, `commit`, `push`, and `pull`.
- Small change to workflow: `.gitattributes` rules plus a one-time `git lfs install`.
- Wide hosting support and CI integration.
- Selective download reduces bandwidth and disk use.
- Optional file locking for unmergeable assets.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **Requires client installation** | Contributors and CI without `git-lfs` see pointer files instead of content |
| **Server dependency** | Checkout and clone need LFS server availability |
| **No dataset semantics** | No notion of pipelines, parameters, metrics, or lineage |
| **Whole-file storage** | A one-byte change to a large file stores a new full copy (some servers deduplicate at other layers) |
| **History migration is disruptive** | Adoption after the fact requires a history rewrite |
| **Cost and quotas** | Hosted storage and bandwidth are metered by many providers |
| **Complex mirroring** | Backups must capture Git and LFS separately |

---

### DVC

#### Concept

**DVC** layers data and pipeline management on top of Git. Large files and directories are tracked by small `.dvc` metafiles committed to Git. DVC computes a content hash (MD5 by default in many configurations, with other algorithms available depending on version), moves the content into a local **cache**, and syncs the cache to a configured **remote**. Unlike Git LFS, DVC does not hook into Git commands. It runs as a separate CLI (`dvc add`, `dvc push`, `dvc pull`) alongside Git.

Beyond file tracking, DVC defines **pipelines** in `dvc.yaml`. Each stage lists dependencies, a command, parameters, and outputs. DVC records the hashes in `dvc.lock`, so it can skip stages whose inputs have not changed and reproduce exact results.

```mermaid
flowchart LR
    subgraph GIT[Git]
        M[.dvc metafiles<br/>dvc.yaml, dvc.lock<br/>params.yaml, code]
    end
    subgraph LOCAL[Local machine]
        WS[Workspace files]
        C[(.dvc/cache)]
    end
    subgraph REMOTE[DVC remote storage]
        R[(S3 / GCS / Azure<br/>SSH / NAS)]
    end
    WS -- dvc add --> C
    C -- dvc push --> R
    R -- dvc pull --> C
    C -- checkout link --> WS
    M -. references hashes .-> C
```

#### Installation and Initialization

```bash
pip install dvc                  # base install
pip install "dvc[s3]"            # with S3 support (extras vary by backend)

cd robot-ml
git init                         # DVC expects a Git repository
dvc init                         # creates .dvc/ and config
git add .dvc .dvcignore
git commit -m "chore: initialize DVC"
```

#### Configuring a Remote

**Example**

```bash
# S3-compatible object storage (works with MinIO for on-premises setups)
dvc remote add -d storage s3://robotics-dvc/project-a
dvc remote modify storage endpointurl https://minio.internal.example.com

# Credentials stay out of Git: use the local (untracked) config
dvc remote modify --local storage access_key_id  "$AWS_ACCESS_KEY_ID"
dvc remote modify --local storage secret_access_key "$AWS_SECRET_ACCESS_KEY"

# SSH or network share alternatives
dvc remote add -d nas ssh://user@nas.internal/srv/dvc-store
dvc remote add -d shared /mnt/shared/dvc-store

git add .dvc/config
git commit -m "chore: configure DVC remote"
```

Options written with `--local` go to `.dvc/config.local`, which is git-ignored. Never commit access keys.

#### Tracking Data

**Example**

```bash
# Track a dataset directory
dvc add data/raw/warehouse_run_01
# Creates data/raw/warehouse_run_01.dvc and adds the path to .gitignore

git add data/raw/warehouse_run_01.dvc data/raw/.gitignore
git commit -m "data: add warehouse run 01"

# Upload content to the remote
dvc push

# On another machine
git clone https://example.com/org/robot-ml.git
cd robot-ml
dvc pull
```

**Example**: a `.dvc` metafile

```yaml
outs:
  - md5: 3a8f0c1e5d7b2a94c6e1f0b8d2a4c6e8.dir
    size: 5368709120
    nfiles: 412
    hash: md5
    path: warehouse_run_01
```

The `.dir` suffix indicates a tracked directory, whose manifest of file hashes DVC stores as a separate object. Exact metafile fields differ across DVC versions **[Unverified: field names in current release]**.

#### Switching Data Versions with Git

Because metafiles are versioned in Git, checking out a Git revision and then a DVC checkout restores matching data.

```bash
git checkout v1.2.0            # code + metafiles at the release
dvc checkout                   # update workspace data to match metafiles
# or, if data is not in the local cache yet:
dvc pull

git checkout main
dvc checkout
```

#### Cache Link Types

DVC can place files from the cache into the workspace in several ways.

| Link type | Behavior | Note |
| --- | --- | --- |
| `reflink` | Copy-on-write clone | Fast, no extra space, needs filesystem support |
| `hardlink` | Multiple names for the same data | Editing in place can corrupt the cache |
| `symlink` | Workspace file points into cache | Same caution as hardlinks |
| `copy` | Full independent copy | Safe, uses double the disk space |

```bash
dvc config cache.type "reflink,copy"    # try reflink first, fall back to copy
```

Defaults prefer safe behavior. Enable `hardlink` or `symlink` only if you accept that workspace files become read-only or shared with the cache, and use `dvc unprotect` before modifying such files.

#### Pipelines

A pipeline describes how derived artifacts (processed data, trained models, metrics) are produced. DVC executes stages in dependency order and skips those with unchanged inputs.

**Example**: `dvc.yaml` for a perception model

```yaml
stages:
  extract_frames:
    cmd: python scripts/extract_frames.py data/raw/warehouse_run_01 data/frames
    deps:
      - scripts/extract_frames.py
      - data/raw/warehouse_run_01
    params:
      - extract.fps
    outs:
      - data/frames

  train:
    cmd: python scripts/train.py data/frames models/detector.onnx
    deps:
      - scripts/train.py
      - data/frames
    params:
      - train.epochs
      - train.learning_rate
    outs:
      - models/detector.onnx
    metrics:
      - metrics/train_metrics.json:
          cache: false

  evaluate:
    cmd: python scripts/evaluate.py models/detector.onnx data/val metrics/eval.json
    deps:
      - scripts/evaluate.py
      - models/detector.onnx
      - data/val
    metrics:
      - metrics/eval.json:
          cache: false
```

**Example**: `params.yaml`

```yaml
extract:
  fps: 5
train:
  epochs: 40
  learning_rate: 0.001
```

```mermaid
flowchart LR
    RAW[data/raw] --> EX[extract_frames]
    P1[params: extract.fps] --> EX
    EX --> FR[data/frames]
    FR --> TR[train]
    P2[params: train.epochs,<br/>train.learning_rate] --> TR
    TR --> MD[models/detector.onnx]
    TR --> MT[metrics/train_metrics.json]
    MD --> EV[evaluate]
    VAL[data/val] --> EV
    EV --> ME[metrics/eval.json]
```

**Example**: running and reproducing

```bash
dvc repro                 # run only the stages whose inputs changed
dvc dag                   # print the pipeline graph
dvc status                # show which stages are out of date

git add dvc.yaml dvc.lock params.yaml metrics/
git commit -m "feat(perception): retrain detector with 40 epochs"
dvc push
```

`dvc.lock` records the hashes of every dependency and output from the last run. Committing it lets any collaborator reproduce the exact result with `git checkout` followed by `dvc pull` or `dvc repro`.

#### Experiments and Metrics

```bash
# Compare metrics across Git revisions
dvc metrics show
dvc metrics diff HEAD~1

# Compare parameters
dvc params diff HEAD~1

# Run an experiment with a modified parameter without committing
dvc exp run --set-param train.learning_rate=0.0005
dvc exp show
dvc exp apply <experiment-name>     # bring an experiment into the workspace
```

**Output** (representative of `dvc metrics diff`)

```text
Path                    Metric     HEAD     workspace   Change
metrics/eval.json       mAP50      0.812    0.834       0.022
metrics/eval.json       recall     0.771    0.786       0.015
```

Metrics files should be small text or JSON, and are usually tracked by Git directly (`cache: false`), so diffs are visible in reviews.

#### Referencing Data Without Cloning: Import and Get

```bash
# Download a tracked file from another repository's remote, without cloning it
dvc get https://example.com/org/robot-assets maps/warehouse.pcd

# Import and track with a link to the source revision (updateable)
dvc import https://example.com/org/robot-assets maps/warehouse.pcd -o data/maps/
dvc update data/maps/warehouse.pcd.dvc
```

`dvc import` records the source repository and revision in the `.dvc` file. This makes cross-repository data dependencies explicit and updateable, which suits a **data registry** repository pattern.

#### Existing External Data: `dvc import-url`

```bash
# Track a file in external storage without copying it into Git history
dvc import-url s3://robot-fleet-logs/2026-09/run_0421.bag data/external/
```

This records the external location and a content hash, so changes upstream are detectable with `dvc update`.

#### Garbage Collection

```bash
# Remove cache objects not referenced by the current workspace and given Git revisions
dvc gc --workspace                 # keep only what the workspace needs
dvc gc --all-tags --all-branches   # keep objects for all tags and branches
dvc gc --workspace --cloud         # also clean the remote (destructive)
```

`dvc gc --cloud` deletes remote objects that no retained revision references. Confirm the retention scope before running it, because deleted objects cannot be restored unless backed up.

#### Strengths

- Storage-agnostic. Use existing S3, GCS, Azure, SSH, or on-premises storage.
- Deduplicates at the file level inside directories, so adding files to a large dataset uploads only the new files.
- Pipelines capture **lineage** from raw data through parameters to metrics, and skip unchanged stages.
- Experiments and metrics comparison help with model iteration.
- Works with any Git host, since it does not depend on host support.
- Data registry pattern (`dvc get`, `dvc import`) shares datasets across repositories.

#### Weaknesses

| Weakness | Explanation |
| --- | --- |
| **Separate CLI and two-step workflow** | Developers must remember `dvc push` and `dvc pull` in addition to Git commands |
| **Easy to forget to push data** | Pushing Git without `dvc push` leaves collaborators with metafiles they cannot resolve |
| **Extra infrastructure** | Requires configuring and securing remote storage |
| **Learning curve** | Pipelines, params, metrics, and experiments add concepts |
| **Not transparent to Git tools** | GUIs and CI must run DVC commands explicitly |
| **Limited native locking** | No built-in advisory locks comparable to Git LFS locking |
| **Cache disk usage** | Local cache can grow large without `dvc gc` |

---

### Comparison

| Dimension | Git LFS | DVC |
| --- | --- | --- |
| **Primary purpose** | Store large files referenced from Git | Version data, models, and pipelines |
| **Git integration** | Transparent (filters and hooks) | Explicit CLI alongside Git |
| **What Git stores** | Pointer file per tracked file | `.dvc` metafile per file or directory, plus `dvc.yaml` and `dvc.lock` |
| **Storage backend** | LFS server (host-provided or self-hosted) | Any supported remote (cloud, SSH, NAS, local) |
| **Granularity for directories** | Per file, each as a pointer | Directory tracked as one unit with a file-hash manifest |
| **Pipelines and reproducibility** | Not provided | Built in (stages, params, lock file) |
| **Metrics and experiments** | Not provided | Built in |
| **File locking** | Supported (server-dependent) | Not built in |
| **Selective download** | `--include` / `--exclude`, fetch filters | Pull specific targets, partial pulls by path |
| **Host requirement** | Host or server with LFS support | None beyond Git and a storage remote |
| **Setup effort** | Low | Moderate |
| **Best asset types** | Meshes, textures, firmware images, vendor binaries | Datasets, ML models, derived artifacts, large logs |
| **Onboarding experience** | Nearly invisible after `git lfs install` | Requires explicit training |
| **Typical failure mode** | Missing `git-lfs` yields pointer files | Missing `dvc push` yields unresolved metafiles |

```mermaid
flowchart TD
    A{What are the assets?} -->|Meshes, firmware images,<br/>vendor binaries, textures| B{Need transparent<br/>Git workflow?}
    A -->|Datasets, ML models,<br/>derived artifacts| D[DVC]
    A -->|Both kinds in one project| E[Hybrid: LFS for source assets,<br/>DVC for data and models]
    B -->|Yes| C[Git LFS]
    B -->|No, and need own storage| D
    C --> F{Files edited by several<br/>people, unmergeable?}
    F -->|Yes| G[Enable LFS locking or<br/>use a PDM/asset manager]
    F -->|No| H[Done]
```

---

### Robotics and Automation Patterns

#### Asset Categories and Suggested Handling

| Asset | Typical size | Suggested handling | Reasoning |
| --- | --- | --- | --- |
| ROS bag recordings | Hundreds of MB to many GB | External object storage, referenced by DVC (`import-url`) or stored outside Git entirely | Very large, rarely edited, high volume |
| Point-cloud and occupancy maps | MB to GB | Git LFS or DVC | Versioned per deployment site |
| CAD and mesh files (STEP, STL, glTF) | MB to hundreds of MB | Git LFS (with locking) or a PDM tool | Edited by people, unmergeable |
| Simulation worlds and textures | Hundreds of MB to GB | Git LFS or a separate assets repository | Versioned with simulation code |
| Firmware binaries and release images | KB to tens of MB | Artifact registry preferred, or Git LFS for small sets | Build outputs are better stored as release artifacts than committed |
| Trained model weights | MB to GB | DVC (with pipeline lineage) or a model registry | Need lineage to data and parameters |
| Training datasets | GB to TB | DVC with object storage | Directory-level versioning and dedup |
| Calibration captures | MB | Git LFS or DVC, per robot or site | Traceability to hardware serial number |
| Vendor SDK binaries | MB to hundreds of MB | Git LFS, submodule to a vendor repository, or an internal package registry | Pinned, rarely change |

**Key Points**

- **Build outputs** (compiled firmware, wheels, container images) are usually best published to an **artifact registry** from CI rather than committed to any repository. Use LFS or DVC for inputs and reference assets, not as a substitute for a release artifact store.
- Very large raw recordings (fleet logs, bag archives) often live only in object storage with a **catalog or index**, and only selected slices are versioned with DVC.

#### Recommended Repository Layout

```text
robot-assets/
├── .gitattributes                # LFS rules
├── .dvc/                         # DVC config (remote, cache)
├── .dvcignore
├── maps/                         # LFS: site maps
│   └── warehouse_a.pcd
├── cad/                          # LFS with lockable: meshes and STEP files
│   └── gripper_v3.step
├── sim/
│   └── worlds/                   # LFS: simulation environments
├── data/
│   ├── raw.dvc                   # DVC: raw datasets
│   └── val.dvc
├── models/
│   └── detector.onnx.dvc         # DVC: trained model
├── scripts/
├── params.yaml
├── dvc.yaml
└── dvc.lock
```

This shows a **hybrid** layout where Git LFS handles source-like assets and DVC handles datasets, models, and pipelines. The tools do not conflict when they track disjoint paths. Never track the same path with both.

#### Data Registry Pattern

A dedicated repository holds curated datasets and models, and application repositories import from it at pinned revisions.

```mermaid
flowchart LR
    REG[(data-registry repo<br/>DVC metafiles + remote)] -- dvc import @ v1.4 --> A[perception repo]
    REG -- dvc import @ v1.4 --> B[navigation repo]
    REG -- dvc get @ v1.3 --> C[analysis notebook]
    STORE[(Object storage)] --- REG
```

Each importing repository records the **source repository and revision** in its `.dvc` file, so dataset upgrades happen through explicit, reviewable `dvc update` commits.

#### Traceability for Releases

For a validated release, capture:

| Item | Where recorded |
| --- | --- |
| Source code revision | Git commit or signed tag |
| Data and model hashes | `.dvc` files and `dvc.lock`, or LFS pointers, in the same commit |
| Parameters and metrics | `params.yaml`, `metrics/*.json` |
| Environment | Container image digest or lockfile |
| Test evidence | CI run link and stored logs |

Because hashes are recorded in Git-tracked files, a signed tag identifies exactly which data and model version shipped. This supports traceability expectations found in many safety and quality frameworks. Verify the obligations of the standards applicable to your product **[Unverified: specific obligations per standard and safety integrity level]**.

---

### CI/CD Integration

#### Git LFS in CI

**Example**: GitHub Actions checkout with LFS

```yaml
name: build

on:
  pull_request:
  push:
    branches: [main]

jobs:
  build:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
        with:
          lfs: true            # fetch LFS objects; use false and pull selectively to save bandwidth
      - name: Verify LFS files are real content
        run: |
          if git lfs ls-files | grep -q ' - '; then
            echo "Some LFS files are still pointers" >&2
            exit 1
          fi
      - name: Build
        run: ./scripts/build.sh
```

To save bandwidth, set `lfs: false`, then run `git lfs pull --include="path/needed/*"` in a later step. Action versions are illustrative, so verify them against current documentation.

**Example**: guarding against pointer files being treated as data

```bash
#!/usr/bin/env bash
# Fail fast if a file that should be binary is actually a Git LFS pointer
for f in "$@"; do
  if head -c 200 "$f" | grep -q "https://git-lfs.github.com/spec"; then
    echo "ERROR: $f is an LFS pointer, not real content" >&2
    exit 1
  fi
done
```

#### DVC in CI

**Example**: pull data, reproduce, and report metrics

```yaml
name: ml-pipeline

on:
  pull_request:
    paths:
      - "scripts/**"
      - "params.yaml"
      - "dvc.yaml"
      - "*.dvc"

jobs:
  reproduce:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - uses: actions/setup-python@v5
        with:
          python-version: "3.11"
      - name: Install
        run: pip install "dvc[s3]" -r requirements.txt
      - name: Pull cached data
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.DVC_ACCESS_KEY_ID }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.DVC_SECRET_ACCESS_KEY }}
        run: dvc pull
      - name: Reproduce pipeline
        run: dvc repro
      - name: Check nothing drifted
        run: |
          dvc status
          git diff --exit-code dvc.lock
      - name: Show metric changes
        run: dvc metrics diff origin/main
      - name: Push new outputs
        if: github.ref == 'refs/heads/main'
        env:
          AWS_ACCESS_KEY_ID: ${{ secrets.DVC_ACCESS_KEY_ID }}
          AWS_SECRET_ACCESS_KEY: ${{ secrets.DVC_SECRET_ACCESS_KEY }}
        run: dvc push
```

Pushing DVC outputs only from `main` prevents pull requests from filling the remote with experimental artifacts. Use read-only credentials for pull request jobs where possible.

#### Verifying Data Availability Before Merge

A frequent failure is merging a `.dvc` file whose data was never pushed. A CI gate can catch it:

```bash
# Confirm that every object referenced by the current commit exists on the remote
dvc status --cloud
```

A clean result confirms the remote holds everything the metafiles reference. Add this check to pull request workflows.

#### Git Hooks to Prevent Mistakes

```bash
#!/bin/sh
# .git/hooks/pre-push (or managed via the pre-commit framework)
# DVC provides an installable hook that runs `dvc push` before `git push`
dvc install
```

`dvc install` sets up Git hooks (for example, running `dvc checkout` after checkout and `dvc push` before push) to reduce the two-step workflow errors. Confirm the hook set for your DVC version.

---

### Best Practices

#### Deciding What Belongs Where

- **Do not commit large binaries directly to Git.** Set up LFS or DVC before the first large file is added, since history rewrites are disruptive.
- **Keep build outputs out of source control.** Publish them from CI to an artifact registry with immutable versions.
- **Prefer text-based formats** when possible (for example, URDF and SDF over binary formats, or CSV and Parquet with explicit schemas for data), since they diff and merge well.
- **Set size thresholds** in your contribution guide (for example, "files above 5 MB use LFS or DVC"), and enforce them with a CI check.

#### Repository Hygiene

```bash
# Detect accidentally committed large files in a pull request
git diff --name-only origin/main...HEAD | while read -r f; do
  [ -f "$f" ] || continue
  size=$(wc -c < "$f")
  if [ "$size" -gt 5242880 ] && ! git check-attr filter -- "$f" | grep -q "lfs"; then
    echo "Large non-LFS file: $f ($size bytes)" >&2
    exit 1
  fi
done
```

This is a simplified illustration. Files tracked by DVC are excluded from Git via `.gitignore`, and generated pointers are small, so they pass the check. Production checks should handle renames, deletions, and submodules.

- Use `.dvcignore` and `.gitignore` to keep caches and temporary files out of Git.
- Store DVC and LFS credentials in **CI secrets** or credential helpers, never in tracked files.
- Document the setup steps (`git lfs install`, `dvc pull`) in the repository README and in a bootstrap script.

#### Storage Management

| Practice | Benefit |
| --- | --- |
| Define retention policies (which tags and branches keep data) | Controls storage growth |
| Run `dvc gc` and `git lfs prune` on schedule | Reclaims local cache space |
| Enable bucket versioning and backups on DVC remotes | Protects against accidental deletion |
| Apply lifecycle rules to cold data (tiered storage) | Lowers cost for old datasets |
| Mirror LFS objects and DVC remotes along with the Git repository | Complete disaster recovery |
| Monitor remote storage size and egress | Avoids surprise costs and quota failures |

#### Security and Access Control

- Use **least-privilege credentials**: read-only for developers and pull request CI, write access only for trusted pipelines.
- Encrypt data at rest and in transit on the remote.
- Treat datasets as potentially sensitive (facility layouts, customer sites, camera footage including people). Apply access control, anonymization, and retention rules consistent with applicable privacy regulations.
- Scan for accidentally committed secrets and credentials in metafiles and configuration.
- For export-controlled or customer-isolated assets, use **separate remotes and repositories** with separate permissions.

#### Team Workflow Agreements

- Decide which tool owns which paths, and record it in `CONTRIBUTING.md`.
- Require `dvc push` (or LFS push) before opening a pull request, and enforce it with a CI status check.
- Use locking (or a clear ownership convention) for unmergeable assets such as CAD files and scenes.
- Treat changes to `dvc.lock`, `.dvc` files, and LFS pointers as code changes that need review, and require the corresponding parameter or metric context in the pull request description.

---

### Alternatives and Complements

| Approach | Description | When to consider |
| --- | --- | --- |
| **Artifact registry** (Artifactory, Nexus, container registries, package registries) | Store immutable build outputs, referenced by version | Firmware images, compiled libraries, container images |
| **Object storage with manifests** | Store files in S3-style storage, track a manifest file in Git | Very large or write-once datasets |
| **git-annex** | Content-addressed file management on top of Git, with flexible remotes | Distributed archives, offline or sneakernet workflows |
| **Model registry** (for example MLflow) | Track model versions, stages, and metadata | Model lifecycle management beyond files |
| **Product data management (PDM/PLM)** | Managed CAD and hardware documentation with check-in/out | Mechanical and electrical design assets |
| **Submodule to an assets repository** | Keep assets in a separate repository with its own history policy | Isolate churn and repository size from code |
| **Shallow and partial clones** | Reduce history downloaded with `--depth` or `--filter` | Complement to LFS for large history |

Tool availability, features, and maintenance status change over time, so verify current capabilities before adopting one **[Unverified: current feature sets across tools]**.

---

### Migration Guidance

#### From Committed Binaries to Git LFS

```mermaid
flowchart LR
    A[1. Back up the repository] --> B[2. git lfs migrate info<br/>find large files]
    B --> C[3. Agree on patterns and<br/>a maintenance window]
    C --> D[4. git lfs migrate import<br/>rewrite history]
    D --> E[5. Force-push with lease,<br/>publish new tags]
    E --> F[6. Contributors re-clone,<br/>update hash references]
```

#### From Git LFS to DVC (or the Reverse)

```bash
# LFS to plain files (export), then adopt DVC
git lfs migrate export --everything --include="data/**"
dvc add data/raw
git rm -r --cached data/raw
git add data/raw.dvc data/.gitignore
git commit -m "data: move raw datasets from LFS to DVC"
dvc push
```

History rewriting is required when removing LFS from past commits. For less disruption, leave the old history as it is and change tooling only going forward, at the cost of keeping both mechanisms readable for old revisions. Test on a clone first.

#### Removing a Large File From History

```bash
# Using git filter-repo (install separately)
git filter-repo --path data/old_recording.bag --invert-paths
```

This rewrites all commit hashes and cannot recall copies that others already cloned. If the file contained a secret or private data, rotate the credential or treat the data as exposed.

---

### Common Pitfalls

| Pitfall | Tool | Cause | Mitigation |
| --- | --- | --- | --- |
| **Pointer files instead of real content** | LFS | `git-lfs` not installed, or CI checkout without LFS | Install `git-lfs`, enable `lfs: true`, add a pointer-detection check |
| **Track rule added after the file** | LFS | Large file committed before `git lfs track` | Run `git lfs migrate import`, and keep `.gitattributes` committed first |
| **Bandwidth or storage quota exceeded** | LFS | Frequent CI fetches of all objects, hosted limits | Selective pulls, caching, self-hosted LFS storage |
| **Backups missing LFS objects** | LFS | Git mirror does not include LFS content | `git lfs fetch --all` and `git lfs push --all` in backup jobs |
| **Metafile merged but data not pushed** | DVC | Forgot `dvc push` | CI check with `dvc status --cloud`, install DVC hooks |
| **Cache corruption after editing linked files** | DVC | Hardlink or symlink cache mode with in-place edits | Use `reflink` or `copy`, run `dvc unprotect` before editing |
| **Credentials committed** | DVC | Remote keys placed in `.dvc/config` | Use `--local` config, environment variables, or CI secrets |
| **Remote data deleted by `dvc gc --cloud`** | DVC | Overbroad retention scope | Always specify `--all-tags --all-branches` as appropriate, back up remotes, enable bucket versioning |
| **Both tools tracking the same path** | Both | Overlapping rules | Assign disjoint path ownership and document it |
| **Merge conflict in a binary** | Both | Concurrent edits | Locking, ownership conventions, or a PDM system |
| **Tracking build outputs in LFS** | Both | Treating the repository as an artifact store | Publish artifacts to a registry from CI |
| **Non-reproducible pipeline** | DVC | Stages depend on undeclared inputs, random seeds, or system state | Declare all deps and params, fix seeds, pin the environment |
| **Slow clone for new contributors** | Both | Pulling every asset by default | Selective pulls, groups of targets, documentation of the minimal setup |
| **Sensitive data in datasets** | Both | Recordings include people or restricted sites | Access control, anonymization, retention rules |

---

### Worked Example: Adding Assets to a Robotics Repository

**Scenario**

A team maintains a warehouse manipulator project. They need to version site maps and gripper CAD files (edited by people), and train a grasp-detection model from image datasets (large, derived).

**Step 1: Set up both tools with disjoint paths**

```bash
git lfs install
git lfs track "maps/*.pcd"
git lfs track "cad/*.step" --lockable

dvc init
dvc remote add -d storage s3://robotics-dvc/grasp-project
dvc remote modify storage endpointurl https://minio.internal.example.com

git add .gitattributes .dvc .dvcignore
git commit -m "chore: configure Git LFS and DVC"
```

**Step 2: Add source-like assets with LFS**

```bash
git lfs lock cad/gripper_v3.step
git add cad/gripper_v3.step maps/warehouse_a.pcd
git commit -m "feat: add gripper v3 CAD and warehouse A map"
git push
git lfs unlock cad/gripper_v3.step
```

**Step 3: Add the dataset and pipeline with DVC**

```bash
dvc add data/raw/grasp_images
dvc stage add -n train \
  -d scripts/train.py -d data/raw/grasp_images \
  -p train.epochs,train.learning_rate \
  -o models/grasp_detector.onnx \
  -M metrics/train.json \
  python scripts/train.py

dvc repro
git add data/raw/grasp_images.dvc data/raw/.gitignore dvc.yaml dvc.lock params.yaml metrics/train.json
git commit -m "feat(perception): train grasp detector"
dvc push
git push
```

**Step 4: A collaborator reproduces the state**

```bash
git clone https://example.com/org/grasp-project.git
cd grasp-project
git lfs pull --include="maps/"        # only what they need from LFS
dvc pull models/grasp_detector.onnx   # only the trained model, not raw images
dvc metrics show
```

**Rationale**

Git LFS handles the CAD and map files, which behave like source assets and benefit from locking. DVC handles the dataset and model, where lineage, parameters, and metrics matter. Each tool owns distinct paths, CI verifies that content exists remotely, and the collaborator downloads only the subset they need. This is one reasonable design and not the only one **[Inference]**.

---

### Conclusion

Large binary assets strain Git because they delta-compress poorly, inflate every clone, and cannot be merged. Git LFS and DVC both solve this by committing small references to Git while storing content externally in content-addressed form. **Git LFS** is transparent and low-effort, and it fits source-like binary assets such as meshes, maps, and vendor binaries, with optional locking for unmergeable files. **DVC** adds storage flexibility and reproducible pipelines with parameters, metrics, and lineage, which suits datasets and trained models. In robotics and automation, a hybrid setup with disjoint path ownership is common. Build outputs belong in an artifact registry, and very large raw recordings often stay in object storage with an index. Regardless of tool, the durable practices are the same: adopt the tooling before the first large file lands, verify in CI that referenced content actually exists on the remote, protect credentials and sensitive data, back up both Git and content storage, and record hashes in Git-tracked files so every release maps to an exact combination of code, data, and models.

**Related Topics**

- Git internals and packfile behavior
- Monorepo versus polyrepo trade-offs
- Multi-repository workspace tools (vcstool, west, repo, submodules)
- Artifact registries and package management
- Model registries and ML experiment tracking
- ROS bag storage, indexing, and retention policies
- Data governance, privacy, and anonymization for sensor data
- Reproducible builds and hermetic environments
- Product data management for CAD and hardware design files
- Object storage lifecycle, backup, and disaster recovery