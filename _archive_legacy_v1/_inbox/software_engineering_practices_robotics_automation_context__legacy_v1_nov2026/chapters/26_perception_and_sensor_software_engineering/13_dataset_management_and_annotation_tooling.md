## Dataset Management and Annotation Tooling


Dataset management is the engineering discipline of collecting, storing, versioning, curating, splitting, and serving the data that perception systems are trained and evaluated on. Annotation tooling is the subset concerned with turning raw sensor data (images, point clouds, radar, IMU and odometry streams, multi-sensor logs) into labels: boxes, masks, tracks, keypoints, poses, maps, and scene attributes. In robotics and automation, both are harder than in generic machine learning because the data is multi-sensor, time-synchronized, calibrated, sequential, large (terabytes per day per fleet is common), and tied to physical sites and hardware revisions. Most perception failures that reach the field trace back to data problems (leakage, label inconsistency, missing coverage, silent schema drift) rather than model architecture.

**Key Points**

- Treat datasets as versioned, reproducible software artifacts: immutable raw data, derived labels with lineage, explicit schemas, and content-addressed or snapshot-based versions.
- Separate **raw logs** (never modified), **curated/derived data** (extracted, synchronized, anonymized), and **labels** (versioned independently of the sensor data they annotate).
- Sensor data is only useful with its metadata: timestamps on a common clock, calibration (intrinsics and extrinsics), frame transforms, sensor configuration, and software/hardware versions.
- Define an annotation specification (ontology, attributes, geometric conventions, edge cases) before labeling at scale. Ambiguous specifications are the dominant source of label noise.
- Quality assurance is a pipeline: automated validity checks, inter-annotator agreement, gold-set audits, review sampling, and model-assisted error discovery.
- Model-assisted labeling (pre-labeling, interpolation, tracking, auto-labeling) reduces cost, but it imports model bias and requires human audit on a statistical sample.
- Split by sequence, scene, site, or time, never by random frame. Adjacent frames are near-duplicates, and random frame splits leak.
- Data selection (deduplication, diversity sampling, hard-case mining) matters more than raw volume once a baseline exists.
- Privacy, licensing, retention, and security are engineering requirements with legal consequences. Requirements vary by jurisdiction, so consult legal counsel for your deployment.
- Tool features, file formats, and library APIs change between versions. Verify details against the documentation of the version you deploy.

---

### Scope and Lifecycle

The data lifecycle for a perception program is a loop, not a line: deployment produces new data, new data reveals failure modes, failure modes drive targeted collection and labeling, and the improved model is deployed again.

```mermaid
flowchart LR
    A["Collection: robots, fleet, test rigs, simulation"] --> B["Ingestion and validation"]
    B --> C["Raw storage (immutable)"]
    C --> D["Extraction and synchronization"]
    D --> E["Curation and selection"]
    E --> F["Annotation and pre-labeling"]
    F --> G["Quality assurance"]
    G -- fail --> F
    G -- pass --> H["Versioned dataset release"]
    H --> I["Training and evaluation"]
    I --> J["Deployment"]
    J --> K["Failure mining and triggers"]
    K --> A
    K --> E
```

| Stage | Main Outputs | Typical Failure if Neglected |
| --- | --- | --- |
| Collection | Raw logs, calibration records | Missing coverage, unusable timing |
| Ingestion | Validated, cataloged logs | Corrupt or unlabeled data in the lake |
| Extraction | Synchronized frames/windows | Misaligned sensors, wrong frame references |
| Curation | Selected subsets, deduplicated | Redundant data, imbalanced classes |
| Annotation | Labels with provenance | Inconsistent or ambiguous labels |
| QA | Quality metrics, corrections | Silent label noise |
| Release | Immutable versioned dataset | Irreproducible experiments |
| Feedback | Failure cases, new triggers | Static dataset that no longer matches deployment |

---

### Data Modalities and Representations

| Modality | Typical Raw Form | Annotation Types | Special Concerns |
| --- | --- | --- | --- |
| Camera (RGB, mono, stereo, fisheye) | Compressed video or image topics | 2D boxes, polygons, masks, keypoints, lanes, attributes | Distortion model, rolling shutter, exposure, privacy (faces, plates) |
| Depth / RGB-D | Depth images aligned to color | Masks, 3D boxes, surface properties | Invalid-depth pixels, registration to color |
| LiDAR | Point clouds per scan or packet | 3D boxes, point-wise semantic labels, instance IDs | Motion distortion (deskewing), ring structure, intensity calibration |
| Radar | Detections or raw cubes | Object boxes, velocity, clutter flags | Sparse, noisy, hard to label without camera/LiDAR support |
| IMU / wheel odometry / GNSS | Time series | Segment labels (slip, stationary), events | Time offsets, bias, coordinate conventions |
| Thermal / event cameras | Frames or event streams | Same as camera | Non-standard formats, sensor-specific tools |
| Multi-sensor sequences | Logs (ROS bags, MCAP, vendor formats) | Tracks across sensors and time, fused 3D boxes | Calibration validity per time period, time sync |
| Maps / reconstructions | Point clouds, meshes, occupancy grids | Semantic regions, traversability, landmarks | Map versioning against site changes |
| Simulation output | Rendered sensors with perfect labels | Free ground truth | Sim-to-real gap; domain tagging required |

---

### Data Collection and Ingestion

#### Recording Formats and Logging

| Format | Characteristics | Notes |
| --- | --- | --- |
| ROS 2 bag (SQLite3 storage) | Default in many ROS 2 distributions | Simple but can be slow for high-rate data and large files |
| MCAP | Open container format for timestamped heterogeneous messages with indexing and optional chunk compression | Widely used with ROS 2 and tooling such as Foxglove; supports random access and schema embedding |
| Custom binary / vendor formats | Sensor-vendor logs (LiDAR PCAP, camera raw) | Preserve originals, convert for downstream use |
| Per-sensor files (images, PCD, etc.) | Simple, easy to parallelize | Requires a separate index for timestamps and calibration |
| Columnar tables (Parquet) | Efficient analytics over metadata and low-rate signals | Not suited for large binary blobs, use for indexes |

Support for specific storage plugins and compression options varies by ROS 2 distribution and tool version. Check the documentation of the version you use.

#### What Must Be Recorded With the Data

| Item | Why |
| --- | --- |
| Per-message acquisition timestamps (sensor time) and receive timestamps | Latency analysis and time-sync correction |
| Clock synchronization state (for example PTP status) | Trust in cross-sensor timing |
| Calibration (intrinsics, extrinsics, time offsets) with validity period | Reconstruct geometry, detect stale calibration |
| Static and dynamic frame transforms | Project labels between sensors |
| Sensor model, firmware version, configuration (exposure, resolution, scan rate) | Reproducibility and domain tagging |
| Robot identity, software version, parameter snapshot | Debugging and regression analysis |
| Site, route, map version | Domain splits and coverage analysis |
| Environmental metadata (time of day, weather, lighting, season) | Slicing and coverage |
| Operational context (autonomy mode, speed, task phase, operator interventions) | Mining relevant segments |
| Health and diagnostic messages | Identify degraded-sensor segments |

#### Ingestion Validation

Every uploaded log passes automated checks before it enters the catalog.

| Check | Detects |
| --- | --- |
| File integrity (checksum, readable index) | Truncated or corrupted uploads |
| Expected topics present with expected rates | Missing sensors, dropped streams |
| Timestamp monotonicity, gap and jitter statistics | Clock jumps, dropouts |
| Cross-sensor clock offset estimate | Desynchronization |
| Calibration present and within plausible bounds | Wrong or missing calibration |
| Message schema versions match registry | Silent schema drift |
| Basic content sanity (non-black images, non-empty point clouds, finite values) | Covered lens, disconnected sensor |
| Privacy scan status | Data not yet anonymized |

```python
import numpy as np
from dataclasses import dataclass, field

@dataclass
class StreamReport:
    topic: str
    n_msgs: int
    rate_hz: float
    max_gap_s: float
    non_monotonic: int
    issues: list = field(default_factory=list)

def check_stream(topic, stamps_s, expected_hz, gap_factor=3.0, rate_tol=0.15):
    """stamps_s: acquisition timestamps (seconds) in arrival order."""
    t = np.asarray(stamps_s, dtype=float)
    rep = StreamReport(topic, len(t), 0.0, 0.0, 0)
    if len(t) < 2:
        rep.issues.append("TOO_FEW_MESSAGES")
        return rep
    dt = np.diff(t)
    rep.non_monotonic = int(np.sum(dt <= 0))
    rep.max_gap_s = float(dt.max())
    rep.rate_hz = (len(t) - 1) / max(t[-1] - t[0], 1e-9)
    if rep.non_monotonic:
        rep.issues.append("NON_MONOTONIC_STAMPS")
    if abs(rep.rate_hz - expected_hz) / expected_hz > rate_tol:
        rep.issues.append("RATE_OUT_OF_BAND")
    if rep.max_gap_s > gap_factor / expected_hz:
        rep.issues.append("LARGE_GAP")
    return rep
```

#### Triggered and Fleet Collection

Recording everything is rarely affordable. Fleet data engines use **triggers** to keep only informative segments, usually with a ring buffer so the seconds *before* an event are retained.

| Trigger | Condition | Value |
| --- | --- | --- |
| Disagreement | Two perception pipelines or two sensors disagree | Finds label and model errors |
| Low confidence / high uncertainty | Model confidence in a band, covariance spikes | Active-learning candidates |
| Operator intervention or emergency stop | Safety-relevant events | Highest-value failure cases |
| Near miss | Minimum distance to obstacle below threshold | Safety coverage |
| Novelty | Embedding distance from training set above threshold | Out-of-distribution coverage |
| Health event | Sensor degraded or timed out | Fault-condition data |
| Scheduled sampling | Random fraction of normal operation | Unbiased baseline for estimating field rates |
| Rare-class detection | Uncommon object seen | Long-tail enrichment |

Keep a stream of **unbiased random samples** in addition to triggered data. Triggered data is biased toward failures and cannot estimate true operational rates by itself.

---

### Storage Architecture

| Tier | Contents | Technology Examples | Notes |
| --- | --- | --- | --- |
| Edge buffer | Recent raw data on the robot | Local NVMe, ring buffer | Bounded retention, upload on trigger or when docked |
| Raw lake | Immutable original logs | Object storage (S3-compatible, GCS, Azure Blob) | Write-once, lifecycle policies (hot, cool, archive) |
| Derived store | Extracted frames, compressed images, point-cloud tiles | Object storage with columnar indexes | Reproducible from raw plus code version |
| Catalog / metadata | Logs, sequences, frames, attributes, calibration, labels, versions | PostgreSQL, Parquet plus a query engine, dataset-catalog services | Searchable index, the source of truth for queries |
| Label store | Annotations with provenance | Relational DB or versioned files | Versioned independently of sensor data |
| Feature / embedding store | Vector embeddings for similarity search | Vector database or approximate-nearest-neighbor index | Supports dedup and retrieval |
| Training cache | Sharded, training-optimized copies | WebDataset-style tar shards, TFRecord, Parquet, local NVMe | Sequential read performance |

#### Storage Design Principles

1. **Immutability of raw data.** Never edit raw logs. Corrections are new derived artifacts.
2. **Separation of concerns.** Sensor data, calibration, and labels have independent lifecycles and versions, linked by stable identifiers.
3. **Stable identifiers.** Every sequence, frame, and label has an ID that never changes meaning. Use content hashes or UUIDs, not file paths.
4. **Locality for training.** Many small files perform poorly on network storage. Pack samples into larger shards that are read sequentially.
5. **Cost tiering.** Keep recent and frequently used data hot, and archive the rest with documented restore times.
6. **Compression with care.** Lossy image compression changes model behavior. Keep the training-time compression identical to the deployment pipeline where practical, and record the codec and quality setting.

Rough size planning is simple arithmetic and worth doing early:

$$\text{bytes/day} = \sum_{s\in\text{sensors}} \text{rate}_s\times\text{bytes per message}_s\times\text{duty cycle}_s$$

For example, a single 1920×1080 camera at 30 Hz with an average of 150 kB per compressed frame produces about $30\times150\text{ kB}=4.5\text{ MB/s}$, or roughly 16 GB per hour, before adding LiDAR and other sensors. Real values depend on codec, scene content, and settings.

---

### Metadata Schema and Catalog

A relational or document schema over the lake lets people *query* for data instead of browsing folders.

```mermaid
erDiagram
    SITE ||--o{ SEQUENCE : contains
    ROBOT ||--o{ SEQUENCE : records
    SEQUENCE ||--o{ FRAME : has
    SEQUENCE }o--|| CALIBRATION : uses
    FRAME ||--o{ SENSOR_SAMPLE : references
    FRAME ||--o{ ANNOTATION : labeled_by
    ANNOTATION }o--|| LABEL_SET_VERSION : belongs_to
    ANNOTATION }o--|| ANNOTATOR : created_by
    DATASET_VERSION ||--o{ SEQUENCE : includes
    DATASET_VERSION }o--|| LABEL_SET_VERSION : pins
    DATASET_VERSION ||--o{ SPLIT : defines
```

```sql
-- Illustrative relational core (PostgreSQL-flavored)
CREATE TABLE sequence (
  sequence_id     UUID PRIMARY KEY,
  site_id         TEXT NOT NULL,
  robot_id        TEXT NOT NULL,
  start_time_ns   BIGINT NOT NULL,
  duration_s      DOUBLE PRECISION NOT NULL,
  sw_version      TEXT NOT NULL,
  calibration_id  UUID NOT NULL,
  weather         TEXT,
  lighting        TEXT,
  raw_uri         TEXT NOT NULL,          -- immutable location of the original log
  raw_sha256      TEXT NOT NULL,
  privacy_status  TEXT NOT NULL DEFAULT 'unprocessed'
);

CREATE TABLE frame (
  frame_id       UUID PRIMARY KEY,
  sequence_id    UUID NOT NULL REFERENCES sequence(sequence_id),
  stamp_ns       BIGINT NOT NULL,         -- reference timestamp on the common clock
  ego_speed_mps  REAL,
  tags           TEXT[]                   -- e.g. {'occlusion','reflective_floor'}
);

CREATE TABLE annotation (
  annotation_id   UUID PRIMARY KEY,
  frame_id        UUID NOT NULL REFERENCES frame(frame_id),
  label_set_ver   TEXT NOT NULL,
  category        TEXT NOT NULL,
  geometry_type   TEXT NOT NULL,          -- 'box3d', 'mask', 'polygon', ...
  geometry        JSONB NOT NULL,
  attributes      JSONB,
  track_id        UUID,
  source          TEXT NOT NULL,          -- 'human', 'model:v12', 'tracker', 'imported'
  annotator_id    TEXT,
  review_status   TEXT NOT NULL DEFAULT 'unreviewed'
);

CREATE INDEX ON frame (sequence_id, stamp_ns);
CREATE INDEX ON annotation (frame_id);
CREATE INDEX ON annotation (category);
```

With such a catalog, a data scientist can ask: "all frames at night in warehouse site B with at least one pedestrian within 8 m and ego speed above 1 m/s that have no human-reviewed label yet."

---

### Dataset Versioning and Lineage

#### What Must Be Versioned

| Artifact | Versioning Approach |
| --- | --- |
| Raw sensor data | Immutable, referenced by content hash and URI |
| Extraction/preprocessing code | Source control commit hash |
| Calibration | Versioned files with validity intervals |
| Label sets | Release versions (semantic or date-based), plus a full change history |
| Dataset definition | A manifest: which sequences, which label version, which splits, which filters |
| Annotation specification | Versioned document, linked to label versions |
| Evaluation sets | Frozen and versioned separately, with stricter change control |

#### Manifest-Based Datasets

Rather than copying data into a new directory for every experiment, define a dataset as a **manifest** that references immutable objects. A new version is a new manifest.

```yaml
# dataset_manifest.yaml (illustrative)
dataset: warehouse_perception
version: 2025.06.1
created: 2025-06-12
code_commit: 9f3c2a1                # extraction and filtering code
label_set: wp_labels_v14
annotation_spec: wp_spec_v6
ontology: wp_ontology_v3
filters:
  min_ego_speed_mps: 0.0
  exclude_tags: [sensor_fault, privacy_unprocessed]
splits:
  train:
    sites: [site_a, site_b]
    date_range: [2024-01-01, 2025-03-31]
  val:
    sites: [site_a, site_b]
    date_range: [2025-04-01, 2025-04-30]
  test_heldout_site:                  # entire site held out
    sites: [site_c]
  test_golden:                        # frozen, access-controlled
    manifest: golden_v3.parquet
sequences: sequences_2025.06.1.parquet   # list of sequence IDs and sha256 hashes
statistics:
  n_sequences: 4182
  n_frames: 1904311
  class_counts: stats/class_counts_2025.06.1.json
```

#### Tooling Options

| Approach | Description | Notes |
| --- | --- | --- |
| Git for code and manifests | Source control for small text artifacts | Not for large binaries |
| Git-compatible data versioning (for example DVC-style tools) | Pointer files in Git, data in remote storage, content-addressed | Good for reproducible pipelines and experiment tracking |
| Data-lake table formats with snapshots/time travel (for example Delta Lake, Apache Iceberg, Apache Hudi) | Versioned tables over object storage | Good for large metadata and label tables |
| Dataset-management platforms (commercial or open source) | Catalog, versioning, visualization, curation, labeling integration | Feature sets vary widely, evaluate against your requirements |
| Bucket versioning plus manifests | Minimal approach | Requires discipline and tooling around it |

#### Lineage

Record, for every derived artifact, the inputs, code version, parameters, and environment. A lineage record lets you answer "which models were trained on labels that came from the auto-labeler version with the known bug?"

```python
import hashlib, json, time

def sha256_file(path, chunk=1 << 20):
    h = hashlib.sha256()
    with open(path, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def lineage_record(output_uri, input_hashes, code_commit, params, tool_versions):
    rec = {
        "output": output_uri,
        "inputs": sorted(input_hashes),
        "code_commit": code_commit,
        "params": params,
        "tools": tool_versions,
        "created_unix": int(time.time()),
    }
    rec["record_id"] = hashlib.sha256(
        json.dumps(rec, sort_keys=True).encode()
    ).hexdigest()
    return rec
```

---

### Interchange Formats and Schemas

No single format is universal, so converters and validators are part of the tooling. Always declare units, coordinate conventions, and frame definitions explicitly.

| Format / Convention | Typical Content | Notes |
| --- | --- | --- |
| COCO JSON | 2D boxes, instance masks (polygons or RLE), keypoints, captions | De facto standard for 2D detection and segmentation |
| Pascal VOC XML | 2D boxes | Legacy but still encountered |
| YOLO text | Normalized 2D boxes per image | Simple, lacks metadata |
| KITTI labels | 3D boxes in camera coordinates | Specific axis and origin conventions |
| nuScenes schema | Relational JSON tables (scene, sample, sample_data, annotation, calibrated_sensor, ego_pose) | Good reference design for multi-sensor datasets |
| Waymo Open Dataset format | Protocol-buffer-based frames | Heavy but well documented |
| Open-source multi-sensor formats (for example OpenLABEL / ASAM standards, Scalabel, other community schemas) | Standardized scene description | Check current specifications for fields and versions |
| Cityscapes-style label images | Per-pixel semantic IDs as PNG | Requires an ID-to-class table |
| Point-cloud files (PCD, PLY, LAS/LAZ, binary arrays) | Raw clouds with fields | Declare field layout and dtype |
| Parquet / Arrow | Tabular annotations at scale | Efficient filtering and joins |

#### Convention Pitfalls in 3D Boxes

| Convention | Variants to Check |
| --- | --- |
| Axes | x forward/y left/z up, x right/y down/z forward (camera optical), NED |
| Box origin | Geometric center, bottom center, rear axle |
| Size ordering | length-width-height vs width-length-height |
| Yaw | Zero direction, positive rotation direction, range |
| Reference frame | Ego/base, sensor, world; timestamp of the pose used |
| Units | Meters vs millimeters, degrees vs radians |

A converter should be tested with a round trip (convert and convert back) and with a visual overlay check on a handful of samples, because axis and yaw sign errors produce labels that look plausible but are wrong.

```python
import numpy as np

def box3d_to_corners(center, size_lwh, yaw):
    """Corners of a yaw-rotated box in the same frame as 'center'.
    Convention: x forward, y left, z up; yaw CCW about +z; box origin at geometric center."""
    l, w, h = size_lwh
    x = np.array([ l,  l, -l, -l,  l,  l, -l, -l]) / 2.0
    y = np.array([ w, -w, -w,  w,  w, -w, -w,  w]) / 2.0
    z = np.array([-h, -h, -h, -h,  h,  h,  h,  h]) / 2.0
    c, s = np.cos(yaw), np.sin(yaw)
    R = np.array([[c, -s, 0], [s, c, 0], [0, 0, 1]])
    return (R @ np.vstack([x, y, z])).T + np.asarray(center)
```

---

### Annotation Specification and Ontology

#### Why the Specification Comes First

Annotators and models both learn whatever the specification (explicitly or implicitly) says. Disagreements between annotators are mostly *specification* defects, not annotator defects.

#### Ontology Design

| Decision | Considerations |
| --- | --- |
| Class granularity | Fine classes (forklift types) help downstream behavior but cost more labels and agreement. Choose by what the robot does differently per class |
| Hierarchy | Use a hierarchical ontology (vehicle → forklift → reach truck) to allow merging or splitting later |
| "Other"/"unknown" classes | Include explicit classes for unidentifiable or novel objects, which supports open-set evaluation |
| Attributes | Occlusion level, truncation, motion state, pose or posture, lighting condition, door state. Attributes enable slicing without new labeling |
| Stuff vs things | Decide on semantic regions (floor, wall) versus countable instances |
| Class evolution | Plan for adding classes. Keep stable IDs and a changelog |

#### Specification Contents

| Section | Content |
| --- | --- |
| Class definitions | Text definition, positive and negative examples, near-miss examples |
| Geometric rules | Box tightness, treatment of protruding parts (forks, mirrors, arms), cargo included or not, ground contact |
| Visibility rules | Minimum visible fraction, minimum number of LiDAR points, minimum pixel size to label |
| Occlusion and truncation | How to label partially visible objects, whether to label fully occluded but inferred objects |
| Ignore regions | Crowds, reflections, regions outside the sensor field, blurred areas |
| Temporal rules | Track ID persistence, how to handle re-appearing objects, interpolation rules, key-frame spacing |
| Multi-sensor consistency | Which sensor is authoritative, how to resolve disagreements, projection tolerances |
| Edge-case catalog | Reflections in glass, posters of people, mannequins, objects carried by people, sensor artifacts |
| Quality targets | Required agreement, allowed localization tolerance, review sampling rates |

Keep an **edge-case log**: each ambiguous situation encountered during labeling is recorded, decided once, and added to the specification so the decision is applied consistently thereafter.

---

### Annotation Task Types and Tool Requirements

| Task | Geometry | Tool Features Needed |
| --- | --- | --- |
| 2D detection | Axis-aligned boxes | Fast box drawing, keyboard shortcuts, attribute panels |
| Instance/semantic segmentation | Polygons, brushes, superpixels, mask refinement | Interactive segmentation assist, mask editing, layers |
| Keypoints / pose | Points with skeleton constraints, visibility flags | Skeleton templates, symmetry hints |
| 3D box in point cloud | Oriented cuboids | Multi-view (top, side, front) plus camera projection, snapping to points, ground-plane assist |
| 3D semantic/instance segmentation | Point-wise labels | Lasso/brush in 3D, clustering assist, large-cloud rendering |
| Tracking | IDs across frames | Interpolation, track timeline, ID merge/split, review by track |
| Sensor-fusion labeling | Linked 2D and 3D labels | Synchronized multi-view, projection overlays, calibration-aware linking |
| Lane/path/polyline | Polylines, splines, topology | Snapping, topology validation |
| Classification and attributes | Tags on images, frames, or sequences | Bulk tagging, hotkeys |
| Event/segment labeling | Time intervals on signals | Timeline editor with multi-sensor playback |
| Pose estimation (6D) | Rigid transform of a known CAD model | CAD overlay, alignment tools, depth-aware refinement |
| Text/OCR | Boxes plus transcriptions | Transcription fields, validation of character sets |
| Map/semantic layers | Polygons and graphs on maps | GIS-style editing, coordinate system support |

#### Core Tool Capabilities for Robotics Annotation

| Capability | Why It Matters |
| --- | --- |
| Synchronized multi-sensor viewer | Labelers need camera and LiDAR together to resolve ambiguity |
| Calibration-aware projection | Verifies 3D boxes against images and vice versa |
| Time scrubbing and playback | Sequential context improves labeling and consistency |
| Interpolation and propagation | Label key frames and interpolate, cutting effort by an order of magnitude on smooth motion |
| Model-assisted pre-labels | Humans correct instead of drawing from scratch |
| Hotkeys, templates, and minimal clicks | Throughput is dominated by interaction cost |
| Ontology and attribute enforcement | Prevents invalid combinations at entry time |
| Built-in validation rules | Rejects impossible labels before QA |
| Review and consensus workflows | Multi-stage review with comment threads |
| Audit trail | Who changed what, when, from which source |
| Role-based access and data isolation | Security and vendor management |
| API and import/export | Integrate with data pipelines instead of manual file handling |
| Scale handling | Large point clouds and long sequences without UI lag, streaming and level-of-detail rendering |
| Offline/air-gapped deployment option | Sensitive sites and customer data restrictions |

---

### Annotation Tooling Landscape

Tool capabilities, licenses, and maintenance status change quickly, so treat this as a map of categories and verify current features before choosing.

| Category | Examples (non-exhaustive) | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Open-source general annotation | CVAT, Label Studio, labelme, VGG Image Annotator, LabelImg | Free, self-hosted, extensible, many formats | Varying support for 3D and large-scale workflows, you operate it |
| Open-source or research tools for point clouds and multi-sensor | Community 3D labeling tools, Scalabel, tools built on visualization frameworks | Customizable for research needs | Often less polished, uneven maintenance |
| Commercial labeling platforms | Platforms from various vendors with managed workforces, QA, and model-assisted features | Scale, workflow, support | Cost, data leaves your boundary unless a private deployment is offered |
| Dataset curation and visualization tools | FiftyOne-style dataset explorers, embedding visualizers | Inspect, query, and fix datasets; find label errors | Complement rather than replace labeling tools |
| Visualization/debugging for robotics logs | Foxglove, RViz, Rerun-style viewers | Inspect raw multi-sensor logs and overlays | Not designed as production labeling workflows |
| Custom in-house tools | Built on web frameworks and 3D rendering libraries | Exact fit to proprietary sensors and workflows | Significant engineering and maintenance cost |

#### Build vs. Buy vs. Adapt

| Factor | Favors Open Source / Self-Hosted | Favors Commercial | Favors Custom |
| --- | --- | --- | --- |
| Data sensitivity | Strict site or customer confidentiality | Vendor offers private deployment and audits | Highly proprietary sensors |
| Scale of labeling | Small to medium internal team | Large volume with managed workforce | Unique task geometry |
| Task novelty | Standard tasks | Standard tasks with high throughput needs | Non-standard geometry or workflows |
| Engineering capacity | Moderate | Low | High |
| Long-term cost | Lower license cost, higher ops cost | Predictable per-label pricing | High upfront, lower marginal |
| Integration with pipelines | API availability decides | API availability decides | Full control |

Evaluate any tool with a **pilot**: label a representative batch (including hard cases), measure labels per hour, agreement, error rate, export correctness, and how well it handles your largest sequences.

---

### Annotation Workflow Design

```mermaid
flowchart TD
    A["Select frames or sequences to label"] --> B["Auto pre-label with current model"]
    B --> C["Task creation: batches with spec version"]
    C --> D["Annotator: correct and complete labels"]
    D --> E["Automated validation rules"]
    E -- violations --> D
    E -- pass --> F["Reviewer: sampled or full review"]
    F -- rejected --> D
    F -- accepted --> G{"Gold-set or consensus audit"}
    G -- below quality target --> H["Feedback, specification update, retraining of annotators"]
    H --> D
    G -- meets target --> I["Accepted labels merged into label store"]
    I --> J["Model-based error discovery on accepted labels"]
    J -- suspected errors --> F
    J --> K["Release"]
```

#### Workflow Parameters

| Parameter | Options and Trade-offs |
| --- | --- |
| Unit of work | Single frame (simple), short clip (consistency of tracks), full sequence (best for tracking, heavy) |
| Key-frame strategy | Label every Nth frame and interpolate. Choose $N$ from object dynamics and verify interpolation error |
| Review depth | Full second-pass review (expensive, high quality), sampled review, risk-based review of difficult tasks |
| Consensus | Multiple annotators per item with adjudication (costly, for evaluation sets and hard categories) |
| Task assignment | Route by skill and track record, hard items to experienced annotators |
| Batch size | Small batches yield faster feedback loops and earlier detection of specification problems |
| Calibration sessions | Annotators label the same items, then discuss differences, which aligns interpretations |

#### Interpolation Between Key Frames

For an object with smooth motion, linear interpolation of position between key frames and spherical linear interpolation (slerp) of orientation are standard. The interpolated error is bounded by motion nonlinearity within the gap, so large gaps or maneuvering objects need denser key frames.

$$p(t)=(1-\alpha)\,p_0+\alpha\,p_1,\qquad \alpha=\frac{t-t_0}{t_1-t_0}$$

For yaw-only boxes, interpolate the angle with wrap-around handling:

```python
import numpy as np

def lerp(p0, p1, a):
    return (1 - a) * np.asarray(p0) + a * np.asarray(p1)

def interp_yaw(y0, y1, a):
    d = (y1 - y0 + np.pi) % (2 * np.pi) - np.pi     # shortest signed difference
    return y0 + a * d

def interpolate_box(b0, b1, t0, t1, t):
    a = (t - t0) / (t1 - t0)
    return dict(center=lerp(b0["center"], b1["center"], a),
                size=lerp(b0["size"], b1["size"], a),
                yaw=interp_yaw(b0["yaw"], b1["yaw"], a))
```

A moving ego vehicle matters: interpolate in a **world or odometry frame**, not in the sensor frame, then project back using each frame's ego pose. Interpolating in the sensor frame while the sensor moves produces curved errors.

---

### Model-Assisted and Automatic Labeling

| Technique | Description | Strengths | Risks |
| --- | --- | --- | --- |
| Pre-labeling | A model proposes labels, humans correct | Large speedups when precision is good | Automation bias: annotators accept wrong proposals |
| Interactive segmentation | Click-based foundation models propose masks | Fast mask creation | Boundary errors near fine structures |
| Tracking-based propagation | Propagate labels forward/backward in time | Consistent IDs, fewer clicks | Drift and ID switches need review |
| Offline "teacher" auto-labeling | Large, non-real-time models (using future frames, multi-sensor, multiple passes) label data for training smaller real-time models | High-quality labels at scale | Teacher biases propagate into the student, errors correlate |
| Multi-view / multi-pass aggregation | Fuse observations over many frames or passes to refine static objects | Better geometry for static scenes | Does not apply to dynamic objects without motion modeling |
| Cross-modal transfer | Project labels from one sensor to another (for example camera masks to LiDAR points) | Cheap extra supervision | Projection error at edges, calibration sensitivity |
| Weak/self-supervision | Use sparse or noisy signals | Low label cost | Lower accuracy ceiling |
| Simulation | Generated labels | Perfect, cheap, rare scenarios | Domain gap |
| Synthetic augmentation of real data | Copy-paste objects, weather simulation | Rare-class enrichment | Artifacts may teach shortcuts |

#### Controls for Model-Assisted Labeling

1. **Audit sampling.** Randomly sample auto-labeled items for human verification and report the estimated error rate with a confidence interval.
2. **Provenance.** Mark every label's source (`human`, `model:v12`, `tracker`) so training and evaluation can filter or weight by source.
3. **Evaluation independence.** Do not evaluate a model on labels produced by that same model or its close relatives. Evaluation sets should be human-labeled or independently verified.
4. **Confidence-based routing.** Auto-accept only high-confidence labels in well-validated categories, route the rest to humans.
5. **Disagreement mining.** Where the teacher and the production model disagree, either one may be wrong, and these items are the most valuable to review.
6. **Bias monitoring.** Compare class statistics of auto labels vs. human labels on the same subset.

---

### Quality Assurance for Labels

#### Automated Validation Rules

Cheap deterministic checks catch many errors before any human review.

| Rule | Example |
| --- | --- |
| Schema validity | Required fields present, enum values valid |
| Geometric validity | Positive box dimensions, finite coordinates, box inside sensor field of view |
| Size plausibility | Class-specific size ranges (a "person" 5 m tall is wrong) |
| Pose plausibility | Ground contact within tolerance of the ground plane, yaw consistent with motion |
| Track consistency | Constant size for rigid objects, velocity consistent with physical limits, no teleporting |
| Cross-sensor consistency | 3D box projects onto an image region containing the matching 2D box (IoU above threshold) |
| Point-support | A 3D box contains at least the minimum number of LiDAR points stated in the specification |
| Attribute consistency | "Parked" objects have near-zero velocity |
| Duplicate detection | Overlapping boxes of the same class beyond IoU threshold |
| Temporal gaps | Missing frames within a track not marked as occluded |

```python
import numpy as np

def validate_box3d(box, class_size_ranges, lidar_pts_in_box, min_points):
    errs = []
    l, w, h = box["size"]
    if min(l, w, h) <= 0 or not np.all(np.isfinite([*box["center"], l, w, h, box["yaw"]])):
        return ["INVALID_GEOMETRY"]
    lo, hi = class_size_ranges[box["category"]]          # ((lmin,wmin,hmin), (lmax,wmax,hmax))
    if np.any(np.array([l, w, h]) < lo) or np.any(np.array([l, w, h]) > hi):
        errs.append("SIZE_OUT_OF_RANGE")
    if lidar_pts_in_box < min_points:
        errs.append("INSUFFICIENT_POINT_SUPPORT")
    return errs
```

#### Inter-Annotator Agreement

Agreement measures reveal specification quality and annotator consistency.

| Task | Agreement Metric |
| --- | --- |
| Classification | Cohen's kappa (two raters), Fleiss' kappa or Krippendorff's alpha (many raters) |
| Boxes / masks | Mean IoU between annotators; F1 at an IoU threshold after matching |
| 3D boxes | Center distance, size ratio, yaw difference between annotators |
| Tracks | ID consistency (for example IDF1 between two annotators' tracks) |
| Segments in time | Interval IoU, boundary-time difference |

Cohen's kappa corrects raw agreement $p_o$ for chance agreement $p_e$:

$$\kappa=\frac{p_o-p_e}{1-p_e}$$

Interpret kappa with care: it depends on class prevalence, and common qualitative scales are conventions rather than guarantees. Treat low agreement as a prompt to inspect the specification and examples.

```python
import numpy as np

def cohens_kappa(a, b):
    a, b = np.asarray(a), np.asarray(b)
    labels = np.unique(np.concatenate([a, b]))
    po = np.mean(a == b)
    pe = sum(np.mean(a == k) * np.mean(b == k) for k in labels)
    return (po - pe) / (1 - pe) if pe < 1 else 1.0
```

#### Gold Sets and Audits

- A **gold set** is a collection of items labeled by experts and adjudicated. Mix gold items invisibly into annotators' queues and measure each annotator's accuracy continuously.
- Keep the gold set refreshed, since annotators can memorize it.
- Use **honeypot** items that contain known tricky cases from the edge-case log.

#### Sampling-Based Acceptance

To estimate the error rate of a labeled batch by reviewing a random sample of $n$ items with $k$ found defective, use a binomial confidence interval (for example the Wilson interval). For a target of at most $\epsilon$ defects with 95% confidence and zero defects found in the sample, the required sample size is approximately

$$n\approx\frac{3}{\epsilon}$$

For example, to claim an error rate below 1% with about 95% confidence from a clean sample, review around 300 independent items. Items from the same sequence are correlated, so sample across sequences.

```python
import math

def wilson_interval(k, n, z=1.96):
    if n == 0:
        return (0.0, 1.0)
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)
```

#### Model-Based Label Error Discovery

A trained model is also a label-quality instrument.

| Technique | Idea |
| --- | --- |
| High-loss sample review | Examples where the model confidently disagrees with the label are often label errors |
| Confident-learning style analysis | Estimate the joint distribution of noisy and true labels from predicted probabilities and flag likely errors |
| Embedding-neighbor consistency | Items whose label differs from nearly all of their nearest neighbors |
| Cross-validated disagreement | Train on folds, flag held-out items with persistent disagreement |
| Temporal inconsistency | Labels that flicker between neighboring frames |
| Detector–label mismatch visualization | Show unmatched high-confidence predictions (missed labels) and unmatched labels (spurious labels) |

Many apparent "false positives" in evaluation are missed labels. Systematically reviewing the highest-scoring unmatched predictions is among the highest-yield label-cleaning activities.

#### Label Noise Handling in Training

| Strategy | Notes |
| --- | --- |
| Clean the labels | Preferred when affordable |
| Robust losses, label smoothing | Tolerate moderate noise |
| Sample reweighting by label source or confidence | Down-weight auto-labels or low-agreement items |
| Noise-aware evaluation | Use cleaner, human-verified evaluation data even if training data is noisy |

---

### Dataset Curation and Data Selection

#### Deduplication and Diversity

Robot logs contain long stretches of near-identical frames (stationary robot, repeated route). Labeling all of them wastes budget and biases training.

| Technique | Description |
| --- | --- |
| Temporal subsampling | Select frames by time or distance traveled rather than at the native rate |
| Perceptual hashing | Detect near-duplicate images cheaply |
| Embedding-based dedup | Remove items closer than a distance threshold in a learned feature space |
| Coreset / k-center selection | Choose a subset that covers the feature space |
| Stratified sampling | Sample by class, range, lighting, site, weather to meet coverage targets |
| Hard-example mining | Prioritize frames where the model errs, is uncertain, or disagrees with another model |
| Active learning | Iteratively select the most informative items for labeling (uncertainty, diversity, expected model change) |
| Scenario mining | Query for specific situations (pedestrian crossing aisle, pallet occlusion) using metadata and learned retrieval |

```python
import numpy as np

def greedy_k_center(embeddings, k, seed=0):
    """Pick k diverse items (greedy farthest-point sampling) from (N,D) embeddings."""
    rng = np.random.default_rng(seed)
    n = len(embeddings)
    chosen = [int(rng.integers(n))]
    d = np.linalg.norm(embeddings - embeddings[chosen[0]], axis=1)
    for _ in range(k - 1):
        nxt = int(np.argmax(d))
        chosen.append(nxt)
        d = np.minimum(d, np.linalg.norm(embeddings - embeddings[nxt], axis=1))
    return chosen
```

Active-learning selection based on model uncertainty can over-select ambiguous or mislabeled outliers and redundant batches. Combine uncertainty with diversity, and validate the benefit against random sampling at the same label budget.

#### Coverage Analysis

Define a **coverage matrix** over the factors that matter and track its fill:

| Axis | Example Bins |
| --- | --- |
| Class | pedestrian, forklift, pallet, cart, unknown |
| Range | 0–5 m, 5–10 m, 10–20 m, beyond 20 m |
| Occlusion | none, partial, heavy |
| Lighting | bright, dim, backlit, night |
| Surface/environment | matte floor, reflective floor, outdoor, dock |
| Site | each site separately |
| Sensor/hardware revision | each revision |
| Motion | stationary ego, slow, fast |

Empty or sparse cells are explicit collection and labeling targets. Report model metrics per cell alongside the number of labeled instances, since a high metric in a nearly empty cell is meaningless.

#### Class Imbalance

| Approach | Notes |
| --- | --- |
| Targeted collection and labeling of rare classes | Best long-term solution |
| Re-sampling (repeat-factor sampling, class-aware sampling) | Cheap and common |
| Loss re-weighting / focal loss | Algorithmic compensation |
| Copy-paste or synthetic augmentation | Needs realism checks |
| Separate rare-class evaluation set | Prevents averages from hiding rare-class failure |

---

### Splits, Leakage, and Evaluation Sets

#### Splitting Rules

| Rule | Reason |
| --- | --- |
| Split by **sequence, scene, site, or time block**, never by random frame | Adjacent frames are near-duplicates |
| Keep entire **locations/routes** together when generalization to new places matters | Prevents memorizing the environment |
| Hold out at least one **entire site or hardware revision** for generalization testing | Measures transfer, not memorization |
| Use a **temporal holdout** (train on earlier data, test on later) when drift matters | Mirrors deployment |
| Keep a **frozen golden test set** with restricted access | Prevents implicit tuning |
| Keep a **rolling hard-case set** for regression tracking | Captures newly discovered failures |
| Perform deduplication **across** splits | Near-duplicates across splits inflate results |

#### Leakage Sources

| Leakage | Example |
| --- | --- |
| Frame-level split | Neighbouring frames in train and test |
| Same physical scene in train and test via different sequences | Repeated route at different times |
| Label leakage through pre-labeling | Test labels produced by a model trained on test-like data |
| Hyperparameter tuning on test | Repeated evaluation and selection |
| Shared augmentation seeds or preprocessing statistics computed on all data | Normalization stats from test data |
| Duplicate objects across splits | Same pallet or person appears in both |

A defensive check is to compute embedding nearest-neighbor distances from each test item to the training set and review items that are suspiciously close.

```python
import numpy as np

def leakage_report(train_emb, test_emb, thresh):
    """Count test items whose nearest train neighbor is closer than thresh."""
    close = 0
    for e in test_emb:
        if np.min(np.linalg.norm(train_emb - e, axis=1)) < thresh:
            close += 1
    return close / max(len(test_emb), 1)
```

For large datasets, replace the brute-force loop with an approximate-nearest-neighbor index.

---

### Data Loading and Training Pipelines

| Concern | Practice |
| --- | --- |
| Sequential I/O | Pack samples into shards (tar, TFRecord, Parquet row groups) and read sequentially, shuffling at shard and buffer level |
| Decoding bottleneck | Parallel workers, hardware JPEG decode where available, pre-decoded caches for small images |
| Point-cloud loading | Binary arrays with fixed dtype, voxelization on GPU if CPU-bound |
| Sample definition | Define the sample as a synchronized multi-sensor window with its calibration and ego pose, built by the extractor, not by the training loop |
| Determinism | Seeded shuffling, recorded dataset version and shard order |
| Weighted sampling | Use label provenance, class balance, and site weights explicitly |
| Streaming from object storage | Local caching and prefetching to hide latency |
| Data validation at load time | Assert shapes, dtypes, finite values, and timestamp deltas to fail fast on corrupted shards |

```python
import io, json, tarfile
import numpy as np

class ShardReader:
    """Minimal sequential reader for tar shards containing <key>.json and <key>.npy files."""
    def __init__(self, path):
        self.path = path

    def __iter__(self):
        with tarfile.open(self.path) as tf:
            current_key, buf = None, {}
            for m in tf:
                if not m.isfile():
                    continue
                key, ext = m.name.rsplit(".", 1)
                if key != current_key and buf:
                    yield current_key, buf
                    buf = {}
                current_key = key
                data = tf.extractfile(m).read()
                buf[ext] = json.loads(data) if ext == "json" else np.load(io.BytesIO(data))
            if buf:
                yield current_key, buf
```

Reading tar members in order assumes the writer groups all files of one sample contiguously. Production loaders also handle shuffling, sharding across workers, and error recovery.

---

### Augmentation and Synthetic Data

| Technique | Applicable To | Caution |
| --- | --- | --- |
| Photometric (brightness, contrast, noise, blur) | Images | Should match plausible sensor variation |
| Geometric (flip, scale, crop, rotate) | Images and point clouds | Flipping can invalidate left/right semantics or traffic conventions. Keep box and calibration transforms consistent |
| Point-cloud augmentation (global rotation, jitter, dropout, ground-truth object sampling) | LiDAR | Must preserve physical plausibility, especially point density vs. range |
| Weather/degradation simulation | Images and LiDAR | Physics-inspired models are approximate |
| Copy-paste of objects | Rare-class enrichment | Context and lighting mismatch teaches artifacts |
| Domain randomization in simulation | Synthetic data | Wide variation helps transfer but is not guaranteed |
| Sim-to-real adaptation | Synthetic plus real | Tag synthetic data and evaluate only on real data for deployment decisions |

Keep augmentation **out of the stored dataset** when possible (apply it in the loader), so the dataset remains the ground truth source and augmentation policies are experiment parameters rather than data.

For synthetic data, tag provenance (`source: sim`), simulator version, and randomization parameters, and always evaluate on real held-out data.

---

### Privacy, Security, Licensing, and Governance

| Area | Requirements and Practices |
| --- | --- |
| Personal data | Faces, license plates, voices, and identifiable people in camera or audio data may be regulated (for example by data-protection laws such as GDPR where applicable). Apply anonymization (blurring, masking) early in the pipeline and keep the unprocessed original only if justified and protected. Legal requirements depend on jurisdiction and use, so obtain legal review |
| Customer/site confidentiality | Warehouse layouts, proprietary equipment, and product information may be contractually restricted. Restrict by access control, and consider annotation vendors with private deployment |
| Access control | Role-based permissions per dataset and per sensor. Least privilege. Separate access for raw and anonymized data |
| Encryption | Encrypt at rest and in transit. Manage keys centrally |
| Audit logging | Record who accessed or exported what |
| Annotation workforce security | Vetted staff, restricted environments, no local copies, watermarking for leak tracing |
| Retention | Retention periods per data class, automated deletion, and the ability to delete specific subjects on request where required |
| Licensing | Track licenses of external datasets, pretrained models, and tools. Some licenses forbid commercial use or impose share-alike terms. Record license per source in the catalog |
| Dataset documentation | Maintain a datasheet or data card for each dataset: motivation, composition, collection process, labeling process, known limitations, intended and prohibited uses |
| Bias and fairness | Check coverage across environments and demographic variation in person detection. Evaluate performance per slice |
| Safety-relevant data | Preserve incident data with chain of custody if needed for investigation |

#### Anonymization Pipeline Notes

- Run detectors for faces and plates and blur the regions. Detectors miss some instances, so combine with conservative blur margins and periodic human audits.
- Anonymization changes pixels and can affect model behavior. Record that training data were anonymized and, where relevant, evaluate on anonymized data.
- Point clouds can reveal identifiable shapes, and depth or LiDAR may also be subject to policy. Check your own requirements.

---

### Data Quality Monitoring

| Monitor | Signal | Action |
| --- | --- | --- |
| Ingestion health | Fraction of logs failing validation | Fix collection or driver issues |
| Calibration drift | Reprojection or alignment residuals across logs | Recalibrate, flag affected data |
| Label statistics | Class frequencies, box size distributions, objects per frame over label versions | Detect labeling drift or spec changes |
| Annotator metrics | Throughput, agreement, gold accuracy, rework rate | Coaching and routing |
| Dataset drift | Embedding distribution of new data vs. training data | Trigger collection and relabeling |
| Model–label disagreement rate | Share of high-confidence predictions disagreeing with labels | Detect label problems |
| Coverage completeness | Coverage matrix fill rate | Target collection |
| Storage and cost | Growth rate, hot vs. archive share | Adjust retention and sampling |

```python
import numpy as np

def population_stability_index(expected, actual, bins=10, eps=1e-6):
    """PSI between a reference and a new sample of a scalar feature (e.g., box height)."""
    edges = np.quantile(expected, np.linspace(0, 1, bins + 1))
    edges[0], edges[-1] = -np.inf, np.inf
    e = np.histogram(expected, edges)[0] / len(expected) + eps
    a = np.histogram(actual, edges)[0] / len(actual) + eps
    return float(np.sum((a - e) * np.log(a / e)))
```

PSI thresholds used in practice (for example, values above roughly 0.2 treated as notable) are rules of thumb [Inference]. Calibrate alert levels against your own history.

---

### Worked Example: Dataset Release Pipeline

The following self-contained program builds a small synthetic catalog of sequences, splits by sequence and site, validates labels, computes class statistics and inter-annotator agreement, estimates label error with a confidence interval, and writes a release manifest with content hashes.

```python
import hashlib
import json
import math
import numpy as np
from collections import Counter, defaultdict

rng = np.random.default_rng(3)

CLASSES = ["person", "forklift", "pallet"]
SIZE_RANGE = {  # ((l,w,h) min), ((l,w,h) max)  in meters
    "person":   ((0.3, 0.3, 1.0), (1.2, 1.2, 2.2)),
    "forklift": ((2.0, 1.0, 1.8), (4.0, 2.0, 3.0)),
    "pallet":   ((0.8, 0.8, 0.1), (1.4, 1.4, 2.0)),
}


# ---------- 1. Synthetic catalog and labels ----------
def make_catalog(n_seq=60):
    seqs = []
    for i in range(n_seq):
        site = ["site_a", "site_b", "site_c"][i % 3]
        n_frames = int(rng.integers(20, 40))
        frames = []
        for f in range(n_frames):
            anns = []
            for _ in range(int(rng.integers(0, 5))):
                c = str(rng.choice(CLASSES, p=[0.55, 0.15, 0.30]))
                lo, hi = SIZE_RANGE[c]
                size = rng.uniform(lo, hi)
                if rng.random() < 0.03:                    # inject bad labels
                    size = size * rng.choice([0.2, 5.0])
                anns.append(dict(category=c, size=[float(x) for x in size],
                                 center=[float(x) for x in rng.uniform(-30, 30, 3)],
                                 yaw=float(rng.uniform(-math.pi, math.pi))))
            frames.append(dict(frame_idx=f, annotations=anns))
        seqs.append(dict(sequence_id=f"seq_{i:04d}", site=site, month=int(i % 12) + 1,
                         frames=frames))
    return seqs


# ---------- 2. Validation ----------
def validate(ann):
    l, w, h = ann["size"]
    if min(l, w, h) <= 0:
        return "INVALID_GEOMETRY"
    lo, hi = SIZE_RANGE[ann["category"]]
    if any(v < a for v, a in zip(ann["size"], lo)) or any(v > b for v, b in zip(ann["size"], hi)):
        return "SIZE_OUT_OF_RANGE"
    return None


# ---------- 3. Splits by sequence and site ----------
def split_sequences(seqs):
    test_site = "site_c"                                   # whole-site holdout
    in_dom = [s for s in seqs if s["site"] != test_site]
    held = [s for s in seqs if s["site"] == test_site]
    in_dom_sorted = sorted(in_dom, key=lambda s: s["sequence_id"])
    order = rng.permutation(len(in_dom_sorted))
    cut = int(0.8 * len(order))
    train = [in_dom_sorted[i] for i in order[:cut]]
    val = [in_dom_sorted[i] for i in order[cut:]]
    return dict(train=train, val=val, test_heldout_site=held)


# ---------- 4. Statistics ----------
def class_counts(seqs):
    c = Counter()
    for s in seqs:
        for fr in s["frames"]:
            for a in fr["annotations"]:
                c[a["category"]] += 1
    return dict(c)


def cohens_kappa(a, b):
    a, b = np.asarray(a), np.asarray(b)
    labels = np.unique(np.concatenate([a, b]))
    po = np.mean(a == b)
    pe = sum(np.mean(a == k) * np.mean(b == k) for k in labels)
    return float((po - pe) / (1 - pe)) if pe < 1 else 1.0


def wilson(k, n, z=1.96):
    if n == 0:
        return 0.0, 1.0
    p = k / n
    d = 1 + z * z / n
    c = (p + z * z / (2 * n)) / d
    h = z * math.sqrt(p * (1 - p) / n + z * z / (4 * n * n)) / d
    return max(0.0, c - h), min(1.0, c + h)


# ---------- 5. Run ----------
def main():
    seqs = make_catalog()
    issues = defaultdict(int)
    total = 0
    for s in seqs:
        for fr in s["frames"]:
            for a in fr["annotations"]:
                total += 1
                e = validate(a)
                if e:
                    issues[e] += 1
    bad = sum(issues.values())
    lo, hi = wilson(bad, total)
    print(f"labels checked        : {total}")
    print(f"validation failures   : {bad} ({dict(issues)})")
    print(f"failure rate (95% CI) : {bad/total:.3%}  [{lo:.3%}, {hi:.3%}]")

    # Simulated two-annotator class labels on a 500-object overlap set
    truth = rng.choice(CLASSES, size=500, p=[0.55, 0.15, 0.30])
    def noisy(t, p_err):
        out = t.copy()
        flip = rng.random(len(t)) < p_err
        out[flip] = rng.choice(CLASSES, size=int(flip.sum()))
        return out
    k = cohens_kappa(noisy(truth, 0.05), noisy(truth, 0.08))
    print(f"inter-annotator kappa : {k:.3f}")

    splits = split_sequences(seqs)
    train_ids = {s["sequence_id"] for s in splits["train"]}
    val_ids = {s["sequence_id"] for s in splits["val"]}
    held_ids = {s["sequence_id"] for s in splits["test_heldout_site"]}
    assert not (train_ids & val_ids) and not (train_ids & held_ids) and not (val_ids & held_ids)
    for name, group in splits.items():
        print(f"{name:<18}: {len(group):3d} sequences, class counts {class_counts(group)}")

    manifest = dict(
        dataset="warehouse_demo", version="0.1.0",
        splits={k: sorted(s["sequence_id"] for s in v) for k, v in splits.items()},
        validation_failures=dict(issues),
    )
    blob = json.dumps(manifest, sort_keys=True).encode()
    manifest["manifest_sha256"] = hashlib.sha256(blob).hexdigest()
    print(f"manifest sha256       : {manifest['manifest_sha256'][:16]}...")
    with open("manifest_demo.json", "w") as f:
        json.dump(manifest, f, indent=2)


if __name__ == "__main__":
    main()
```

**Output**

The program prints the number of labels checked, the count and types of validation failures with a Wilson confidence interval (the injected defect rate of about 3% should be reflected in the interval, subject to random variation), a Cohen's kappa for two simulated annotators (expected to be high but below 1, given the 5% and 8% simulated error rates), the number of sequences and class counts for each split, and a truncated hash of the release manifest. The script writes `manifest_demo.json` to the working directory. Exact numbers depend on the seed.

**What the example demonstrates:**

- Split assignment by sequence with a whole-site holdout, and an explicit assertion that splits do not overlap.
- Automated geometric validity checks and an error-rate estimate with a confidence interval.
- Agreement measurement between annotators using a chance-corrected statistic.
- A manifest with a content hash that identifies a dataset release immutably.

---

### Worked Example: Annotation Task Configuration

A declarative task configuration keeps the tool, the specification, and the QA rules consistent. The schema below is illustrative and tool-agnostic.

```yaml
task:
  name: warehouse_lidar_camera_tracking
  spec_version: wp_spec_v6
  ontology: wp_ontology_v3
  unit_of_work: clip_10s
  keyframe_interval_s: 0.5            # interpolate between key frames
  interpolation: {position: linear, yaw: shortest_angle, frame: odom}

inputs:
  sensors: [lidar_top, cam_front, cam_left, cam_right]
  require_calibration_version: calib_2025_05
  prelabel_model: detector_v12         # provenance stored on every pre-label

classes:
  - {name: person,   geometry: box3d, min_points: 5,  attributes: [posture, occlusion, carrying_load]}
  - {name: forklift, geometry: box3d, min_points: 20, attributes: [moving, forks_raised, occlusion]}
  - {name: pallet,   geometry: box3d, min_points: 20, attributes: [stacked, wrapped]}
  - {name: unknown_obstacle, geometry: box3d, min_points: 10, attributes: [occlusion]}

validation:
  - {rule: size_in_range, severity: error}
  - {rule: point_support_ge_min_points, severity: error}
  - {rule: projects_into_camera_box_iou_ge, value: 0.3, severity: warning}
  - {rule: track_velocity_le, value_mps: 6.0, class: person, severity: error}
  - {rule: no_duplicate_boxes_iou_gt, value: 0.7, severity: error}

review:
  stages:
    - {name: annotate, role: annotator}
    - {name: review, role: reviewer, sample_rate: 0.3, escalate_below_score: 0.9}
    - {name: adjudicate, role: lead, trigger: disagreement}
  gold_injection_rate: 0.05
  acceptance:
    min_gold_f1_at_iou_0.5: 0.92      # illustrative
    max_sample_defect_rate: 0.02      # illustrative

export:
  formats: [parquet, coco_json]
  frame: base_link
  provenance_fields: [source, annotator_id, tool_version, spec_version]
```

All numeric thresholds above are illustrative placeholders [Inference]. Derive real values from pilot measurements and the accuracy the downstream system requires.

---

### Annotation Cost, Throughput, and Planning

A simple model helps budget and compare strategies.

$$\text{Cost}\approx N_{\text{items}}\Big[t_{\text{label}}+p_{\text{review}}\,t_{\text{review}}+p_{\text{rework}}\,(t_{\text{label}}\cdot r)\Big]\cdot c_{\text{hour}}$$

where $t_{\text{label}}$ is the average time to label an item, $p_{\text{review}}$ the review fraction, $p_{\text{rework}}$ the fraction sent back, and $r$ the relative effort of rework. Pre-labeling reduces $t_{\text{label}}$ if precision is high, and increases it if annotators spend more time deleting wrong proposals than drawing new ones, so measure rather than assume.

| Lever | Effect |
| --- | --- |
| Key-frame interpolation | Cuts per-frame cost for tracked objects |
| Pre-labeling | Reduces drawing, introduces automation bias |
| Clear specification | Reduces rework and adjudication |
| Smaller, faster feedback batches | Catches spec problems early |
| Data selection | Avoids labeling redundant data |
| Tool ergonomics | Large cumulative effect through hotkeys and workflow |
| Active learning | Cheaper per unit of model improvement, when validated |

Rough guideline: complex 3D sensor-fusion labels cost far more per frame than 2D boxes, so selecting which frames to label is usually the highest-leverage cost decision [Inference].

---

### Integrating With the Robotics Software Stack

| Integration Point | Practice |
| --- | --- |
| ROS 2 / middleware | Record with a consistent topic list and QoS, convert logs to the dataset format with a deterministic extractor, store schema versions |
| TF and calibration | Export the full transform tree and calibration with each sequence, attach validity intervals |
| Time handling | Use acquisition timestamps for synchronization, resample or associate across sensors with explicit tolerance, record the maximum association error per sample |
| Simulation | Use the same schema for sim and real, tag `domain: sim` |
| Evaluation | Evaluators consume the same manifests and label versions as training, so metrics are tied to dataset versions |
| CI/CD | Dataset validation and a small smoke-test dataset run in CI. Full evaluations on scheduled pipelines |
| Experiment tracking | Log dataset version, label version, code commit, and configuration for every training run |
| Fleet deployment | Trigger definitions are versioned configuration deployed to robots, with data upload policies and bandwidth budgets |

#### Extractor Design

The extractor turns raw logs into training-ready samples. It should be:

1. **Deterministic**: same inputs and code version produce identical outputs.
2. **Idempotent**: re-running does not duplicate or corrupt outputs.
3. **Parallelizable**: process sequences independently.
4. **Strict**: fail loudly on missing calibration or inconsistent timestamps, never silently interpolate over large gaps.
5. **Annotated**: write the maximum time-association error and any dropped-message counts into per-sample metadata.

```python
import numpy as np

def associate_nearest(ref_stamps, other_stamps, max_dt):
    """For each reference stamp, index of nearest 'other' stamp within max_dt, else -1.
    Both inputs must be sorted ascending (seconds on a common clock)."""
    idx = np.searchsorted(other_stamps, ref_stamps)
    out = np.full(len(ref_stamps), -1, dtype=int)
    for i, (t, j) in enumerate(zip(ref_stamps, idx)):
        cands = [k for k in (j - 1, j) if 0 <= k < len(other_stamps)]
        if not cands:
            continue
        k = min(cands, key=lambda c: abs(other_stamps[c] - t))
        if abs(other_stamps[k] - t) <= max_dt:
            out[i] = k
    return out
```

---

### Operational Practices and Team Organization

| Practice | Description |
| --- | --- |
| Data owner per dataset | A named person accountable for quality, access, and lifecycle |
| Specification review board | Cross-functional group (perception, planning, safety, operations) approves ontology changes |
| Labeling feedback channel | Annotators can flag ambiguous cases, and answers flow into the edge-case log |
| Release notes | Every dataset and label release lists changes, known issues, and statistics diffs |
| Deprecation policy | Old versions remain reproducible for a defined period, with clear marking of known-bad versions |
| Incident response for data bugs | Procedure to identify affected models and retrain when a labeling or extraction bug is found |
| Onboarding documentation | Specification, examples, tool tutorials, and a qualification test for new annotators |
| Regular label audits | Scheduled random audits independent of the labeling vendor |

---

### Common Pitfalls

| Pitfall | Effect | Remedy |
| --- | --- | --- |
| Editing raw data in place | Irreproducible experiments, lost evidence | Immutable raw tier, derived artifacts only |
| Labels and data stored in the same mutable folder | Cannot tell which label version trained a model | Independent label versioning and manifests |
| Vague or evolving specification without a changelog | Inconsistent labels across batches | Versioned specification, edge-case log |
| Random frame-level splits | Inflated metrics through leakage | Split by sequence, scene, site, or time |
| Ignoring time synchronization in labeling | Labels misaligned between sensors | Timestamp-based association with logged tolerance, calibration validity checks |
| Wrong box convention in conversion | Plausible-looking but incorrect labels | Explicit convention docs, round-trip and overlay tests |
| Interpolating labels in the sensor frame while moving | Curved, biased interpolation error | Interpolate in odometry or world frame |
| Trusting pre-labels blindly | Automation bias, propagated model errors | Audit samples, track label provenance, measure correction rates |
| Evaluating on auto-labeled data from related models | Optimistic metrics | Human-verified, independent evaluation sets |
| Annotator quality measured only by speed | Fast but wrong labels | Gold sets, agreement, review sampling |
| Labeling all frames at native rate | Wasted budget on near-duplicates | Distance- or novelty-based selection |
| Chasing uncertainty-only active learning | Selecting outliers and mislabeled items | Combine with diversity, validate against random baseline |
| Treating dataset size as the goal | Redundant data, rare cases still missing | Coverage matrix, targeted mining |
| Many small files on network storage | Slow training, high metadata load | Sharding and sequential reads |
| No privacy processing before sharing with annotators | Regulatory and contractual exposure | Early anonymization, access control, private deployments |
| Unlicensed or restricted external data in production training | Legal risk | License tracking in the catalog |
| Silent schema drift in message types | Corrupt extraction | Schema registry, ingestion validation |
| No unbiased sample alongside triggered data | Cannot estimate operational rates | Maintain random baseline sampling |
| One-off labeling projects with no feedback loop | Dataset ages as the deployment changes | Continuous data engine with monitoring and triggers |
| Undocumented dataset limitations | Misuse and unrealistic expectations | Datasheets and data cards |

---

**Conclusion**

Dataset management and annotation tooling form the data infrastructure of a perception program. The technical foundation is an immutable raw tier, a searchable catalog with stable identifiers, independently versioned calibration and labels, and manifest-based dataset releases with lineage. On top of that sit a precise annotation specification, tooling that is calibration-aware and multi-sensor, model-assisted workflows with provenance and audit sampling, layered quality assurance (automated validation, agreement metrics, gold sets, model-based error discovery), and curation that favors coverage, diversity, and hard cases over raw volume. Leak-free splits by sequence, site, and time, a frozen golden evaluation set, privacy and licensing controls, drift and quality monitoring, and a closed loop from fleet triggers back into collection and labeling keep the dataset aligned with real deployment. Because tools, formats, and legal requirements change, pilot candidate tools on representative hard data, pin versions, and document every decision in the specification and dataset cards.

**Related Topics**

- Sensor calibration (intrinsic, extrinsic, temporal) and calibration validity tracking
- ROS 2 recording, MCAP, and log-processing pipelines
- Perception evaluation metrics and benchmark design
- Active learning, semi-supervised learning, and self-supervised pre-training for perception
- Auto-labeling and offline teacher models for 3D perception
- Simulation, synthetic data generation, and sim-to-real validation
- Data-centric AI: label-noise detection and dataset debugging
- MLOps for perception: experiment tracking, model registries, and continuous training
- Privacy engineering and anonymization for camera and LiDAR data
- Fleet data engines, trigger design, and edge-to-cloud data transfer
- Scenario-based testing and scenario mining
- Data governance, datasheets for datasets, and compliance for robotics data