## Data Contextualization and Semantic Layers


### Overview

**Key Points**

- **Data contextualization** is the process of binding raw industrial signals (tag values, events, files) to the metadata that gives them meaning: which asset, which property, which unit, which time base, which production context, and how trustworthy the value is.
- A **semantic layer** is a governed abstraction between physical or technical data (registers, tags, tables, topics) and the consumers of that data (analytics, MES, digital twins, AI). It exposes data in terms of engineering and business concepts, such as "Filler 01 product temperature in °C for batch B-1001", instead of `PLC1.DB10.DBD4`.
- Contextualization is the *act* (a pipeline). The semantic layer is the *durable artifact* (models, vocabularies, mappings, metric definitions, query interfaces) that makes the act repeatable and consistent.
- In Cyber-Physical Systems (CPS) and Industry 4.0, this is a prerequisite for interoperability, digital twins, cross-site analytics, and trustworthy AI, because machines, software, and people must interpret the same data identically.

### Definitions and Distinctions

| Term | Definition | Industrial Example |
| --- | --- | --- |
| Raw data | Value plus minimal technical metadata (address, timestamp, status) | `ns=2;s=PLC1.DB10.DBD4 = 183.4` |
| Context | Facts that qualify a value and determine how it may be interpreted | Asset, unit, batch, state, calibration status |
| Contextualized data | Raw data bound to context in a machine-readable form | JSON message with asset ID, property, unit, quality, batch |
| Taxonomy | Hierarchical classification of terms | Equipment classes: Machine > Filler > Rotary Filler |
| Vocabulary / Thesaurus | Controlled terms with synonyms and definitions | "Temp", "TT", "Temperature" all map to Temperature |
| Information model | Typed structure of objects, properties, methods, and relations | OPC UA ObjectType with variables and references |
| Ontology | Formal, logic-based model of concepts and relations that supports inference | OWL classes with `isPartOf`, `measures` relations |
| Knowledge graph | Instances of an ontology as a graph of entities and relationships | `filler01 isPartOf line1`, `tt101 observes productTemperature` |
| Semantic layer | Governed service exposing the model, mappings, units, and metrics to consumers | Unified model queried through SQL, SPARQL, GraphQL, or topic namespace |
| Master data | Slowly changing reference entities | Asset register, material master, product catalog |

**Raw versus contextualized example**

```text
Raw:            ns=2;s=PLC1.DB10.DBD4 -> 183.4   (t=1760000000123, status=0)
```

```json
{
  "asset_id": "filler01",
  "property": "product_temperature",
  "quantity_kind": "Temperature",
  "value": 84.11,
  "unit": "degC",
  "quality": "good",
  "source_ts": "2026-10-06T08:00:01.000Z",
  "context": { "batch_id": "B-2026-1001", "recipe": "R-12", "machine_state": "Execute" },
  "semantic_id": "https://example.org/sm/prop/ProductTemperature",
  "model_version": "1.3.0"
}
```

### The Semantic Gap in Industrial Data

Industrial environments accumulate heterogeneity over decades (brownfield). Typical problems:

- **Naming heterogeneity**: `TT101`, `Temp_Prod`, `T_PRODUCT`, `FILLER1.TEMP` may all be the same property.
- **Unit heterogeneity**: °F versus °C, psi versus bar versus kPa, implicit units embedded in tag names, or no units at all.
- **Protocol heterogeneity**: Modbus registers, OPC UA nodes, S7 data blocks, MQTT topics, and proprietary historian tags, each with different type systems.
- **Time heterogeneity**: device clocks, server timestamps, ingest timestamps, time zones, and sampling versus report-by-exception.
- **Context fragmentation**: asset registers live in CMMS, orders in MES, recipes in batch systems, and quality results in LIMS.
- **Implicit knowledge**: "Tag X is only valid when the machine is in mode Y" often exists only in an engineer's head or a PLC code comment.

**Integration scaling argument.** With $N$ data sources and $M$ consumers, point-to-point integration needs up to $N \times M$ mappings. A shared canonical semantic model needs one mapping per source and one per consumer:

$$\text{mappings}_{p2p} = N \cdot M \qquad \text{mappings}_{canonical} = N + M$$

For $N = 40$ and $M = 10$, that is 400 versus 50 mappings. The saving is real only if the canonical model is governed and kept stable.

### Dimensions of Context

| Dimension | Question Answered | Typical Source | Typical Binding Time |
| --- | --- | --- | --- |
| Identity / asset | Which physical or logical entity does this belong to? | Asset register, AAS, engineering data | Commissioning |
| Measurement semantics | What quantity, unit, datatype, range, resolution? | Instrument datasheet, OPC UA EngineeringUnits, QUDT | Design / commissioning |
| Hierarchy / location | Where in the plant structure? | ISA-95 hierarchy, plant model | Commissioning |
| Temporal | When was it measured, received, and valid? | Source and server timestamps, NTP/PTP | Runtime |
| Operational state | What mode or state was the machine in? | PackML state, PLC mode tags | Runtime |
| Production | Which order, batch, lot, product, recipe? | MES, ERP, batch system | Runtime or query time |
| Quality / validity | Is the value trustworthy? | OPC UA StatusCode, sensor diagnostics | Runtime |
| Provenance / lineage | How was this value derived? | Pipeline metadata, W3C PROV-O | Runtime |
| Lifecycle / maintenance | Calibration state, firmware, maintenance windows | CMMS, calibration records | Runtime or query time |
| Organizational | Shift, crew, cost center | HR, ERP, shift calendar | Query time |

**Binding time** matters architecturally:

- **Early binding**: context is attached at the edge or ingest. This gives fast consumption and self-describing messages, but stale context is baked into stored data.
- **Late binding**: context is joined at query time. This allows retroactive correction and re-modeling, but costs more at query time and depends on the availability of master data.
- A common hybrid binds **static** context (asset, unit, semantic ID) early and **transactional** context (order, batch, shift) late or in a separate time-versioned context stream.

### Interoperability Levels and RAMI 4.0

Interoperability is commonly described in levels: **technical** (bits can be exchanged), **syntactic** (structure is agreed), and **semantic** (meaning is agreed). Contextualization and semantic layers address the semantic level. RAMI 4.0 (Reference Architecture Model Industrie 4.0, DIN SPEC 91345) organizes concerns in layers: Asset, Integration, Communication, Information, Functional, and Business. Contextualization primarily operates in the **Information** layer, which holds data and models, and feeds the **Functional** layer, which provides services and applications.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 510" width="780" height="510" font-family="sans-serif" font-size="12">
<title>Semantic Layer Reference Architecture (svg_diagram)</title>
<text x="390" y="22" text-anchor="middle" font-size="15" font-weight="bold" fill="currentColor">Semantic Layer Reference Architecture (svg_diagram)</text>
<line x1="10" y1="480" x2="10" y2="40" stroke="currentColor" stroke-width="2" marker-end="url(#arr)" />
<rect x="22" y="36" width="736" height="56" rx="6" fill="#2e9e6b" fill-opacity="0.15" stroke="#2e9e6b" />
<text x="34" y="54" font-weight="bold" fill="currentColor">Consumption</text>
<text x="34" y="78" fill="currentColor">BI and analytics · MES/MOM · Digital twin · AI and LLM agents · Alerting and supervisory apps</text>
<rect x="22" y="104" width="736" height="112" rx="6" fill="#3b82c4" fill-opacity="0.15" stroke="#3b82c4" />
<text x="34" y="122" font-weight="bold" fill="currentColor">Semantic Layer</text>
<rect x="34" y="132" width="136" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="102" y="162" text-anchor="middle" fill="currentColor">Information Model</text>
<text x="102" y="180" text-anchor="middle" fill="currentColor">and Ontology</text>
<rect x="180" y="132" width="136" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="248" y="162" text-anchor="middle" fill="currentColor">Unit and Quantity</text>
<text x="248" y="180" text-anchor="middle" fill="currentColor">Registry</text>
<rect x="326" y="132" width="136" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="394" y="162" text-anchor="middle" fill="currentColor">Asset Hierarchy</text>
<text x="394" y="180" text-anchor="middle" fill="currentColor">(ISA-95 style)</text>
<rect x="472" y="132" width="136" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="540" y="162" text-anchor="middle" fill="currentColor">KPI / Metric</text>
<text x="540" y="180" text-anchor="middle" fill="currentColor">Definitions</text>
<rect x="618" y="132" width="136" height="70" rx="5" fill="#3b82c4" fill-opacity="0.2" stroke="#3b82c4" />
<text x="686" y="162" text-anchor="middle" fill="currentColor">Query APIs</text>
<text x="686" y="180" text-anchor="middle" fill="currentColor">SQL/SPARQL/GraphQL</text>
<rect x="22" y="228" width="736" height="60" rx="6" fill="#e08a1e" fill-opacity="0.15" stroke="#e08a1e" />
<text x="34" y="246" font-weight="bold" fill="currentColor">Contextualization Engine</text>
<text x="34" y="272" fill="currentColor">Tag mapping · Unit normalization · Time alignment · Quality mapping · Enrichment and joins</text>
<rect x="22" y="300" width="736" height="52" rx="6" fill="#8a5cc4" fill-opacity="0.15" stroke="#8a5cc4" />
<text x="34" y="318" font-weight="bold" fill="currentColor">Storage</text>
<text x="34" y="340" fill="currentColor">Time-series DB · Lakehouse · Knowledge or property graph · Document and object store</text>
<rect x="22" y="364" width="736" height="52" rx="6" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="34" y="382" font-weight="bold" fill="currentColor">Connectivity and Transport</text>
<text x="34" y="404" fill="currentColor">OPC UA · MQTT/Sparkplug B · MTConnect · Modbus · Kafka · REST</text>
<rect x="22" y="428" width="736" height="52" rx="6" fill="#808080" fill-opacity="0.15" stroke="#808080" />
<text x="34" y="446" font-weight="bold" fill="currentColor">Sources</text>
<text x="34" y="468" fill="currentColor">Sensors · PLCs · SCADA · CNC and robots · MES · ERP · CMMS · historians</text>
<text x="390" y="500" text-anchor="middle" font-size="11" fill="currentColor">Left arrow: data and accumulated context flow upward</text>
</svg>

**Runtime flow of a single value**

```mermaid
sequenceDiagram
    participant PLC
    participant EDGE as Edge Contextualizer
    participant REG as Mapping Registry
    participant MD as Master Data (MES/ERP)
    participant UNS as Unified Namespace Broker
    participant APP as Consumers
    PLC->>EDGE: raw value (tag, v, t, q)
    EDGE->>REG: resolve(tag)
    REG-->>EDGE: asset, property, unit, semanticId, modelVersion
    EDGE->>MD: lookup active batch and order (cached)
    MD-->>EDGE: batch_id, recipe
    EDGE->>EDGE: normalize unit, align time, map quality
    EDGE->>UNS: publish contextualized message
    UNS-->>APP: subscribe via hierarchical topic
```

**Core entity-relationship skeleton of a contextual model**

```mermaid
erDiagram
    SITE ||--o{ AREA : contains
    AREA ||--o{ LINE : contains
    LINE ||--o{ ASSET : contains
    ASSET ||--o{ PROPERTY : has
    PROPERTY }o--|| QUANTITY_KIND : measures
    PROPERTY }o--o| UNIT : expressedIn
    PROPERTY ||--o{ OBSERVATION : produces
    BATCH ||--o{ OBSERVATION : contextualizes
    ASSET }o--o{ WORK_ORDER : executes
    BATCH }o--|| WORK_ORDER : fulfills
```

**Design rule for CPS.** Hard real-time control loops (PLC scan cycles in milliseconds) must not depend on runtime semantic resolution. Semantic resolution is precomputed or cached and used on supervisory, MES, analytics, and twin-synchronization paths. Total latency of a contextualized observation can be budgeted as:

$$L_{total} = L_{acq} + L_{transport} + L_{ctx} + L_{store}$$

Actual values depend on network, hardware, and software stack and must be measured per deployment.

### Semantic Modeling Foundations

**Identifiers.** Use stable, opaque identifiers (URIs/IRIs, UUIDs, IRDIs) for entities and concepts. Human-readable names are labels, not identities. Renaming an asset must not break history.

**RDF triples and graphs.** An RDF statement is a triple $(s, p, o)$ of subject, predicate, and object. A knowledge graph is a set of such triples, $G \subseteq (V \cup I) \times P \times (V \cup I \cup L)$, where $V$ denotes resources, $I$ IRIs, $P$ predicates, and $L$ literals. A property graph attaches key-value properties directly to nodes and edges.

| Aspect | RDF / OWL / SHACL | Property Graph |
| --- | --- | --- |
| Schema | Ontology (OWL/RDFS), standard vocabularies | Often schema-light or database-defined |
| Interchange | Standardized serializations (Turtle, JSON-LD) | Mostly product-specific |
| Reasoning | Standard inference (RDFS/OWL profiles) | Typically application logic |
| Validation | SHACL | Constraints defined by the database |
| Query | SPARQL | Cypher, Gremlin, GQL (product-dependent) |
| Fit | Cross-organization semantics, standards alignment | Operational traversal, application-centric twins |

Which fits a given workload depends on data volume, query patterns, and tooling. Benchmark with representative queries before committing.

**Open-world versus closed-world.** OWL reasoning follows the open-world assumption: missing facts are unknown, not false. SHACL validates data against shapes and is the usual tool for "this must be present" rules. Use OWL for inference and classification, and SHACL for data quality gates.

**Modeling guidance**

- Separate **type** (e.g., `Filler`), **instance** (`filler01`), and **observation** (a value at a time).
- Model **relationships** explicitly (`isPartOf`, `feeds`, `hosts`, `observes`) rather than encoding them in names.
- Keep time-series values out of the graph. Store them in a time-series store and link by identifier, because graph stores are generally not optimized for high-rate numeric samples.
- Reuse standard vocabularies (SOSA/SSN, QUDT, ECLASS, IEC CDD, ISA-95) before inventing local terms.

### Industrial Standards and Information Models

#### OPC UA Information Models

OPC UA (IEC 62541) is a platform-independent communication and modeling standard. A server exposes an **address space** of nodes connected by typed references.

- **NodeClasses**: Object, Variable, Method, ObjectType, VariableType, ReferenceType, DataType, View.
- **Common references**: `Organizes`, `HasComponent`, `HasProperty`, `HasTypeDefinition`, `HasSubtype`.
- **Semantics for measurements**: `AnalogItemType` variables carry `EngineeringUnits` (an `EUInformation` structure referencing UN/CEFACT Recommendation 20 unit codes), `EURange`, and `InstrumentRange`.
- **Companion specifications** standardize domain models, for example OPC UA for Machinery, Robotics, and Machine Tools.
- **Quality**: every value carries a `StatusCode`. The top two bits encode severity: `00` Good, `01` Uncertain, `10` Bad.
- **Timestamps**: `SourceTimestamp` (device or data source) and `ServerTimestamp` (server) must be distinguished.

```json
{
  "nodeId": "ns=2;s=Filler01.ProductTemperature",
  "browseName": "2:ProductTemperature",
  "nodeClass": "Variable",
  "typeDefinition": "AnalogItemType",
  "dataType": "Double",
  "properties": {
    "EngineeringUnits": {
      "namespaceUri": "http://www.opcfoundation.org/UA/units/un/cefact",
      "unitId": 4408652,
      "displayName": "°C"
    },
    "EURange": { "low": 0.0, "high": 150.0 }
  }
}
```

The `unitId` 4408652 is the integer formed from the ASCII bytes of the UN/CEFACT common code `CEL` (degree Celsius). The JSON above is an illustrative rendering of browse results, not a normative encoding.

#### ISA-95 / IEC 62264

ISA-95 defines models for integrating enterprise and control systems. Its role-based equipment hierarchy is Enterprise > Site > Area > Work Center > Work Unit. Plants often use friendlier levels (Line, Cell) in practice. ISA-95 object models cover Equipment, Material, Personnel, Physical Asset, Process Segment, and operations schedule and performance. These supply the **production** and **hierarchy** context dimensions. The related batch standard ISA-88 (IEC 61512) defines recipe and physical models (Process Cell, Unit, Equipment Module, Control Module).

#### PackML and Machine State Models

PackML (ISA TR88.00.02) defines a standard machine state model with states such as Idle, Starting, Execute, Completing, Complete, Resetting, Stopping, Stopped, Aborting, Aborted, Holding, Held, Unholding, Suspending, Suspended, Unsuspending, and Clearing. Mapping vendor-specific PLC state integers to a standard state vocabulary is a core contextualization step, and it feeds availability and downtime analysis.

| PackML State | Example State Class (policy-dependent) |
| --- | --- |
| Execute | productive |
| Idle, Held, Suspended, Complete | standby |
| Stopped, Aborted, Clearing | downtime |
| Starting, Resetting, Unholding | transitional |

The state class assignment is a plant policy decision, and it must be recorded in the semantic layer, not buried in query code.

#### Asset Administration Shell (AAS, IEC 63278)

The AAS is the Industry 4.0 digital representation of an asset. It is composed of **submodels** (e.g., Digital Nameplate, Technical Data) containing **submodel elements** (Property, MultiLanguageProperty, SubmodelElementCollection, and others). Each element can carry a **semanticId** pointing to a global definition (ECLASS IRDI, IEC CDD, IDTA template), which is how two parties agree on meaning without sharing a database.

```json
{
  "modelType": "Submodel",
  "id": "https://example.org/aas/sm/filler01/nameplate",
  "idShort": "Nameplate",
  "semanticId": {
    "type": "ExternalReference",
    "keys": [{ "type": "GlobalReference", "value": "https://admin-shell.io/idta/nameplate/3/0/Nameplate" }]
  },
  "submodelElements": [
    {
      "modelType": "MultiLanguageProperty",
      "idShort": "ManufacturerName",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference", "value": "0173-1#02-AAO677#002" }]
      },
      "value": [{ "language": "en", "text": "Example Machines Ltd." }]
    }
  ]
}
```

Identifiers and structures here are illustrative. Verify them against the current published IDTA submodel templates and AAS metamodel version before use, as serialization details differ between AAS versions.

#### MQTT, Sparkplug B, and the Unified Namespace

- **MQTT** is a lightweight publish/subscribe protocol with hierarchical topics.
- **Sparkplug B** (Eclipse specification) defines a topic namespace `spBv1.0/{group_id}/{message_type}/{edge_node_id}/{device_id}`, a Protobuf payload with typed metrics, optional metric properties, templates (reusable structured types, comparable to UDTs), and state management via birth and death messages (`NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, `STATE`).
- **Unified Namespace (UNS)** is an architectural pattern in which one hierarchical namespace, typically over an MQTT broker, serves as the shared, real-time source of truth for current plant state. Topic path conveys hierarchy context; payload conveys value and metadata.

| Topic Level | Example | Convention |
| --- | --- | --- |
| Enterprise | `acme` | lowercase, no spaces |
| Site | `planta` | stable site identifier |
| Area | `packaging` |  |
| Line | `line1` |  |
| Cell / Asset | `filler01` |  |
| Metric | `product_temperature` | snake_case property name from the model |

Avoid spaces, the wildcard characters `+` and `#`, and a leading `$` (reserved by brokers for system topics). Keep topic depth modest, and treat the topic hierarchy as a *view* of the model, not the model itself.

#### MTConnect

MTConnect is a standard for exposing manufacturing equipment data. Its semantic model organizes **Devices > Components > DataItems**, with DataItem categories SAMPLE (continuous values), EVENT (discrete states), and CONDITION (health), and standardized types (e.g., `Temperature`, `Execution`, `ControllerMode`) and units.

#### W3C SOSA/SSN, QUDT, Brick, and WoT

- **SOSA/SSN** (W3C) models sensors, observations, observable properties, and features of interest: `sosa:Sensor`, `sosa:Observation`, `sosa:madeBySensor`, `sosa:observedProperty`, `sosa:hasFeatureOfInterest`, `sosa:hasSimpleResult`, `sosa:resultTime`, `sosa:Platform`, `sosa:hosts`.
- **QUDT** is an ontology and unit/quantity-kind vocabulary with conversion data, e.g., `unit:DEG_C`, `quantitykind:Temperature`.
- **Brick Schema** is an ontology for building and facility points and their relationships (`brick:hasPoint`, `brick:isPartOf`, `brick:feeds`), relevant for plant utilities and facility systems.
- **W3C Web of Things Thing Description** is a JSON-LD description of a device's properties, actions, and events with protocol bindings and semantic annotations.
- **DTDL** (Digital Twin Definition Language) describes twin interfaces with Telemetry, Property, Relationship, and Component elements.
- **Classification dictionaries**: ECLASS and IEC Common Data Dictionary (IEC 61360 family) provide globally identified property and class definitions used as AAS semantic IDs.
- **W3C PROV-O** captures provenance (`prov:wasDerivedFrom`, `prov:wasGeneratedBy`), useful for derived or calculated tags.

### Contextualization Techniques

#### 1. Tag Normalization and Naming Parsing

Instrument tags frequently follow ISA-5.1 style identification (e.g., `TIC-101`: first letter = measured variable T, succeeding letters = function I, C, then loop number). Parsing yields hints, not truth. Parsed fields should be validated against engineering documents.

```python
import re

ISA_TAG = re.compile(r"^(?P<var>[A-Z])(?P<func>[A-Z]{1,3})-(?P<loop>\d+)(?P<suffix>[A-Z]?)$")
VARIABLE = {"T": "Temperature", "P": "Pressure", "F": "Flow", "L": "Level"}

def parse_tag(tag: str):
    m = ISA_TAG.match(tag)
    if not m:
        return None
    d = m.groupdict()
    d["quantity_kind_hint"] = VARIABLE.get(d["var"])
    return d

print(parse_tag("TIC-101"))
```

**Output**

```text
{'var': 'T', 'func': 'IC', 'loop': '101', 'suffix': '', 'quantity_kind_hint': 'Temperature'}
```

#### 2. Unit Normalization

Convert every measurement to a canonical unit per quantity kind. Linear (affine) conversions take the form:

$$y = a\,x + b$$

For Fahrenheit to Celsius, $a = \tfrac{5}{9}$ and $b = -\tfrac{160}{9}$:

$$T_C = (T_F - 32)\cdot\tfrac{5}{9}$$

Pressure conversions are multiplicative ($b = 0$), e.g., $p_{kPa} = 6.894757\,p_{psi}$. Rules:

- Convert only within the same **quantity kind**. Never convert between dimensionally incompatible units.
- Distinguish **absolute** from **gauge** pressure and **temperature differences** from absolute temperatures (a difference of 1 °F equals $\tfrac{5}{9}$ K with no offset).
- Store the canonical unit and, where audit matters, the source unit.

#### 3. Time Alignment

Sources report on different clocks and cadences. Align on a common UTC time base and decide per signal type how to resample.

For continuous signals, **linear interpolation** between samples $(t_i, x_i)$ and $(t_{i+1}, x_{i+1})$:

$$\hat{x}(t) = x_i + \frac{t - t_i}{t_{i+1} - t_i}\,(x_{i+1} - x_i), \quad t_i \le t \le t_{i+1}$$

For discrete states and setpoints, use **zero-order hold** (last value carried forward):

$$\hat{x}(t) = x_i, \quad t_i \le t < t_{i+1}$$

Clock-offset correction applies $t_{corrected} = t_{source} + \delta$, where $\delta$ is estimated from a reference such as NTP or IEEE 1588 PTP. Always preserve source and ingest timestamps separately, so latency and clock problems remain diagnosable.

#### 4. Asset and Hierarchy Mapping

A mapping registry links each source address to an asset, property, and semantic ID. Hierarchy context is derived by traversing `isPartOf` relations, so moving a machine to another line is a model change, not a data rewrite.

#### 5. State and Event Contextualization

Convert raw state integers and alarms to a standard vocabulary, then derive **event frames** (intervals with start, end, and attributes) such as "Execute from 08:00 to 08:42". Event frames are the backbone of downtime analysis, batch genealogy, and cycle-time analytics.

#### 6. Production Context Binding

Attach order, batch, lot, and recipe context by interval join: each observation is assigned to the batch whose interval $[t_{start}, t_{end}]$ contains the observation time. Edge cases to handle explicitly are overlapping batches (parallel units), gaps between batches, and late-arriving batch records.

#### 7. Entity Resolution and Master Data Linking

The same asset appears as `FILLER-01` in the historian, `10004523` in the ERP, and `Filler 1` in the CMMS. Maintain a cross-reference table or use a global identifier plus **sameAs** style links. Resolution can be rule-based, key-based, or similarity-based with human approval.

#### 8. Quality and Validity Handling

Map protocol-specific quality to a small normalized vocabulary (`good`, `uncertain`, `bad`, `substituted`, `stale`), and carry it with every value. Downstream calculations must define behavior for non-good values (exclude, flag, or impute) in the metric definition.

#### 9. Static Enrichment

Attach nameplate, calibration date, instrument range, setpoint limits, and criticality from master data. Range and limit context enables automatic plausibility checks.

#### 10. Derived and Calculated Context

Calculated values (OEE, energy per unit, rolling averages) must declare their inputs, formula, version, and window. Recording derivation (e.g., with PROV-O concepts) maintains lineage.

### Semantic Layer Components

| Component | Responsibility | Typical Artifact |
| --- | --- | --- |
| Model repository | Types, classes, relations, versioned and reviewed | OWL/Turtle, DTDL, JSON Schema, OPC UA NodeSet |
| Mapping registry | Source address to model element | YAML/JSON, database table, R2RML |
| Unit and quantity registry | Canonical units, conversions, quantity kinds | QUDT or UN/CEFACT-based table |
| Hierarchy and master data | Plant structure and reference entities | Graph or relational dimension tables |
| Metric layer | Governed KPI definitions | Declarative metric specifications |
| Serving interfaces | Consumption APIs | SQL views, SPARQL endpoint, GraphQL, UNS topics |
| Validation | Gatekeeping of model and data | SHACL shapes, schema tests, contract tests |
| Governance | Ownership, versioning, lineage, access control | Catalog, change workflow, policies |

**Automation-friendly mapping registry**

```yaml
registry_version: 1.3.0
mappings:
  - source:
      system: plc1
      address: "DB10.DBD4"
      protocol: s7
    target:
      asset_id: filler01
      property: product_temperature
      quantity_kind: Temperature
      source_unit: degF
      canonical_unit: degC
      semantic_id: "https://example.org/sm/prop/ProductTemperature"
    validity:
      range: { min: 0.0, max: 150.0, unit: degC }
      requires_state: [Execute, Held]
    quality:
      map: { good: "0x0", uncertain: "0x4", bad: "0x8" }
    owner: process-engineering
    status: approved
```

**Declarative metric definition (illustrative schema, not tied to any specific tool)**

```yaml
metrics:
  - name: availability
    version: 1.0.0
    entity: line
    description: Share of planned production time spent in a productive state
    formula: run_time_s / planned_time_s
    inputs:
      run_time_s:
        source: fact.machine_state
        field: duration_s
        aggregation: sum
        filter: "state_class = 'productive'"
      planned_time_s:
        source: fact.machine_state
        field: duration_s
        aggregation: sum
        filter: "state_class <> 'planned_stop'"
    unit: ratio
    validity: { min: 0, max: 1 }
    owner: manufacturing-engineering
```

**OEE as a semantic-layer metric.** With availability $A$, performance $P$, and quality $Q$:

$$A = \frac{T_{run}}{T_{planned}}, \qquad P = \frac{N_{total}\, t_{ideal}}{T_{run}}, \qquad Q = \frac{N_{good}}{N_{total}}$$



$$OEE = A \cdot P \cdot Q = \frac{N_{good}\, t_{ideal}}{T_{planned}}$$

where $t_{ideal}$ is the ideal cycle time per unit. The simplification shows that OEE equals the time that would have been needed to produce the good units at ideal speed, divided by planned time. The strength of a semantic layer is that "planned time", "productive state", and "ideal cycle time" are defined *once* and every dashboard computes OEE identically.

**SQL semantic views (PostgreSQL syntax)**

```sql
CREATE VIEW sem.oee_components AS
WITH state AS (
  SELECT line_id, shift_id,
         SUM(duration_s) FILTER (WHERE state_class = 'productive')   AS run_s,
         SUM(duration_s) FILTER (WHERE state_class <> 'planned_stop') AS planned_s
  FROM fact.machine_state
  GROUP BY line_id, shift_id
), output AS (
  SELECT line_id, shift_id,
         SUM(total_count) AS total_cnt,
         SUM(good_count)  AS good_cnt
  FROM fact.production_count
  GROUP BY line_id, shift_id
)
SELECT s.line_id, s.shift_id,
       s.run_s::numeric / NULLIF(s.planned_s, 0)               AS availability,
       (o.total_cnt * l.ideal_cycle_s) / NULLIF(s.run_s, 0)    AS performance,
       o.good_cnt::numeric / NULLIF(o.total_cnt, 0)            AS quality
FROM state s
JOIN output o USING (line_id, shift_id)
JOIN dim.line l USING (line_id);

CREATE VIEW sem.oee AS
SELECT line_id, shift_id, availability, performance, quality,
       availability * performance * quality AS oee
FROM sem.oee_components;
```

### Implementation Patterns

| Pattern | Description | Strengths | Trade-offs |
| --- | --- | --- | --- |
| Edge contextualization | Map, convert, and enrich at or near the source | Low latency, bandwidth reduction, local autonomy | Distributed mapping management, limited access to enterprise master data |
| Central contextualization | Ingest raw, enrich in a platform | Single place for models and master data, easy reprocessing | Raw data transport cost, latency, central dependency |
| Hybrid | Static context at edge, transactional context centrally | Balanced | Two places to govern |
| Unified Namespace | Hierarchical broker namespace with contextualized payloads | Decoupled publishers and subscribers, real-time current state | Not a historian or query engine, topic design discipline required |
| Virtual knowledge graph | Map relational sources to RDF on demand (e.g., R2RML or Ontop-style mappings) and rewrite SPARQL to SQL | No data duplication, single logical view | Query performance depends on mapping and source schema |
| Materialized knowledge graph | Load entities and relations into a graph store | Fast traversal, flexible reasoning | Synchronization and storage cost |
| Digital twin graph | Twin instances and relationships synchronized to physical state | Simulation, what-if, monitoring | Model fidelity and sync governance |
| Data product | Contextualized dataset published with contract, owner, and SLA | Clear ownership, reuse | Organizational overhead |

**Decision guidance**

- Need sub-second local reaction or intermittent connectivity: contextualize at the edge.
- Need retroactive re-modeling of history: store raw data plus context-versioned mappings.
- Need cross-site and cross-partner semantics: anchor models to standard vocabularies (AAS semantic IDs, QUDT, SOSA).
- Need explainable traversal ("what is upstream of this quality defect?"): add a graph representation of relationships.

### Hands-On Examples

#### Pandas Contextualization Pipeline

**Example**

```python
import pandas as pd

# 1. Raw narrow-format ingest
raw = pd.DataFrame({
    "source_tag": ["PLC1.DB10.DBD4", "PLC1.DB10.DBD4", "PLC1.DB10.DBD8", "PLC1.DB10.DBD4"],
    "ts": pd.to_datetime([
        "2026-10-06T08:00:01Z", "2026-10-06T08:00:02Z",
        "2026-10-06T08:00:02Z", "2026-10-06T08:15:00Z"], utc=True),
    "value": [183.4, 183.9, 4.2, 184.6],
    "status": [0x00000000, 0x00000000, 0x40000000, 0x00000000],
})

# 2. Mapping registry (normally loaded from the governed registry file)
registry = pd.DataFrame([
    {"source_tag": "PLC1.DB10.DBD4", "asset_id": "filler01", "property": "product_temperature",
     "quantity_kind": "Temperature", "source_unit": "degF", "canonical_unit": "degC",
     "semantic_id": "https://example.org/sm/prop/ProductTemperature", "model_version": "1.3.0"},
    {"source_tag": "PLC1.DB10.DBD8", "asset_id": "filler01", "property": "line_pressure",
     "quantity_kind": "Pressure", "source_unit": "psi", "canonical_unit": "kPa",
     "semantic_id": "https://example.org/sm/prop/LinePressure", "model_version": "1.3.0"},
])

# 3. Unit conversion table: y = a*x + b
UNIT_CONVERSIONS = {
    ("degF", "degC"): (5 / 9, -160 / 9),
    ("psi", "kPa"): (6.894757293168361, 0.0),
    ("bar", "kPa"): (100.0, 0.0),
    ("degC", "degC"): (1.0, 0.0),
    ("kPa", "kPa"): (1.0, 0.0),
}

def to_canonical(row):
    a, b = UNIT_CONVERSIONS[(row["source_unit"], row["canonical_unit"])]
    return a * row["value"] + b

def quality(status: int) -> str:
    severity = (status >> 30) & 0b11   # OPC UA StatusCode severity bits
    return {0: "good", 1: "uncertain", 2: "bad"}.get(severity, "bad")

# 4. Join mapping, track unmapped tags
df = raw.merge(registry, on="source_tag", how="left", validate="many_to_one")
unmapped = df[df["asset_id"].isna()]
df = df.dropna(subset=["asset_id"]).copy()
df["value_canonical"] = df.apply(to_canonical, axis=1)
df["quality"] = df["status"].map(quality)

# 5. Late-bound production context via interval join
batches = pd.DataFrame({
    "batch_id": ["B-2026-1001", "B-2026-1002"],
    "start_ts": pd.to_datetime(["2026-10-06T07:45:00Z", "2026-10-06T08:10:00Z"], utc=True),
    "end_ts":   pd.to_datetime(["2026-10-06T08:09:59Z", "2026-10-06T09:30:00Z"], utc=True),
    "recipe": ["R-12", "R-14"],
}).sort_values("start_ts")

df = df.sort_values("ts")
df = pd.merge_asof(df, batches, left_on="ts", right_on="start_ts", direction="backward")
outside = df["ts"] > df["end_ts"]
df.loc[outside, ["batch_id", "recipe"]] = pd.NA
df = df.drop(columns=["start_ts", "end_ts"])

print(df[["ts", "asset_id", "property", "value_canonical", "canonical_unit", "quality", "batch_id"]])
```

**Output** (row order of equal timestamps may vary between runs and pandas versions)

| ts | asset_id | property | value_canonical | canonical_unit | quality | batch_id |
| --- | --- | --- | --- | --- | --- | --- |
| 2026-10-06 08:00:01+00:00 | filler01 | product_temperature | 84.11 | degC | good | B-2026-1001 |
| 2026-10-06 08:00:02+00:00 | filler01 | product_temperature | 84.39 | degC | good | B-2026-1001 |
| 2026-10-06 08:00:02+00:00 | filler01 | line_pressure | 28.96 | kPa | uncertain | B-2026-1001 |
| 2026-10-06 08:15:00+00:00 | filler01 | product_temperature | 84.78 | degC | good | B-2026-1002 |

Behavior of `merge_asof` with mixed datetime resolutions or time zones can differ by pandas version, so keep both keys as UTC-aware timestamps of the same unit.

#### MQTT Edge Contextualizer Publishing to a Unified Namespace

**Example**

```python
import json
from datetime import datetime, timezone
import paho.mqtt.client as mqtt   # written for paho-mqtt 2.x callback API

CONTEXT_TOPIC = "acme/planta/packaging/line1/context/batch"

RAW_TO_MODEL = {
    "raw/plc1/db10/dbd4": {
        "uns_topic": "acme/planta/packaging/line1/filler01/product_temperature",
        "asset_id": "filler01",
        "property": "product_temperature",
        "quantity_kind": "Temperature",
        "source_unit": "degF",
        "unit": "degC",
        "semantic_id": "https://example.org/sm/prop/ProductTemperature",
    },
}
CONVERT = {
    ("degF", "degC"): lambda x: (x - 32.0) * 5.0 / 9.0,
    ("degC", "degC"): lambda x: x,
}
context_cache = {"batch_id": None, "order_id": None}

def map_quality(q: int) -> str:
    return {0: "good", 1: "uncertain"}.get((q >> 30) & 0b11, "bad")

def on_connect(client, userdata, flags, reason_code, properties):
    client.subscribe([("raw/#", 0), (CONTEXT_TOPIC, 1)])

def on_message(client, userdata, msg):
    if msg.topic == CONTEXT_TOPIC:                       # retained late-bound context
        context_cache.update(json.loads(msg.payload))
        return
    spec = RAW_TO_MODEL.get(msg.topic)
    if spec is None:                                     # make coverage gaps observable
        client.publish("acme/planta/_unmapped",
                       json.dumps({"source_topic": msg.topic, "payload": msg.payload.decode()}))
        return
    raw = json.loads(msg.payload)                        # {"v": 183.4, "t": 1760000000123, "q": 0}
    out = {
        "asset_id": spec["asset_id"],
        "property": spec["property"],
        "quantity_kind": spec["quantity_kind"],
        "value": round(CONVERT[(spec["source_unit"], spec["unit"])](raw["v"]), 3),
        "unit": spec["unit"],
        "quality": map_quality(raw.get("q", 0)),
        "source_ts": datetime.fromtimestamp(raw["t"] / 1000, tz=timezone.utc).isoformat(),
        "ingest_ts": datetime.now(timezone.utc).isoformat(),
        "context": dict(context_cache),
        "semantic_id": spec["semantic_id"],
        "model_version": "1.3.0",
    }
    client.publish(spec["uns_topic"], json.dumps(out), qos=1, retain=True)

client = mqtt.Client(mqtt.CallbackAPIVersion.VERSION2)
client.on_connect = on_connect
client.on_message = on_message
client.connect("localhost", 1883)
client.loop_forever()
```

Callback signatures and constructor arguments changed between paho-mqtt major versions, so adjust for the installed version. Retained messages preserve last-known state for new subscribers but are not a substitute for a historian.

#### Knowledge Graph with SOSA and QUDT

```turtle
@prefix ex:   <https://example.org/plant#> .
@prefix sosa: <http://www.w3.org/ns/sosa/> .
@prefix qudt: <http://qudt.org/schema/qudt/> .
@prefix unit: <http://qudt.org/vocab/unit/> .
@prefix qk:   <http://qudt.org/vocab/quantitykind/> .
@prefix rdfs: <http://www.w3.org/2000/01/rdf-schema#> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .

ex:packagingArea a ex:Area ; rdfs:label "Packaging" .
ex:line1   a ex:ProductionLine ; ex:isPartOf ex:packagingArea ; rdfs:label "Line 1" .
ex:filler01 a ex:Filler, sosa:Platform ; ex:isPartOf ex:line1 ; sosa:hosts ex:tt101 .

ex:productTemperature a sosa:ObservableProperty ;
    qudt:hasQuantityKind qk:Temperature .

ex:tt101 a sosa:Sensor ;
    rdfs:label "TT-101" ;
    sosa:observes ex:productTemperature .

ex:obs-0001 a sosa:Observation ;
    sosa:madeBySensor ex:tt101 ;
    sosa:observedProperty ex:productTemperature ;
    sosa:hasFeatureOfInterest ex:filler01 ;
    sosa:resultTime "2026-10-06T08:00:01Z"^^xsd:dateTime ;
    sosa:hasSimpleResult "84.11"^^xsd:decimal ;
    qudt:unit unit:DEG_C ;
    ex:inBatch ex:batch-B-2026-1001 .
```

Attaching `qudt:unit` directly to the observation is a pragmatic modeling choice. Other designs model results as structured `sosa:Result` nodes with value and unit.

**SPARQL: average product temperature per asset within an area for one batch**

```sparql
PREFIX ex:   <https://example.org/plant#>
PREFIX sosa: <http://www.w3.org/ns/sosa/>

SELECT ?asset (AVG(?v) AS ?avgTempC)
WHERE {
  ?obs a sosa:Observation ;
       sosa:hasFeatureOfInterest ?asset ;
       sosa:observedProperty ex:productTemperature ;
       sosa:hasSimpleResult ?v ;
       ex:inBatch ex:batch-B-2026-1001 .
  ?asset ex:isPartOf+ ex:packagingArea .
}
GROUP BY ?asset
```

The property path `ex:isPartOf+` traverses the hierarchy transitively, so the query is unaffected by how many levels separate the asset and the area.

**SHACL gate for contextualized observations**

```turtle
@prefix sh:   <http://www.w3.org/ns/shacl#> .
@prefix ex:   <https://example.org/plant#> .
@prefix sosa: <http://www.w3.org/ns/sosa/> .
@prefix qudt: <http://qudt.org/schema/qudt/> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .

ex:ObservationShape a sh:NodeShape ;
    sh:targetClass sosa:Observation ;
    sh:property [ sh:path sosa:madeBySensor ; sh:minCount 1 ; sh:maxCount 1 ; sh:class sosa:Sensor ] ;
    sh:property [ sh:path sosa:resultTime ; sh:minCount 1 ; sh:maxCount 1 ; sh:datatype xsd:dateTime ] ;
    sh:property [ sh:path sosa:hasSimpleResult ; sh:minCount 1 ; sh:maxCount 1 ; sh:datatype xsd:decimal ] ;
    sh:property [ sh:path qudt:unit ; sh:minCount 1 ; sh:maxCount 1 ; sh:nodeKind sh:IRI ] .
```

```python
from pyshacl import validate

conforms, results_graph, results_text = validate(
    data_graph, shacl_graph=shapes_graph, inference="rdfs"
)
assert conforms, results_text   # fail the CI pipeline on non-conformance
```

### Automated and AI-Assisted Contextualization

Large brownfield estates can have 10^5 to 10^6 tags, so purely manual mapping rarely scales. A practical pipeline proposes mappings automatically and keeps a human approval gate.

1. **Parse and normalize** tag names (expand abbreviations, split on delimiters, apply ISA-5.1 parsing).
2. **Generate candidates** from rules (naming patterns), from structural cues (OPC UA browse path, data type, engineering unit), and from similarity search over embeddings of tag names, descriptions, and model concept labels.
3. **Score** candidates, for example by cosine similarity between embedding vectors $u$ and $v$:

$$\cos(\theta) = \frac{u \cdot v}{\lVert u \rVert\,\lVert v \rVert}$$

4. **Validate** automatically against constraints: unit compatibility with quantity kind, value range plausibility from observed data, and correlation with neighbors that share a loop or parent.
5. **Review** low-confidence mappings via engineer approval, then write approved mappings to the versioned registry.

Evaluate the mapper with precision $\frac{TP}{TP + FP}$ and recall $\frac{TP}{TP + FN}$ against a labeled sample. Accuracy depends heavily on naming quality and data availability, so measure on your own estate [Inference]. Treat a wrong mapping as worse than a missing one: an unmapped tag is visible, whereas a silently wrong one corrupts analytics.

**LLM-grounded access to the semantic layer.** Natural-language interfaces should generate queries *against the governed model* (text-to-SQL or text-to-SPARQL with the schema and vocabulary supplied as context), execute them under the caller's access rights, and return the query alongside the answer for auditability. Hallucinated tag names and wrong unit assumptions are the main failure modes, and constrained generation plus schema validation reduce but do not eliminate them [Inference].

### Governance, Quality, and Security

**Versioning and change management**

- Version the model, mappings, and metric definitions with semantic versioning.
- **Non-breaking**: adding optional properties, adding new concepts, adding synonyms.
- **Breaking**: renaming or removing properties, changing a canonical unit, changing the meaning of a metric, changing the type of a value. Breaking changes require a new major version and a deprecation period.
- Store `model_version` with data so historical interpretation remains reproducible.

**Quality metrics for the semantic layer**

| Metric | Definition |
| --- | --- |
| Mapping coverage | $\dfrac{\lvert \text{mapped tags} \rvert}{\lvert \text{tags in scope} \rvert}$ |
| Context completeness | $\dfrac{\lvert \{s \in S : \text{required}(s) \subseteq \text{bound}(s)\} \rvert}{\lvert S \rvert}$ for signal set $S$ |
| Unit consistency rate | Share of values whose unit equals the canonical unit of their quantity kind |
| Conformance rate | Share of messages or graph nodes passing schema or SHACL validation |
| Freshness lag | $t_{ingest} - t_{source}$ distribution (median, 95th percentile) |
| Semantic drift | Count of unreviewed changes to mappings or definitions per period |

**Access control.** The semantic layer is a natural enforcement point: grant access by concept, hierarchy node, or classification (attribute-based access control), not by raw tag. Industrial security architecture under the IEC 62443 series separates networks into zones connected by conduits, and context-rich data crossing zone boundaries (for example to cloud) should be filtered according to classification, because contextual metadata such as recipes and process parameters can be commercially sensitive.

**Lineage and provenance.** For each derived value, record inputs, formula version, window, and execution time. For regulated sectors, immutable audit trails of mapping and model changes support traceability requirements.

**Cross-organization exchange.** Data spaces and supply-chain collaborations rely on shared semantic identifiers (e.g., AAS semantic IDs referencing ECLASS or IEC CDD) so that partners interpret exchanged properties identically without sharing internal schemas.

### Tooling Landscape

Capabilities evolve quickly and differ by version and license, so verify against current documentation before selecting a tool.

| Category | Examples |
| --- | --- |
| Industrial DataOps and edge hubs | HighByte Intelligence Hub, Litmus Edge, Inductive Automation Ignition (UDTs, Sparkplug modules), Siemens Industrial Edge |
| Historian with asset modeling | AVEVA PI System (Asset Framework), other historians with asset templates |
| Industrial data platforms | Cognite Data Fusion, AVEVA data services, cloud twin services (Azure Digital Twins with DTDL, AWS IoT SiteWise asset models) |
| Open-source Industry 4.0 | Eclipse BaSyx (AAS), Eclipse Ditto (digital twin framework), Eclipse Tahu (Sparkplug), Apache StreamPipes, Node-RED |
| Brokers and streaming | Mosquitto, EMQX, HiveMQ, Apache Kafka |
| Semantic and graph stores | Apache Jena/Fuseki, Oxigraph, Ontop (virtual knowledge graphs), Neo4j |
| Time-series storage | TimescaleDB, InfluxDB |
| Metric and BI semantic layers | dbt-based metric definitions, Cube |
| Validation | pySHACL, JSON Schema validators, OPC UA NodeSet tooling |

### Common Pitfalls and Anti-Patterns

1. **Meaning in topic names only.** Relying solely on the topic path for semantics makes re-organization painful. Put identifiers and semantic IDs in the payload as well.
2. **Hard-coded mappings in pipeline code.** Mappings belong in a versioned, reviewable registry.
3. **Unit-less values.** Every numeric measurement needs a unit and quantity kind, even when "everybody knows".
4. **Ignoring quality codes.** Averaging bad or uncertain values silently skews KPIs.
5. **Timestamps conflated.** Using ingest time as event time produces misaligned batches and wrong causal analysis.
6. **Over-modeling.** Attempting a universal enterprise ontology before delivering a use case leads to stalled projects. Model incrementally, driven by questions the business asks.
7. **No ownership.** Models without named owners decay. Assign an owner per domain and a review cadence.
8. **Semantic layer in the control path.** Hard real-time functions must not depend on runtime lookups.
9. **Ambiguous metric definitions.** Two "OEE" definitions across sites make comparison meaningless. Publish metric definitions once and reuse.
10. **Treating retained MQTT state as history.** The UNS reflects current state, so durable history needs a historian or lake.

### Practice Lab

1. Start an MQTT broker locally and publish raw messages to `raw/plc1/db10/dbd4` with payload `{"v": 183.4, "t": 1760000000123, "q": 0}`.
2. Run the edge contextualizer above and subscribe to `acme/planta/#` to observe contextualized messages and the `_unmapped` topic.
3. Publish a retained batch context message on the context topic and confirm that new observations carry the batch ID.
4. Move the mapping dictionary into a YAML registry file, load it at startup, and add a validation step that rejects mappings with incompatible unit and quantity kind.
5. Export observations to a graph (Turtle) using the SOSA pattern, run the SPARQL query, and validate with the SHACL shape.
6. Compute mapping coverage and context completeness for the sample and report them.

**Self-check questions**

- Why can contextualization at the edge and central contextualization both be correct choices, and what determines which to use?
- What goes wrong if a metric such as availability is defined independently in three dashboards?
- Which context should be bound early, and which late, and why?
- Why is a missing mapping preferable to an incorrect automatic mapping?

**Conclusion**

Data contextualization turns raw signals into interpretable, comparable, and trustworthy information. A semantic layer makes that interpretation durable and shared by capturing models, vocabularies, units, mappings, and metric definitions under governance. For CPS and Industry 4.0, the practical formula is: anchor on standard models (OPC UA, ISA-95, AAS, SOSA, QUDT), bind static context early and transactional context at the right time, keep real-time control independent of semantic lookups, validate continuously (SHACL, schema tests, coverage metrics), version everything, and deliver incrementally against concrete use cases.

**Related Topics**

- OPC UA companion specifications and NodeSet authoring
- Asset Administration Shell submodel design and IDTA templates
- Unified Namespace topic design and Sparkplug B templates
- ISA-95 object models and MES/ERP integration
- Digital twin synchronization architectures
- Knowledge graph engineering: OWL profiles, SHACL, R2RML/OBDA
- Industrial data quality engineering and observability
- Time-series modeling, event frames, and interval joins
- Metric layers and governed KPI definitions
- Data products and data contracts for operational technology
- Semantic interoperability in data spaces
- LLM-grounded query interfaces for industrial knowledge graphs