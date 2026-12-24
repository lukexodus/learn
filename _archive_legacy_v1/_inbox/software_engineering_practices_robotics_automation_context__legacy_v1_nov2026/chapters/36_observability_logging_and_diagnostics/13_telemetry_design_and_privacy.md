## Telemetry Design and Privacy


### Purpose and Scope

**Telemetry** is the automated collection and transmission of data about a system's operation to a place where it can be analyzed. For a robot fleet, that includes metrics (battery, temperature, loop timing), logs, traces, discrete events (mission started, e-stop pressed), state snapshots, diagnostics, crash artifacts, and sometimes raw sensor data.

Telemetry design is a trade-off. Engineers want more data to debug failures, improve reliability, and train models. Privacy, security, cost, and law all push toward collecting less. Robotics sharpens the tension because robots are **sensor platforms operating among people**:

- Cameras, microphones, and LiDAR capture bystanders who never agreed to anything.
- A robot's pose history is a movement log of the places it works, and sometimes of the person it serves.
- Home and workplace robots reveal floor plans, schedules, and routines.
- Operators and teleoperators generate data that can be used to monitor individual employees.
- Robots are often physically accessible, so data stored on them can be extracted.

This reference covers how to design telemetry so it is useful, efficient, and privacy-protective: classification, minimization, anonymization techniques, pipeline architecture, transport security, retention and deletion, governance, and testing.

**Disclaimer**: This is technical guidance, not legal advice. Which obligations apply depends on jurisdiction, product scope, your role (for example controller or processor under data protection law), and the facts of the deployment. Involve your data protection officer or counsel for regulated deployments. Behavior of the tools described varies by version.

---

### Core Concepts

| Term | Definition |
| --- | --- |
| **Personal data** | Information relating to an identified or identifiable person. A robot ID can become personal data when it can be linked to an owner, household, or operator |
| **Pseudonymization** | Replacing identifiers with tokens so data cannot be attributed to a person without additional information kept separately. It is still personal data under many laws |
| **Anonymization** | Irreversibly altering data so individuals are no longer identifiable by any reasonably likely means. Hard to achieve and easy to overclaim |
| **Data minimization** | Collecting only what is necessary for a specified purpose |
| **Purpose limitation** | Using data only for the purposes declared at collection |
| **Storage limitation** | Keeping data no longer than needed |
| **Quasi-identifier** | An attribute that is not identifying alone but identifies in combination (site + time + robot model) |
| **k-anonymity** | A release property: every combination of quasi-identifiers appears for at least $k$ records |
| **Differential privacy (DP)** | A mathematical guarantee that the output of an analysis barely changes if one individual's data is added or removed |
| **Data subject** | The person the data is about (owner, operator, bystander) |
| **Controller / processor** | The party deciding why and how data is processed, and a party processing it on the controller's behalf |
| **DPIA** | Data Protection Impact Assessment, a structured risk assessment for high-risk processing |
| **Data protection by design and by default** | Building privacy-protective choices into systems and making the most protective settings the default |
| **OTLP** | OpenTelemetry Protocol, a standard wire protocol for traces, metrics, and logs |
| **Store-and-forward** | Buffering data locally during connectivity loss and sending it later |

**Refreshers for related concepts**

- **OpenTelemetry (OTel)** is a vendor-neutral set of APIs, SDKs, and a **Collector** (a pipeline of receivers, processors, and exporters) for generating and routing telemetry.
- **ROS 2 diagnostics** are status messages (`diagnostic_msgs`) published by nodes, with levels OK, WARN, ERROR, and STALE.
- **SROS2** is the ROS 2 security tooling that configures DDS-Security (authentication, access control, encryption) for ROS 2 communications.

---

### Telemetry Design Fundamentals

#### Start from Decisions, Not Data

Every telemetry signal should exist to support a decision or an obligation. A useful discipline is a short **telemetry specification** per signal:

1. **Purpose**: what question does it answer or what decision does it drive?
2. **Consumer**: which team or system uses it?
3. **Fidelity**: what resolution, frequency, and precision are needed?
4. **Classification**: how sensitive is it?
5. **Retention**: how long is it useful?
6. **Owner**: who is accountable for it?

If no purpose or consumer can be named, do not collect the signal. "We might need it someday" is the most common source of excess data.

#### Signal Types in Robotic Fleets

| Signal type | Examples | Typical volume | Typical sensitivity |
| --- | --- | --- | --- |
| **Metrics** | Battery state of charge, CPU temperature, control-loop latency, mission counts | Low (bytes per sample) | Low |
| **Events** | Mission completed, e-stop engaged, firmware updated, localization lost | Low to moderate | Low to moderate (may include location or operator) |
| **Logs** | Application and middleware messages | Moderate to high | Moderate (free text may leak data) |
| **Traces** | Request and callback timing across services | Moderate | Low to moderate |
| **State snapshots** | Configuration, parameters, software versions | Low | Moderate (parameters can contain secrets) |
| **Diagnostics** | Aggregated component health | Low | Low |
| **Sensor recordings** | Camera, LiDAR, audio, IMU, odometry | Very high | **High** (people, places) |
| **Crash artifacts** | Core dumps, minidumps, backtraces | High | **High** (memory may hold any data) |
| **Fleet/business data** | Throughput, task durations, customer-visible KPIs | Low | Moderate |

#### Data Model and Schema Discipline

- Use a **typed, versioned schema** (Protobuf, Avro, JSON Schema) so data is validated at the edge and in the collector.
- Attach standard **resource attributes**: robot or fleet identifier, site, software version, hardware revision. Follow OpenTelemetry semantic conventions where they exist, so tools interoperate.
- Include **units** and **timestamps in UTC** with clear provenance (device clock versus server receive time).
- Give every event a unique **event ID** for deduplication, because store-and-forward delivery is usually at-least-once.
- Version schemas and keep a **catalog** of every field with its classification. Reject unknown fields at ingestion (allowlist).

**Example catalog excerpt**

```yaml
# telemetry_catalog.yaml (excerpt)
version: 12
events:
  - name: robot.mission.completed
    purpose: "Fleet reliability and throughput reporting"
    owner: fleet-reliability
    classification: T1
    legal_basis: legitimate_interest      # confirm with counsel for your context
    retention_days: 395
    sampling: {strategy: always}
    fields:
      - {name: event_id,        type: uuid}
      - {name: robot_pseudonym, type: string, identifiability: pseudonymous}
      - {name: site_id,         type: string, identifiability: none}
      - {name: mission_type,    type: enum, values: [delivery, inspection, cleaning]}
      - {name: duration_s,      type: float, unit: s}
      - {name: outcome,         type: enum, values: [success, failed, aborted]}
      - {name: sw_version,      type: string}
    forbidden_fields: [operator_name, camera_frame, audio, wifi_ssid]

  - name: robot.navigation.stuck
    purpose: "Diagnose navigation failures"
    owner: navigation
    classification: T1
    retention_days: 90
    sampling: {strategy: rate_limit, max_per_hour: 20}
    fields:
      - {name: event_id,      type: uuid}
      - {name: site_id,       type: string}
      - {name: location_cell, type: string, note: "5 m grid cell in the site frame, not GPS"}
      - {name: recovery_count, type: int}
      - {name: planner_state, type: enum, values: [planning, recovering, aborted]}
```

CI should fail any change that emits a field not present in the catalog or marked forbidden.

#### Volume, Sampling, and Cost

The aggregate data rate is the sum over signals of frequency times size:

$$B = \sum_{i} f_i \, s_i$$

**Example**: 500 robots, each emitting 10 events per minute of about 400 bytes:

$$B = 500 \times \frac{10}{60} \times 400 \approx 33{,}300 \ \text{B/s} \approx 2.9 \ \text{GB/day}$$

Techniques to control volume (and exposure):

| Technique | Description | Privacy effect |
| --- | --- | --- |
| **Edge aggregation** | Send counts, histograms, min/max/mean over a window | Strong: raw detail never leaves the device |
| **Downsampling** | Reduce frequency of high-rate signals | Moderate |
| **Probabilistic sampling** | Keep each event with probability $p$ | Moderate |
| **Rate limiting** | Cap events per time window | Moderate |
| **Event-triggered capture** | Record detailed data only around anomalies | Strong when combined with local retention |
| **Tail-based sampling** | Decide to keep a trace after seeing the outcome | Moderate |
| **Delta or change-based reporting** | Send only on change | Moderate |

For probability sampling, attach a weight $w = 1/p$ to each kept event, so population counts can be estimated:

$$\hat{N} = \sum_{j \in \text{kept}} w_j$$

**Cardinality**: Avoid unbounded label values (free-text strings, per-message IDs, timestamps) in metric labels. Each unique combination creates a new time series, which increases storage and can expose identifying values.

#### Reliability: Store-and-Forward

Robots lose connectivity. Design the local buffer for the worst expected outage:

$$Q = \sum_i r_i \cdot T_{outage}$$

**Example**: 5 KB/s of telemetry for an 8-hour outage:

$$Q = 5{,}000 \times 28{,}800 = 144{,}000{,}000 \ \text{B} \approx 144 \ \text{MB}$$

Guidelines:

- **Prioritize**: safety, security, and health events survive longest. Under pressure, drop high-volume low-priority data first.
- **Bound the buffer** and define an eviction policy. A full disk can itself cause a failure.
- **Encrypt the buffer** (see below), because buffered data persists on a device that may be stolen or returned.
- **Deduplicate** by event ID on ingestion.
- Apply **privacy transforms before buffering**, so the unredacted form is never written to disk.

#### Telemetry Levels and Remote Control

Offer defined, documented levels, with the most protective as the default:

| Level | Content | Activation |
| --- | --- | --- |
| **0: Essential only** | Data required for safety, security, legal, or contractual obligations | Always (and disclosed) |
| **1: Basic health** | Aggregated health metrics, software version, coarse error counts | Default for most deployments |
| **2: Diagnostic** | Detailed logs, traces, finer location, triggered snapshots | Opt-in or time-limited support session |
| **3: Full capture** | Raw sensor data and recordings | Explicit approval, narrow scope, short retention, audit trail |

Levels should be changed through an **authenticated, signed configuration channel** with an audit record of who changed what, why, and for how long. Time-limited elevation (automatic expiry) prevents "temporary" debugging from becoming permanent collection.

---

### Privacy-Gated Pipeline Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 400" role="img" aria-label="Privacy-gated telemetry pipeline">
<rect x="0" y="0" width="900" height="400" fill="#f8f9fb" stroke="#c9ced6" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1f2937">Privacy-Gated Telemetry Pipeline (svg_diagram)</text>
<rect x="10" y="40" width="290" height="300" rx="10" fill="#eff6ff" stroke="#2563eb" stroke-dasharray="6 4" />
<text x="155" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Robot / Edge trust zone</text>
<rect x="30" y="70" width="250" height="60" rx="8" fill="#dbeafe" stroke="#2563eb" />
<text x="155" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Sensors + ROS 2 nodes</text>
<text x="155" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">raw data stays local by default</text>
<rect x="30" y="150" width="250" height="60" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="155" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[1] Telemetry gate</text>
<text x="155" y="194" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">allowlist, minimize, pseudonymize</text>
<rect x="30" y="230" width="250" height="60" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="155" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[2] Encrypted local buffer</text>
<text x="155" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">bounded, prioritized store-and-forward</text>
<rect x="320" y="40" width="250" height="300" rx="10" fill="#f5f3ff" stroke="#7c3aed" stroke-dasharray="6 4" />
<text x="445" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Transport + ingestion zone</text>
<rect x="335" y="230" width="220" height="60" rx="8" fill="#ede9fe" stroke="#7c3aed" />
<text x="445" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[3] Device identity + mTLS</text>
<text x="445" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">OTLP over authenticated channel</text>
<rect x="335" y="110" width="220" height="90" rx="8" fill="#fce7f3" stroke="#db2777" />
<text x="445" y="140" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[4] Collector / gateway</text>
<text x="445" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">schema validation, second-pass</text>
<text x="445" y="176" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">scrubbing, regional routing</text>
<rect x="590" y="40" width="300" height="300" rx="10" fill="#f0fdf4" stroke="#16a34a" stroke-dasharray="6 4" />
<text x="740" y="58" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">Backend trust zone</text>
<rect x="605" y="70" width="270" height="60" rx="8" fill="#dcfce7" stroke="#16a34a" />
<text x="740" y="96" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[5] Hot / warm stores (T0-T1)</text>
<text x="740" y="114" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">tiered TTL, per-tenant keys</text>
<rect x="605" y="150" width="270" height="60" rx="8" fill="#fee2e2" stroke="#dc2626" />
<text x="740" y="176" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[5] Restricted vault (T2-T3)</text>
<text x="740" y="194" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">short TTL, field-level encryption</text>
<rect x="605" y="230" width="270" height="60" rx="8" fill="#fef3c7" stroke="#d97706" />
<text x="740" y="256" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#1f2937">[6] Access layer</text>
<text x="740" y="274" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">RBAC, just-in-time access, audit, DSR</text>
<line x1="155" y1="130" x2="155" y2="148" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="155" y1="210" x2="155" y2="228" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="280" y1="260" x2="333" y2="260" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="445" y1="230" x2="445" y2="202" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="555" y1="140" x2="603" y2="100" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="555" y1="170" x2="603" y2="180" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<line x1="740" y1="210" x2="740" y2="228" stroke="#374151" stroke-width="2" marker-end="url(#arr3)" />
<text x="450" y="362" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">[1] allowlist, minimize, pseudonymize [2] encrypt buffer [3] device identity, mTLS [4] validate, scrub again, route by region</text>
<text x="450" y="380" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#1f2937">[5] classify into tiers, apply TTL and keys [6] least-privilege access, audit trail, data-subject requests</text>
</svg>

**Design principle**: Apply privacy controls as early as possible and again later (defense in depth). The edge gate removes data before it leaves the trust boundary. The collector catches what the edge missed (a new log line that leaks an email, a misconfigured robot).

#### Decision Path for Each New Signal

```mermaid
flowchart TD
    A["Proposed telemetry signal"] --> B{"Clear purpose and named consumer?"}
    B -->|No| X["Do not collect"]
    B -->|Yes| C{"Aggregates or counters sufficient?"}
    C -->|Yes| D["Aggregate at the edge, send only aggregates"]
    C -->|No| E{"Contains personal or sensitive data?"}
    E -->|No| F["Collect with sampling, retention limit, owner"]
    E -->|Yes| G["Classify, document legal basis, assess DPIA need"]
    G --> H{"Camera, audio, biometrics, home layout, health?"}
    H -->|Yes| I["Local-first: opt-in or event-triggered capture, short TTL, restricted vault, just-in-time access"]
    H -->|No| J["Pseudonymize or coarsen, restrict access, standard TTL"]
    D --> K["Add to telemetry catalog and automated checks"]
    F --> K
    I --> K
    J --> K
```

---

### Data Classification for Robot Telemetry

A shared classification lets engineers apply consistent handling rules.

| Tier | Description | Examples | Handling |
| --- | --- | --- | --- |
| **T0** | Non-sensitive operational data | CPU load, temperatures, firmware version, aggregate counters | Broad internal access, standard retention |
| **T1** | Internal operational data | Mission outcomes, map versions, coarse in-facility location cells, error codes | Internal access, defined retention |
| **T2** | Personal or indirectly identifying | Operator or badge IDs, user account IDs, stable device IDs tied to a person or household, precise location tied to a person, IP addresses, Wi-Fi identifiers | Pseudonymize or minimize, restricted access, documented basis, shorter retention |
| **T3** | Sensitive or high risk | Camera frames, audio, voice transcripts, face or body data, home floor plans, health information, crash and memory dumps | Local-first, opt-in or triggered, short TTL, field-level encryption, just-in-time access, audit |
| **T4** | Secrets | Tokens, passwords, private keys, API credentials | **Never** in telemetry. Detect and block |

**Typical telemetry items and recommended treatment**

| Item | Risk | Recommended treatment |
| --- | --- | --- |
| Robot ID | Becomes personal data if linked to an owner or household | Use a keyed pseudonym for analytics. Hold the mapping to the owner separately with restricted access |
| Pose and trajectory | Reveals movement patterns. Research on mobility data shows few spatio-temporal points can uniquely identify many individuals [Inference: results vary by dataset] | Coarse grid cells, time buckets, aggregation, shorter retention |
| Map or floor plan | Reveals layout of homes and workplaces | Treat as T3 for homes. Avoid uploading by default |
| Camera and audio | Captures bystanders and private spaces | Keep on-device. Use triggered capture with consent and narrow scope |
| Wi-Fi scan results (SSIDs, BSSIDs) | Reveals third-party networks and location | Do not collect, or hash and coarsen heavily |
| Free-text logs | Accidental inclusion of names, emails, tokens | Structured logging, allowlist fields, scrubbing |
| Parameter dumps | May contain credentials and endpoints | Filter keys. Deny known secret patterns |
| Operator and teleoperation records | Employee monitoring concerns | Minimize, pseudonymize, restrict. Align with worker notice and local labor rules |
| Crash dumps | Memory may contain anything | Treat as T3, local-first, tiered upload |
| IP addresses | Personal data in many regimes | Truncate (for example drop the last IPv4 octet) |

**Never log** credentials, bearer tokens, URLs containing tokens, private keys, full environment dumps, raw biometric data, or voice transcripts in general-purpose logs.

---

### Regulatory and Standards Landscape

Obligations differ widely. These are common regimes and frameworks that robotics telemetry designers should know about.

| Regime or standard | Relevance to telemetry |
| --- | --- |
| **GDPR** (EU/EEA, similar laws elsewhere) | Principles (lawfulness, purpose limitation, minimization, accuracy, storage limitation, integrity and confidentiality, accountability), data protection by design and by default, security of processing, DPIAs for high-risk processing, records of processing, processor contracts, breach notification, data-subject rights, rules on international transfers |
| **EU Data Act** | Gives users of connected products rights to access data generated by their use, and affects how product data is designed to be accessible |
| **EU Cyber Resilience Act (CRA)** | Cybersecurity requirements for products with digital elements, including vulnerability and incident reporting |
| **US state privacy laws** (for example CCPA/CPRA), **HIPAA** (health), **BIPA** (biometrics) | Consumer rights, health data handling, biometric consent |
| **Workplace and labor rules** | Restrictions and consultation duties for monitoring employees |
| **ISO/IEC 27001 / 27002 / 27701, ISO/IEC 29100, NIST Privacy Framework** | Management systems and control catalogs, privacy framework vocabulary |

#### Two Recent EU Obligations That Shape Telemetry Design

**EU Data Act.** Most Data Act obligations have applied since 12 September 2025, and a user of a connected product in the EU can ask for data the data holder can access, including having it shared with third parties. The "access by design" duty under Article 3(1) applies from 12 September 2026 to connected products and related services placed on the market after that date, and it is not retroactive. For those products, users should be able to access their data easily, securely, free of charge, and in a structured, commonly used, machine-readable format. [The EU Data Act: compliance countdown for connected products +2](https://www.traverssmith.com/knowledge/knowledge-container/the-eu-data-act-compliance-countdown-for-connected-products/)

*Design implication*: Telemetry architecture must be able to **expose user-attributable product data to the user**. That pulls in the opposite direction from minimization, so the practical answer is to collect less and to design the stored data so it can be located, exported, and explained per user or per device. Whether a particular robot and its telemetry fall within scope is a legal question for your product and market.

**EU Cyber Resilience Act reporting.** Since 11 September 2026, manufacturers of products with digital elements sold in the EU must report actively exploited vulnerabilities and severe incidents affecting product security, with a first notification within 24 hours. These reporting duties also cover products placed on the market before that date, while the full set of requirements follows on 11 December 2027. [agence-scroll](https://agence-scroll.com/en/blog/cyber-resilience-act-reporting-obligations-11-september)[safecode](https://safecode.org/?p=4424)

*Design implication*: You need enough **security telemetry** (authentication failures, integrity-check failures, unexpected configuration changes, update status) to detect and scope incidents quickly, while keeping that telemetry minimized and protected. Privacy-minimal does not mean blind.

**Reconciling competing requirements**: Minimization, user access, and security detection all need to be satisfied at once. Document the purpose of each signal, keep security logs in a controlled tier with defined retention, and review the design with privacy, security, and legal stakeholders.

#### Records and Assessments

Common governance artifacts:

- **Record of processing**: what you collect, why, where it goes, who sees it, how long it stays.
- **DPIA** when processing is likely to be high-risk. Robots with cameras or microphones operating where people are present, systematic monitoring, large-scale processing, sensitive categories, and novel technologies are common triggers [assess case by case].
- **Legitimate interest or consent assessment** documenting the basis for each purpose.
- **Data processing agreements** with every processor (cloud, analytics, support tooling) and a list of sub-processors.
- **Transfer mechanism** records for cross-border flows.

---

### Privacy-Preserving Techniques

#### 1. Minimize at the Source

- Prefer **derived features** over raw data: count people in a zone rather than store frames, report "localization error exceeded threshold" rather than the full pose history.
- Perform **on-device inference** and send only results where possible.
- Use **short local retention** for raw data, with deletion unless a triggered capture preserves it.

#### 2. Allowlist Rather Than Denylist

An allowlist states which fields may leave the device. A denylist tries to list what must not leave. Allowlists fail safe, since a new unexpected field is dropped by default. Denylists fail open.

The OpenTelemetry Collector's redaction processor supports an allowlist model: attributes that are not on the allowed list are removed before value checks. Support for signal types differs by version. One vendor guide states it applies to traces only and recommends the attributes or transform processor for metrics and logs, while the OpenTelemetry documentation describes it as deleting span, log, and metric datapoint attributes that are not allowed. Check the Collector version you deploy [version-dependent]. [> ## Documentation Index +2](https://docs.honeycomb.io/send-data/opentelemetry/collector/processors.md)

#### 3. Pseudonymization Done Correctly

A plain hash of a low-entropy identifier (a badge number, a phone number, a short serial) can be reversed by hashing all possible values. Use a **keyed hash** (HMAC) with a secret key held in a secure store:

$$\text{pseudonym} = \operatorname{HMAC}_{K}(\text{identifier} \,\|\, \text{epoch})$$

- Keep the key out of the telemetry pipeline and separate from the data store.
- Including an **epoch** (for example weekly) that rotates the pseudonym limits long-term tracking. Omit it only when stable linkage is required (for example per-device reliability trends on industrial robots not linked to a person), and treat the stable pseudonym as personal data.
- Rotate keys on a schedule and on suspected compromise.
- OpenTelemetry's own guidance includes a warning about the risks and limitations of using hashing for anonymization. Hashing is pseudonymization, not anonymization. [opentelemetry](https://opentelemetry.io/docs/security/handling-sensitive-data/index.md)

#### 4. Generalization and Coarsening

| Data | Coarsening approach |
| --- | --- |
| Location | Grid cell (for example 5 m site grid), geohash with limited precision, zone ID |
| Time | Bucket to minute, hour, or day |
| IP address | Drop the last octet of IPv4 or the last 80 bits of IPv6. |
| Email | Keep only the domain, or drop entirely |
| Numeric values | Round, bin, or clip [opentelemetry](https://opentelemetry.io/docs/security/handling-sensitive-data/) |

#### 5. On-Device De-identification of Sensor Data

Face and license plate blurring, person removal from point clouds, and audio suppression reduce risk before any upload. Treat these as **risk reduction, not guaranteed anonymization**: body shape, gait, clothing, location, and timing may still identify people, and detectors miss some cases. Evaluate detector recall (missed faces are the failure that matters) and keep the originals local unless a justified process requires them.

#### 6. k-Anonymity and Cohort Thresholds

For a released aggregate or dataset, require that every combination of quasi-identifiers $q$ matches at least $k$ records:

$$\left|\{r \in D : \text{QI}(r) = q\}\right| \ge k \quad \text{for every } q$$

For dashboards and customer reports, suppress any cell with fewer than a chosen minimum cohort (for example 10 or 20 units). k-anonymity does not protect against attribute disclosure when all members of a cohort share a sensitive value, and it weakens as more attributes are published. Combine with l-diversity or DP where needed.

#### 7. Differential Privacy

A randomized mechanism $M$ is $\varepsilon$-differentially private if, for any two datasets $D$ and $D'$ differing in one individual's data and any set of outputs $S$:

$$\Pr[M(D) \in S] \le e^{\varepsilon} \, \Pr[M(D') \in S]$$

Smaller $\varepsilon$ means stronger privacy and more noise. **Choosing what counts as "one individual" matters**: a person, a household, or a robot. If one person's data can appear on many robots, protect at the person level.

**Laplace mechanism** for a numeric query $f$ with sensitivity $\Delta f$ (the maximum change one individual can cause):

$$M(D) = f(D) + \text{Lap}\!\left(\frac{\Delta f}{\varepsilon}\right)$$

**Example**: a daily count of robots that lost localization, with $\Delta f = 1$ and $\varepsilon = 0.5$: noise scale $b = 2$, standard deviation $b\sqrt{2} \approx 2.83$. For a true count of 120, the typical error is about 2.4%.

**Composition**: with basic composition, repeated queries consume budget:

$$\varepsilon_{total} = \sum_{i} \varepsilon_i$$

Track a **privacy budget** per dataset and period, since unlimited repeated queries erode the guarantee.

**Local DP (randomized response)**: Each device randomizes its own report before sending, so the server never sees truth. For a yes/no feature, report the true bit with probability

$$p = \frac{e^{\varepsilon}}{e^{\varepsilon} + 1}$$

and the opposite otherwise. If $\lambda$ is the observed fraction of "yes" reports, the unbiased estimate of the true rate is:

$$\hat{\pi} = \frac{\lambda - (1 - p)}{2p - 1}$$

```python
import math
import random

_rng = random.SystemRandom()

def randomized_response(bit: bool, epsilon: float) -> bool:
    """Report `bit` truthfully with probability p = e^eps / (e^eps + 1)."""
    p = math.exp(epsilon) / (math.exp(epsilon) + 1.0)
    return bit if _rng.random() < p else (not bit)

def estimate_rate(reports: list[bool], epsilon: float) -> float:
    """Unbiased estimate of the true fraction of 'True' from randomized reports."""
    p = math.exp(epsilon) / (math.exp(epsilon) + 1.0)
    observed = sum(reports) / len(reports)
    return (observed - (1.0 - p)) / (2.0 * p - 1.0)
```

Local DP needs many reports for useful accuracy because each report is noisy, so it suits large fleets and frequent, simple questions, not per-robot diagnosis.

#### 8. Encryption and Key Management

| Layer | Control |
| --- | --- |
| In transit | Mutual TLS with per-device certificates, short-lived credentials, certificate rotation |
| At rest on the robot | Encrypted storage or per-file encryption for buffers and logs. Protect keys in a TPM or secure element where available |
| At rest in the backend | Encryption at rest, per-tenant keys, field-level encryption for T2 and T3 fields |
| Keys | Central key management service, rotation, separation of duties, audit |

**Crypto-shredding** makes deletion practical when data is replicated or backed up: encrypt each subject's (or tenant's) data under a dedicated key, then destroy the key to make all copies unreadable.

```python
def store_event(subject_id: str, payload: bytes) -> None:
    dek = kms.get_or_create_data_key(subject_id)            # per-subject or per-tenant key
    ciphertext = aead_encrypt(dek, payload, aad=subject_id.encode())
    store.put(pseudonym_for(subject_id), ciphertext)

def erase_subject(subject_id: str) -> None:
    kms.destroy_data_key(subject_id)                         # data becomes unrecoverable
    index.mark_erased(subject_id)                            # record completion for audit
```

Crypto-shredding does not remove already-derived aggregates or copies made in the clear. Pair it with lineage tracking.

#### 9. Access Control and Audit

- **Role- and attribute-based access control** tied to purpose (a debugging engineer does not need customer analytics).
- **Just-in-time, time-boxed access** to T3 data with a stated reason, approval, and automatic expiry.
- **Break-glass** procedures for emergencies, with review afterward.
- **Immutable audit logs** of who accessed which data and why, reviewed periodically and alerting on unusual access.
- **Separation of duties** between those who hold pseudonymization keys and those who analyze data.
- **Non-production data**: do not copy production telemetry into development or test environments without the same protections.

#### 10. Retention and Deletion

**Example retention matrix** (illustrative, set according to your purposes and obligations)

| Tier | Example data | Typical retention | Deletion mechanism |
| --- | --- | --- | --- |
| T0 | Aggregated health metrics | 13 to 25 months (trend analysis) | Time-based TTL, downsample over time |
| T1 | Mission events, coarse location cells | 90 to 400 days | TTL |
| T2 | Pseudonymized operator or user events | 30 to 180 days | TTL, subject deletion |
| T3 | Triggered sensor snapshots, crash dumps | 7 to 30 days after resolution | Short TTL, crypto-shredding, legal hold exceptions |
| Security logs | Authentication, integrity, update events | As required by security and legal needs, documented | TTL with documented justification |

Support **data-subject requests** (access, rectification, erasure, portability, objection) through an identity-verified process. Maintain a **data inventory with lineage**: where each field lands (raw store, derived tables, caches, ML datasets, backups, vendor systems) so deletion can be complete and verifiable. Legal holds and safety investigations may require retaining specific data. Define these exceptions explicitly.

#### 11. Transparency and Consent

- Provide **plain-language notices** explaining what telemetry is collected, why, with whom it is shared, and how long it is kept.
- Make the **telemetry level** visible and changeable where the user has a choice. Put opt-in controls for sensitive collection in the product, not buried in terms.
- Use **physical or UI indicators** when cameras or microphones are active, and consider signage for bystanders in public or shared spaces.
- In business deployments, agree on data roles and limits **by contract** and inform affected workers according to local rules.
- Record consent and preference state in an auditable service, since a local parameter on the robot is not by itself a consent record.

#### 12. Third Parties and Embedded SDKs

Libraries, drivers, and cloud SDKs can send their own telemetry. Inventory outbound network connections, review defaults, disable unnecessary reporting, and restrict egress by firewall policy so only approved endpoints are reachable.

---

### Implementation Patterns

#### Edge Sanitizer (Allowlist, Pseudonymization, Coarsening)

```python
import hashlib
import hmac
import ipaddress
import math
import re
import time
from typing import Any, Callable, Mapping

EMAIL_RE = re.compile(r"\b[\w.+-]+@[\w-]+\.[\w.-]+\b")
PHONE_RE = re.compile(r"\b\+?\d[\d\s().-]{7,}\d\b")
SECRET_RE = re.compile(r"(?i)\b(bearer|token|apikey|api_key|password|secret)\b\s*[:=]?\s*\S+")


class Sanitizer:
    """Applies an allowlist and per-field transforms before data leaves the device."""

    def __init__(self, hmac_key: bytes, rotate_days: int = 7):
        self._key = hmac_key
        self._epoch_s = rotate_days * 86400
        self._transforms: dict[str, Callable[[Any], Any]] = {
            "event_id": lambda v: v,
            "site_id": lambda v: v,
            "mission_type": lambda v: v,
            "outcome": lambda v: v,
            "duration_s": lambda v: round(float(v), 1),
            "sw_version": lambda v: v,
            "robot_id": self.pseudonymize,
            "operator_id": self.pseudonymize,
            "client_ip": self.truncate_ip,
            "pose_xy": self.coarsen_xy,
            "message": self.scrub_text,
            "ts": self.bucket_time,
        }

    # --- transforms -------------------------------------------------------
    def pseudonymize(self, value: str, rotate: bool = True) -> str:
        epoch = int(time.time() // self._epoch_s) if rotate else 0
        msg = f"{epoch}|{value}".encode()
        return hmac.new(self._key, msg, hashlib.sha256).hexdigest()[:24]

    @staticmethod
    def coarsen_xy(xy, cell_m: float = 5.0):
        x, y = xy
        return f"{math.floor(x / cell_m)}:{math.floor(y / cell_m)}"

    @staticmethod
    def truncate_ip(ip: str) -> str:
        prefix = 24 if ipaddress.ip_address(ip).version == 4 else 48
        return str(ipaddress.ip_network(f"{ip}/{prefix}", strict=False).network_address)

    @staticmethod
    def scrub_text(text: str, max_len: int = 256) -> str:
        text = EMAIL_RE.sub("[EMAIL]", text)
        text = PHONE_RE.sub("[PHONE]", text)
        text = SECRET_RE.sub("[SECRET]", text)
        return text[:max_len]

    @staticmethod
    def bucket_time(ts: float, bucket_s: int = 60) -> int:
        return int(ts // bucket_s * bucket_s)

    # --- main entry point -------------------------------------------------
    def sanitize(self, event: Mapping[str, Any]) -> dict[str, Any]:
        out: dict[str, Any] = {}
        for key, value in event.items():
            transform = self._transforms.get(key)
            if transform is None:
                continue                      # allowlist: unknown fields are dropped
            out[key] = transform(value)
        return out
```

**Example**

```python
s = Sanitizer(hmac_key=load_key_from_secure_store())
raw = {
    "event_id": "9f0c...", "robot_id": "AMR-0042", "operator_id": "badge-77123",
    "client_ip": "203.0.113.57", "pose_xy": (31.7, 12.2),
    "message": "Call alice@example.com, token=abc123", "wifi_ssid": "HomeNet",
    "outcome": "failed", "ts": 1760000012.7,
}
print(s.sanitize(raw))
```

**Output** (illustrative):



```
{'event_id': '9f0c...', 'robot_id': '3e1f9a...', 'operator_id': 'a7c20d...',
 'client_ip': '203.0.113.0', 'pose_xy': '6:2',
 'message': 'Call [EMAIL], [SECRET]', 'outcome': 'failed', 'ts': 1760000010}
```

`wifi_ssid` was never in the allowlist, so it is dropped. Regex scrubbing is a safety net, not a primary control. Structured events with allowlisted fields are the primary control.

#### A ROS 2 Telemetry Gate Node

This node aggregates a high-rate topic into small windowed summaries and honors a telemetry level parameter. Raw samples never leave the node.

```python
import json
import math
import time

import rclpy
from rcl_interfaces.msg import SetParametersResult
from rclpy.node import Node
from sensor_msgs.msg import BatteryState
from std_msgs.msg import String

LEVELS = {"off": 0, "basic": 1, "diagnostic": 2}


class TelemetryGate(Node):
    def __init__(self):
        super().__init__("telemetry_gate")
        self.declare_parameter("telemetry.level", "basic")
        self.declare_parameter("telemetry.window_s", 60.0)
        self.level = LEVELS[self.get_parameter("telemetry.level").value]
        self.add_on_set_parameters_callback(self._on_params)

        self.samples: list[float] = []
        self.create_subscription(BatteryState, "/battery_state", self._on_battery, 10)
        self.pub = self.create_publisher(String, "/telemetry/events", 10)  # consumed by the agent
        self.create_timer(float(self.get_parameter("telemetry.window_s").value), self._flush)

    def _on_params(self, params):
        for p in params:
            if p.name == "telemetry.level":
                if p.value not in LEVELS:
                    return SetParametersResult(successful=False, reason="invalid telemetry level")
                self.level = LEVELS[p.value]
                if self.level == 0:
                    self.samples.clear()          # honor opt-out immediately
        return SetParametersResult(successful=True)

    def _on_battery(self, msg: BatteryState):
        if self.level >= 1 and not math.isnan(msg.percentage):
            self.samples.append(msg.percentage)

    def _flush(self):
        if self.level < 1 or not self.samples:
            self.samples.clear()
            return
        event = {
            "name": "robot.battery.window",
            "ts": int(time.time() // 60 * 60),     # minute bucket
            "n": len(self.samples),
            "min": round(min(self.samples), 3),
            "mean": round(sum(self.samples) / len(self.samples), 3),
            "max": round(max(self.samples), 3),
        }
        self.samples.clear()
        self.pub.publish(String(data=json.dumps(event)))


def main():
    rclpy.init()
    rclpy.spin(TelemetryGate())


if __name__ == "__main__":
    main()
```

**Note**: A ROS parameter is a convenient local switch. It is not a consent record. Drive it from an authenticated configuration channel that logs who changed the setting and why.

#### OpenTelemetry Collector Privacy Pipeline

```yaml
receivers:
  otlp:
    protocols:
      grpc:
        endpoint: 0.0.0.0:4317
        tls:
          cert_file: /etc/otel/tls/server.crt
          key_file: /etc/otel/tls/server.key
          client_ca_file: /etc/otel/tls/device-ca.crt   # require client certificates (mTLS)

processors:
  memory_limiter:
    check_interval: 1s
    limit_mib: 512

  # Drop verbose logs from devices at the minimal level
  filter/drop_debug:
    error_mode: ignore
    logs:
      log_record:
        - severity_number < SEVERITY_NUMBER_INFO

  # Remove or pseudonymize known-sensitive attributes
  attributes/privacy:
    actions:
      - key: operator.name
        action: delete
      - key: wifi.ssid
        action: delete
      - key: user.email
        action: delete

  # OTTL scrubbing: truncate IPs, mask emails and secrets in log bodies
  transform/scrub:
    error_mode: ignore
    log_statements:
      - context: log
        statements:
          - replace_pattern(attributes["client.address"], "\\.\\d+$", ".0")
          - replace_pattern(body, "\\b[\\w.+-]+@[\\w-]+\\.[\\w.-]+\\b", "[EMAIL]")
          - replace_pattern(body, "(?i)(token|password|secret)\\s*[:=]\\s*\\S+", "$1=[SECRET]")

  # Allowlist-based redaction (signal support is version-dependent)
  redaction:
    allow_all_keys: false
    allowed_keys:
      - robot.pseudonym
      - site.id
      - software.version
      - mission.type
      - mission.outcome
      - service.name
    blocked_key_patterns: [".*token.*", ".*password.*", ".*secret.*"]
    summary: info

  batch: {}

exporters:
  otlp/backend:
    endpoint: telemetry-backend.internal:4317
    tls:
      ca_file: /etc/otel/tls/backend-ca.crt

service:
  pipelines:
    logs:
      receivers: [otlp]
      processors: [memory_limiter, filter/drop_debug, attributes/privacy, transform/scrub, redaction, batch]
      exporters: [otlp/backend]
    traces:
      receivers: [otlp]
      processors: [memory_limiter, attributes/privacy, redaction, batch]
      exporters: [otlp/backend]
    metrics:
      receivers: [otlp]
      processors: [memory_limiter, attributes/privacy, batch]
      exporters: [otlp/backend]
```

**Notes**

- The OpenTelemetry documentation shows the `attributes` processor with `hash` and `delete` actions for user data, and the `transform` processor with OTTL statements for replacing an identifier with a hash or truncating an IP address. Available OTTL functions, context names, and processor features depend on the Collector version [version-dependent], so validate the configuration against your build. [opentelemetry](https://opentelemetry.io/docs/security/handling-sensitive-data/)
- OpenTelemetry's guidance stresses that the implementer is responsible for compliance with applicable privacy laws, since the project cannot determine what is sensitive in your context. [opentelemetry](https://opentelemetry.io/pt/docs/security/handling-sensitive-data/index.md)
- Processor order matters: filter early to reduce work, transform before redaction, and batch last.
- A collector is a second line of defense. It cannot recover from data that should never have been sent.

#### Securing ROS 2 Traffic Inside the Robot and Site

Telemetry often passes through ROS 2 topics before reaching the agent. Unauthenticated DDS on a shared network lets any participant subscribe.

```bash
ros2 security create_keystore ~/sros2_keystore
ros2 security create_enclave ~/sros2_keystore /telemetry/telemetry_gate

export ROS_SECURITY_KEYSTORE=~/sros2_keystore
export ROS_SECURITY_ENABLE=true
export ROS_SECURITY_STRATEGY=Enforce

ros2 run telemetry_pkg telemetry_gate --ros-args --enclave /telemetry/telemetry_gate
```

Define **permissions** that let the gate subscribe only to the topics it needs and publish only its output topic. Other measures: bind metrics and diagnostics endpoints to localhost or authenticated interfaces, segment robot and corporate networks, and restrict egress to approved telemetry endpoints. SROS2 command details and policy tooling vary by ROS 2 distribution.

#### Device Identity and Anti-Spoofing

- Provision each robot with a unique **device certificate** stored in a TPM or secure element when available.
- Use short-lived credentials and automated rotation.
- Validate schemas and rate-limit per device at ingestion. A compromised or spoofed device can **poison data** (false health, inflated counts) or flood the pipeline.
- Prefer authenticated, signed configuration updates.
- Wipe buffers, logs, and credentials on factory reset, return, or disposal. Devices may leave your control with data still on them.

---

### Utility Versus Privacy: Common Use Cases

| Use case | Privacy-conscious approach |
| --- | --- |
| **Fleet health monitoring** | Edge-aggregated metrics, pseudonymous device IDs, coarse location cells |
| **Debugging a field failure** | Local ring buffer with event-triggered capture. Upload on user or operator approval or from a support session with time-limited access. Short TTL |
| **Crash analysis** | Upload signature and backtrace first. Request the full dump only when needed, treat it as T3, redact or restrict access |
| **Product analytics** | Aggregates with minimum cohort sizes, DP for published statistics, opt-in for detailed behavioral data |
| **Model training data** | Explicit governance: consent or another documented basis, de-identification, dataset cards, access controls, retention limits, ability to remove contributors |
| **Customer-facing reporting** | Only that customer's data, aggregated appropriately, with export in a machine-readable form |
| **Remote assistance or teleoperation** | Visible indicator, user or site approval, minimal video resolution, no recording by default, audit trail |
| **Safety or incident investigation** | Preserve relevant data under a documented hold. Restrict access to the investigation team |
| **Security monitoring** | Dedicated security tier with documented retention, minimal personal data, protected access |

---

### Governance and Operations

#### Telemetry Change Review

Treat telemetry changes like API changes. A pull request that adds or modifies a signal should include:

- [ ] Purpose, consumer, and owner stated
- [ ] Catalog entry added or updated with classification, retention, and sampling
- [ ] Alternatives considered (aggregate, coarsen, sample, drop)
- [ ] Sanitizer and collector rules updated, with tests
- [ ] No forbidden fields (T4 secrets, raw sensor data) in payloads or logs
- [ ] Privacy review requested if T2 or T3 data is involved or purposes change
- [ ] Documentation or notice updated if users are affected

#### Testing for Leakage

| Test | Description |
| --- | --- |
| **Unit tests** | Verify each transform (pseudonymization is deterministic within an epoch, IP truncation, coordinate coarsening, scrubbing) |
| **Allowlist tests** | Assert that unknown fields never pass the gate |
| **Golden-file tests** | Compare sanitized output against approved samples |
| **PII scanning in CI** | Run detectors over sample logs and events for emails, phone numbers, tokens, and coordinates at excessive precision |
| **Canary values** | Plant fake sensitive strings in a test robot and confirm they never appear in backend storage |
| **Fuzzing free text** | Feed adversarial strings through log paths and scrubbers |
| **Egress tests** | Confirm that only approved endpoints receive traffic from the robot |
| **Re-identification review** | Attempt to link released aggregates and pseudonymous records using auxiliary data |
| **Deletion tests** | Verify a data-subject erasure removes data from primary stores, derived tables, caches, and backups per policy |

#### Incident Handling for Telemetry Data

A leak of telemetry (misconfigured bucket, over-broad access, compromised key) is a security and privacy incident. Prepare:

- Detection: access anomalies, public-exposure scanners, alerting on unusual export volumes.
- Triage: what data, whose data, how many people, how long exposed.
- Notification: data protection laws often require notifying regulators and sometimes individuals within strict deadlines (for example 72 hours to a supervisory authority under GDPR when the conditions are met). Product-security regimes such as the CRA add reporting duties for actively exploited vulnerabilities and severe incidents.
- Remediation: revoke credentials, rotate keys, delete or crypto-shred exposed data, fix the root cause, and update the catalog and tests.

#### Metrics for the Privacy Program

Track the **fraction of signals with catalog entries**, **fraction with defined retention enforced by automation**, **PII-scanner findings per release**, **time to fulfil data-subject requests**, **number of T3 access grants and their durations**, and **unused telemetry fields** (collected but never queried), which are candidates for removal.

---

### Common Pitfalls and Anti-Patterns

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Collecting "everything, just in case" | Cost, exposure, legal risk | Purpose-driven catalog, delete unused signals |
| Free-text logs as the main telemetry | Leaks identifiers and secrets | Structured events, allowlisted fields |
| Plain hashing of identifiers called "anonymous" | Easily reversed, regulatory exposure | Keyed pseudonymization, treat as personal data |
| Denylist-only redaction | New leaks pass through | Allowlist, plus detection as backup |
| Uploading raw camera or audio by default | Bystander privacy harm, large data | Local-first, triggered capture, consent |
| Precise location with long retention | Movement profiling | Coarsen, bucket, shorten retention |
| No retention enforcement | Data accumulates indefinitely | TTL automation, lifecycle policies, audits |
| One shared service account for all access | No accountability | Per-user identity, just-in-time access, audit |
| Production data copied to test systems | Weakest-environment breach | Synthetic or sanitized test data |
| Unencrypted buffers on robots | Data theft from lost or returned devices | Encrypted storage, secure wipe |
| Third-party SDK telemetry unnoticed | Undisclosed data sharing | Egress allowlists, SDK inventory |
| Opt-out implemented only in the UI | Data still collected | Enforce at the gate and the collector, test it |
| Treating DP parameters as magic | False assurance | Define the privacy unit, track budget, document $\varepsilon$ |
| Ignoring user access obligations in design | Hard retrofit | Make per-user and per-device data discoverable and exportable |
| Disabling security logs for privacy | Cannot detect or report incidents | Minimal, protected security tier with justified retention |
| Telemetry that cannot be turned down remotely | Over-collection persists | Signed remote level control with expiry |

---

### Best Practices Checklist

- Define purpose, owner, classification, and retention for every signal in a versioned catalog.
- Make the most protective telemetry level the default, and require explicit approval for sensitive collection.
- Aggregate and derive features at the edge. Keep raw sensor data local unless justified.
- Use allowlists at the device and again in the collector.
- Use keyed pseudonyms with rotation. Keep keys and mappings separate from analytical data.
- Coarsen location and time, truncate IP addresses, and enforce minimum cohort sizes.
- Apply differential privacy for published statistics when stronger guarantees are needed, and track the budget.
- Encrypt in transit (mutual TLS), on the robot, and in the backend. Use crypto-shredding for efficient erasure.
- Enforce least-privilege, time-boxed, audited access to sensitive tiers.
- Automate retention and deletion, and maintain lineage for data-subject requests.
- Secure ROS 2 communications and restrict outbound connections from robots.
- Keep a minimized, protected security-telemetry tier so incidents can be detected and reported.
- Design product data so users can access and export their own data where regulation requires it.
- Test for leakage continuously (unit tests, PII scanners, canaries, egress checks).
- Review telemetry changes like API changes, and involve privacy, security, and legal stakeholders for high-risk processing.

**Key Points**

- Collect telemetry to support decisions, not by default. Each signal needs a purpose, an owner, a classification, and a retention period.
- Robots perceive people and places, so sensor data and location are the highest-risk telemetry, and local-first processing is the strongest control.
- Allowlists, structured events, and edge aggregation prevent leaks that regex scrubbing can only partly catch.
- Hashing is not anonymization. Use keyed pseudonymization and treat the result as personal data.
- Differential privacy and k-anonymity protect released aggregates, and each has limits that must be understood.
- Product-security reporting under the EU Cyber Resilience Act has applied since 11 September 2026, and the Data Act's access-by-design duty applies to new connected products placed on the EU market from 12 September 2026, so telemetry design must satisfy security detection, user access, and minimization together. [agence-scroll](https://agence-scroll.com/en/blog/cyber-resilience-act-reporting-obligations-11-september)[mccannfitzgerald](https://www.mccannfitzgerald.com/knowledge/data-privacy-and-cyber-risk/data-act-developments-2026-and-beyond)
- Privacy is a lifecycle property: classification, collection, transport, storage, access, retention, deletion, and audit all need controls.

**Conclusion**

Good telemetry design treats privacy as an engineering requirement alongside reliability and cost. By starting from purposes, classifying data, minimizing and transforming it at the edge, protecting it in transit and at rest, limiting who can see it and for how long, and testing the controls continuously, teams can keep the observability they need to run robot fleets safely while respecting the people those robots work around.

**Related Topics**

- OpenTelemetry Collector architecture, OTTL, and processors for data governance
- OTLP, Protobuf schema evolution, and schema registries
- Edge computing patterns for on-device analytics and inference
- Differential privacy libraries, privacy budgets, and secure aggregation
- Face and plate anonymization and evaluation of detector recall
- Data lineage, data catalogs, and automated retention enforcement
- SROS2, DDS-Security, and robot network segmentation
- Device identity, TPM and secure-element key storage, and certificate rotation
- DPIA methodology and records of processing for robotics products
- EU Data Act, Cyber Resilience Act, GDPR, and sector-specific compliance for connected robots
- Consent management and user-facing data dashboards
- Secure remote assistance and teleoperation audit trails
- Telemetry cost optimization and tail-based sampling