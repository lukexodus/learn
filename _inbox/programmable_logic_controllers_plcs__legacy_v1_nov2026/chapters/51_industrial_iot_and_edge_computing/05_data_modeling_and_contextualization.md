## Data Modeling and Contextualization


Data modeling is the practice of defining the structure, meaning, and relationships of data so that people and software interpret it consistently. **Contextualization** is the process of attaching that meaning to raw operational data, so that a bare number from a controller becomes a statement such as "the winding temperature of Motor 1 on Filler Line 1 in the Baguio plant is 75.0 °C, measured at 08:15:02 UTC, with good quality, while the machine was running production order PO-1042."

In a Programmable Logic Controller (PLC) environment, a PLC is a ruggedized controller that executes logic in a repeating scan cycle and exposes its internal variables as **tags**. Tags typically carry an address and a raw value but little else. Modeling and contextualization turn those tags into data that can be shared across edge gateways, brokers, historians, MES/ERP systems, and cloud analytics.

### Purpose and Scope

A tag such as `DB10.DBD24 = 13824` is meaningless outside the controller project that defines it. Without context:

- Analysts cannot tell which machine or measurement it refers to.
- Units, scaling, and valid ranges are unknown.
- Values from similar machines cannot be compared.
- Data cannot be reliably joined with production orders, batches, or maintenance records.
- Every new integration repeats the mapping work.

**Key Points**

- Context is added in layers: structure, semantics, operations, time, quality, and provenance.
- Models should describe **types** (reusable templates) and **instances** (specific assets).
- Standards reduce effort: ISA-95, ISA-88, OPC UA information models, Asset Administration Shell, and platform-specific models.
- Contextualize as close to the source as practical, but keep PLC logic lean and deterministic.
- A model is a governed contract that needs versioning, validation, and ownership.

### Foundations

#### From Data to Knowledge

| Level | Description | Example |
| --- | --- | --- |
| Data | Raw values with no meaning | `13824` |
| Information | Data with context | `temp_c = 75.0 degC on motor1` |
| Knowledge | Information interpreted against a model or history | "Motor 1 runs 8 °C above its 30-day baseline under the same load" |

#### Context Dimensions

| Dimension | Question Answered | Examples |
| --- | --- | --- |
| Identity | What is this? | Asset ID, metric name, serial number |
| Location | Where does it belong? | Enterprise, site, area, line, cell |
| Unit and scaling | How is it measured? | Engineering unit, range, scaling factors |
| Quality | Can it be trusted? | Good, uncertain, bad; sensor fault; out of range |
| Time | When was it true? | Source timestamp, sampling or event time |
| State | Under what conditions? | Machine state (running, held), mode, recipe |
| Business context | Why and for whom? | Order, product, batch, shift, operator |
| Relationships | How does it connect? | Parent/child, material flow, dependency |
| Provenance | Where did it come from? | Source system, tag address, mapping version |

#### Static and Dynamic Data

| Kind | Changes | Examples | Typical Storage |
| --- | --- | --- | --- |
| Attributes (static or slow) | Rarely | Rated power, serial number, installation date | Asset registry or relational store |
| Measurements (dynamic) | Continuously | Temperature, current, speed | Time-series store |
| States and events | On occurrence | Run state, alarms, batch start | Event store or time-series store |
| Metrics (derived) | Computed | Hourly average, OEE | Computed or materialized |

### Contextualization Pipeline

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 490" width="100%" role="img" aria-label="Contextualization pipeline (svg_diagram)">
<title>Contextualization Pipeline (svg_diagram)</title>
<rect x="10" y="10" width="940" height="40" rx="6" fill="#1f3a5f" />
<text x="480" y="36" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#ffffff">Contextualization Pipeline (svg_diagram)</text>
<rect x="40" y="70" width="160" height="90" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="120" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">1. Raw Tag</text>
<text x="120" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Address and raw counts</text>
<text x="120" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">No meaning attached</text>
<rect x="220" y="70" width="160" height="90" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="300" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">2. Normalize</text>
<text x="300" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Scale, convert units,</text>
<text x="300" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">map status to quality</text>
<rect x="400" y="70" width="160" height="90" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="480" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">3. Bind to Asset</text>
<text x="480" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Tag to asset and metric</text>
<text x="480" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">in the model hierarchy</text>
<rect x="580" y="70" width="160" height="90" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="660" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">4. Enrich</text>
<text x="660" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Add state, order, SKU,</text>
<text x="660" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">shift, and provenance</text>
<rect x="760" y="70" width="160" height="90" rx="8" fill="#e8f1fb" stroke="#1f3a5f" />
<text x="840" y="98" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">5. Validate, Publish</text>
<text x="840" y="120" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Schema check, then</text>
<text x="840" y="138" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">publish to UNS or cloud</text>
<line x1="200" y1="115" x2="220" y2="115" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrC)" />
<line x1="380" y1="115" x2="400" y2="115" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrC)" />
<line x1="560" y1="115" x2="580" y2="115" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrC)" />
<line x1="740" y1="115" x2="760" y2="115" stroke="#1f3a5f" stroke-width="2.5" marker-end="url(#arrC)" />
<line x1="120" y1="160" x2="120" y2="185" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="300" y1="160" x2="300" y2="185" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="480" y1="160" x2="480" y2="185" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="660" y1="160" x2="660" y2="185" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<line x1="840" y1="160" x2="840" y2="185" stroke="#777777" stroke-width="1.5" stroke-dasharray="4 3" />
<rect x="40" y="185" width="160" height="90" rx="6" fill="#ffffff" stroke="#777777" />
<text x="120" y="212" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">DB10.DBD24</text>
<text x="120" y="232" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">raw: 13824</text>
<text x="120" y="252" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">status: 0x0</text>
<rect x="220" y="185" width="160" height="90" rx="6" fill="#ffffff" stroke="#777777" />
<text x="300" y="212" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">v: 75.0</text>
<text x="300" y="232" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">unit: degC</text>
<text x="300" y="252" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">q: GOOD</text>
<rect x="400" y="185" width="160" height="90" rx="6" fill="#ffffff" stroke="#777777" />
<text x="480" y="212" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">acme/baguio01/</text>
<text x="480" y="232" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">packaging/line1/</text>
<text x="480" y="252" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">filler/motor1/temp_c</text>
<rect x="580" y="185" width="160" height="90" rx="6" fill="#ffffff" stroke="#777777" />
<text x="660" y="212" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">state: EXECUTE</text>
<text x="660" y="232" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">order: PO-1042</text>
<text x="660" y="252" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">sku: SKU-77</text>
<rect x="760" y="185" width="160" height="90" rx="6" fill="#ffffff" stroke="#777777" />
<text x="840" y="212" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">schema: measurement.v1</text>
<text x="840" y="232" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">result: valid</text>
<text x="840" y="252" text-anchor="middle" font-family="monospace" font-size="11" fill="#1a1a1a">dest: UNS + cloud</text>
<text x="480" y="312" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f3a5f">Context dimensions added along the pipeline</text>
<rect x="25" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="77" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Identity</text>
<rect x="140" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="192" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Location</text>
<rect x="255" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="307" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Unit</text>
<rect x="370" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="422" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Quality</text>
<rect x="485" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="537" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Time</text>
<rect x="600" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="652" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">State</text>
<rect x="715" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="767" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Relationships</text>
<rect x="830" y="322" width="105" height="32" rx="6" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="882" y="343" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Provenance</text>
<text x="480" y="388" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1f3a5f">Where contextualization typically happens</text>
<rect x="40" y="398" width="350" height="64" rx="8" fill="#eaf7ee" stroke="#2f6b3f" />
<text x="215" y="422" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">PLC layer</text>
<text x="215" y="442" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">UDTs, scaling, state enumerations, status</text>
<rect x="400" y="398" width="350" height="64" rx="8" fill="#fff7e0" stroke="#b7791f" />
<text x="575" y="422" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Edge layer</text>
<text x="575" y="442" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Mapping, enrichment, validation, buffering</text>
<rect x="760" y="398" width="160" height="64" rx="8" fill="#f1ecfa" stroke="#5b3f99" />
<text x="840" y="422" text-anchor="middle" font-family="sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Platform</text>
<text x="840" y="442" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#333333">Joins, graph, history</text>
</svg>

#### Pipeline Logic with Quality Gate

```mermaid
flowchart TD
    A[Raw value from PLC or OPC UA] --> B[Read status and source timestamp]
    B --> C[Scale to engineering units]
    C --> D{Within valid range?}
    D -- No --> E[Flag quality as UNCERTAIN or BAD]
    D -- Yes --> F[Keep quality from source status]
    E --> G[Bind to asset and metric]
    F --> G
    G --> H[Enrich with state, order, product, provenance]
    H --> I{Schema valid?}
    I -- No --> J[Reject to dead-letter topic and alert]
    I -- Yes --> K[Publish contextualized message]
```

### Modeling Fundamentals

#### Core Concepts

| Concept | Definition | Example |
| --- | --- | --- |
| Entity | A thing worth modeling | Motor, filler, line |
| Type (class, template) | A reusable definition of an entity's structure | `MotorType` |
| Instance | A specific entity conforming to a type | `motor1` on `line1` |
| Attribute | Static property | `rated_power_kw = 7.5` |
| Measurement | Time-varying value | `temp_c` |
| State | Discrete condition from a defined set | `EXECUTE`, `HELD` |
| Event | Occurrence at a point in time | Alarm raised, batch started |
| Metric | Derived value | Hourly mean temperature, OEE |
| Relationship | Link between entities | Parent/child, feeds, is-part-of |

#### Relationship Types

- **Composition / hierarchy**: a line contains cells, which contain equipment (organizational and physical structure).
- **Inheritance**: `MotorType` extends `RotatingEquipmentType`, inheriting its measurements.
- **Topology and flow**: material or energy moves from one asset to another (conveyor feeds filler).
- **Association**: an asset is linked to a work order, a recipe, or a maintenance plan.
- **Temporal validity**: relationships change over time (a pump is moved to another line), so the model should record validity intervals.

#### Class Structure of an Asset Model

```mermaid
classDiagram
    class Enterprise
    class Site
    class Area
    class Line
    class Cell
    class Equipment
    class EquipmentType
    class MetricDefinition
    class Measurement
    Enterprise "1" o-- "many" Site : contains
    Site "1" o-- "many" Area : contains
    Area "1" o-- "many" Line : contains
    Line "1" o-- "many" Cell : contains
    Cell "1" o-- "many" Equipment : contains
    Equipment --> EquipmentType : instanceOf
    EquipmentType "1" *-- "many" MetricDefinition : defines
    Equipment "1" *-- "many" Measurement : produces
    Measurement --> MetricDefinition : conformsTo
```

### Standards and Model Frameworks

#### ISA-95 and ISA-88

**ISA-95** (IEC 62264) defines models for the interface between enterprise and control systems. Its equipment hierarchy commonly runs: enterprise, site, area, work center (such as a production line, process cell, or production unit), and work unit. It also defines object models for material, personnel, and process segments, and the MESA organization maintains B2MML, an XML implementation of its schemas.

**ISA-88** (IEC 61512) is the batch control standard. Its physical model uses enterprise, site, area, process cell, unit, equipment module, and control module, and it separates the physical model from procedural control.

Most UNS and cloud asset models borrow the ISA-95 hierarchy. Using every level is not required, and organizations often simplify or rename levels.

#### OPC UA Information Models

OPC UA is a platform-independent industrial communication standard with a built-in object-oriented address space. Several terms are often confused:

- NodeSet2 is the XML file format in which OPC UA models are written. It is a container and not content. [prosysopc](https://prosysopc.com/?p=57710)
- An OPC UA information model is any model expressed in that format, while a Companion Specification is an industry-standard model produced through a formal process, such as those for machinery, robotics, PackML, and Euromap. [prosysopc](https://prosysopc.com/?p=57710)
- CESMII Smart Manufacturing (SM) Profiles are reusable models aligned with OPC UA and ISA-95 but are not formal standards. All of them are OPC UA information models. [prosysopc](https://prosysopc.com/?p=57710)

CESMII describes SM Profiles as a way to carry data in context from source to consumption. A profile is a class definition (or a set of them) describing equipment, a process, or a manufactured good, with relationships of the kinds found in UML diagrams: inheritance, aggregation, interface implementation, and dependency. CESMII chose OPC UA Part 5 as the modeling language for these profiles. A joint working group with the OPC Foundation also produced a Cloud Library for storing, searching, and accessing information models. [SM Profiles +2](https://www.cesmii.org/technology-sm-profiles/)

Where a Companion Specification exists for the equipment in question, it is generally the best starting point because it has the widest tool and vendor support.

#### Asset Administration Shell (AAS)

The Asset Administration Shell is the digital-twin framework of Industrie 4.0, maintained with the Industrial Digital Twin Association (IDTA). An AAS groups information about an asset into **submodels**, each built from typed submodel elements, and each element can reference a **semantic ID** that points to a definition in a dictionary.

- IDTA publishes registered Submodel Templates for the AAS in a public repository. [github](https://github.com/admin-shell-io/submodel-templates)
- These templates centre on properties that are ideally made interoperable through dictionaries such as ECLASS and IEC CDD. [industrialdigitaltwin](https://industrialdigitaltwin.org/wp-content/uploads/2025/02/IDTA-02060-1-0_Submodel_AIModelNameplate.pdf)
- A recent template (IDTA 02020, April 2026) builds on version 3.1 of the AAS metamodel and API. [industrialdigitaltwin](https://industrialdigitaltwin.org/en/wp-content/uploads/sites/2/2026/04/IDTA-02020_Submodel_Capability_Description.pdf)

AAS is typically used for lifecycle and asset information (nameplates, technical data, documentation, capabilities), and is often complementary to a streaming model for live telemetry.

#### Platform and Protocol Models

| Model | Description | Notes |
| --- | --- | --- |
| AWS IoT SiteWise asset models | Asset models with properties (attributes, measurements, transforms, metrics) and hierarchies | Models are managed in the service; check current features for composite models and components |
| Azure Digital Twins / DTDL | JSON-LD-based Digital Twins Definition Language: interfaces with telemetry, properties, commands, relationships | DTDL versions differ; verify against current documentation |
| Sparkplug B templates | Reusable metric definitions (similar to UDTs) carried in the Sparkplug payload | Useful for defining equipment structures between edge nodes and host applications |
| MTConnect | Open standard with a semantic vocabulary for machine tools | Common in CNC and discrete machining |
| PackML (ISA-TR88.00.02) | Standard machine state model and modes for packaging and similar machinery | Provides a common state vocabulary |
| ISA-18.2 | Alarm management lifecycle and alarm state definitions | Informs alarm and event models |

### Semantic Interoperability

Structure alone does not guarantee that two systems mean the same thing by "temperature." Semantic interoperability relies on shared definitions.

#### Mechanisms

- **Controlled vocabularies and dictionaries**: ECLASS, IEC CDD (IEC 61360), and organization-specific glossaries define what a property means.
- **Semantic IDs**: stable identifiers (IRDIs or URIs) attached to properties so tools can resolve the definition.
- **Unit systems**: standardize on SI units and use a recognized unit vocabulary (such as UCUM or QUDT) to avoid ambiguity.
- **Enumerations**: define allowed values for states and modes (for example PackML states).
- **Ontologies and knowledge graphs**: represent entities and relationships formally (for example with RDF/OWL) and validate with constraint languages such as SHACL. This is a more advanced option for enterprises that need cross-domain reasoning.

#### Unit Conversion and Scaling

Linear scaling from raw counts $x$ to engineering units $y$:

$$y = y_{min} + (x - x_{min}) \cdot \frac{y_{max} - y_{min}}{x_{max} - x_{min}}$$

**Example**: an analog input with raw range 0 to 27648 (a typical normalized range on some Siemens modules; ranges depend on hardware and configuration) mapped to 0 to 150 °C. A raw value of 13824 gives $y = 0 + 13824 \cdot \frac{150}{27648} = 75.0$ °C.

Common unit conversions:

$$T_F = T_C \cdot \frac{9}{5} + 32$$



$$P_{kPa} = P_{psi} \cdot 6.894757$$

Store the canonical unit in the model, and keep the original raw value and unit in provenance when audits or recalibration may be needed.

### Contextualization Techniques

#### Structural Context

Bind each source tag to an asset and metric in the hierarchy. Mapping is usually table-driven, not hard-coded, so that hundreds or thousands of tags can be bound by rule, for example by parsing a naming convention.

#### Semantic Context

Attach units, descriptions, valid ranges, data types, and semantic IDs from the type definition. Normalize names (case, separators, language).

#### Operational Context

Add the conditions under which the value was produced:

- **Machine state and mode**, such as `EXECUTE` or `HELD`, so that analytics can exclude idle periods.
- **Production context**: order, product, recipe, batch, lot, shift.
- **Alarm context**: active alarms, priority, acknowledgment state (as defined by ISA-18.2 style models).

Operational context often comes from a different system than the measurement. The PLC may supply state, while MES supplies the order. Context therefore has to be joined by asset and time.

#### Temporal Context

- Use the **source timestamp** (PLC, OPC UA server, or gateway), not broker or ingestion time.
- Synchronize clocks (NTP, or PTP for precise alignment).
- Handle late, out-of-order, and duplicate data.
- Distinguish sampled values (periodic) from event-driven values (changes and occurrences) when aligning series.

#### Quality Context

OPC UA status codes encode severity in the top two bits of a 32-bit code: 00 is Good, 01 is Uncertain, and 10 is Bad. Map these to a simple vocabulary and add range, rate-of-change, and stuck-value checks at the edge.

#### Spatial and Topological Context

Capture line layout and material flow (for example from P&IDs or plant layouts) so analytics can trace a quality issue upstream.

#### Provenance and Lineage

Record the source system, tag address, mapping version, and gateway so that any value can be traced back and any mapping error can be corrected and reprocessed.

#### Where to Contextualize

| Location | Strengths | Limitations |
| --- | --- | --- |
| In the PLC (UDTs, scaling, state enums) | Consistent at the source, available to HMI and SCADA, deterministic | Consumes PLC memory and engineering effort; changes require controller updates; keep logic lean |
| At the edge (gateway or DataOps layer) | Central mapping, quick to change, handles many vendors, can enrich with MES context | Adds a managed component; needs governance and buffering |
| In the platform or cloud | Elastic joins, graph queries, long-history enrichment | Higher latency; raw data must be preserved so context can be recomputed |

A practical default is to scale and structure in the PLC where it is natural, and to bind, enrich, and validate at the edge. Joins against history and business systems are best done in the platform.

### PLC-Side Modeling

Well-structured PLC data makes everything downstream simpler. Group related variables in user-defined data types (UDTs) that mirror equipment types.

```iecst
TYPE E_UnitState :
(
    Stopped  := 0,
    Idle     := 1,
    Starting := 2,
    Execute  := 3,
    Held     := 4,
    Aborted  := 5
) := Stopped;
END_TYPE

TYPE ST_MotorModel :
STRUCT
    // Dynamic measurements in engineering units
    TempC     : REAL;
    CurrentA  : REAL;
    SpeedRpm  : REAL;
    // Per-measurement quality, project convention: 0 = BAD, 1 = UNCERTAIN, 2 = GOOD
    TempQ     : USINT;
    CurrentQ  : USINT;
    // State
    State     : E_UnitState;
    FaultCode : UINT;      // 0 = no fault
END_STRUCT
END_TYPE
```

Static attributes (such as rated power) are usually better stored in an asset registry than in live controller memory. Enumeration syntax and qualification rules differ between PLC platforms.

A scaling function with a configuration guard:

```iecst
FUNCTION F_ScaleLinear : REAL
VAR_INPUT
    Raw    : REAL;
    RawMin : REAL;
    RawMax : REAL;
    EngMin : REAL;
    EngMax : REAL;
END_VAR

IF RawMax = RawMin THEN
    F_ScaleLinear := EngMin;   // guard against a configuration error
ELSE
    F_ScaleLinear := EngMin + (Raw - RawMin) * (EngMax - EngMin) / (RawMax - RawMin);
END_IF;
END_FUNCTION
```

Tag naming conventions help automation. Instrument tags often follow ISA-5.1 style loop names (for example `TT-101` for a temperature transmitter), and PLC variable names can follow a consistent `Area_Equipment_Function` pattern so that edge mappings can be generated by parsing names.

### Type and Instance Definitions

A declarative model separates reusable types from the instances bound to real tags.

```yaml
types:
  RotatingEquipmentType:
    version: 1.0.0
    measurements:
      speed_rpm: {type: double, unit: rpm}
  MotorType:
    version: 1.2.0
    extends: RotatingEquipmentType
    attributes:
      rated_power_kw: {type: double, unit: kW}
    measurements:
      temp_c:    {type: double, unit: degC, range: [0, 150]}
      current_a: {type: double, unit: A,    range: [0, 60]}
    states:
      run_state: {enum: [STOPPED, IDLE, STARTING, EXECUTE, HELD, ABORTED]}

instances:
  acme/baguio01/packaging/line1/filler/motor1:
    type: MotorType
    attributes: {rated_power_kw: 7.5}
    bindings:
      temp_c:
        source: plc-line1-01
        addr: "DB10.DBD24"
        scale: {raw_min: 0, raw_max: 27648, eng_min: 0.0, eng_max: 150.0}
```

The equivalent interface in the Digital Twins Definition Language (DTDL) v2 shows how a platform-specific model expresses the same ideas:

```json
{
  "@context": "dtmi:dtdl:context;2",
  "@id": "dtmi:acme:Motor;1",
  "@type": "Interface",
  "displayName": "Motor",
  "contents": [
    { "@type": ["Telemetry", "Temperature"], "name": "tempC", "schema": "double", "unit": "degreeCelsius" },
    { "@type": "Property", "name": "ratedPowerKw", "schema": "double", "writable": false },
    { "@type": "Relationship", "name": "feeds", "target": "dtmi:acme:Gearbox;1" }
  ]
}
```

### Hands-On Example: Contextualizing a PLC Tag at the Edge

This example applies scaling, quality mapping, enrichment, provenance, and schema validation to a raw value.

```python
import json
import time

from jsonschema import validate, ValidationError

SCHEMA = {
    "$schema": "https://json-schema.org/draft/2020-12/schema",
    "type": "object",
    "required": ["asset", "metric", "v", "unit", "q", "ts", "schema"],
    "properties": {
        "asset":  {"type": "string", "pattern": r"^[a-z0-9_]+(/[a-z0-9_]+){3,}$"},
        "metric": {"type": "string", "pattern": r"^[a-z0-9_]+$"},
        "v":      {"type": ["number", "boolean", "string"]},
        "unit":   {"type": "string"},
        "q":      {"enum": ["GOOD", "UNCERTAIN", "BAD"]},
        "ts":     {"type": "integer"},
        "schema": {"const": "measurement.v1"},
        "ctx":    {"type": "object"},
        "prov":   {"type": "object"},
    },
    "additionalProperties": False,
}

MAPPING = {
    "DB10.DBD24": {
        "asset": "acme/baguio01/packaging/line1/filler/motor1",
        "metric": "temp_c",
        "unit": "degC",
        "scale": {"raw_min": 0, "raw_max": 27648, "eng_min": 0.0, "eng_max": 150.0},
    }
}

def quality_from_status(code: int) -> str:
    """OPC UA StatusCode severity: 0 = Good, 1 = Uncertain, 2 or 3 = Bad."""
    severity = (code >> 30) & 0b11
    return {0: "GOOD", 1: "UNCERTAIN"}.get(severity, "BAD")

def contextualize(addr: str, raw: float, status: int, ts_ms: int, ctx: dict) -> dict:
    m = MAPPING[addr]
    s = m["scale"]
    value = s["eng_min"] + (raw - s["raw_min"]) * (s["eng_max"] - s["eng_min"]) / (s["raw_max"] - s["raw_min"])

    quality = quality_from_status(status)
    if quality == "GOOD" and not (s["eng_min"] <= value <= s["eng_max"]):
        quality = "UNCERTAIN"   # out of configured range

    msg = {
        "asset": m["asset"],
        "metric": m["metric"],
        "v": round(value, 3),
        "unit": m["unit"],
        "q": quality,
        "ts": ts_ms,
        "schema": "measurement.v1",
        "ctx": {"state": ctx.get("state"), "order": ctx.get("order"), "sku": ctx.get("sku")},
        "prov": {"src": addr, "map_ver": "1.3.0", "gw": "gw-line1-01"},
    }
    validate(msg, SCHEMA)
    return msg

if __name__ == "__main__":
    ctx = {"state": "EXECUTE", "order": "PO-1042", "sku": "SKU-77"}
    try:
        out = contextualize("DB10.DBD24", 13824, 0x00000000, int(time.time() * 1000), ctx)
        print(json.dumps(out, indent=2))
    except ValidationError as err:
        print("rejected:", err.message)
```

**Output** (illustrative):

```json
{
  "asset": "acme/baguio01/packaging/line1/filler/motor1",
  "metric": "temp_c",
  "v": 75.0,
  "unit": "degC",
  "q": "GOOD",
  "ts": 1763366102000,
  "schema": "measurement.v1",
  "ctx": {"state": "EXECUTE", "order": "PO-1042", "sku": "SKU-77"},
  "prov": {"src": "DB10.DBD24", "map_ver": "1.3.0", "gw": "gw-line1-01"}
}
```

In production, the order and state context should come from a live source (an MES topic or a PLC state tag) that is cached at the edge and refreshed on change, and rejected messages should be routed to a dead-letter destination with an alert.

### Asset Registry and Joins

An asset registry holds types, instances, bindings, and their change history. A relational design is a common choice.

```sql
CREATE TABLE asset_type (
  type_id        TEXT PRIMARY KEY,
  name           TEXT NOT NULL,
  parent_type_id TEXT REFERENCES asset_type(type_id),
  version        TEXT NOT NULL
);

CREATE TABLE metric_def (
  type_id     TEXT REFERENCES asset_type(type_id),
  metric      TEXT,
  kind        TEXT CHECK (kind IN ('measurement','attribute','metric','event','state')),
  unit        TEXT,
  data_type   TEXT,
  semantic_id TEXT,
  PRIMARY KEY (type_id, metric)
);

-- Validity intervals preserve history when assets move or are renamed
CREATE TABLE asset (
  asset_id        TEXT,
  type_id         TEXT NOT NULL REFERENCES asset_type(type_id),
  parent_asset_id TEXT,
  path            TEXT NOT NULL,
  valid_from      TIMESTAMPTZ NOT NULL,
  valid_to        TIMESTAMPTZ,
  PRIMARY KEY (asset_id, valid_from)
);

CREATE TABLE tag_map (
  source_system TEXT,
  source_addr   TEXT,
  asset_id      TEXT NOT NULL,
  metric        TEXT NOT NULL,
  raw_min       DOUBLE PRECISION,
  raw_max       DOUBLE PRECISION,
  eng_min       DOUBLE PRECISION,
  eng_max       DOUBLE PRECISION,
  map_version   TEXT NOT NULL,
  PRIMARY KEY (source_system, source_addr)
);
```

**Joining measurements with production context by time interval**:

```sql
SELECT o.order_id,
       a.path,
       avg(t.value) AS avg_temp_c,
       max(t.value) AS max_temp_c
FROM telemetry t
JOIN asset a
  ON a.path = t.asset_path
JOIN production_order o
  ON o.line_path = split_part(t.asset_path, '/', 1) || '/' || split_part(t.asset_path, '/', 2)
|| '/' || split_part(t.asset_path, '/', 3) || '/' || split_part(t.asset_path, '/', 4)
 AND t.ts >= o.start_ts
 AND t.ts <  o.end_ts
WHERE t.metric = 'temp_c'
  AND t.quality = 'GOOD'
GROUP BY o.order_id, a.path;
```

This pattern attributes each measurement to the order that was active on its line at the measurement time. Storing a normalized `line_path` on the telemetry row or asset table avoids repeated string manipulation at query time.

### Model and Data Quality Metrics

Mapping coverage:

$$Cov = \frac{N_{mapped}}{N_{tags}}$$

Completeness of a series over a window:

$$C = \frac{N_{received}}{N_{expected}}$$

```sql
SELECT count(*) FILTER (WHERE m.source_addr IS NOT NULL) * 1.0 / count(*) AS mapping_coverage
FROM discovered_tags d
LEFT JOIN tag_map m
  ON m.source_system = d.source_system AND m.source_addr = d.source_addr;
```

Other useful indicators include the percentage of messages rejected by validation, the share of samples with non-GOOD quality, and the age of the latest value per asset (to detect stale data).

### Governance and Lifecycle

| Practice | Description |
| --- | --- |
| Ownership | Every type and subtree has a named owner (OT, IT, or domain team) |
| Naming standard | Documented rules for case, separators, allowed characters, hierarchy depth |
| Versioning | Semantic versions for types and mappings; breaking changes require a new major version |
| Schema validation | JSON Schema, Protobuf definitions, or SHACL shapes enforced at the edge and on ingestion |
| Change control | Reviewed process for adding, renaming, deprecating, and retiring assets and metrics |
| Testing | Unit tests for mappings and scaling, sample payload fixtures, regression runs on model changes |
| Lineage | Provenance fields and model version recorded with each message or batch |
| Reprocessing | Raw data retained so that corrected mappings can be re-applied to history |
| Documentation | Searchable registry of types, semantic IDs, units, and examples |

#### Scaling the Mapping Effort

- Generate mappings from PLC project exports (symbol tables, UDT definitions) and tag-name conventions with regular expressions.
- Use type templates so a new motor instance inherits all of its measurements and units automatically.
- Detect drift by comparing discovered tags to mapped tags on a schedule.
- Prefer importing existing models (Companion Specifications, SM Profiles, AAS submodel templates) over inventing new ones.

### Common Pitfalls and Best Practices

**Pitfalls**

- Publishing raw tag addresses and leaving interpretation to every consumer.
- Dropping quality codes, source timestamps, or units at the gateway.
- Encoding context only in names (for example `Line1_Motor1_Temp_F`) without a structured model.
- Hard-coding mappings in scripts that only one person understands.
- Mixing static attributes into high-rate telemetry streams.
- Ignoring asset changes over time, so historical data is attributed to the wrong location.
- Building a bespoke model when a standard one exists.
- Changing a model without versioning, which breaks downstream consumers.
- Scaling or converting units in multiple places with inconsistent results.

**Best Practices**

- Define types before instances, and instances before bindings.
- Keep one canonical unit per metric and record the original in provenance.
- Carry quality and source timestamps end to end.
- Validate against a versioned schema at the point of publication.
- Keep raw data so contextualization can be corrected and replayed.
- Start from established standards and extend them where needed.
- Automate mapping generation, and review it as code.
- Measure coverage, rejection rates, and staleness continuously.

Behavior of specific tools, protocols, and PLC platforms (for example UDT exposure through OPC UA, status-code handling, and cloud model features) varies by vendor and version. Validate designs against current vendor documentation in a test environment.

**Conclusion**

Data modeling and contextualization convert controller tags into trustworthy, reusable information. A sound approach defines asset types and instances, binds tags to them, normalizes units and quality, enriches values with state and business context, validates against schemas, and records provenance. Existing frameworks (ISA-95, ISA-88, OPC UA information models, Asset Administration Shell, and platform models) provide vocabulary and structure that reduce effort and improve interoperability. Because the model is a long-lived contract between OT and IT, governance, versioning, and the ability to reprocess raw data matter as much as the initial design.

**Related Topics**

- ISA-95 equipment hierarchy and object models
- ISA-88 batch physical and procedural models
- OPC UA information modeling, NodeSet2, and Companion Specifications
- CESMII Smart Manufacturing Profiles
- Asset Administration Shell and submodel templates
- Unified Namespace design and topic hierarchy
- Sparkplug B templates and birth/death state management
- Industrial DataOps platforms
- Semantic web technologies (RDF, OWL, SHACL) for industrial knowledge graphs
- Time synchronization and timestamp handling
- Alarm and event modeling (ISA-18.2)
- Data quality management and lineage

**Next Steps**

1. Inventory tags and group them into equipment types, then draft a type library.
2. Choose the hierarchy and naming convention, and adopt an existing standard model where one fits.
3. Prototype the edge mapping and validation for one machine, and measure coverage and rejection rates.
4. Add model versioning, automated mapping generation, and a dead-letter path before scaling to more assets.