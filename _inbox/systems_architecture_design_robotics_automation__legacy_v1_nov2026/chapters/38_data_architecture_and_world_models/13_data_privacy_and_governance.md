## Data Privacy and Governance


### Overview

Robots and automation systems are mobile, networked sensor platforms. A single service robot may carry RGB-D cameras, LiDAR, microphones, IMUs, GNSS, and wireless radios, and it continuously builds a **world model**: an internal representation of its environment (occupancy grid, semantic map, scene graph, or neural scene representation) used for localization, planning, and manipulation. Because these representations describe homes, hospitals, factories, and the people inside them, they are often personal data, trade secrets, or both.

**Data governance** is the set of roles, policies, processes, and technical controls that determine how data is collected, classified, stored, used, shared, retained, and deleted. **Data privacy** is the subset of governance concerned with the rights and reasonable expectations of the people the data describes (data subjects). **Data security** protects confidentiality, integrity, and availability, and is a prerequisite for privacy but not a substitute for it. A system can be perfectly secure and still violate privacy by collecting data it has no purpose for.

**Key Points**

- Robots collect data about bystanders, not only about users or customers, so consent-based models alone are insufficient.
- World models, maps, and trained neural representations can embed personal data and must be treated as governed data assets.
- Privacy and governance must be designed into the architecture (edge processing, tiered storage, policy enforcement), not added after deployment.
- Governance is both organizational (roles, DPIAs, audits) and technical (policy-as-code, lineage, key management, erasure orchestration).
- Regulatory details and dates change; verify current legal status with qualified counsel. Nothing here is legal advice.

### Data Taxonomy in Robotic Systems

| Data Class | Examples | Typical Sensitivity | Main Risks |
| --- | --- | --- | --- |
| Raw perception | RGB/depth video, audio, LiDAR point clouds, thermal | High to Critical | Facial/biometric capture, speech content, interior reconstruction |
| Derived perception | Detections, tracks, pose estimates, transcripts | Medium to High | Re-identification, behavioral profiling |
| World models | Occupancy grids, semantic maps, scene graphs, NeRF/Gaussian-splat scenes | Medium to High | Floor-plan disclosure, household layout, valuables inference |
| Telemetry and state | Joint states, battery, error codes, odometry | Low to Medium | Location and routine inference from trajectories |
| Operator and user data | Accounts, voice profiles, schedules, preferences, health context | High | Identity disclosure, profiling |
| Operational and IP data | Process parameters, recipes, toolpaths, cycle times | Confidential | Trade-secret leakage, competitive intelligence |
| Security artifacts | Device certificates, keys, tokens, audit logs | Critical | Fleet compromise, impersonation |
| ML artifacts | Training sets, weights, embeddings, replay buffers | Inherits from source data | Memorization, membership inference, model inversion |

**Classification tiers** are commonly defined as Public, Internal, Confidential, and Restricted. Each tier maps to concrete controls (encryption, access approval, retention, allowed regions). The classification travels with the data as metadata.

### Core Privacy Principles Mapped to Architecture

The principles below are based on GDPR Article 5, and similar principles appear in most privacy regimes and in ISO/IEC 29100.

| Principle | Meaning | Architectural Implementation |
| --- | --- | --- |
| Lawfulness, fairness, transparency | Valid legal basis; people are informed | Consent manager, signage and robot indicators, privacy notices, ROPA (records of processing) |
| Purpose limitation | Use data only for declared purposes | Purpose tags on datasets, purpose-aware access policies |
| Data minimization | Collect only what is necessary | Edge inference, feature-only uplink, sensor gating, sampling |
| Accuracy | Keep data correct | Rectification workflows, map/identity reconciliation |
| Storage limitation | Keep only as long as needed | TTL-based retention, automated deletion jobs |
| Integrity and confidentiality | Protect against loss and unauthorized access | Encryption, device identity, RBAC/ABAC, audit logs |
| Accountability | Demonstrate compliance | DPIAs, audit evidence, governance KPIs |

### Regulatory and Standards Landscape

**Disclaimer:** The following is a technical orientation only. Applicability depends on jurisdiction, data type, and deployment. Statuses and dates marked [Unverified] may have changed.

| Instrument | Scope | Relevance to Robotics |
| --- | --- | --- |
| GDPR (EU/EEA) | Personal data of individuals in the EU | Lawful basis, DPIA for systematic monitoring, data subject rights, 72-hour breach notification, cross-border transfer rules |
| UK GDPR / DPA 2018 | UK equivalent | Similar to GDPR with UK-specific adequacy and transfer regimes |
| CCPA/CPRA (California) | Consumer personal information | Notice, deletion and opt-out rights, sensitive-data limits |
| HIPAA (US) | Protected health information | Healthcare, rehabilitation, and surgical robots handling PHI |
| BIPA (Illinois) and similar state biometric laws | Biometric identifiers | Face/voice templates collected by robots require notice and written consent |
| COPPA (US) | Children under 13 | Companion and educational robots |
| PIPL (China) and other national laws | Personal information within or originating from the jurisdiction | Localization and transfer assessments for fleets operating across borders |
| EU AI Act | AI system risk classes | Remote biometric identification restrictions, high-risk system obligations including data governance for training data; phase-in dates have been subject to proposed adjustments [Unverified] |
| EU Data Act | Access and sharing of data from connected products | Users' rights to access data generated by connected devices; applies to many robotic products [Unverified for exact scope per product] |
| EU Machinery Regulation 2023/1230 | Machinery safety, including cybersecurity of safety functions | Integrity protections for safety-related control software [Unverified for application date] |
| EU Cyber Resilience Act | Products with digital elements | Vulnerability handling and security-by-design for networked robots [Unverified for phase-in dates] |
| ISO/IEC 27001, 27701 | ISMS and privacy information management extension | Certifiable management systems |
| ISO/IEC 29100 | Privacy framework | Common terminology and principles |
| IEC 62443 | Industrial automation security | Zones and conduits, security levels for industrial robots and cells |
| NIST Privacy Framework, NIST AI RMF | Risk-based voluntary frameworks | Mapping privacy risk to engineering outcomes |

### Governance Operating Model

#### Roles and Responsibilities

| Role | Responsibility |
| --- | --- |
| Data Owner | Accountable for a dataset's purpose, classification, and access approvals |
| Data Steward | Maintains metadata, quality, definitions, and lineage |
| Data Custodian (Platform/SRE) | Operates storage, encryption, backups, and deletion mechanics |
| Data Protection Officer / Privacy Lead | Advises on legal basis, DPIAs, data subject requests, regulator contact |
| Security Officer | Threat modeling, key management, incident response |
| ML/Robotics Lead | Ensures training and runtime pipelines honor purpose and retention |
| Governance Council | Approves policies, resolves conflicts between product needs and privacy risk |

#### Governance Artifacts

- **Data inventory and ROPA:** what data exists, where it flows, the legal basis, and the retention period.
- **Data catalog:** searchable metadata including owner, classification, purpose, retention, region, and consent scope.
- **Data lineage:** the graph from sensor stream to derived dataset to model to deployed behavior.
- **Data contracts:** versioned schema plus semantic and privacy guarantees for a topic or table.
- **DPIA (Data Protection Impact Assessment):** structured risk analysis before launching high-risk processing.
- **Policy-as-code repository:** machine-enforceable access, retention, and residency rules.
- **Audit trail:** tamper-evident record of access and administrative actions.

#### DPIA Workflow

1. Describe the processing (sensors, purposes, data flows, recipients, retention).
2. Assess necessity and proportionality (could an edge-only or lower-resolution design meet the goal?).
3. Identify risks to individuals (re-identification, surveillance, discrimination, function creep).
4. Define mitigations and residual risk.
5. Record the sign-off and schedule a review trigger (new sensor, new purpose, new region).

### Reference Architecture

The architecture below places privacy controls at the earliest point possible (on the robot), enforces policy at an ingestion gateway, separates cloud storage into zones by sensitivity, and runs a governance plane that spans all layers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 470" width="100%" role="img" aria-label="Privacy-aware robot data pipeline">
<rect x="0" y="0" width="860" height="470" fill="#ffffff" />
<text x="430" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="18" font-weight="bold" fill="#111827">Privacy-Aware Robot Data Pipeline (svg_diagram)</text>
<rect x="20" y="50" width="220" height="270" rx="10" fill="#eff6ff" stroke="#2563eb" stroke-width="2" />
<text x="130" y="72" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1e3a8a">Robot Edge</text>
<rect x="35" y="85" width="190" height="44" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="130" y="104" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Sensors</text>
<text x="130" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">camera, LiDAR, microphone</text>
<rect x="35" y="140" width="190" height="44" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="130" y="159" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">On-device redaction</text>
<text x="130" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">blur, voice filter, zone gating</text>
<rect x="35" y="195" width="190" height="44" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="130" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Encrypted ring buffer</text>
<text x="130" y="230" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">TPM-sealed keys, short TTL</text>
<rect x="35" y="250" width="190" height="56" rx="6" fill="#ffffff" stroke="#2563eb" />
<text x="130" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Local policy agent</text>
<text x="130" y="289" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">uplink only if policy allows</text>
<rect x="280" y="50" width="220" height="270" rx="10" fill="#fefce8" stroke="#ca8a04" stroke-width="2" />
<text x="390" y="72" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#713f12">Ingestion Gateway</text>
<rect x="295" y="85" width="190" height="44" rx="6" fill="#ffffff" stroke="#ca8a04" />
<text x="390" y="104" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">mTLS + device identity</text>
<text x="390" y="120" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">attested fleet members only</text>
<rect x="295" y="140" width="190" height="44" rx="6" fill="#ffffff" stroke="#ca8a04" />
<text x="390" y="159" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Consent and purpose check</text>
<text x="390" y="175" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">legal basis, region, scope</text>
<rect x="295" y="195" width="190" height="44" rx="6" fill="#ffffff" stroke="#ca8a04" />
<text x="390" y="214" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Classification tagging</text>
<text x="390" y="230" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">tier, TTL, owner, lineage ID</text>
<rect x="295" y="250" width="190" height="56" rx="6" fill="#ffffff" stroke="#ca8a04" />
<text x="390" y="272" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Pseudonymization</text>
<text x="390" y="289" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">keyed HMAC / tokenization</text>
<rect x="540" y="50" width="300" height="270" rx="10" fill="#f0fdf4" stroke="#16a34a" stroke-width="2" />
<text x="690" y="72" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#14532d">Cloud Data Zones</text>
<rect x="555" y="85" width="270" height="64" rx="6" fill="#ffffff" stroke="#dc2626" />
<text x="690" y="108" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Restricted raw enclave</text>
<text x="690" y="126" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">per-subject keys, approval-gated, days-level TTL</text>
<rect x="555" y="160" width="270" height="64" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="690" y="183" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">De-identified curated lake</text>
<text x="690" y="201" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">sanitized maps, features, aggregates</text>
<rect x="555" y="235" width="270" height="72" rx="6" fill="#ffffff" stroke="#16a34a" />
<text x="690" y="258" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Training, FL, DP analytics</text>
<text x="690" y="276" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">DP-SGD, secure aggregation,</text>
<text x="690" y="292" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">privacy-budget accounting</text>
<line x1="240" y1="185" x2="278" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<line x1="500" y1="185" x2="538" y2="185" stroke="#374151" stroke-width="2" marker-end="url(#arr)" />
<rect x="20" y="345" width="820" height="105" rx="10" fill="#f5f3ff" stroke="#7c3aed" stroke-width="2" />
<text x="430" y="368" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#4c1d95">Governance Plane</text>
<text x="430" y="394" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Data catalog | Lineage graph | Policy-as-code (OPA) | Key management (KMS/HSM)</text>
<text x="430" y="416" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#111827">Tamper-evident audit log | DSAR and erasure orchestrator | DPIA and ROPA registry</text>
<text x="430" y="438" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Policies are authored once and enforced at the edge, the gateway, and each cloud zone</text>
<line x1="130" y1="320" x2="130" y2="343" stroke="#7c3aed" stroke-width="2" stroke-dasharray="5,4" />
<line x1="390" y1="320" x2="390" y2="343" stroke="#7c3aed" stroke-width="2" stroke-dasharray="5,4" />
<line x1="690" y1="320" x2="690" y2="343" stroke="#7c3aed" stroke-width="2" stroke-dasharray="5,4" />
</svg>

### Data Lifecycle Controls

Each lifecycle stage has distinct governance obligations.

```mermaid
flowchart LR
    A["Collect<br/>sensor capture"] --> B["Classify<br/>tier, purpose, TTL"]
    B --> C["Minimize<br/>redact, abstract"]
    C --> D["Store<br/>zoned, encrypted"]
    D --> E["Use<br/>policy-gated access"]
    E --> F["Share<br/>contracts, transfers"]
    F --> G["Retain or Archive<br/>TTL enforcement"]
    G --> H["Delete<br/>verified, evidenced"]
    E -. "audit events" .-> L["Audit and lineage"]
    D -. "DSAR lookup" .-> R["Subject rights<br/>access, erasure"]
    R --> H
```

| Stage | Control Objectives | Example Mechanisms |
| --- | --- | --- |
| Collect | Collect only what the purpose requires | Sensor gating, privacy zones, sampling rates, audible/visible recording indicators |
| Classify | Make sensitivity machine-readable | Automatic tagging at ingest, schema annotations |
| Minimize | Reduce identifiability before leaving the device | Face/plate blur, speech-to-intent only, semantic abstraction |
| Store | Isolate by sensitivity | Separate buckets/accounts per zone, envelope encryption |
| Use | Enforce purpose and least privilege | ABAC, just-in-time access, notebook sandboxes without egress |
| Share | Control onward disclosure | Data contracts, data-sharing agreements, transfer mechanisms such as SCCs |
| Retain | Enforce storage limitation | TTL lifecycle rules, legal-hold exceptions |
| Delete | Prove deletion | Deletion jobs with evidence, crypto-shredding, backup expiry |

### Privacy-by-Design Patterns for Robots

#### Pattern 1: Edge-First Processing

Run perception and inference on the robot and upload only the minimum derived signal. For example, upload "person-count in zone B = 3" instead of video. Edge-first processing reduces both the privacy surface and bandwidth.

#### Pattern 2: Fail-Closed Redaction

If a redaction component fails (crash, timeout, low confidence), the system must drop or hold the frame rather than uploading it unredacted. Detectors have false negatives, so redaction is a risk-reduction layer, not an absolute guarantee [Inference: residual risk depends on detector quality and scene conditions].

**Example**

```python
import cv2

_face_cascade = cv2.CascadeClassifier(
    cv2.data.haarcascades + "haarcascade_frontalface_default.xml"
)

def redact_faces(frame, blur_kernel=(51, 51)):
    """Blur detected faces in a BGR frame. Illustrative only: production systems
    typically use stronger detectors and must fail closed on error."""
    gray = cv2.cvtColor(frame, cv2.COLOR_BGR2GRAY)
    faces = _face_cascade.detectMultiScale(gray, scaleFactor=1.1, minNeighbors=5)
    for (x, y, w, h) in faces:
        roi = frame[y:y + h, x:x + w]
        frame[y:y + h, x:x + w] = cv2.GaussianBlur(roi, blur_kernel, 0)
    return frame

def safe_uplink(frame):
    try:
        return redact_faces(frame.copy())
    except Exception:
        return None  # fail closed: drop frame instead of sending raw data
```

#### Pattern 3: Privacy Zones and Sensor Gating

A robot maintains polygonal zones (bedrooms, restrooms, restricted lab areas) in the map frame. Inside a zone, cameras and microphones are disabled or restricted to non-recording safety sensing (for example, LiDAR-only collision avoidance).

```python
from shapely.geometry import Point, Polygon

class PrivacyZoneGate:
    def __init__(self, zones):
        # zones: dict[str, list[tuple[float, float]]] in map-frame meters
        self.zones = {name: Polygon(pts) for name, pts in zones.items()}

    def active_zone(self, x, y):
        p = Point(x, y)
        for name, poly in self.zones.items():
            if poly.contains(p):
                return name
        return None

    def camera_allowed(self, x, y):
        return self.active_zone(x, y) is None

gate = PrivacyZoneGate({"bedroom": [(0, 0), (4, 0), (4, 3), (0, 3)]})
print(gate.camera_allowed(1.0, 1.0))  # False
print(gate.camera_allowed(6.0, 1.0))  # True
```

**Output**



```
False
True
```

#### Pattern 4: Semantic Abstraction

Store the least descriptive representation that satisfies the task. An occupancy grid supports navigation but is much less revealing than a textured mesh. Replace "child's bedroom" labels with generic "room-3" in any map shared beyond the owner.

#### Pattern 5: Tiered Retention

| Tier | Content | Typical TTL (illustrative) |
| --- | --- | --- |
| Edge ring buffer | Raw sensor frames | Seconds to minutes |
| Incident clips | Raw data around safety events, access-controlled | Days to weeks, then delete or escalate |
| Curated features | De-identified features and aggregates | Months to years, per purpose |
| Audit logs | Access and admin events | Per regulatory and security requirements |

TTL values are policy decisions and vary by jurisdiction and purpose.

#### Pattern 6: Transparency Signals

Use LEDs or audible cues when recording, a physical camera shutter or hardware microphone switch, a visible notice of data collection in public or workplace deployments, and a privacy dashboard that shows what was collected.

### World Model and Map Governance

World models are persistent, rich, and reusable, so they deserve explicit governance.

**Why maps are personal data (in many contexts):** a floor plan combined with an address identifies a household; semantic labels and object inventories reveal lifestyle; trajectories reveal routines. Neural scene representations (NeRF, Gaussian splats) can reproduce photorealistic views of private interiors, so they must be classified at the same tier as the imagery they were trained on.

**Map sanitization pipeline**

1. Remove dynamic objects and people from the map (temporal filtering, dynamic-object segmentation).
2. Drop color and texture channels unless required.
3. Downsample geometry to the task-required resolution.
4. Generalize or remove semantic labels for shared maps.
5. Strip metadata (GPS anchors, timestamps, device IDs) not needed by consumers.
6. Assign classification and purpose tags to the sanitized artifact.

**Example**

```python
import numpy as np

def voxel_downsample(points: np.ndarray, voxel: float) -> np.ndarray:
    """Keep one representative point per voxel. points: (N, 3) array in meters."""
    keys = np.floor(points / voxel).astype(np.int64)
    _, idx = np.unique(keys, axis=0, return_index=True)
    return points[np.sort(idx)]

pts = np.random.default_rng(0).uniform(0, 5, size=(10000, 3))
coarse = voxel_downsample(pts, voxel=0.25)
print(pts.shape, coarse.shape[0] < pts.shape[0])
```

**Output**



```
(10000, 3) True
```

Coarser voxels remove fine interior detail, but this reduces rather than formally bounds re-identification risk [Inference].

**Map access tiers (example)**

| Tier | Content | Consumers |
| --- | --- | --- |
| M0 | Full-resolution semantic map | Owner, on-robot navigation stack |
| M1 | Sanitized navigation map | Fleet planners, support (with approval) |
| M2 | Aggregated coverage statistics | Analytics, product teams |
| M3 | Synthetic or randomized layouts | Simulation, public benchmarks |

### Privacy-Enhancing Technologies (PETs)

#### Pseudonymization vs. Anonymization

- **Pseudonymization** replaces identifiers with tokens while a separate mapping or key can re-link them. Under GDPR, pseudonymized data remains personal data.
- **Anonymization** makes re-identification not reasonably possible. It is a high bar and hard to demonstrate for rich sensor data.

```python
import hmac
import hashlib

def pseudonymize(identifier: str, key: bytes) -> str:
    """Keyed, deterministic pseudonym. Rotate and protect `key` in a KMS/HSM."""
    return hmac.new(key, identifier.encode("utf-8"), hashlib.sha256).hexdigest()[:32]

key = b"example-key-do-not-use-in-production"
print(pseudonymize("user-8841", key))
```

The output is a 32-character hexadecimal token that is stable for the same identifier and key.

#### k-Anonymity

A released table satisfies $k$-anonymity if every combination of quasi-identifiers appears in at least $k$ records. The worst-case probability of singling out a record by quasi-identifiers alone is bounded by:

$$\text{risk} \le \frac{1}{k}$$

k-anonymity does not protect against attribute disclosure when sensitive values within a group are homogeneous, and high-dimensional trajectory data is notoriously hard to anonymize [Inference: degree of difficulty varies by dataset].

#### Differential Privacy (DP)

A randomized mechanism $M$ is $(\varepsilon, \delta)$-differentially private if, for all neighboring datasets $D$ and $D'$ (differing in one individual) and all output sets $S$:

$$\Pr[M(D) \in S] \le e^{\varepsilon} \Pr[M(D') \in S] + \delta$$

The **Laplace mechanism** achieves $\varepsilon$-DP for a numeric query $f$ with $L_1$ sensitivity $\Delta f$:

$$M(D) = f(D) + \text{Lap}\left(\frac{\Delta f}{\varepsilon}\right)$$

Under basic sequential composition, privacy budgets add up:

$$\varepsilon_{\text{total}} = \sum_{i=1}^{m} \varepsilon_i$$

**Example**

```python
import numpy as np

def dp_count(true_count: int, epsilon: float, sensitivity: float = 1.0, rng=None) -> float:
    rng = rng or np.random.default_rng()
    return true_count + rng.laplace(loc=0.0, scale=sensitivity / epsilon)

# Fleet statistic: robots that encountered a blocked corridor today
rng = np.random.default_rng(42)
print(round(dp_count(1280, epsilon=0.5, rng=rng), 2))
```

The output is a noisy value near 1280; the exact number depends on the random seed and library version. Smaller $\varepsilon$ means stronger privacy and more noise. A privacy-budget ledger should track cumulative $\varepsilon$ per dataset and per time window.

**DP-SGD** applies DP to model training. Per-example gradients $g_i$ are clipped to norm $C$, summed, and Gaussian noise is added:

$$\tilde{g} = \frac{1}{B}\left(\sum_{i=1}^{B} \frac{g_i}{\max\left(1, \lVert g_i \rVert_2 / C\right)} + \mathcal{N}(0, \sigma^2 C^2 \mathbf{I})\right)$$

DP-SGD typically reduces model accuracy and increases training cost; the size of that trade-off depends on the model, data, and $\varepsilon$.

#### Federated Learning (FL)

In FL, robots train locally and send model updates rather than raw data. In FedAvg, the server aggregates client weights by data size:

$$w_{t+1} = \sum_{k=1}^{K} \frac{n_k}{n} w_{t+1}^{k}, \quad n = \sum_{k=1}^{K} n_k$$

FL alone is not a privacy guarantee because updates can leak information about training data. Combine it with secure aggregation, DP noise, and update clipping.

#### Other PETs

| Technology | Use in Robotics | Limitation |
| --- | --- | --- |
| Secure aggregation / MPC | Combine fleet updates so the server sees only the sum | Communication overhead, dropout handling |
| Homomorphic encryption | Compute on encrypted telemetry or features | High compute cost, restricted operations |
| Trusted Execution Environments (confidential computing) | Process restricted raw data in attested enclaves | Hardware trust assumptions, side channels |
| Synthetic data | Share datasets or simulate scenes without real subjects | Fidelity gap, possible memorization of source data |
| Geo-indistinguishability | Release perturbed locations or trajectories | Utility loss on fine-grained routing |
| On-device speech processing | Wake word and intent parsing without audio upload | Edge compute and model-size constraints |

### Data Subject Rights and Erasure Architecture

Common rights include access, rectification, erasure, restriction, portability, and objection. Robotics makes these hard because one person's data is scattered across raw logs, derived features, maps, backups, and trained models.

#### Design Requirements

- A **subject index** that maps a pseudonymous subject ID to dataset locations without storing raw identity in the lake.
- **Per-subject encryption keys** enabling crypto-shredding.
- **Lineage metadata** that links source data to derived datasets and models.
- An **erasure orchestrator** that issues deletions, tracks completion, and produces evidence.
- A policy for **models trained on erased data** (retraining schedule, machine unlearning, or documented risk assessment).

```mermaid
sequenceDiagram
    participant S as Data Subject
    participant P as Privacy Portal
    participant I as Subject Index
    participant O as Erasure Orchestrator
    participant L as Data Lake
    participant M as ML Registry
    S->>P: Submit erasure request
    P->>P: Verify identity
    P->>I: Resolve pseudonymous IDs
    I-->>P: Dataset and key references
    P->>O: Create erasure job
    O->>L: Delete rows or destroy subject key
    O->>M: Flag datasets and models using the data
    M-->>O: Retrain or unlearn schedule
    O-->>P: Completion evidence
    P-->>S: Confirmation within legal deadline
```

#### Crypto-Shredding

Encrypt each subject's data under a unique data key. Destroying the key renders all ciphertext copies (including backups) unreadable.

```python
from cryptography.fernet import Fernet

class SubjectKeyStore:
    """Illustrative only. Production systems should wrap per-subject keys with a KMS/HSM."""
    def __init__(self):
        self._keys = {}

    def _key(self, subject_id: str) -> bytes:
        return self._keys.setdefault(subject_id, Fernet.generate_key())

    def encrypt(self, subject_id: str, data: bytes) -> bytes:
        return Fernet(self._key(subject_id)).encrypt(data)

    def decrypt(self, subject_id: str, token: bytes) -> bytes:
        return Fernet(self._keys[subject_id]).decrypt(token)

    def shred(self, subject_id: str) -> None:
        self._keys.pop(subject_id, None)

store = SubjectKeyStore()
ct = store.encrypt("subj-001", b"voice-embedding-bytes")
store.shred("subj-001")
try:
    store.decrypt("subj-001", ct)
except KeyError:
    print("unrecoverable after shredding")
```

**Output**



```
unrecoverable after shredding
```

### Policy-as-Code Enforcement

Express access rules in a machine-evaluable language so that they are testable, versioned, and enforced consistently. The following Open Policy Agent (OPA) Rego example uses the `rego.v1` syntax; syntax details vary by OPA version.

```rego
package robot.data.access

import rego.v1

default allow := false

# Engineers may read internal, de-identified datasets for approved purposes
allow if {
    input.action == "read"
    input.resource.classification == "internal"
    input.subject.role == "ml_engineer"
    input.purpose in input.resource.allowed_purposes
}

# Restricted raw data requires a privacy reviewer and an approved ticket
allow if {
    input.action == "read"
    input.resource.classification == "restricted"
    input.subject.role == "privacy_reviewer"
    input.purpose == "incident_investigation"
    input.approval.ticket != ""
    input.approval.expires_at > time.now_ns()
}

# Data may not leave its permitted region
deny_transfer if {
    input.action == "export"
    input.resource.region != input.destination.region
    not input.resource.transfer_mechanism
}
```

**Retention policy as configuration**

```yaml
retention_policies:
  - id: raw-camera-edge
    zone: edge
    classification: restricted
    ttl: 60s
    on_expiry: overwrite
  - id: incident-clips
    zone: restricted-enclave
    classification: restricted
    ttl: 14d
    on_expiry: crypto_shred
    legal_hold_overrides: true
  - id: sanitized-maps
    zone: curated
    classification: confidential
    ttl: 24mo
    on_expiry: delete_with_evidence
```

### Data Contracts and Metadata

A **data contract** is a versioned agreement between the producer and consumers of a dataset or stream. It includes the schema, quality expectations, and governance attributes.

```yaml
contract:
  name: robot.perception.person_detections
  version: 1.2.0
  owner: perception-team@example.com
  steward: data-governance@example.com
  classification: confidential
  purposes_allowed: [safety_analytics, navigation_improvement]
  purposes_prohibited: [employee_performance_scoring, advertising]
  contains_personal_data: true
  identifiability: pseudonymous
  legal_basis: legitimate_interest   # confirm via DPIA and counsel
  retention: 12mo
  regions_allowed: [eu-west, eu-central]
  schema:
    - { name: ts, type: timestamp }
    - { name: robot_id, type: string, pii: false }
    - { name: track_id, type: string, pii: pseudonymous }
    - { name: bbox, type: array<float> }
    - { name: zone_id, type: string }
  guarantees:
    - "No raw imagery present"
    - "track_id rotates every 24h"
```

**Catalog metadata checklist:** owner, steward, classification, purposes, legal basis, retention, region, source systems, downstream consumers, quality metrics, last review date, and DPIA reference.

### Security Controls That Support Privacy

| Control | Purpose | Implementation Notes |
| --- | --- | --- |
| Device identity and attestation | Only genuine robots can enroll | Hardware roots of trust (TPM/secure element), secure boot, certificate-based identity |
| Transport security | Protect data in motion | TLS 1.3 with mutual authentication, DDS-Security for ROS 2 |
| Encryption at rest | Protect stored data | Full-disk on device, envelope encryption in cloud, per-zone keys |
| Key management | Control and revoke access | KMS/HSM, key rotation, separation of duties |
| Access control | Enforce least privilege | RBAC plus ABAC (purpose, region, approval state), short-lived credentials |
| Network segmentation | Contain compromise | IEC 62443 zones and conduits, data diodes for one-way flows from OT to IT |
| Audit logging | Accountability and forensics | Append-only, tamper-evident, access to logs also controlled |
| Vulnerability and patch management | Reduce exploit risk | Signed OTA updates, SBOM, coordinated disclosure process |

#### ROS 2 Security (SROS2)

SROS2 provides authentication, encryption, and access control for ROS 2 communication via DDS-Security.

```bash
# Create a keystore and an enclave for a node
ros2 security create_keystore demo_keystore
ros2 security create_enclave demo_keystore /robot/camera_node

# Enable security at runtime
export ROS_SECURITY_KEYSTORE=$PWD/demo_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run my_pkg camera_node --ros-args --enclave /robot/camera_node
```

Access-control permissions (which node may publish or subscribe to which topic) are defined in policy files. For privacy, raw image topics should be readable only by the redaction node, and downstream nodes should subscribe only to redacted topics. Exact tooling behavior varies by ROS 2 distribution.

#### Tamper-Evident Audit Log

```python
import hashlib
import json
import time

class AuditLog:
    def __init__(self):
        self.entries = []
        self._prev = "0" * 64

    def append(self, actor, action, resource, purpose):
        rec = {
            "ts": time.time(), "actor": actor, "action": action,
            "resource": resource, "purpose": purpose, "prev": self._prev,
        }
        digest = hashlib.sha256(json.dumps(rec, sort_keys=True).encode()).hexdigest()
        self.entries.append({**rec, "hash": digest})
        self._prev = digest
        return digest

    def verify(self):
        prev = "0" * 64
        for e in self.entries:
            body = {k: v for k, v in e.items() if k != "hash"}
            recomputed = hashlib.sha256(json.dumps(body, sort_keys=True).encode()).hexdigest()
            if body["prev"] != prev or recomputed != e["hash"]:
                return False
            prev = e["hash"]
        return True

log = AuditLog()
log.append("alice", "read", "incident-clip-771", "incident_investigation")
log.append("bob", "export", "sanitized-map-22", "support_case")
print(log.verify())
log.entries[0]["actor"] = "mallory"
print(log.verify())
```

**Output**



```
True
False
```

### Governing ML Pipelines and Models

World models and perception models trained on fleet data inherit the governance obligations of their training data.

**Risks**

- **Memorization and extraction:** models can reproduce training samples, particularly rare or duplicated ones.
- **Membership inference:** an attacker infers whether a given person or scene was in the training set.
- **Model inversion:** reconstruction of sensitive attributes from model outputs or embeddings.
- **Neural scene leakage:** reconstructing private interiors from shared radiance-field or splat models.
- **Annotation pipeline exposure:** human labelers and third-party vendors can see raw frames. Publicly reported incidents in the consumer-robotics sector have involved leaks from annotation workflows [Unverified: specifics vary by incident].

**Controls**

| Area | Control |
| --- | --- |
| Dataset intake | Provenance check, consent and purpose verification before inclusion |
| Documentation | Datasheets for datasets, model cards recording data sources, intended use, and limitations |
| Curation | Deduplication, outlier and rare-sample review, removal of flagged subjects |
| Training | DP-SGD or federated training for sensitive tasks, restricted compute environments |
| Evaluation | Membership-inference and extraction tests before release |
| Labeling | Redacted inputs, vetted vendors, no-download viewers, access logging |
| Deployment | Model registry with lineage to datasets so that erasure and retention events propagate |
| Management system | AI management standards such as ISO/IEC 42001 and NIST AI RMF for process governance |

### Special Deployment Contexts

| Context | Privacy and Governance Considerations |
| --- | --- |
| Domestic and companion robots | Intimate environments, children's data, voice assistants, family members who did not consent, high expectations of privacy |
| Healthcare and assistive robots | PHI handling, business associate agreements, clinical audit trails, patient dignity in monitoring |
| Warehouses and factories | Worker monitoring laws, works council consultation, prohibition of using safety data for performance scoring unless lawfully justified |
| Public-space robots (delivery, security, cleaning) | Incidental capture of bystanders, signage, retention minimization, law-enforcement request procedures |
| Agriculture and infrastructure inspection | Adjacent private property capture, geofencing, aerial regulations |
| Telepresence and teleoperation | Remote operators see private spaces; require operator vetting, session recording policies, and visual obfuscation options |
| Multi-tenant fleets | Strict tenant isolation, per-tenant keys, contractual limits on cross-tenant model training |

### Cross-Border Data Flows

Fleets deployed across regions must respect data residency and transfer rules.

- Pin each robot's data to a home region by default and route uplink to regional endpoints.
- Use transfer mechanisms (adequacy decisions, standard contractual clauses, and transfer impact assessments) where cross-border movement is required.
- Keep keys in the same jurisdiction as the data when residency obligations demand it.
- Prefer sending aggregates or model updates across borders rather than raw data.
- Tag each dataset with `region` and enforce egress through policy checks (see the Rego `deny_transfer` rule above).

### Incident Response and Breach Handling

1. **Detect:** anomaly detection on access patterns, exfiltration alerts, device compromise signals.
2. **Contain:** revoke device certificates and credentials, isolate affected zones, rotate keys.
3. **Assess:** determine data categories, volume, and individuals affected using lineage and audit logs.
4. **Notify:** under GDPR, notify the supervisory authority without undue delay and, where feasible, within 72 hours of becoming aware of a reportable breach; notify individuals when risk is high. Other jurisdictions set different deadlines.
5. **Remediate:** patch, retrain affected models if needed, update policies.
6. **Review:** post-incident analysis feeding back into DPIAs and controls.

Robot-specific considerations include remote-access misuse (for example, an unauthorized teleoperation session), compromised OTA channels, and lost or resold devices that retain stored data (secure wipe on decommissioning is required).

### Metrics and Assurance

| KPI | Description |
| --- | --- |
| Classification coverage | Percentage of datasets with owner, class, purpose, and TTL set |
| Edge redaction rate | Share of uplinked frames that passed through redaction, with measured detector recall on audits |
| Retention compliance | Share of records deleted within TTL |
| DSAR turnaround | Median and 95th-percentile time to fulfil access and erasure requests |
| Privileged access | Number of standing restricted-zone entitlements and mean approval duration |
| Privacy budget | Cumulative $\varepsilon$ consumed per dataset and window |
| Policy test coverage | Share of policies with automated unit tests |
| Incident metrics | Mean time to detect and contain data incidents |

**Assurance activities:** internal audits, red-team exercises targeting re-identification and data exfiltration, periodic DPIA reviews, third-party certification (for example ISO/IEC 27001 with 27701), and vendor assessments for annotation and cloud processors.

### Maturity Model

| Level | Description |
| --- | --- |
| 1. Ad hoc | Raw data uploaded by default, no catalog, deletion manual |
| 2. Managed | Basic classification, encryption, and retention rules; DPIAs for major products |
| 3. Defined | Edge minimization, zoned storage, policy-as-code, subject-rights workflow |
| 4. Measured | KPIs tracked, privacy budgets accounted, lineage connects data to models |
| 5. Optimized | Automated enforcement and evidence collection, continuous privacy testing, PETs standard in pipelines |

### Trade-Offs and Design Tensions

- **Utility vs. privacy:** redaction and noise can reduce perception and model quality. Quantify the loss with benchmarks rather than assume it.
- **Debuggability vs. minimization:** incident forensics benefits from raw data. Resolve with short-lived, access-controlled incident capture and explicit approvals.
- **Edge compute vs. cost:** on-device redaction adds compute and thermal load; budget it during hardware selection.
- **Personalization vs. data collection:** persistent maps and user profiles improve robot behavior but increase retention risk. Prefer local storage with user-controlled deletion.
- **Central learning vs. federated learning:** FL reduces raw-data movement but adds system complexity and does not remove the need for DP or secure aggregation.

### Implementation Checklist

1. Inventory all sensors and data flows; document purposes and legal bases.
2. Define classification tiers and map each data class to a tier.
3. Run a DPIA before launch and on each significant change.
4. Implement edge-first minimization with fail-closed redaction.
5. Establish zoned cloud storage with per-zone keys and approval-gated raw access.
6. Encode access, retention, and residency rules as tested policy-as-code.
7. Build a subject index, lineage tracking, and an erasure orchestrator with evidence output.
8. Apply PETs (DP, FL, secure aggregation) to analytics and training where risk warrants.
9. Document datasets and models; test for memorization and membership inference.
10. Secure devices end to end (identity, secure boot, encrypted storage, signed OTA, decommission wipe).
11. Prepare incident response runbooks with regulatory notification timelines.
12. Track KPIs and schedule periodic audits and policy reviews.

### Common Pitfalls

- Treating "blurred faces" as anonymization while voices, gait, body shape, and context remain identifying.
- Relying on consent alone while bystanders have no opportunity to consent.
- Uploading raw data "temporarily" with no TTL enforcement.
- Sharing maps and scene models without sanitization or access tiers.
- Ignoring backups, logs, caches, and replay buffers during deletion.
- Retraining pipelines that silently re-ingest erased data.
- Granting broad standing access to annotation vendors or support staff.
- Using the same keys across tenants or regions.
- Documenting policies without automated enforcement or evidence.

**Conclusion**

Robotic systems turn the physical world into data, so privacy and governance are architectural requirements rather than paperwork. Effective designs minimize collection at the edge, classify and tag data at ingest, separate storage by sensitivity, enforce purpose-aware access through policy-as-code, and maintain lineage that links raw data to maps, features, and models. Subject rights, retention, and incident response must be operational capabilities with measurable outcomes. Because laws, standards, and threat models evolve, governance should be a continuous program with owners, metrics, and review cycles.

**Related Topics**

- Data Lineage and Provenance Tracking for Sensor Pipelines
- Consent Management and Transparency Interfaces for Robots
- Differential Privacy Budget Accounting in Fleet Analytics
- Federated Learning and Secure Aggregation for Robot Fleets
- Machine Unlearning and Model Retraining Policies
- Confidential Computing for Sensor Data Processing
- Zero-Trust Architecture and IEC 62443 Zoning for Robotic Cells
- DDS-Security and SROS2 Access Control Policy Design
- Sanitization and Sharing of Maps and Neural Scene Representations
- Data Contracts and Schema Governance for Robotics Telemetry
- Cross-Border Transfer Mechanisms and Data Residency Engineering
- AI Management Systems (ISO/IEC 42001) and EU AI Act Data Governance Requirements
- Secure OTA Updates and Device Lifecycle Management
- Privacy Red-Teaming and Re-Identification Testing