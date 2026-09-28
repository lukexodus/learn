## Design-stage and engineering twins


### Definition and Purpose

A **design-stage (or engineering) twin** is the earliest form of Digital Twin in an asset's lifecycle — a digital representation created and used *before* the physical asset exists, during the concept, design, and engineering-validation phases. Its purpose is fundamentally different from an operational digital twin: rather than mirroring a live physical asset's current state, a design-stage twin exists to **validate, optimize, and de-risk the design itself** before committing to physical build, manufacturing tooling, or construction.

This entry positions design-stage twins as the first phase in the broader lifecycle arc this chapter addresses — the origin point of the digital thread that subsequent lifecycle-phase entries (manufacturing, operational, and end-of-life twins) will extend and continue.

### Distinguishing Design-Stage Twins from Later Lifecycle Phases

| Characteristic | Design-Stage / Engineering Twin | Operational Digital Twin (later phase) |
| --- | --- | --- |
| Physical counterpart | Does not yet exist, or exists only as prototype | Exists and is in active service |
| Primary data source | CAD models, simulation results, engineering analysis | Live sensor telemetry, IoT data |
| Primary purpose | Validate design, predict performance, reduce physical prototyping | Monitor state, predict maintenance needs, optimize operation |
| Fidelity emphasis | Geometric and physical accuracy against design intent | Synchronization accuracy against real-world measured state |
| Typical tooling | CAD/CAE, physics-based simulation, PLM | IIoT platforms, cloud graph services, OPC UA/AAS-based connectivity |
| Lifecycle direction | Forward-looking (what will this become) | Present/backward-looking (what is this doing now, what has it done) |

### Core Technical Activities

**1. Model-Based Design and Multi-Domain System Modeling**

Design-stage twins are built from CAD geometry (mechanical, electrical, and increasingly multi-domain system models spanning control logic, electronics, and mechanical linkages together — the same multi-domain modeling paradigm covered under physics-based twin-builder and simulation suites elsewhere in this chapter, but applied here to a not-yet-built asset rather than an in-service one). This is where **Model-Based Systems Engineering (MBSE)** practices are most directly applied: requirements are formally linked to design elements, allowing traceability from a stated functional requirement through to the specific geometric or system-model element that satisfies it.

**2. High-Fidelity Simulation for Design Validation**

Before committing to physical prototypes, design-stage twins undergo simulation-based validation across relevant physics domains — structural (FEA), thermal, fluid dynamics (CFD), electromagnetic, and multi-body dynamics — to predict how the design will behave under real-world conditions. This is the same high-fidelity simulation phase described as the offline/engineering-time stage in the physics-based twin-builder pipeline (high-fidelity model → Reduced-Order Model extraction), but at the design stage this simulation work also directly informs geometry and configuration changes, not only ROM extraction for a later operational twin.

**3. Design-Space Exploration and Optimization**

Because a design-stage twin exists purely in simulation, it supports rapid, low-cost exploration of design variants (material choices, geometric parameters, configuration alternatives) that would be prohibitively expensive to physically prototype at the same breadth — this is a defining advantage of the design-stage twin over later lifecycle phases, where the physical asset's configuration is comparatively fixed.

$$\text{Design-space exploration: evaluate } f(\mathbf{x}) \text{ for design parameters } \mathbf{x} \in \mathcal{X} \text{ at simulation cost, not physical-prototype cost}$$

**4. Virtual Commissioning**

For production-system and manufacturing-line design specifically, **virtual commissioning** validates that a production system (a robotic assembly cell, a conveyor and control system) will function correctly *before* physical deployment — simulating control logic against a virtual model of the mechanical system to catch integration errors (timing conflicts, collision risks, control-logic bugs) in simulation rather than on the physical line, where errors are far more costly to diagnose and fix. This directly parallels the manufacturers-can-validate-production-systems-virtually-before-deploying-and-during-operations use case referenced under PLM-integrated twin suites elsewhere in this chapter, where cross-vendor partnerships (PLM suite vendors with industrial automation vendors) specifically target this virtual-commissioning capability.

**5. Requirements Traceability and Digital Thread Origin**

The design-stage twin is where the **digital thread** (introduced under comprehensive PLM-integrated twin suites) originates: requirements captured in an ALM/requirements-management tool are linked to CAD design elements, which are linked to simulation validation results, establishing the traceable chain that later lifecycle phases (manufacturing, operations) will extend rather than restart. This is why comprehensive PLM-integrated twin suites treat the digital twin as a continuous extension of the digital thread rather than a separately maintained system — the design-stage twin is the thread's first link, not a disconnected precursor artifact.

### Standards and Data Formats Relevant to Design-Stage Twins

- **CAD-native formats** and increasingly **open interchange formats** (STEP/ISO 10303, covered under the IEC/ISO standards landscape entry in this chapter, as one of the standards ISO 23247 explicitly permits for representing manufacturing elements) for geometry exchange across tools and organizational boundaries
- **AutomationML (IEC 62714)** for exchanging engineering plant data — control logic, mechanical layout, electrical schematics — across heterogeneous CAE tools during production-system design
- **OpenUSD**, increasingly used even at the design stage for non-destructive, layered composition of complex assemblies across multiple contributing engineering disciplines, given its origin-agnostic layering model described under open standards for 3D and scene description
- **FMI/FMU co-simulation** (Functional Mock-up Interface), enabling design-stage models built in different simulation tools (structural, thermal, control) to be coupled and validated together as an integrated system — the same standard used for deployed operational twins, but exercised here during design validation rather than live operation

### Relationship to Reduced-Order Model Extraction

A critical technical bridge exists between the design-stage twin and the eventual operational twin: high-fidelity design-stage simulation models (FEA, CFD) are frequently the *source* from which Reduced-Order Models are extracted for later deployment as a real-time operational digital twin. This means design-stage engineering rigor directly determines the achievable fidelity ceiling of the operational twin that follows — a design-stage twin built with incomplete or low-fidelity physics cannot later produce a highly accurate operational ROM, regardless of how sophisticated the operational deployment tooling is. This dependency is a key argument for treating design-stage twin quality as a lifecycle-wide investment rather than a design-phase-only concern.

### Architecture Diagram: Design-Stage Twin Workflow

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 540">
<text x="450" y="30" text-anchor="middle" font-size="18" font-weight="bold" fill="#1a1a2e">Design-Stage and Engineering Twin Workflow (svg_diagram)</text>

<rect x="40" y="60" width="180" height="80" rx="6" fill="#e0e8f7" stroke="#2a4d8a" stroke-width="1.5" />
<text x="130" y="85" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">Requirements</text>
<text x="130" y="105" text-anchor="middle" font-size="9" fill="#12264d">ALM/requirements tool</text>
<text x="130" y="122" text-anchor="middle" font-size="9" fill="#12264d">(MBSE traceability origin)</text>
<line x1="220" y1="100" x2="260" y2="100" stroke="#333" stroke-width="2" marker-end="url(#dt1)" />

<rect x="260" y="60" width="200" height="80" rx="6" fill="#fdf6e3" stroke="#b58900" stroke-width="1.5" />
<text x="360" y="85" text-anchor="middle" font-size="11" font-weight="bold" fill="#7a5c00">CAD / Multi-Domain Model</text>
<text x="360" y="105" text-anchor="middle" font-size="9" fill="#7a5c00">Mechanical, electrical, control</text>
<text x="360" y="122" text-anchor="middle" font-size="9" fill="#7a5c00">STEP / AutomationML / OpenUSD</text>
<line x1="460" y1="100" x2="500" y2="100" stroke="#333" stroke-width="2" marker-end="url(#dt1)" />

<rect x="500" y="60" width="200" height="80" rx="6" fill="#e0f2e9" stroke="#2a7a52" stroke-width="1.5" />
<text x="600" y="85" text-anchor="middle" font-size="11" font-weight="bold" fill="#1a4d33">High-Fidelity Simulation</text>
<text x="600" y="105" text-anchor="middle" font-size="9" fill="#1a4d33">FEA, CFD, multiphysics,</text>
<text x="600" y="122" text-anchor="middle" font-size="9" fill="#1a4d33">FMU co-simulation</text>
<line x1="700" y1="100" x2="740" y2="100" stroke="#333" stroke-width="2" marker-end="url(#dt1)" />

<rect x="740" y="60" width="120" height="80" rx="6" fill="#f7e0e8" stroke="#7a2a4d" stroke-width="1.5" />
<text x="800" y="85" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d1226">Design</text>
<text x="800" y="100" text-anchor="middle" font-size="10" font-weight="bold" fill="#4d1226">Validated?</text>

<line x1="740" y1="115" x2="360" y2="200" stroke="#7a2a4d" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#dt2)" />
<text x="500" y="180" text-anchor="middle" font-size="9" fill="#7a2a4d">Design-space exploration / iterate on parameters</text>

<rect x="200" y="220" width="260" height="80" rx="6" fill="#dbe6fa" stroke="#2a4d8a" stroke-width="1.5" />
<text x="330" y="245" text-anchor="middle" font-size="11" font-weight="bold" fill="#12264d">Virtual Commissioning</text>
<text x="330" y="265" text-anchor="middle" font-size="9" fill="#12264d">Production system / control logic</text>
<text x="330" y="282" text-anchor="middle" font-size="9" fill="#12264d">validated against virtual mechanical model</text>
<line x1="460" y1="260" x2="500" y2="260" stroke="#333" stroke-width="2" marker-end="url(#dt1)" />

<rect x="500" y="220" width="200" height="80" rx="6" fill="#fff3cd" stroke="#8a6d00" stroke-width="1.5" />
<text x="600" y="245" text-anchor="middle" font-size="11" font-weight="bold" fill="#4d3a00">ROM Extraction</text>
<text x="600" y="265" text-anchor="middle" font-size="9" fill="#4d3a00">Reduced-order models derived</text>
<text x="600" y="282" text-anchor="middle" font-size="9" fill="#4d3a00">from design-stage high-fidelity sim</text>
<line x1="600" y1="300" x2="600" y2="340" stroke="#333" stroke-width="2" marker-end="url(#dt1)" />

<rect x="330" y="345" width="540" height="90" rx="8" fill="#d1ead9" stroke="#1a4d33" stroke-width="2.5" />
<text x="600" y="370" text-anchor="middle" font-size="12" font-weight="bold" fill="#0d2618">Digital Thread Handoff</text>
<text x="600" y="392" text-anchor="middle" font-size="9" fill="#0d2618">As-designed configuration → manufacturing planning</text>
<text x="600" y="409" text-anchor="middle" font-size="9" fill="#0d2618">ROMs carried forward for eventual operational twin deployment</text>
<text x="600" y="424" text-anchor="middle" font-size="9" fill="#0d2618">Requirements traceability preserved (PLM digital thread continuity)</text>
</svg>

### Design-Stage Twin Iteration Cycle

```mermaid
flowchart LR
    A["Requirement defined
    (functional/performance target)"] --> B["CAD / system model
    authored"]
    B --> C["High-fidelity simulation
    (FEA/CFD/multiphysics)"]
    C --> D{"Meets requirement
    within margin?"}
    D -->|No| E["Adjust design parameters
    (design-space exploration)"]
    E --> B
    D -->|Yes| F["Virtual commissioning
    (production system validation)"]
    F --> G{"Control logic and
    mechanical system integrate
    correctly in simulation?"}
    G -->|No| E
    G -->|Yes| H["Extract ROM for
    downstream operational twin"]
    H --> I["Hand off via digital thread
    to manufacturing phase"]
```

### Practical Implementation Considerations

- **Fidelity investment has downstream consequences**: Because Reduced-Order Models for the eventual operational digital twin are frequently extracted from design-stage high-fidelity simulation, under-investing in design-stage simulation rigor (using coarse meshes, skipping validation against physical test data where available, omitting relevant physics domains) directly constrains the achievable accuracy of the operational twin years later — this argues for treating design-stage simulation quality as a whole-lifecycle capital investment rather than a phase-scoped cost to minimize.
- **Virtual commissioning ROI is concentrated at production-system design time**: Catching control-logic and mechanical-integration errors in simulation rather than on the physical line has a well-established cost-avoidance rationale (errors are dramatically cheaper to fix before physical deployment), making virtual commissioning one of the more directly quantifiable ROI cases within the broader design-stage twin category.
- **Requirements traceability is only as good as tooling integration**: The digital thread's value (linking requirements → design → simulation validation → eventual operational data) depends on genuine tool integration (e.g., an ALM tool like Polarion genuinely linked to the CAD/PLM environment) rather than parallel, loosely-coordinated tracking — this is the same integration-depth principle emphasized under comprehensive PLM-integrated twin suites, applied here specifically to the design phase's requirements-to-validation linkage.
- **Design-space exploration breadth is bounded by simulation compute cost**: Even though design-stage exploration is cheaper than physical prototyping, full-fidelity simulation across a large parameter space remains computationally expensive — this is precisely the motivation for the ROM techniques covered under physics-based twin-builder and simulation suites, which can also be applied *during* design-space exploration itself (not only for later operational deployment) to make broader parameter sweeps tractable.

**Key Points**

- Design-stage and engineering twins exist before the physical asset does, serving to validate, optimize, and de-risk the design through simulation rather than to mirror a live physical asset's current state.
- Model-Based Systems Engineering (MBSE) practices establish requirements traceability at this stage, forming the origin point of the digital thread that later lifecycle phases extend rather than restart.
- Virtual commissioning — validating production-system control logic against a virtual mechanical model before physical deployment — is a distinctive, high-ROI design-stage twin activity specific to manufacturing and production-system engineering.
- Design-stage high-fidelity simulation models are frequently the direct source for Reduced-Order Models later deployed in operational digital twins, making design-stage simulation quality a determinant of downstream operational twin fidelity.
- Standards relevant at this stage (STEP/ISO 10303, AutomationML, OpenUSD, FMI/FMU) overlap substantially with those used in later lifecycle phases, but are exercised here for design validation and cross-tool composition rather than live operational data exchange.

**Related Topics**

- Comprehensive PLM-integrated twin suites — the digital thread continuity that design-stage twins originate
- Physics-based twin-builder and simulation suites — the ROM extraction and multi-domain simulation techniques shared between design-stage and operational twin phases
- IEC, ISO, and industry consortium standards landscape — STEP, AutomationML, and FMI standards relevant to design-stage data exchange
- Open standards for 3D and scene description — OpenUSD's layered composition model applied to multi-discipline design assemblies
- Manufacturing-stage and production digital twins (next lifecycle phase in this chapter)
- Model-Based Systems Engineering (MBSE) methodology and requirements traceability tooling in depth
- Virtual commissioning case studies and cost-avoidance quantification methodologies