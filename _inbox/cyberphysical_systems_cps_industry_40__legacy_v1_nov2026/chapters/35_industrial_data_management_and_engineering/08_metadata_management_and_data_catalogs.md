## Metadata Management and Data Catalogs


### Overview

**Metadata** is data that describes other data: what it means, where it came from, how it is structured, who owns it, how good it is, and who may use it. **Metadata management** is the discipline of defining, collecting, storing, governing, and using that descriptive information throughout the data lifecycle. A **data catalog** is the system that organizes metadata into a searchable, governed inventory of an organization's data assets, so people and software can find, understand, trust, and safely use data.

In Cyber-Physical Systems (CPS) and Industry 4.0, metadata carries unusual weight. A raw sensor value such as `4.82` is meaningless without its tag name, engineering unit, sensor identity, sampling behavior, calibration state, asset location, and quality code. The physical context is often the most valuable part of the record.

| Data | Metadata About It |
| --- | --- |
| A vibration reading `4.82` | Tag name, unit (mm/s), sensor serial number, sampling rate, calibration date, asset path, quality code, source protocol address |
| A Silver-layer telemetry table | Schema, owner, row count, freshness, upstream sources, classification, SLA, documentation |
| An hourly OEE value (Overall Equipment Effectiveness, the product of availability, performance, and quality) | Business definition, formula, input datasets, approver, version, certification status |
| A vision inspection image | Camera ID, lens and lighting settings, product batch, model version that scored it, retention class |
| A trained failure-prediction model | Training dataset version, feature definitions, metrics, approval record, deployment target |

Metadata volume is tiny compared with the data it describes, but its value is disproportionate. A plant with 5,000 tags sampled at 1 Hz produces $5000 \times 86400 = 432{,}000{,}000$ records per day, yet only about 5,000 tag entities need describing. Without that small amount of curated context, the large volume of data is hard to interpret and unsafe to reuse.

### Why Metadata Management Matters in Industrial Settings

| Challenge | Industrial Manifestation | What Metadata Provides |
| --- | --- | --- |
| **Discovery** | Thousands of tags, tables, and files spread over historians, lakes, and MES databases | Searchable inventory, business names, tags, and domains |
| **Semantics** | Raw addresses such as `DB10.DBD24`, differing units, abbreviations, and local naming | Descriptions, units, glossary terms, and semantic identifiers |
| **Trust** | Sensor drift, stale feeds, undocumented transformations | Quality metrics, freshness, certification, lineage |
| **Impact analysis** | A PLC re-mapping or firmware change silently breaks analytics | Lineage graph showing every downstream consumer |
| **Compliance** | Regulated manufacturing needs attributable, traceable records | Provenance, audit trails, retention and classification labels |
| **Security** | Operator identities, recipes, and supplier data mixed with telemetry | Sensitivity tags that drive masking and access policy |
| **Reuse** | Teams rebuild the same dataset because they cannot find it | Certified datasets and data product descriptions |
| **AI readiness** | Models need reproducible, well-described training data | Dataset versions, feature definitions, label provenance |

### Types of Metadata

| Type | Describes | Industrial Examples | Typical Source |
| --- | --- | --- | --- |
| **Technical** | Structure and storage | Schema, data types, partitioning, file format, table location, protocol address | Automated harvesting |
| **Business** | Meaning and purpose | Term definitions, KPI formulas, process context | Stewards, domain experts |
| **Operational** | Runtime behavior | Freshness, row counts, job runs, failures, latency, usage | Pipelines, query logs |
| **Provenance / lineage** | Origin and transformations | Source tag, gateway, job, version, calibration certificate | Lineage events, parsing |
| **Governance** | Rules and accountability | Owner, steward, classification, retention, certification status | Governance workflow |
| **Quality** | Fitness for use | Completeness, validity, test results, drift scores | Quality tooling |
| **Social** | Human knowledge | Ratings, comments, questions, popular queries | Catalog users |
| **Physical / instrumentation** | The real-world measurement | Sensor model, range, accuracy, installation point, calibration validity | Commissioning, CMMS (Computerized Maintenance Management System) |
| **Semantic** | Shared concepts and relations | Ontology classes, semantic IDs from standard dictionaries | Information models |

Metadata is also **static** (schema, owner, definition) or **dynamic** (freshness, row count, last query time). Static metadata is curated and versioned. Dynamic metadata is harvested continuously and goes stale quickly if not refreshed.

### Metadata Specific to CPS and Industry 4.0

#### Tag-Level Metadata

A **tag** is a named data point from a controller, sensor, or historian. A tag dictionary is the foundational metadata asset of an industrial data platform.

| Field | Purpose |
| --- | --- |
| `tag_id` | Stable unique identifier, independent of the source address |
| `source_address` | Protocol-specific location (OPC UA NodeId, Modbus register, PLC address) |
| `description` | Human-readable meaning |
| `unit` | Engineering unit in a controlled vocabulary |
| `data_type` | Boolean, integer, float, string, array |
| `valid_range` | Sensor validity limits (distinct from alarm limits) |
| `sampling` | Period or report-by-exception deadband |
| `scaling` | Raw-to-engineering conversion |
| `asset_path` | Position in the equipment hierarchy |
| `owner` | Accountable person or team |
| `calibration_ref` | Link to calibration records and validity period |
| `semantic_id` | Reference to a standard concept definition, where one exists |

**Example:** A tag dictionary entry.

```yaml
- tag_id: site-a.packaging.line1.filler.vibration_rms
  description: RMS vibration velocity at filler drive-end bearing
  source_address: "ns=2;s=Filler.DE.VibRMS"
  unit: "mm/s"
  data_type: float
  valid_range: [0.0, 50.0]          # sensor validity, not alarm limits
  sampling: { mode: on_change, deadband: 0.05, max_interval_s: 60 }
  scaling: { gain: 0.01, offset: 0.0 }
  asset_path: site-a/packaging/line1/filler
  owner: maintenance-engineering
  calibration_ref: CAL-2026-00417
  classification: internal
  semantic_id: null                  # no standard dictionary entry mapped yet
```

#### Asset Hierarchy Context

The **ISA-95** (IEC 62264) equipment model organizes plants as Enterprise, Site, Area, Production Line (work center), and Work Cell (unit). Carrying this hierarchy as metadata allows every dataset and tag to be located in the physical plant and allows consistent joins between telemetry and the asset master. Hierarchies change over time (machines move, lines are re-laid), so asset metadata needs effective-dated versions. A **Slowly Changing Dimension (SCD) Type 2** stores each version of a record with `valid_from` and `valid_to` dates so that history is evaluated against the context that applied at the time.

#### Calibration and Instrument Validity

A measurement's trustworthiness depends on the instrument state when it was taken. Calibration records (reference standard, as-found and as-left readings, validity period, gain and offset) are metadata that explain and sometimes correct data. They must be linked to tags by effective dates, never applied retroactively across periods with different calibrations.

#### Time and Quality Semantics

| Metadata Item | Why It Matters |
| --- | --- |
| Timestamp source (device, gateway, broker, ingestion) | Determines which time is valid for analysis |
| Time zone and synchronization method | Prevents misalignment across sites |
| Quality-code mapping (for example OPC UA StatusCode severity Good, Uncertain, Bad to pipeline `good`, `uncertain`, `bad`) | Makes quality comparable across sources |
| Units and scaling versions | Prevents silent unit errors |
| Sampling versus reporting behavior | Distinguishes "no change" from "no data" |

### Metadata Standards and Models

Metadata exchange depends on shared vocabularies. No single standard covers everything, so catalogs typically map several.

| Standard | Scope | Typical Use |
| --- | --- | --- |
| **Dublin Core** | Small general-purpose descriptive element set | Basic dataset description |
| **W3C DCAT** (Data Catalog Vocabulary) | RDF vocabulary for datasets, distributions, catalogs | Interoperable dataset descriptions across catalogs |
| **schema.org `Dataset`** | Web-oriented dataset markup | Discovery by search engines |
| **ISO/IEC 11179** | Metadata registries and data element definitions | Governing definitions of data elements |
| **FAIR principles** | Findable, Accessible, Interoperable, Reusable guidance | Assessing and improving data stewardship |
| **W3C PROV (PROV-O)** | Provenance model of entities, activities, and agents | Expressing origin and derivation |
| **OpenLineage** | Open specification for lineage events from jobs and runs | Pipeline lineage capture |
| **W3C SOSA/SSN** | Ontology for sensors, observations, samples, actuators | Semantic description of measurements |
| **OPC UA Information Model** | Typed address space with companion specifications | Machine and device semantics |
| **Asset Administration Shell (AAS, IEC 63278)** | Digital representation of an asset with submodels and semantic IDs | Standardized asset metadata exchange |
| **ISA-95 / IEC 62264** | Manufacturing equipment and activity models | Asset hierarchy and operations metadata |
| **ECLASS, IEC CDD** | Standardized concept and property dictionaries | Shared semantic identifiers for properties |
| **ALCOA+** | Data integrity principles for regulated records | Audit trail and attribution requirements |

The **FAIR** principles are useful as a checklist: assign persistent identifiers and rich metadata (Findable), document access protocols and authorization (Accessible), use shared vocabularies and qualified references (Interoperable), and record provenance, licensing, and usage conditions (Reusable). In industrial contexts, "Accessible" does not mean open: it means access conditions are clearly defined and enforceable.

### Data Catalogs

#### Core Functions

| Function | Description |
| --- | --- |
| **Inventory** | Automatically registered assets: tables, topics, files, dashboards, models, pipelines |
| **Search and discovery** | Keyword, faceted, and semantic search with ranking |
| **Documentation** | Descriptions, column definitions, examples, known issues |
| **Business glossary** | Governed terms linked to the data that implements them |
| **Lineage** | Upstream and downstream dependency graph |
| **Classification** | Sensitivity and regulatory labels, manual and automated |
| **Ownership and stewardship** | Named accountable people and teams |
| **Quality and observability signals** | Freshness, test results, profile statistics |
| **Access workflow** | Requests, approvals, and policy enforcement hooks |
| **Collaboration** | Questions, comments, certification endorsements |
| **APIs and events** | Programmatic access and change notifications |

#### What a Catalog Is Not

Several related components are often confused with a catalog.

| Component | Primary Role | Relationship to a Discovery Catalog |
| --- | --- | --- |
| **Table metastore / lakehouse catalog** (Hive Metastore, AWS Glue Data Catalog, Unity Catalog, Apache Polaris, Project Nessie) | Tells query engines which tables exist and where the current table metadata lives; supports atomic commits | A technical source of metadata; a discovery catalog harvests from it |
| **Schema registry** | Stores versioned message schemas (Avro, Protobuf, JSON Schema) and enforces compatibility | A source of schema metadata for streaming topics |
| **Data dictionary** | Documents tables and columns | A subset of what a catalog holds |
| **Business glossary** | Defines business terms | A component of a catalog or governance tool |
| **Master data management (MDM)** | Maintains authoritative entity records (assets, products, suppliers) | Provides reference data that the catalog describes and links |
| **Data governance platform** | Policies, workflows, and compliance | Often combined with, or integrated into, the catalog |
| **Historian tag browser** | Lists tags in a time-series system | A source that the catalog should unify with other assets |

A **lakehouse** is a platform that combines low-cost object storage with a transactional table layer (such as Delta Lake or Apache Iceberg) so that lake files gain ACID transactions, schema enforcement, and time travel. Its catalog is a *technical* catalog serving engines. A discovery catalog sits above it and adds business context, lineage, and governance.

### Catalog Architecture

```mermaid
flowchart LR
    subgraph SRC["Metadata Sources"]
        OT["OT: OPC UA, MQTT topics,<br/>historian tag lists"]
        IT["IT: MES, ERP, CMMS<br/>database schemas"]
        DP["Data platform: lakehouse tables,<br/>schema registry, BI tools"]
        PL["Pipelines: orchestrator,<br/>streaming and batch jobs"]
    end
    subgraph ING["Ingestion"]
        PULL["Pull crawlers<br/>(scheduled)"]
        PUSH["Push events<br/>(OpenLineage, webhooks)"]
        MAN["Manual curation<br/>(stewardship UI)"]
    end
    subgraph CORE["Catalog Core"]
        STORE[("Metadata store<br/>graph / relational")]
        IDX[("Search index")]
        POL["Policy and<br/>classification engine"]
        AUD[("Audit log<br/>and versioning")]
    end
    subgraph USE["Consumption"]
        UI["Discovery UI"]
        API["APIs and SDKs"]
        ENF["Access control and<br/>masking enforcement"]
        EVT["Change events to<br/>automation"]
    end
    OT --> PULL
    IT --> PULL
    DP --> PULL
    PL --> PUSH
    PULL --> STORE
    PUSH --> STORE
    MAN --> STORE
    STORE --> IDX
    STORE --> POL
    STORE --> AUD
    IDX --> UI
    STORE --> API
    POL --> ENF
    STORE --> EVT
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 420" width="900" height="420" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Data Catalog Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="900" height="420" fill="#ffffff" />
<text x="450" y="26" text-anchor="middle" font-size="15" font-weight="bold">Data Catalog Reference Architecture (svg_diagram)</text>
<text x="95" y="52" text-anchor="middle" font-weight="bold">Metadata Sources</text>

<text x="265" y="52" text-anchor="middle" font-weight="bold">Ingestion</text>

<text x="500" y="52" text-anchor="middle" font-weight="bold">Catalog Core</text>

<text x="775" y="52" text-anchor="middle" font-weight="bold">Consumption</text>


<rect x="20" y="70" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="95" y="92" text-anchor="middle">OT sources</text>
<text x="95" y="108" text-anchor="middle" font-size="11">OPC UA, MQTT, historian</text>
<rect x="20" y="140" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="95" y="162" text-anchor="middle">IT sources</text>
<text x="95" y="178" text-anchor="middle" font-size="11">MES, ERP, CMMS</text>
<rect x="20" y="210" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="95" y="232" text-anchor="middle">Data platform</text>
<text x="95" y="248" text-anchor="middle" font-size="11">Lakehouse, schema registry</text>
<rect x="20" y="280" width="150" height="50" rx="6" fill="#e8f1fb" stroke="#2b6cb0" />
<text x="95" y="302" text-anchor="middle">Pipelines</text>
<text x="95" y="318" text-anchor="middle" font-size="11">Orchestrator, stream jobs</text>

<rect x="200" y="70" width="130" height="260" rx="8" fill="#fff4e0" stroke="#c77700" />
<text x="265" y="130" text-anchor="middle" font-weight="bold">Pull crawlers</text>
<text x="265" y="148" text-anchor="middle" font-size="11">scheduled, read-only</text>
<text x="265" y="198" text-anchor="middle" font-weight="bold">Push events</text>
<text x="265" y="216" text-anchor="middle" font-size="11">OpenLineage, webhooks</text>
<text x="265" y="266" text-anchor="middle" font-weight="bold">Manual curation</text>
<text x="265" y="284" text-anchor="middle" font-size="11">stewardship UI</text>

<rect x="360" y="60" width="280" height="290" rx="8" fill="#f4f4f4" stroke="#555" />
<rect x="375" y="78" width="250" height="52" rx="6" fill="#fdf3c4" stroke="#a08400" />
<text x="500" y="100" text-anchor="middle" font-weight="bold">Metadata store</text>
<text x="500" y="118" text-anchor="middle" font-size="11">entities, relations, versions</text>
<rect x="375" y="145" width="250" height="52" rx="6" fill="#dfe3e8" stroke="#4a5568" />
<text x="500" y="167" text-anchor="middle" font-weight="bold">Search index</text>
<text x="500" y="185" text-anchor="middle" font-size="11">text, facets, ranking signals</text>
<rect x="375" y="212" width="250" height="52" rx="6" fill="#f3d9c4" stroke="#8a4b1f" />
<text x="500" y="234" text-anchor="middle" font-weight="bold">Policy and classification</text>
<text x="500" y="252" text-anchor="middle" font-size="11">tags, rules, propagation</text>
<rect x="375" y="279" width="250" height="52" rx="6" fill="#fde8e8" stroke="#c53030" />
<text x="500" y="301" text-anchor="middle" font-weight="bold">Audit log</text>
<text x="500" y="319" text-anchor="middle" font-size="11">who changed what, when, why</text>

<rect x="670" y="70" width="210" height="50" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="775" y="100" text-anchor="middle">Discovery UI and search</text>
<rect x="670" y="140" width="210" height="50" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="775" y="170" text-anchor="middle">APIs and SDKs</text>
<rect x="670" y="210" width="210" height="50" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="775" y="240" text-anchor="middle">Access control and masking</text>
<rect x="670" y="280" width="210" height="50" rx="6" fill="#e6f6ea" stroke="#2f855a" />
<text x="775" y="310" text-anchor="middle">Change events to automation</text>

<line x1="170" y1="95" x2="198" y2="95" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="170" y1="165" x2="198" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="170" y1="235" x2="198" y2="235" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="170" y1="305" x2="198" y2="305" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />

<line x1="330" y1="200" x2="358" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />

<line x1="640" y1="95" x2="668" y2="95" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="640" y1="165" x2="668" y2="165" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="640" y1="235" x2="668" y2="235" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />
<line x1="640" y1="305" x2="668" y2="305" stroke="#333" stroke-width="1.5" marker-end="url(#cat-arrow)" />

<text x="450" y="378" text-anchor="middle" font-size="11" fill="#444">Metadata flows from sources into a governed core, then out to people, enforcement points, and automation</text>

<text x="450" y="396" text-anchor="middle" font-size="11" fill="#444">Harvesting uses read-only credentials and outbound connections from the OT side</text>

</svg>

| Component | Role | Design Considerations |
| --- | --- | --- |
| **Connectors / crawlers** | Pull schemas, statistics, and usage from sources | Read-only access, rate limits, scheduling, incremental updates |
| **Event ingestion** | Receive lineage and change events from pipelines | Idempotent handling, ordering, schema versioning |
| **Metadata store** | Persist entities and relationships | Graph or relational model; versioning; scale in entity and edge count |
| **Search index** | Fast text and faceted retrieval | Index refresh latency; ranking signals |
| **Policy engine** | Apply classifications and policies | Tag propagation; integration with enforcement points |
| **API layer** | Programmatic read and write | Authentication, pagination, stability across versions |
| **Event bus** | Notify subscribers of changes | At-least-once delivery; consumer idempotency |
| **UI** | Search, browse, curate, request access | Role-aware views and good defaults |

#### Passive versus Active Metadata

| Aspect | Passive Metadata | Active Metadata |
| --- | --- | --- |
| Use | Reference material consulted by people | Drives automation and decisions |
| Update | Periodic, often stale | Continuous, event-driven |
| Examples | A documentation page | A schema-change event that blocks a pipeline deployment; a classification tag that triggers masking |
| Risk | Drift from reality | Automation acting on wrong metadata |

#### Federated and Centralized Models

| Model | Description | Trade-offs |
| --- | --- | --- |
| **Centralized** | One catalog harvests everything | Simple governance; central bottleneck for curation |
| **Federated** | Each site or domain runs a catalog; an aggregator indexes them | Fits multi-site manufacturing and data sovereignty; needs common model and identifiers |
| **Hub with domain ownership** | Central catalog with domain-owned content and shared standards | Scales curation; relies on strong conventions |

Multi-site manufacturers often need site-local catalogs that keep working during WAN outages, with metadata summaries replicated to an enterprise index. [Inference] This mirrors common patterns for site-level and enterprise-level data platforms, but the right choice depends on data residency rules and operating model.

### The Metadata Model

A catalog stores a **graph of entities and relationships**. A common conceptual model:

```mermaid
erDiagram
    DOMAIN ||--o{ DATA_PRODUCT : owns
    DATA_PRODUCT ||--o{ DATASET : contains
    DATASET ||--o{ COLUMN : has
    COLUMN }o--o| GLOSSARY_TERM : "mapped to"
    DATASET }o--o{ TAG : "classified by"
    DATASET }o--|| OWNER : "owned by"
    DATASET }o--o{ DATASET : "lineage upstream"
    PIPELINE_JOB ||--o{ DATASET : produces
    PIPELINE_JOB }o--o{ DATASET : consumes
    ASSET ||--o{ TAG_POINT : "has tag"
    TAG_POINT ||--o{ COLUMN : "lands in"
    DATASET ||--o{ QUALITY_RESULT : "measured by"
    DATASET ||--o{ DASHBOARD : "feeds"
    DATASET ||--o{ ML_MODEL : "trains"
```

| Entity | Key Attributes |
| --- | --- |
| **Domain** | Name, owner, charter (for example Maintenance, Quality, Energy) |
| **Data product** | Purpose, SLOs, interface, consumers |
| **Dataset / table / topic** | Name, location, schema, owner, description, classification, freshness |
| **Column / field** | Type, description, unit, glossary term, sensitivity |
| **Industrial asset** | Hierarchy path, model, serial number, commissioning date |
| **Tag point** | Source address, unit, range, sampling, calibration link |
| **Glossary term** | Definition, synonyms, owner, status, formula |
| **Pipeline job / run** | Code reference, version, inputs, outputs, status |
| **Quality result** | Check, outcome, timestamp, metric value |
| **Policy / classification** | Label, rule, enforcement action |

Graph-based stores make multi-hop questions natural ("which dashboards depend on tags from this asset?"). Relational stores work well when the model is stable and queries are mostly lookups.

### Harvesting and Ingesting Metadata

| Approach | Mechanism | Strengths | Weaknesses |
| --- | --- | --- | --- |
| **Pull (crawl)** | Scheduled jobs read schemas, statistics, and permissions from sources | Works with existing systems; no source change | Latency; load on sources; limited lineage |
| **Push (emit)** | Pipelines and applications send events as they run | Fresh; captures runtime lineage and run status | Requires instrumentation |
| **Log parsing** | Parse SQL and query logs to infer lineage and usage | Retroactive; no code change | Parser coverage gaps; dynamic SQL is hard |
| **Static code analysis** | Parse transformation code or models | Column-level lineage before execution | Misses runtime behavior |
| **Manual curation** | Stewards write descriptions and link terms | Captures knowledge machines cannot infer | Labor-intensive; goes stale without process |
| **AI-assisted generation** | Language models propose descriptions or tags | Speeds up documentation backlog | Can be wrong; needs human review and clear marking |

Industrial sources and typical harvest methods:

| Source | Method | Notes |
| --- | --- | --- |
| **OPC UA server** | Browse the address space; read properties such as engineering units and range | Browse the aggregating or edge server rather than individual controllers, and rate-limit |
| **MQTT broker / Unified Namespace** | Observe topics and payload schemas, or read the namespace specification | A **Unified Namespace (UNS)** is a hierarchical, event-driven MQTT topic space acting as the shared source of current industrial state. Use a dedicated read-only identity, and prefer documented schemas over blind wildcard subscription |
| **Historian** | Tag list export or API | Often the richest tag metadata, but descriptions may be poor |
| **PLC project exports** | Parse tag tables | Useful for addresses and data types |
| **MES / ERP / CMMS** | Database schema crawl, API | Business keys and effective dates matter |
| **Lakehouse** | Table-format and catalog APIs | Technical metadata is accurate and cheap to harvest |
| **Schema registry** | Registry API | Schema versions and compatibility settings |
| **BI tools and notebooks** | API or export | Consumers and usage context |

**Example:** Browsing an OPC UA address space to build tag metadata candidates. The `asyncua` library API varies by version, so verify against the installed release.

```python
import asyncio
import json
from asyncua import Client, ua

SERVER = "opc.tcp://edge-gw.plant.local:4840"

async def read_props(var):
    out = {}
    for p in await var.get_properties():
        name = (await p.read_browse_name()).Name
        if name == "EngineeringUnits":
            val = await p.read_value()
            out["unit"] = val.DisplayName.Text if val.DisplayName else None
        elif name == "EURange":
            val = await p.read_value()
            out["range"] = [val.Low, val.High]
    return out

async def walk(node, path, out, depth=0, max_depth=8):
    if depth > max_depth:
        return
    for child in await node.get_children():
        bn = (await child.read_browse_name()).Name
        nc = await child.read_node_class()
        p = f"{path}/{bn}"
        if nc == ua.NodeClass.Variable:
            desc = await child.read_description()
            entry = {
                "node_id": child.nodeid.to_string(),
                "path": p,
                "data_type": (await child.read_data_type_as_variant_type()).name,
                "description": desc.Text if desc else None,
            }
            entry.update(await read_props(child))
            out.append(entry)
        elif nc == ua.NodeClass.Object:
            await walk(child, p, out, depth + 1, max_depth)
        await asyncio.sleep(0.01)   # gentle pacing so browsing does not load the server

async def main():
    found = []
    async with Client(SERVER) as client:
        await walk(client.nodes.objects, "", found)
    print(json.dumps(found[:2], indent=2))

asyncio.run(main())
```

**Output** (illustrative):

```json
[
  {
    "node_id": "ns=2;s=Filler.DE.VibRMS",
    "path": "/Filler/DE/VibRMS",
    "data_type": "Float",
    "description": "Drive-end bearing vibration velocity",
    "unit": "mm/s",
    "range": [0.0, 50.0]
  },
  {
    "node_id": "ns=2;s=Filler.DE.Temp",
    "path": "/Filler/DE/Temp",
    "data_type": "Float",
    "description": null,
    "unit": "degC",
    "range": [-20.0, 150.0]
  }
]
```

A `null` description is a common outcome and is exactly the gap that stewardship workflows should surface. The harvested output becomes a **candidate** record that a steward reviews, enriches with business meaning and asset path, and approves.

**Safety caution:** Metadata harvesting must never disturb control systems. Crawl through edge gateways or aggregating servers where possible, use read-only credentials, pace requests, avoid active network scanning of controllers, and schedule heavy browsing outside critical production windows. Follow the site's OT security rules (for example IEC 62443 zones and conduits, the standard framework that separates industrial networks into security zones connected by controlled conduits).

### Lineage and Provenance

**Data lineage** records how data flows from sources through transformations to consumers. It can be recorded at several granularities.

| Level | Describes | Typical Use |
| --- | --- | --- |
| **System-level** | Which systems exchange data | Architecture review |
| **Dataset-level (table lineage)** | Which datasets feed which datasets | Impact analysis, audits |
| **Column-level** | Which input columns produce each output column | Sensitive-data propagation, precise impact |
| **Job and run-level** | Which execution produced which version | Debugging, reproducibility |
| **Physical lineage** | Which sensor, gateway, firmware, and calibration produced a value | Traceability in regulated production |

Lineage forms a directed acyclic graph $G = (V, E)$ where vertices are datasets, jobs, or assets, and an edge $(u, v)$ means data flows from $u$ to $v$. The **impact set** of a node $v$ is everything reachable downstream:

$$I(v) = \{\, u \in V \mid \exists \text{ a directed path } v \rightsquigarrow u \,\}$$

and the **root-cause set** is the reachable set in the reversed graph. Both are found with breadth-first search in $O(|V| + |E|)$ time.

```mermaid
flowchart LR
    TAG["Tag: filler01.vibration_rms<br/>(OPC UA NodeId, CAL-2026-00417)"] --> BR[("bronze.telemetry_raw")]
    BR --> SI[("silver.telemetry")]
    SI --> FE[("ml.features_filler")]
    SI --> DQ[("gold.dq_metrics_hourly")]
    FE --> MDL["model.filler_failure"]
    DQ --> DB1["dashboard.plant_dq"]
    PROD[("silver.production_hourly")] --> OEE[("gold.oee_hourly")]
    OEE --> DB2["dashboard.line1_oee"]
```

The **medallion architecture** shown by the Bronze, Silver, and Gold names is a lakehouse layering pattern: Bronze holds raw as-received data, Silver holds cleaned and conformed data, and Gold holds business-level aggregates and features.

**Example:** Impact analysis by graph traversal.

```python
from collections import defaultdict, deque

edges = [
    ("tag:filler01.vibration_rms", "bronze.telemetry_raw"),
    ("bronze.telemetry_raw", "silver.telemetry"),
    ("silver.telemetry", "ml.features_filler"),
    ("silver.telemetry", "gold.dq_metrics_hourly"),
    ("ml.features_filler", "model.filler_failure"),
    ("gold.dq_metrics_hourly", "dashboard.plant_dq"),
    ("silver.production_hourly", "gold.oee_hourly"),
    ("gold.oee_hourly", "dashboard.line1_oee"),
]

def downstream(edges, start):
    g = defaultdict(list)
    for a, b in edges:
        g[a].append(b)
    depth = {start: 0}
    order = []
    q = deque([start])
    while q:
        n = q.popleft()
        for m in g[n]:
            if m not in depth:
                depth[m] = depth[n] + 1
                order.append((depth[m], m))
                q.append(m)
    return order

for d, node in downstream(edges, "tag:filler01.vibration_rms"):
    print(d, node)
```

**Output:**



```
1 bronze.telemetry_raw
2 silver.telemetry
3 ml.features_filler
3 gold.dq_metrics_hourly
4 model.filler_failure
4 dashboard.plant_dq
```

If the vibration sensor is replaced or its scaling changes, this answers which tables, features, models, and dashboards need review. The dashboard `dashboard.line1_oee` is correctly absent, because it does not depend on that tag.

#### Lineage Capture with OpenLineage

**OpenLineage** is an open specification for lineage metadata. Jobs emit **run events** describing a job, a run, and its input and output datasets. Collectors such as Marquez (a reference implementation) and several catalogs can receive these events, and support varies by tool and spec version.

```json
{
  "eventType": "COMPLETE",
  "eventTime": "2026-10-06T09:00:12.345Z",
  "producer": "https://example.org/plant/pipelines/silver-telemetry",
  "schemaURL": "https://openlineage.io/spec/2-0-2/OpenLineage.json#/$defs/RunEvent",
  "run": { "runId": "3f1c2b9e-7a64-4d0e-9a52-1b6f0c8d2e11" },
  "job": { "namespace": "site-a-lakehouse", "name": "silver.telemetry_build" },
  "inputs": [
    { "namespace": "s3://plant-lake", "name": "bronze/telemetry_raw" }
  ],
  "outputs": [
    { "namespace": "s3://plant-lake", "name": "silver/telemetry" }
  ]
}
```

The spec version in `schemaURL` depends on the release your tooling targets. Event types include `START`, `RUNNING`, `COMPLETE`, `ABORT`, `FAIL`, and `OTHER`. Because events describe each *run*, they also capture failures and timing, which feeds operational metadata.

#### Column-Level Lineage

Column-level lineage is essential for sensitivity propagation. If `operator_id` is classified as personal data, every downstream column derived from it inherits the classification until a masking or aggregation step removes it.

```sql
-- Column lineage inferred from this statement:
--   gold.shift_summary.operator_hash  <-  silver.events.operator_id   (via sha2)
--   gold.shift_summary.units_good     <-  silver.events.good_count    (via sum)
CREATE TABLE gold.shift_summary AS
SELECT  shift_id,
        sha2(operator_id, 256) AS operator_hash,
        SUM(good_count)        AS units_good
FROM    silver.events
GROUP BY shift_id, sha2(operator_id, 256);
```

Whether a hash counts as de-identification depends on applicable law and context (a hash of a low-entropy identifier can often be reversed by guessing), so classification rules for derived columns should be set by the privacy or compliance function rather than assumed.

#### Provenance Model (W3C PROV)

PROV describes three core concepts. An **Entity** is a thing (a dataset version, a calibration certificate), an **Activity** is a process acting on entities (a pipeline run, a calibration event), and an **Agent** is responsible for activities (a person, service, or device). Key relations include `wasGeneratedBy`, `used`, `wasDerivedFrom`, and `wasAttributedTo`. Regulated manufacturing expects such attribution, and ALCOA+ (Attributable, Legible, Contemporaneous, Original, Accurate, plus Complete, Consistent, Enduring, Available) treats audit-trail metadata as part of the record itself. Confirm exact obligations with the site's quality and compliance functions.

### Business Glossary and Semantic Layer

A **business glossary** defines the terms a business uses, with ownership and approval status, and links each term to the data that implements it. Without it, "downtime", "scrap", and "cycle time" mean different things in different plants.

| Glossary Field | Example (OEE) |
| --- | --- |
| Term | Overall Equipment Effectiveness |
| Definition | Product of availability, performance, and quality for a machine over planned production time |
| Formula | $\text{OEE} = A \cdot P \cdot Q$ |
| Synonyms | OEE, equipment effectiveness |
| Steward | Operations excellence team |
| Status | Approved (version 3) |
| Linked columns | `gold.oee_hourly.oee`, `gold.oee_hourly.availability` |
| Related terms | Availability, Performance, Quality, Planned production time |

**Semantic identifiers** connect local names to shared definitions. In the Asset Administration Shell, each property carries a `semanticId` that references a concept definition in a dictionary such as ECLASS or IEC CDD, so two systems can recognize that differently named properties mean the same thing. OPC UA companion specifications provide similarly standardized types for machine families. Mapping local tags to these identifiers is labor-intensive, so it is usually prioritized for high-value, widely shared properties.

#### Knowledge Graph Representation

Some organizations store metadata as an RDF knowledge graph so that relationships can be queried and reasoned over. **RDF** (Resource Description Framework) expresses facts as subject-predicate-object triples, **DCAT** provides vocabulary for datasets and catalogs, and **SPARQL** is the query language.

```turtle
@prefix dcat: <http://www.w3.org/ns/dcat#> .
@prefix dct:  <http://purl.org/dc/terms/> .
@prefix ex:   <https://example.org/plant/> .

ex:silver-telemetry a dcat:Dataset ;
    dct:title "Silver telemetry" ;
    dct:description "Validated, deduplicated, unit-normalized sensor readings." ;
    dct:publisher ex:data-platform-team ;
    dcat:keyword "telemetry", "vibration", "temperature" ;
    ex:measures ex:term-vibration-velocity ;
    dcat:distribution [
        a dcat:Distribution ;
        dct:format "Parquet" ;
        dcat:accessURL <https://catalog.example.org/access/silver-telemetry>
    ] .
```

```sparql
PREFIX dcat: <http://www.w3.org/ns/dcat#>
PREFIX dct:  <http://purl.org/dc/terms/>
PREFIX ex:   <https://example.org/plant/>

SELECT ?dataset ?title
WHERE {
  ?dataset a dcat:Dataset ;
           dct:title ?title ;
           ex:measures ex:term-vibration-velocity .
}
ORDER BY ?title
```

The `ex:measures` predicate is a local extension for illustration. In practice, teams reuse established ontologies (for example SOSA/SSN for observations) where they fit.

### Classification, Sensitivity, and Policy

**Classification** assigns labels that describe sensitivity or handling requirements. **Tag-based policy** enforces rules by label instead of by individual table, which scales as data grows.

| Label Dimension | Example Values |
| --- | --- |
| Confidentiality | public, internal, confidential, restricted |
| Personal data | none, indirect identifier, direct identifier |
| Intellectual property | process recipe, tolerance settings, proprietary algorithm |
| Contractual | customer-owned, supplier-restricted |
| Regulatory | export-controlled, safety-record, quality-record |
| Retention | 90 days, 7 years, legal hold |

**Example:** An illustrative tag-based policy definition (not tied to any specific product).

```yaml
policies:
  - name: mask-operator-identity
    when_tag: pii.direct_identifier
    action: mask
    exempt_roles: [quality-auditor]

  - name: restrict-recipe-parameters
    when_tag: ip.process_recipe
    action: deny
    allowed_roles: [process-engineering, plant-manager]

  - name: retention-quality-records
    when_tag: regulatory.quality_record
    action: retain
    retention_years: 7
```

Classification pipelines combine pattern matching (regular expressions for identifiers), dictionary matching, column-name heuristics, and manual review. Automated classifiers produce false positives and false negatives, so high-risk labels should go through stewardship confirmation. **Propagation** carries labels through lineage, so a derived column inherits the strictest label of its inputs unless a documented transformation changes it.

Metadata can itself be sensitive. Tag names, plant layouts, production volumes, and asset inventories can help an adversary understand a facility. Access to the catalog should therefore be authenticated and role-based, with restricted views for sensitive domains.

### Active Metadata and Automation

Active metadata uses catalog events to trigger action:

| Trigger | Automated Response |
| --- | --- |
| Schema change detected on a certified dataset | Notify owner and downstream consumers; fail a deployment check |
| New column matches a sensitive pattern | Apply a provisional label and open a steward review |
| Dataset unused for a defined period | Propose deprecation; notify owner |
| Quality test failure | Mark the dataset's trust indicator; alert subscribers |
| Tag sensitivity changed | Re-evaluate access policies for dependent datasets |
| Owner leaves the organization | Reassign or flag ownerless assets |
| Pipeline failure event | Surface freshness warning in the catalog UI |

Automation acting on incorrect metadata can cause harm (for example wrongly blocking a pipeline or exposing data), so automated actions should be reversible, logged, and bounded in scope.

### Data Contracts and Schema Registries

A **data contract** is a versioned agreement between a data producer and its consumers about schema, semantics, freshness, and quality. A **schema registry** stores versioned message schemas and enforces compatibility rules between versions. The catalog complements both by recording which contract and schema version each dataset and topic currently follows, and who depends on it.

```yaml
contract: silver.telemetry
version: 1.2.0
owner: data-platform@example.org
schema:
  - { name: asset_id, type: string,    required: true }
  - { name: tag,      type: string,    required: true }
  - { name: value,    type: double,    required: true }
  - { name: unit,     type: string,    required: true }
  - { name: event_ts, type: timestamp, required: true }
  - { name: quality,  type: string,    required: true, allowed: [good, uncertain, bad] }
sla:
  freshness_minutes: 15
  completeness_min: 0.99
quality:
  - unique: [asset_id, tag, event_ts]
change_policy:
  breaking_change_notice_days: 30
```

| Compatibility Mode | Meaning |
| --- | --- |
| **Backward** | Consumers using the new schema can read data written with the previous schema |
| **Forward** | Consumers using the previous schema can read data written with the new schema |
| **Full** | Both directions hold |
| **None** | No compatibility check |

Mode names and exact semantics are consistent across common registries, but details (such as transitive checks across all prior versions) vary by product, so verify against the registry in use.

### Technical Metadata in Lakehouse Catalogs

A table-format catalog maps a table name to the location of the table's current metadata, and commits changes atomically. In **Apache Iceberg**, the metadata hierarchy is:

```mermaid
flowchart TB
    CAT["Catalog<br/>namespace.table to current metadata file"] --> MD["Table metadata file (JSON)<br/>schema, partition spec, sort order, snapshots"]
    MD --> ML["Manifest list<br/>one per snapshot"]
    ML --> MF["Manifest files<br/>list of data files with statistics"]
    MF --> DF[("Data files<br/>Parquet / ORC / Avro")]
```

Each data file entry carries per-column statistics (such as minimum, maximum, and null counts) that let engines skip files. **Delta Lake** records the equivalent in an ordered transaction log of JSON commit files with periodic Parquet checkpoints. Exact capabilities and metadata layout vary by format version and engine, so verify against current documentation.

These technical metadata structures are queryable, which makes them a rich, accurate harvest source.

```sql
-- Iceberg metadata tables (Spark SQL; availability varies by engine and version)
SELECT snapshot_id, committed_at, operation FROM lake.silver.telemetry.snapshots;
SELECT file_path, record_count, file_size_in_bytes FROM lake.silver.telemetry.files;
SELECT * FROM lake.silver.telemetry.history;

-- Delta Lake equivalents
DESCRIBE DETAIL silver.telemetry;
DESCRIBE HISTORY silver.telemetry;
```

Documentation can also be stored with the table itself so that it travels with the data.

```sql
COMMENT ON TABLE silver.telemetry IS
  'Validated sensor readings; one row per asset, tag, and event time.';

ALTER TABLE silver.telemetry ALTER COLUMN value
  COMMENT 'Engineering-unit value; interpret with the unit column.';

ALTER TABLE silver.telemetry SET TBLPROPERTIES (
  'owner'   = 'data-platform',
  'domain'  = 'manufacturing',
  'contract'= 'silver.telemetry:1.2.0'
);
```

Statement syntax varies by engine and version. File-level statistics also illustrate that small-file explosions affect catalog metadata: a streaming writer flushing every $T_{flush}$ seconds with $P$ parallel writers creates roughly

$$N_{files} = \frac{86400}{T_{flush}} \cdot P$$

new files per partition per day. With a 10-second flush and 8 writers, that is 69,120 files per day, each adding manifest entries. Compaction and snapshot expiry keep metadata size manageable.

### Search and Discovery

Search quality determines whether people use the catalog at all.

| Capability | Description |
| --- | --- |
| **Keyword search** | Matches names, descriptions, column names, tags, and glossary terms |
| **Faceted filtering** | Narrow by domain, owner, site, classification, certification, source system |
| **Ranking** | Orders results by relevance and trust signals |
| **Synonym handling** | Maps "downtime" and "stoppage" to the same concept |
| **Semantic search** | Embedding-based retrieval that matches meaning rather than exact words |
| **Browse** | Navigate by domain, asset hierarchy, or lineage |

Text relevance is commonly computed with **BM25**, where for query terms $q$ and document $D$:

$$\text{score}(D,Q) = \sum_{q \in Q} \mathrm{IDF}(q)\cdot \frac{f(q,D)\,(k_1 + 1)}{f(q,D) + k_1\left(1 - b + b\,\frac{|D|}{\text{avgdl}}\right)}$$

Here $f(q,D)$ is the term frequency, $|D|$ the document length, $\text{avgdl}$ the average document length, and $k_1$ and $b$ are tuning parameters. Catalogs then blend text relevance with trust and usage signals:

$$s = \alpha\, s_{text} + \beta\, s_{usage} + \gamma\, s_{cert} + \delta\, s_{fresh}$$

where the weights $\alpha, \beta, \gamma, \delta$ are tuned from search logs. Boosting certified, recently refreshed, widely used datasets steers people to trustworthy data.

AI-assisted features (generated descriptions, natural-language search, suggested tags) can speed up discovery and documentation. Generated text can be wrong or overconfident, so it should be labeled as machine-generated, reviewed by a steward before being marked authoritative, and never used as the sole basis for classification of sensitive data.

### Governance Operating Model

| Role | Responsibility |
| --- | --- |
| **Data owner** | Accountable for a dataset's purpose, quality, and access decisions (for example a process or line owner) |
| **Data steward** | Maintains definitions, reviews harvested metadata, resolves issues |
| **Data custodian / platform team** | Operates the catalog and pipelines |
| **Catalog administrator** | Manages connectors, roles, and taxonomy |
| **Consumer** | Searches, uses, and provides feedback |
| **Security / privacy officer** | Defines classification rules and reviews high-risk policies |

| Activity | Owner | Steward | Platform | Security |
| --- | --- | --- | --- | --- |
| Define business definition | A | R | C | I |
| Approve classification | C | R | I | A |
| Operate harvesting | I | I | A/R | C |
| Certify dataset | A | R | C | I |
| Grant access | A | C | R | C |
| Retire dataset | A | R | R | I |

(A = accountable, R = responsible, C = consulted, I = informed.)

**Certification lifecycle:**

```mermaid
stateDiagram-v2
    [*] --> Draft
    Draft --> InReview : submit for review
    InReview --> Certified : steward approves
    InReview --> Draft : changes requested
    Certified --> Deprecated : replaced or unused
    Deprecated --> Retired : retention period elapsed
    Retired --> [*]
```

A **certified** dataset has a named owner, documentation, a contract, passing quality checks, and lineage. Certification must be revocable: if a critical quality check fails persistently, the status should degrade automatically or trigger review.

Supporting practices include a minimum metadata standard (required fields before a dataset is "published"), change control for glossary terms and taxonomies, periodic review cadence for stale entries, and an immutable audit log of metadata changes.

### Measuring Metadata Quality and Catalog Adoption

Metadata needs its own quality metrics.

$$\text{Ownership coverage} = \frac{N_{datasets\ with\ owner}}{N_{datasets}}, \qquad \text{Column documentation coverage} = \frac{N_{documented\ columns}}{N_{columns}}$$



$$\text{Lineage coverage} = \frac{N_{datasets\ with\ lineage}}{N_{datasets}}, \qquad \text{Certified ratio} = \frac{N_{certified}}{N_{datasets}}$$

A weighted completeness score over required fields uses the same pattern as data quality scoring:

$$M = \sum_{j=1}^{m} w_j\, m_j, \qquad \sum_{j=1}^{m} w_j = 1$$

Composite scores can hide a critical gap (a perfect description score can mask missing owners), so critical fields such as owner and classification should be gated individually.

**Example:** A catalog has 400 datasets, of which 312 have an owner, giving an ownership coverage of $312/400 = 0.78$, or 78%. It holds 5,200 columns, of which 3,640 are documented, giving $3640/5200 = 0.70$, or 70%.

```sql
-- Metadata completeness from a catalog export (table names illustrative)
SELECT
  COUNT(*)                                                    AS n_datasets,
  AVG(CASE WHEN owner IS NOT NULL THEN 1.0 ELSE 0 END)        AS ownership_coverage,
  AVG(CASE WHEN description IS NOT NULL
            AND LENGTH(description) >= 30 THEN 1.0 ELSE 0 END) AS description_coverage,
  AVG(CASE WHEN classification IS NOT NULL THEN 1.0 ELSE 0 END) AS classification_coverage,
  AVG(CASE WHEN last_refreshed >= CURRENT_DATE - INTERVAL '7' DAY
           THEN 1.0 ELSE 0 END)                                AS fresh_metadata_ratio
FROM catalog_export.datasets;
```

| Adoption Metric | What It Indicates |
| --- | --- |
| Monthly active users | Whether people use the catalog |
| Search success rate (searches followed by a click or use) | Whether search works |
| Time to find a dataset | Practical discovery efficiency |
| Percentage of queries against certified assets | Trust and reuse |
| Open stewardship tasks and age | Governance responsiveness |
| Stale-metadata ratio | Harvest and curation health |

### Tooling Landscape

[Inference] Product capabilities change quickly, so verify features, versions, and licensing against current documentation before selection.

| Category | Examples | Notes |
| --- | --- | --- |
| **Open-source discovery catalogs** | DataHub, OpenMetadata, Amundsen, Apache Atlas | Differ in metadata model, connectors, lineage depth, and governance features |
| **Lineage collection** | OpenLineage, Marquez | Open specification and a reference collector |
| **Lakehouse and table catalogs** | Unity Catalog, Apache Polaris, Project Nessie, Hive Metastore, AWS Glue Data Catalog | Serve query engines and often include access control |
| **Cloud-native governance** | Microsoft Purview, Google Dataplex, AWS Glue and related services | Integrate with their respective clouds |
| **Commercial enterprise catalogs** | Collibra, Alation, Atlan and others | Strong governance workflow and glossary features |
| **Industrial data modeling and DataOps** | HighByte Intelligence Hub, Cognite Data Fusion, edge DataOps platforms | Provide asset models and contextualization closer to the plant |
| **Asset Administration Shell servers** | Eclipse BaSyx and other AAS implementations | Standardized asset metadata exchange |
| **Schema registries** | Confluent-compatible registries, Apicurio | Message schema versioning |
| **Quality tooling** | Great Expectations, Soda, Deequ | Supply quality metadata to the catalog |

Selection criteria include connector coverage for the actual OT and IT sources, support for column-level lineage, industrial hierarchy modeling, ability to run on-premises or at the edge for site-local needs, API and event capabilities, access-control integration, and scalability in entities and edges.

### Worked Example: Cataloging a Telemetry Pipeline

**Scenario:** A manufacturer lands sensor telemetry through a UNS into a lakehouse and needs it discoverable, trustworthy, and safe.

1. **Define the minimum metadata standard.** Every published dataset needs an owner, description, domain, classification, contract reference, and freshness SLA. Every tag needs unit, valid range, asset path, and owner.
2. **Harvest the sources.** Crawl the OPC UA aggregating server and historian tag list to create candidate tag entities. Crawl the lakehouse catalog for tables and schemas. Subscribe to the schema registry.
3. **Enrich and approve.** A steward reviews candidates, fixes missing descriptions, sets asset paths, maps units to the controlled vocabulary, and links `value` to the glossary term "Vibration velocity".
4. **Capture lineage.** Pipeline jobs emit OpenLineage events. The catalog links tag to Bronze to Silver to Gold, and records which calibration certificate applied.
5. **Classify and apply policy.** An automated scan flags `operator_id` as a direct identifier. The tag-based policy masks it for non-privileged roles, and the label propagates downstream.
6. **Attach quality and freshness.** Hourly quality metrics (completeness, validity, latency) and test results appear on the dataset page. A failing critical check marks the dataset's trust indicator and notifies subscribers.
7. **Certify.** After review, `silver.telemetry` is marked Certified and boosted in search.
8. **Operate.** A schema-change event from the registry opens a review task and notifies downstream owners. Unused datasets surface for deprecation.

**Example:** An illustrative catalog entity payload after step 7 (generic structure, not a specific product's API).

```json
{
  "entity_type": "dataset",
  "qualified_name": "lake.silver.telemetry",
  "description": "Validated, deduplicated, unit-normalized sensor readings.",
  "domain": "manufacturing",
  "owner": "data-platform@example.org",
  "steward": "operations-data-steward",
  "classification": "internal",
  "tags": ["telemetry", "time-series"],
  "contract": { "id": "silver.telemetry", "version": "1.2.0" },
  "certification": { "status": "certified", "reviewed_on": "2026-10-06" },
  "freshness_sla_minutes": 15,
  "upstream": ["lake.bronze.telemetry_raw"],
  "downstream": ["lake.gold.dq_metrics_hourly", "ml.features_filler"],
  "columns": [
    { "name": "value", "type": "double", "unit_column": "unit",
      "glossary_term": "Vibration velocity", "description": "Engineering-unit value." },
    { "name": "operator_id", "type": "string", "classification": "pii.direct_identifier",
      "masking": "hash" }
  ]
}
```

### Common Pitfalls

- **Treating the catalog as a one-time documentation project:** Without continuous harvesting and stewardship, metadata decays within months.
- **Harvesting without curation:** Auto-ingested metadata with empty descriptions produces a populated but unusable catalog.
- **Using source addresses as identifiers:** Re-commissioning a PLC changes addresses. Use stable tag identifiers that map to addresses.
- **Ignoring physical context:** Datasets without asset path, unit, and calibration context cannot be interpreted safely.
- **Confusing alarm limits with validity limits in metadata:** Stored ranges should say which kind they are.
- **No ownership:** Datasets without owners cannot be certified, fixed, or retired.
- **Lineage gaps:** Partial lineage creates false confidence in impact analysis. Track coverage and show unknowns explicitly.
- **Over-reliance on automated classification:** Misses and false positives both occur, so confirm high-risk labels.
- **Unreviewed AI-generated descriptions:** Plausible but wrong text spreads quickly once published.
- **Active scanning of controllers:** Aggressive crawling can disturb real-time devices. Browse gateways and pace requests.
- **Treating metadata as non-sensitive:** Asset inventories and topic structures can aid attackers, so control access.
- **Taxonomy sprawl:** Unlimited free-form tags destroy filtering value. Govern the vocabulary.
- **Catalog disconnected from enforcement:** Labels that do not drive masking or access policy are documentation, not control.
- **No versioning of definitions:** KPI formulas change. Old reports must be traceable to the definition in force at the time.
- **Tool-first adoption:** Buying a catalog before defining the metadata standard, roles, and processes yields low adoption.

**Key Points**

- **Metadata** describes data's structure, meaning, origin, quality, ownership, and handling rules. A **data catalog** turns it into a searchable, governed inventory.
- In CPS and Industry 4.0, physical context (tag identity, units, asset path, calibration, timestamp semantics, quality codes) is essential to interpreting any measurement.
- Metadata types include technical, business, operational, provenance, governance, quality, social, physical, and semantic, and each has a different source and update rhythm.
- Catalogs combine **pull and push harvesting**, a **metadata graph**, **search**, **lineage**, **classification**, **policy hooks**, and **APIs and events**, and they sit above technical lakehouse catalogs, schema registries, and master data systems.
- **Lineage** at dataset, column, job, and physical levels enables impact analysis and root-cause search through graph traversal, and **OpenLineage** and **W3C PROV** provide interoperable ways to record it.
- **Glossaries and semantic identifiers** (including AAS semantic IDs and OPC UA companion specifications) align meaning across systems and sites.
- **Tag-based classification and policy** scale governance, and labels should propagate along lineage and drive enforcement.
- **Active metadata** turns catalog events into automation, which must be reversible, logged, and bounded.
- **Data contracts and schema registries** define expectations, and the catalog records which versions each dataset follows and who depends on them.
- **Metadata quality and adoption** need their own metrics: ownership, documentation, lineage and certification coverage, freshness, and search success.
- Harvesting from OT systems must be **read-only, paced, and routed through gateways**, and metadata itself needs access control.

**Conclusion**

Metadata management is what makes industrial data usable at scale. Raw telemetry, event streams, and enterprise records become trustworthy assets only when they are described with stable identifiers, engineering units, asset context, calibration state, business definitions, ownership, lineage, quality evidence, and handling rules. A data catalog operationalizes this by harvesting technical metadata automatically, capturing runtime lineage, enabling human curation, and exposing the result through search, APIs, and policy enforcement. Success depends less on tool choice than on a clear minimum metadata standard, named owners and stewards, automated yet reviewed enrichment, measured coverage, and a secure harvesting approach that respects the OT boundary. Treated as living infrastructure rather than documentation, the catalog shortens discovery, makes impact analysis routine, supports compliance, and gives analytics and machine learning a dependable foundation.

**Related Topics**

- OpenLineage specification details and lineage collectors
- Data contracts, schema registries, and schema evolution strategies
- Asset Administration Shell (IEC 63278) submodels and semantic IDs
- OPC UA information modeling and companion specifications
- ISA-95 / IEC 62264 equipment hierarchy modeling and effective-dated master data
- Master data management for assets, products, and suppliers
- Ontologies and knowledge graphs for manufacturing (RDF, OWL, SHACL, SOSA/SSN)
- Data mesh, data products, and federated computational governance
- Data classification, privacy engineering, and tag-based access control
- Data quality frameworks and quality metadata (Great Expectations, Soda, Deequ)
- Lakehouse catalog internals (Iceberg REST catalog, Delta log, Unity Catalog, Apache Polaris, Nessie)
- Search relevance engineering and semantic retrieval for catalogs
- LLM-assisted metadata enrichment with human-in-the-loop review
- ALCOA+ data integrity, audit trails, and electronic records in regulated manufacturing
- OT/IT security architecture for metadata harvesting (IEC 62443 zones and conduits)