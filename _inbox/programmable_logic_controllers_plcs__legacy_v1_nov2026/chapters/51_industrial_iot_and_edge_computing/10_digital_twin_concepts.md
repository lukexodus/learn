## Digital Twin Concepts


### Overview

A **digital twin** is a digital representation of a physical asset, process, or system. It is kept synchronized with its physical counterpart through data flows and is used to monitor, understand, predict, and optimize that counterpart. ISO 23247 (the digital twin framework for manufacturing) uses the term *observable manufacturing element* (OME) for the physical thing being represented. The twin is more than a 3D model or a dashboard: it combines a **data model** (what the asset is and how it is structured), a **behavioral model** (how it responds to inputs), and a **live data connection** (what state it is in now).

A **Programmable Logic Controller (PLC)** is a deterministic industrial controller that scans inputs, executes logic in a fixed cyclic task, and drives outputs. In a twin architecture the PLC is the primary data source (machine state, I/O, drive data, step timings). It is also the system that retains control authority, because the twin never replaces its deterministic logic. An **edge node** (industrial PC, gateway, or container host) sits next to the PLC and runs heavier software such as simulation and analytics. **Industrial IoT (IIoT)** connects these layers to enterprise and cloud platforms.

**Key Points**

- A twin is defined by its **purpose**. "A twin of what, to answer which question?" must be settled before modeling. A twin for operator training, one for predictive maintenance, and one for virtual commissioning differ in fidelity, update rate, and data requirements.
- The common taxonomy distinguishes a **digital model** (manual data exchange), a **digital shadow** (automatic physical-to-digital flow only), and a **digital twin** (automatic flow in both directions). Many systems marketed as twins are shadows.
- Fidelity is not "as high as possible". Each added detail costs modeling effort, compute, validation work, and data. Use the lowest fidelity that answers the question reliably.
- The PLC keeps deterministic authority. Anything the twin sends back (setpoints, parameters, recommendations) passes through a PLC-side guard (limits, rate limits, watchdog, fallback). Safety functions never depend on a twin.
- Synchronization quality (timestamps at the source, latency, data quality flags, operating-state context) determines whether the twin can be trusted. A beautiful model fed with stale or misaligned data is wrong.
- A twin must be **validated** against the real asset and **re-validated** over time, because the asset wears, is repaired, and is reconfigured. Twin drift is a lifecycle problem, not a one-time commissioning task.
- Virtual commissioning (running the real PLC program against a simulated plant) is typically the highest-return first twin application for PLC engineers.

### Definitions and Taxonomy

#### Model, Shadow, and Twin

The widely cited taxonomy classifies by the degree of automation of the data flow in each direction:

| Category | Physical to digital | Digital to physical | Typical example |
| --- | --- | --- | --- |
| Digital model | Manual | Manual | Offline simulation or CAD model, updated by hand |
| Digital shadow | Automatic | Manual | Live read-only mirror of machine state, decisions made by people |
| Digital twin | Automatic | Automatic | Live model that also feeds guarded setpoints or parameters back |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 350" width="900" height="350" role="img" aria-labelledby="tax-title">
<title id="tax-title">Digital Model, Shadow, and Twin Data Flows (svg_diagram)</title>
<rect x="0" y="0" width="900" height="350" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Digital Model, Shadow, and Twin Data Flows (svg_diagram)</text>

<text x="20" y="85" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Digital Model</text>

<rect x="200" y="45" width="170" height="70" rx="6" fill="`#e6f0fa`" stroke="`#1f5fa8`" />

<text x="285" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Physical asset</text>

<rect x="530" y="45" width="170" height="70" rx="6" fill="`#fff4e0`" stroke="`#e08a00`" />

<text x="615" y="85" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Digital object</text>

<line x1="372" y1="67" x2="528" y2="67" stroke="`#555555`" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#taxarr)" />

<text x="450" y="61" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">manual transfer</text>

<line x1="528" y1="95" x2="372" y2="95" stroke="`#555555`" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#taxarr)" />

<text x="450" y="109" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">manual transfer</text>

<text x="715" y="85" font-family="sans-serif" font-size="11" fill="`#111111`">Offline simulation model</text>

<text x="20" y="170" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Digital Shadow</text>

<rect x="200" y="130" width="170" height="70" rx="6" fill="`#e6f0fa`" stroke="`#1f5fa8`" />

<text x="285" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Physical asset</text>

<rect x="530" y="130" width="170" height="70" rx="6" fill="`#fff4e0`" stroke="`#e08a00`" />

<text x="615" y="170" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Digital object</text>

<line x1="372" y1="152" x2="528" y2="152" stroke="`#2e7d32`" stroke-width="2.5" marker-end="url(#taxarr)" />

<text x="450" y="146" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">automatic data flow</text>

<line x1="528" y1="180" x2="372" y2="180" stroke="`#555555`" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#taxarr)" />

<text x="450" y="194" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">manual decisions</text>

<text x="715" y="170" font-family="sans-serif" font-size="11" fill="`#111111`">Live read-only mirror</text>

<text x="20" y="255" font-family="sans-serif" font-size="14" font-weight="bold" fill="`#111111`">Digital Twin</text>

<rect x="200" y="215" width="170" height="70" rx="6" fill="`#e6f0fa`" stroke="`#1f5fa8`" />

<text x="285" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Physical asset</text>

<rect x="530" y="215" width="170" height="70" rx="6" fill="`#fff4e0`" stroke="`#e08a00`" />

<text x="615" y="255" text-anchor="middle" font-family="sans-serif" font-size="13" fill="`#111111`">Digital object</text>

<line x1="372" y1="237" x2="528" y2="237" stroke="`#2e7d32`" stroke-width="2.5" marker-end="url(#taxarr)" />

<text x="450" y="231" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">automatic data flow</text>

<line x1="528" y1="265" x2="372" y2="265" stroke="`#2e7d32`" stroke-width="2.5" marker-end="url(#taxarr)" />

<text x="450" y="279" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#111111`">guarded write-back</text>

<text x="715" y="248" font-family="sans-serif" font-size="11" fill="`#111111`">Live sync plus</text>

<text x="715" y="263" font-family="sans-serif" font-size="11" fill="`#111111`">guarded write-back</text>

<text x="450" y="325" text-anchor="middle" font-family="sans-serif" font-size="12" fill="`#111111`">Dashed = manual, solid green = automatic. Write-back to a PLC always passes through a PLC-side guard.</text>

</svg>

#### Twin versus Related Concepts

| Concept | What it is | What it lacks relative to a twin |
| --- | --- | --- |
| Simulation model | Behavioral model run offline for an assumed scenario | Live connection to one specific, real asset instance |
| SCADA / HMI | Real-time visualization and supervisory control of current state | Predictive behavior model, what-if capability, asset-instance history as a structured model |
| Historian | Time-series storage of past measurements | Structure, behavior, and forward prediction |
| CAD / BIM / PLM model | Geometry and design data | Operational state and dynamics |
| Condition monitoring system | Feature extraction and alarms from sensor data | Often no behavioral model or what-if capability, though it can be one component of a twin |
| Digital thread | Linked data across the product or asset lifecycle | The executable model of behavior |

### Capability Maturity Levels

A twin typically grows through levels. Each level adds value and adds validation burden.

| Level | Capability | Question answered | Typical technique |
| --- | --- | --- | --- |
| 1. Descriptive | Mirror current state and structure | What is happening now? | Data model, live tags, 3D or schematic views |
| 2. Diagnostic | Explain deviations | Why is it deviating? | Residuals between model and measurement, fault classification |
| 3. Predictive | Forecast future state or remaining life | What will happen? | Simulation, state estimation, degradation models |
| 4. Prescriptive | Recommend actions | What should we do? | Optimization on the model, what-if analysis |
| 5. Autonomous | Execute actions under guard | Act on my behalf within limits | Guarded supervisory write-back, closed-loop adaptation |

[Inference: level names and counts vary between vendors and consortia, so treat this as a conceptual ladder rather than a standardized scale.]

### Scope and Lifecycle Phases

**Twin scope** (granularity):

| Scope | Example | Typical model |
| --- | --- | --- |
| Component twin | A motor, valve, bearing, or sensor | Physics or data-driven degradation model |
| Asset twin | A pump skid or a robot cell | Composition of component twins, behavior model |
| System / line twin | A packaging line with conveyors and buffers | Discrete-event simulation, flow model |
| Process twin | A reactor, a dryer, or a furnace | First-principles or hybrid dynamic model |
| Plant / enterprise twin | Multiple lines and utilities | Aggregated models, scheduling and energy optimization |

**Lifecycle phases** where a twin delivers value:

| Phase | Twin role |
| --- | --- |
| Design | Concept validation, layout and throughput studies |
| Engineering and build | Virtual commissioning of PLC code, interface testing |
| Commissioning | Parameter validation, baseline capture |
| Operation | Monitoring, diagnostics, prediction, optimization, operator training |
| Maintenance and modification | Impact analysis for changes, spare-part planning, retrofit testing |
| Decommissioning | Knowledge retention, reuse of models in successor assets |

Twins are most effective when they persist through phases, so the engineering model becomes the operational model. In practice, models are often rebuilt for each phase because tools and data formats differ.

### Reference Architecture

#### ISO 23247 Entities

ISO 23247 (parts covering overview, reference architecture, digital representation, and information exchange) describes a manufacturing twin framework with these functional entities:

- **Observable manufacturing element (OME) domain:** the physical equipment, processes, and personnel being represented.
- **Data collection and device control entity:** acquires data from the OME and can send control commands to it.
- **Core entity:** hosts the twin itself, including model, synchronization, simulation, analytics, and service management.
- **User entity:** human or application consumers of twin services.
- **Cross-system entity:** shared services across systems (data translation, security, interoperability).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" role="img" aria-labelledby="dtarch-title">
<title id="dtarch-title">Digital Twin Layered Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="340" fill="#ffffff" stroke="#999999" />
<text x="450" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111111">Digital Twin Layered Architecture (svg_diagram)</text>
<rect x="10" y="45" width="160" height="195" rx="6" fill="#e6f0fa" stroke="#1f5fa8" />
<text x="90" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Physical Asset</text>
<text x="20" y="96" font-family="sans-serif" font-size="11" fill="#111111">Machines, drives, valves</text>
<text x="20" y="120" font-family="sans-serif" font-size="11" fill="#111111">Sensors and I/O</text>
<text x="20" y="144" font-family="sans-serif" font-size="11" fill="#111111">Operating state</text>
<text x="20" y="168" font-family="sans-serif" font-size="11" fill="#111111">Maintenance events</text>
<text x="20" y="192" font-family="sans-serif" font-size="11" fill="#111111">Product / recipe context</text>
<rect x="190" y="45" width="160" height="195" rx="6" fill="#e9f6e9" stroke="#2e7d32" />
<text x="270" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">PLC</text>
<text x="200" y="96" font-family="sans-serif" font-size="11" fill="#111111">Deterministic control</text>
<text x="200" y="120" font-family="sans-serif" font-size="11" fill="#111111">State and context tags</text>
<text x="200" y="144" font-family="sans-serif" font-size="11" fill="#111111">Input validation</text>
<text x="200" y="168" font-family="sans-serif" font-size="11" fill="#111111">Advisory guard, fallback</text>
<text x="200" y="192" font-family="sans-serif" font-size="11" fill="#111111">OPC UA server</text>
<rect x="370" y="45" width="160" height="195" rx="6" fill="#fff4e0" stroke="#e08a00" />
<text x="450" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Edge Node</text>
<text x="380" y="96" font-family="sans-serif" font-size="11" fill="#111111">Protocol adapters</text>
<text x="380" y="120" font-family="sans-serif" font-size="11" fill="#111111">Time alignment, buffering</text>
<text x="380" y="144" font-family="sans-serif" font-size="11" fill="#111111">Local model / observer</text>
<text x="380" y="168" font-family="sans-serif" font-size="11" fill="#111111">Event capture</text>
<text x="380" y="192" font-family="sans-serif" font-size="11" fill="#111111">Store and forward</text>
<rect x="550" y="45" width="160" height="195" rx="6" fill="#f3e8fa" stroke="#7b3fa0" />
<text x="630" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Twin Platform</text>
<text x="560" y="96" font-family="sans-serif" font-size="11" fill="#111111">Twin graph and metadata</text>
<text x="560" y="120" font-family="sans-serif" font-size="11" fill="#111111">Time-series store</text>
<text x="560" y="144" font-family="sans-serif" font-size="11" fill="#111111">Simulation / ML engine</text>
<text x="560" y="168" font-family="sans-serif" font-size="11" fill="#111111">Model registry, versions</text>
<text x="560" y="192" font-family="sans-serif" font-size="11" fill="#111111">APIs and event streams</text>
<rect x="730" y="45" width="160" height="195" rx="6" fill="#fdeaea" stroke="#b03030" />
<text x="810" y="68" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#111111">Applications</text>
<text x="740" y="96" font-family="sans-serif" font-size="11" fill="#111111">Dashboards, 3D views</text>
<text x="740" y="120" font-family="sans-serif" font-size="11" fill="#111111">What-if and optimization</text>
<text x="740" y="144" font-family="sans-serif" font-size="11" fill="#111111">Maintenance (CMMS)</text>
<text x="740" y="168" font-family="sans-serif" font-size="11" fill="#111111">Operator training</text>
<text x="740" y="192" font-family="sans-serif" font-size="11" fill="#111111">Virtual commissioning</text>
<line x1="170" y1="150" x2="190" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#dtarr)" marker-end="url(#dtarr)" />
<line x1="350" y1="150" x2="370" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#dtarr)" marker-end="url(#dtarr)" />
<line x1="530" y1="150" x2="550" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#dtarr)" marker-end="url(#dtarr)" />
<line x1="710" y1="150" x2="730" y2="150" stroke="#333333" stroke-width="2" marker-start="url(#dtarr)" marker-end="url(#dtarr)" />

<text x="90" y="262" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">I/O, fieldbus</text>

<text x="270" y="262" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">OPC UA / vendor API</text>

<text x="450" y="262" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">MQTT / AMQP / HTTPS</text>

<text x="630" y="262" text-anchor="middle" font-family="sans-serif" font-size="10" fill="`#111111`">REST / events / SDK</text>

<rect x="10" y="280" width="880" height="42" rx="6" fill="#f4f4f4" stroke="#777777" />
<text x="450" y="298" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">Cross-cutting: security (IEC 62443), time synchronization, identity and access, versioning, data quality</text>
<text x="450" y="314" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Control authority stays in the PLC. Write-back passes through the PLC advisory guard.</text>
</svg>

#### Workload Allocation

| Function | PLC | Edge | Platform / cloud |
| --- | --- | --- | --- |
| Deterministic control and protection | Yes | No | No |
| State and context tagging (running, recipe, product) | Yes | Optional | No |
| Input validity and range checks | Yes | Yes | Optional |
| Simple observers and soft-sensor models | Yes (small, fixed cost) | Yes | Optional |
| Dynamic simulation, state estimation, what-if | Rare | Yes | Yes |
| 3D visualization, scenario management | No | Optional | Yes |
| Long-term history, fleet comparison, model training | No | Optional | Yes |
| Work-order and planning integration | No | No | Yes |

### Information Modeling

A twin must be **semantically described**, so that software can discover what an asset is, what it measures, what units are used, and how its parts relate.

#### Modeling Approaches and Standards

| Approach | Description | Notes |
| --- | --- | --- |
| **Asset Administration Shell (AAS)** | Standardized digital representation of an asset (IEC 63278 series, developed by the Industrial Digital Twin Association and the Platform Industrie 4.0 community). An AAS holds an asset identity and a set of **submodels** (for example digital nameplate, technical data, operational data). | Strong for asset identity and cross-vendor data exchange. Submodel templates exist for common cases. |
| **OPC UA information models** | Typed address space with objects, variables, methods, and companion specifications (for example for machinery and for specific industries). | Natural choice for live PLC-to-edge data. Models are defined by NodeSets. |
| **DTDL (Digital Twins Definition Language)** | JSON-LD-based language defining twin interfaces with properties, telemetry, commands, relationships, and components. Used by Azure Digital Twins. | Graph-oriented. Check the current version of the language and platform before adoption. |
| **Eclipse Ditto "Thing" model** | Open-source framework representing devices as things with features, plus APIs for synchronization and messaging. | Lightweight, REST and messaging oriented. |
| **AutomationML (IEC 62714)** | XML-based exchange format for plant engineering data (topology, geometry, kinematics, logic). | Useful for engineering-data hand-over to simulation. |
| **Ontologies and semantic graphs** | RDF/OWL-based or property-graph models for relationships and reasoning. | Powerful but heavier to maintain. |

#### Simplified Asset Administration Shell Structure

The following tree is a conceptual sketch. The normative serialization and exact element names come from the AAS metamodel specification and the published submodel templates.

```text
AssetAdministrationShell: Pump01
  assetInformation
    globalAssetId: urn:example:plantA:asset:pump01
    assetKind: Instance
  submodels
    DigitalNameplate        (manufacturer, model, serial number, year)
    TechnicalData           (rated flow, rated head, rated power)
    OperationalData         (live values via OPC UA or MQTT references)
      vibrationRms_mms
      bearingTemp_C
      motorCurrent_A
    MaintenanceHistory      (events, parts replaced, calibration dates)
    SimulationModels        (reference to FMU or other model file, version, validity range)
```

#### Example: DTDL Interface

```json
{
  "@context": "dtmi:dtdl:context;2",
  "@id": "dtmi:example:plant:Pump;1",
  "@type": "Interface",
  "displayName": "Pump",
  "contents": [
    { "@type": "Property", "name": "assetId", "schema": "string" },
    { "@type": "Property", "name": "ratedFlow_m3h", "schema": "double" },
    { "@type": "Telemetry", "name": "vibrationRms_mms", "schema": "double" },
    { "@type": "Telemetry", "name": "motorCurrent_A", "schema": "double" },
    { "@type": "Property", "name": "healthIndex", "schema": "double", "writable": false },
    { "@type": "Relationship", "name": "feeds", "target": "dtmi:example:plant:Tank;1" }
  ]
}
```

#### Data Semantics Checklist

- **Identity:** a stable, globally unique asset ID that survives PLC replacement and renaming.
- **Hierarchy:** align with an enterprise hierarchy (site, area, line, cell, asset), for example the ISA-95 equipment hierarchy.
- **Units and scaling:** every value carries engineering units and range metadata.
- **Quality and timestamp:** every value carries a source timestamp and a quality flag (good, uncertain, bad).
- **Context:** operating mode, recipe or product, configuration version, and calibration state.
- **Unified Namespace (UNS) pattern:** a single, hierarchically organized MQTT namespace in which assets publish their current state, often implemented with Sparkplug B. It gives every consumer one consistent view of the plant.
- **Versioning:** model definitions, interface versions, and PLC program versions are recorded, so data can be interpreted historically.

### Modeling Approaches

| Model type | Basis | Strengths | Limitations | Typical use |
| --- | --- | --- | --- | --- |
| Physics-based (first-principles) | Differential and algebraic equations from physical laws | Extrapolates, interpretable, needs little data | Needs parameters, effort to build, simplifications | Thermal, hydraulic, mechanical, electrical dynamics |
| Data-driven | Regression, neural networks, time-series models fitted to measurements | Captures effects that are hard to model | Poor extrapolation, needs representative data | Soft sensors, degradation, surrogates |
| Hybrid (grey-box) | Physics baseline plus learned residual or learned parameters | Better generalization with limited data | More complex to build and validate | Process optimization |
| Discrete-event | Queues, resources, and state machines | Throughput, buffers, scheduling | Not suited to continuous dynamics | Line and logistics twins |
| Agent-based | Interacting autonomous entities | Complex logistics, human behavior | Calibration is difficult | AGV fleets, warehouse flows |
| Geometric / kinematic (3D) | CAD, kinematics, collision | Visualization, reachability, collision checks | No process dynamics unless coupled | Robot cells, layout, operator views |
| Behavioral (control-logic) | State machines and I/O response of devices | Exercises PLC code realistically | Needs accurate I/O timing | Virtual commissioning |

**Co-simulation.** Complex twins combine models from different tools. The **Functional Mock-up Interface (FMI)** is a tool-independent standard for exchanging and co-simulating dynamic models as **Functional Mock-up Units (FMUs)**. A master algorithm steps each FMU and exchanges variables at communication points.

#### Worked Model: Thermal Process

For a heated chamber with thermal capacitance $C$ (J/K), thermal resistance to ambient $R$ (K/W), heater power $P$ (W), and ambient temperature $T_{amb}$:

$$C\frac{dT}{dt}=P-\frac{T-T_{amb}}{R}$$

The time constant is $\tau=RC$ and the steady-state temperature is $T_{eq}=T_{amb}+PR$. For constant $P$ the solution is:

$$T(t)=T_{eq}-(T_{eq}-T_0)\,e^{-t/\tau}$$

The time to reach a target $T_{tgt}<T_{eq}$ follows directly:

$$t_{tgt}=\tau\ln\frac{T_{eq}-T_0}{T_{eq}-T_{tgt}}$$

For simulation with step $\Delta t$, the explicit Euler update is:

$$T_{k+1}=T_k+\frac{\Delta t}{C}\left(P_k-\frac{T_k-T_{amb}}{R}\right)$$

This is stable for $\Delta t<2\tau$ and accurate when $\Delta t\ll\tau$. A common practical choice is $\Delta t\le\tau/10$ [Inference: a heuristic, to be checked against the accuracy needed].

#### State Estimation (Kalman Filter)

A twin often needs the *best estimate of the current state* from a noisy measurement and an imperfect model. For a linear model $x_{k+1}=Ax_k+Bu_k+w_k$ with measurement $z_k=Hx_k+v_k$, process noise covariance $Q$, and measurement noise covariance $R_n$, the Kalman filter alternates:

$$\hat{x}_{k|k-1}=A\hat{x}_{k-1|k-1}+Bu_{k-1},\qquad P_{k|k-1}=AP_{k-1|k-1}A^\top+Q$$



$$K_k=P_{k|k-1}H^\top\left(HP_{k|k-1}H^\top+R_n\right)^{-1}$$



$$\hat{x}_{k|k}=\hat{x}_{k|k-1}+K_k\left(z_k-H\hat{x}_{k|k-1}\right),\qquad P_{k|k}=(I-K_kH)P_{k|k-1}$$

The innovation $\nu_k=z_k-H\hat{x}_{k|k-1}$ is a built-in consistency signal. The normalized innovation squared $\nu_k^\top S_k^{-1}\nu_k$, with $S_k=HP_{k|k-1}H^\top+R_n$, follows a chi-square distribution when the model is consistent. For nonlinear models, extended or unscented variants are used.

### Synchronization

Synchronization keeps the twin's state aligned with the asset. Its quality is defined by timing, completeness, and context.

#### Timing Metrics

$$\Delta t_{stale}=t_{now}-t_{acq}$$

where $t_{acq}$ is the **acquisition time at the source**, not the time the PLC or edge read it. The end-to-end delay is the sum of its stages:

$$T_{sync}=T_{acq}+T_{PLC}+T_{tx}+T_{edge}+T_{ingest}+T_{model}$$

For the twin to track a signal with dominant bandwidth $f_{bw}$, the update rate must satisfy $f_{update}>2f_{bw}$ at minimum, and practical designs use several times that [Inference: a commonly used rule of thumb is 5 to 10 times the bandwidth of interest]. A thermal process with $\tau$ in minutes needs updates every few seconds. A drive or motion twin may need milliseconds.

#### Synchronization Strategies

| Strategy | Mechanism | Advantage | Disadvantage |
| --- | --- | --- | --- |
| Periodic polling | Read tags at a fixed interval | Simple, predictable load | Wastes bandwidth, can miss events |
| Subscription with deadband | Server notifies on change beyond a threshold | Efficient | Needs heartbeat to distinguish "unchanged" from "disconnected" |
| Event-triggered snapshots | PLC publishes a consistent snapshot on state change or alarm | Captures context at the right moment | Needs PLC-side logic |
| Time-stamped batch upload | Edge buffers and forwards | Tolerates network gaps | Delayed visibility |
| Model-assisted interpolation | Twin fills gaps with its own prediction | Smooth state between updates | Hides data loss unless flagged |

#### Snapshot Consistency

Values that belong together (for example level, inflow, valve position, and machine state) should be captured in **one PLC scan** into a single structure with a sequence number, so the twin never combines values from different instants.

```mermaid
sequenceDiagram
    participant PLC as PLC
    participant EDGE as Edge Node
    participant TWIN as Twin Platform
    participant APP as Application
    PLC->>EDGE: Snapshot (seq, source timestamp, values, quality)
    EDGE->>EDGE: Validate, align time, buffer
    EDGE->>TWIN: Publish features and state
    TWIN->>TWIN: Update state estimate, compare with model prediction
    TWIN->>TWIN: Residual within tolerance?
    TWIN-->>APP: Health, forecast, alerts
    APP->>TWIN: What-if request (new setpoint or load)
    TWIN->>TWIN: Run scenario on a model copy
    TWIN-->>APP: Predicted outcome and uncertainty
    APP->>TWIN: Approve recommendation
    TWIN->>EDGE: Advisory setpoint with heartbeat and validity flag
    EDGE->>PLC: Write advisory tags
    PLC->>PLC: Guard: clamp, rate limit, watchdog, operator enable
    PLC-->>EDGE: Applied setpoint and guard status
```

**Example**

A synchronization message published by the edge node (plain JSON for illustration):

```json
{
  "asset": "plantA/line1/tank01",
  "seq": 184223,
  "ts_acq": "2026-11-17T08:15:30.250Z",
  "ts_pub": "2026-11-17T08:15:30.410Z",
  "context": {"mode": "auto", "steady": true, "recipe": "R-204", "fw": "2.4.1"},
  "values": {
    "level_m":   {"v": 2.314, "q": "good"},
    "valve_pct": {"v": 55.0,  "q": "good"},
    "inflow_m3s":{"v": 0.0055,"q": "uncertain"}
  },
  "model": {"id": "tank-ode", "version": "1.3.0"}
}
```

The gap between `ts_pub` and `ts_acq` gives the staleness. The `seq` lets the twin detect lost or duplicated messages. The `model.version` links data to the model release.

### Fidelity, Validation, and Uncertainty

#### Fidelity Dimensions

| Dimension | Question |
| --- | --- |
| Structural | Are the components, topology, and parameters represented? |
| Behavioral | Does the model reproduce dynamics, nonlinearities, and delays? |
| Temporal | Is the time resolution adequate, and does the model run faster than real time when prediction is needed? |
| Contextual | Does it capture operating modes, product variants, and environment? |
| Instance-specific | Is it calibrated to *this* machine, not a generic one? |

#### Verification and Validation

- **Verification:** is the model implemented correctly (code and numerics match the intended equations)? Test with analytical solutions, unit tests, and convergence studies.
- **Validation:** does the model represent the real asset for the intended use? Compare against measurements not used for calibration, across the operating range.
- **Uncertainty quantification:** report prediction intervals, not single numbers.

#### Validation Metrics

For measurements $y_i$ and model predictions $\hat{y}_i$:

$$\text{RMSE}=\sqrt{\frac{1}{N}\sum_{i=1}^{N}(y_i-\hat{y}_i)^2},\qquad \text{NRMSE}=\frac{\text{RMSE}}{y_{max}-y_{min}}$$



$$\text{Fit}=100\left(1-\frac{\lVert y-\hat{y}\rVert_2}{\lVert y-\bar{y}\rVert_2}\right)$$

Compare the error against the **sensor uncertainty**. An error smaller than the measurement uncertainty cannot be demonstrated. Define acceptance criteria *before* validation (for example, NRMSE below a stated percentage across a defined set of operating points).

**Residual-based drift detection.** The residual $r_k=y_k-\hat{y}_k$ on healthy data defines a baseline spread $\sigma_r$. A persistent excursion, such as $|r_k|>4\sigma_r$ for a set number of consecutive samples, signals that the asset has changed (wear, fouling, a fault) or that the model is no longer valid. Distinguishing the two requires additional information such as maintenance records or diagnostics.

#### Calibration and Parameter Identification

Parameters such as $C$ and $R$ are estimated by fitting the model to step-test or operational data. For parameters that enter the model linearly, ordinary least squares applies:

$$\hat{\theta}=\arg\min_\theta\sum_k\left(y_k-\phi_k^\top\theta\right)^2$$

Recursive least squares with a forgetting factor tracks slowly changing parameters. Identification needs **excitation**: data collected at constant steady state cannot reveal dynamics. Data from a closed loop can mislead if the controller correlates inputs with disturbances, so use designed step or PRBS tests where permitted.

### Virtual Commissioning

**Virtual commissioning (VC)** tests the real PLC program against a simulated plant before the machine exists or before changes reach the site. It is often the most accessible twin use case for automation engineers.

| Mode | PLC side | Plant side | Fidelity of timing | Typical use |
| --- | --- | --- | --- | --- |
| Model-in-the-loop (MIL) | Control logic as a model | Plant model | Low | Early concept and control design |
| Software-in-the-loop (SIL) | PLC runtime emulation or soft PLC running the actual program | Plant model | Medium, since emulator timing differs from hardware | Logic, sequence, and interlock testing |
| Hardware-in-the-loop (HIL) | Real PLC hardware | Plant model with I/O simulation hardware or a fieldbus emulation | Higher | Final checks of I/O mapping, timing, and communication |

Benefits include earlier error detection, safer testing of abnormal scenarios (faults, overflows, sensor failures), parallel work by mechanical, electrical, and software teams, and training before the plant is available. [Unverified: quantified savings reported in literature (for example, reductions in commissioning time) depend on the project and are not guaranteed.]

**Plant model content for VC:**

- I/O behavior: sensors with delay, noise, and failure injection, actuators with lag, travel limits, and end-position switches.
- Process dynamics at the needed fidelity (tank levels, temperatures, flows).
- Mechanical behavior: conveyor transport, product tracking, collisions.
- Failure and fault cases: stuck valves, broken wires (out-of-range mA), power loss, air loss.

```mermaid
flowchart TD
    A[Define test goals and I/O list] --> B[Build or import plant model]
    B --> C[Map simulated signals to PLC I/O tags]
    C --> D[Run PLC program in SIL]
    D --> E{Sequences, interlocks, alarms pass?}
    E -- No --> F[Fix PLC code or plant model]
    F --> D
    E -- Yes --> G[Inject faults and abnormal scenarios]
    G --> H{Safe and recoverable behavior?}
    H -- No --> F
    H -- Yes --> I[HIL test on target PLC and fieldbus]
    I --> J[Document results, freeze versions]
    J --> K[Site commissioning with measured parameters]
    K --> L[Update model from as-built data]
```

Always re-validate on the real machine. A simulated plant that is too forgiving can let wrong PLC logic pass, and emulator timing may hide scan-time problems [Inference: depends on platform and emulator].

### PLC-Side Implementation

The IEC 61131-3 Structured Text examples show three patterns: a plant model for software-in-the-loop testing, a synchronized snapshot for the twin, and a monitor that checks twin health. Function availability, time and date types, and task timing differ between platforms, so verify each block on the target controller.

#### Plant Model for Software-in-the-Loop

This block simulates a tank with an inflow valve (first-order lag) and a gravity outlet $q_{out}=k\sqrt{h}$, producing a simulated 4-20 mA level signal. The area, valve gain, and outlet coefficient are example values.

```iecst
FUNCTION_BLOCK FB_TankPlantModel
VAR_INPUT
    bEnable       : BOOL;               // TRUE = run the simulation
    bReset        : BOOL;               // reinitialize states
    rValveCmd_pct : REAL;               // 0..100, output of the PLC program under test
    rDt_s         : REAL := 0.01;       // integration step, equal to the task period
END_VAR
VAR_OUTPUT
    rLevel_m      : REAL;
    rLevel_mA     : REAL;               // simulated 4-20 mA transmitter
    bOverflow     : BOOL;
END_VAR
VAR CONSTANT
    cArea_m2      : REAL := 0.5;
    cKOut         : REAL := 0.005;      // q_out = k * sqrt(h), k in m^2.5/s
    cQmax_m3s     : REAL := 0.01;       // inflow at 100 % valve
    cTauValve_s   : REAL := 2.0;
    cHmax_m       : REAL := 5.0;
    cSpan_m       : REAL := 4.0;        // transmitter span 0..4 m
END_VAR
VAR
    rValvePos     : REAL;               // 0..1 after actuator lag
    rQin          : REAL;
    rQout         : REAL;
END_VAR

IF bReset THEN
    rLevel_m := 0.0;
    rValvePos := 0.0;
    bOverflow := FALSE;
ELSIF bEnable THEN
    // Valve actuator: first-order lag toward the commanded position
    rValvePos := rValvePos + rDt_s / cTauValve_s
                 * (LIMIT(0.0, rValveCmd_pct, 100.0) / 100.0 - rValvePos);
    rQin  := rValvePos * cQmax_m3s;
    rQout := cKOut * SQRT(MAX(rLevel_m, 0.0));

    // Explicit Euler integration of A * dh/dt = q_in - q_out
    rLevel_m := rLevel_m + rDt_s * (rQin - rQout) / cArea_m2;

    IF rLevel_m > cHmax_m THEN
        rLevel_m := cHmax_m;
        bOverflow := TRUE;
    END_IF
    IF rLevel_m < 0.0 THEN
        rLevel_m := 0.0;
    END_IF
END_IF

// Transmitter model, clamped to a typical over/under-range window
rLevel_mA := LIMIT(3.8, 4.0 + 16.0 * rLevel_m / cSpan_m, 20.5);
```

In a SIL setup the output `rLevel_mA` is mapped to the PLC's analog input tag and the valve command is read from the PLC's analog output tag. Run this block in its own task at the chosen step time. Extend it with noise, sensor faults, and actuator failures to test the PLC's diagnostics.

#### Synchronized Snapshot for the Twin

```iecst
TYPE ST_TwinTag :
STRUCT
    rValue   : REAL;
    nQuality : BYTE;        // 0 good, 1 uncertain, 2 bad
END_STRUCT
END_TYPE

TYPE ST_TwinSnapshot :
STRUCT
    nSeq          : UDINT;    // incremented per snapshot, detects loss or duplicates
    dtTimestamp   : DT;       // acquisition time (source and resolution are platform-specific)
    nMachineState : INT;      // 0 stopped, 1 starting, 2 steady, 3 fault
    bSteady       : BOOL;
    nRecipeId     : UINT;
    stLevel       : ST_TwinTag;
    stInflow      : ST_TwinTag;
    stValvePos    : ST_TwinTag;
END_STRUCT
END_TYPE
```

```iecst
FUNCTION_BLOCK FB_SnapshotTrigger
VAR_INPUT
    bEventTrigger : BOOL;                 // for example machine state change or alarm
    tPeriod       : TIME := T#1S;
END_VAR
VAR_OUTPUT
    bPublish      : BOOL;                 // one-scan pulse: capture the snapshot now
END_VAR
VAR
    tonPeriod     : TON;
    fbEvt         : R_TRIG;
END_VAR

fbEvt(CLK := bEventTrigger);
tonPeriod(IN := NOT tonPeriod.Q, PT := tPeriod);   // self-resetting periodic pulse
bPublish := tonPeriod.Q OR fbEvt.Q;
```

**Example**

Capturing every value in the same scan:

```iecst
fbTrig(bEventTrigger := (nMachineState <> nPrevState), tPeriod := T#1S);
nPrevState := nMachineState;

IF fbTrig.bPublish THEN
    stSnap.nSeq          := stSnap.nSeq + 1;
    stSnap.dtTimestamp   := dtNow;               // from the platform's clock function
    stSnap.nMachineState := nMachineState;
    stSnap.bSteady       := bSteady;
    stSnap.nRecipeId     := nRecipeId;
    stSnap.stLevel.rValue := rLevel_m;
    stSnap.stLevel.nQuality := SEL(bLevelSensorFault, 0, 2);
    stSnap.stValvePos.rValue := rValvePos_pct;
    stSnap.stValvePos.nQuality := 0;
END_IF
```

The edge node reads the structure through OPC UA or a vendor API and forwards it. Because the structure is filled in one scan and carries a sequence number, a consumer can detect lost updates and never mixes values from different instants.

#### Twin Synchronization Monitor

This block checks the twin's heartbeat and the divergence between a measured value and the twin's estimate, so the PLC knows when the twin cannot be trusted.

```iecst
FUNCTION_BLOCK FB_TwinSyncMonitor
VAR_INPUT
    rMeasured     : REAL;
    rTwinEstimate : REAL;
    bTwinValid    : BOOL;               // validity flag written by the twin
    nHeartbeat    : UDINT;              // counter incremented by the twin
    rTol          : REAL;               // allowed residual
    tDelay        : TIME := T#30S;      // persistence before declaring divergence
    tWatchdog     : TIME := T#5S;       // maximum time without heartbeat change
END_VAR
VAR_OUTPUT
    rResidual     : REAL;
    bDivergent    : BOOL;
    bStale        : BOOL;
    bInSync       : BOOL;
END_VAR
VAR
    nLastHB       : UDINT;
    tonDiv        : TON;
    tonHB         : TON;
END_VAR

rResidual := rMeasured - rTwinEstimate;
tonDiv(IN := bTwinValid AND (ABS(rResidual) > rTol), PT := tDelay);
bDivergent := tonDiv.Q;

// Heartbeat: any change re-arms the watchdog
tonHB(IN := (nHeartbeat = nLastHB), PT := tWatchdog);
nLastHB := nHeartbeat;
bStale := tonHB.Q;

bInSync := bTwinValid AND NOT bStale AND NOT bDivergent;
```

Use `bInSync` to enable or disable the use of twin-derived advisories in the PLC. When it is FALSE, the program falls back to baseline control and raises a maintenance notice (see the guard pattern in the control authority section).

### Edge Twin Example

The Python example below builds a thermal twin of a heated chamber. It combines a model-based state estimator (a scalar Kalman filter) with a **horizon-prediction residual** for drift detection. The plant is simulated, and its insulation degrades part-way through the run (thermal resistance $R$ rises). The twin uses nominal parameters, so the residual reveals the change. It then performs a what-if calculation. Only `numpy` is required.

```python
import numpy as np

rng = np.random.default_rng(7)

DT, TAMB, C = 1.0, 20.0, 5000.0      # step (s), ambient (C), capacitance (J/K)
R_NOM, R_DEGRADED = 0.05, 0.058      # thermal resistance (K/W)
N, H = 2400, 60                      # samples, prediction horizon (s)


def step_model(T, P, R):
    """Explicit Euler step of C*dT/dt = P - (T - Tamb)/R."""
    return T + DT / C * (P - (T - TAMB) / R)


def time_to_target(T0, T_tgt, P, R):
    """Closed-form time to reach T_tgt, or inf if unreachable."""
    tau, T_eq = R * C, TAMB + P * R
    if T_eq <= T_tgt:
        return float("inf")
    return tau * np.log((T_eq - T0) / (T_eq - T_tgt))


# --- Simulated physical asset (insulation degrades at t = 1500 s) ---
P_in = np.where((np.arange(N) // 600) % 2 == 0, 3000.0, 2000.0)
T_true = np.zeros(N)
T_true[0] = TAMB
for k in range(N - 1):
    R_true = R_NOM if k < 1500 else R_DEGRADED
    T_true[k + 1] = step_model(T_true[k], P_in[k], R_true)
z = T_true + rng.normal(0.0, 0.5, N)          # noisy sensor, sigma = 0.5 K

# --- Twin state estimator: scalar Kalman filter using nominal parameters ---
Q, Rn = 0.01, 0.25
F = 1.0 - DT / (R_NOM * C)
x, p = z[0], 1.0
xf = np.zeros(N)
for k in range(N):
    if k > 0:
        x = step_model(x, P_in[k - 1], R_NOM)
        p = F * F * p + Q
    K = p / (p + Rn)
    x = x + K * (z[k] - x)
    p = (1.0 - K) * p
    xf[k] = x

# --- Horizon residual: predict H steps ahead from the filtered state ---
res = np.full(N, np.nan)
for k in range(H, N):
    xp = xf[k - H]
    for j in range(k - H, k):
        xp = step_model(xp, P_in[j], R_NOM)
    res[k] = z[k] - xp

sigma = float(np.std(res[H:1200]))            # baseline spread on healthy data
thr, run, alarm_t = 4.0 * sigma, 0, None
for k in range(H, N):
    run = run + 1 if abs(res[k]) > thr else 0
    if run >= 30:                              # persistence requirement
        alarm_t = k
        break

print(f"Calibrated residual sigma: {sigma:.2f} K")
print(f"Drift alarm at t = {alarm_t} s (true change at 1500 s)")

# --- What-if: heat from 20 C to 150 C at 3000 W ---
t_nom = time_to_target(20.0, 150.0, 3000.0, R_NOM)
t_deg = time_to_target(20.0, 150.0, 3000.0, R_DEGRADED)
print(f"What-if (3000 W, 20 -> 150 C): nominal {t_nom:.0f} s, "
      f"recalibrated {t_deg:.0f} s")
```

**Output**

Illustrative output (the alarm time and the sigma value vary with the random seed and filter tuning):

```text
Calibrated residual sigma: 0.58 K
Drift alarm at t = 1563 s (true change at 1500 s)
What-if (3000 W, 20 -> 150 C): nominal 504 s, recalibrated 399 s
```

Interpretation: the Kalman filter alone absorbs a slow drift because it keeps correcting toward the measurement, so the **horizon residual** against an uncorrected prediction is the better drift indicator. After the alarm, a real twin would trigger parameter re-identification (for example, re-estimating $R$ from the recent data), validate it, and only then use the updated model for what-if analysis. The second what-if shows why: a model with stale parameters predicts the wrong heat-up time.

### Control Authority and Write-Back

The closer a twin comes to actuating the process, the stricter the containment.

| Level | Description | Failure consequence | Safeguards |
| --- | --- | --- | --- |
| 0. Monitor | Twin state and predictions displayed or logged | Low (wrong information) | Quality flags, model version display |
| 1. Advise | Operator receives recommendations and acts manually | Low to moderate | Confidence indicator, explanation, operator training |
| 2. Guarded supervisory | Twin proposes setpoints or parameters, the PLC validates and applies | Moderate, bounded | Absolute limits, authority band, rate limit, heartbeat watchdog, fallback, operator enable |
| 3. Closed-loop from twin | Twin output directly drives actuators | High | Formal validation, restricted operating domain, independent monitors [Inference: rarely justified outside research or tightly validated cases] |
| 4. Safety function | Twin contributes to a protective function | Potentially severe | Not recommended. Safety functions stay in certified, deterministic logic |

The standard pattern is a PLC-side **advisory guard** that clamps the advisory to an authority band around the baseline setpoint, limits its rate of change, monitors a heartbeat, and ramps back to the baseline if the twin stops or reports itself invalid.

```iecst
FUNCTION_BLOCK FB_TwinAdvisoryGuard
VAR_INPUT
    bEnableTwin   : BOOL;           // operator or supervisory enable
    bTwinInSync   : BOOL;           // output of FB_TwinSyncMonitor
    rBaselineSP   : REAL;           // recipe or manual setpoint (fallback)
    rAdvisorySP   : REAL;           // twin-proposed setpoint
    rAbsMin       : REAL;
    rAbsMax       : REAL;
    rMaxDelta     : REAL;           // maximum authority around the baseline
    rRate_perS    : REAL;           // maximum change rate
    rDt_s         : REAL := 0.1;    // call period
END_VAR
VAR_OUTPUT
    rSP           : REAL;
    bTwinActive   : BOOL;
END_VAR
VAR
    rTarget       : REAL;
    bInit         : BOOL := TRUE;
END_VAR

bTwinActive := bEnableTwin AND bTwinInSync;

IF bTwinActive THEN
    rTarget := LIMIT(rBaselineSP - rMaxDelta, rAdvisorySP, rBaselineSP + rMaxDelta);
ELSE
    rTarget := rBaselineSP;                        // fallback
END_IF
rTarget := LIMIT(rAbsMin, rTarget, rAbsMax);

IF bInit THEN
    rSP := rTarget;
    bInit := FALSE;
END_IF
rSP := rSP + LIMIT(-rRate_perS * rDt_s, rTarget - rSP, rRate_perS * rDt_s);
```

### Use Cases

| Use case | Twin content | Data and model needs | Typical benefit |
| --- | --- | --- | --- |
| Virtual commissioning | Plant behavior model plus I/O simulation | Engineering data, device specs | Earlier error detection, safer fault testing |
| Operator training | Real-time plant simulation with the actual HMI | Validated dynamics, scenario library | Safe practice of abnormal situations |
| Condition monitoring and diagnostics | Health model plus live features | Sensor features, baselines | Earlier fault detection |
| Predictive maintenance | Degradation and remaining-useful-life models | Run history, failure records | Planned interventions |
| Process optimization | Process model with optimizer | Validated dynamic model, constraints | Lower energy, higher yield |
| What-if planning | Scenario execution on a model copy | Current state, change definition | Lower risk before changes |
| Energy management | Power and utility models | Meter data, schedules | Peak reduction, efficiency |
| Production scheduling and throughput | Discrete-event line model | Cycle times, buffer sizes, downtime statistics | Bottleneck insight |
| Remote support | Shared live state and history | Asset data, access control | Faster diagnosis |
| Retrofit and change impact | Model of existing plant plus modifications | As-built data | Risk assessment before downtime |

### Implementation Workflow

1. **Define purpose and decision.** State the question the twin must answer, the users, and the acceptable error.
2. **Select scope and maturity level.** Start at monitor or advise. Document why a higher authority level is justified before adopting it.
3. **Identify assets and data.** List signals, sample rates, available context (modes, recipes), data quality issues, and missing sensors.
4. **Design the information model.** Define identities, hierarchy, units, quality, and relationships, and choose AAS, OPC UA models, or a graph platform.
5. **Choose model types and fidelity.** Prefer the simplest model that meets the acceptance criteria, and plan how it will be calibrated.
6. **Build the data pipeline.** Source timestamps, time synchronization, snapshots, buffering, deadbands, and validity flags.
7. **Build and verify the model** with unit tests, analytical checks, and convergence studies.
8. **Calibrate and validate** against data not used for fitting, covering the full operating range and abnormal cases.
9. **Define the PLC interface and guard.** Heartbeat, validity flags, enable switch, fallback behavior, and alarm tags.
10. **Run in shadow mode.** Compare predictions with outcomes for weeks before the twin influences anything.
11. **Deploy with versioning** of model, parameters, interfaces, and PLC program, with rollback available.
12. **Monitor twin health.** Track residuals, staleness, data quality, and fallback rate, and trigger re-calibration when drift appears.
13. **Document and train** operators, maintenance staff, and engineers, including the twin's limits.

### Lifecycle and Configuration Management

- **Version everything:** model structure, parameters, solver settings, interface definitions, PLC program version, and calibration data snapshot. Store a hash with each deployed model.
- **Tie model to asset configuration.** A replaced motor, a new impeller, or a changed sensor invalidates part of the calibration. Record these events as structured data.
- **Model validity range.** Store the operating domain in which the model was validated, and have the twin flag when inputs leave it.
- **Change control.** Treat a model update like a PLC program change, with review, test evidence, and approval.
- **Reproducibility.** Keep the ability to re-run a historical scenario with the model version that was active at that time.
- **Decommissioning the twin.** Define retention for data and models when the asset retires.

### Security, Safety, and Governance

- **Network segmentation.** Apply IEC 62443 zones and conduits. The twin platform generally sits outside the control zone, and data crosses through controlled conduits such as an edge gateway or a DMZ.
- **Authenticated, encrypted channels.** Use OPC UA security modes and TLS for MQTT and HTTPS, with managed certificates.
- **Read-only by default.** Write-back is an exception requiring explicit design, restricted accounts, and the PLC-side guard.
- **Twin as an attack target.** A twin concentrates process knowledge, recipes, and intellectual property. Protect storage, APIs, and model files, and treat model files as executable-equivalent (sign and verify them).
- **Data ownership and sharing.** Agree who owns operational data, derived models, and the right to use them, especially with equipment vendors and cloud providers.
- **Functional safety separation.** Safety functions use certified components and verified logic under standards such as IEC 61508 and ISO 13849. A twin can inform an operator but never substitutes for a safety function.
- **Auditability.** Log twin inputs, outputs, advisories, and the guard's decisions so incidents can be reconstructed.
- **Human factors.** Show model version, validity, and uncertainty. Operators who cannot tell whether the twin is trustworthy will either over-trust or ignore it.

### Common Pitfalls

- **Purpose-free twins.** Building a detailed model with no defined decision it supports, so it never earns its maintenance cost.
- **Over-modeling.** Chasing fidelity beyond what the question needs, which inflates cost and validation effort.
- **Stale or misaligned data.** Timestamping at read time instead of at the source, or combining values captured in different scans.
- **Ignoring operating state.** Comparing model and plant during startups, changeovers, or faults without gating by state.
- **Calibrating on one dataset only.** A model tuned to a single operating point fails elsewhere. Validate on held-out conditions.
- **Treating the twin as truth.** The twin is a model with uncertainty. When it disagrees with a calibrated sensor, either may be wrong.
- **No drift handling.** The asset ages and changes, and the twin silently becomes invalid.
- **Missing fallback.** A network, edge, or model failure that degrades control instead of returning to baseline.
- **Semantic mismatch.** Inconsistent units, tag names, or hierarchies across data sources that make integration fragile.
- **Simulation too forgiving.** A virtual plant without delays, noise, and faults lets bad PLC logic pass virtual commissioning.
- **Tool lock-in.** Models and data trapped in proprietary formats. Prefer open interfaces such as OPC UA, FMI, and documented schemas where possible.
- **Neglecting people and process.** No owner, no maintenance budget, and no training for the twin's users.
- **Scope creep toward safety.** Gradually making a twin responsible for protection without safety validation.

### Standards and Frameworks Reference

| Standard or framework | Relevance |
| --- | --- |
| ISO 23247 (parts 1 to 4) | Digital twin framework for manufacturing: principles, reference architecture, digital representation, information exchange |
| IEC 63278 (Asset Administration Shell) | Standardized digital representation of assets and their submodels |
| OPC UA (IEC 62541) and companion specifications | Interoperable live data exchange and information models |
| FMI (Functional Mock-up Interface) | Exchange and co-simulation of dynamic models |
| AutomationML (IEC 62714) | Plant engineering data exchange |
| ISA-95 / IEC 62264 | Enterprise-control integration and equipment hierarchy |
| IEC 61131-3 | PLC programming languages |
| IEC 62443 | Industrial automation and control systems security |
| IEC 61508, ISO 13849-1 | Functional safety |
| ISO 13374 | Data processing and communication for condition monitoring |
| MQTT and Sparkplug B | Publish/subscribe transport and a standardized industrial topic and payload convention |
| DTDL and Eclipse Ditto | Platform-level twin modeling languages and frameworks |
| Digital Twin Consortium and Industrial Digital Twin Association materials | Guidance, reference models, and submodel templates [Unverified: scope and maturity of these documents differ, so confirm current versions before adopting] |

**Conclusion**

A digital twin is useful when it is built for a specific decision, kept in sync through well-timestamped and context-rich data, validated against the real asset, and contained within a layered architecture. The PLC remains the deterministic authority, the edge node hosts the models that need more compute, and the platform layer provides storage, scenario management, and integration. For PLC engineers the most direct path is incremental. Start with virtual commissioning and a read-only shadow, add residual-based diagnostics and calibrated predictive models, and extend toward guarded write-back only as far as validation evidence and a safety analysis justify. Sustaining the twin through versioning, drift monitoring, and clear ownership matters as much as building it.

**Related Topics**

- Virtual commissioning and PLC simulation (SIL and HIL)
- Asset Administration Shell and submodel design
- OPC UA information modeling and companion specifications
- Functional Mock-up Interface and co-simulation
- State estimation: Kalman filters and moving-horizon estimation
- System identification and parameter calibration
- Model predictive control with process models
- Condition monitoring and remaining useful life estimation
- Machine learning in industrial control and model lifecycle management
- MQTT, Sparkplug B, and the Unified Namespace
- Time-series databases and historians
- Industrial cybersecurity for edge and IIoT (IEC 62443)