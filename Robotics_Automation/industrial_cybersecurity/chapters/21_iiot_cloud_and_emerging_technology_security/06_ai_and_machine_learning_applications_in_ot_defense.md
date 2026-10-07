## AI and Machine Learning Applications in OT Defense


### Overview

**Operational technology (OT)** is the hardware and software that monitors and controls physical processes: PLCs, RTUs, DCS controllers, SCADA servers, HMIs, historians, and the industrial networks connecting them. **OT defense** is the set of practices, tools, and organizational functions that protect those systems and the physical processes they control. **Machine learning (ML)** is a family of methods that learn statistical patterns from data instead of following hand-written rules; **AI** in this context also covers large language models (LLMs) and agentic systems built on top of ML.

ML is attractive in OT for structural reasons:

- **OT is repetitive and constrained.** A pump station, boiler, or conveyor line behaves according to physical laws and fixed control logic, so normal behavior is far more predictable than in enterprise IT. This makes *baseline-and-deviation* approaches practical.
- **Signature coverage is thin.** Most OT-specific attacks are rare, bespoke, or use legitimate protocol functions (a valid write command carrying a malicious value), so signature-only detection misses them.
- **Data volume is high and analyst capacity is low.** Passive network monitoring, historian tags, and host logs generate more data than small OT security teams can review.
- **Asset visibility is poor.** Many sites lack accurate inventories; ML-assisted fingerprinting and classification help build one without active scanning that could disrupt fragile devices.

ML in OT also has constraints that differ sharply from IT:

- **Safety and availability outrank detection.** A false positive that triggers an automated response can cause the outage the defender is trying to prevent, so most deployments are *detect-and-advise*, not *detect-and-block*.
- **Labeled attack data is nearly nonexistent.** Real incidents are rare and sensitive; supervised learning is usually infeasible without simulation or public research datasets.
- **Concept drift is normal.** Legitimate operating-mode changes, seasonal loads, maintenance, and recipe changes alter the data distribution continuously.
- **Explainability matters.** Operators and engineers must decide quickly whether an alert reflects a process upset, a sensor fault, or an attack.
- **Lifecycles are long and change control is strict.** Models deployed into OT need versioning, testing, and rollback discipline comparable to control logic changes.

**Key Points**

- The most reliable OT ML deployments combine **domain knowledge** (physics, protocol state machines, operating modes) with **statistical learning**, rather than applying generic IT anomaly detectors unchanged.
- ML is a **detection and prioritization layer**, not a replacement for segmentation, patching, access control, or safety systems.
- ML models are themselves attack targets and must be secured (data integrity, model integrity, adversarial robustness).
- Evaluation must be measured in operational terms: false alarms per day, detection latency, and analyst effort, not only accuracy.

### Application Taxonomy

| Application area | Typical inputs | Common techniques | Primary value |
| --- | --- | --- | --- |
| Network anomaly detection | Passive capture (SPAN/TAP), Zeek/flow logs, protocol fields | Baselines of communication graph, protocol state machines, isolation-based and autoencoder models | Detect new talkers, unusual function codes, unauthorized writes |
| Process-aware anomaly detection | Historian tags, sensor/actuator values | Statistical residuals, invariant mining, PCA, LSTM/sequence models, digital twin residuals | Detect physically inconsistent or manipulated values |
| Host and endpoint behavior | Engineering workstation logs, EDR, application allow-list events | Sequence and frequency baselines, UEBA | Detect misuse of engineering tools, lateral movement |
| Asset discovery and fingerprinting | Passive traffic, banners, protocol metadata | Supervised classification, clustering, embeddings | Build and maintain inventory without active scanning |
| Communication policy learning | Observed flows | Graph learning, rule mining | Generate candidate allow-lists for firewalls and segmentation |
| Vulnerability and risk prioritization | Asset inventory, CVE data, exposure, process criticality | Scoring models, gradient boosting, Bayesian networks | Rank remediation given constrained patch windows |
| Threat detection and classification | Alerts, IOC, telemetry | Supervised classifiers, correlation, graph analytics | Reduce alert volume, group related events |
| Malware and firmware analysis | Binaries, PLC projects, firmware images | Static/dynamic features, similarity hashing, ML classifiers | Triage suspicious files, detect logic changes |
| PLC logic and configuration integrity | Control programs, configuration snapshots | Diffing plus anomaly scoring of logic changes | Detect unauthorized logic modification |
| Physical-layer and device fingerprinting | RF, timing, and electrical characteristics | Signal classification (research-stage in many settings) | Identify rogue or cloned devices |
| SOC assistance with LLMs | Alerts, logs, playbooks, documentation | Retrieval-augmented generation, summarization | Faster triage, report drafting, knowledge lookup |
| Simulation and red-team support | Digital twin, historical data | Generative/RL-based scenario creation, synthetic data | Test detectors safely, train analysts |

### Reference Architecture

```mermaid
flowchart LR
    subgraph OTZ["OT Zones - Levels 0 to 3"]
        FIELD[Field Devices and PLCs]
        NET[Control Network]
        HIST[Historian]
    end
    subgraph SENS["Monitoring Layer"]
        TAP[Passive TAP / SPAN]
        PARSE[Protocol Parsers - Zeek, DPI]
        FEAT[Feature Extraction and Windowing]
    end
    subgraph INF["Inference - On-Prem or Edge"]
        STAT[Rules and Statistical Detectors]
        MLD[ML Detectors - Baseline per Operating Mode]
        PHYS[Physics or Twin Residual Checks]
        FUSE[Score Fusion and Context Enrichment]
    end
    subgraph OPS["Security Operations"]
        TRIAGE[Alert Triage and Case Management]
        SIEM[OT-Aware SIEM]
        HUMAN[OT Engineer and Analyst]
    end
    subgraph TRAIN["Model Lifecycle - Isolated Environment"]
        DATA[Curated Training Data - Signed and Versioned]
        TRN[Training and Validation]
        REG[Signed Model Registry]
    end
    FIELD --> NET --> TAP --> PARSE --> FEAT
    HIST --> FEAT
    FEAT --> STAT
    FEAT --> MLD
    FEAT --> PHYS
    STAT --> FUSE
    MLD --> FUSE
    PHYS --> FUSE
    FUSE --> SIEM --> TRIAGE --> HUMAN
    HUMAN -. feedback labels .-> DATA
    DATA --> TRN --> REG
    REG -. verified deploy after change approval .-> MLD
```

Design intent: sensors are **passive**, inference runs inside or adjacent to the OT zone (so sensitive process data does not need to leave the site), detections are **advisory** to humans, and model updates flow through change control from a separate, isolated training environment.

### Data Sources and Feature Engineering

#### Network Data

- **Flow-level features:** source/destination pairs, ports, bytes, packets, duration, direction, inter-arrival timing.
- **Protocol-aware features:** Modbus/TCP function codes and register ranges, EtherNet/IP and CIP service codes, S7comm functions, DNP3 function codes and object groups, OPC UA service calls and node IDs, IEC 61850 GOOSE/MMS message patterns.
- **Behavioral features:** who writes to which controller, at what times, with what frequency; polling periodicity (OT traffic is often strongly periodic, so timing deviations are informative).
- **Graph features:** node degree, new edges, community structure of the communication graph, changes in communication roles (a workstation that starts acting as a scanner).

#### Process Data

- **Raw tag values** (pressure, flow, temperature, level, valve positions, motor current) sampled at fixed intervals.
- **Derived features:** rates of change, moving statistics, cross-tag differences, mass or energy balance residuals, setpoint-versus-measurement error, controller output saturation.
- **Operating-mode context:** startup, steady state, shutdown, batch phase, product recipe. Mode is often the single most important feature for reducing false positives.

#### Host and Configuration Data

- Engineering workstation process launches, project file opens/downloads, USB events, remote-session logs.
- PLC program hashes, controller mode changes (RUN/PROGRAM), firmware versions, configuration snapshots.

#### Feature Practices

- **Window at the process time scale.** Fast electrical processes may need millisecond windows; thermal processes may need minutes.
- **Normalize per asset and per mode**, not globally.
- **Preserve time order** in train/validation splits to avoid leakage.
- **Record data provenance** for every training set (source, time range, who approved it as "normal").

### Modeling Approaches

#### Statistical and Sequential Detectors

**EWMA** (exponentially weighted moving average) and **CUSUM** (cumulative sum control chart) are classical change-detection methods that accumulate small deviations over time. A two-sided CUSUM on a normalized residual $r_t$ is:

$$S_t^{+} = \max(0,\; S_{t-1}^{+} + r_t - k), \qquad S_t^{-} = \max(0,\; S_{t-1}^{-} - r_t - k)$$

An alarm is raised when $S_t^{+}$ or $S_t^{-}$ exceeds a threshold $h$. The reference value $k$ sets how small a shift is tolerated. CUSUM is well suited to **slow, stealthy manipulation** that per-sample detectors miss, provided the residual is approximately uncorrelated.

#### Unsupervised Anomaly Detection

| Method | Idea | Strengths | Weaknesses in OT |
| --- | --- | --- | --- |
| Isolation Forest | Anomalies are isolated by fewer random splits | Fast, few assumptions | Weak on single-feature deviations outside the training range; ignores time |
| One-class SVM | Boundary around normal data | Compact model | Sensitive to scaling and kernel choice; poor scaling to large data |
| PCA / subspace residual | Normal data lies near a low-dimensional subspace; large reconstruction error flags inconsistency | Captures multivariate relationships and physical coupling | Linear only; sensitive to component count and drift |
| Autoencoder | Neural reconstruction error | Nonlinear relationships | Can reconstruct anomalies too well; needs careful thresholding |
| Density estimators / GMM | Low-likelihood regions | Probabilistic scores | Curse of dimensionality |
| Sequence models (LSTM, temporal convolutional networks, transformers) | Predict next values or reconstruct windows | Capture temporal dynamics | Data-hungry; harder to explain; drift-sensitive |
| Graph-based models | Learn normal communication structure | Detect new relationships and role changes | Need stable topology, frequent baseline updates |

#### Invariant and Physics-Based Models

**Invariants** are relationships that always hold in normal operation, such as "tank level change equals inflow minus outflow" or "pump on implies flow above a minimum." They may be derived from design documents or **mined** from data. A violation is highly explainable to engineers, which is a major operational advantage. **Digital twin** approaches run a process model in parallel with the plant and monitor the difference between predicted and measured values.

#### Supervised and Semi-Supervised Learning

Supervised classification is practical for **well-labeled problems**: device-type classification, protocol identification, malware family triage, alert priority ranking from analyst feedback. It is rarely feasible for *attack detection on the process* because labeled attacks are scarce. Semi-supervised methods (train on normal, tune with a handful of labeled anomalies) and simulated attack injection are common compromises.

#### Protocol State Machine Learning

For deterministic protocols and control sequences, learning a finite-state automaton of normal message sequences (request/response ordering, allowed transitions) gives low false positives and clear explanations: "a *write multiple registers* request occurred without the usual preceding read sequence from an authorized master."

#### Large Language Models

LLMs are useful around the detection pipeline rather than inside its real-time decision loop:

- Summarizing alert clusters and drafting incident notes.
- Mapping observed behavior to MITRE ATT&CK for ICS techniques.
- Answering questions over playbooks, vendor manuals, and asset documentation (retrieval-augmented generation).
- Explaining PLC code changes in plain language for reviewers.

They introduce their own risks (see the security section below) and should not hold write access to control systems.

### Base-Rate Reality Check

Attacks are rare relative to normal operation, so even a low false-positive rate can overwhelm analysts. If the fraction of malicious windows is $p$, the detector's true-positive rate is $\mathrm{TPR}$, and false-positive rate is $\mathrm{FPR}$, the probability that an alert is a real attack (precision) is:

$$P(\text{attack}\mid\text{alert}) = \frac{\mathrm{TPR}\cdot p}{\mathrm{TPR}\cdot p + \mathrm{FPR}\cdot(1-p)}$$

**Worked example:** with $p=10^{-4}$, $\mathrm{TPR}=0.95$, and $\mathrm{FPR}=0.005$:

$$P \approx \frac{0.95\times 10^{-4}}{0.95\times 10^{-4} + 0.005\times 0.9999} \approx 0.019$$

Only about 1.9% of alerts would be real. If the detector scores one window per second, an FPR of $0.005$ yields roughly $86{,}400 \times 0.005 = 432$ false alerts per day. This is why OT deployments emphasize **alert correlation, mode-aware baselines, suppression of known maintenance windows, and detectors with very low FPR**, even at the cost of lower TPR per individual detector.

### Worked Example: Drift, Modes, and Stealthy Attacks

The following experiment uses synthetic tank-process data with five features (inflow, outflow, level, valve position, pressure) and two legitimate operating modes. It compares two unsupervised detectors and demonstrates three phenomena: concept drift on a legitimate mode change, the benefit of mode-conditioned models, and how detection depends on the attack type.

```python
#!/usr/bin/env python3
"""Anomaly detection on synthetic process data: drift, modes, and stealthy attacks."""
import numpy as np
from sklearn.ensemble import IsolationForest
from sklearn.decomposition import PCA
from sklearn.preprocessing import StandardScaler

rng = np.random.default_rng(42)

def gen(n, mode, attack=None):
    """Features: [flow_in, flow_out, level, valve_pos, pressure]. Level tracks integral of (in-out)."""
    sp_flow = {"A": 10.0, "B": 16.0}[mode]
    flow_in = sp_flow + rng.normal(0, 0.3, n)
    valve = 40 + 3.0 * (sp_flow - 10) + rng.normal(0, 0.8, n)
    flow_out = 0.97 * flow_in + rng.normal(0, 0.2, n)
    level = 50 + 6.0 * (flow_in - flow_out - 0.3) + rng.normal(0, 0.5, n)
    pressure = 2.0 + 0.08 * flow_in + rng.normal(0, 0.03, n)
    X = np.column_stack([flow_in, flow_out, level, valve, pressure])
    y = np.zeros(n, dtype=int)
    if attack == "spike":            # gross value injection
        idx = rng.choice(n, n // 10, replace=False)
        X[idx, 2] += 25; y[idx] = 1
    elif attack == "stealth_bias":   # small level bias, within plausible range
        idx = rng.choice(n, n // 10, replace=False)
        X[idx, 2] += 2.5; y[idx] = 1
    elif attack == "decoupled":      # level frozen at a plausible value while flows change
        idx = rng.choice(n, n // 10, replace=False)
        X[idx, 2] = 50.0 + rng.normal(0, 0.5, len(idx)); X[idx, 0] += 2.0
        y[idx] = 1
    return X, y

def rates(pred, y):
    tp = int(((pred == 1) & (y == 1)).sum()); fn = int(((pred == 0) & (y == 1)).sum())
    fp = int(((pred == 1) & (y == 0)).sum()); tn = int(((pred == 0) & (y == 0)).sum())
    tpr = tp / max(tp + fn, 1); fpr = fp / max(fp + tn, 1)
    return tpr, fpr

class PCAResidual:
    def __init__(self, k=3): self.k = k
    def fit(self, X):
        self.sc = StandardScaler().fit(X); Z = self.sc.transform(X)
        self.p = PCA(self.k).fit(Z)
        r = self._res(Z); self.thr = np.quantile(r, 0.995); return self
    def _res(self, Z):
        return ((Z - self.p.inverse_transform(self.p.transform(Z))) ** 2).sum(axis=1)
    def predict(self, X):
        return (self._res(self.sc.transform(X)) > self.thr).astype(int)

def fit_models(Xtr):
    iso = IsolationForest(n_estimators=200, contamination=0.005, random_state=1).fit(Xtr)
    pca = PCAResidual().fit(Xtr)
    return (lambda X: (iso.predict(X) == -1).astype(int)), pca.predict

Xa, _ = gen(6000, "A")
iso_a, pca_a = fit_models(Xa)

print("=== 1. Concept drift: model trained only on mode A, tested on NORMAL mode B ===")
Xb, yb = gen(3000, "B")
for name, f in (("IsolationForest", iso_a), ("PCA-residual", pca_a)):
    print(f"{name:<16} false-positive rate on legitimate mode change: {rates(f(Xb), yb)[1]:.3f}")

print("\n=== 2. Mode-conditioned models (train A and B separately), normal data ===")
Xb_tr, _ = gen(6000, "B")
iso_b, pca_b = fit_models(Xb_tr)
Xa_t, ya_t = gen(3000, "A"); Xb_t, yb_t = gen(3000, "B")
for name, fa, fb in (("IsolationForest", iso_a, iso_b), ("PCA-residual", pca_a, pca_b)):
    fpr = (rates(fa(Xa_t), ya_t)[1] + rates(fb(Xb_t), yb_t)[1]) / 2
    print(f"{name:<16} FPR with correct mode selected: {fpr:.3f}")

print("\n=== 3. Attack detection (mode A, mode-conditioned model) ===")
print(f"{'attack':<14}{'IF TPR':>8}{'IF FPR':>8}{'PCA TPR':>9}{'PCA FPR':>9}")
for atk in ("spike", "stealth_bias", "decoupled"):
    X, y = gen(3000, "A", atk)
    ti, fi = rates(iso_a(X), y); tp, fp = rates(pca_a(X), y)
    print(f"{atk:<14}{ti:>8.2f}{fi:>8.3f}{tp:>9.2f}{fp:>9.3f}")
```

**Output**

```plaintext
=== 1. Concept drift: model trained only on mode A, tested on NORMAL mode B ===
IsolationForest  false-positive rate on legitimate mode change: 1.000
PCA-residual     false-positive rate on legitimate mode change: 1.000

=== 2. Mode-conditioned models (train A and B separately), normal data ===
IsolationForest  FPR with correct mode selected: 0.005
PCA-residual     FPR with correct mode selected: 0.006

=== 3. Attack detection (mode A, mode-conditioned model) ===
attack          IF TPR  IF FPR  PCA TPR  PCA FPR
spike             0.05   0.005     1.00    0.005
stealth_bias      0.01   0.005     0.04    0.006
decoupled         0.01   0.007     1.00    0.004
```

**Key Points from the example**

- **Drift is severe.** Both detectors flagged every sample of legitimate mode B when trained only on mode A (FPR 1.000). In production this would be a flood of false alerts at each recipe or load change. Conditioning the model on operating mode restored the FPR to about 0.5%.
- **Detector choice matters by attack type.** The PCA-residual detector caught the gross spike and the decoupled (frozen-sensor) attack in every attacked sample here, because both violate the learned multivariate relationships. The Isolation Forest caught 5% or fewer of them.
- **Isolation Forest weakness on single-feature deviations.** A follow-up check on the same synthetic data showed that spike samples (level around 72–78 versus a training range of about 45–54) had a median anomaly score of about $-0.53$, against a decision threshold of about $-0.63$. Changing `max_samples` from 256 to 2048 did not materially change the spike TPR (0.04 versus 0.05). [Inference: the likely mechanism is that a value outside the training range in only one of five features shortens isolation paths only modestly, so the score stays near the normal range; behavior can differ with other data, feature counts, and hyperparameters.]
- **Stealth bias defeats per-sample detectors.** A +2.5 level bias, roughly two noise standard deviations, was detected at about 4% or less by both methods. Small persistent offsets call for temporal accumulation (for example CUSUM on a residual), redundant sensors, or physics-based cross-checks.
- **Limits of this experiment.** The data is synthetic, linear, Gaussian, and generated from one seed; real plants have nonlinear dynamics, correlated noise, and messier mode transitions. Treat the numbers as an illustration of *relative behavior*, not as expected field performance.

### Evaluation Methodology

#### Metrics for Operational Fit

| Metric | Why it matters |
| --- | --- |
| False alarms per day/week per site | Direct measure of analyst burden |
| Detection latency (time from attack onset to alert) | Determines whether operators can respond before physical impact |
| Recall by attack class | Shows which techniques are missed (spikes, bias, replay, command injection) |
| Precision at the operating threshold | Accounts for the base-rate problem |
| Time-to-triage and time-to-explain | Measures usefulness to engineers |
| Robustness to drift (performance across modes and seasons) | Predicts field stability |

#### Common Evaluation Pitfalls

- **Point-adjusted scoring inflation.** Some benchmark protocols count an entire attack segment as detected if any single point is flagged, which can substantially overstate detector quality. Report both point-wise and event-wise metrics with detection delay.
- **Random shuffling of time-series data**, leaking future information into training.
- **Tuning on the test attacks**, then reporting results on the same attacks.
- **Testing only on gross attacks.** Include stealthy, slow, and physically consistent manipulations.
- **Ignoring baseline data quality.** "Normal" training data that already contains an intrusion or a faulty sensor teaches the model to accept it.

#### Public Datasets (for research and benchmarking)

Commonly cited datasets include SWaT and WADI (water treatment/distribution testbeds from Singapore University of Technology and Design), BATADAL (water distribution attack detection challenge), HAI (industrial control testbed dataset from Korean research institutions), and power-system datasets from Mississippi State University. [Verify current availability, licensing, and version details with each provider before use.] These testbeds are small, lab-scale, and contain specific attack sets, so generalization to a real plant is not guaranteed.

#### Validation Practices

1. **Backtest on historical data** with realistic time splits and known maintenance events.
2. **Inject synthetic attacks** into replayed or simulated data (bias, ramp, replay, freeze, command injection) and measure per-class recall and latency.
3. **Use a digital twin or hardware-in-the-loop testbed** for attacks that would be unsafe on the live process.
4. **Run in shadow mode** for weeks to months: the detector alerts to a log only, engineers review, and thresholds are tuned before any operational reliance.
5. **Re-validate after every significant process, network, or firmware change.**

### Securing the ML Pipeline

ML systems in OT introduce a new attack surface. The relevant threats are cataloged in frameworks such as MITRE ATLAS and the NIST adversarial machine learning taxonomy (NIST AI 100-2).

| Threat | Description | Mitigation |
| --- | --- | --- |
| Training data poisoning | An attacker with access to historian or data pipelines shapes "normal" so that later attacks look normal | Provenance and access control on training data, integrity hashing, review of baseline windows, statistical screening for contaminated segments |
| Evasion / mimicry | An attacker crafts activity that stays under thresholds or resembles normal patterns (low-and-slow manipulation, replaying recorded normal data) | Ensembles mixing statistical, physics-based, and learned detectors; redundant sensors; temporal accumulation; randomized or private thresholds |
| Model theft/extraction | Adversary learns detector behavior from outputs or steals the model | Restrict access to scores, log queries, keep inference inside the OT zone |
| Model tampering | Replacing or modifying the deployed model or thresholds | Signed model artifacts, verification at load, registry access control, change approval |
| Pipeline compromise | Feature extraction or parsing components altered | Software supply chain controls, SBOM, hardening of sensors |
| Denial of service against the detector | Overload with crafted traffic or noise | Rate limiting, resource isolation, fail-open monitoring alerts on detector health |
| Sensor/data-source spoofing | The model consumes values that an attacker already controls | Cross-validate against independent signals; authenticate data producers |

**Key Points**

- The detector's own *blind spots* are attacker-relevant knowledge. Assume a capable adversary can approximate common detector behavior and craft physically plausible manipulations.
- **Defense in depth** applies to detection too: no single model should be the sole control for a high-consequence process.
- Log model inputs, outputs, versions, and thresholds so that any alert (or missed alert) can be reconstructed during an investigation.

### LLM and Agentic AI Risks in OT

LLM-based assistants are increasingly used for triage and documentation. Additional risks:

- **Prompt injection.** Logs, alarm text, tag descriptions, email content, or vendor documents ingested by the assistant may contain attacker-controlled instructions that manipulate its outputs or tool use.
- **Data leakage.** Sending process data, network diagrams, or configuration details to an external hosted model can expose sensitive information; prefer on-premises or contractually controlled deployments with data-handling guarantees.
- **Hallucination.** Incorrect explanations or fabricated tag names, procedures, or CVE details can mislead operators.
- **Excessive agency.** Tools that let an agent change configurations, block traffic, or issue commands enlarge the blast radius of any error or manipulation.
- **Retrieval poisoning.** Tampered knowledge-base documents change the assistant's guidance.

**Recommended guardrails**

```yaml
# Illustrative policy for an OT security assistant
assistant:
  deployment: on_premises_or_private_tenant
  data_egress: deny_by_default
  tools:
    allowed:
      - read_alerts
      - search_playbooks
      - query_asset_inventory_readonly
      - draft_ticket            # draft only; human submits
    denied:
      - write_plc_or_dcs
      - change_firewall_rules
      - modify_detection_thresholds
      - execute_shell
  input_handling:
    treat_log_and_ticket_text_as_untrusted: true
    strip_or_flag_instruction_like_content: true
  output_handling:
    require_citation_to_source_record: true
    label_uncertain_statements: true
  human_in_the_loop:
    required_for: [containment_actions, config_changes, incident_declaration]
  logging:
    record_prompts_tool_calls_outputs: true
    retention_days: 365
```

The essential principle is that the assistant can **read and recommend**, while **humans approve and execute** any action that touches the process or the security controls.

### Deployment and MLOps in OT

#### Operating Model

1. **Baseline period:** collect representative normal data across modes and seasons under change-control supervision.
2. **Shadow mode:** run detectors without alerting operators; review with engineers.
3. **Limited alerting:** enable for specific assets/protocols with agreed severity and escalation.
4. **Steady state:** monitor drift, retrain on a schedule or on triggers, and review model performance regularly.

#### Model Lifecycle Controls

```mermaid
flowchart LR
    A[Data Collection - Approved Sources] --> B[Curate and Label Normal Windows]
    B --> C[Train per Asset and Mode]
    C --> D[Validate - Backtest and Attack Injection]
    D --> E[Sign Model and Record Provenance]
    E --> F[Shadow Deployment]
    F --> G[Change Approval - OT Engineering and Security]
    G --> H[Production Inference]
    H --> I[Drift and Health Monitoring]
    I -- drift or new mode --> B
    I -- performance regression --> J[Rollback to Previous Signed Model]
```

- **Versioning and rollback:** every model, feature definition, and threshold set is versioned, and rollback is tested.
- **Drift monitoring:** track input distribution shifts (for example population stability index or two-sample tests on key features), alert-rate changes, and residual growth; trigger review rather than automatic retraining, to avoid learning an attack as the new normal.
- **Mode awareness:** integrate operating-state signals (batch phase, load level, maintenance flags) as context or model selectors.
- **Maintenance windows:** allow engineers to annotate planned work so alerts during it are contextualized rather than silently suppressed.
- **Air-gapped and constrained sites:** plan for offline model updates via controlled media or one-way transfer, with signature verification.
- **Compute placement:** small edge appliances near the OT network can run inference; heavier training can occur in a separate protected environment. Keep the latency and resource budget of inference within what the monitoring appliance supports, and ensure it cannot interfere with the monitored network (passive taps, one-way feeds).

#### Human Factors

- Provide **explanations engineers can validate**: which features contributed, which invariant broke, which baseline the event deviated from, and the raw supporting data.
- Provide **confidence and context** (mode, recent changes, related alerts) rather than a single score.
- Capture **analyst feedback** as structured labels (true attack, process fault, sensor fault, maintenance, benign) to improve prioritization models and to measure precision over time.
- **Train staff** to interpret ML alerts and to distinguish security events from process upsets; joint OT engineering and security review improves both.

### Frameworks, Standards, and Governance

| Framework / standard | Relevance |
| --- | --- |
| NIST AI Risk Management Framework (AI RMF 1.0) | Govern, map, measure, and manage AI risks across the lifecycle |
| NIST AI 100-2 (adversarial machine learning taxonomy) | Vocabulary and taxonomy of attacks on ML systems |
| MITRE ATLAS | Adversary tactics and techniques against AI-enabled systems |
| MITRE ATT&CK for ICS | Mapping detections and alerts to ICS-specific techniques |
| IEC 62443 series | Zones/conduits, security levels, secure development lifecycle; applies to the monitoring and AI components as part of the system |
| NIST SP 800-82 Rev. 3 | OT security guidance, including monitoring and anomaly detection |
| ISO/IEC 42001 | AI management system requirements |
| EU AI Act | Risk-based obligations; AI used as a safety component of regulated products or critical infrastructure may fall in higher-risk categories [verify applicability for the specific use case] |
| Joint government guidance on secure AI integration in OT | Government agencies have published principles for integrating AI into OT environments emphasizing understanding AI risks, business-case scrutiny, governance, data security, and human oversight [verify the current publication and its recommendations] |

**Governance practices**

- Define **accountability** for model performance, thresholds, and incident response involving ML detections.
- Maintain a **model inventory** including purpose, data sources, owner, version, validation evidence, and known limitations.
- Perform **risk assessment** of the AI component itself (data sensitivity, failure modes, adversarial exposure) within the IEC 62443 zone-and-conduit process.
- Establish **vendor requirements**: transparency about training data and model updates, data-handling terms, vulnerability disclosure, and the ability to run on-premises.

### Implementation Checklist

**Scope and design**

- [ ] Use cases prioritized by consequence and by data availability (asset discovery and network baselining first; process-aware detection second)
- [ ] Passive collection architecture with monitoring outside the control path
- [ ] Detection is advisory; automated response is limited, tested, and safety-reviewed

**Data and models**

- [ ] Training data provenance, integrity, and access control documented
- [ ] Baselines per asset and per operating mode
- [ ] Combination of rule-based, statistical, and learned detectors, with physics or invariant checks for critical processes
- [ ] Temporal accumulation (CUSUM/EWMA or sequence models) for slow manipulation

**Evaluation**

- [ ] Time-ordered backtesting with event-level metrics and detection latency
- [ ] Injected-attack testing covering spike, bias, ramp, replay, freeze, and command injection
- [ ] Shadow-mode period with engineer review before alerting
- [ ] False-alarm budget agreed with operations

**Security of the AI system**

- [ ] Signed models and configuration; verified at load; controlled registry
- [ ] Detector health monitoring and logging of inputs, scores, versions
- [ ] LLM tools restricted to read/recommend; untrusted text handling; no external data egress by default

**Operations**

- [ ] Drift monitoring and scheduled review; retraining under change control
- [ ] Analyst feedback loop and labeled outcome tracking
- [ ] Runbooks distinguishing process fault, sensor fault, and cyber event
- [ ] Rollback procedure tested

### Common Pitfalls

- **Deploying an IT anomaly detector unchanged.** Without mode awareness and protocol context, false positives rise sharply, as the drift experiment above illustrates.
- **Relying on one model class.** Different detectors have different blind spots; single-method deployments miss entire attack families.
- **Training on contaminated "normal."** Baselines that include misconfigurations, faulty sensors, or existing intrusions normalize them.
- **Retraining automatically on new data.** An adversary can steer the baseline gradually; retrain under review.
- **Optimizing accuracy instead of alert burden.** The base-rate problem makes false-alarm rate the deciding operational metric.
- **Ignoring explainability.** Alerts that engineers cannot verify are ignored, and trust erodes quickly.
- **Giving AI assistants write access.** Convenience features become high-impact attack paths.
- **Neglecting model and pipeline security.** The detector becomes a single point of failure and a target.
- **Skipping shadow mode.** Going straight to production alerting damages credibility with operations.
- **Treating ML as a substitute for fundamentals.** Segmentation, asset management, patching, access control, and safety engineering remain the foundation.

**Conclusion**

AI and ML can materially improve OT defense when applied to problems where they fit: building asset visibility, baselining regular network and process behavior, detecting physically inconsistent data, prioritizing alerts and vulnerabilities, and assisting analysts. Success depends less on model sophistication than on engineering discipline: operating-mode-aware baselines, combinations of statistical and physics-based detectors, careful evaluation against realistic and stealthy attacks, protection of the training data and model artifacts, and human-in-the-loop operation with strict limits on automated action. The experiment above shows why: the same detectors that reach roughly 0.5% false positives in a known mode raise alarms on every sample after a legitimate mode change, and per-sample detectors overlook small persistent biases. Designing around those failure modes, rather than around headline accuracy, is what makes ML a dependable part of an industrial security program.

**Related Topics**

- Passive OT network monitoring and protocol dissection (Zeek, DPI for Modbus, DNP3, EtherNet/IP, S7comm, OPC UA)
- Process invariants, state estimation, and Kalman-filter residual detection
- CUSUM/EWMA change detection for stealthy sensor manipulation
- Digital twins as detection and attack-rehearsal platforms
- Adversarial machine learning: evasion, poisoning, and robust detector design
- MITRE ATT&CK for ICS mapping and detection engineering
- Alert correlation, SOAR, and OT incident response playbooks
- Secure AI supply chain: model signing, SBOM/AI-BOM, and provenance
- LLM agent security: prompt injection defenses and tool permission design
- Risk-based vulnerability prioritization in OT (exposure, exploitability, process consequence)
- IEC 62443 zone and conduit design for monitoring and AI components
- Physical-layer device fingerprinting and rogue device detection