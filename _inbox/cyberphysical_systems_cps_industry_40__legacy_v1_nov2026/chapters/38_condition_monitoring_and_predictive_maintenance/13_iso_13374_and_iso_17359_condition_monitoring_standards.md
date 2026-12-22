## ISO 13374 and ISO 17359 Condition Monitoring Standards


### Introduction and Purpose

Condition monitoring and diagnostics (CM&D) of machines is the practice of measuring physical parameters of equipment, interpreting them, and acting before a fault becomes a failure. In Cyber-Physical Systems (CPS) and Industry 4.0, this loop spans sensors, edge gateways, analytics platforms, and maintenance systems. These components often come from different vendors, so standards are needed to keep the loop coherent.

Two ISO standards cover complementary parts of that loop:

- **ISO 17359** is a *programme-level* guideline. It describes how to decide what to monitor, why, with which techniques, and how to run and review the monitoring programme.
- **ISO 13374** is a *data-architecture* standard. It describes how monitoring data is processed, communicated, and presented through a vendor-neutral chain of functional blocks, and it underpins interoperable CM&D software.

In short, ISO 17359 answers "what should we monitor and how do we run the programme?", while ISO 13374 answers "how should the software and data flow be structured so the results are interoperable?"

**Terminology refresher (ISO 13372 vocabulary):**

- *Condition monitoring* is the acquisition and processing of data that indicates machine state over time.
- *Diagnostics* is determining the existence, location, and cause of a fault.
- *Prognostics* is estimating the future health state and remaining useful life (RUL).

### Position in the ISO Condition Monitoring Standards Family

ISO 17359 and ISO 13374 sit inside a wider family of technical committee standards (ISO/TC 108/SC 5). Part numbers and edition years change over time, so verify current status before citing them in formal documents.

| Standard | Topic | Role in the ecosystem |
| --- | --- | --- |
| ISO 13372 | Vocabulary | Common definitions |
| **ISO 17359** | General guidelines | Programme set-up procedure (the "process") |
| **ISO 13374 (Parts 1–4)** | Data processing, communication, presentation | Software and data architecture (the "pipeline") |
| ISO 13373 series | Vibration condition monitoring | Measurement and analysis practice for vibration |
| ISO 13379-1 | Data interpretation and diagnostics | Methods for fault diagnosis |
| ISO 13381-1 | Prognostics | Methods for remaining-life estimation |
| ISO 13380 | Performance parameters | Diagnostic use of process and performance data |
| ISO 14830 series | Tribology | Oil and wear-debris monitoring |
| ISO 18434-1 | Thermography | Infrared-based monitoring |
| ISO 18436 series | Personnel qualification | Competence of analysts and certification bodies |
| ISO 20816 series | Vibration evaluation | Severity zones for machine classes (supersedes ISO 10816) |
| ISO 14224 | Reliability and maintenance data | Failure data taxonomy |
| ISO 55000 series | Asset management | Organizational context for maintenance decisions |

### ISO 17359: General Guidelines

#### Scope and Status

ISO 17359:2018 gives guidelines for the general procedures to be considered when setting up a condition monitoring programme for machines and includes references to associated standards required in this process, and it applies to all machines. It is a guidance document, not a certifiable requirements standard, so organizations do not "certify to ISO 17359". It is used as a reference model for building a defensible programme. According to the SAI Global/BSI listings, BS ISO 17359:2018 was published on 19 February 2018 and is shown as the current edition. Newer revisions may appear, so check the ISO catalogue for the latest status. [saiglobal](https://infostore.saiglobal.com/en-gb/standards/bs-iso-17359-2018-220705_saig_bsi_bsi_3107424/)[saiglobal](https://infostore.saiglobal.com/en-gb/standards/bs-iso-17359-2018-220705_saig_bsi_bsi_3107424/)

#### Core Idea

A condition monitoring programme should be justified by criticality and failure behaviour, not by instrument availability. The standard lays out a structured sequence that moves from understanding the equipment and its failure modes, through choosing measurements and alarm limits, to acting on results and feeding lessons back into the programme.

#### Programme Procedure

```mermaid
flowchart TD
    A["1. Equipment audit<br/>(inventory, duty, criticality data)"] --> B["2. Reliability and criticality review<br/>(FMEA / FMECA, failure history)"]
    B --> C{"3. Maintenance strategy selection"}
    C -->|"Low criticality"| C1["Run-to-failure"]
    C -->|"Wear-out, age-related"| C2["Time-based preventive"]
    C -->|"Detectable degradation"| D["Condition-based maintenance"]
    C -->|"Chronic failure"| C3["Redesign / design-out"]
    D --> E["4. Select parameters and techniques<br/>(vibration, temperature, oil, current, ...)"]
    E --> F["5. Define measurement strategy<br/>(locations, intervals, online vs periodic)"]
    F --> G["6. Set baselines and alert / alarm criteria"]
    G --> H["7. Collect and process data<br/>(ISO 13374 data flow)"]
    H --> I["8. Diagnose (ISO 13379-1)<br/>and prognose (ISO 13381-1)"]
    I --> J["9. Corrective action<br/>(maintain, adjust operation, replace)"]
    J --> K["10. Review and feedback<br/>(update FMEA, limits, intervals)"]
    K -.-> B
```

#### Step-by-Step Detail

**1. Equipment audit.** Compile a register of machines with type, rating, speed, operating envelope, duty cycle, location, spares, and existing instrumentation. This register defines the monitoring population.

**2. Reliability and criticality review.** Use failure history and FMEA/FMECA (IEC 60812 style) to rank which machines and failure modes matter. A traditional Risk Priority Number is

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence likelihood, and $D$ is difficulty of detection (each commonly scored 1–10). Higher $RPN$ indicates a stronger case for monitoring. Some organizations use alternative prioritization schemes instead of raw RPN.

**3. Maintenance strategy selection.** Typical options are run-to-failure, time-based preventive maintenance, condition-based maintenance, and design-out. Condition monitoring is justified when failure modes show detectable precursors and the cost of monitoring is lower than the cost of failure.

**4. Parameter and technique selection.** Choose measurands that are sensitive to the identified failure modes (see the table below).

**5. Measurement strategy.** Decide measurement locations, directions, and sampling intervals, and choose between permanent online monitoring and periodic route-based collection. A common rule of thumb from reliability-centred maintenance practice (not a requirement of the standard) is to set the inspection interval at no more than half the P-F interval, which is the time between a detectable potential failure P and functional failure F.

**6. Baselines and alarm criteria.** Record reference values for healthy operation and define staged limits (see "Alert and Alarm Criteria").

**7. Data collection and processing.** Acquire, validate, and store data. ISO 13374 provides the architecture for this stage.

**8. Diagnosis and prognosis.** Convert symptoms into faults and estimate remaining life.

**9. Corrective action.** Decide whether to continue operation, change load or speed, schedule maintenance, or stop the machine.

**10. Review.** Record outcomes (confirmed faults, false alarms, missed detections) and use them to refine the programme.

#### Parameters and Techniques

| Parameter or technique | Typical faults indicated | Typical machines | Related guidance |
| --- | --- | --- | --- |
| Vibration (acceleration, velocity, displacement) | Unbalance, misalignment, looseness, bearing and gear defects | Rotating machinery | ISO 13373, ISO 20816 |
| Temperature / thermography | Overheating, electrical hot spots, lubrication problems | Motors, switchgear, bearings | ISO 18434-1 |
| Oil and wear-debris analysis | Wear, contamination, lubricant degradation | Gearboxes, hydraulics, engines | ISO 14830 series |
| Motor current / electrical signature | Rotor-bar defects, eccentricity, load changes | Induction motors | ISO 20958 |
| Acoustic emission | Early bearing wear, leaks, cracking | Bearings, pressure equipment | ISO 22096 |
| Airborne and structure-borne ultrasound | Leaks, lubrication state, early bearing faults | Plant machinery | ISO 29821 |
| Performance and process data (flow, pressure, efficiency) | Fouling, internal leakage, degradation | Pumps, compressors, turbines | ISO 13380 |

#### Alert and Alarm Criteria

Limits can come from standards (for example ISO 20816 zones), manufacturer data, experience, or statistics on the machine's own baseline. A common statistical formulation is

$$T_{alert} = \mu_b + k_1 \sigma_b, \qquad T_{alarm} = \mu_b + k_2 \sigma_b$$

where $\mu_b$ and $\sigma_b$ are the mean and standard deviation of a trend feature over a healthy baseline period, and $k_1 < k_2$ (for example 3 and 6, chosen to trade off false alarms against late detection). Limits should be reviewed per operating mode, since load, speed, and temperature change the baseline.

#### Cost-Benefit Considerations

ISO 17359 expects the programme to be economically justified. An illustrative model (a teaching simplification, not a formula from the standard) is

$$B_{net} = N_f \cdot \Delta P \cdot C_f - C_{CM}$$

where $N_f$ is the number of monitored machines, $\Delta P$ is the reduction in unplanned-failure probability per period attributable to monitoring, $C_f$ is the average consequence cost of a failure (repair, lost production, safety), and $C_{CM}$ is the total monitoring cost over the same period.

#### Competence and Documentation

The standard points to personnel competence (the ISO 18436 series covers qualification and certification of vibration, lubricant, thermography, ultrasound, and acoustic emission analysts). It also expects traceable documentation of measurement procedures, calibration, limits, and corrective actions.

### ISO 13374: Data Processing, Communication, and Presentation

#### Structure of the Series

The full title is *Condition monitoring and diagnostics of machines — Data processing, communication and presentation*. It comprises four parts (edition years are approximate and should be verified):

| Part | Subtitle | Purpose |
| --- | --- | --- |
| ISO 13374-1 (2003) | General guidelines | Defines the six functional blocks and the general data-flow concepts |
| ISO 13374-2 (2007) | Data processing | Defines a technology-neutral information model: data elements exchanged between the processing blocks |
| ISO 13374-3 (2012) | Communication | Specifies how data between blocks and systems is exchanged, independent of any one technology |
| ISO 13374-4 (2015) | Presentation | Specifies how CM&D information is presented to users and other systems |

The detailed contents of Parts 2–4 (data-element definitions, implementation mappings) vary by edition. Consult the published text for normative detail. The series is closely related to the MIMOSA OSA-CBM (Open System Architecture for Condition-Based Maintenance) specification, which is widely used as a concrete implementation of the same block structure.

#### The Six Functional Blocks

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 400" width="960" height="400" font-family="Arial, Helvetica, sans-serif">
<rect width="960" height="400" fill="#ffffff" />
<text x="480" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#0f172a">ISO 13374 Functional Blocks for Condition Monitoring (svg_diagram)</text>
<rect x="40" y="46" width="880" height="42" rx="6" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="480" y="72" text-anchor="middle" font-size="13" fill="#78350f">Presentation (ISO 13374-4): dashboards, HMI, reports, notifications</text>
<line x1="105" y1="130" x2="105" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="255" y1="130" x2="255" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="405" y1="130" x2="405" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="555" y1="130" x2="555" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="705" y1="130" x2="705" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<line x1="855" y1="130" x2="855" y2="90" stroke="#334155" stroke-width="1.2" stroke-dasharray="4,3" marker-end="url(#arr)" />
<rect x="40" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">1. Data</text>
<text x="105" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Acquisition (DA)</text>
<text x="105" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Sensor signals,</text>
<text x="105" y="216" text-anchor="middle" font-size="11" fill="#1e293b">ADC, metadata</text>
<rect x="190" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="255" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">2. Data</text>
<text x="255" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Manipulation (DM)</text>
<text x="255" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Filtering, FFT,</text>
<text x="255" y="216" text-anchor="middle" font-size="11" fill="#1e293b">feature extraction</text>
<rect x="340" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="405" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">3. State</text>
<text x="405" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Detection (SD)</text>
<text x="405" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Baseline compare,</text>
<text x="405" y="216" text-anchor="middle" font-size="11" fill="#1e293b">alert / alarm</text>
<rect x="490" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="555" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">4. Health</text>
<text x="555" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Assessment (HA)</text>
<text x="555" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Fault diagnosis,</text>
<text x="555" y="216" text-anchor="middle" font-size="11" fill="#1e293b">health grade</text>
<rect x="640" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="705" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">5. Prognostics</text>
<text x="705" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Assessment (PA)</text>
<text x="705" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Future health,</text>
<text x="705" y="216" text-anchor="middle" font-size="11" fill="#1e293b">remaining life</text>
<rect x="790" y="132" width="130" height="110" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="855" y="158" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">6. Advisory</text>
<text x="855" y="175" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">Generation (AG)</text>
<text x="855" y="201" text-anchor="middle" font-size="11" fill="#1e293b">Recommended</text>
<text x="855" y="216" text-anchor="middle" font-size="11" fill="#1e293b">actions, work orders</text>
<line x1="170" y1="187" x2="188" y2="187" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="320" y1="187" x2="338" y2="187" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="470" y1="187" x2="488" y2="187" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="620" y1="187" x2="638" y2="187" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="770" y1="187" x2="788" y2="187" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />

<text x="255" y="266" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">ISO 13373, 18434</text>

<text x="405" y="266" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">ISO 20816</text>

<text x="555" y="266" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">ISO 13379-1</text>

<text x="705" y="266" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">ISO 13381-1</text>

<text x="855" y="266" text-anchor="middle" font-size="11" font-style="italic" fill="`#475569`">ISO 17359, 55000</text>

<line x1="105" y1="318" x2="105" y2="244" stroke="#334155" stroke-width="1.5" marker-end="url(#arr)" />
<rect x="40" y="320" width="400" height="44" rx="6" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="240" y="347" text-anchor="middle" font-size="13" fill="#14532d">Machine / process with transducers (physical asset)</text>
</svg>

#### Block Responsibilities

| Block | Input | Typical processing | Output |
| --- | --- | --- | --- |
| **Data Acquisition (DA)** | Analog or digital sensor signals | Conditioning, A/D conversion, timestamping, attaching sensor and calibration metadata | Digitized, time-stamped data |
| **Data Manipulation (DM)** | DA data | Filtering, resampling, FFT, envelope analysis, order tracking, feature extraction (RMS, kurtosis, crest factor) | Descriptors, spectra, features |
| **State Detection (SD)** | DM features, operating context | Baseline comparison, threshold checks, novelty detection, operating-mode normalization | Normal/abnormal state, alert and alarm events |
| **Health Assessment (HA)** | SD output, DM features, history | Rule-, model-, or data-driven diagnosis; fault isolation; health grading | Diagnosed fault, confidence, health index |
| **Prognostics Assessment (PA)** | HA output, history, load profile | Trend extrapolation, degradation models, RUL estimation | Future health, RUL with uncertainty |
| **Advisory Generation (AG)** | HA and PA output, asset context | Decision logic, cost and risk trade-offs, maintenance planning | Recommended actions, work-order requests |

#### Data-Flow Principles

- **Not strictly linear.** Blocks may exchange data in both directions. For example, a Health Assessment can request a new high-resolution measurement from Data Acquisition, and a Prognostic result can adjust State Detection limits.
- **Layer bypass.** A block may consume data from non-adjacent blocks. For example, Health Assessment may use raw features from Data Manipulation as well as State Detection output.
- **Implementation flexibility.** Blocks can be packaged in one device or distributed across sensor, edge, and cloud tiers. The standard concerns functional separation, not deployment topology.
- **Traceability.** Results should carry provenance (source sensors, algorithm versions, timestamps, confidence) so they can be audited and reproduced.
- **Presentation.** Users and external systems consume results from any block, not only the last one.

#### Why a Standard Information Model Matters

If each vendor emits proprietary data structures, integrating sensors, analytics, and maintenance systems requires custom adapters for every pair. A shared block model with defined data elements turns an integration problem of order $O(n^2)$ (every pair needs an adapter) into one of order $O(n)$ (each product maps once to the common model).

### How ISO 17359 and ISO 13374 Complement Each Other

| ISO 17359 programme step | ISO 13374 block or part that supports it |
| --- | --- |
| Select parameters and techniques | Data Acquisition (what is measured, with which metadata) |
| Define measurement strategy | Data Acquisition and Data Manipulation (sampling, feature set) |
| Set baselines and alert/alarm limits | State Detection |
| Diagnose faults | Health Assessment |
| Estimate remaining life | Prognostics Assessment |
| Decide corrective action | Advisory Generation |
| Report results to people and systems | Presentation (Part 4) and Communication (Part 3) |
| Review and improve | Feedback paths between blocks plus stored history |

### Industry 4.0 and CPS Implementation Mapping

**Tiered deployment pattern:**

| Tier | Typical hosting | ISO 13374 blocks | Notes |
| --- | --- | --- | --- |
| Field / sensor | Smart sensor, DAQ module | DA, light DM | Edge feature extraction reduces bandwidth |
| Edge / fog | Industrial PC, gateway, PLC-adjacent controller | DM, SD | Low latency alarms, local buffering |
| Plant / cloud | Analytics platform, historian | HA, PA | Fleet-level models, retraining |
| Enterprise | CMMS/EAM, asset management | AG | Work orders, spares, scheduling |
| Presentation | Dashboards, mobile, AR | Presentation | Role-specific views |

**Technology mappings commonly used (implementation choices, not mandated by the standards):**

- **OPC UA (IEC 62541)** for semantically rich, secure data exchange. An OPC UA companion specification for condition monitoring and maintenance (VDMA 40001-1) exists. Verify the current version before adopting.
- **MQTT / Sparkplug** for publish-subscribe telemetry from edge to cloud.
- **MIMOSA OSA-CBM and the Common Conceptual Object Model (CCOM)** for block-oriented data models and asset-registry structures.
- **Asset Administration Shell (IEC 63278)** to describe the asset, its sensors, and monitoring submodels in a RAMI 4.0-aligned way.
- **Digital twins** (for example, the ISO 23247 framework for manufacturing) as a consumer of Health and Prognostic output and a source of simulation-based degradation models.
- **IEC 62443** security practices for authentication, integrity, and network segmentation of monitoring data.

**Key design considerations:**

- Time synchronization across sensors (PTP/NTP) so multi-channel features are comparable.
- Data quality flags (sensor fault, saturation, missing samples) propagated to downstream blocks.
- Operating-context tagging (speed, load, product recipe) to avoid false alarms from legitimate mode changes.
- Versioned models and thresholds, so each result can be tied to the configuration that produced it.

### Practical Example: Six-Block Pipeline for a Bearing Fault

The following Python sketch implements the six blocks as separate functions. It simulates a pump bearing outer-race defect that grows from day 20, and processes one 1-second vibration record every few days. It is a teaching sketch of the architecture, not a production CM&D system. The health index and advisory rules are deliberately simple and illustrative.

**Background formulas used:**

Bearing outer-race defect frequency:

$$BPFO = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $n$ is the number of rolling elements, $f_r$ is shaft frequency, $d$ is rolling-element diameter, $D$ is pitch diameter, and $\phi$ is contact angle.

Root-mean-square and kurtosis of a signal $x_i$ with mean $\bar{x}$:

$$x_{rms} = \sqrt{\frac{1}{N}\sum_{i=1}^{N} x_i^2}, \qquad K = \frac{\frac{1}{N}\sum (x_i-\bar{x})^4}{\left(\frac{1}{N}\sum (x_i-\bar{x})^2\right)^2}$$

A Gaussian signal has $K = 3$. Impulsive faults raise kurtosis, but a strong sinusoid lowers it, as in this simulation.

Log-linear RUL extrapolation of a feature $h(t)$ toward failure level $h_{fail}$:

$$\ln h(t) = a + bt \;\Rightarrow\; t_f = \frac{\ln h_{fail} - a}{b}, \qquad RUL(t) = t_f - t$$

**Example**

```python
"""Minimal ISO 13374-style six-block pipeline (illustrative reference sketch)."""
from dataclasses import dataclass
import numpy as np

FS = 12_000          # sampling rate [Hz]
BPFO = 107.4         # outer-race defect frequency [Hz]
RES_F = 3_000        # structural resonance excited by impacts [Hz]
rng = np.random.default_rng(42)

# ---------- Data structures passed between blocks ----------
@dataclass
class RawBlock:            # Data Acquisition output
    asset: str; channel: str; day: int; fs: int; x: np.ndarray

@dataclass
class Features:            # Data Manipulation output
    day: int; rms: float; kurtosis: float; env_bpfo: float

@dataclass
class State:               # State Detection output
    day: int; zone: str; z_score: float

@dataclass
class Health:              # Health Assessment output
    day: int; diagnosis: str; confidence: float; index: float

@dataclass
class Prognosis:           # Prognostics Assessment output
    day: int; rul_days: float | None

# ---------- Block 1: Data Acquisition (simulated sensor) ----------
def acquire(day: int) -> RawBlock:
    n = FS
    t = np.arange(n) / FS
    x = 0.5 * np.sin(2 * np.pi * 30 * t) + rng.normal(0, 0.3, n)   # 1x shaft + noise
    amp = 0.0 if day < 20 else 0.05 * np.exp(0.12 * (day - 20))      # fault growth
    if amp > 0:
        imp = np.zeros(n)
        imp[(np.arange(0, n / FS, 1 / BPFO) * FS).astype(int)] = amp
        k = np.arange(int(0.01 * FS)) / FS
        kernel = np.exp(-k / 0.0008) * np.sin(2 * np.pi * RES_F * k)
        x += np.convolve(imp, kernel)[:n]
    return RawBlock("PUMP-07-DE", "acc_radial", day, FS, x)

# ---------- Block 2: Data Manipulation ----------
def _envelope(x: np.ndarray, fs: int, band=(2_000, 4_000)) -> np.ndarray:
    X = np.fft.fft(x); f = np.fft.fftfreq(len(x), 1 / fs)
    X[(np.abs(f) < band[0]) | (np.abs(f) > band[1])] = 0       # band-pass
    N = len(x); h = np.zeros(N); h[0] = 1; h[1:N // 2] = 2; h[N // 2] = 1
    return np.abs(np.fft.ifft(X * h))                           # Hilbert envelope

def manipulate(r: RawBlock) -> Features:
    x = r.x - r.x.mean()
    rms = float(np.sqrt(np.mean(x ** 2)))
    kurt = float(np.mean(x ** 4) / np.mean(x ** 2) ** 2)
    env = _envelope(x, r.fs); env -= env.mean()
    spec = np.abs(np.fft.rfft(env)) * 2 / len(env)
    f = np.fft.rfftfreq(len(env), 1 / r.fs)
    band = (f > BPFO - 2) & (f < BPFO + 2)
    return Features(r.day, rms, kurt, float(spec[band].max()))

# ---------- Block 3: State Detection ----------
class StateDetector:
    def __init__(self, baseline: list[Features]):
        v = np.array([b.env_bpfo for b in baseline])
        self.mu, self.sd = v.mean(), max(v.std(ddof=1), 1e-6)
    def detect(self, ft: Features) -> State:
        z = (ft.env_bpfo - self.mu) / self.sd
        zone = "NORMAL" if z < 3 else "ALERT" if z < 6 else "ALARM"
        return State(ft.day, zone, float(z))

# ---------- Block 4: Health Assessment ----------
def assess(ft: Features, st: State) -> Health:
    if st.zone == "NORMAL":
        return Health(ft.day, "No defect indicated", 0.9, 1.0)
    conf = float(min(0.95, 0.5 + 0.1 * (ft.kurtosis > 3.5) + 0.05 * min(st.z_score, 9)))
    idx = float(max(0.0, 1.0 - min(st.z_score, 30) / 30))
    return Health(ft.day, "Suspected outer-race bearing defect (BPFO)", conf, idx)

# ---------- Block 5: Prognostics Assessment ----------
def prognose(hist: list[Features], fail_level: float, today: int) -> Prognosis:
    w = [h for h in hist if h.day > today - 8]
    d = np.array([h.day for h in w]); y = np.log([max(h.env_bpfo, 1e-9) for h in w])
    slope, icpt = np.polyfit(d, y, 1)
    if slope <= 0.01: return Prognosis(today, None)
    day_fail = (np.log(fail_level) - icpt) / slope
    return Prognosis(today, float(max(day_fail - today, 0)))

# ---------- Block 6: Advisory Generation ----------
def advise(st: State, h: Health, p: Prognosis) -> str:
    if st.zone == "NORMAL": return "Continue routine monitoring"
    if p.rul_days is None:  return "Increase sampling rate; confirm trend"
    if st.zone == "ALARM" or p.rul_days < 10:
        return f"Plan bearing replacement at next window (est. RUL ~{p.rul_days:.0f} d)"
    return f"Schedule inspection / lubrication check (est. RUL ~{p.rul_days:.0f} d)"

# ---------- Orchestration ----------
if __name__ == "__main__":
    feats: list[Features] = []
    for d in range(15): feats.append(manipulate(acquire(d)))
    sd = StateDetector(feats)
    print(f"{'day':>3} {'rms':>6} {'kurt':>5} {'env@BPFO':>9} {'z':>7} {'zone':>7} {'HI':>5}  advisory")
    for d in range(15, 60, 3):
        ft = manipulate(acquire(d)); feats.append(ft)
        st = sd.detect(ft); h = assess(ft, st)
        p = prognose(feats, fail_level=0.5, today=d)
        print(f"{d:>3} {ft.rms:6.3f} {ft.kurtosis:5.2f} {ft.env_bpfo:9.4f} "
              f"{st.z_score:7.1f} {st.zone:>7} {h.index:5.2f}  {advise(st, h, p)}")
```

**Output**

The output below was produced by running the script with Python 3 and NumPy. Exact values depend on the NumPy version and random seed.

```plaintext
day    rms  kurt  env@BPFO       z    zone    HI  advisory
 15  0.463  2.51    0.0090     2.0  NORMAL  1.00  Continue routine monitoring
 18  0.463  2.48    0.0051    -1.0  NORMAL  1.00  Continue routine monitoring
 21  0.460  2.51    0.0072     0.6  NORMAL  1.00  Continue routine monitoring
 24  0.464  2.49    0.0069     0.4  NORMAL  1.00  Continue routine monitoring
 27  0.462  2.48    0.0064    -0.0  NORMAL  1.00  Continue routine monitoring
 30  0.462  2.49    0.0059    -0.3  NORMAL  1.00  Continue routine monitoring
 33  0.463  2.53    0.0084     1.5  NORMAL  1.00  Continue routine monitoring
 36  0.466  2.55    0.0132     5.1   ALERT  0.83  Schedule inspection / lubrication check (est. RUL ~27 d)
 39  0.467  2.53    0.0194     9.9   ALARM  0.67  Plan bearing replacement at next window (est. RUL ~23 d)
 42  0.472  2.53    0.0356    22.1   ALARM  0.26  Plan bearing replacement at next window (est. RUL ~16 d)
 45  0.487  2.71    0.0671    45.9   ALARM  0.00  Plan bearing replacement at next window (est. RUL ~10 d)
 48  0.502  3.23    0.1114    79.4   ALARM  0.00  Plan bearing replacement at next window (est. RUL ~8 d)
 51  0.553  4.42    0.1739   126.6   ALARM  0.00  Plan bearing replacement at next window (est. RUL ~7 d)
 54  0.635  7.05    0.2866   211.8   ALARM  0.00  Plan bearing replacement at next window (est. RUL ~4 d)
 57  0.779 10.96    0.4347   323.8   ALARM  0.00  Plan bearing replacement at next window (est. RUL ~1 d)
```

**Interpretation:**

- The overall RMS barely changes until about day 45, and kurtosis stays near its baseline until about day 48. The envelope-spectrum feature at the defect frequency crosses the alert limit at day 36. This illustrates why Data Manipulation should extract fault-specific features rather than rely only on broadband indicators.
- The early RUL estimates (about 27 days at day 36) are noticeably longer than the later ones, because the degradation is accelerating and a short window fitted with an exponential trend initially underestimates the growth. Real prognostics should report uncertainty bounds, not a single number.
- The health index and confidence formulas are ad hoc and intended only to show the data hand-off between Health Assessment and Advisory Generation.

### Worked Example: Applying ISO 17359 to a Centrifugal Pump Fleet

**Scenario:** A process plant has 40 centrifugal pumps. The goal is to decide which pumps merit condition monitoring and how.

**Step 1: Audit.** Record each pump's duty, speed, power, bearing type, and spares availability.

**Step 2: Criticality and FMEA** for a critical feed pump (illustrative scores):

| Failure mode | $S$ | $O$ | $D$ | $RPN$ | Detectable precursor |
| --- | --- | --- | --- | --- | --- |
| Bearing wear | 7 | 6 | 4 | 168 | Vibration, temperature, oil condition |
| Seal leakage | 6 | 5 | 5 | 150 | Leak detection, process pressure |
| Impeller wear or cavitation | 7 | 4 | 6 | 168 | Vibration, hydraulic performance |
| Shaft misalignment | 5 | 5 | 3 | 75 | Vibration (axial and 2x components) |

**Step 3: Strategy.** The high-$RPN$ modes have detectable precursors and a high consequence of failure, so condition-based maintenance is selected. Low-criticality spare-backed pumps remain on time-based or run-to-failure strategies.

**Steps 4–6: Measurement and limits.**

- Permanent accelerometers on both bearing housings, plus a temperature sensor per bearing.
- Differential pressure and flow from the control system for performance tracking.
- Limits: ISO 20816 zones for overall severity, plus baseline-statistical thresholds for envelope features.

**Steps 7–10: Operation and review.** Data flows through the ISO 13374 blocks. Confirmed faults and false alarms are logged after each teardown or inspection, and the FMEA occurrence and detection scores are updated annually.

### Implementation Pitfalls and Best Practices

- **Monitoring without justification.** Instrumenting every machine regardless of criticality leads to alarm fatigue and unclear return on investment. Start from the criticality ranking.
- **Static limits across operating modes.** Thresholds that ignore load, speed, or recipe produce false alarms. Normalize features or maintain mode-specific baselines.
- **Poor data provenance.** Without sensor metadata, calibration state, and algorithm versions, diagnoses cannot be audited or compared across sites.
- **Ignoring feedback.** The review step is where programmes improve. Record outcomes of every alarm, including false positives and missed detections.
- **Over-reliance on a single indicator.** Combine indicators (vibration, temperature, oil, process data) and require corroboration before costly actions.
- **Treating prognostics as exact.** Provide uncertainty ranges and update estimates as new data arrives.
- **Vendor lock-in.** Adopt block-aligned, documented interfaces (for example OPC UA or OSA-CBM-style models) so analytics and sensors can be replaced independently.
- **Cybersecurity gaps.** Treat monitoring networks as part of the operational technology attack surface and apply segmentation and authentication.
- **Skipping personnel competence.** Qualified analysts (ISO 18436 series) are essential for interpreting borderline cases and validating automated diagnoses.

### Behaviour and Version Caveats

Part titles, edition years, and the exact normative content of ISO 13374 Parts 2–4 should be confirmed against the current ISO catalogue. Implementation behaviour (such as data-element names or protocol mappings) varies between vendors and between OSA-CBM releases. Code behaviour in the example may vary with NumPy version and platform.

**Key Points**

- ISO 17359 provides a programme-level, guideline-based procedure: audit, criticality review, strategy selection, parameter and technique selection, limits, data collection, diagnosis and prognosis, action, and review.
- ISO 13374 defines a vendor-neutral architecture of six functional blocks (DA, DM, SD, HA, PA, AG), with communication and presentation covered by Parts 3 and 4.
- The blocks are logical, not physical. They can be distributed across sensor, edge, and cloud tiers, and information may flow in both directions between them.
- ISO 17359 decides what and why to monitor, while ISO 13374 structures how data is processed and exchanged. ISO 13379-1 and ISO 13381-1 supply diagnostic and prognostic methods for the Health and Prognostic blocks.
- Fault-specific features (such as envelope spectra) detect degradation earlier than broadband indicators (RMS, kurtosis) in the worked example.
- Industry 4.0 deployments commonly map the blocks onto OPC UA, MQTT, MIMOSA OSA-CBM/CCOM, and the Asset Administration Shell, but these technologies are implementation choices rather than requirements of the ISO standards.
- Programme success depends on criticality-driven scope, mode-aware limits, data provenance, personnel competence, and a disciplined review loop.

**Conclusion**

ISO 17359 and ISO 13374 together form a practical backbone for predictive maintenance in CPS and Industry 4.0 environments. ISO 17359 keeps the programme economically and technically justified, and ISO 13374 keeps the data pipeline modular and interoperable. Used together, they let organizations scale monitoring from a few critical machines to fleet-wide analytics without rebuilding integrations for every new sensor, algorithm, or maintenance system.

**Related Topics**

- ISO 13372 vocabulary and terminology of condition monitoring
- ISO 13373 series: vibration condition monitoring procedures
- ISO 13379-1: data interpretation and diagnostic techniques
- ISO 13381-1: prognostics and remaining useful life estimation
- ISO 20816 series: vibration severity evaluation and zones
- ISO 18436 series: qualification and certification of CM&D personnel
- MIMOSA OSA-CBM, OSA-EAI, and CCOM data models
- OPC UA companion specifications for condition monitoring and machinery
- Asset Administration Shell submodels for maintenance and monitoring
- FMEA/FMECA (IEC 60812) and reliability-centred maintenance
- Edge analytics architectures for predictive maintenance
- Digital twin integration with health and prognostic models
- Alarm management and alarm-fatigue reduction
- ISO 55000 asset management and CMMS/EAM integration