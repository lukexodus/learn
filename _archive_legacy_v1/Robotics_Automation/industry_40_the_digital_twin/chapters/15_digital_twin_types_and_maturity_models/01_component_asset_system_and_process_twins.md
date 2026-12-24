## Component, Asset, System, and Process Twins


### Overview

Digital Twins are commonly classified by the **scope and granularity** of the physical entity they represent. This taxonomy — component, asset, system, and process twins — forms a hierarchical structure where each tier composes the tier below it. Understanding this hierarchy is essential for correctly scoping twin projects, since conflating tiers is a frequent source of underestimated integration complexity.

```mermaid
flowchart TD
    A[Component Twin] -->|composes into| B[Asset Twin]
    B -->|composes into| C[System Twin]
    C -->|composes into| D[Process Twin]
```

### Component Twins

**Key Points**

- Represents the smallest individually monitored physical part: a bearing, sensor, valve, gear, or single electronic module.
- Typically the entry point for twin adoption because instrumentation cost and data modeling complexity are lowest at this tier.
- Focuses on tracking a narrow set of physical parameters (vibration, temperature, wear) mapped against a known degradation model.

A component twin's core value is enabling **condition-based monitoring** of a single failure-prone part. For example, a bearing component twin might track vibration frequency spectra and correlate them against a known bearing-fault frequency model:

$$f_{BPFO} = \frac{n}{2} f_r \left(1 - \frac{d}{D}\cos\phi\right)$$

where $f_{BPFO}$ is the ball-pass frequency of the outer race, $n$ is the number of rolling elements, $f_r$ is the shaft rotational frequency, $d$ is ball diameter, $D$ is pitch diameter, and $\phi$ is the contact angle. Deviation of measured vibration spectra from this expected frequency is a standard diagnostic signal for outer-race bearing defects.

**Example**

```mermaid
flowchart LR
    A[Vibration Sensor] --> B[Edge FFT Processing]
    B --> C[Fault Frequency Comparator]
    C --> D[Component Twin State: Healthy/Degrading/Critical]
```

Component twins are typically stateless with respect to the broader system — they do not need awareness of neighboring components, only their own physical/statistical model.

### Asset Twins

**Key Points**

- Represents a complete, individually identifiable physical unit composed of multiple interacting components: a pump, a CNC machine, a turbine, a vehicle.
- Aggregates multiple component twins and models the **interactions** between them (e.g., how bearing wear affects motor load, which affects energy consumption).
- Bound to a single serialized instance of the asset, distinguishing it from a generic simulation of "a pump" in the abstract.

The asset twin layer is where most commercial Digital Twin platforms concentrate tooling, since it is the natural unit for maintenance scheduling, warranty tracking, and lifecycle management. An asset twin typically maintains:

| State Category | Example Fields |
| --- | --- |
| Identity | Serial number, install date, location |
| Configuration | Firmware version, calibration parameters |
| Operational state | Current RPM, temperature, load, runtime hours |
| Health state | Aggregated component health scores, remaining useful life (RUL) estimate |

[Inference] Asset twins commonly implement a **digital thread** — a traceable data lineage from design specification through manufacturing records to in-field operational history — though the depth of digital thread implementation varies significantly across vendors and maturity levels.

### System Twins

**Key Points**

- Represents an interconnected collection of multiple assets working toward a shared function: a production line, an HVAC network, a fleet of vehicles, a power distribution substation.
- Models **inter-asset dependencies and constraints** — throughput bottlenecks, shared resource contention, cascading failure propagation.
- Requires an explicit topology or graph model describing how assets relate (upstream/downstream, parallel/series, shared infrastructure).

System twins introduce **emergent behavior modeling** that does not exist at the asset tier. A single asset twin can report "healthy," while the system twin identifies that the asset's healthy-but-suboptimal operating point is constraining the entire line's throughput (a classic Theory of Constraints scenario).

```mermaid
flowchart LR
    subgraph SystemTwin["Production Line System Twin"]
        A1[Asset Twin: Machine A] --> A2[Asset Twin: Machine B]
        A2 --> A3[Asset Twin: Machine C]
        A3 --> A4[Asset Twin: Packaging Robot]
    end
    A1 -.throughput signal.-> S[System-Level Bottleneck Analysis]
    A2 -.throughput signal.-> S
    A3 -.throughput signal.-> S
    A4 -.throughput signal.-> S
```

System twins commonly rely on **discrete event simulation (DES)** to model queuing, buffering, and throughput dynamics across the asset graph, since continuous physics-based models become computationally intractable at this scale.

### Process Twins

**Key Points**

- Represents an entire operational or business process spanning systems, human decision points, and organizational workflows: an end-to-end manufacturing process, a supply chain, a hospital patient-flow process.
- The highest level of abstraction; often integrates non-physical variables (labor scheduling, order queues, procurement lead times) alongside physical system twin data.
- Primary use case is strategic/tactical optimization rather than real-time control — informing decisions like capacity planning, process redesign, or supply chain risk mitigation.

Process twins frequently incorporate **value stream mapping** concepts and are evaluated against process-level KPIs such as overall equipment effectiveness (OEE) or cycle time, rather than individual asset health metrics.

$$OEE = \text{Availability} \times \text{Performance} \times \text{Quality}$$

**Example**: A process twin for an automotive assembly plant might combine system twins for the paint shop, body shop, and final assembly line, plus external data (supplier delivery schedules, labor shift patterns), to simulate the impact of a supplier delay on final vehicle delivery dates.

### Comparative Summary

| Tier | Scope | Typical Update Frequency | Primary Decision Supported |
| --- | --- | --- | --- |
| Component Twin | Single part | Milliseconds–seconds | Fault detection, replacement timing |
| Asset Twin | Single machine/unit | Seconds–minutes | Maintenance scheduling, performance tuning |
| System Twin | Multiple interacting assets | Minutes–hourly | Throughput optimization, resource allocation |
| Process Twin | End-to-end workflow | Hourly–daily/batch | Strategic planning, capacity/process redesign |

### Architectural Composition Diagram

```mermaid
flowchart TD
    subgraph Process["Process Twin (svg_diagram equivalent: workflow-level)"]
        direction TB
        subgraph SystemA["System Twin: Production Line 1"]
            AssetA1[Asset Twin: CNC Mill]
            AssetA2[Asset Twin: Robotic Arm]
        end
        subgraph SystemB["System Twin: Production Line 2"]
            AssetB1[Asset Twin: Conveyor]
            AssetB2[Asset Twin: Inspection Station]
        end
    end
    AssetA1 --> Comp1[Component Twin: Spindle Bearing]
    AssetA1 --> Comp2[Component Twin: Servo Motor]
    AssetB2 --> Comp3[Component Twin: Vision Sensor]
```

[Inference] Not every twin implementation requires all four tiers; many production deployments begin with component or asset twins and only extend upward to system/process twins once sufficient operational data and organizational buy-in justify the added modeling complexity.

**Related Topics**

- Digital thread and traceability across the asset lifecycle
- Discrete event simulation for system-level throughput modeling
- Remaining useful life (RUL) estimation techniques
- Asset Administration Shell (AAS) hierarchical composition
- Value stream mapping and process-level KPI frameworks
- Hierarchical model composition patterns (bottom-up vs. top-down twin design)