## Fleet Data Pipelines


A **fleet data pipeline** is the end-to-end system that moves data from many deployed robots to the places where it is stored, validated, indexed, curated, and used, and that moves policies and requests back to the robots. It spans the robot (capture, buffering, upload), the network (transport, retries, authentication), the cloud (ingestion, stream and batch processing, storage, catalog), and the consumers (analytics, triage, dataset builds, training). It is distinct from a single-robot logger because it must handle thousands of intermittently connected, heterogeneous, independently failing producers.

A **world model** is a learned predictive model of environment dynamics, for example $\hat{o}_{t+1} = f_\theta(o_{\le t}, a_{\le t})$. Its quality is bounded by the quantity, diversity, and correctness of the experience that reaches the training system. The fleet data pipeline is the supply chain for that experience. It decides what gets captured, how fast it arrives, how much is lost, how it is filtered, and how reliably it can be traced back to its origin.

**Key Points**

- Separate the pipeline into distinct paths by latency and fidelity: a low-latency telemetry path, a segment (clip) path for high-bandwidth sensor data, a bulk path for opportunistic uploads, and a downlink path for policies, configuration, and collection requests.
- Design the edge for **store-and-forward**: robots log locally, upload when connectivity allows, and delete only after the server confirms receipt with a verified checksum.
- Use **at-least-once delivery with idempotent consumers** (content-addressed keys, deduplication) to get effectively-once results without fragile exactly-once machinery.
- Plan capacity with explicit arithmetic: data rates, uplink bandwidth, edge storage versus outage duration, and worker utilization.
- Prioritize uploads (safety events first, baseline samples last) and apply backpressure so bursts degrade gracefully instead of failing.
- Reconcile what each robot says it produced against what the cloud received, because silent loss is the most damaging failure mode.
- Treat the pipeline as a closed loop: deployed-model failures drive targeted collection requests, which change what the robots capture next.
- Instrument the pipeline itself with freshness, backlog, loss, and cost metrics, and test it with fault injection.

---

### Scope and Requirements

Fleet data has several classes with very different needs. A single pipeline design rarely suits all of them.

| Path | Content | Latency target | Volume per robot | Loss tolerance | Typical transport |
| --- | --- | --- | --- | --- | --- |
| **Telemetry** | Health, battery, localization quality, task counters | Seconds | Under about 10 KB/s | Low-rate gaps acceptable | MQTT, gRPC streaming, HTTPS batches |
| **Safety and audit events** | E-stops, faults, config changes, access records | Seconds to minutes | Sparse | Must not be lost | Reliable messaging plus durable local queue |
| **Event clips** | Multi-sensor windows around triggers | Minutes to hours | Tens of GB per day [illustrative] | Prioritized, bounded loss | Resumable object upload |
| **Baseline and bulk logs** | Random samples, full logs for investigation | Hours to days | Variable | Droppable under budget pressure | Opportunistic upload on good links |
| **Downlink** | Policies, models, configs, collection requests | Minutes | Small to large (models) | Must be verified and signed | Pull-based sync, OTA channel |

**Cross-cutting requirements**

- **Durability:** once acknowledged, data survives component failure.
- **Integrity:** checksums at every hop, and signed manifests for provenance.
- **Idempotency:** retries and duplicates are harmless.
- **Scalability:** adding robots increases load roughly linearly without redesign.
- **Cost control:** bandwidth, storage, and compute budgets are enforced by design.
- **Security and privacy:** device identity, encryption, redaction, and least-privilege access.
- **Observability:** every stage emits metrics that expose lag, loss, and error rates.
- **Evolvability:** schemas, pipeline code, and policies change over time without breaking history.

---

### Reference Architecture

(svg_diagram) The architecture below shows the edge tier, the ingest and processing tier, the data products, and the feedback loop to the robots.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 490" width="100%" role="img" aria-label="Fleet data pipeline reference architecture">
<title>Fleet Data Pipeline Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="880" height="490" fill="#ffffff" />
<text x="440" y="26" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Fleet Data Pipeline Reference Architecture (svg_diagram)</text>
<text x="20" y="52" font-family="Helvetica, Arial, sans-serif" font-size="12" font-weight="bold" fill="#1565c0">EDGE (EACH ROBOT)</text>
<rect x="20" y="60" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="95" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Sensors + Nodes</text>
<text x="95" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">non-real-time tap</text>
<rect x="190" y="60" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="265" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Logger + Triggers</text>
<text x="265" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">ring buffer, segments</text>
<rect x="360" y="60" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="435" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Local Store</text>
<text x="435" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">quota + inventory</text>
<rect x="530" y="60" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="605" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Uplink Agent</text>
<text x="605" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">priority + retry</text>
<rect x="700" y="60" width="150" height="70" rx="8" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="775" y="91" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Device Agent</text>
<text x="775" y="111" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">OTA + policy sync</text>
<line x1="170" y1="95" x2="188" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="340" y1="95" x2="358" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="510" y1="95" x2="528" y2="95" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="605" y1="130" x2="605" y2="198" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<text x="613" y="168" font-family="Helvetica, Arial, sans-serif" font-size="10" fill="#111111">mTLS + resumable upload</text>
<text x="20" y="192" font-family="Helvetica, Arial, sans-serif" font-size="12" font-weight="bold" fill="#2e7d32">CLOUD INGEST AND PROCESSING</text>
<rect x="530" y="200" width="150" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="605" y="231" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Ingest Gateway</text>
<text x="605" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">auth + checksum verify</text>
<rect x="360" y="200" width="150" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="435" y="231" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Object Store</text>
<text x="435" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">raw zone, immutable</text>
<rect x="190" y="200" width="150" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="265" y="231" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Event Bus</text>
<text x="265" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">SegmentIngested</text>
<rect x="20" y="200" width="150" height="70" rx="8" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="95" y="231" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Pipeline Workers</text>
<text x="95" y="251" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">validate, align, index</text>
<line x1="530" y1="235" x2="512" y2="235" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="360" y1="235" x2="342" y2="235" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="190" y1="235" x2="172" y2="235" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<text x="20" y="322" font-family="Helvetica, Arial, sans-serif" font-size="12" font-weight="bold" fill="#ef6c00">DATA PRODUCTS AND FEEDBACK</text>
<rect x="20" y="330" width="150" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="95" y="361" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Catalog + Lineage</text>
<text x="95" y="381" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">episode index</text>
<rect x="190" y="330" width="150" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="265" y="361" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Curated Datasets</text>
<text x="265" y="381" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">manifests + shards</text>
<rect x="360" y="330" width="150" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="435" y="361" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Training + Eval</text>
<text x="435" y="381" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">world model, policy</text>
<rect x="530" y="330" width="150" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="605" y="361" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Fleet Triage</text>
<text x="605" y="381" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">failures, drift, gaps</text>
<rect x="700" y="330" width="150" height="70" rx="8" fill="#fff3e0" stroke="#ef6c00" stroke-width="2" />
<text x="775" y="361" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Collection Policy</text>
<text x="775" y="381" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="11" fill="#111111">triggers + requests</text>
<line x1="95" y1="270" x2="95" y2="328" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="170" y1="365" x2="188" y2="365" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="340" y1="365" x2="358" y2="365" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="510" y1="365" x2="528" y2="365" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="680" y1="365" x2="698" y2="365" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<line x1="775" y1="330" x2="775" y2="132" stroke="#37474f" stroke-width="2" marker-end="url(#fa)" />
<text x="783" y="290" font-family="Helvetica, Arial, sans-serif" font-size="10" fill="#111111">signed downlink</text>
<rect x="20" y="425" width="830" height="50" rx="8" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="435" y="447" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Cross-cutting: Device Identity · Encryption · Schema Registry · Retention Policy</text>
<text x="435" y="466" text-anchor="middle" font-family="Helvetica, Arial, sans-serif" font-size="13" fill="#111111">Pipeline Observability · Cost Controls · Access Audit</text>
</svg>

---

### Edge Tier

The edge tier is where data is born, and it is also the most failure-prone and resource-constrained part of the system. Its design principle is **store-and-forward**: the robot never depends on connectivity for correct operation, and it deletes data only after the cloud confirms a verified copy.

#### Responsibilities

| Component | Responsibility |
| --- | --- |
| **Capture tap** | Subscribes to sensor and state streams without affecting real-time control |
| **Ring buffer** | Keeps recent history in memory so the seconds before a trigger can be saved |
| **Trigger engine** | Evaluates rules (faults, near-misses, low model confidence, operator flags, remote requests) and a baseline sampler |
| **Segmenter** | Writes bounded-size container files (for example MCAP, a chunked and indexed container for timestamped multi-topic messages), finalized atomically |
| **Local store manager** | Enforces per-class quotas, watermarks, and eviction order |
| **Inventory** | A durable record of every segment created, with ID, size, hash, class, priority, and state |
| **Uplink agent** | Schedules uploads by priority, link quality, and budget, with retry and resume |
| **Device agent** | Pulls signed policies, configuration, and software updates, and reports device state |

#### Segment Lifecycle

```mermaid
stateDiagram-v2
    [*] --> Captured
    Captured --> Sealed: close segment, compute checksum
    Sealed --> Queued: assign class and priority
    Queued --> Uploading: link available and budget allows
    Uploading --> Queued: failure, backoff
    Uploading --> Verified: server ack with matching hash
    Verified --> Evictable: retention rules met
    Evictable --> [*]
    Queued --> Dropped: emergency eviction, counted
    Dropped --> [*]
```

Every transition is persisted, so a reboot or power loss resumes from the last durable state rather than losing track of segments.

#### Edge Pre-Processing

Doing work on the robot can reduce bandwidth and cost, but it also reduces what can be recovered later.

| Technique | Benefit | Cost or risk |
| --- | --- | --- |
| Compression (zstd or lz4 for messages, H.264 or similar for video) | Large reduction in volume | CPU load, lossy artifacts for video |
| Downsampling or cropping | Smaller uploads | Irreversible information loss |
| On-robot privacy redaction (face blurring) | Sensitive pixels never leave the device | CPU/GPU cost, requires quality audits |
| On-robot embeddings or detections | Enables search and triage without raw upload | Embeddings depend on a specific model version; record it |
| Event scoring | Selects what is worth uploading | Selection bias; record the rule and inclusion probability |

**Edge storage sizing.** To survive a network outage of duration $T_{\text{out}}$ without dropping data, local capacity must satisfy

$$C_{\text{edge}} \ge R_{\text{in}}\,T_{\text{out}}\,(1+m)$$

where $R_{\text{in}}$ is the average ingest rate into local storage and $m$ is a safety margin. For example, with 25 GB/day of captured segments and a target of surviving 3 days offline with a 30 percent margin, $C_{\text{edge}} \ge 25 \times 3 \times 1.3 = 97.5$ GB, which is comfortably below a 1 TB drive but must be shared with the ring buffer, system files, and other log classes.

---

### Transport Layer

#### Protocol Choices

| Option | Strengths | Weaknesses | Typical use |
| --- | --- | --- | --- |
| **MQTT** (QoS 0, 1, or 2) | Lightweight, designed for unreliable networks, persistent sessions | Not suited to very large payloads. Brokers commonly impose message size limits [verify provider quotas] | Telemetry, events, commands |
| **gRPC / HTTP/2 streaming** | Strong typing (Protobuf), bidirectional streams, flow control | Long-lived connections need careful reconnection logic | Telemetry streams, control RPCs |
| **HTTPS with multipart or presigned object-store URLs** | Direct-to-storage uploads, no gateway bottleneck for bulk bytes | Requires an orchestration step to issue URLs and confirm completion | Segment uploads |
| **tus (open resumable upload protocol)** | Standardized resume semantics over HTTP | Needs a compatible server | Large file uploads |
| **Message queue clients (Kafka, Pub/Sub, etc.)** | High throughput, replay | Heavy client for edge devices; usually fronted by a gateway | Cloud-side streaming |

A common pattern is two lanes: a small, reliable messaging lane for telemetry, events, and control, and a bulk lane that uploads large segments directly to object storage using resumable multipart uploads. Object stores typically support multipart uploads with per-part size bounds and a maximum part count (for example, Amazon S3 uses 5 MiB minimum part size except for the last part and up to 10,000 parts) [provider-specific; verify current limits].

#### Upload Protocol

```mermaid
sequenceDiagram
    participant R as Robot Uploader
    participant G as Ingest Gateway
    participant S as Object Store
    participant B as Event Bus
    R->>G: Request upload with segment ID, sha256, size, metadata (mTLS)
    G-->>R: Upload session with presigned part URLs
    R->>S: Upload parts, resumable and retryable
    R->>G: Complete upload
    G->>S: Verify size and checksum
    G->>S: Commit object under content-addressed key
    G->>B: Publish SegmentIngested event
    G-->>R: Acknowledge, safe to mark Verified
```

The robot marks a segment `Verified` (and eligible for eviction) only after the acknowledgment that follows server-side verification.

#### Retries, Backoff, and Jitter

Retrying immediately after failure causes synchronized retry storms when thousands of robots reconnect simultaneously. Use **exponential backoff with full jitter**:

$$d_n = U\big(0,\ \min(c,\ b\,2^{n})\big)$$

where $n$ is the attempt number, $b$ is the base delay, $c$ is the cap, and $U(a,b)$ is a uniform random draw. Jitter spreads reconnection load over time.

```python
import random

def backoff_delay(attempt: int, base: float = 1.0, cap: float = 60.0, rng=random) -> float:
    """Full-jitter exponential backoff delay in seconds."""
    ceiling = min(cap, base * (2 ** attempt))
    return rng.uniform(0.0, ceiling)

# Upper bounds of the delay window for attempts 0..7
print([min(60.0, 1.0 * 2 ** n) for n in range(8)])
```

**Output**

```text
[1.0, 2.0, 4.0, 8.0, 16.0, 32.0, 60.0, 60.0]
```

If each attempt succeeds independently with probability $p$, the expected number of attempts is $1/p$, and the probability that all $k$ attempts fail is $(1-p)^k$. For $p = 0.8$ and $k = 5$, that is $0.2^5 = 3.2 \times 10^{-4}$. Real failures are correlated (a dead link fails every attempt), so treat this as an optimistic bound. [Inference]

#### Delivery Semantics

| Guarantee | Meaning | Practical note |
| --- | --- | --- |
| At-most-once | Never duplicated, may be lost | Acceptable only for disposable telemetry |
| At-least-once | Never lost (if retried), may be duplicated | Default for fleet pipelines |
| Exactly-once | Neither lost nor duplicated | Hard end to end across edge, network, and cloud |

The robust approach is **at-least-once delivery plus idempotent processing**. Make every write safe to repeat by deriving identity from content or from a stable key such as `(robot_id, stream, sequence_number)`.

---

### Ingestion Tier

The ingest gateway is the single controlled entry point to the cloud. Its jobs are authentication, authorization, upload brokering, integrity verification, and event publication.

**Responsibilities**

- **Authenticate devices** with per-device credentials (for example mutual TLS with certificates issued at provisioning and rotated regularly) and map each identity to a robot, a fleet, and a tenant.
- **Authorize** which streams and classes a device may upload, and enforce per-device rate and volume quotas.
- **Broker uploads** by issuing short-lived, scoped presigned URLs so bulk bytes flow directly to storage.
- **Verify integrity** by comparing the server-side checksum and size with the values the robot declared.
- **Commit atomically** by writing to a temporary location, verifying, and then publishing under a final key.
- **Emit events** (`SegmentIngested`) only after the commit succeeds.

#### Content-Addressed Keys and Idempotent Ingest

Naming the stored object by the hash of its bytes makes duplicate uploads harmless and enables deduplication:

```text
raw/<first 2 hex>/<next 2 hex>/<sha256>.mcap
```

```python
import hashlib


class Ingest:
    def __init__(self):
        self.store = {}     # object key -> bytes
        self.catalog = {}   # object key -> metadata

    def put(self, payload: bytes, claimed_sha256: str, meta: dict) -> str:
        actual = hashlib.sha256(payload).hexdigest()
        if actual != claimed_sha256:
            return "rejected_checksum_mismatch"
        key = f"raw/{actual[:2]}/{actual[2:4]}/{actual}.mcap"
        if key in self.store:
            return "duplicate_ignored"
        self.store[key] = payload
        self.catalog[key] = meta
        return "stored"


ing = Ingest()
data = b"segment-A"
good = hashlib.sha256(data).hexdigest()

print(ing.put(data, good, {"robot": "amr-12"}))          # first upload
print(ing.put(data, good, {"robot": "amr-12"}))          # retry after a lost ack
print(ing.put(b"segment-A-corrupted", good, {"robot": "amr-12"}))  # corrupted in transit
print(len(ing.store))
```

**Output**

```text
stored
duplicate_ignored
rejected_checksum_mismatch
1
```

A retry after a lost acknowledgment is a no-op, and a corrupted upload is rejected rather than stored.

#### Object Layout and Zones

| Zone | Content | Mutability |
| --- | --- | --- |
| `raw/` | Verified uploads exactly as received | Immutable |
| `quarantine/` | Objects that failed validation, with reason codes | Immutable, reviewed by triage |
| `standardized/` | Decoded, time-aligned, unit-normalized episodes | Rebuilt by pipeline versions |
| `curated/` | Filtered, labeled, split, training-ready data | Versioned by manifest |
| `derived/` | Caches (resized video, latent codes), keyed by input hash and processor version | Disposable |

---

### Streaming Telemetry Path

Telemetry is small, frequent, and time-sensitive. It feeds dashboards, alerts, fleet health analysis, and trigger tuning.

#### Architecture

1. Robots publish compact, schema-defined messages (Protobuf, Avro, or JSON Schema) to the gateway.
2. The gateway forwards to a partitioned log (Kafka, Kinesis, Pub/Sub, or similar), **keyed by `robot_id`** so per-robot ordering is preserved.
3. Stream processors compute rolling aggregates and detect anomalies.
4. Sinks write to a time-series store for dashboards and to columnar storage (Parquet or a table format) for long-term analysis.

#### Event Time, Processing Time, and Late Data

A robot may upload data minutes or days after it was generated. Analytics must use **event time** (when the measurement happened) rather than **processing time** (when the cloud saw it). A **watermark** estimates how far event time has progressed:

$$w(t) = \max_i t^{\text{event}}_i - \delta$$

where $\delta$ is the allowed lateness. Windows close when the watermark passes their end, and later arrivals are routed to a correction path (reprocessing or a late-data table) rather than silently dropped.

#### Schema Management

- Use a **schema registry** so producers and consumers agree on message definitions, and enforce compatibility rules (backward, forward, or full compatibility).
- Never change field meaning or units in place. Add a new field or bump a major version.
- Stamp each message with the schema version and the robot's software version.

#### Throughput and Partitioning

A widely cited rule of thumb sizes partition count as

$$P \ge \max\left(\frac{T_{\text{target}}}{T_p},\ \frac{T_{\text{target}}}{T_c}\right)$$

where $T_{\text{target}}$ is the target throughput, $T_p$ is measured per-partition producer throughput, and $T_c$ is measured per-partition consumer throughput. Treat it as a starting point and benchmark on your own infrastructure. [Inference] Fleet telemetry is usually modest in bytes (for example 1,000 robots × 10 messages/s × 300 B = 3 MB/s), so key distribution and consumer logic matter more than raw volume.

---

### Segment Processing Pipeline

The segment path turns raw uploads into validated, indexed, curated data. It is event-driven and orchestrated as a directed acyclic graph (DAG) of idempotent tasks.

```mermaid
flowchart LR
    E["SegmentIngested event"] --> V["Verify container<br/>schema and integrity"]
    V -->|fail| Q[("Quarantine")]
    V -->|pass| D["Decode and extract episodes"]
    D --> T["Time-align and unit-normalize"]
    T --> C["Quality checks<br/>timing, physics, media"]
    C -->|fail| Q
    C -->|pass| P["Privacy redaction"]
    P --> I["Index and embed"]
    I --> L["Label and score<br/>success, novelty, value"]
    L --> K["Register in catalog<br/>with lineage"]
    K --> N["Notify consumers<br/>triage, curation"]
```

#### Design Rules for Pipeline Tasks

- **Idempotent:** re-running a task with identical inputs yields identical outputs or overwrites the same output key.
- **Content-addressed outputs:** an output key can be derived from input hashes, code version, and parameters, so repeated work is detected and skipped.
- **Pinned environments:** run tasks from container images identified by digest, and record the digest.
- **Explicit failure handling:** retry transient errors with backoff, send persistent failures to a **dead-letter queue** (a holding queue for messages that repeatedly fail processing) with the error attached, and never drop silently.
- **Backfill and reprocessing:** because raw data is immutable, any derived stage can be recomputed after a bug fix or a new algorithm version. Design tasks and storage to allow this at fleet scale.
- **Separation of control and data planes:** the orchestrator moves references and metadata, and workers read and write bulk data directly.

#### Pipeline Definition (Tool-Agnostic Sketch)

Orchestrators such as Airflow, Dagster, Prefect, Argo Workflows, and Flyte can express this DAG. The sketch below is intentionally generic.

```yaml
pipeline: segment-processing
version: 1.4.0
trigger: {event: SegmentIngested}
defaults:
  retries: 3
  retry_backoff: exponential_jitter
  on_exhausted: dead_letter
steps:
  - name: verify_container
    image: registry.example.com/pipeline/verify@sha256:<digest>
    inputs: [raw_segment]
    outputs: [verify_report]
  - name: decode_and_align
    needs: [verify_container]
    params: {target_hz: 30, sync_tolerance_ms: 15}
    outputs: [aligned_episodes]
  - name: quality_checks
    needs: [decode_and_align]
    params: {thresholds_version: q-thresholds-5}
    outputs: [quality_report]
    on_fail: quarantine
  - name: redact_privacy
    needs: [quality_checks]
    params: {face_blur: true, audio_redact: true}
    outputs: [anonymized_episodes]
  - name: index_and_embed
    needs: [redact_privacy]
    params: {embedder: encoder-v3}
    outputs: [episode_index_rows, embeddings]
  - name: register_catalog
    needs: [index_and_embed]
    emits_lineage: true
```

---

### Catalog, Indexing, and Search

A **catalog** is the metadata system that makes petabytes of segments searchable and traceable. A **manifest** is a machine-readable list of episodes and their hashes that defines a dataset version. The catalog stores the information needed to build manifests.

**Episode index fields (examples)**

| Group | Fields |
| --- | --- |
| Identity | `episode_id`, `blob_sha256`, `blob_uri`, `t_start_ns`, `t_end_ns` |
| Origin | `robot_id`, `embodiment`, `site`, `sw_version`, `calibration_id`, `policy_version` |
| Capture | `capture_rule`, `inclusion_probability`, `priority`, `capture_time`, `ingest_time` |
| Quality | `quality_status`, `drop_rate`, `sync_skew_ms_p99`, `quarantine_reason` |
| Semantics | `task_label`, `success`, `failure_mode`, `novelty_score` |
| Governance | `consent_basis`, `allowed_uses`, `privacy_hold`, `retention_class` |

Store the index in a columnar or table format that supports versioned snapshots (Parquet with Delta Lake, Iceberg, or Lance, or a warehouse). Add a **vector index** over episode or clip embeddings to support similarity search ("find situations like this failure"). The embedding is valid only for the encoder that produced it, so store the encoder identifier with each vector.

```sql
-- Find high-quality near-miss and e-stop episodes for one embodiment since September
SELECT episode_id, blob_uri, capture_rule, inclusion_probability
FROM episodes
WHERE embodiment = 'mobile-manipulator-a'
  AND capture_rule IN ('near_miss', 'estop')
  AND capture_time >= DATE '2026-09-01'
  AND quality_status = 'pass'
  AND NOT privacy_hold;
```

Keeping `capture_rule` and `inclusion_probability` in the index matters because trigger-based capture over-represents rare events. A dataset assembled from these rows needs that information to correct for selection bias, for example by inverse-probability weighting: $\hat{\mu} = \frac{1}{N}\sum_{i=1}^{N} f(x_i)/\pi(x_i)$, where $\pi(x_i)$ is the probability that observation $x_i$ was captured.

---

### Capacity Planning

Capacity planning turns fleet size and policy into concrete numbers for links, storage, and compute. All values below are illustrative assumptions. Measure real rates on real hardware.

#### Bandwidth

For $N$ robots each uploading $V$ GB/day through an upload window of $T_{\text{up}}$ seconds with a protocol and retry margin $\epsilon$:

$$R_{\text{fleet}} = \frac{N\,V\,\cdot 8000}{T_{\text{up}}}\,(1+\epsilon)\ \text{Mbit/s}$$

(where 1 GB is taken as 8,000 Mbit). With $N=50$, $V=25$ GB, $T_{\text{up}} = 16\ \text{h} = 57{,}600$ s, and $\epsilon = 0$:

$$R_{\text{fleet}} = \frac{50 \times 25 \times 8000}{57{,}600} \approx 173.6\ \text{Mbit/s}$$

which is about 3.47 Mbit/s per robot. If many robots share one site uplink, this number often drives architecture decisions such as reducing fidelity, staggering uploads, or caching at a site gateway.

#### Worker Capacity and Queueing

Let $\lambda$ be the arrival rate of segments to be processed and $\mu$ the service rate of one worker. The **utilization** of $c$ workers is

$$\rho = \frac{\lambda}{c\,\mu}$$

and the system is stable only if $\rho < 1$. For a single-server M/M/1 queue (Poisson arrivals, exponential service), the mean waiting time in the queue relative to the mean service time is $\rho/(1-\rho)$:

| Utilization $\rho$ | Queue wait as a multiple of service time |
| --- | --- |
| 0.50 | 1.0 |
| 0.70 | 2.3 |
| 0.80 | 4.0 |
| 0.90 | 9.0 |
| 0.95 | 19.0 |

Waiting time grows sharply as utilization approaches 1, so provision for utilization well below 1 (for example a target near 0.7) and absorb bursts with a queue and autoscaling. Real arrivals are bursty, not Poisson, so these values are optimistic guides. [Inference]

**Little's law** relates the average number of items in a system $L$, the arrival rate $\lambda$, and the mean time in the system $W$:

$$L = \lambda\,W$$

**Example.** 50 robots produce 48 event clips per day each (6 events/hour × 8 hours), so 2,400 clips per day. If each clip needs 4 minutes of processing, then $\mu = 15$ clips/hour per worker.

- Averaged over 24 hours, $\lambda = 100$ clips/hour. For a target $\rho \le 0.7$, $c \ge 100/(15 \times 0.7) \approx 9.5$, so 10 workers.
- If uploads arrive within a 16-hour window, $\lambda = 150$ clips/hour, giving $c \ge 150/(15 \times 0.7) \approx 14.3$, so 15 workers.
- With $\lambda = 100$/hour and a mean time in system of 0.5 hour, Little's law gives $L = 50$ clips in the system on average.

#### Outage Catch-Up

If a site's link is down for time $T_{\text{out}}$, the backlog is $B = V_{\text{day}}\,T_{\text{out}}$ (in days). When the link returns, with capacity $C$ and steady-state load $R$:

$$T_{\text{catch}} = \frac{B}{C - R}$$

This requires $C > R$. If $C \le R$, the backlog never drains, which is a strong argument for link headroom and for dropping low-priority data during recovery.

---

### Prioritization, Backpressure, and Data Selection

#### Priority Scheduling

Not all segments are equally valuable, and bandwidth is finite. Typical priority order: safety and audit events, then failures and interventions, then operator flags, then low-confidence clips, then baseline samples. A scheduler dequeues by priority and fills the available budget:

```python
import heapq
from dataclasses import dataclass, field


@dataclass(order=True)
class Seg:
    priority: int                       # 0 is most urgent
    captured_at: int                    # older first within a priority
    name: str = field(compare=False)
    size_mb: float = field(compare=False)


def plan_uploads(segments, budget_mb):
    heap = list(segments)
    heapq.heapify(heap)
    sent, deferred, remaining = [], [], budget_mb
    while heap:
        s = heapq.heappop(heap)
        if s.size_mb <= remaining:
            sent.append(s.name)
            remaining -= s.size_mb
        else:
            deferred.append(s.name)
    return sent, deferred, remaining


segs = [
    Seg(0, 100, "estop_0412", 900.0),
    Seg(1, 50,  "near_miss_0411", 600.0),
    Seg(3, 10,  "low_conf_0409", 300.0),
    Seg(4, 5,   "baseline_0405", 400.0),
    Seg(2, 70,  "operator_0413", 500.0),
]
sent, deferred, left = plan_uploads(segs, budget_mb=2000.0)
print("sent:", sent)
print("deferred:", deferred)
print("remaining_mb:", left)
```

**Output**

```text
sent: ['estop_0412', 'near_miss_0411', 'operator_0413']
deferred: ['low_conf_0409', 'baseline_0405']
remaining_mb: 0.0
```

Strict priority can starve low-priority data indefinitely. **Aging** gradually raises the urgency of waiting items, for example $p_{\text{eff}} = p - \alpha\,\Delta t$ (lower is more urgent), where $\Delta t$ is time in queue and $\alpha$ is an aging rate. Baseline samples matter because they preserve an unbiased view of nominal behavior, so cap how long they can be deferred.

#### Value-Aware Selection Under a Budget

When a budget limits uploads, selection can be framed as a knapsack problem. Each candidate $i$ has an estimated value $v_i$ (for example a novelty, uncertainty, or failure-relevance score) and size $s_i$:

$$\max_{x \in \{0,1\}^n} \sum_i v_i x_i \quad \text{subject to} \quad \sum_i s_i x_i \le B$$

A greedy heuristic ranks by $v_i/s_i$ and fills the budget. It is fast but not optimal in general.

```python
def greedy_select(items, budget_mb):
    ranked = sorted(items, key=lambda it: it["value"] / it["size_mb"], reverse=True)
    chosen, used, total = [], 0.0, 0.0
    for it in ranked:
        if used + it["size_mb"] <= budget_mb:
            chosen.append(it["name"])
            used += it["size_mb"]
            total += it["value"]
    return chosen, round(total, 3), used


items = [
    {"name": "A", "value": 0.9, "size_mb": 600},
    {"name": "B", "value": 0.5, "size_mb": 100},
    {"name": "C", "value": 0.7, "size_mb": 400},
    {"name": "D", "value": 0.2, "size_mb": 50},
]
chosen, total, used = greedy_select(items, budget_mb=700)
print("selected:", chosen, "value:", total, "size_mb:", used)
```

**Output**

```text
selected: ['B', 'D', 'C'] value: 1.4 size_mb: 550.0
```

In this instance the greedy result matches the optimum (A plus B also reaches value 1.4). Value scores are only as good as the model that produces them, and selection by learned scores shapes the training distribution. Record the scorer version and the selection decision as provenance.

#### Backpressure

| Layer | Mechanism |
| --- | --- |
| Edge | Quotas, watermarks, drop-lowest-priority policy, counted drops |
| Transport | Per-device rate limits, flow control, retry with jitter |
| Gateway | Admission control, load shedding for low-priority classes |
| Queues | Bounded queues, dead-letter queues, consumer lag alerts |
| Workers | Autoscaling on queue depth and age |
| Storage | Lifecycle rules and cost budgets per fleet and per tenant |

The key property is **graceful degradation**: under overload, the system sheds the least valuable data first and reports what it shed, rather than failing unpredictably.

---

### Downlink: Policy, Configuration, and Collection Requests

The pipeline is bidirectional. Policies and requests flow to the fleet, and their effects return as data.

**Device state model.** A common pattern is a **desired/reported state** (sometimes called a device shadow or twin): the cloud stores the desired configuration for each robot, the robot reports its actual state, and an agent reconciles the difference. Pull-based sync works better than pushing to intermittently connected devices.

**Safe rollout**

- Sign all policies, configurations, and models, and verify signatures on the robot.
- Roll out in stages: canary cohort, then a larger cohort, then the full fleet, with automatic rollback on health regressions.
- Version everything and stamp each captured segment with the policy version in effect when it was recorded.
- Allow per-site overrides (for example restrictions on raw video leaving a facility), enforced on the robot.

**Targeted collection requests.** Failure triage often reveals a gap, such as a failure mode that is rare in the current data. A collection request instructs a cohort of robots to capture more of it:

```yaml
collection_request:
  id: cr-2026-10-24-017
  hypothesis: "grasp failures on reflective objects"
  cohort: {embodiment: arm-a, sw_version: ">=4.2.0", sites: [site03, site07]}
  trigger: "gripper_slip_detected and surface_reflectance_score > 0.7"
  window: {pre_s: 10, post_s: 15}
  profile: full
  budget: {max_clips_per_robot_per_day: 20, max_total_gb: 500}
  expires: 2026-11-14
  approvals: [data-owner, privacy-review]
```

Requests need explicit budgets, expirations, and approvals so that a single request cannot exhaust bandwidth or collect data outside its consented purpose. The resulting data carries the request ID as its `capture_rule`, which keeps the selection mechanism traceable.

---

### Reliability, Reconciliation, and Failure Modes

#### Inventory Reconciliation (Anti-Entropy)

Acknowledgments can be lost and bugs can drop data silently. Each robot periodically reports an **inventory summary**: counts and a hash of segment IDs per day, per class. The cloud compares this against what it holds. A mismatch triggers a targeted request for missing segments. Without reconciliation, a loss may go unnoticed until someone needs the data.

If the robot reports that it created $N_{\text{rep}}$ segments and the cloud holds $N_{\text{rcv}}$, the **completeness** is

$$\text{completeness} = \frac{N_{\text{rcv}}}{N_{\text{rep}}}$$

Track completeness per class, per robot, and per day. Remember that completeness against what the robot reports cannot reveal data the robot never captured because of logger failure, which is why logger health metrics are also required.

#### Failure Modes

| Failure | Symptom | Mitigation |
| --- | --- | --- |
| Intermittent or no connectivity | Growing local backlog | Store-and-forward, edge sizing, priority uploads |
| Mid-upload disconnect | Partial objects | Resumable multipart uploads, verify before commit |
| Lost acknowledgment | Duplicate uploads | Content-addressed idempotent commits |
| Corruption in transit or at rest | Checksum mismatch | End-to-end checksums, quarantine, re-upload |
| Retry storm after outage | Gateway overload | Jittered backoff, admission control |
| Clock jumps or drift on robots | Misordered events | Log monotonic and synchronized time with sync status |
| Schema change breaking consumers | Parse failures, dead letters | Schema registry, compatibility enforcement |
| Poison message or segment | Worker crash loop | Retry limits, dead-letter queue, isolation |
| Consumer lag | Stale dashboards, delayed triage | Autoscaling, lag alerts, load shedding |
| Hot partition | One consumer saturated | Better keys, partition rebalancing |
| Region or zone outage | Ingest unavailable | Multi-zone deployment, robot-side buffering, failover endpoints |
| Cost runaway | Unexpected storage or egress bills | Budgets, per-tenant quotas, lifecycle rules, alerts |
| Silent logger failure on robot | No data, no errors | Heartbeat expectations, completeness against operating time |

**Testing.** Inject faults on purpose: cut links mid-upload, kill workers, duplicate and reorder messages, corrupt bytes, skew clocks, and flood the gateway with simultaneous reconnects. Verify that data is neither lost nor duplicated in the catalog, that priorities hold, and that drops are counted.

---

### Observability and Service-Level Objectives

| Metric | Why it matters |
| --- | --- |
| **Capture-to-catalog freshness** $F = t_{\text{catalog}} - t_{\text{capture}}$ (p50, p95, p99) | End-to-end pipeline latency as experienced by consumers |
| Upload backlog (bytes and oldest-item age) per robot, site, and priority | Early warning of connectivity or bandwidth issues |
| Completeness by class and day | Detects loss |
| Rejection and quarantine rate, by reason | Detects data quality regressions and device faults |
| Queue depth and consumer lag | Detects processing bottlenecks |
| Retry and duplicate rates | Indicates network health and idempotency load |
| Drop counts at the edge | Detects overload and budget pressure |
| Policy version distribution across the fleet | Shows rollout progress and stragglers |
| Per-robot data rate versus budget | Detects noisy triggers and runaway logging |
| Cost per robot per day, per stage | Controls spend |

**Example service-level objectives (illustrative).**

- 99 percent of priority-0 segments are in the catalog within 4 hours of capture while the robot has connectivity.
- Completeness of safety-class segments is 100 percent after reconciliation.
- 99.9 percent of ingest requests are acknowledged within a defined latency bound.
- Dead-letter queue items are triaged within one business day.

Use correlation identifiers (segment ID, episode ID, run ID) across logs and traces so a single segment can be followed from robot to dataset.

---

### Security, Privacy, and Governance

- **Device identity:** per-device keys or certificates provisioned in a secure process, rotated, and revocable. A compromised or decommissioned robot's credentials must be disabled quickly.
- **Transport and storage:** encrypt in transit and at rest. Use short-lived, narrowly scoped upload credentials.
- **Least privilege:** separate roles for ingest, processing, curation, and training. Restrict raw video and audio far more tightly than metrics.
- **Multi-tenancy:** isolate customer or site data using separate buckets or prefixes, separate encryption keys, and policy-enforced access boundaries. Respect data residency requirements.
- **Privacy transformations as pipeline steps:** blur faces and license plates, redact audio, and drop restricted-area streams, preferably on the robot before upload. Treat each as a versioned, auditable activity.
- **Purpose and consent:** carry the consent basis and allowed uses in metadata and enforce them when datasets are assembled.
- **Integrity and audit:** per-segment checksums, signed manifests, and a tamper-evident audit log of access and export.
- **Supply chain:** pin pipeline images by digest and record which pipeline version produced each artifact.
- **Retention and deletion:** apply per-class retention at the edge and in the cloud, support legal holds, and propagate deletions through lineage to derived artifacts. Applicable legal obligations vary by jurisdiction.
- **Sanitization:** treat externally supplied strings in logs and metadata as untrusted to prevent injection.

---

### Feeding World Model Training

The pipeline's final responsibility is to deliver trustworthy, well-described data to training systems.

1. **Dataset builds from catalog queries.** A build selects episodes by metadata, writes a manifest of episode hashes and parameters, and freezes it as a versioned dataset. The training job pins that dataset version rather than a mutable location.
2. **Sequence integrity.** World models train on contiguous windows such as $(o_t, a_t, o_{t+1})$ or longer clips. Sharding and filtering must not split an episode in ways that break temporal context, and windows with dropped frames should be excluded or masked.
3. **Selection-bias awareness.** Trigger-based capture over-represents anomalies. Use the recorded `capture_rule` and `inclusion_probability` to weight, stratify, or mix with baseline data.
4. **Action semantics and calibration lineage.** Stamp control mode, controller rate, embodiment, and calibration IDs so the trainer can condition on or stratify by them.
5. **Freshness versus stability.** Continuous ingest produces a moving target. Use scheduled dataset releases (for example nightly candidates, with promotion gates) so experiments remain comparable.
6. **Streaming loaders and caches.** Training reads shards sequentially from object storage with local caching. Derived caches (latent codes, resized frames) should be keyed by a hash of the raw object, the encoder identity, and the preprocessing parameters, so changing the encoder invalidates stale caches: $k = H(h_{\text{raw}} \Vert \text{enc} \Vert h_{\text{pre}})$, where $H$ is a cryptographic hash and $\Vert$ is concatenation.
7. **Frozen evaluation sets.** Hold evaluation episodes under a separate, stricter process so they do not drift as ingest continues.
8. **Closing the loop.** Evaluate deployed models on fleet data, identify failure clusters, and generate collection requests that target them.

---

### Technology Mapping

These are examples of component categories and common choices, not endorsements. Availability, features, and limits vary by provider and version.

| Layer | Category | Common choices (examples) |
| --- | --- | --- |
| Edge recording | Container and recorder | MCAP, rosbag2 (ROS 2) |
| Edge transport | Messaging | MQTT clients, gRPC |
| Edge fleet management | Device agents and OTA | Cloud IoT services, open-source device-management and update frameworks |
| Ingest | API gateway and auth | Managed API gateways, mTLS-terminating proxies |
| Bulk storage | Object storage | S3-compatible stores, GCS, Azure Blob |
| Event bus | Streaming log or pub/sub | Kafka, Kinesis, Pub/Sub, Event Hubs |
| Stream processing | Stateful processing | Flink, Spark Structured Streaming, Kafka Streams |
| Orchestration | Workflow DAGs | Airflow, Dagster, Prefect, Argo Workflows, Flyte |
| Table and catalog | Versioned tables and metadata | Delta Lake, Iceberg, Lance, DataHub, OpenMetadata |
| Lineage | Lineage events | OpenLineage, W3C PROV vocabulary |
| Dataset versioning | Data version control | DVC, lakeFS, manifest-based schemes |
| Observability | Metrics, logs, traces | Prometheus-style metrics, OpenTelemetry |
| Robotics data platforms | Fleet data and visualization | Commercial and open-source platforms exist, such as Foxglove-style tooling [evaluate current capabilities] |

---

### Worked Example: A 50-Robot Fleet

**Scenario.** Fifty mobile manipulators operate 8-hour shifts at one site. Each captures about 25 GB/day of segments (event clips plus baseline). The site has a shared uplink and robots upload in a 16-hour off-shift window.

**Step 1: Bandwidth.** From the capacity formula, the fleet needs about 173.6 Mbit/s averaged over the window, or about 3.47 Mbit/s per robot. Total daily ingest is $50 \times 25 = 1{,}250$ GB, or 1.25 TB.

**Step 2: Edge storage.** To survive a 3-day outage with a 30 percent margin, each robot needs at least 97.5 GB for segments, which fits on a 1 TB drive alongside the ring buffer and other classes.

**Step 3: Processing capacity.** With 2,400 clips per day, 4 minutes of processing per clip, and a target utilization of 0.7, roughly 10 workers (24-hour average) to 15 workers (16-hour burst window) are needed. Configure autoscaling on queue depth and oldest-item age.

**Step 4: Priorities and budgets.** E-stops and near-misses are priority 0 and 1, operator flags priority 2, low-confidence clips priority 3, baseline priority 4 with aging so baseline samples are never deferred beyond a set number of days. A per-robot daily budget (for example 30 GB) triggers fidelity downgrades before drops.

**Step 5: Outage and recovery.** The site link fails for 3 days. Backlog is $3 \times 1{,}250 = 3{,}750$ GB $= 30{,}000$ Gbit. If the link capacity is $C = 400$ Mbit/s and the steady load is $R = 173.6$ Mbit/s, the headroom is $226.4$ Mbit/s:

$$T_{\text{catch}} = \frac{30{,}000\ \text{Gbit}}{0.2264\ \text{Gbit/s}} \approx 132{,}500\ \text{s} \approx 36.8\ \text{h}$$

Catch-up takes about a day and a half of continuous uploading, assuming the normal load continues. During recovery, strict priority ensures safety segments arrive first. Jittered backoff spreads the reconnect of all 50 robots. After recovery, inventory reconciliation compares per-day segment counts and hashes against what the cloud holds and requests anything missing.

**Step 6: Validation of outcomes.** Dashboards show capture-to-catalog freshness spiking during the outage and returning to its normal p95 afterward. The completeness metric reaches 100 percent for safety-class segments after reconciliation, and the number of dropped baseline segments is reported, not hidden.

All numbers in this example are illustrative assumptions.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Deleting local data before verified acknowledgment | Permanent loss on failed uploads | Delete only after server-side checksum verification |
| No idempotency | Duplicates inflate datasets and costs | Content-addressed keys, deduplication |
| Synchronized retries | Gateway overload after outages | Exponential backoff with jitter, admission control |
| Using processing time for analytics | Wrong windows when uploads are late | Event-time semantics, watermarks, correction paths |
| No inventory reconciliation | Silent loss | Periodic robot-versus-cloud comparison |
| Uniform handling of all data | Safety data stuck behind bulk uploads | Priority classes and separate lanes |
| Provisioning for average load only | Bursts cause queue explosions | Target utilization well below 1, autoscaling, bounded queues |
| Unbounded queues | Memory exhaustion, hidden delay | Bounded queues, backpressure, dead-letter handling |
| Dropping failed items silently | Hidden bias | Quarantine with reason codes and counts |
| Mutable raw data | Irreproducible pipelines | Immutable raw zone, derived artifacts with lineage |
| Ignoring capture rules | Uncorrectable selection bias | Store trigger and inclusion probability per segment |
| Unversioned schemas and policies | Misinterpreted historical data | Schema registry, versioned policies stamped on data |
| Shared credentials across robots | Large blast radius on compromise | Per-device identity and revocation |
| Pipeline code changes without version tracking | Cannot explain dataset differences | Pin image digests, record versions in lineage |
| No cost controls | Surprise bills | Per-robot and per-tenant budgets, lifecycle rules, alerts |
| Testing only the happy path | Failures discovered in production | Fault injection and recovery drills |

---

### Implementation Checklist

1. Classify data into paths (telemetry, safety events, clips, bulk) and define latency, durability, and loss tolerance for each.
2. Measure real data rates and compute edge storage, uplink, and processing capacity with explicit margins.
3. Implement store-and-forward on the robot with a durable inventory and a segment state machine.
4. Choose transports per lane, and implement resumable, checksum-verified uploads with jittered retries.
5. Build an ingest gateway with per-device identity, scoped upload credentials, server-side verification, and atomic commit.
6. Adopt content-addressed object keys and idempotent consumers throughout.
7. Define schemas in a registry with compatibility rules, and stamp software, policy, and calibration versions on all data.
8. Orchestrate idempotent processing tasks with pinned environments, dead-letter queues, and quarantine reasons.
9. Build a catalog with lineage, quality metrics, capture rules, inclusion probabilities, and governance fields, plus a vector index for similarity search.
10. Implement priority scheduling with aging, budgets, backpressure, and value-aware selection.
11. Build the downlink path with signed, staged, versioned policies and approval-controlled collection requests.
12. Implement inventory reconciliation and completeness tracking.
13. Instrument freshness, backlog, loss, rejection, and cost metrics, and set service-level objectives.
14. Enforce privacy transformations, access controls, retention rules, and deletion propagation.
15. Connect the catalog to dataset builds with pinned manifests, frozen evaluation sets, and feedback from fleet triage.
16. Run fault-injection and disaster-recovery drills on a schedule.

---

**Conclusion**

A fleet data pipeline is the infrastructure that converts the scattered, intermittent experience of many robots into curated, traceable, trustworthy data for learning and operations. The core design ideas are store-and-forward edges, separate lanes for different data classes, at-least-once delivery with idempotent content-addressed commits, event-driven idempotent processing, a rich catalog with lineage, explicit capacity arithmetic, priority-aware backpressure, inventory reconciliation against silent loss, and a signed downlink that closes the loop between deployed behavior and future data collection. For world models, these choices determine which dynamics are represented in training data, how biased the selection is, and how confidently any defect can be traced and corrected.

**Related Topics**

- Dataset management and versioning (manifests, content addressing, reproducible splits)
- Logging policy and retention (event triggers, inclusion probabilities, tiered retention)
- Data quality and provenance (validation gates, lineage graphs, drift monitoring)
- Over-the-air updates and fleet configuration management
- Time synchronization and clock management across a fleet
- Stream processing, event-time semantics, and watermarking
- Workflow orchestration and idempotent pipeline design
- Active data selection, novelty detection, and selection-bias correction
- Edge computing, on-robot inference, and bandwidth-aware design
- Multi-tenant data platforms, data residency, and privacy engineering