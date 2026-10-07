## Fleet Learning and Over the Air Updates


### Overview

**Fleet learning** is the practice of improving robot models by learning from the collective experience of many deployed robots, rather than from a single robot or a one-time offline dataset. Each robot contributes observations, outcomes, failures, and human corrections; a central (or federated) learning system aggregates this experience, produces improved models, and redistributes them. **Over-the-air (OTA) updates** are the mechanism by which those improved models, along with software, configuration, calibration, and firmware, are delivered securely and reliably to deployed robots without physical access.

Together they form a closed loop, often called the **data flywheel**:

1. Robots operate and log experience.
2. Selected data is uploaded (or gradients/statistics are shared) under bandwidth, privacy, and safety constraints.
3. The learning system curates data, retrains, evaluates, and gates candidate models.
4. OTA delivers approved bundles progressively to the fleet.
5. Monitoring detects regressions and new failure modes, feeding step 1 again.

Robotics imposes constraints that differ from mobile or web fleets:

- **Physical safety**: a bad update can cause collisions, damage, or injury, so updates must be gated, staged, reversible, and must never weaken independent safety functions.
- **Heterogeneity**: fleets contain different hardware revisions, sensors, calibrations, payloads, and sites, so a single global model may not suit every robot.
- **Connectivity**: robots may be on cellular, intermittent Wi-Fi, or offline for days; uploads and downloads must tolerate interruption.
- **Limited edge compute and storage**: models must fit power, memory, and latency budgets, and devices need room for rollback copies.
- **Long lifetimes and version skew**: robots may lag several versions behind, so software and models must interoperate across versions.
- **Privacy and regulation**: robots record people, workplaces, and homes; data handling is governed by privacy law, contracts, and site policies.
- **Distribution shift and feedback loops**: the fleet's data reflects the current policy's behavior, which biases what is learned next.

**Key Points**

- Fleet learning turns deployment into a data source, but only if data selection, curation, evaluation gates, and safe delivery are engineered as carefully as the model.
- OTA updates are a safety-critical system: they require authentication, integrity verification, atomic activation, health checks, and rollback.
- The unit of delivery is a **versioned bundle** (model, preprocessing, normalization statistics, runtime engines, configuration, compatibility metadata), not a bare weights file.
- Progressive delivery (shadow, canary, rings) with predefined guardrails limits the blast radius of any mistake.
- Learning can be **centralized** (upload data), **federated** (share updates, not raw data), or a hybrid; the right choice depends on bandwidth, privacy, and heterogeneity.

---

### End-to-End Architecture

```mermaid
flowchart LR
    subgraph Robot Edge
        S[Sensors and actuators] --> RT[Runtime: policy and safety layer]
        RT --> LOG[Logger with version tags]
        LOG --> TRG[Triggers and on-device filters]
        TRG --> BUF[Local buffer and encrypted store]
        OTA_A[OTA agent] --> RT
    end
    BUF -->|Opportunistic upload| ING[Ingestion gateway]
    subgraph Cloud or On-Prem
        ING --> LAKE[(Raw data lake)]
        LAKE --> QC[Validation and QC]
        QC --> CUR[Curation, labeling, mining]
        CUR --> DS[(Versioned datasets)]
        DS --> TRN[Training and continuous learning]
        TRN --> EVAL[Sim and HIL evaluation gates]
        EVAL --> REG[Model registry]
        REG --> REL[Release manager]
        REL --> CDN[Signed artifact store and CDN]
        FM[Fleet manager: inventory, rings, policies] --- REL
        MON[Monitoring and analytics] --- FM
    end
    CDN -->|Signed bundles| OTA_A
    OTA_A -.health and status.-> FM
    LOG -.telemetry.-> MON
    MON -.failure clusters and drift.-> CUR
```

The system separates two flows:

- **Uplink (data path)**: from robot to cloud, carrying selected experience and telemetry.
- **Downlink (delivery path)**: from cloud to robot, carrying signed model bundles, software, configuration, and commands.

These flows have different reliability, security, and latency requirements, and are usually implemented by different services.

---

### Fleet Learning Paradigms

| Paradigm | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Centralized learning | Robots upload selected data; a central system trains | Simplest; full data control; strongest models; easy debugging | Bandwidth cost; privacy exposure; data-transfer compliance |
| Federated learning | Robots train locally and share model updates (gradients or weights); server aggregates | Raw data stays on-device; reduced bandwidth for some settings | Edge compute cost; heterogeneity and non-IID data; update-leakage risks; harder debugging |
| Federated plus centralized hybrid | Central pretraining on curated/consented data; federated personalization or fine-tuning | Balances privacy and quality | Operational complexity |
| Fleet-level self-supervised learning | Robots log unlabeled data; central system pretrains representations | Uses abundant data without labels | Requires large storage/compute |
| Human-in-the-loop fleet learning | Interventions, corrections, and remote-operator demonstrations become training data | High-value, targeted data | Depends on operator availability; intervention bias |
| Shared-experience RL | Many robots explore in parallel and share replay experience | Faster exploration | Safety of exploration; off-policy correction; hard to deploy on physical systems |
| Simulation-augmented fleet learning | Field failures are reconstructed in simulation, augmented, then used for training | Amplifies rare events safely | Fidelity limits of reconstruction |

#### Centralized Fleet Learning

The dominant industrial pattern: robots run inference and logging; data is curated centrally; training occurs on cloud or cluster GPUs. Its strengths are debuggability and control. Its costs are upload bandwidth, storage, and the need for robust privacy handling.

#### Federated Learning for Robots

In federated learning (FL), each robot $k$ trains on local data and sends an update; a server aggregates. The canonical **FedAvg** aggregation for global parameters $w$ after a round is:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n}\, w_{t+1}^{(k)}, \qquad n = \sum_{k=1}^{K} n_k$$

where $w_{t+1}^{(k)}$ is robot $k$'s locally updated model and $n_k$ is its number of local training samples.

Robotics-specific considerations for FL:

- **Non-IID data**: each robot sees a different site, task mix, and embodiment, causing client drift; mitigations include proximal terms (FedProx), server momentum, personalization layers, and clustered/group aggregation [Inference: which mitigation works best is task- and fleet-dependent].
- **Compute and energy**: on-device training competes with the robot's real-time workload; schedule during docked/idle periods, and cap resource use.
- **Partial participation and stragglers**: robots are frequently offline or busy; use asynchronous or tolerant aggregation.
- **Privacy is not automatic**: model updates can leak information about training data; **secure aggregation** and **differential privacy** (clipping and noise addition) reduce risk at some accuracy cost.
- **Safety validation**: a federated model still needs offline evaluation and gating before deployment; aggregation can produce a model that no single client validated.
- **Verification and poisoning**: malicious or faulty clients can corrupt the global model; use robust aggregation (median, trimmed mean), anomaly detection on updates, and authenticated participation.

**Example: Minimal FedAvg Aggregation With Norm Clipping**

```python
import numpy as np

def clip_update(delta: np.ndarray, max_norm: float) -> np.ndarray:
    norm = np.linalg.norm(delta)
    return delta if norm <= max_norm else delta * (max_norm / norm)

def fedavg(global_w: np.ndarray, client_ws: list, client_sizes: list,
           max_update_norm: float = 1.0) -> np.ndarray:
    """Weighted average of clipped client deltas (illustrative; no secure aggregation or DP noise)."""
    total = float(sum(client_sizes))
    agg = np.zeros_like(global_w)
    for w_k, n_k in zip(client_ws, client_sizes):
        delta = clip_update(w_k - global_w, max_update_norm)
        agg += (n_k / total) * delta
    return global_w + agg

rng = np.random.default_rng(0)
w0 = np.zeros(5)
clients = [w0 + rng.normal(0, 0.3, 5) for _ in range(4)]
clients.append(w0 + np.full(5, 25.0))            # anomalous/poisoned client, clipped by the norm bound
sizes = [120, 80, 200, 150, 100]
w1 = fedavg(w0, clients, sizes, max_update_norm=1.0)
print(np.round(w1, 3), float(np.linalg.norm(w1)) < 3.0)
```

**Output** *(values depend on the random draws)*

```plaintext
[0.2.. ... ] True
```

The example shows why clipping bounds any single client's influence; production systems add secure aggregation and dedicated poisoning defenses.

---

### Data Selection and Uplink

Uploading everything is usually infeasible and undesirable. The uplink is governed by **edge triggers**, **budgets**, and **priorities**.

#### Trigger Types

| Trigger | Signal | Value |
| --- | --- | --- |
| Human intervention / teleop takeover | Operator override events | Highest-value corrective data |
| Task failure or timeout | Outcome detector, watchdog | Failure modes for retraining and regression tests |
| Safety events | Protective stops, force/proximity limit hits, near-misses | Safety analysis and regression scenarios |
| Low confidence / high uncertainty | Policy entropy, ensemble disagreement, calibration-based scores | Active-learning style targeting |
| Novelty / out-of-distribution | Embedding-distance to training distribution, density estimates | Coverage expansion |
| Anomalous sensor data | Health checks, calibration residuals | Data-quality and hardware diagnostics |
| Disagreement with shadow model | New model differs from production | Efficient candidate validation in shadow mode |
| Random baseline sampling | Uniform or stratified sampling | Unbiased reference distribution, avoids selection bias |
| Scheduled samples per site/task | Quotas | Coverage across sites and conditions |

Always include an **unbiased baseline sample**. Data selected only by failure or novelty triggers systematically misrepresents the deployment distribution, and training on it alone can degrade nominal performance.

#### Upload Prioritization and Budgeting

- Assign each candidate segment a **priority score** combining trigger type, estimated value, and cost (size).
- Enforce per-robot and fleet-level **bandwidth and storage budgets**.
- Upload **lightweight summaries first** (metadata, thumbnails, embeddings), and fetch full-resolution data on demand for segments that clustering or triage marks as valuable.
- Use resumable, chunked, checksummed transfers, and schedule heavy uploads for docked/Wi-Fi periods.

**Example: Priority-Based Upload Selection Under a Byte Budget**

```python
from dataclasses import dataclass
from typing import List

TRIGGER_WEIGHT = {"intervention": 10.0, "safety_event": 9.0, "failure": 7.0,
                  "novelty": 4.0, "low_confidence": 3.0, "baseline_sample": 2.0}

@dataclass
class Segment:
    seg_id: str
    trigger: str
    size_mb: float
    novelty: float = 0.0        # 0..1 embedding-distance-based score

    @property
    def priority(self) -> float:
        base = TRIGGER_WEIGHT.get(self.trigger, 1.0)
        return (base + 3.0 * self.novelty) / max(self.size_mb, 1.0) ** 0.5

def select_uploads(segments: List[Segment], budget_mb: float,
                   min_baseline_mb: float = 20.0) -> List[Segment]:
    chosen, used = [], 0.0
    # Reserve budget for unbiased baseline samples first.
    for s in [s for s in segments if s.trigger == "baseline_sample"]:
        if used + s.size_mb <= min_baseline_mb:
            chosen.append(s)
            used += s.size_mb
    rest = sorted([s for s in segments if s not in chosen], key=lambda s: s.priority, reverse=True)
    for s in rest:
        if used + s.size_mb <= budget_mb:
            chosen.append(s)
            used += s.size_mb
    return chosen

segs = [
    Segment("a", "intervention", 60, 0.2), Segment("b", "novelty", 40, 0.9),
    Segment("c", "baseline_sample", 15, 0.1), Segment("d", "failure", 90, 0.4),
    Segment("e", "low_confidence", 25, 0.5), Segment("f", "baseline_sample", 12, 0.0),
]
print([s.seg_id for s in select_uploads(segs, budget_mb=150)])
```

**Output**

```plaintext
['c', 'a', 'b', 'e']
```

#### Privacy and Compliance at the Edge

- **On-device redaction**: blur faces and license plates, mask screens and documents, and drop audio unless required.
- **Exclusion zones and consent states**: suppress recording in designated areas or when consent is absent.
- **Data minimization**: upload only what the learning task needs; prefer derived features when sufficient.
- **Encryption** in transit and at rest; per-tenant key separation for multi-customer fleets.
- **Retention and deletion policies**, and the ability to honor deletion requests, including downstream datasets and, where required, retraining implications.
- **Contractual and legal boundaries**: customer sites may forbid data leaving the premises; the architecture should support on-premises learning or federated modes. Consult legal counsel on applicable regimes (for example, GDPR-style rules for biometric or personal data).

---

### The Fleet Learning Loop

#### Failure Mining and Triage

```mermaid
flowchart TD
    A[Uploaded flagged segments] --> B[Automatic QC and dedup]
    B --> C[Embed and cluster failures]
    C --> D[Failure-mode labeling: perception, planning, grasp, environment, hardware]
    D --> E{Root cause}
    E -->|Model gap| F[Targeted data collection or relabeling]
    E -->|Sim-reproducible| G[Reconstruct in simulation and augment]
    E -->|Software or config bug| H[Engineering fix]
    E -->|Hardware or calibration| I[Maintenance ticket]
    F --> J[Curated dataset vN+1]
    G --> J
    J --> K[Retrain candidate]
    K --> L[Add scenarios to regression suite]
    H --> L
```

Not every failure is a model problem. Classifying root cause prevents wasted retraining and routes hardware or configuration faults to the correct owners.

#### Continuous Training Design

- **Candidates, not deployments**: automated retraining produces candidate bundles; promotion requires passing evaluation gates.
- **Mixture control**: combine fleet data with historical curated data, baseline samples, and simulation data. Explicit mixture weights protect against forgetting and feedback-loop bias.
- **Replay and regularization** to reduce **catastrophic forgetting** when fine-tuning on recent failures.
- **Evaluation against production** on identical, versioned benchmarks with a failure regression suite built from past field incidents.
- **Cadence controls**: minimum data-change thresholds, cool-down periods, and human review for higher-risk changes.

**Key Points**

- Feedback-loop bias is the central statistical hazard: the current policy determines which states the fleet visits, so retraining only on its own data can narrow coverage. Countermeasures include baseline sampling, randomized exploration where safe, scripted or alternative-policy data, and simulation-based coverage expansion.
- Intervention data is high-value but biased toward hard states; combine it with nominal data.

#### Personalization and Heterogeneous Fleets

A single global model may underperform on specific sites or embodiments. Options:

| Approach | Description |
| --- | --- |
| Global model with site/embodiment conditioning | Inputs include an embodiment or site embedding |
| Global backbone plus per-site adapters | Small adapters (for example, LoRA-style or head-only fine-tunes) trained per site and shipped as lightweight deltas |
| Model families per hardware class | Separate bundles for distinct sensor/compute configurations |
| Clustered federated learning | Group similar robots and train per-cluster models |
| Calibration-time adaptation | Lightweight on-robot calibration or normalization refresh using local statistics |

Per-site adaptation must still pass safety and regression gates. More model variants multiply the testing and version-management burden, so keep the variant count justified by measured benefit.

---

### Over-the-Air Update System Design

#### What Gets Updated

| Payload | Examples | Update characteristics |
| --- | --- | --- |
| Model bundles | Policy weights, perception models, normalization stats, action-space spec | Large, frequent, behavior-changing |
| Compiled runtimes | TensorRT engines, ONNX Runtime graphs | Hardware-specific; may be built on-device or prebuilt per target |
| Application software | ROS 2 packages, containers, planners, drivers | Medium size; dependency-managed |
| Configuration | Parameters, feature flags, thresholds, site settings | Small; can change behavior without code changes |
| Calibration and maps | Camera intrinsics/extrinsics, site maps, semantic layers | Site- or robot-specific |
| Firmware | Microcontrollers, motor drivers, sensors | Highest risk; often requires separate procedures |
| OS and system packages | Kernel, security patches | Requires reboot; rollback partitions recommended |
| Security material | Certificates, key rotations, revocation lists | Critical; rarely changed, must be reliable |

Different payloads deserve different risk tiers and update channels. Firmware and safety-related components generally warrant stricter controls than data-only model updates.

#### OTA Architecture Components

```mermaid
flowchart TD
    subgraph Backend
        BLD[CI and build pipeline] --> SIGN[Signing service and HSM]
        SIGN --> STORE[Artifact store and CDN]
        POL[Release policy: rings, schedules, compatibility rules] --> ORCH[Rollout orchestrator]
        INV[Fleet inventory and desired state] --> ORCH
        ORCH --> API[Update API and device authentication]
        STORE --> API
        TEL[Status and telemetry ingest] --> ORCH
    end
    subgraph Device
        AG[OTA agent] --> DL[Downloader: resumable, delta-capable]
        DL --> VER[Verifier: signature, hash, compatibility]
        VER --> STG[Staging slot]
        STG --> ACT[Atomic activation]
        ACT --> HC[Health checks and self-test]
        HC -->|Pass| COMMIT[Commit new version]
        HC -->|Fail| RB[Automatic rollback to previous slot]
    end
    API <--> AG
    AG -.status.-> TEL
```

Key components:

- **Build and signing pipeline**: produces reproducible artifacts and signs them, with private keys held in an HSM or equivalent, offline or tightly access-controlled.
- **Artifact store and CDN**: hosts signed bundles, with content addressing and geographic distribution to reduce download time.
- **Fleet inventory and desired state**: a database of each robot's identity, hardware revision, current versions, ring membership, and update policy.
- **Rollout orchestrator**: decides which robots receive which version and when, based on rings, schedules, health signals, and compatibility rules.
- **Device agent**: authenticates to the backend, downloads, verifies, stages, activates, health-checks, commits or rolls back, and reports status.
- **Status and telemetry ingest**: closes the loop for progressive delivery.

#### Update Mechanisms

| Mechanism | Description | Trade-offs |
| --- | --- | --- |
| A/B (dual-slot) partitions | Two full system images; update inactive slot, switch, revert on failure | Robust rollback; doubles storage |
| Image-based (full image) | Entire root filesystem replaced | Predictable state; large downloads |
| Package-based | Individual packages updated (apt, ROS packages) | Small updates; dependency drift risk |
| Container-based | Containers pulled and swapped (Docker/OCI, K3s, balena) | Isolation, fast iteration; runtime overhead |
| Delta updates | Only differences between versions transferred (for example, binary diffs, layer-level, or file-level deltas) | Saves bandwidth; requires known base version and delta generation |
| Model-directory slotting | New model bundle staged in a versioned directory; runtime pointer swapped | Lightweight, ideal for frequent model updates; separate from OS updates |
| Feature flags / remote config | Toggle behavior without new binaries | Instant; risk of untested flag combinations |

A common pattern: **OS/firmware use A/B image updates; applications use containers; models use versioned model directories with atomic pointer swap**, each with its own rollback slot.

Commonly used OTA and edge-fleet technologies include Mender, RAUC, SWUpdate, OSTree/Foundries.io-style systems, balena, AWS IoT Greengrass and IoT Jobs, Azure IoT Edge and Device Update, NVIDIA Fleet Command for Jetson-class fleets, Eclipse hawkBit, and Uptane (for automotive-grade update security). Verify current capabilities in each tool's documentation.

#### Atomic Activation and Rollback

Requirements:

1. **Never modify the running version in place.** Stage the new bundle in an inactive location.
2. **Verify before activation**: signature, hash, manifest schema, compatibility with current hardware/software.
3. **Activate atomically**: flip a pointer or bootloader flag so the system is always in a complete old-or-new state, never a mixture.
4. **Run health checks** after activation and before *commit*: process liveness, schema check, canned-input inference sanity check, latency check, sensor/actuator handshake.
5. **Auto-revert on failure or timeout**: if health checks fail or the agent cannot confirm within a deadline (for example, after a reboot loop), the bootloader or agent reverts to the previous slot.
6. **Keep the previous version** until the new one has proven stable over a defined soak period.

**Example: Model Bundle Slotting With Verification and Rollback**

```python
import hashlib
import json
import shutil
from pathlib import Path

ROOT = Path("/var/lib/robot/models")          # holds slot dirs and a 'current' symlink

def sha256_file(p: Path) -> str:
    h = hashlib.sha256()
    with open(p, "rb") as f:
        for block in iter(lambda: f.read(1 << 20), b""):
            h.update(block)
    return h.hexdigest()

def verify_bundle(bundle_dir: Path) -> None:
    manifest = json.loads((bundle_dir / "model_manifest.yaml.json").read_text())
    for art in manifest["artifacts"]:
        if sha256_file(bundle_dir / art["path"]) != art["sha256"]:
            raise ValueError(f"hash mismatch: {art['path']}")
    # In production, also verify a detached signature over the manifest here.

def activate(bundle_dir: Path, health_check) -> str:
    verify_bundle(bundle_dir)
    slot = ROOT / bundle_dir.name
    if not slot.exists():
        shutil.copytree(bundle_dir, slot)
    current = ROOT / "current"
    previous_target = current.resolve() if current.exists() else None
    tmp = ROOT / "current.tmp"
    if tmp.is_symlink() or tmp.exists():
        tmp.unlink()
    tmp.symlink_to(slot)
    tmp.replace(current)                        # atomic pointer swap on POSIX
    if not health_check():
        if previous_target is not None:
            tmp.symlink_to(previous_target)
            tmp.replace(current)                # roll back
        return "ROLLED_BACK"
    return "COMMITTED"
```

*(Illustrative skeleton: real systems add signature verification, persistent state to survive power loss mid-update, and coordination with the running inference process so it reloads the model only at a safe point.)*

#### Safe Activation Timing

- Apply updates only when the robot is in a **safe state**: docked, idle, or in a maintenance window, not mid-task or near people.
- Coordinate with the **task scheduler** and any human operators; support deferral and maintenance windows per site.
- For long-running robots, define **maximum deferral** policies so devices do not stay on vulnerable or unsupported versions indefinitely.
- Ensure power-loss safety: adequate battery threshold before starting, and transactional state so an interrupted update leaves a bootable system.

---

### Security of the Update Channel

The OTA path is a high-value attack surface: compromise it and an attacker controls the whole fleet.

| Threat | Mitigation |
| --- | --- |
| Malicious or tampered update | Digital signatures verified on-device; hash pinning; secure boot chain |
| Compromised signing key | Keys in HSM; role separation; key rotation; offline root of trust; threshold or multi-party signing |
| Rollback/downgrade attack (forcing an old vulnerable version) | Monotonic version counters, anti-rollback protection, signed metadata with expiry |
| Freeze/replay attack (withholding updates) | Signed timestamp/metadata with freshness checks |
| Man-in-the-middle | Mutually authenticated TLS; certificate pinning; signed payloads independent of transport |
| Device impersonation | Per-device identity and certificates (TPM/secure element-backed); mutual authentication |
| Compromised CI/build system | Reproducible builds, provenance attestations (for example, SLSA-style), isolated signing |
| Supply-chain poisoning of dependencies or models | SBOMs, dependency pinning and scanning, artifact provenance, safe serialization formats |
| Malicious fleet-learning participants | Client authentication, update clipping/robust aggregation, anomaly detection, data provenance |
| Insider misuse | Least privilege, multi-person approval for production release, audit logs |

**Framework note**: The **Uptane** framework (adapted from TUF, The Update Framework) provides a design for compromise-resilient updates with separate roles and keys and is used in automotive OTA; its principles (separation of duties, metadata signing, compromise resilience) apply well to robotics fleets. The **TUF** design provides similar protections for general software distribution. Adopting an established framework is generally preferable to inventing a custom scheme.

**Example: Verifying a Signed Manifest Before Installing (Ed25519, Illustrative)**

```python
import json
from cryptography.hazmat.primitives.asymmetric.ed25519 import Ed25519PrivateKey, Ed25519PublicKey
from cryptography.exceptions import InvalidSignature

def sign_manifest(priv: Ed25519PrivateKey, manifest: dict) -> bytes:
    payload = json.dumps(manifest, sort_keys=True, separators=(",", ":")).encode()
    return priv.sign(payload)

def verify_manifest(pub: Ed25519PublicKey, manifest: dict, sig: bytes,
                    installed_version_counter: int) -> bool:
    payload = json.dumps(manifest, sort_keys=True, separators=(",", ":")).encode()
    try:
        pub.verify(sig, payload)
    except InvalidSignature:
        return False
    # Anti-rollback: reject anything not strictly newer than the installed counter.
    return manifest["version_counter"] > installed_version_counter

priv = Ed25519PrivateKey.generate()
pub = priv.public_key()
manifest = {"name": "pickplace-policy", "version": "2.3.0", "version_counter": 57,
            "artifacts": [{"path": "policy.safetensors", "sha256": "8ab1..."}]}
sig = sign_manifest(priv, manifest)

print(verify_manifest(pub, manifest, sig, installed_version_counter=56))   # newer, valid
print(verify_manifest(pub, manifest, sig, installed_version_counter=57))   # replay/downgrade attempt
manifest["version"] = "9.9.9"                                              # tampering
print(verify_manifest(pub, manifest, sig, installed_version_counter=56))
```

**Output**

```plaintext
True
False
False
```

In production, the device stores only the **public** trust anchors (ideally in secure hardware), while private signing keys remain in an HSM with strict access control.

---

### Progressive Delivery and Fleet Rollout

Offline gates cannot guarantee field behavior, so rollouts expose new versions gradually and watch guardrails.

```mermaid
flowchart LR
    A[Approved bundle] --> B[Ring 0: internal test robots]
    B --> C[Shadow mode on Ring 1 volunteers]
    C --> D{Shadow metrics acceptable?}
    D -- No --> X[Halt and analyze]
    D -- Yes --> E[Ring 1: canary, small percentage controls]
    E --> F{Guardrails met over minimum sample?}
    F -- No --> R[Automatic rollback and incident review]
    F -- Yes --> G[Ring 2: pilot sites]
    G --> H[Ring 3: region]
    H --> I[Ring 4: full fleet]
    I --> J[Continuous monitoring and soak period]
    J -->|Regression detected| R
```

#### Ring Design

- **Ring 0**: internal robots and test cells (highest risk tolerance, richest instrumentation).
- **Ring 1 (canary)**: a small, diverse, low-criticality subset, chosen to cover hardware revisions and conditions.
- **Later rings**: expanding by site, region, and customer criticality.
- **Diversity requirement**: canaries should span embodiments, sites, and workloads. A canary confined to a single easy site can miss failures that appear elsewhere.
- **Exclusion lists**: safety-critical customers, sites in special conditions, or robots with known hardware issues may be excluded or updated last.

#### Guardrails and Statistical Sufficiency

Define guardrails before rollout and require a **minimum sample** before judging (few episodes make both false alarms and missed regressions likely).

| Guardrail category | Example metrics |
| --- | --- |
| Safety | Protective stops, e-stops, near-misses, force/speed limit hits (any severe event can trigger immediate halt) |
| Task | Success rate, cycle time, throughput, pick/place accuracy |
| Intervention | Human takeover rate, remote-assist requests |
| System | p95/p99 inference latency, deadline misses, crash/restart counts, temperature, memory |
| Data health | Input drift, sensor fault rates |
| Update health | Download failures, activation failures, rollback counts, time-to-update |

A simple sequential guardrail for an event rate compares the canary group's observed rate to the control group's rate. For counts $x_c$ of events over exposure $n_c$ in the canary and $x_0$ over $n_0$ in control, a one-sided test on the rate ratio or difference is typical; for rare events, exact or Bayesian methods are preferable to normal approximations [Inference: appropriate test choice depends on event frequency and exposure structure].

**Example: Rollout Controller With Statistical Guardrail and Halt Logic**

```python
import math
from dataclasses import dataclass

def rate_diff_upper_bound(x_c, n_c, x_0, n_0, z=1.645):
    """One-sided upper confidence bound on (canary rate - control rate), normal approximation.
    For rare events prefer exact/Bayesian methods."""
    p_c, p_0 = x_c / n_c, x_0 / n_0
    se = math.sqrt(p_c * (1 - p_c) / n_c + p_0 * (1 - p_0) / n_0)
    return (p_c - p_0) + z * se

@dataclass
class RingStats:
    episodes: int
    interventions: int
    safety_events: int
    p95_latency_ms: float

def ring_decision(canary: RingStats, control: RingStats,
                  max_extra_intervention_rate=0.02, max_p95_ms=45.0,
                  min_episodes=300) -> str:
    if canary.safety_events > 0:
        return "HALT_AND_ROLLBACK"
    if canary.episodes < min_episodes:
        return "CONTINUE_COLLECTING"
    upper = rate_diff_upper_bound(canary.interventions, canary.episodes,
                                  control.interventions, control.episodes)
    if upper > max_extra_intervention_rate or canary.p95_latency_ms > max_p95_ms:
        return "HALT_AND_ROLLBACK"
    return "PROMOTE_TO_NEXT_RING"

control = RingStats(episodes=4000, interventions=120, safety_events=0, p95_latency_ms=32.0)
canary_ok = RingStats(episodes=450, interventions=12, safety_events=0, p95_latency_ms=34.0)
canary_bad = RingStats(episodes=450, interventions=38, safety_events=0, p95_latency_ms=34.0)
print(ring_decision(canary_ok, control))
print(ring_decision(canary_bad, control))
```

**Output**

```plaintext
PROMOTE_TO_NEXT_RING
HALT_AND_ROLLBACK
```

#### Shadow Mode and A/B Evaluation

- **Shadow mode**: the candidate model computes actions from live inputs but does not control the robot; its outputs are logged and compared to the production model and to what actually happened. It provides real-world disagreement data with no actuation risk, and also acts as a targeted data-selection trigger (disagreement cases are informative). Its limitation is that it cannot capture closed-loop consequences of the candidate's own actions, so it complements rather than replaces canary control.
- **A/B testing on live tasks**: randomize or interleave which robots or tasks use the candidate, and analyze with appropriate statistics. Beware confounds from site, time, and operator; use stratified assignment and paired designs where possible.
- **Interleaved evaluation**: alternate policies across consecutive tasks on the same robot to control for drift and site effects.

---

### Version Management and Compatibility in a Live Fleet

Fleets are heterogeneous in time and hardware, so compatibility must be explicit.

- **Desired-state model**: the backend declares each robot's *desired* bundle versions; the agent reconciles actual state toward desired state (a GitOps-style control loop). This makes updates idempotent and resumable.
- **Compatibility matrix**: maps model bundle versions to supported robot-software, calibration schema, firmware, and hardware revisions. The agent verifies constraints before activation.
- **Dependency ordering**: some updates must apply in order (for example, robot software that understands a new model interface before the model itself). Encode dependencies in the release plan, and refuse activation when prerequisites are missing.
- **N-1/N-2 support policy**: the backend and data pipeline must accept telemetry and uploads from robots running previous versions, and models should remain interoperable across the supported version window.
- **Interface contracts**: MAJOR-version changes (new observation or action schema) require coordinated rollout of consumer and producer; CI enforces the contract.
- **Per-episode version tagging**: every uploaded episode carries model, runtime, config, and calibration versions, so training data provenance and field-attributed regressions are traceable in a mixed-version fleet.

**Example: Desired-State Reconciliation Loop (Agent-Side Skeleton)**

```python
import time

def reconcile(get_desired, get_actual, plan_steps, apply_step, is_safe_state, report):
    """Pull desired state, compute steps, apply only in a safe state, report outcome."""
    desired = get_desired()          # e.g., {"model": "2.3.0", "sw": "4.3.1", "config": "c-118"}
    actual = get_actual()
    steps = plan_steps(actual, desired)          # ordered, dependency-aware
    if not steps:
        report({"status": "in_sync", "actual": actual})
        return
    if not is_safe_state():
        report({"status": "deferred_not_safe", "pending": steps})
        return
    for step in steps:
        ok = apply_step(step)                    # download, verify, stage, activate, health-check
        report({"status": "applied" if ok else "failed", "step": step})
        if not ok:
            break                                # stop; agent rolls back this step

if __name__ == "__main__":
    state = {"model": "2.2.0", "sw": "4.3.1", "config": "c-118"}
    reconcile(
        get_desired=lambda: {"model": "2.3.0", "sw": "4.3.1", "config": "c-118"},
        get_actual=lambda: dict(state),
        plan_steps=lambda a, d: [("model", d["model"])] if a["model"] != d["model"] else [],
        apply_step=lambda s: state.update({s[0]: s[1]}) or True,
        is_safe_state=lambda: True,
        report=print,
    )
```

**Output**

```plaintext
{'status': 'applied', 'step': ('model', '2.3.0')}
```

---

### Bandwidth, Storage, and Edge Resource Management

- **Delta and layered updates** reduce transfer size: content-defined chunking or binary diffs for engines and weights, layer-level reuse for containers, and per-site adapters shipped as small deltas on top of a shared backbone.
- **Peer-assisted distribution** (site-local cache or peer-to-peer within a facility) reduces WAN load for large fleets at one site.
- **Scheduling and throttling**: downloads at off-peak or docked times; rate limits to avoid disrupting operational networking.
- **Storage planning**: reserve space for the active bundle, the rollback bundle, the staging bundle, and local log buffers. Garbage-collect older versions according to policy.
- **Compression and quantization** of shipped models (and per-target engines) with parity/behavior checks before release.
- **Engine build strategy**: prebuild hardware-specific inference engines in CI (reproducible, testable) rather than building on-device where possible; if on-device builds are needed, record builder version and settings and validate output before commit.

A rough download-time estimate for a bundle of size $S$ over a link with effective throughput $B$ and success probability per attempt $q$ (with resumable transfers) is $T \approx S/B$ plus retry overhead; planning should use *measured* effective throughput on real robot networks rather than nominal link speed.

---

### Observability for Fleet Learning and OTA

#### Telemetry Categories

| Category | Examples |
| --- | --- |
| Inventory | Robot ID, hardware revision, installed versions, ring, site |
| Update lifecycle | Download start/complete, verification result, activation result, health-check result, rollback events, durations |
| Performance | Task success, cycle time, latency percentiles, deadline misses |
| Safety | Protective stops, near-misses, limit hits, e-stops |
| Data pipeline | Segments flagged, uploaded, dropped; bandwidth used; buffer occupancy |
| Health | CPU/GPU load, memory, temperature, battery, storage headroom |
| Model behavior | Confidence distributions, action statistics, input drift scores |

All telemetry should be **tagged with versions** to enable per-version comparison, which is essential for catching regressions attributable to a specific release.

#### Fleet-Level Dashboards and Alerts

- **Update funnel**: eligible, downloaded, verified, activated, committed, rolled back, failed (with failure reasons).
- **Version distribution** across the fleet, and time-to-adoption curves.
- **Regression detectors** comparing new-version cohorts to matched control cohorts (same site/task mix).
- **Drift monitors**: input and output distribution shifts against reference baselines. A common drift indicator is the population-stability-style or divergence measure between reference distribution $P$ and current distribution $Q$; for example, using Kullback–Leibler divergence:

$$D_{KL}(P \,\|\, Q) = \sum_x P(x)\,\log\frac{P(x)}{Q(x)}$$

thresholds and choice of measure (KL, Wasserstein, MMD, PSI) should be validated empirically for the application.

- **Alerting tied to rollout guardrails** so that halts and rollbacks can be automated.

#### Key Delivery Metrics

| Metric | Meaning |
| --- | --- |
| Update success rate | Fraction of attempted updates that commit without rollback |
| Time to fleet adoption | Time until a target percentage runs the new version |
| Mean time to rollback / recovery | Speed of reverting a bad release |
| Change failure rate | Releases causing rollback or incidents |
| Flywheel cycle time | Time from a field failure to a deployed fix |
| Data yield | Fraction of uploaded data that ends up used in training |
| Version skew | Number of versions concurrently active in the fleet |

---

### Safety, Governance, and Regulation

- **Independent safety layer**: safety-rated functions (safety controllers, speed/force limits, protective stops) should not be modifiable by the learning-driven update path, or should follow a separate, stricter release process. CI must check that safety parameters are unchanged or explicitly reviewed.
- **Change classification**: determine whether an update changes the safety case (new tasks, environments, action spaces, or safety-relevant behavior). Some changes require re-evaluation, formal review, or re-certification under applicable standards and regulations.
- **Human approval and audit**: production promotion recorded with approver, evidence links, and timestamp; immutable release ledger.
- **Kill switch and fallback**: remote ability to disable a learned model and revert to a conservative fallback controller or previous version; also local autonomous fallback if the model stalls or health checks fail.
- **Continuous learning and certification**: regulatory regimes may restrict or condition *self-modifying* or continuously updated safety-relevant systems; treat each release as a discrete, evaluated version rather than uncontrolled online adaptation. Verify requirements for the specific product category and jurisdiction (for example, machinery, medical device, and AI regulations) with qualified compliance experts.
- **Cybersecurity obligations**: connected products may face legal requirements on secure update mechanisms, vulnerability handling, and support periods [verify current requirements for the target market].
- **Ethics and consent**: fleet learning from data collected in workplaces and homes requires transparency, consent or lawful basis, and worker-privacy protections; collected data should not be repurposed beyond the disclosed scope (function creep).
- **Incident response**: predefined procedures for halting rollouts, freezing data collection, notifying customers or regulators, and preserving forensic logs.

---

### Worked Example: Fleet Learning Cycle for a Warehouse Picking Fleet

**Scenario**: A fleet of 400 mobile manipulators performs bin picking across 12 warehouses. The production policy is `pick-policy 2.3.0`. Operators report failures on reflective packaging.

**Step 1: Detection and collection.** Edge triggers flag 5,200 segments over two weeks: 61% human interventions, 22% grasp timeouts, 17% low-confidence detections. A 2% random baseline sample is also uploaded. All segments carry version tags (`policy=2.3.0`, `runtime=trt-10.x`, `calib=c7`).

**Step 2: Triage.** Embedding-based clustering shows a dominant failure cluster (about 38% of flagged segments) concentrated on glossy, transparent-film packaging under overhead lighting at four sites. A second cluster traces to a stale calibration on 14 robots, which is routed to maintenance rather than to retraining.

**Step 3: Targeted data and simulation.** Teleoperators record 300 corrective demonstrations on the problem packaging. Failure scenes are reconstructed in simulation with randomized glare and material properties to generate additional training variation, tagged as synthetic in metadata.

**Step 4: Retraining candidate.** The candidate `2.4.0-rc1` is trained on a mixture: historical curated data (60%), new corrective demonstrations (15%), baseline fleet samples (15%), synthetic glare augmentation (10%). Mixture weights are recorded in the dataset manifest.

**Step 5: Gating.** CI runs contract and export tests, then the simulation suite (paired episodes against `2.3.0`, non-inferiority on nominal tasks, improvement on the new glare scenarios), a failure regression set built from past incidents, target-hardware latency benchmarks (p95 within budget), and HIL fault-injection tests. Safety parameters are diffed and unchanged. A human reviewer signs off.

**Step 6: OTA rollout.**

```plaintext
Day 0   Bundle signed; manifest compatibility: robot_sw >=4.2,<5.0; calib schema v3
Day 1   Ring 0 (internal, 6 robots): activated in maintenance window, health checks pass
Day 2-3 Shadow mode on 40 robots across 6 sites: disagreement logged, no regressions in nominal scenes
Day 4-6 Canary (12 robots, 4 sites incl. glare sites): guardrails evaluated after >=300 episodes
Day 7   Promote to Ring 2 (pilot sites), then region, then fleet over the following week
```

**Step 7: Monitoring and closure.** Version-tagged telemetry shows intervention rate on glossy packaging falling in the canary group relative to matched control robots, with no increase in latency or safety events. New residual failures (transparent bags on conveyor edges) enter the failure-mining queue, and their scenarios join the regression suite. The rollout ledger records approvals, evidence, and outcomes; `2.3.0` remains the rollback target until `2.4.0` completes its soak period.

```mermaid
sequenceDiagram
    participant R as Robot fleet
    participant E as Edge triggers
    participant C as Cloud pipeline
    participant CI as CI and gates
    participant O as OTA orchestrator
    R->>E: Operate, log with version tags
    E->>C: Upload flagged plus baseline segments
    C->>C: QC, cluster, triage, label
    C->>C: Corrective demos and sim augmentation
    C->>CI: Candidate bundle 2.4.0-rc1
    CI->>CI: Contract, sim, regression, latency, HIL, safety review
    CI->>O: Approved and signed bundle
    O->>R: Ring 0, shadow, canary, then wider rings
    R-->>O: Health, guardrail metrics, rollback events
    O-->>C: Version-tagged telemetry and new failures
```

---

### Common Pitfalls and Mitigations

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Uploading only failure data | Biased training distribution and nominal-performance regression | Include unbiased baseline samples; control mixture weights |
| Retraining only on the current policy's data | Feedback-loop narrowing of coverage | Baseline, exploration, alternative-policy, and simulated data |
| Treating federated learning as automatically private | Update leakage, membership inference | Secure aggregation, differential privacy, access controls, threat modeling |
| Non-IID client drift in FL | Poor or unstable global model | Personalization, proximal methods, clustering, central validation |
| Unsigned or weakly verified updates | Fleet-wide compromise | Signatures, secure boot, anti-rollback, TUF/Uptane-style design |
| Single-key signing without rotation or HSM | Catastrophic key compromise | HSM, role separation, rotation, offline roots |
| In-place updates without rollback slot | Bricked or unsafe robots | A/B slots, atomic activation, health-check-gated commit |
| Activating updates mid-task | Unsafe transitions or dropped tasks | Safe-state windows, task-scheduler coordination |
| Canaries that are not representative | Missed regressions at other sites | Diverse canary selection; expand gradually |
| Judging guardrails on tiny samples | False alarms or missed regressions | Minimum episode counts and appropriate statistics |
| Ignoring version skew | Incompatibilities and unexplained behavior | Compatibility matrix, N-1/N-2 policy, per-episode version tags |
| Config/flag updates outside review | Behavior change without testing | Treat config as versioned, gated release payload |
| Model change silently weakens safety | Hazardous behavior | Independent safety layer; CI diff on safety parameters; safety review |
| Massive uncompressed downloads | Failed or costly updates | Delta updates, scheduling, site caches, resumable transfer |
| Not testing rollback | Rollback fails in an incident | Regular rollback drills across hardware variants |
| Poor data-privacy handling | Legal and trust consequences | On-device redaction, minimization, retention limits, consent management |
| No incident procedure | Slow, chaotic response | Predefined halt, notification, and forensics playbooks |
| Over-personalization (too many model variants) | Untestable release matrix | Justify variants by measured benefit; use adapters and conditioning |

---

### Reference Checklist

```markdown
**Fleet Learning**
- [ ] Edge triggers defined (intervention, failure, safety, uncertainty, novelty) plus unbiased baseline sampling
- [ ] Upload budgets, prioritization, and resumable/checksummed transfer
- [ ] On-device redaction, minimization, encryption, retention, and consent handling
- [ ] Failure triage with root-cause routing (model, software, hardware, calibration)
- [ ] Dataset mixtures explicit; replay/regularization against forgetting
- [ ] Federated options assessed (secure aggregation, DP, poisoning defenses) where raw data cannot leave sites
- [ ] Field failures converted into regression scenarios

**OTA Delivery**
- [ ] Bundles versioned, signed, content-addressed, with compatibility metadata
- [ ] Verification on-device: signature, hash, anti-rollback, compatibility
- [ ] A/B or slotted activation with atomic swap and automatic rollback
- [ ] Health checks gate commit; previous version retained through soak period
- [ ] Updates applied only in safe states; power-loss safe
- [ ] Desired-state reconciliation with dependency ordering
- [ ] Delta updates, bandwidth scheduling, and storage reservation for rollback copies
- [ ] Keys in HSM with rotation, role separation, and revocation procedures

**Progressive Delivery and Operations**
- [ ] Rings with diverse canaries; shadow mode where useful
- [ ] Guardrails predefined with minimum sample sizes and automatic halt/rollback
- [ ] Version-tagged telemetry; cohort comparisons against controls
- [ ] Fleet inventory of model, runtime, software, firmware, calibration per robot
- [ ] Kill switch and conservative fallback controller
- [ ] Rollback drills and incident-response playbooks

**Safety and Governance**
- [ ] Safety-rated functions isolated from the learning update path
- [ ] Change classification and safety review with recorded approval
- [ ] Immutable release ledger and audit logs
- [ ] Regulatory, cybersecurity, and privacy obligations reviewed for target markets
```

---

### Conclusion

Fleet learning and OTA updates convert a deployed robot fleet into a continuously improving system, but only when the data path, learning process, and delivery path are each engineered for safety and reliability. On the learning side, robots select and upload high-value experience under bandwidth and privacy constraints, unbiased baseline data counters feedback-loop bias, failures are triaged by root cause, and candidates are trained, evaluated against production and regression suites, and gated. On the delivery side, signed, compatibility-checked bundles are activated atomically with health checks and automatic rollback, released progressively through shadow mode, canaries, and rings with predefined statistical guardrails, and monitored through version-tagged telemetry. Independent safety functions, strong update-channel security, explicit version-compatibility management, and well-rehearsed rollback and incident procedures keep the flywheel fast without making it dangerous.

---

**Related Topics**

- Federated learning algorithms (FedAvg, FedProx), secure aggregation, and differential privacy for robotics
- Active learning, uncertainty estimation, and novelty detection for edge data selection
- Failure mining, clustering, and regression-suite construction from field incidents
- OTA frameworks and standards: Uptane, TUF, Mender, RAUC, SWUpdate, Eclipse hawkBit
- Secure boot, TPM and secure-element device identity, and signing infrastructure with HSMs
- Progressive delivery: shadow mode, canary, ring deployment, and A/B testing on robots
- Model versioning, registries, and CI gating for robotics policies
- Delta updates, model compression, quantization, and per-target inference engine builds
- Drift detection and post-deployment monitoring for perception and control models
- Simulation-based scenario reconstruction and synthetic data amplification of field failures
- Safety cases, functional safety, and change management for learned and updatable components
- Data privacy engineering for deployed robots: redaction, consent, retention, and compliance