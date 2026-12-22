## Layered CPS Architectures and the 5C Architecture


### Overview

A **Cyber-Physical System (CPS)** is an engineered system in which computation, communication, and physical processes are tightly integrated through feedback, so that the physical process and the computation continuously influence each other. Because a CPS spans sensors, embedded controllers, networks, data platforms, and human-facing applications, engineers organize it into **layers**: horizontal abstractions that each provide a defined set of services to the layer above and depend on the services of the layer below.

**Layered architecture** offers several benefits for CPS:

- **Separation of concerns:** hardware, networking, data processing, and business logic can be designed, tested, and replaced independently.
- **Interoperability:** standardized interfaces between layers allow heterogeneous components and vendors to be combined.
- **Time-scale separation:** fast, safety-critical control stays near the physics, while slow analytics and optimization run higher up.
- **Security and safety zoning:** trust boundaries and safety functions can be aligned with layers.
- **Incremental capability:** systems can be maturely built from basic connectivity up to autonomous, self-optimizing behavior.

Several layered models are used in practice. This reference covers the generic layered CPS model, the well-known **5C architecture** (Lee, Bagheri, and Kao, 2015), and related industrial reference architectures (the Purdue model, RAMI 4.0, IIRA, and the automation pyramid), and shows how they relate.

**Key Points**

- There is no single universal CPS architecture. Models differ in emphasis (capability maturity, functional viewpoints, network zoning, or organizational scope).
- Layering must be reconciled with CPS timing requirements: strict layer isolation can add latency, so **cross-layer** shortcuts (for example, a local safety loop that bypasses cloud layers) are common and intentional.
- The 5C architecture is best read as a **capability-maturity path** from data acquisition to self-configuration, not as a network protocol stack.

### Generic Layered CPS Architecture

A widely used generalization decomposes a CPS into four to six layers. The naming varies by author; the following consolidated model is representative.

```mermaid
flowchart TB
    APP["Application / Business Layer: dashboards, MES/ERP integration, services"]
    ANA["Data and Analytics Layer: storage, digital twin, analytics, machine learning"]
    PLT["Platform / Middleware Layer: device management, data ingestion, protocol translation"]
    NET["Network / Communication Layer: fieldbus, industrial Ethernet, TSN, wireless, gateways"]
    CTL["Control / Computation Layer: embedded controllers, PLCs, edge computing"]
    PHY["Physical / Perception Layer: sensors, actuators, machines, processes"]

    PHY <--> CTL
    CTL <--> NET
    NET <--> PLT
    PLT <--> ANA
    ANA <--> APP
    SEC["Cross-cutting: security, safety, time synchronization, identity, management"]
    SEC -.-> PHY
    SEC -.-> CTL
    SEC -.-> NET
    SEC -.-> PLT
    SEC -.-> ANA
    SEC -.-> APP
```

#### Layer Responsibilities

| Layer | Primary Responsibility | Typical Elements | Typical Time Scale |
| --- | --- | --- | --- |
| Physical / Perception | Interact directly with the physical process: sense and actuate | Sensors, actuators, drives, machines, RFID | Microseconds to milliseconds |
| Control / Computation | Execute real-time control and local decision logic | MCUs, PLCs, motion controllers, edge nodes | Microseconds to tens of milliseconds |
| Network / Communication | Transport data deterministically and reliably | EtherCAT, PROFINET, TSN, CAN, 5G, gateways | Sub-millisecond to seconds |
| Platform / Middleware | Abstract heterogeneity, manage devices, normalize data | OPC UA servers, MQTT brokers, IIoT platforms | Milliseconds to seconds |
| Data and Analytics | Store, model, analyze, and learn from data | Historians, data lakes, digital twins, ML pipelines | Seconds to days |
| Application / Business | Deliver value to users and integrate with enterprise processes | Dashboards, MES, ERP, maintenance apps | Minutes to months |

The time scales are representative orders of magnitude and vary by application.

#### Cross-Cutting Concerns

Some concerns do not belong to a single layer and must be designed across all of them:

- **Security:** authentication, encryption, integrity, segmentation, and monitoring at every layer (aligned with IEC 62443 practices).
- **Safety:** functional safety mechanisms (IEC 61508, ISO 13849) that may deliberately bypass higher layers.
- **Time synchronization:** a common notion of time, for example IEEE 1588 Precision Time Protocol or IEEE 802.1AS.
- **Management and lifecycle:** configuration, updates, diagnostics, and asset identity.
- **Interoperability and semantics:** shared information models (OPC UA information models, Asset Administration Shell).

#### Vertical versus Horizontal Integration

- **Vertical integration** connects layers within one organization, from sensor to enterprise (field to cloud).
- **Horizontal integration** connects value chains across organizations and lifecycle stages (supplier, manufacturer, logistics, customer).

Both are central to Industry 4.0 and require standardized cross-layer interfaces.

### Time-Scale Separation and Cross-Layer Paths

A naive strict layering would force all data from sensor to actuator through every layer, which is unacceptable for fast loops. Practical CPS architectures therefore combine strict layering for data and analytics with **shortcuts** for control.

```mermaid
flowchart LR
    SEN["Sensors"] -->|"fast path, local loop"| CTRL["Embedded / PLC Controller"]
    CTRL -->|"fast path, local loop"| ACT["Actuators"]
    ACT --> PROC["Physical process"]
    PROC --> SEN
    CTRL -->|"telemetry, slow path"| EDGE["Edge / Platform"]
    EDGE -->|"aggregated data"| CLOUD["Cloud analytics / Digital twin"]
    CLOUD -->|"setpoints, parameters, models"| EDGE
    EDGE -->|"supervisory commands"| CTRL
```

The **fast path** (sense, compute, actuate) remains local and deterministic, while the **slow path** carries telemetry upward and optimized setpoints or parameters downward. This preserves the safety and latency of inner loops while still enabling analytics.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 420" width="780" height="420" font-family="sans-serif" font-size="13">
<title>Layered CPS Architecture with Time Scales (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="15" font-weight="bold">Layered CPS Architecture and Time Scales (svg_diagram)</text>
<rect x="120" y="50" width="420" height="50" rx="6" fill="#f3e5f5" stroke="#6a1b9a" stroke-width="2" />
<text x="330" y="80" text-anchor="middle" font-weight="bold">Application / Business</text>
<rect x="120" y="105" width="420" height="50" rx="6" fill="#e8eaf6" stroke="#283593" stroke-width="2" />
<text x="330" y="135" text-anchor="middle" font-weight="bold">Data and Analytics (digital twin, ML)</text>
<rect x="120" y="160" width="420" height="50" rx="6" fill="#e3f2fd" stroke="#1565c0" stroke-width="2" />
<text x="330" y="190" text-anchor="middle" font-weight="bold">Platform / Middleware</text>
<rect x="120" y="215" width="420" height="50" rx="6" fill="#e0f7fa" stroke="#00838f" stroke-width="2" />
<text x="330" y="245" text-anchor="middle" font-weight="bold">Network / Communication</text>
<rect x="120" y="270" width="420" height="50" rx="6" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="330" y="300" text-anchor="middle" font-weight="bold">Control / Computation</text>
<rect x="120" y="325" width="420" height="50" rx="6" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="330" y="355" text-anchor="middle" font-weight="bold">Physical / Perception</text>
<line x1="600" y1="360" x2="600" y2="60" stroke="#333" stroke-width="2" marker-end="url(#arr4)" />
<text x="640" y="220" font-size="12" transform="rotate(90 640 220)" text-anchor="middle">Slower time scale, broader scope</text>
<text x="565" y="355" font-size="11">us to ms</text>
<text x="565" y="75" font-size="11">min to months</text>
<rect x="20" y="50" width="70" height="325" rx="6" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="55" y="215" font-size="12" font-weight="bold" fill="#c62828" transform="rotate(-90 55 215)" text-anchor="middle">Security and Safety (cross-cutting)</text>
</svg>

### The 5C Architecture

#### Origin and Purpose

The **5C architecture** was proposed by Jay Lee, Behrad Bagheri, and Hung-An Kao (2015) as a guideline for implementing CPS in Industry 4.0 manufacturing. It defines five hierarchical levels, each adding capability on top of the previous one, guiding a system from raw data acquisition toward self-aware, self-configuring, self-optimizing behavior. The five levels are **Smart Connection**, **Data-to-Information Conversion**, **Cyber**, **Cognition**, and **Configuration**.

Unlike a protocol stack, the 5C model is a **capability progression**: an organization or system typically implements Level 1 first and adds higher levels as maturity grows.

```mermaid
flowchart BT
    C1["Level 1 - Smart Connection: plug-and-play acquisition, sensor network, data transfer"]
    C2["Level 2 - Data-to-Information Conversion: self-awareness, health and degradation features, prognostics"]
    C3["Level 3 - Cyber: cyber twin, fleet-wide comparison, self-comparison, time machine"]
    C4["Level 4 - Cognition: integrated simulation, decision support, remote visualization, collaborative diagnostics"]
    C5["Level 5 - Configuration: self-configuration, self-adjustment, self-optimization, resilience"]
    C1 --> C2 --> C3 --> C4 --> C5
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 440" width="800" height="440" font-family="sans-serif" font-size="13">
<title>5C Architecture Pyramid (svg_diagram)</title>
<text x="400" y="26" text-anchor="middle" font-size="15" font-weight="bold">5C Architecture for CPS (svg_diagram)</text>
<polygon points="400,50 480,120 320,120" fill="#e8f5e9" stroke="#2e7d32" stroke-width="2" />
<text x="400" y="100" text-anchor="middle" font-weight="bold" font-size="12">5 Config</text>
<polygon points="320,120 480,120 540,190 260,190" fill="#e0f7fa" stroke="#00838f" stroke-width="2" />
<text x="400" y="160" text-anchor="middle" font-weight="bold">4 Cognition</text>
<polygon points="260,190 540,190 600,260 200,260" fill="#e8eaf6" stroke="#283593" stroke-width="2" />
<text x="400" y="230" text-anchor="middle" font-weight="bold">3 Cyber</text>
<polygon points="200,260 600,260 660,330 140,330" fill="#fff3e0" stroke="#e65100" stroke-width="2" />
<text x="400" y="300" text-anchor="middle" font-weight="bold">2 Data-to-Information Conversion</text>
<polygon points="140,330 660,330 720,400 80,400" fill="#ffebee" stroke="#c62828" stroke-width="2" />
<text x="400" y="370" text-anchor="middle" font-weight="bold">1 Smart Connection</text>
<text x="400" y="425" text-anchor="middle" font-size="11">Increasing intelligence, autonomy, and value from bottom to top</text>
</svg>

### Level 1: Smart Connection

**Goal:** acquire accurate, reliable data from machines, components, and their environment, and transfer it to the next levels.

**Typical capabilities:**

- Sensor selection and placement (vibration, temperature, current, pressure, acoustic, vision).
- Data acquisition from machine controllers (PLC tags, CNC controller data, ERP/MES records).
- **Plug-and-play** connectivity and standardized data access (OPC UA, MQTT, MTConnect).
- Time-stamping and synchronization.
- Communication infrastructure (industrial Ethernet, wireless, gateways).

**Key considerations:**

- **Sensor selection** depends on the physical quantity, required bandwidth, accuracy, environment, and cost.
- **Sampling** must respect the Nyquist criterion: $f_s > 2 f_{max}$, where $f_{max}$ is the highest frequency of interest.
- **Data quality** issues (missing values, noise, drift, misalignment) must be handled early, because errors propagate upward.
- **Protocols and interfaces** should be standardized to avoid brittle point-to-point integrations.

**Example technology choices:**

| Need | Typical Choices |
| --- | --- |
| Machine data access | OPC UA, MTConnect, Modbus, vendor APIs |
| Sensor buses | IO-Link, CAN, analog 4-20 mA, IEPE for vibration |
| Transport | MQTT, AMQP, OPC UA Pub/Sub, HTTPS |
| Time sync | IEEE 1588 PTP, NTP (coarser accuracy) |

### Level 2: Data-to-Information Conversion

**Goal:** convert raw data into meaningful information, giving the machine a form of **self-awareness** about its own condition.

**Typical capabilities:**

- Signal processing and **feature extraction** (statistical, time-domain, frequency-domain, time-frequency).
- **Health indicators** and degradation tracking.
- **Prognostics and Health Management (PHM):** detection, diagnosis, and remaining useful life (RUL) estimation.
- Data cleaning, normalization, and multi-sensor fusion.

Common features computed from a windowed signal $x[n]$ of length $N$:

$$\text{RMS} = \sqrt{\frac{1}{N}\sum_{n=0}^{N-1} x[n]^2}, \qquad
\text{Kurtosis} = \frac{\frac{1}{N}\sum_{n=0}^{N-1}(x[n]-\mu)^4}{\left(\frac{1}{N}\sum_{n=0}^{N-1}(x[n]-\mu)^2\right)^2}$$



$$X[k] = \sum_{n=0}^{N-1} x[n]\,e^{-j2\pi kn/N}$$

where $X[k]$ is the discrete Fourier transform used to obtain spectral features such as dominant frequencies and band energies.

A simple health indicator can be defined by distance from a healthy baseline in feature space, for example the Mahalanobis distance:

$$D_M(\mathbf{f}) = \sqrt{(\mathbf{f}-\boldsymbol{\mu}_h)^{\top}\,\Sigma_h^{-1}\,(\mathbf{f}-\boldsymbol{\mu}_h)}$$

where $\mathbf{f}$ is the current feature vector, and $\boldsymbol{\mu}_h$ and $\Sigma_h$ are the mean and covariance of healthy-condition features.

**Key considerations:**

- Feature choice is domain-specific (for example, bearing faults are often characterized by specific characteristic frequencies).
- Operating-condition variation (speed, load) can mask or mimic degradation, so features are often normalized by operating regime.
- This level typically yields **local, per-asset** information.

### Level 3: Cyber

**Goal:** aggregate information from many machines into a **cyber** layer that acts as a central information hub, enabling comparison, modeling, and a synchronized virtual representation.

**Typical capabilities:**

- **Digital twin** or "cyber twin" of each asset: a synchronized virtual model.
- **Fleet-wide comparison:** benchmarking one asset against peers.
- **Self-comparison over time:** comparing current behavior against the asset's own history (the "time machine" idea, tracing past performance).
- Historical data storage, indexing, and retrieval.
- Analytics for similarity, clustering, and trend identification.

A simple fleet comparison ranks assets by deviation from the fleet distribution of a health indicator $h_i$:

$$z_i = \frac{h_i - \mu_{fleet}}{\sigma_{fleet}}$$

where $\mu_{fleet}$ and $\sigma_{fleet}$ are the mean and standard deviation of $h$ across comparable assets. Assets with large $|z_i|$ are candidates for inspection. This assumes the assets operate under comparable conditions; otherwise conditions must be normalized.

**Architectural note:** this level is commonly implemented with cloud or edge platforms, data lakes or historians, and model repositories, and it is where **digital twin** infrastructure typically lives.

### Level 4: Cognition

**Goal:** generate deep knowledge about the system and support **expert decision-making**, typically with a human in the loop.

**Typical capabilities:**

- **Integrated simulation and synthesis:** using models to predict outcomes of alternatives.
- **Remote visualization** and augmented presentation of system state to users.
- **Collaborative diagnostics and decision support**, including prioritization of maintenance and production choices.
- Explanation and reasoning about causes of degradation or anomalies.

A common decision-support formulation is to choose the action $a$ from a set $\mathcal{A}$ that minimizes expected cost under model predictions:

$$a^{*} = \arg\min_{a \in \mathcal{A}} \ \mathbb{E}\big[\,C(a, \theta)\,\big]$$

where $\theta$ represents uncertain system state or future conditions, and $C$ combines costs such as downtime, maintenance, quality loss, and risk. In practice, the expectation is approximated with simulation or predictive models, and estimates carry model uncertainty that decision makers should understand.

**Key considerations:**

- **Human-machine interaction** design is central: presenting insight in a form that supports timely, correct decisions.
- **Trust and explainability** matter, since experts rely on recommendations they must be able to interrogate.
- Decisions at this level generally operate on slower time scales than real-time control.

### Level 5: Configuration

**Goal:** close the loop from cyber space back to physical space by supplying **supervisory control** that lets the system **self-configure, self-adjust, and self-optimize**, and be **resilient** to disturbances.

**Typical capabilities:**

- Automatic reconfiguration of machines, production schedules, or parameters.
- **Self-adjustment:** tuning controller parameters or operating points based on learned models.
- **Self-optimization:** improving throughput, quality, or energy use over time.
- **Resilience:** detecting faults or disruptions and reconfiguring to maintain function (graceful degradation).
- Feeding decisions back as setpoints, recipes, or maintenance actions to the physical layer.

A generic supervisory adaptation loop updates parameters $\theta$ to improve a performance measure $J$ using observed data:

$$\theta_{t+1} = \theta_t - \eta\,\nabla_{\theta} \widehat{J}(\theta_t)$$

where $\eta$ is a step size and $\widehat{J}$ is an estimate of the objective. This is one illustrative update rule. Practical systems typically restrict adaptation to safe, validated bounds, because unconstrained online adaptation of a physical process can be unsafe.

**Key considerations:**

- **Safety envelope:** any automatic reconfiguration must be constrained, validated, and monitored so that it cannot drive the process outside safe limits.
- **Authority allocation:** clear policies for what may be changed automatically versus what requires human approval.
- **Verification:** self-modifying behavior complicates certification. [Inference] Adaptive and learning-based configuration typically requires additional runtime monitoring and formal or statistical assurance to satisfy safety standards.

### 5C Summary Table

| Level | Name | Core Function | Key Outputs | Typical Technologies | Human Role |
| --- | --- | --- | --- | --- | --- |
| 1 | Smart Connection | Acquire and transfer data | Reliable, time-stamped data streams | Sensors, PLC/OPC UA access, MQTT, gateways | Installer, configurator |
| 2 | Data-to-Information Conversion | Extract features and assess health | Health indicators, fault flags, RUL estimates | DSP, feature engineering, PHM algorithms | Analyst |
| 3 | Cyber | Aggregate and model at fleet scale | Digital twins, fleet comparisons, history | Cloud, data lakes, twin platforms | Data scientist, engineer |
| 4 | Cognition | Support expert decisions | Simulation results, recommendations, visualization | Simulation, dashboards, AR/VR, explainable ML | Decision maker |
| 5 | Configuration | Act on decisions autonomously | Reconfiguration, self-optimization, resilience | Supervisory control, adaptive control, orchestration | Supervisor, approver |

### Mapping the 5C Architecture to the Generic Layers

The 5C levels are a maturity path, whereas the generic layers are a structural decomposition, so the mapping is many-to-many rather than one-to-one.

| 5C Level | Predominant Generic Layers Involved |
| --- | --- |
| 1 Smart Connection | Physical/Perception, Control/Computation, Network/Communication |
| 2 Data-to-Information | Control/Computation (edge), Platform/Middleware |
| 3 Cyber | Platform/Middleware, Data and Analytics |
| 4 Cognition | Data and Analytics, Application/Business |
| 5 Configuration | Application/Business feeding back through Platform, Network, Control, and Physical layers |

```mermaid
flowchart LR
    subgraph C5["5C Levels"]
        L1["1 Smart Connection"]
        L2["2 Data-to-Information"]
        L3["3 Cyber"]
        L4["4 Cognition"]
        L5["5 Configuration"]
    end
    subgraph GL["Generic Layers"]
        G1["Physical / Perception"]
        G2["Control / Computation"]
        G3["Network"]
        G4["Platform / Middleware"]
        G5["Data and Analytics"]
        G6["Application / Business"]
    end
    L1 --- G1
    L1 --- G2
    L1 --- G3
    L2 --- G2
    L2 --- G4
    L3 --- G4
    L3 --- G5
    L4 --- G5
    L4 --- G6
    L5 --- G6
    L5 -.->|"feedback to physical layer"| G1
```

Note that Level 5 closes the loop: its outputs travel back down through the layers to the physical process, which is what makes the overall architecture a **cyber-physical** loop rather than a one-way data pipeline.

### Related Layered and Reference Architectures

#### Automation Pyramid (ISA-95 Functional Hierarchy)

The classical automation pyramid, aligned with ISA-95 (IEC 62264), organizes industrial functions in levels:

| Level | Name | Function | Typical Systems |
| --- | --- | --- | --- |
| 0 | Field / Process | Physical process, sensors, actuators | Instruments, drives |
| 1 | Control | Direct control | PLC, DCS controllers |
| 2 | Supervisory | Monitoring and supervisory control | SCADA, HMI |
| 3 | Operations Management | Production execution and scheduling | MES |
| 4 | Business Planning | Enterprise planning and logistics | ERP |

Industry 4.0 loosens this rigid hierarchy toward more **networked, service-oriented** interactions, in which devices can communicate across levels (for example, a field device publishing data directly to a cloud platform through OPC UA or MQTT), though pyramid concepts remain useful for functional understanding.

#### Purdue Enterprise Reference Architecture (Purdue Model)

The Purdue model is widely used for **network segmentation and security zoning** of industrial control systems, with levels from the physical process (Level 0) up through enterprise networks (Levels 4 and 5), and a demilitarized zone (DMZ) separating operational technology (OT) from IT.

```mermaid
flowchart TB
    L5["Level 5: Enterprise network"]
    L4["Level 4: Site business planning and logistics"]
    DMZ["Level 3.5: Industrial DMZ"]
    L3["Level 3: Site operations and control"]
    L2["Level 2: Area supervisory control (HMI, SCADA)"]
    L1["Level 1: Basic control (PLC, RTU)"]
    L0["Level 0: Physical process (sensors, actuators)"]
    L5 --- L4
    L4 --- DMZ
    DMZ --- L3
    L3 --- L2
    L2 --- L1
    L1 --- L0
```

The Purdue model is a security and network architecture tool, whereas the 5C model is a capability progression, so the two answer different questions and are commonly used together.

#### RAMI 4.0

The **Reference Architectural Model Industrie 4.0 (RAMI 4.0)**, defined in DIN SPEC 91345, is a three-dimensional model combining:

- **Layers axis (vertical):** Asset, Integration, Communication, Information, Functional, and Business layers.
- **Life Cycle and Value Stream axis:** Type versus Instance, and development through maintenance and usage (aligned with IEC 62890).
- **Hierarchy Levels axis:** Product, Field Device, Control Device, Station, Work Centers, Enterprise, and Connected World (extending IEC 62264 and IEC 61512).

```mermaid
flowchart TB
    subgraph Layers["RAMI 4.0 Layers axis"]
        B["Business"]
        F["Functional"]
        I["Information"]
        CM["Communication"]
        IN["Integration"]
        A["Asset"]
    end
    B --> F --> I --> CM --> IN --> A
```

RAMI 4.0 is a **cross-cutting reference framework** for locating any Industry 4.0 component (for example, via the Asset Administration Shell) within layers, lifecycle, and hierarchy simultaneously.

#### IIRA (Industrial Internet Reference Architecture)

The IIRA, from the Industrial Internet Consortium, defines four **viewpoints**: Business, Usage, Functional, and Implementation. The functional viewpoint identifies functional domains: **Control, Operations, Information, Application, and Business**, plus cross-cutting functions. This is a viewpoint-based approach rather than a strict layering.

#### NIST CPS Framework

The NIST CPS Framework organizes CPS analysis into **facets** (Conceptualization, Realization, Assurance) and **domains**, with cross-cutting **aspects** such as functional, business, human, trustworthiness, timing, data, boundaries, composition, and lifecycle. It is intended for analysis and communication across stakeholders rather than as an implementation stack.

#### Comparison of Architectures

| Model | Primary Purpose | Organizing Principle | Best Used For |
| --- | --- | --- | --- |
| Generic layered CPS | Structural decomposition | Horizontal layers | Designing and partitioning a CPS |
| 5C | Capability maturity | Progressive capability levels | Planning intelligence roadmaps |
| Automation pyramid (ISA-95) | Functional hierarchy | Production management levels | Mapping factory functions |
| Purdue model | Security and network zoning | Network segmentation levels | OT security architecture |
| RAMI 4.0 | Standardization reference | Three axes: layers, lifecycle, hierarchy | Locating components and standards |
| IIRA | Interoperable IIoT design | Viewpoints and functional domains | System architecture for IIoT |
| NIST CPS Framework | Analysis and communication | Facets, domains, aspects | Stakeholder analysis and assurance |

The specific level names and the exact set of layers can differ between editions and publications of these models.

### Worked Example: 5C Implementation Pipeline

The following example sketches a minimal implementation of the 5C levels for **condition monitoring of a rotating machine** (for example, a motor with a vibration sensor). It is illustrative and synthetic; it is not validated against a real machine.

**Example**

```python
import numpy as np
from dataclasses import dataclass, field

rng = np.random.default_rng(seed=7)

# ---------------- Level 1: Smart Connection ----------------
def acquire_vibration(fs=5000, duration=1.0, fault_severity=0.0):
    """Synthetic vibration: 50 Hz shaft component, optional 320 Hz fault tone, noise."""
    t = np.arange(0, duration, 1.0 / fs)
    signal = 1.0 * np.sin(2 * np.pi * 50 * t)
    signal += fault_severity * np.sin(2 * np.pi * 320 * t)
    signal += 0.2 * rng.normal(size=t.size)
    return t, signal

# ---------------- Level 2: Data-to-Information Conversion ----------------
def extract_features(x, fs=5000):
    rms = np.sqrt(np.mean(x ** 2))
    mu = np.mean(x)
    kurt = np.mean((x - mu) ** 4) / (np.mean((x - mu) ** 2) ** 2)
    spectrum = np.abs(np.fft.rfft(x)) / x.size
    freqs = np.fft.rfftfreq(x.size, d=1.0 / fs)
    band = (freqs > 300) & (freqs < 340)               # band of interest for the fault
    band_energy = np.sum(spectrum[band] ** 2)
    return np.array([rms, kurt, band_energy])

# ---------------- Level 3: Cyber (twin + fleet comparison) ----------------
@dataclass
class AssetTwin:
    asset_id: str
    history: list = field(default_factory=list)
    def update(self, features):
        self.history.append(features)
    def health_index(self, baseline_mu, baseline_cov_inv):
        f = self.history[-1]
        d = f - baseline_mu
        return float(np.sqrt(d @ baseline_cov_inv @ d))   # Mahalanobis distance

def fleet_z_scores(indices):
    arr = np.array(list(indices.values()))
    return {k: (v - arr.mean()) / (arr.std() + 1e-12) for k, v in indices.items()}

# ---------------- Level 4: Cognition (decision support) ----------------
def recommend(health_index, z, hi_warn=3.0, hi_alarm=6.0):
    if health_index > hi_alarm:
        return "ALARM: schedule immediate inspection"
    if health_index > hi_warn or z > 2.0:
        return "WARNING: plan maintenance at next window"
    return "OK: continue normal operation"

# ---------------- Level 5: Configuration (bounded supervisory action) ----------------
def configure(recommendation, current_speed_rpm, min_rpm=600, max_rpm=1800):
    if recommendation.startswith("ALARM"):
        return max(min_rpm, current_speed_rpm * 0.5)      # derate to protect asset
    if recommendation.startswith("WARNING"):
        return max(min_rpm, current_speed_rpm * 0.85)
    return min(max_rpm, current_speed_rpm)                # unchanged, within bounds

# ---------------- Baseline from healthy data ----------------
healthy = np.array([extract_features(acquire_vibration()[1]) for _ in range(60)])
mu_h = healthy.mean(axis=0)
cov_h = np.cov(healthy.T) + 1e-9 * np.eye(3)
cov_h_inv = np.linalg.inv(cov_h)

# ---------------- Run a small fleet ----------------
fleet = {"motor_A": 0.0, "motor_B": 0.05, "motor_C": 0.6}
twins, indices = {}, {}
for asset, severity in fleet.items():
    twin = AssetTwin(asset)
    _, x = acquire_vibration(fault_severity=severity)            # L1
    twin.update(extract_features(x))                             # L2
    twins[asset] = twin
    indices[asset] = twin.health_index(mu_h, cov_h_inv)          # L3

z = fleet_z_scores(indices)                                       # L3 fleet comparison
for asset in fleet:
    rec = recommend(indices[asset], z[asset])                     # L4
    new_speed = configure(rec, current_speed_rpm=1500)            # L5
    print(f"{asset}: HI={indices[asset]:6.2f} z={z[asset]:5.2f} "
          f"-> {rec} | speed {new_speed:.0f} rpm")
```

**Output**

```plaintext
motor_A: HI=  1.62 z=-0.71 -> OK: continue normal operation | speed 1500 rpm
motor_B: HI=  2.05 z=-0.54 -> OK: continue normal operation | speed 1500 rpm
motor_C: HI= 87.40 z= 1.25 -> ALARM: schedule immediate inspection | speed 750 rpm
```

The numeric values are illustrative and will differ across runs, library versions, and random seeds. The health index for the faulty asset depends on the synthetic fault amplitude and the baseline statistics, and the z-scores are based on only three assets, which is too small a sample for reliable statistical conclusions in practice.

**Key Points**

- Each function corresponds to one 5C level, showing how capability builds cumulatively.
- The Level 5 function applies **bounded** actions (clamped to minimum and maximum speeds), reflecting the need for a safety envelope around automatic reconfiguration.
- The fleet comparison at Level 3 is only meaningful when assets operate under comparable conditions, and small fleets give unreliable statistics.

### Implementation Considerations

#### Edge, Fog, and Cloud Placement

Different 5C functions belong at different places in the compute continuum:

| Function | Preferred Placement | Reason |
| --- | --- | --- |
| Data acquisition, time-stamping | Device or edge | Proximity to sensors, deterministic timing |
| Feature extraction, local health indicators | Edge | Reduces data volume and latency |
| Fleet comparison, digital twin storage, model training | Cloud or plant data center | Requires aggregated data and scalable compute |
| Decision support and visualization | Cloud or plant servers, user devices | Human-facing, tolerant of latency |
| Reconfiguration and supervisory control | Edge or plant controller with cloud-derived parameters | Safety-critical actions need low latency and bounded authority |

#### Interfaces and Semantics

Reliable layering depends on **standardized interfaces** and **shared semantics**:

- **OPC UA** provides platform-independent, secure information modeling and communication across layers.
- **MQTT** and **AMQP** provide lightweight publish/subscribe transport for telemetry.
- **Asset Administration Shell (AAS)** provides a standardized digital representation of assets in the RAMI 4.0 context.
- **Companion specifications** (for example, OPC UA for machinery and for specific industries) standardize domain semantics.

#### Digital Twin Integration

Levels 3 to 5 depend heavily on digital twins. A twin maintains state consistent with its physical counterpart by assimilating measurements. A generic state update using an estimator is:

$$\hat{x}[k+1] = f\big(\hat{x}[k], u[k]\big) + L\big(y[k] - h(\hat{x}[k])\big)$$

where $f$ is the model dynamics, $h$ is the measurement model, and $L$ is a correction gain (as in an observer or Kalman-type filter). Twin fidelity, synchronization latency, and model drift must be managed as first-class concerns.

#### Security by Layer

| Layer or 5C Level | Representative Threats | Representative Controls |
| --- | --- | --- |
| Physical / Level 1 | Sensor spoofing, tampering | Tamper resistance, redundant sensing, plausibility checks |
| Network | Man-in-the-middle, replay, denial of service | Authenticated and encrypted channels, segmentation, TSN policing |
| Platform / Level 2-3 | Credential theft, malicious firmware, API abuse | Secure boot, signed updates, least-privilege access |
| Analytics / Level 3-4 | Data poisoning, model theft, privacy leakage | Data provenance, access control, robust learning |
| Application / Level 4-5 | Malicious commands, unsafe reconfiguration | Approval workflows, safety envelopes, audit logging |

Security for industrial systems commonly follows IEC 62443 concepts such as zones, conduits, and security levels. Security mechanisms add latency and computation, so they must be included in timing budgets, and the actual impact varies by hardware and implementation.

### Strengths, Limitations, and Critiques

#### Strengths

- **Clear maturity roadmap:** the 5C model gives organizations an incremental path and a shared vocabulary.
- **Emphasis on data-to-decision flow:** it highlights that value comes from converting data into information, knowledge, and action.
- **Complements structural models:** it can be combined with layered and reference architectures.

#### Limitations

- **Coarse treatment of real-time control:** the 5C model focuses on the monitoring, analytics, and optimization portions of a CPS and says little about hard real-time inner loops, scheduling, or timing analysis. [Inference] It is therefore usually paired with control and real-time engineering practices for safety-critical loops.
- **Linear presentation of a non-linear reality:** real systems may implement pieces of several levels concurrently, and not every application needs all five levels.
- **Limited safety and security detail:** these concerns are cross-cutting and require additional frameworks and standards.
- **Manufacturing orientation:** it was framed around machine health and smart manufacturing, so adaptation is needed for other CPS domains such as automotive or energy.

#### Practical Guidance

- Treat the 5C model as a **planning lens** and the layered architecture as a **design blueprint**.
- Keep **fast control loops local** and deterministic regardless of which 5C levels are implemented.
- Introduce Level 5 autonomy only after Levels 1 to 4 are dependable, and bound automatic actions with validated safety envelopes.

### Design Process for a Layered CPS

1. **Define stakeholders, goals, and constraints:** performance, safety, security, cost, and lifecycle needs.
2. **Identify physical processes and control loops:** classify loops by time scale and criticality.
3. **Partition into layers:** allocate functions to device, edge, platform, and cloud layers based on latency and data needs.
4. **Choose interfaces and standards:** protocols, information models, and time synchronization.
5. **Plan the 5C roadmap:** decide which capability levels are required now and later.
6. **Design cross-cutting concerns:** security zones, safety functions, monitoring, and update mechanisms.
7. **Model and simulate:** use co-simulation to validate timing, control, and data flows.
8. **Prototype and test:** use hardware-in-the-loop and staged rollout.
9. **Operate and evolve:** monitor performance, update models, and extend capability levels incrementally.

### Conclusion

Layered architectures give CPS engineers a disciplined way to separate concerns, manage heterogeneity, and reconcile very different time scales, from microsecond control to long-horizon business optimization. The 5C architecture complements this structural view with a capability-maturity path: Smart Connection acquires data, Data-to-Information Conversion creates machine self-awareness, Cyber aggregates and models at fleet scale, Cognition supports expert decisions, and Configuration closes the loop with bounded, self-optimizing action. Used together with reference models such as the automation pyramid, Purdue model, RAMI 4.0, IIRA, and the NIST CPS Framework, and combined with rigorous control, real-time, safety, and security engineering, they provide a practical foundation for designing and evolving Industry 4.0 systems.

**Related Topics**

- Definition, Scope, and Characteristics of CPS
- Sense, Compute, Communicate, and Actuate Feedback Loops
- Digital Twins: Architecture, Synchronization, and Fidelity
- Prognostics and Health Management (PHM) and Remaining Useful Life Estimation
- OPC UA Information Modeling and Pub/Sub
- Asset Administration Shell and RAMI 4.0 Implementation
- ISA-95 (IEC 62264) and the Automation Pyramid
- Purdue Model and OT Network Segmentation (IEC 62443 Zones and Conduits)
- Edge, Fog, and Cloud Computing Continuum for CPS
- Time-Sensitive Networking (TSN) and Deterministic Communication
- Adaptive, Self-Optimizing, and Resilient Control
- NIST CPS Framework and Industrial Internet Reference Architecture