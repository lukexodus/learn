## Semantic Interoperability Layers and Data Models


### Introduction and Scope

**Interoperability** is the ability of two or more systems to exchange information and use it correctly without special effort from the user. In a Cyber-Physical System (CPS), the participants include sensors, PLCs, CNC controllers, edge gateways, MES/ERP software, digital twins, and cloud analytics, often from different vendors and different decades.

**Semantic interoperability** is the layer at which the parties agree on the *meaning* of the data. Two systems can parse each other's messages perfectly (syntactic interoperability) and still misinterpret them, for example by reading `72` as °F when it is °C.

This topic covers:

- The layers of interoperability and how reference frameworks describe them.
- The elements that make up "meaning" (identifiers, definitions, units, structure, quality, context).
- The main data-model families used in Industry 4.0: OPC UA information models, the Asset Administration Shell (AAS), ECLASS/IEC CDD dictionaries, MTConnect, AutomationML, W3C Web of Things, Sparkplug B/Unified Namespace, and the Semantic Web stack.
- Techniques for mapping, aligning, validating, and governing models.

**Refresher: OPC UA information model.** OPC UA (IEC 62541) exposes a graph of typed *nodes* (Objects, Variables, Methods, Types) connected by typed *references*. A *Companion Specification* is a standardized domain model (for example for machine tools or robotics) published as NodeSet2 XML so every compliant server exposes the same structure and semantics.

**Key Points**

- Interoperability is layered. A lower layer working does not imply that a higher layer works.
- Meaning requires more than a name. A usable semantic description combines a globally unique identifier, a definition, a data type, a unit, a structure, and context.
- Standards-based semantics come from shared dictionaries and models (companion specifications, ECLASS/IEC CDD, QUDT) referenced by identifier, not from tag-naming conventions alone.
- There is no single universal model. Practical architectures use a canonical model and explicit, versioned mappings from each source.
- Semantic quality can be tested automatically (schema validation, SHACL, conformance tools) and should be governed like software.

---

### The Semantic Gap

#### Why Names and Types Are Not Enough

A raw tag such as `TT_101.PV = 72.0` leaves most questions unanswered:

| Question | Typically missing |
| --- | --- |
| What is measured? | Quantity kind (temperature of what: spindle, coolant, ambient?) |
| In what unit? | Unit of measure (°C, °F, K) |
| How trustworthy? | Quality/status, calibration, sensor range |
| When was it true? | Source timestamp and time base |
| Where does it belong? | Asset and location context (machine, line, site) |
| What may be done with it? | Access rights, whether it is writable, alarm limits |
| Which definition applies? | Dictionary entry and its version |

A well-known illustration of a unit mismatch is the 1999 Mars Climate Orbiter loss, attributed to one software component producing impulse data in pound-force seconds while another expected newton-seconds. Both sides handled the numbers syntactically correctly.

**Key Points**

- Syntax answers "can I parse it?" Semantics answers "do I understand it the same way?"
- Semantic errors are silent: the system keeps running with wrong numbers.

---

### Interoperability Layers

#### A Layered View

(svg_diagram) The following diagram shows a commonly used decomposition of interoperability into six layers. Each layer assumes the one below it works.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" height="520" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Interoperability Layer Stack (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Interoperability Layer Stack (svg_diagram)</text>
<rect x="20" y="50" width="300" height="60" rx="8" fill="#f3f3f3" stroke="#555555" />
<text x="170" y="75" text-anchor="middle" font-weight="bold" fill="#111111">6. Organizational</text>
<text x="170" y="95" text-anchor="middle" font-size="12" fill="#111111">Do parties share goals, roles and processes?</text>
<rect x="330" y="50" width="550" height="60" rx="8" fill="#ffffff" stroke="#555555" />
<text x="605" y="75" text-anchor="middle" fill="#111111">Business processes, ISA-95 activity models, agreements,</text>
<text x="605" y="95" text-anchor="middle" fill="#111111">data governance policies, ecosystem rules</text>
<rect x="20" y="120" width="300" height="60" rx="8" fill="#f3e8f7" stroke="#6c3483" />
<text x="170" y="145" text-anchor="middle" font-weight="bold" fill="#111111">5. Pragmatic (behavioral)</text>
<text x="170" y="165" text-anchor="middle" font-size="12" fill="#111111">Do parties agree on use and effect of data?</text>
<rect x="330" y="120" width="550" height="60" rx="8" fill="#ffffff" stroke="#6c3483" />
<text x="605" y="145" text-anchor="middle" fill="#111111">OPC UA Methods and state machines, PackML (ISA-88) states,</text>
<text x="605" y="165" text-anchor="middle" fill="#111111">AAS operations, alarm acknowledgement workflows</text>
<rect x="20" y="190" width="300" height="60" rx="8" fill="#e6f4ea" stroke="#2e6b3f" />
<text x="170" y="215" text-anchor="middle" font-weight="bold" fill="#111111">4. Semantic</text>
<text x="170" y="235" text-anchor="middle" font-size="12" fill="#111111">Do parties agree on what data means?</text>
<rect x="330" y="190" width="550" height="60" rx="8" fill="#ffffff" stroke="#2e6b3f" />
<text x="605" y="215" text-anchor="middle" fill="#111111">ECLASS / IEC CDD identifiers, QUDT / UNECE units, companion</text>
<text x="605" y="235" text-anchor="middle" fill="#111111">specification types, ontologies (OWL, SOSA/SSN)</text>
<rect x="20" y="260" width="300" height="60" rx="8" fill="#fdf2d9" stroke="#8a6d1d" />
<text x="170" y="285" text-anchor="middle" font-weight="bold" fill="#111111">3. Structural</text>
<text x="170" y="305" text-anchor="middle" font-size="12" fill="#111111">Do parties agree on how data is organised?</text>
<rect x="330" y="260" width="550" height="60" rx="8" fill="#ffffff" stroke="#8a6d1d" />
<text x="605" y="285" text-anchor="middle" fill="#111111">OPC UA address space and NodeSet2, AAS metamodel and submodels,</text>
<text x="605" y="305" text-anchor="middle" fill="#111111">AutomationML (CAEX), RDF graphs</text>
<rect x="20" y="330" width="300" height="60" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="170" y="355" text-anchor="middle" font-weight="bold" fill="#111111">2. Syntactic</text>
<text x="170" y="375" text-anchor="middle" font-size="12" fill="#111111">Can parties parse each other's messages?</text>
<rect x="330" y="330" width="550" height="60" rx="8" fill="#ffffff" stroke="#34495e" />
<text x="605" y="355" text-anchor="middle" fill="#111111">UA binary, JSON, XML, JSON-LD, Turtle,</text>
<text x="605" y="375" text-anchor="middle" fill="#111111">Protocol Buffers (Sparkplug B), CBOR</text>
<rect x="20" y="400" width="300" height="60" rx="8" fill="#e8eef7" stroke="#34495e" />
<text x="170" y="425" text-anchor="middle" font-weight="bold" fill="#111111">1. Technical</text>
<text x="170" y="445" text-anchor="middle" font-size="12" fill="#111111">Can bits be exchanged securely?</text>
<rect x="330" y="400" width="550" height="60" rx="8" fill="#ffffff" stroke="#34495e" />
<text x="605" y="425" text-anchor="middle" fill="#111111">Ethernet / TSN, TCP/UDP, TLS, OPC UA TCP, MQTT,</text>
<text x="605" y="445" text-anchor="middle" fill="#111111">HTTP, AMQP, 5G</text>

<text x="450" y="492" text-anchor="middle" fill="`#333333`">Higher layers add shared meaning and shared behavior on top of working lower layers.</text>

</svg>

| Layer | Question answered | Typical failure when missing |
| --- | --- | --- |
| Technical | Can messages be delivered? | No connection, packet loss, no encryption |
| Syntactic | Can the message be decoded? | Parse errors, wrong encoding, schema mismatch |
| Structural | Is the data organized the same way? | Client cannot find the value in the hierarchy |
| Semantic | Is the meaning the same? | Wrong units, wrong state interpretation, wrong quantity |
| Pragmatic | Is the intended effect the same? | A "reset" command means different things on two machines |
| Organizational | Are processes and responsibilities aligned? | Data is correct but nobody owns or may use it |

Different frameworks fold the structural layer into the syntactic or semantic layer. The decomposition above is a teaching model, not a normative standard.

#### Reference Frameworks

| Framework | Layers or levels | Relevance |
| --- | --- | --- |
| **LCIM** (Levels of Conceptual Interoperability Model, Tolk) | 0 no interoperability, 1 technical, 2 syntactic, 3 semantic, 4 pragmatic, 5 dynamic, 6 conceptual | Useful to score how far two systems actually interoperate |
| **EIF** (European Interoperability Framework) | Technical, semantic, organisational, legal, with integrated governance | Policy and ecosystem view; relevant to data spaces |
| **RAMI 4.0** (Reference Architectural Model Industrie 4.0, DIN SPEC 91345) | Asset, Integration, Communication, Information, Functional, Business | The Communication layer addresses syntax/transport, the Information layer addresses data and semantics |
| **IIRA** (Industrial Internet Reference Architecture) | Interoperability viewed as connectivity, syntactic, and semantic | Aligns with the technical/syntactic/semantic split |

**LCIM levels in practice.** At level 3 (semantic), parties share a data model and its meaning. At level 4 (pragmatic), they also share the context of use, i.e. what the exchange is for and what each party will do with it. Levels 5 and 6 (dynamic and conceptual) concern changing state over time and fully aligned abstract models. They are rarely achieved without a shared formal ontology.

#### How OPC UA Maps onto the Layers

| Layer | OPC UA mechanism |
| --- | --- |
| Technical | UA-TCP, HTTPS, WebSockets, PubSub over UDP/MQTT/AMQP; TLS-like SecureChannel |
| Syntactic | UA binary encoding, JSON encoding, XML encoding |
| Structural | Address space: Objects, Variables, Methods, references (`HasComponent`, `HasProperty`, `Organizes`), ObjectTypes with modelling rules |
| Semantic | Companion specification types and enumerations, `EngineeringUnits` and `EURange` properties, namespace URIs, dictionary references to external identifiers (OPC 10000-19, Dictionary Reference) |
| Pragmatic | Methods, state machines (for example program and job state machines), Alarms and Conditions, role-based permissions |
| Organizational | Profiles and conformance units, companion specification working groups (for example VDMA/OPC Foundation), the UA Cloud Library for NodeSet distribution |

[Unverified] Exact specification part numbers and publication names should be confirmed on the OPC Foundation site for the release you use.

---

### Anatomy of Meaning

A machine-interpretable description of a data point typically has the following parts.

| Element | Purpose | Example mechanism |
| --- | --- | --- |
| **Identifier** | Globally unique, stable reference to a concept | IRDI (ISO 29002-5), IRI/URI, OPC UA namespace URI + browse name |
| **Definition** | Human- and machine-readable description | IEC 61360 definition text, `rdfs:comment`, OPC UA `Description` |
| **Data type** | Representation and range | `xs:double`, OPC UA `Double`, enumeration |
| **Unit and quantity kind** | Physical dimension and scale | UNECE Recommendation 20 codes, UCUM, QUDT |
| **Structure** | Position in a hierarchy, composition, relationships | Object types, submodels, `HasComponent`, `rdfs:subClassOf` |
| **Constraints** | Allowed values, cardinality, ranges | `EURange`, value lists, SHACL shapes, modelling rules |
| **Quality and timestamp** | Trustworthiness and time of validity | OPC UA `StatusCode`, source timestamp |
| **Provenance** | Origin and processing history | W3C PROV-O, audit events |
| **Context** | Which asset, which operating mode, which process step | Asset identifiers, location hierarchy, job references |

**Key Points**

- A *semantic identifier* is the anchor. When two models both point to the same dictionary entry, a machine can establish equivalence without guessing from names.
- Units are part of the semantics, not decoration.
- Quality and time are semantic as well: a `Good` value from 10 minutes ago is not the same statement as one from 10 ms ago.

---

### The Spectrum of Semantic Expressiveness

Not every use case needs an ontology. The following ladder shows increasing formality and cost.

```mermaid
flowchart LR
    A["Tag names"] --> B["Naming conventions"]
    B --> C["Controlled vocabulary or dictionary"]
    C --> D["Taxonomy or classification"]
    D --> E["Typed information model"]
    E --> F["Ontology with formal axioms"]
```

| Level | Description | Example | Machine reasoning |
| --- | --- | --- | --- |
| Tag names | Free-form strings | `TT_101` | None |
| Naming convention | Pattern-based names | `Site1.Line2.Mill01.SpindleTemp` | String parsing only |
| Controlled vocabulary / dictionary | Agreed terms with definitions and identifiers | ECLASS properties, MTConnect data item types | Lookup and equivalence by identifier |
| Taxonomy / classification | Hierarchy of classes | ECLASS classification tree | Subclass inference (simple) |
| Typed information model | Types, instances, references, constraints | OPC UA companion specifications, AAS submodel templates | Structural validation, type-based queries |
| Ontology | Formal logic axioms (classes, properties, restrictions) | OWL ontologies, SOSA/SSN, BFO-based industrial ontologies | Automated classification, consistency checks |

Most industrial deployments today operate at the dictionary and typed-model levels. Ontologies are mainly used for engineering knowledge graphs, data integration, and cross-domain alignment. [Inference] This reflects tooling maturity and cost rather than a technical limit.

---

### Data Model Families

#### Overview

| Model / standard | Primary purpose | Typical serialization | Semantic mechanism | Runtime vs. engineering |
| --- | --- | --- | --- | --- |
| **OPC UA information model** (IEC 62541; companion specs) | Live access to typed machine data | NodeSet2 XML (model), UA binary/JSON (data) | ObjectTypes, DataTypes, enumerations, references, optional dictionary references | Runtime and model exchange |
| **MTConnect** | Read-only streaming of equipment data | XML, JSON over HTTP | Standard vocabulary of types, subtypes, categories (SAMPLE, EVENT, CONDITION) | Runtime |
| **Asset Administration Shell** (IEC 63278-1; IDTA specifications) | Digital representation of an asset (digital twin "type 1 / type 2/3" per IDTA concepts) | JSON, XML, RDF, AASX package | `semanticId` references to dictionary entries; submodel templates | Both |
| **ECLASS / IEC CDD** (ISO 13584 / IEC 61360) | Product and property dictionaries | Dictionary exports, APIs | IRDI-identified classes and properties with definitions, units, data types | Reference data |
| **AutomationML** (IEC 62714; CAEX, IEC 62424) | Engineering data exchange (plant topology, geometry, logic) | XML | Role classes, interface classes, system unit classes | Engineering |
| **W3C Web of Things Thing Description** | Describing network interfaces of things | JSON-LD | `@context`, `@type` with vocabularies, data schemas | Runtime description |
| **Sparkplug B** (Eclipse Sparkplug; ISO/IEC 20237) | MQTT payload and state management | Protocol Buffers over MQTT | Metric names, data types, properties, birth/death certificates | Runtime |
| **Unified Namespace (UNS)** | Topic hierarchy for event-driven architectures | MQTT topics (payload-agnostic) | ISA-95-style hierarchy in topic path | Runtime |
| **ISA-95 / IEC 62264**, **ISA-88 / IEC 61512** | Enterprise-control integration and batch/state models | UML models, B2MML (XML) | Equipment hierarchy, activity models, state models | Both |
| **SAMM / ESMF** (Semantic Aspect Meta Model, Eclipse Semantic Modeling Framework) | Describing data aspects for data spaces | Turtle (RDF) | Aspect models with characteristics, units, generated JSON Schema/AAS | Both |
| **RDF / OWL / SHACL / SPARQL** (W3C) | General knowledge graphs | Turtle, JSON-LD, RDF/XML | Formal vocabularies and constraints | Both |

[Unverified] Version numbers and the status of individual specifications change regularly. Check the publishing organization before relying on any release.

#### OPC UA Information Models

- **ObjectTypes** (for example a machine tool type) define mandatory and optional components through modelling rules, and instances inherit them.
- **Companion specifications** are published as NodeSet2 XML with their own namespace URI, publication date, and declared dependencies. Loading order follows dependencies.
- **Semantics inside the model:** type definitions, enumeration DataTypes, `EngineeringUnits` (an `EUInformation` structure) and `EURange` on analog variables, and `StatusCode` for quality.
- **External references:** a node can reference an entry in an external dictionary (for example an ECLASS IRDI) through the dictionary reference mechanism, so that the node's meaning is anchored in a shared catalog. [Unverified] Confirm the exact reference and type names against the dictionary-reference part of the specification you target.

**Namespace indexes are session-local.** A client maps namespace *URIs* to indexes at runtime, so a NodeId's numeric namespace index is not a stable identifier across servers.

#### Asset Administration Shell (AAS)

**Refresher.** The AAS is the Industry 4.0 digital-twin concept standardized in IEC 63278-1 and specified by the Industrial Digital Twin Association (IDTA) and Plattform Industrie 4.0. An AAS wraps one asset and organizes its information into **submodels**, each containing **submodel elements** (Property, MultiLanguageProperty, Range, File, Operation, SubmodelElementCollection, and others).

Semantic features:

- Every submodel and element can carry a `semanticId`, a reference to a definition in an external dictionary (for example an ECLASS IRDI or an IRI).
- **Submodel templates** (for example Digital Nameplate, Technical Data, Carbon Footprint) are published by the IDTA so that different vendors fill the same structure with the same semantic IDs.
- **Concept descriptions** can carry an IEC 61360-style data specification (preferred name, definition, data type, unit) so a consumer can resolve meaning offline.
- Serializations include JSON, XML, RDF, and the AASX package format; a REST API exposes repositories and registries.

AAS and OPC UA are complementary: OPC UA excels at live, typed access to a running machine; the AAS excels at lifecycle-wide, vendor-neutral asset description. Companion work exists for mapping AAS content to OPC UA and vice versa. [Unverified] The specific specification numbers and maturity of those mappings should be confirmed with the IDTA and the OPC Foundation.

#### ECLASS, IEC CDD, and IEC 61360

**Refresher.** ECLASS is an ISO/IEC-compliant product classification and property dictionary. IEC CDD (Common Data Dictionary) is a comparable IEC-maintained dictionary. Both follow the data model of IEC 61360 / ISO 13584 (PLIB), where each *property* is a **data element type** with a stable identifier.

**IRDI structure** (ISO 29002-5), shown with a commonly used ECLASS example:

```plaintext
0173-1#02-AAO677#002
│    │ │  │      └─ version of the item
│    │ │  └─ item code
│    │ └─ item type (02 = property, 01 = class)
│    └─ organization identifier
└─ international code designator (0173 = ECLASS)
```

Attributes of an IEC 61360-style data element type:

| Attribute | Meaning |
| --- | --- |
| Identifier (IRDI) | Globally unique and versioned |
| Preferred name / short name | Human-readable labels, per language |
| Definition | Unambiguous prose definition |
| Data type | `STRING`, `REAL_MEASURE`, `INTEGER_COUNT`, `BOOLEAN`, `RATIONAL`, and so on |
| Unit of measure | Unit symbol or unit identifier |
| Value format | Representation pattern |
| Value list | Enumerated permitted values, each with its own identifier |
| Symbol | Mathematical or engineering symbol |
| Version / revision | Change control |

#### MTConnect

MTConnect expresses meaning by a controlled vocabulary of data item `type` (and `subType`), `category` (`SAMPLE`, `EVENT`, `CONDITION`), and enumerated values (for example `Execution` = `ACTIVE`, `READY`, `FEED_HOLD`). Its strength is a rich, equipment-specific vocabulary that is easy to adopt over HTTP. Meaning is carried by the standard's vocabulary, not by globally resolvable identifiers, so cross-standard alignment requires an explicit mapping.

#### AutomationML

AutomationML (IEC 62714) uses CAEX (IEC 62424) as a container for **role classes** (what something *is*, for example a conveyor), **interface classes** (connection points), and **system unit classes** (vendor implementations). It targets engineering-time data exchange between tools (plant design, simulation, PLC engineering) and is a common source for generating runtime models.

#### W3C Web of Things Thing Description

A Thing Description (TD) is a JSON-LD document that describes a device's *properties*, *actions*, and *events*, and the protocol *forms* to access them. Semantic annotation happens through the JSON-LD `@context` and `@type`, which let a TD reuse terms from external vocabularies. TD 1.1 is a W3C Recommendation. [Unverified] Check the W3C site for the current version.

#### Sparkplug B and the Unified Namespace

**Refresher.** MQTT is a lightweight publish/subscribe transport. It carries opaque payloads, so any semantics must come from conventions on top of it.

- **Sparkplug B** defines a topic namespace (`spBv1.0/<group>/<message type>/<edge node>/<device>`), a Protocol Buffers payload with typed metrics, optional metric *properties* (for example engineering units), and *birth/death certificates* (`NBIRTH`, `DBIRTH`, `NDEATH`, `DDEATH`) that declare the available metrics and connection state.
- It standardizes **state and structure**, but not the domain vocabulary: what a metric named `Spindle/Temperature` means still depends on naming conventions or an external model.
- A **Unified Namespace (UNS)** is an architectural pattern in which a single broker hierarchy (commonly modeled after ISA-95: enterprise/site/area/line/cell) holds the current state of the business. The hierarchy provides location context. It does not define payload semantics, so UNS deployments typically pair it with a payload schema or a model.

#### The Semantic Web Stack

| Technology | Role |
| --- | --- |
| **RDF** | Graph data model of subject–predicate–object triples identified by IRIs |
| **RDFS / OWL** | Vocabularies and ontologies with class hierarchies and logical axioms (open-world reasoning) |
| **SHACL** | Constraint language to validate RDF graphs (closed-world style validation) |
| **SPARQL** | Query language over RDF |
| **JSON-LD / Turtle** | Serializations; JSON-LD lets ordinary JSON carry linked-data context |
| **SKOS** | Vocabulary for concept schemes and mapping relations between them |
| **SOSA/SSN** | W3C/OGC ontology for sensors, observations, and actuations |
| **QUDT** | Ontology and vocabulary of units, quantity kinds, and dimensions |
| **PROV-O** | Provenance ontology |
| **SAREF** (ETSI) | Reference ontology for smart devices and IoT, with domain extensions |

---

### Semantic Identifiers and Resolution

A *semantic identifier* (`semanticId` in AAS, an IRDI, an IRI, or an OPC UA dictionary reference) is useful only if it can be **resolved** to a definition.

```mermaid
sequenceDiagram
    participant P as Producer machine or AAS server
    participant K as Consumer application
    participant R as Dictionary or registry service
    P->>K: Property value with semanticId and valueType
    K->>K: Look up semanticId in local cache
    alt cache miss
        K->>R: Resolve semanticId
        R-->>K: Name, definition, data type, unit, version
        K->>K: Store in cache keyed by identifier and version
    end
    K->>K: Check valueType and unit against the definition
    K->>K: Convert to canonical unit if needed
    K->>K: Use the value in application logic
```

Practical rules:

- **Cache by identifier and version.** Versioned identifiers (such as IRDIs ending in a version number) make caches safe; unversioned IRIs need change tracking.
- **Prefer offline-resolvable models.** Ship concept descriptions or a local dictionary snapshot with the application, so that edge systems do not depend on an internet connection to interpret data.
- **Decide how to handle unknown identifiers**: reject, quarantine for review, or accept as opaque. Silent acceptance defeats the purpose.
- **Use private namespaces deliberately.** When no standard definition exists, define the term in an organization-controlled namespace (for example `https://example.com/dict/MaxSpindleSpeed`), document it, and later align it to a standard entry.

---

### Units, Quantities, and Value Semantics

#### Unit Systems

| System | Notes |
| --- | --- |
| **UNECE Recommendation 20** | Three-character unit codes (for example `CEL` for degree Celsius, `MMT` for millimetre, `BAR` for bar). OPC UA `EUInformation` commonly references this code list. |
| **UCUM** | Unified Code for Units of Measure: case-sensitive, machine-parsable unit strings (for example `Cel`, `mm`, `bar`) |
| **QUDT** | Ontology with IRIs for units, quantity kinds, and conversion factors; machine-readable dimensional analysis |
| **SI / ISO 80000** | The underlying measurement system and quantity definitions |

**How OPC UA encodes units.** `EUInformation` contains a `NamespaceUri` (for UNECE codes, `http://www.opcfoundation.org/UA/units/un/cefact`), a numeric `UnitId`, a `DisplayName`, and a `Description`. By convention, the `UnitId` is the integer formed from the ASCII characters of the UNECE code: for `CEL`, the bytes `0x43 0x45 0x4C` give $4408652$. A `UnitId` of $-1$ means the unit is not identified by that code list.

#### Conversion

Most engineering conversions are affine:

$$x_{target} = a \cdot x_{source} + b$$

For example, Celsius to Fahrenheit uses $a = 1.8$ and $b = 32$:

$$F = 1.8\,C + 32$$

Differences (intervals) convert with $b = 0$, which is a frequent source of errors: a temperature *difference* of $10\,K$ equals $18\,^\circ F$ of difference, not $50\,^\circ F$.

Percent deadbands and alarm limits depend on the declared range. For an analog value with range $[L, H]$ (for example `EURange` in OPC UA), a percent deadband $p$ corresponds to an absolute change of:

$$\Delta_{abs} = \frac{p}{100}\,(H - L)$$

#### Quality and Time

OPC UA values travel as a `DataValue` with a `StatusCode` (Good, Uncertain, or Bad) plus source and server timestamps. MTConnect uses `UNAVAILABLE` and `CONDITION` levels. Sparkplug B metrics carry a timestamp and an `is_null` flag. In every model, mapping must preserve these. A bad or unavailable value must never be translated into the number zero.

---

### OPC UA and the Semantic Web: Conceptual Correspondence

OPC UA information models and OWL ontologies describe similar things in different ways. The following table is a design aid used when translating between them.

**[Inference]** The correspondence is not normative, and exact equivalence depends on the modelling choices of each side.

| OPC UA | RDF / OWL / SHACL analogue |
| --- | --- |
| ObjectType | `owl:Class` |
| Object (instance) | Individual with `rdf:type` |
| `HasSubtype` | `rdfs:subClassOf` |
| Reference (`HasComponent`, `Organizes`) | `owl:ObjectProperty` |
| Variable / Property value | `owl:DatatypeProperty` |
| Modelling rule Mandatory / Optional | SHACL `sh:minCount 1` / `sh:minCount 0` |
| DataType and `ValueRank` | `rdfs:range` with `xsd` datatypes; `sh:datatype`, cardinality |
| `EngineeringUnits` | `qudt:unit` |
| `EURange` | `sh:minInclusive` / `sh:maxInclusive` or a QUDT range |
| NamespaceUri | Ontology IRI / namespace prefix |
| `StatusCode` | No direct analogue; model as an explicit quality property |

**Open-world vs. closed-world.** OWL reasoning assumes an *open world*: absence of a statement does not mean it is false. OPC UA address spaces and SHACL validation behave as a *closed world*: a missing mandatory component is an error. For validating industrial data, SHACL-style closed-world checks are usually what engineers actually want, while OWL reasoning is used for classification and integration.

---

### Hands-On Examples

#### Example 1: Turning OPC UA Engineering Units into a Semantic Record

This pure-Python example decodes the OPC UA `UnitId` convention, maps the UNECE code to a QUDT unit IRI, and flags anything that cannot be mapped. The input dictionaries stand in for values read from an OPC UA server.

**Example**

```python
import json

CEFACT_URI = "http://www.opcfoundation.org/UA/units/un/cefact"

# Illustrative lookup. Verify IRIs against the QUDT release you use.
UNECE_TO_QUDT = {
    "CEL": "http://qudt.org/vocab/unit/DEG_C",
    "MMT": "http://qudt.org/vocab/unit/MilliM",
    "BAR": "http://qudt.org/vocab/unit/BAR",
}


def unit_id_from_code(code: str) -> int:
    """Encode a UNECE code the way OPC UA EUInformation.UnitId does."""
    return int.from_bytes(code.encode("ascii"), "big")


def unece_code(unit_id: int) -> str:
    """Decode an OPC UA UnitId back to its UNECE code."""
    length = (unit_id.bit_length() + 7) // 8
    return unit_id.to_bytes(length, "big").decode("ascii")


def annotate(var: dict) -> dict:
    eu = var["engineering_units"]
    record = {
        "browsePath": var["browse_path"],
        "value": var["value"],
        "status": var["status"],
        "range": var.get("eu_range"),
        "unitIri": None,
        "issues": [],
    }
    if eu["namespace_uri"] != CEFACT_URI or eu["unit_id"] < 0:
        record["issues"].append("unit not identified by the UNECE code list")
        return record

    code = unece_code(eu["unit_id"])
    record["uneceCode"] = code
    record["unitIri"] = UNECE_TO_QUDT.get(code)
    if record["unitIri"] is None:
        record["issues"].append(f"no QUDT mapping for UNECE code {code}")
    if var["status"] != "Good":
        record["issues"].append("value quality is not Good")
    return record


variables = [
    {"browse_path": "Mill01/Spindle/Temperature", "value": 68.4, "status": "Good",
     "engineering_units": {"namespace_uri": CEFACT_URI, "unit_id": unit_id_from_code("CEL")},
     "eu_range": [0.0, 150.0]},
    {"browse_path": "Mill01/Spindle/Speed", "value": 8000.0, "status": "Good",
     "engineering_units": {"namespace_uri": CEFACT_URI, "unit_id": unit_id_from_code("RPM")},
     "eu_range": [0.0, 12000.0]},
    {"browse_path": "Mill01/Coolant/Pressure", "value": 4.2, "status": "Uncertain",
     "engineering_units": {"namespace_uri": CEFACT_URI, "unit_id": unit_id_from_code("BAR")},
     "eu_range": [0.0, 10.0]},
]

for v in variables:
    print(json.dumps(annotate(v)))
```

**Output** (illustrative)

```plaintext
{"browsePath": "Mill01/Spindle/Temperature", "value": 68.4, "status": "Good", "range": [0.0, 150.0], "unitIri": "http://qudt.org/vocab/unit/DEG_C", "issues": [], "uneceCode": "CEL"}
{"browsePath": "Mill01/Spindle/Speed", "value": 8000.0, "status": "Good", "range": [0.0, 12000.0], "unitIri": null, "issues": ["no QUDT mapping for UNECE code RPM"], "uneceCode": "RPM"}
{"browsePath": "Mill01/Coolant/Pressure", "value": 4.2, "status": "Uncertain", "range": [0.0, 10.0], "unitIri": "http://qudt.org/vocab/unit/BAR", "issues": ["value quality is not Good"], "uneceCode": "BAR"}
```

The numeric `UnitId` values behind these codes are $4408652$ (`CEL`), $5394509$ (`RPM`), and $4342098$ (`BAR`). The unmapped `RPM` entry is the realistic outcome: mapping tables are never complete, so the pipeline must surface gaps instead of hiding them.

#### Example 2: RDF Observations, SPARQL, and SHACL Validation

This example uses `rdflib` and `pyshacl` to express sensor observations with SOSA and QUDT, queries them with SPARQL, and validates that every observation carries a unit.

**Example**

```python
from rdflib import Graph, Namespace, Literal, BNode, RDF, XSD
from pyshacl import validate

SOSA = Namespace("http://www.w3.org/ns/sosa/")
QUDT = Namespace("http://qudt.org/schema/qudt/")
UNIT = Namespace("http://qudt.org/vocab/unit/")
EX = Namespace("http://example.com/plant/")

g = Graph()
for prefix, ns in {"sosa": SOSA, "qudt": QUDT, "unit": UNIT, "ex": EX}.items():
    g.bind(prefix, ns)

g.add((EX.Mill01, RDF.type, SOSA.FeatureOfInterest))
g.add((EX.SpindleTempSensor, RDF.type, SOSA.Sensor))
g.add((EX.SpindleTemperature, RDF.type, SOSA.ObservableProperty))


def add_observation(obs_id, value, timestamp, unit=None):
    obs = EX[obs_id]
    g.add((obs, RDF.type, SOSA.Observation))
    g.add((obs, SOSA.madeBySensor, EX.SpindleTempSensor))
    g.add((obs, SOSA.observedProperty, EX.SpindleTemperature))
    g.add((obs, SOSA.hasFeatureOfInterest, EX.Mill01))
    g.add((obs, SOSA.resultTime, Literal(timestamp, datatype=XSD.dateTime)))
    result = BNode()
    g.add((obs, SOSA.hasResult, result))
    g.add((result, RDF.type, QUDT.QuantityValue))
    g.add((result, QUDT.numericValue, Literal(value, datatype=XSD.double)))
    if unit is not None:
        g.add((result, QUDT.unit, unit))


add_observation("obs1", 68.4, "2026-01-01T08:30:00Z", UNIT.DEG_C)
add_observation("obs2", 59.1, "2026-01-01T08:30:01Z", UNIT.DEG_C)
add_observation("obs3", 70.2, "2026-01-01T08:30:02Z")  # defect: no unit

SHAPES = """
@prefix sh:   <http://www.w3.org/ns/shacl#> .
@prefix sosa: <http://www.w3.org/ns/sosa/> .
@prefix qudt: <http://qudt.org/schema/qudt/> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .
@prefix ex:   <http://example.com/plant/> .

ex:ObservationShape a sh:NodeShape ;
    sh:targetClass sosa:Observation ;
    sh:property [ sh:path sosa:observedProperty ; sh:minCount 1 ; sh:maxCount 1 ] ;
    sh:property [ sh:path sosa:resultTime ; sh:minCount 1 ; sh:datatype xsd:dateTime ] ;
    sh:property [
        sh:path ( sosa:hasResult qudt:unit ) ;
        sh:minCount 1 ;
        sh:message "Every numeric result must carry a QUDT unit." ] .
"""
shapes = Graph().parse(data=SHAPES, format="turtle")

query = """
PREFIX sosa: <http://www.w3.org/ns/sosa/>
PREFIX qudt: <http://qudt.org/schema/qudt/>
PREFIX ex:   <http://example.com/plant/>
SELECT ?obs ?value ?unit WHERE {
  ?obs a sosa:Observation ;
       sosa:observedProperty ex:SpindleTemperature ;
       sosa:hasResult [ qudt:numericValue ?value ; qudt:unit ?unit ] .
  FILTER (?value > 60)
}
"""
for row in g.query(query):
    print("HOT:", row.obs, float(row.value), row.unit)

conforms, _, report_text = validate(g, shacl_graph=shapes)
print("Conforms:", conforms)
print(report_text)
```

**Output** (illustrative)

```plaintext
HOT: http://example.com/plant/obs1 68.4 http://qudt.org/vocab/unit/DEG_C
Conforms: False
Validation Report
Conforms: False
Results (1):
Constraint Violation in MinCountConstraintComponent ...
  Focus Node: ex:obs3
  Message: Every numeric result must carry a QUDT unit.
```

Two lessons follow. First, the SPARQL query silently ignores `obs3` because it has no unit, so a missing annotation produces *missing data*, not an error, unless validation runs. Second, a threshold such as `?value > 60` is only valid if all compared values share one unit. Pipelines should normalize to a canonical unit before comparing, or filter on the unit explicitly. Exact report wording depends on the `pyshacl` version.

#### Example 3: AAS Submodel with Semantic IDs

The following sketch follows the AAS JSON serialization style (metamodel version 3). It shows a nameplate-style submodel whose properties reference dictionary entries, plus a concept description for a vendor-defined term.

**Example**

```json
{
  "modelType": "Submodel",
  "id": "https://example.com/ids/sm/nameplate/mill01",
  "idShort": "DigitalNameplate",
  "kind": "Instance",
  "semanticId": {
    "type": "ExternalReference",
    "keys": [{ "type": "GlobalReference",
               "value": "https://admin-shell.io/zvei/nameplate/2/0/Nameplate" }]
  },
  "submodelElements": [
    {
      "modelType": "Property",
      "idShort": "ManufacturerName",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference", "value": "0173-1#02-AAO677#002" }]
      },
      "valueType": "xs:string",
      "value": "Example Machines GmbH"
    },
    {
      "modelType": "Property",
      "idShort": "SerialNumber",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference", "value": "0173-1#02-AAM556#002" }]
      },
      "valueType": "xs:string",
      "value": "SN-0001"
    },
    {
      "modelType": "Property",
      "idShort": "MaxSpindleSpeed",
      "semanticId": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference",
                   "value": "https://example.com/dict/MaxSpindleSpeed" }]
      },
      "valueType": "xs:double",
      "value": "12000"
    }
  ]
}
```

```json
{
  "modelType": "ConceptDescription",
  "id": "https://example.com/dict/MaxSpindleSpeed",
  "idShort": "MaxSpindleSpeed",
  "embeddedDataSpecifications": [
    {
      "dataSpecification": {
        "type": "ExternalReference",
        "keys": [{ "type": "GlobalReference",
                   "value": "https://admin-shell.io/DataSpecificationTemplates/DataSpecificationIec61360/3/0" }]
      },
      "dataSpecificationContent": {
        "modelType": "DataSpecificationIec61360",
        "preferredName": [{ "language": "en", "text": "maximum spindle speed" }],
        "unit": "rpm",
        "dataType": "REAL_MEASURE",
        "definition": [{ "language": "en",
                        "text": "Highest rotational speed of the main spindle permitted by the manufacturer." }]
      }
    }
  ]
}
```

[Unverified] The IRDIs, the nameplate `semanticId` IRI, and the data-specification IRI above are illustrative. Verify each one against the ECLASS catalog, the IDTA submodel template, and the JSON schema of your AAS metamodel version before use. Attribute names and required fields differ between metamodel releases.

#### Example 4: Web of Things Thing Description with Semantic Annotation

**Example**

```json
{
  "@context": [
    "https://www.w3.org/2022/wot/td/v1.1",
    { "sosa": "http://www.w3.org/ns/sosa/",
      "qudt": "http://qudt.org/schema/qudt/",
      "unit": "http://qudt.org/vocab/unit/" }
  ],
  "id": "urn:dev:ops:mill01",
  "title": "Mill01",
  "securityDefinitions": { "basic_sc": { "scheme": "basic", "in": "header" } },
  "security": ["basic_sc"],
  "properties": {
    "spindleTemperature": {
      "@type": "sosa:ObservableProperty",
      "title": "Spindle temperature",
      "type": "number",
      "unit": "°C",
      "qudt:unit": { "@id": "unit:DEG_C" },
      "readOnly": true,
      "forms": [{ "href": "https://mill01.example.com/properties/spindleTemperature" }]
    }
  }
}
```

The `qudt:unit` annotation relies on the extensible JSON-LD context to attach an unambiguous unit IRI next to the human-readable `unit` string. [Inference] Consumers that do not process JSON-LD will ignore the extra term, which keeps the description backward compatible.

#### Example 5: A Versioned Mapping Contract

A mapping should be a reviewable artifact, not hidden code. The following YAML shows one possible format for mapping an MTConnect `Execution` data item to a canonical machine-state property.

**Example**

```yaml
mapping:
  id: mtconnect-execution-to-canonical-state
  version: 1.2.0
  owner: data-governance-team
  source:
    system: mtconnect-agent-mill01
    dataItemType: EXECUTION
  target:
    model: urn:example:canonical:machine-state
    modelVersion: "1"
    property: ExecutionState
  valueMap:
    - { source: ACTIVE,      target: Executing, match: exactMatch }
    - { source: FEED_HOLD,   target: Held,      match: closeMatch }
    - { source: INTERRUPTED, target: Held,      match: closeMatch }
    - { source: READY,       target: Idle,      match: closeMatch }
    - { source: STOPPED,     target: Idle,      match: broadMatch }
    - { source: UNAVAILABLE, target: null,      quality: Bad_NoCommunication }
  unknownValuePolicy: quarantine
  units: not-applicable
  timestamp: map-source-timestamp
```

The `match` vocabulary borrows from SKOS (see the alignment section). The `unknownValuePolicy` makes the handling of unexpected values an explicit decision.

---

### Integration Architecture

#### Semantic Gateway Pattern

```mermaid
flowchart LR
    subgraph SRC["Heterogeneous sources"]
        A1["OPC UA servers with companion spec models"]
        A2["MTConnect agents"]
        A3["Sparkplug B edge nodes"]
        A4["Legacy PLC tags"]
    end
    subgraph GW["Semantic gateway"]
        B1["Protocol and syntax adapters"]
        B2["Mapping engine: structure, enums, units"]
        B3["Quality and timestamp normalization"]
        B4["Validation: SHACL, JSON Schema"]
    end
    subgraph CORE["Shared semantic layer"]
        C1["Canonical model and namespaces"]
        C2["Dictionary and unit registry"]
        C3["Knowledge graph and asset registry"]
    end
    subgraph USE["Consumers"]
        D1["MES and SCADA"]
        D2["Analytics and ML"]
        D3["Digital twin and AAS"]
    end
    A1 --> B1
    A2 --> B1
    A3 --> B1
    A4 --> B1
    B1 --> B2 --> B3 --> B4
    B4 --> C1
    C2 --> B2
    C1 --> C3
    C3 --> D1
    C3 --> D2
    C3 --> D3
```

#### Point-to-Point vs. Canonical Model

With $n$ systems that must all exchange data, point-to-point integration needs a translator for every ordered pair:

$$N_{p2p} = n(n-1)$$

A canonical (hub) model needs one translator into the canonical form and one back out for each system:

$$N_{hub} = 2n$$

| Systems $n$ | Point-to-point $N_{p2p}$ | Canonical $N_{hub}$ |
| --- | --- | --- |
| 5 | 20 | 10 |
| 10 | 90 | 20 |
| 50 | 2450 | 100 |

The canonical model also concentrates semantic decisions in one place. The price is that it must be designed, governed, and versioned, and it can become a bottleneck if it is too rigid. [Inference] Using an existing standard (such as a companion specification or AAS submodel template) as the canonical model usually lowers that cost.

#### Placement of Semantics

| Where semantics is applied | Advantages | Disadvantages |
| --- | --- | --- |
| **At the source** (machine exposes a standard model natively) | No translation loss; vendor owns correctness | Only for new or capable equipment |
| **At the edge gateway** | Brownfield support; close to data, low latency | Gateway becomes critical; mapping must be maintained per site |
| **In the platform** (central data layer) | One governance point; reuse across sites | Raw, ambiguous data travels further; harder to fix quality at the source |

Most real systems combine all three: native OPC UA where available, edge mapping for the legacy fleet, and platform-level normalization for cross-site analytics.

---

### Alignment and Mapping Methodology

#### Steps

1. **Inventory** the sources: protocols, model versions, data points, units, and quality semantics.
2. **Choose the target model(s)** (for example a companion specification or an AAS submodel template), and record the versions.
3. **Match concepts** at the structural level (where), the semantic level (what), and the value level (enumerations, units, ranges).
4. **Classify each match** (exact, close, broader, narrower, related) and document information loss.
5. **Implement** transformations as declarative mappings with tests.
6. **Validate** with schema checks and SHACL, and review unmapped items.
7. **Operate and govern**: version the mapping, monitor unmapped or unknown values, and re-run alignment when either model changes.

#### Match Types (SKOS Mapping Properties)

| Relation | Meaning | Safe for automatic value translation? |
| --- | --- | --- |
| `skos:exactMatch` | Concepts are interchangeable in all contexts | Yes |
| `skos:closeMatch` | Concepts are interchangeable in some contexts | Only with context rules and review |
| `skos:broadMatch` | The target concept is broader than the source | Yes for aggregation; the specific detail is lost |
| `skos:narrowMatch` | The target concept is narrower than the source | No, unless extra information selects the right target |
| `skos:relatedMatch` | Associative relationship only | No |

#### Evaluating Alignment Quality

When automatic matching is used (for example string similarity, embeddings, or ontology matchers), compare the proposed mappings with a human-verified reference set:

$$P = \frac{TP}{TP + FP} \qquad R = \frac{TP}{TP + FN} \qquad F_1 = \frac{2PR}{P + R}$$

Here $TP$ is the number of correct proposed matches, $FP$ the number of wrong proposals, and $FN$ the number of true matches missed.

Operational coverage metrics are also useful:

$$C_{sem} = \frac{N_{annotated}}{N_{total}} \qquad C_{map} = \frac{N_{mapped}}{N_{source}}$$

$C_{sem}$ is the share of data points carrying a resolvable semantic identifier, and $C_{map}$ is the share of source data points that have an approved mapping to the canonical model. [Inference] Targets for these ratios are organization-specific and should be set per use case.

#### Handling Loss and Ambiguity

- **Lossy mappings** should record what is lost (for example three source states collapsed into one).
- **Context-dependent meaning** (a "stop" that is planned in one machine mode and a fault in another) needs mapping rules that use a second variable, not only the value.
- **Unmapped values** should follow an explicit policy (quarantine, default, reject), and each occurrence should be logged.
- **Round-trip tests** (source → canonical → source) reveal silent loss.

---

### Governance, Versioning, and Testing

| Concern | Practice |
| --- | --- |
| **Namespace ownership** | Each model has an owning organization, a stable namespace URI/IRI, and a documented publication process |
| **Versioning** | Version models semantically. Treat removing or renaming an element, changing a data type or unit, or changing an enumeration's meaning as breaking changes. OPC UA NodeSet2 files carry a model version and publication date; IRDIs carry an item version |
| **Registries** | Use public catalogs where possible (ECLASS, IEC CDD, IDTA submodel templates, UA Cloud Library) and an internal registry for private terms |
| **Change control** | Review mapping and model changes like code, with tests, approvals, and release notes |
| **Conformance testing** | OPC UA conformance tooling, AAS package validators and schema checks, JSON Schema and SHACL validation in CI |
| **Monitoring** | Track unknown identifiers, unmapped enumeration values, unit-conversion failures, and quality-status distributions |
| **Documentation** | Keep a data dictionary linking each canonical property to its definition, unit, owner, and source mappings |
| **Security and trust** | Authenticate model sources, sign or checksum distributed model files, and restrict who may publish identifiers |

**Testing approach.**

- *Model-level:* validate NodeSet2 or AAS files against their schemas and check dependency order.
- *Data-level:* validate sample payloads against SHACL shapes or JSON Schema.
- *Behavior-level:* replay recorded data through the gateway and compare canonical output with expected results.
- *Regression:* when a standard model is updated, re-run the mapping tests and review the diff.

---

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Treating a syntactic match as semantic agreement | Silent misinterpretation | Verify identifiers, units, and enumerations explicitly |
| Free-text tag names as the only semantics | Mapping by guesswork, brittle automation | Attach dictionary identifiers and standardized types |
| Hardcoded namespace indexes (OPC UA) | Breaks after restart or on another server | Resolve by namespace URI and browse path |
| Ignoring units or assuming a default | Wrong analytics (for example °F vs °C) | Require unit on every numeric point; normalize at the gateway |
| Mapping `UNAVAILABLE` or Bad status to zero | Corrupted statistics | Preserve quality; carry null with status |
| Unversioned identifiers and models | Meaning drifts without notice | Pin versions; use versioned IRDIs and model versions |
| Over-modelling (a full ontology for a simple dashboard) | High cost, little benefit | Match model richness to the use case |
| Under-modelling (flat tag lists in a UNS) | Data lake with no meaning | Add a payload schema and semantic IDs |
| Collapsing different meanings into one canonical value | Information loss | Use match types; keep original value in a provenance field |
| Inventing private terms when a standard exists | Fragmentation | Search ECLASS, IEC CDD, and companion specs first |
| Relying on live dictionary lookups at the edge | Failures when offline | Cache or ship dictionary snapshots |
| No owner for mappings | Stale, unreviewed translations | Assign owners and review cycles |

---

### Design Guidance

1. **Start from use cases**, and identify which semantic elements (units, states, alarms, asset context) the consumers truly need.
2. **Reuse standards first**: companion specifications, AAS submodel templates, ECLASS/IEC CDD entries, QUDT units. Define private terms only for genuine gaps, and publish them in a documented namespace.
3. **Choose one canonical model per domain** and record the mapping from each source in versioned, declarative artifacts.
4. **Anchor every data point** with an identifier, a data type, a unit, a quality indicator, and a source timestamp.
5. **Validate continuously**, using schemas and SHACL at ingestion and conformance tools for models.
6. **Make loss visible** by recording match types, unmapped items, and unknown values.
7. **Design for evolution**: version models, test mappings on every change, and keep old versions resolvable.
8. **Balance formality and cost**: use dictionaries and typed models for most data, and apply ontologies and knowledge graphs where cross-domain integration or reasoning justifies them.

**Conclusion**

Semantic interoperability is the layer that turns connected systems into cooperating systems. Technical and syntactic interoperability get bytes and fields across the wire, but only shared definitions, units, structures, and behaviors let a MES, an analytics pipeline, and a digital twin all interpret the same value in the same way. In Industry 4.0 practice this is achieved by combining typed information models (OPC UA companion specifications), asset-centric descriptions with semantic identifiers (AAS), standardized dictionaries (ECLASS, IEC CDD) and unit vocabularies (UNECE, UCUM, QUDT), lightweight transport conventions (Sparkplug B, UNS), and, where needed, formal ontologies and validation (OWL, SHACL). Success depends as much on governance as on technology: versioned models, explicit and reviewed mappings, automated validation, and a clear owner for every definition.

**Related Topics**

- OPC UA information modeling: ObjectTypes, DataTypes, NodeSet2 authoring, and the UA ModelCompiler
- OPC UA dictionary references and linking nodes to ECLASS/IEC CDD identifiers
- Asset Administration Shell: submodel templates, registries, repositories, and AASX packaging
- IEC 61360 / ISO 13584 (PLIB) data element types and ISO 29002-5 identifiers
- Ontologies for manufacturing: BFO, the Industrial Ontologies Foundry (IOF), SOSA/SSN, SAREF
- SHACL shape design and SPARQL for industrial knowledge graphs
- Semantic Aspect Meta Model (SAMM / ESMF) and data-space semantics (Catena-X, Manufacturing-X, Gaia-X)
- Unified Namespace design with ISA-95 hierarchies and Sparkplug B payload governance
- Unit systems and quantity handling: UCUM, QUDT, UNECE Recommendation 20
- Ontology matching and mapping tools, including embedding-based and LLM-assisted alignment with human review
- Data contracts, schema registries, and model lifecycle management in industrial data platforms