## Digital Twins of Operations


### Overview

A **digital twin** is a virtual representation of a physical asset, process, or system that is connected to its real-world counterpart through data, so that the virtual model reflects the current (and historical) state of the physical entity and can be used for monitoring, simulation, prediction, and optimization. A **digital twin of operations** (sometimes called an operational digital twin) extends the concept from individual assets to the *operating system as a whole*: production lines, plants, warehouses, logistics networks, energy systems, building portfolios, or entire value chains, including the flows of material, energy, information, people, and decisions that run through them.

The ISO 23247 series (Digital Twin Framework for Manufacturing) describes a digital twin as a fit-for-purpose digital representation of an observable manufacturing element, with synchronization between the element and its representation. The concept is deliberately purpose-driven: a twin is only as detailed as the decisions it must support.

| Twin scope | Representative subject | Typical decisions supported |
| --- | --- | --- |
| Component / asset twin | Pump, motor, robot, turbine | Condition monitoring, remaining useful life, maintenance timing |
| Process twin | Reactor, furnace, assembly cell | Setpoint optimization, quality prediction, yield improvement |
| Line / plant twin | Production line, factory, warehouse | Scheduling, bottleneck analysis, layout and capacity planning |
| Network / system twin | Supply chain, logistics network, utility grid | Network design, disruption response, inventory positioning |
| Organizational twin | Business processes, workforce flows | Process redesign, resource allocation |

In the context of digital maturity and sustainability, operational digital twins matter because they let organizations *test changes virtually before committing physical resources*, quantify energy, material, and emissions effects of operating decisions, and sustain performance improvements through continuous synchronization instead of one-off studies.

**Key Points**

- A digital twin is defined by **connection and synchronization**, not just visual fidelity. A static 3D model or an isolated simulation is not a twin in the strict sense.
- Fidelity should be **fit for purpose**: more detail increases cost and maintenance burden and does not automatically improve decisions.
- Sustainability value arises from the ability to evaluate scenarios (energy, emissions, material use) at low cost and low risk before acting.

---

### Twin Maturity Levels and Data Coupling

The degree of coupling between the physical and virtual entity is commonly used to distinguish related concepts.

| Concept | Data flow | Description |
| --- | --- | --- |
| Digital model | None (manual) | Virtual representation with no automatic data exchange |
| Digital shadow | Physical to virtual (automatic) | Model updated automatically from physical data; changes to the model do not affect the physical system |
| Digital twin | Bidirectional | Physical data updates the model, and model outputs (recommendations or commands) influence the physical system |
| Autonomous / cognitive twin | Bidirectional with delegated decisions | The twin plans, decides, and executes within defined guardrails, learning from outcomes |

A parallel capability ladder is often used to describe analytical sophistication:

| Level | Capability | Question answered |
| --- | --- | --- |
| 1 | Descriptive | What is happening now? |
| 2 | Diagnostic | Why did it happen? |
| 3 | Predictive | What will happen? |
| 4 | Prescriptive | What should be done? |
| 5 | Autonomous | Act automatically within guardrails |

---

### Reference Architecture

Operational digital twins are typically organized as layered architectures that combine data acquisition, integration, modeling, analytics, and applications. ISO 23247 describes a reference model with an observable manufacturing element layer, a data collection and device control entity, a core twin entity, and a user entity.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" font-family="Arial, Helvetica, sans-serif" font-size="13">
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold">Digital Twin of Operations Reference Architecture (svg_diagram)</text>
<rect x="30" y="45" width="720" height="62" rx="8" fill="#e8f1fb" stroke="#2f6db5" />
<text x="390" y="68" text-anchor="middle" font-weight="bold">Application and Experience Layer</text>
<text x="390" y="92" text-anchor="middle">Dashboards | What-If Studio | Scheduling Assistant | 3D/AR Views | Sustainability Reporting</text>
<rect x="30" y="120" width="720" height="62" rx="8" fill="#eaf6ea" stroke="#3a8f3a" />
<text x="390" y="143" text-anchor="middle" font-weight="bold">Intelligence and Simulation Layer</text>
<text x="390" y="167" text-anchor="middle">Physics Models | Discrete-Event Simulation | ML Surrogates | Optimization Solvers | Anomaly Detection</text>
<rect x="30" y="195" width="720" height="62" rx="8" fill="#fff5e1" stroke="#c98a12" />
<text x="390" y="218" text-anchor="middle" font-weight="bold">Twin Core and Knowledge Layer</text>
<text x="390" y="242" text-anchor="middle">Asset Models (AAS / DTDL) | Knowledge Graph | State Store | Time-Series Store | Model Registry</text>
<rect x="30" y="270" width="720" height="62" rx="8" fill="#f3eaf8" stroke="#7a3fa0" />
<text x="390" y="293" text-anchor="middle" font-weight="bold">Integration and Data Layer</text>
<text x="390" y="317" text-anchor="middle">OPC UA | MQTT | APIs | Event Streaming | ERP/MES/CMMS Connectors | Data Quality Pipelines</text>
<rect x="30" y="345" width="720" height="62" rx="8" fill="#f9e8ee" stroke="#b5365f" />
<text x="390" y="368" text-anchor="middle" font-weight="bold">Physical Operations Layer</text>
<text x="390" y="392" text-anchor="middle">Sensors | PLCs | Machines | Vehicles | Buildings | People and Workflows</text>
<text x="390" y="436" text-anchor="middle" font-size="12" fill="#555">State flows upward; recommendations, schedules and approved commands flow downward</text>
<text x="390" y="454" text-anchor="middle" font-size="12" fill="#555">Cross-cutting: security, identity, data governance, model lifecycle (validation and versioning)</text>
</svg>

---

### Synchronization Loop

The defining behavior of a twin is a closed loop of sensing, state estimation, analysis, decision, and action, with validation of model accuracy over time.

```mermaid
flowchart LR
    A[Physical Operation] --> B[Sensors and System Data]
    B --> C[Ingestion and Data Quality Checks]
    C --> D[State Estimation and Twin Update]
    D --> E[Simulation and Analytics]
    E --> F{Decision Mode}
    F -- Advisory --> G[Human Review]
    F -- Automated within guardrails --> H[Command Validation]
    G --> I[Approved Action]
    H --> I
    I --> A
    D --> J[Model Drift Monitoring]
    J --> K[Recalibration or Retraining]
    K --> D
    E --> L[Energy and Emissions Metrics]
```

---

### Core Building Blocks

#### Data Acquisition and Integration

A twin depends on trustworthy data from several sources:

| Source | Examples | Notes |
| --- | --- | --- |
| Real-time telemetry | Sensors, PLCs, SCADA, IoT gateways | Requires time synchronization and quality flags |
| Operational systems | MES, ERP, WMS, CMMS, quality systems | Provides orders, schedules, work history |
| Engineering data | CAD, P&IDs, bills of materials, PLM | Defines structure and parameters |
| External data | Weather, energy prices, grid carbon intensity, logistics feeds | Context for optimization |
| Human input | Operator logs, inspections | Captures what sensors cannot |

Data quality controls (range checks, missing-data handling, calibration records, and lineage) are essential, because a twin that ingests erroneous data will confidently produce erroneous conclusions.

#### Modeling Approaches

| Approach | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Physics-based (first principles) | Equations of mass, energy, momentum, thermodynamics, structural mechanics | Extrapolates beyond observed data, explainable | Costly to build, requires parameter identification |
| Data-driven (machine learning) | Models learned from historical and live data | Captures complex behavior, quick to build when data is abundant | Poor extrapolation, needs quality data |
| Hybrid / physics-informed | Physics structure combined with learned components | Balances accuracy, data efficiency, and trust | Greater modeling complexity |
| Discrete-event simulation (DES) | Entities moving through queues, resources, and processes | Suited to lines, warehouses, logistics | Requires validated process logic and distributions |
| Agent-based simulation | Autonomous agents with local rules | Captures emergent behavior in networks and workforces | Calibration and validation are demanding |
| System dynamics | Stocks, flows, and feedback loops | Strategic, long-horizon behavior | Aggregate, less operational detail |
| Surrogate models | ML approximations of expensive simulations | Fast what-if evaluation | Valid only within training domain |

#### State Estimation

State estimation infers the current system state from noisy, partial measurements. A discrete-time state-space description and Kalman-filter-style update are standard:

$$x_{k+1} = A x_k + B u_k + w_k, \qquad y_k = C x_k + v_k$$

where $x_k$ is the state, $u_k$ the input, $y_k$ the measurement, and $w_k$, $v_k$ are process and measurement noise. The estimate is corrected with measurements using a gain $K_k$:

$$\hat{x}_{k|k} = \hat{x}_{k|k-1} + K_k \left( y_k - C \hat{x}_{k|k-1} \right)$$

Nonlinear systems commonly use extended or unscented Kalman filters, particle filters, or moving-horizon estimation. Estimated states that cannot be directly measured (for example, internal temperature or product quality) are often called **soft sensors**.

#### Information Models and Standards

Shared semantics prevent every integration from re-inventing asset descriptions.

| Standard / Technology | Role |
| --- | --- |
| ISO 23247 | Digital twin framework for manufacturing |
| ISO/IEC 30173 | Digital twin concepts and terminology |
| Asset Administration Shell (AAS) | Standardized digital representation of assets (Industry 4.0) |
| OPC UA (IEC 62541) | Secure, semantic industrial data exchange |
| Digital Twin Definition Language (DTDL) | JSON-LD based modeling language for twin graphs |
| W3C Web of Things (Thing Description) | Interoperable descriptions of devices and services |
| ISA-95 / IEC 62264 | Enterprise-control integration hierarchy |
| Brick Schema, Project Haystack | Semantic models for buildings and facilities |
| FMI / FMU (Functional Mock-up Interface) | Exchange and co-simulation of dynamic models |
| USD, glTF, IFC / BIM | 3D scene and building information exchange |
| Digital Twin Consortium and Industry IoT Consortium reference material | Architecture and vocabulary guidance |

#### Example: Twin Model Definition (DTDL-style, abbreviated)

```json
{
  "@context": "dtmi:dtdl:context;3",
  "@id": "dtmi:acme:packaging:FillerLine;1",
  "@type": "Interface",
  "displayName": "Filler Line",
  "contents": [
    { "@type": "Telemetry", "name": "speedUnitsPerMin", "schema": "double" },
    { "@type": "Telemetry", "name": "energyKwh", "schema": "double" },
    { "@type": "Property", "name": "state", "schema": "string", "writable": false },
    { "@type": "Property", "name": "targetSpeed", "schema": "double", "writable": true },
    { "@type": "Relationship", "name": "feeds", "target": "dtmi:acme:packaging:Palletizer;1" }
  ]
}
```

The model describes telemetry, properties, and relationships, allowing a twin graph to represent how assets connect (for example, which machine feeds which). Exact syntax and capabilities depend on the platform and DTDL version.

---

### Simulation for Operations

#### Discrete-Event Simulation Basics

DES models operations as entities flowing through resources with queues. For a single-server queue with arrival rate $\lambda$ and service rate $\mu$, utilization is:

$$\rho = \frac{\lambda}{\mu}$$

and for the M/M/1 case the mean number in the system and mean time in the system are:

$$L = \frac{\rho}{1-\rho}, \qquad W = \frac{1}{\mu - \lambda}$$

These expressions show why waiting time grows nonlinearly as utilization approaches 1, a key insight for bottleneck analysis. Little's Law, $L = \lambda W$, holds broadly for stable systems and is used to validate simulation outputs against measured work-in-process and lead times.

#### Example: Line Bottleneck What-If with a Simple Simulation (Python)

```python
import random
import statistics

def simulate(arrival_mean=1.0, svc_means=(0.7, 0.9, 0.8), n_jobs=5000, seed=1):
    """Serial line: jobs pass through stations in order, exponential times (illustrative)."""
    random.seed(seed)
    t_arrive = 0.0
    free_at = [0.0] * len(svc_means)
    cycle_times = []
    for _ in range(n_jobs):
        t_arrive += random.expovariate(1 / arrival_mean)
        t = t_arrive
        for i, m in enumerate(svc_means):
            start = max(t, free_at[i])
            t = start + random.expovariate(1 / m)
            free_at[i] = t
        cycle_times.append(t - t_arrive)
    return statistics.mean(cycle_times)

baseline = simulate()
faster_bottleneck = simulate(svc_means=(0.7, 0.75, 0.8))   # what-if: improve station 2
print(f"Mean cycle time, baseline:         {baseline:.2f}")
print(f"Mean cycle time, station 2 faster: {faster_bottleneck:.2f}")
```

**Output**

```text
Mean cycle time, baseline:         (value varies with seed and library versions)
Mean cycle time, station 2 faster: (lower than baseline; exact value varies)
```

Exact numbers depend on the random seed and the distributions assumed. In production twins, input distributions are fitted to measured data, the simulation is validated against historical behavior, and many replications are run to report confidence intervals instead of single-run results.

#### Co-Simulation and Surrogates

Large twins often combine tools (for example, a process model, a control model, and a logistics simulation) through **co-simulation** using FMI-compliant units. Expensive simulations can be approximated by **surrogate models** so that optimization can evaluate thousands of scenarios quickly. [Inference] Surrogates should be re-validated whenever operating conditions move outside the data on which they were trained.

---

### Calibration, Validation, and Uncertainty

A twin is credible only if its predictions are quantitatively validated.

| Activity | Purpose | Typical method |
| --- | --- | --- |
| Parameter identification / calibration | Fit model parameters to observed behavior | Least squares, Bayesian calibration |
| Verification | Confirm the model is implemented as intended | Code review, unit tests, analytical benchmarks |
| Validation | Confirm the model represents reality for its intended use | Hold-out data comparison, face validity with experts |
| Uncertainty quantification | Express confidence in predictions | Monte Carlo, ensembles, prediction intervals |
| Drift monitoring | Detect divergence between twin and reality | Residual tracking, statistical process control on errors |

Common error metrics include mean absolute percentage error and root mean square error:

$$MAPE = \frac{100\%}{n}\sum_{t=1}^{n}\left|\frac{y_t - \hat{y}_t}{y_t}\right|, \qquad RMSE = \sqrt{\frac{1}{n}\sum_{t=1}^{n}(y_t - \hat{y}_t)^2}$$

MAPE is undefined when actual values are zero and can be misleading for small magnitudes, so alternatives such as weighted absolute percentage error are often preferred.

**Example: Residual-Based Drift Detection (Python)**

```python
import numpy as np

rng = np.random.default_rng(3)
actual = rng.normal(100.0, 2.0, 300)
predicted = actual + rng.normal(0.0, 1.0, 300)      # well-calibrated twin
actual[220:] += 6.0                                  # physical process shifts (e.g., fouling)
residual = actual - predicted

baseline = residual[:150]
mu, sigma = baseline.mean(), baseline.std(ddof=1)

# CUSUM on standardized residuals (illustrative parameters)
k, h = 0.5, 5.0
s = 0.0
alarm_at = None
for i, r in enumerate(residual):
    z = (r - mu) / sigma
    s = max(0.0, s + z - k)
    if s > h:
        alarm_at = i
        break

print(f"Drift alarm index: {alarm_at}")
```

**Output**

```text
Drift alarm index: a value shortly after index 220 (exact value depends on seed and parameters)
```

The alarm signals that the twin's predictions no longer match reality, which can mean either that the physical process changed (a real finding) or that the model needs recalibration. Both outcomes are valuable, and the cause must be investigated.

---

### Use Cases

| Domain | Twin of operations | Decisions supported | Sustainability angle |
| --- | --- | --- | --- |
| Manufacturing | Line or plant twin with MES and energy data | Scheduling, changeover reduction, quality prediction | Energy per unit, scrap reduction |
| Process industries | Unit and plant twin with soft sensors | Setpoint optimization, fouling detection | Lower fuel use and emissions |
| Warehousing and logistics | Facility and network twin | Slotting, labor planning, route and mode choices | Fewer empty miles, optimized storage and picking |
| Supply chain | Network twin with inventory and lead-time models | Disruption response, network design | Lower safety stock, emissions-aware sourcing |
| Buildings and campuses | Building and portfolio twin with BMS data | HVAC optimization, fault detection, occupancy-based control | Reduced operational energy |
| Energy and utilities | Grid, wind farm, or plant twin | Dispatch, maintenance, demand response | Higher renewable integration |
| Transportation and fleets | Fleet and infrastructure twin | Maintenance, charging, routing | Fuel and charging optimization |
| Healthcare operations | Hospital flow twin | Bed, staff, and theatre scheduling | Resource efficiency |
| Cities and infrastructure | Water, traffic, and utility twins | Leakage, congestion, resilience planning | Reduced losses and travel emissions |

---

### Sustainability Integration

#### How Operational Twins Support Sustainability

| Lever | Twin capability | Typical effect |
| --- | --- | --- |
| Energy optimization | Model of energy use by asset and schedule | Lower energy per unit, load shifting |
| Virtual commissioning and design | Test line layouts and control logic virtually | Fewer physical prototypes, less rework and material waste |
| Scenario analysis | Evaluate mode shifts, network changes, or process changes | Informed low-carbon decisions |
| Predictive maintenance | Remaining useful life and condition-based scheduling | Longer asset life, less waste |
| Yield and quality | Predict and prevent defects | Lower scrap and rework |
| Emissions accounting | Allocate energy and process emissions to products and orders | Product-level carbon data |
| Circularity | Track product and component states across lifecycle | Reuse, repair, and recycling enablement |
| Resilience | Stress-test disruptions virtually | Reduced emergency, high-emission responses |

#### Product-Level Emissions Allocation

An operational twin can attribute energy and emissions to individual products or orders. A simple allocation for product $p$ is:

$$GHG_p = \sum_{j} \left( \frac{t_{p,j}}{T_j} \right) \left( E_j \cdot EF_j \right)$$

where $t_{p,j}$ is the processing time of product $p$ on resource $j$, $T_j$ is the total productive time of that resource over the period, $E_j$ is the energy consumed by the resource, and $EF_j$ is its applicable emission factor. This is one allocation convention among several (alternatives allocate by mass, units, or value), and the choice should follow the applicable accounting methodology.

#### Considerations

- **Footprint of the twin:** sensors, data pipelines, storage, and especially large simulations and ML training consume energy and carry embodied emissions. Net benefit should be assessed against this footprint.
- **Avoid over-modeling:** build the minimum fidelity required for the decision, and retire twins that no longer inform decisions.
- **Measured over assumed data:** reporting based on calibrated measurements is more defensible than model-only estimates, and the share of each should be disclosed.
- **Rebound effects:** [Speculation] efficiency gains from better planning can lower unit costs and raise total volume, so net environmental benefit depends on absolute consumption.
- **Virtual versus physical trade-offs:** virtual testing reduces physical waste, but results are only as reliable as the validation behind the model.

---

### Security, Governance, and Ethics

| Concern | Description | Mitigation |
| --- | --- | --- |
| Expanded attack surface | Twins connect IT, OT, and cloud, and a bidirectional link can reach physical systems | Segmentation (IEC 62443 zones and conduits), least privilege, command validation |
| Data integrity and spoofing | False inputs corrupt the twin and downstream decisions | Authenticated sources, signing, plausibility checks, redundancy |
| Unsafe automated actions | Model errors causing harmful commands | Guardrails, human-in-the-loop for high-impact actions, independent safety systems, fallback modes |
| Intellectual property | Twins encode proprietary process knowledge | Access control, encryption, contractual data rights |
| Privacy | Workforce and occupancy data may be personal | Data minimization, anonymization, legal review |
| Model governance | Unversioned models make decisions unreproducible | Model registry, versioning, audit trails, approval workflow |
| Vendor lock-in | Proprietary twin formats limit portability | Open standards (AAS, OPC UA, FMI, DTDL), export rights |
| Interoperability across partners | Shared twins across an ecosystem need common semantics | Standardized models, data-sharing agreements, data spaces |

**Key Points**

- Safety-critical control and protection functions should remain independent of the twin. The twin should advise or supervise, and not be the sole path for safety actions.
- Every automated action originating from a twin should be **bounded, logged, reversible where possible, and attributable** to a model version.
- Treat the twin as a **product with a lifecycle**: ownership, versioning, validation, monitoring, and retirement.

---

### Digital Maturity Model for Operational Twins

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Static | Offline models and one-off studies; manual data; no continuous link |
| 2 | Monitored | Digital shadow for selected assets; dashboards; descriptive analytics |
| 3 | Integrated | Standardized information models; multiple data sources unified; diagnostic and basic predictive capability; validated simulations |
| 4 | Predictive and prescriptive | Calibrated hybrid models; what-if optimization used routinely; advisory recommendations integrated with workflows; drift monitoring |
| 5 | Adaptive and autonomous | Bidirectional control within guardrails; federated twins across sites or partners; continuous learning; assured sustainability data |

**Assessment dimensions:** strategy and value cases, data foundation, modeling capability, integration and standards, validation and governance, security, people and skills, and sustainability measurement.

---

### Key Performance Indicators

| Category | KPI | Definition |
| --- | --- | --- |
| Fidelity | Prediction error (MAPE, RMSE, or WAPE) | Deviation between twin outputs and measurements |
| Fidelity | Share of time the twin is within tolerance | Fraction of periods meeting accuracy criteria |
| Synchronization | Data latency and availability | Delay and completeness of inputs |
| Adoption | Share of decisions supported or made with the twin | Embedding in operations |
| Value | Throughput, OEE, and cycle-time improvement attributable to twin-driven actions | Operational benefit (with documented attribution method) |
| Value | Avoided downtime and unplanned maintenance | Reliability benefit |
| Value | Cost avoided through virtual testing | Reduction in physical trials and rework |
| Governance | Share of models versioned, validated, and owned | Model lifecycle discipline |
| Security | Percentage of twin-to-asset command paths with authentication, validation, and logging | Control integrity |
| Sustainability | Energy and emissions intensity per unit | Resource efficiency |
| Sustainability | Share of reported figures based on calibrated measured data | Reporting quality |
| Sustainability | Compute energy per twin-driven decision or per simulation run | Footprint of the twin |

---

### Implementation Roadmap

1. **Define the decision and value case:** identify specific decisions (for example, schedule line changeovers, reduce compressor energy) and measurable outcomes before choosing technology.
2. **Select scope and fidelity:** choose the minimum asset, process, or network boundary and level of detail needed.
3. **Build the data foundation:** inventory sources, fix time synchronization, define the asset information model, and implement data quality checks.
4. **Choose the modeling approach:** physics-based, data-driven, hybrid, or simulation, based on data availability, need for extrapolation, and explainability requirements.
5. **Create a digital shadow first:** establish reliable one-way synchronization and visualization, and confirm the twin mirrors reality.
6. **Calibrate and validate:** fit parameters, compare against held-out data, quantify uncertainty, and agree acceptance criteria with operators.
7. **Add analytics and what-if capability:** introduce prediction, scenario evaluation, and optimization, with advisory outputs reviewed by humans.
8. **Integrate with workflows:** connect recommendations to scheduling, maintenance, and planning systems, and define approval paths.
9. **Introduce controlled automation:** automate low-risk actions within guardrails, with monitoring, rollback, and independent safety layers.
10. **Operate and govern:** monitor drift, retrain and recalibrate, version models, review KPIs, and retire or scale twins based on demonstrated value.
11. **Federate and scale:** reuse templates and standard models across sites, and where appropriate, share limited twin data with partners through governed data-sharing arrangements.

---

### Risks and Challenges

| Risk | Description | Mitigation |
| --- | --- | --- |
| Twin without a decision | Impressive visualization that does not change operations | Start from decisions and owners, measure adoption |
| Poor data quality | Gaps, drift, and bad calibration undermine trust | Data governance, validation at ingestion, sensor maintenance |
| Over-fidelity | Excess detail raises cost and fragility | Fit-for-purpose scoping, iterative refinement |
| Model drift | Reality changes and the twin diverges | Residual monitoring, scheduled recalibration |
| Extrapolation failure | ML or surrogate models fail outside training conditions | Hybrid models, domain-of-validity checks, uncertainty reporting |
| Siloed twins | Each team builds an incompatible twin | Common information models, platform standards, shared governance |
| Skills gap | Need for domain, data, and simulation expertise | Cross-functional teams, training, partnerships |
| Compute and cost growth | Large simulations and storage escalate cost and energy use | Surrogates, tiered storage, scheduled workloads, cost and energy budgets |
| Security and safety | Bidirectional links expose physical systems | Segmentation, validation, human oversight, independent safety systems |
| Vendor lock-in | Proprietary models and platforms limit exit | Open standards, exportable models, contractual protections |
| Overstated benefits | Gains attributed to the twin without a control baseline | Baselines, controlled comparisons, measurement and verification |
| Greenwashing | Simulated savings reported as realized | Separate modeled from measured results, transparent methodology, assurance |

---

### Worked Scenario

**Example**

A consumer-goods manufacturer operates a packaging plant with three filling lines, shared compressed-air and refrigeration utilities, and a warehouse. Planning is manual, changeovers cause long idle periods, utility energy is metered only at the plant level, and management wants lower energy per unit and more reliable delivery. Maturity is Level 2.

1. **Decision and value case:** the team targets two decisions: sequencing of product changeovers across lines, and compressor and chiller loading. Success metrics are on-time delivery, OEE, and specific energy consumption per unit.
2. **Scope and fidelity:** the twin covers the three lines, the utilities, and the finished-goods buffer. Individual machine internals are excluded.
3. **Data foundation:** line states and counts are collected through OPC UA and published through an MQTT broker, utility submeters are added, and orders and schedules are pulled from MES and ERP. Time synchronization and data quality rules are applied.
4. **Modeling:** a discrete-event simulation represents the lines, buffers, and changeover logic, with distributions fitted to measured data. A hybrid model combines compressor physics with learned efficiency curves, and the models are linked through co-simulation.
5. **Digital shadow:** the twin mirrors live line states and energy use on a dashboard, and discrepancies between model and plant reveal unrecorded micro-stops.
6. **Validation:** the simulation reproduces historical throughput and cycle times within agreed tolerance across multiple weeks, and uncertainty bands are reported.
7. **What-if and optimization:** planners evaluate alternative sequences, and an optimizer proposes schedules that cluster similar products to cut changeovers while respecting due dates. Energy scenarios shift compressor loading to avoid inefficient part-load operation.
8. **Workflow integration:** recommended schedules are reviewed by planners and released through MES. Compressor sequencing recommendations are advisory, with operators approving changes.
9. **Controlled automation:** after a trial period, compressor sequencing is automated within pre-approved limits, with automatic fallback to the previous control strategy if data quality fails or the twin diverges.
10. **Governance and sustainability:** model versions, validation records, and approvals are logged. Energy is allocated to orders using time-based allocation, with measured and modeled shares disclosed. The compute energy of simulation runs is tracked.

**Output**

Expected outcome categories (magnitudes vary by site and are not guaranteed): shorter and better-sequenced changeovers, improved schedule adherence, lower utility energy per unit, earlier detection of process drift, and product-level energy and emissions data from calibrated measurements with documented attribution of benefits against a baseline.

**Conclusion**

Digital twins of operations combine live data, validated models, simulation, and decision workflows into a continuously synchronized representation of how an organization actually runs. They deliver value when they are built around specific decisions, scoped at fit-for-purpose fidelity, validated and monitored for drift, governed as managed products, and secured so that bidirectional links cannot cause harm. For sustainability, they allow energy, material, and emissions consequences to be evaluated before action and reported from calibrated measurements, provided the twin's own footprint and the distinction between modeled and measured results are kept transparent.

---

### Related Topics

**Next Steps**

- ISO 23247 and ISO/IEC 30173 digital twin frameworks
- Asset Administration Shell and OPC UA information modeling
- Discrete-event and agent-based simulation methods
- Physics-informed machine learning and hybrid modeling
- State estimation, Kalman filtering, and soft sensors
- Co-simulation with FMI and FMU
- Virtual commissioning of production systems
- Digital twins for supply chain network design and disruption planning
- Building and campus twins with BIM and semantic models
- Uncertainty quantification and model validation practices
- Federated twins and industrial data spaces
- Product-level carbon accounting and digital product passports