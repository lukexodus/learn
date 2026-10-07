## Data Management for Simulation and Field Test Results


### Purpose and Scope

Verification and Validation (V&V) of software and robotic systems produces large volumes of heterogeneous evidence: simulation logs, sensor recordings, telemetry, test verdicts, configuration snapshots, and analysis artifacts. Data management is the discipline of capturing, structuring, storing, versioning, retrieving, and retiring that evidence so that any V&V claim (e.g., "the planner meets its collision-avoidance requirement") can be traced to the data that supports it and reproduced later.

**Key Points**

- Evidence is only as trustworthy as its provenance: the software version, configuration, environment, and hardware that produced it must be recorded with it.
- Simulation data and field data differ in volume, fidelity, noise, and cost of re-collection, and they require different retention and validation policies.
- Reproducibility, traceability, integrity, and accessibility are the four core quality attributes of a V&V data management system.
- Data management decisions (formats, schemas, storage tiers) are hard to change after data accumulates, so they should be made early.

### Data Categories

| Category | Typical Content | Typical Volume | Re-collectable? |
| --- | --- | --- | --- |
| Simulation raw output | Physics state, sensor models, scenario logs | GB to TB per campaign | Yes (if seed and versions are captured) |
| Simulation derived data | Metrics, verdicts, coverage maps | MB to GB | Yes |
| Field raw recordings | Camera, LiDAR, IMU, GNSS, CAN bus, actuator commands | 0.1 to several TB per hour of operation | No (weather, site, and conditions are unique) |
| Field annotations | Ground truth labels, event markers, operator notes | MB to GB | Costly |
| Test metadata | Test case ID, requirement links, operator, date, site | KB | No |
| Configuration snapshots | Software commit, parameters, calibration files, container image digest | KB to MB | Must be captured at run time |
| Analysis artifacts | Notebooks, plots, reports, statistical summaries | MB | Yes, given inputs |

### Core Principles

#### Provenance and Lineage

Provenance records how a data item came to exist. A minimal provenance record for a test run includes:

- Unique run identifier
- Source code revision (e.g., Git commit hash) and build identifier
- Container image digest or environment lockfile
- Parameter and configuration set (including random seeds)
- Simulator name and version, scenario or map identifiers
- Hardware identifier (vehicle or robot serial, sensor serial numbers, calibration version) for field data
- Operator, date, time, and location
- Upstream data inputs (for derived data)

Lineage extends this to a directed graph: raw data leads to processed data, which leads to metrics, which lead to a verdict, which leads to a requirement's pass/fail status.

#### Reproducibility

A simulation run is reproducible when the same inputs, code, configuration, and seeds yield the same outputs, within a stated tolerance. Full bitwise determinism is often unattainable (multithreading, GPU floating-point behavior, and wall-clock coupling can break it), so the reproducibility target should be stated explicitly, such as "same verdict" or "metrics within 1%". Behavior may vary by simulator, hardware, and thread scheduling.

#### Traceability

Bidirectional traceability links requirements, test cases, runs, data, and verdicts. From a requirement one can find every run that exercised it; from a data file one can find which requirement it supports.

#### Integrity and Immutability

Raw evidence should be treated as write-once. Common techniques:

- Content-addressed storage (identifier derived from a cryptographic hash of the content)
- Checksums recorded at ingest and verified periodically
- Object-store retention or "object lock" policies
- Separate storage locations for raw and derived data so derived data can be regenerated without touching originals

### Data Lifecycle

```mermaid
flowchart LR
    A[Capture] --> B[Ingest and Validate]
    B --> C[Catalog and Index]
    C --> D[Store by Tier]
    D --> E[Process and Analyze]
    E --> F[Report and Trace]
    F --> G[Archive]
    G --> H[Retention Review]
    H -->|expired| I[Secure Deletion]
    H -->|retained| G
    E -->|derived data| C
```

**Lifecycle stages**

1. **Capture**: Loggers on robots, simulator recorders, and CI jobs emit data with embedded metadata.
2. **Ingest and validate**: Transfer from vehicle or CI runner to central storage; verify checksums, schema conformance, completeness, and timestamp sanity.
3. **Catalog and index**: Register the run in a metadata catalog to make it searchable.
4. **Store by tier**: Place data on hot, warm, or cold storage based on access patterns.
5. **Process and analyze**: Compute metrics, extract events, compare against oracles.
6. **Report and trace**: Link results to requirements and produce evidence packages.
7. **Archive and retire**: Move to cold storage; delete when the retention period ends and no legal or safety hold applies.

### Simulation Data Management

#### Sources of Volume and Variability

Large simulation campaigns (scenario sweeps, Monte Carlo runs, regression suites) can generate thousands to millions of runs. Each run has parameters, a seed, and outputs. Management concerns include:

- **Parameter-space bookkeeping**: Record the full parameter vector of each run, not only the campaign name.
- **Seed management**: Store seeds for every stochastic component (scenario generator, sensor noise, physics solver, agent behaviors).
- **Simulator versioning**: Simulator upgrades change results. Pin the version per campaign and store it in metadata.
- **Selective logging**: Log full-fidelity data only for failing or flagged runs, and summaries for passing runs, with a policy to re-run passing cases at full fidelity if required.

#### Example: Simulation Run Manifest

**Example**

```yaml
run_id: sim-2026-09-29-000417
campaign: aeb-regression-v12
requirement_ids: [REQ-SAFE-014, REQ-SAFE-015]
software:
  git_commit: 9f3c2ab7e1d04c58a6b1f2e9d7c30a4b5e6f8091
  image_digest: sha256:4d1e...c9a2
simulator:
  name: example-sim
  version: 4.2.1
scenario:
  id: pedestrian-crossing-017
  map: urban-block-03
  parameters:
    ego_speed_mps: 13.9
    pedestrian_delay_s: 1.2
    friction_coeff: 0.7
seeds:
  scenario_gen: 884201
  sensor_noise: 17
  physics: 3
artifacts:
  trace: s3://vv-evidence/sim/2026/09/29/000417/trace.parquet
  video: s3://vv-evidence/sim/2026/09/29/000417/render.mp4
  checksums: s3://vv-evidence/sim/2026/09/29/000417/SHA256SUMS
verdict:
  result: pass
  min_time_to_collision_s: 1.84
  oracle: ttc_threshold_v3
```

#### Simulation Results Storage Patterns

- **Columnar formats (Parquet, Arrow)** for time-series traces and metrics, enabling efficient filtered queries across many runs.
- **Object storage** for large binary artifacts (rendered video, point clouds).
- **Relational or document database** for run manifests and verdicts.
- **Partitioning** by campaign, date, and scenario ID to make queries and lifecycle policies efficient.

### Field Test Data Management

#### Distinguishing Characteristics

Field data is expensive, unrepeatable, and subject to real-world constraints:

- Data is collected on unreliable or intermittent networks and often moved by physical media.
- Sensors from different vendors use different clocks, rates, and formats.
- Personal data (faces, license plates, voices, location traces) may be captured, creating privacy obligations.
- Environmental conditions (weather, lighting, terrain, radio interference) materially affect results and must be recorded.

#### Capture and Logging Formats

Common formats in robotics include ROS bag files (ROS 1 `.bag`; ROS 2 rosbag2 with SQLite3 or MCAP storage), MCAP, vendor-specific binary logs, and CSV or Parquet for tabular telemetry. Format choice should consider indexing support, compression, schema embedding, and tooling availability. Supported features vary by version and tool.

#### Time Synchronization

Correct fusion and replay of multi-sensor data requires consistent timestamps. Practices include:

- Distributing a common time source (GNSS, PTP/IEEE 1588, or NTP where accuracy needs are modest)
- Recording both sensor-native timestamps and host receive timestamps
- Storing measured clock offset and drift estimates as metadata
- Validating timestamp monotonicity and detecting gaps at ingest

The offset between two clocks can be modeled as:

$$t_B = t_A + \delta + \rho\,(t_A - t_0)$$

where $\delta$ is the offset at reference time $t_0$ and $\rho$ is the relative drift rate.

#### Field Test Metadata Checklist

**Example**

```yaml
test_id: field-2026-09-27-run-06
site: proving-ground-north
vehicle_id: ROBOT-A17
operator: op-042
weather:
  temperature_c: 29
  precipitation: none
  wind_mps: 3.2
software:
  git_commit: 2b8e7d4f...
  parameter_set: params-v57.yaml
calibration:
  camera_extrinsics: calib-2026-09-20
  lidar_intrinsics: calib-2026-09-18
test_case_ids: [TC-NAV-102, TC-NAV-103]
events:
  - {t: 132.4, type: manual_takeover, note: "obstacle misclassified"}
data_files:
  - rosbag2/run06_0.mcap
  - telemetry/run06.parquet
integrity:
  sha256_manifest: SHA256SUMS
privacy_review: pending
```

### Metadata and Cataloging

A catalog makes evidence discoverable. Effective catalogs include:

- A controlled vocabulary for scenario types, failure modes, sensors, and sites
- Foreign keys to requirements, test cases, and defect reports
- Searchable event annotations (e.g., "hard brake", "localization loss")
- Links from each derived dataset to its input datasets

Tool categories that fill this role include data lake catalogs, experiment trackers, and data versioning tools. Selection depends on scale, team skills, and compliance needs.

### Data Versioning and Configuration Management

Code versioning alone does not capture data state. Complementary approaches:

| Approach | Description | Best Fit |
| --- | --- | --- |
| Git for small text artifacts | Manifests, scenario definitions, oracles, parameter files | Small, diff-friendly files |
| Data version control tools (e.g., DVC, lakeFS, Git LFS) | Version pointers to large files stored in object storage | Datasets and model inputs |
| Immutable content-addressed stores | Identity by hash; no overwrites | Raw evidence |
| Snapshot tags | Named, immutable dataset versions (e.g., `dataset-v2026.09`) | Baselines for regression comparison |

**Baseline management**: A baseline is a frozen, named combination of software version, scenario set, oracle version, and expected results. Regression comparisons are meaningful only against a recorded baseline.

### Data Quality Validation

Ingest-time and analysis-time checks catch corrupted or unusable data before it contaminates conclusions.

**Automated checks**

- Schema validation (required topics or channels present, message types correct)
- Completeness (expected duration, expected message rates, no unexplained gaps)
- Range and plausibility (sensor values within physical limits)
- Timestamp checks (monotonic, synchronized within tolerance)
- Checksum verification
- Cross-source consistency (e.g., wheel odometry versus GNSS displacement)

**Example**

```python
import pyarrow.parquet as pq
import numpy as np

def validate_trace(path, expected_rate_hz=100.0, tol=0.05):
    table = pq.read_table(path, columns=["t", "speed_mps"])
    t = table["t"].to_numpy()
    speed = table["speed_mps"].to_numpy()

    issues = []
    if not np.all(np.diff(t) > 0):
        issues.append("non-monotonic timestamps")

    dt = np.median(np.diff(t))
    if abs(1.0 / dt - expected_rate_hz) / expected_rate_hz > tol:
        issues.append(f"rate deviates: {1.0/dt:.1f} Hz")

    gaps = np.where(np.diff(t) > 5 * dt)[0]
    if gaps.size:
        issues.append(f"{gaps.size} gap(s) detected")

    if np.any(speed < 0) or np.any(speed > 60):
        issues.append("speed out of plausible range")

    return issues
```

**Output**

```text
['1 gap(s) detected']
```

(Output is illustrative and depends on the input file.)

### Storage Architecture and Tiering

| Tier | Medium | Access Pattern | Typical Content |
| --- | --- | --- | --- |
| Hot | SSD, high-performance object store | Frequent, low latency | Recent runs, failing runs under investigation |
| Warm | Standard object storage | Occasional | Last several campaigns, baselines |
| Cold | Archive object storage, tape | Rare | Long-term evidence, audit archives |

Lifecycle policies can move data automatically between tiers by age or tag. Retrieval latency and cost from cold tiers should be documented so that audit response times are realistic.

A rough capacity estimate for planning:

$$S = N_{\text{runs}} \cdot \bar{s}_{\text{run}} \cdot (1 + r)$$

where $N_{\text{runs}}$ is the number of runs, $\bar{s}_{\text{run}}$ is the mean stored size per run, and $r$ is the overhead fraction for replicas, derived data, and indexes.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" font-family="sans-serif" font-size="13">
<text x="380" y="22" text-anchor="middle" font-weight="bold">V&amp;V Data Management Architecture (svg_diagram)</text>
<rect x="20" y="50" width="150" height="60" fill="#e8f0fe" stroke="#333" />
<text x="95" y="76" text-anchor="middle">Simulation</text>
<text x="95" y="94" text-anchor="middle">Runners / CI</text>
<rect x="20" y="150" width="150" height="60" fill="#e8f0fe" stroke="#333" />
<text x="95" y="176" text-anchor="middle">Field Robots</text>
<text x="95" y="194" text-anchor="middle">Loggers</text>
<rect x="20" y="250" width="150" height="60" fill="#e8f0fe" stroke="#333" />
<text x="95" y="276" text-anchor="middle">Config / Git</text>
<text x="95" y="294" text-anchor="middle">Manifests</text>
<rect x="250" y="130" width="160" height="100" fill="#fff4e5" stroke="#333" />
<text x="330" y="165" text-anchor="middle">Ingest Pipeline</text>
<text x="330" y="185" text-anchor="middle">Validate, Checksum,</text>
<text x="330" y="203" text-anchor="middle">Extract Metadata</text>
<rect x="490" y="50" width="240" height="60" fill="#e6f4ea" stroke="#333" />
<text x="610" y="86" text-anchor="middle">Object Store (raw, immutable)</text>
<rect x="490" y="150" width="240" height="60" fill="#e6f4ea" stroke="#333" />
<text x="610" y="186" text-anchor="middle">Metadata Catalog / DB</text>
<rect x="490" y="250" width="240" height="60" fill="#e6f4ea" stroke="#333" />
<text x="610" y="286" text-anchor="middle">Analytics and Reporting</text>
<line x1="170" y1="80" x2="250" y2="160" stroke="#333" marker-end="url(#a)" />
<line x1="170" y1="180" x2="250" y2="180" stroke="#333" marker-end="url(#a)" />
<line x1="170" y1="280" x2="250" y2="200" stroke="#333" marker-end="url(#a)" />
<line x1="410" y1="160" x2="490" y2="80" stroke="#333" marker-end="url(#a)" />
<line x1="410" y1="180" x2="490" y2="180" stroke="#333" marker-end="url(#a)" />
<line x1="610" y1="210" x2="610" y2="250" stroke="#333" marker-end="url(#a)" />
</svg>

### Simulation-to-Field Data Correlation

Validating simulation credibility requires comparing simulated and field results. Data management must therefore support paired datasets:

- Field scenarios reconstructed in simulation from logged data (log replay or scenario extraction)
- Common metric definitions applied to both domains
- A recorded mapping between field test IDs and their simulated counterparts
- Storage of the sim-to-real gap metrics per scenario class

A simple distributional comparison uses a metric such as the Wasserstein-1 distance between simulated and field distributions of a quantity $X$:

$$W_1(P_{\text{sim}}, P_{\text{field}}) = \int_{-\infty}^{\infty} \left| F_{\text{sim}}(x) - F_{\text{field}}(x) \right| dx$$

where $F$ denotes the cumulative distribution function. Whether a given $W_1$ value is acceptable is a project-specific judgment.

### Security, Privacy, and Compliance

- **Access control**: Role-based access with audit logs of reads and writes for evidence stores.
- **Encryption**: In transit and at rest; key management documented.
- **Privacy**: Apply anonymization (face and plate blurring, location coarsening) where required, and record which anonymization version was applied. Original unredacted data may need restricted access rather than deletion.
- **Retention**: Retention periods derive from safety standards, contracts, and regulation (e.g., legal holds after incidents). Specific periods vary by jurisdiction and domain and should be confirmed with compliance staff.
- **Certification evidence**: Safety-critical domains (automotive, aerospace, medical, industrial) may require evidence packages that remain retrievable for the product's life. Requirements vary by standard and assurance level.

### Automation and CI Integration

Automation reduces manual metadata errors. A typical pipeline:

1. CI builds software and records the commit and image digest.
2. The orchestrator launches simulation jobs with generated manifests.
3. Each job uploads outputs and a manifest to the evidence store.
4. An ingest service validates and registers the run in the catalog.
5. An analysis job computes metrics and verdicts and writes them back to the catalog.
6. A reporting job assembles requirement-level coverage and pass/fail dashboards.

**Example**

```python
import hashlib, json, pathlib, subprocess, datetime

def sha256_file(p, chunk=1 << 20):
    h = hashlib.sha256()
    with open(p, "rb") as f:
        while block := f.read(chunk):
            h.update(block)
    return h.hexdigest()

def build_manifest(run_dir, scenario_id, seeds):
    run_dir = pathlib.Path(run_dir)
    commit = subprocess.check_output(
        ["git", "rev-parse", "HEAD"], text=True
    ).strip()
    files = {
        str(p.relative_to(run_dir)): sha256_file(p)
        for p in run_dir.rglob("*") if p.is_file()
    }
    manifest = {
        "run_id": run_dir.name,
        "created_utc": datetime.datetime.utcnow().isoformat() + "Z",
        "git_commit": commit,
        "scenario_id": scenario_id,
        "seeds": seeds,
        "files": files,
    }
    (run_dir / "manifest.json").write_text(json.dumps(manifest, indent=2))
    return manifest
```

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Missing seeds or versions | Failures cannot be reproduced | Make manifest generation mandatory and fail the job if fields are absent |
| Overwriting raw data | Loss of evidence | Immutable storage and write-once policies |
| Inconsistent naming | Data becomes unfindable | Enforce naming and ID schemas at ingest |
| Unsynchronized clocks | Invalid sensor fusion analysis | Record sync method and offset; validate at ingest |
| Logging everything at full fidelity | Storage cost explosion | Tiered logging policy with triggers |
| Ignoring privacy until late | Costly rework or legal exposure | Include privacy review as an ingest gate |
| Keeping only pass/fail | Unable to diagnose or reanalyze | Retain metrics and enough raw data to recompute verdicts |
| Undocumented oracle versions | Verdicts change silently | Version oracles and record the version per verdict |

### Best Practices Summary

**Conclusion**

Sound data management turns V&V outputs from disposable logs into durable, auditable evidence. The essential practices are to capture provenance automatically at run time, treat raw data as immutable, catalog everything with links to requirements, validate data at ingest, tier storage by access pattern, version datasets and oracles, and plan retention and privacy from the start. Simulation and field data should be managed under a shared metadata model so that sim-to-real correlation and end-to-end traceability are possible.

### Related Topics

**Related Topics**

- Requirements-to-test traceability matrices and evidence packages
- Scenario description formats and scenario databases
- Log replay and resimulation workflows
- Experiment tracking and artifact registries
- Dataset versioning tools (DVC, lakeFS, Git LFS) and content-addressed storage
- Time synchronization protocols (PTP, NTP, GNSS timing) for multi-sensor logging
- ROS 2 rosbag2 and MCAP recording and indexing
- Data anonymization and privacy engineering for sensor data
- Sim-to-real gap quantification and simulator credibility assessment
- Safety case evidence management and audit readiness
- Regression baselines and test result flakiness analysis
- Data retention policies and legal holds in safety-critical domains