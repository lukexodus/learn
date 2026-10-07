## Data Modeling and Semantic Interoperability


### Overview

Industrial systems exchange values constantly, but a value without context is ambiguous. A payload such as `{"t": 65.0}` leaves open what is measured, in which unit, where, with what quality, and under which definition. **Data modeling** gives data a consistent structure (types, hierarchy, relationships). **Semantic interoperability** goes further: independent systems interpret the data with the same meaning, without custom point-to-point agreements.

In IIoT and cloud messaging, protocols such as MQTT, AMQP, Kafka, and OPC UA PubSub move bytes. They are deliberately payload-agnostic. Meaning must come from a layer above the protocol, built from information models, vocabularies, and ontologies.

**Key Points**

- Transport protocols solve *how* data moves; data models and semantics solve *what the data means*.
- Interoperability has levels: technical, syntactic, structural, semantic, and organizational.
- Shared identifiers (unit codes, property definitions, type URIs) matter more than field names.
- Models need governance: versioning, validation, and ownership.

### Levels of Interoperability

| Level | Question answered | Typical mechanisms |
| --- | --- | --- |
| Technical | Can bytes be exchanged? | TCP/IP, TLS, MQTT, AMQP, HTTP |
| Syntactic | Can the message be parsed? | JSON, Protobuf, CBOR, XML, UADP |
| Structural | Is the shape of the data agreed? | JSON Schema, OPC UA types, Sparkplug templates, AAS submodels |
| Semantic | Is the meaning agreed? | Ontologies, dictionaries (ECLASS, IEC CDD, QUDT), `semanticId` |
| Organizational | Are processes and responsibilities aligned? | Governance, namespace policies, companion specifications |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" role="img" aria-labelledby="t1">
<title id="t1">Interoperability Stack (svg_diagram)</title>
<text x="360" y="26" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Interoperability Stack (svg_diagram)</text>
<rect x="60" y="45" width="600" height="70" rx="8" fill="#d6e9ff" stroke="#2b6cb0" stroke-width="2" />
<text x="360" y="72" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Semantic Layer</text>
<text x="360" y="95" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">Ontologies and dictionaries: ECLASS, IEC CDD, QUDT, SAREF, SOSA/SSN</text>
<rect x="60" y="125" width="600" height="70" rx="8" fill="#e2f5dc" stroke="#38a169" stroke-width="2" />
<text x="360" y="152" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Information Model Layer</text>
<text x="360" y="175" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">OPC UA types, AAS submodels, Sparkplug templates, WoT Thing Descriptions</text>
<rect x="60" y="205" width="600" height="70" rx="8" fill="#fff3cd" stroke="#d69e2e" stroke-width="2" />
<text x="360" y="232" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Syntax / Serialization Layer</text>
<text x="360" y="255" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">JSON, Protobuf, CBOR, XML, OPC UA UADP</text>
<rect x="60" y="285" width="600" height="70" rx="8" fill="#f8d7da" stroke="#c53030" stroke-width="2" />
<text x="360" y="312" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Transport Layer</text>
<text x="360" y="335" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#1a1a1a">MQTT, AMQP, Kafka, HTTP, OPC UA TCP</text>
</svg>

### Core Concepts

- **Data model**: a definition of data structures, types, and constraints (for example, a `Motor` has `speed: Float`, `running: Boolean`).
- **Information model**: a data model enriched with relationships, hierarchy, behavior (methods, events), and constraints, such as the OPC UA address space.
- **Semantic model / ontology**: a formal, machine-readable description of concepts and their relations, typically expressed in RDF/OWL. Identifiers are globally unique (IRIs) so that two systems referencing the same IRI mean the same thing.
- **Vocabulary / data dictionary**: a controlled list of property definitions with identifiers, such as ECLASS IRDIs or IEC 61360 (IEC CDD) entries.
- **Semantic annotation**: attaching a reference to a shared definition (a `semanticId`, a unit IRI, a type IRI) to a data element.
- **Tag-based vs. model-based data**: a flat tag such as `PLC1.DB10.TT101` carries only a name, while a modeled `Filler.Temperature` carries type, unit, range, parent, and relationships.

**Key Points**

- Names are for humans, while identifiers into shared dictionaries are for machines.
- A unit string like `"C"` is ambiguous (Celsius or Coulomb?). A UCUM code (`Cel`), a UNECE code (`CEL`), or a QUDT IRI is not.
- Always model *quality* and *timestamp* alongside the value, because stale or bad data silently corrupts analytics.

### Information Models in Major Industrial Standards

#### OPC UA Information Modeling

OPC UA (a platform-independent industrial standard for secure data exchange) models data as an **address space** of typed **nodes**. Node classes include `Object`, `Variable`, `Method`, `ObjectType`, `VariableType`, `DataType`, `ReferenceType`, and `View`. Nodes are connected by typed references (`HasComponent`, `HasTypeDefinition`, `Organizes`).

- **Type definitions** let one `MotorType` be instantiated many times, giving every instance the same structure.
- **Namespaces** (identified by URIs) prevent identifier collisions between vendors and specifications.
- **NodeSet2 XML files** export and import information models for tooling.
- **Companion specifications** (for example Machinery, Robotics, Euromap injection-molding interfaces, PackML) standardize industry-specific models.
- **Engineering units and ranges** are modeled with `AnalogItemType`, using `EURange` and `EngineeringUnits` (an `EUInformation` structure that references UNECE Recommendation 20 unit codes).
- **PubSub** (OPC UA's publish-subscribe mode, which runs over MQTT or UDP) carries data in UADP (binary) or JSON encodings, described by `DataSetMetaData`, so subscribers can interpret field types without browsing the server.

Simplified conceptual node description:

```text
Object   ns=2;s=Line1.Filler        TypeDefinition: FillerType
 └─ Variable ns=2;s=Line1.Filler.Temperature
      TypeDefinition: AnalogItemType
      DataType: Float
      EURange: [-20.0, 150.0]
      EngineeringUnits: CEL (UNECE), "degree Celsius"
```

#### Sparkplug B (MQTT Payload and Topic Model)

Sparkplug (an Eclipse specification layered on MQTT) defines a fixed topic namespace, a Protobuf payload, and a stateful birth/death lifecycle.

- **Topic namespace**: `spBv1.0/<group_id>/<message_type>/<edge_node_id>[/<device_id>]`
- **Message types**: `NBIRTH`, `NDEATH`, `DBIRTH`, `DDEATH`, `NDATA`, `DDATA`, `NCMD`, `DCMD`, `STATE`.
- **Birth certificates** announce every metric (name, alias, datatype, metadata) once, so subsequent data messages can use compact numeric aliases.
- **Templates** define reusable structures (UDT-like definitions and instances), which is how Sparkplug models compound objects such as a motor.
- **Metric properties** (such as `engUnit`, `engLow`, `engHigh`, and `Quality`) carry limited metadata.

Illustrative content of a device birth message (JSON rendering of the Protobuf payload, for readability only):

```json
{
  "topic": "spBv1.0/Dallas/DBIRTH/Edge01/Filler1",
  "payload": {
    "timestamp": 1790842500000,
    "seq": 1,
    "metrics": [
      {
        "name": "Line1/Filler/Temperature",
        "alias": 1,
        "datatype": "Float",
        "value": 65.0,
        "properties": {
          "engUnit": { "type": "String", "value": "degC" },
          "engLow":  { "type": "Float",  "value": -20.0 },
          "engHigh": { "type": "Float",  "value": 150.0 }
        }
      }
    ]
  }
}
```

**Key Points**

- Sparkplug standardizes *state management and payload structure* but offers limited built-in semantic linking. Unit strings are free text unless the deployment mandates a convention.
- Aliases reduce bandwidth but require subscribers to hold the birth context. Late joiners depend on rebirth requests.

#### Asset Administration Shell (AAS)

The AAS (the Industry 4.0 digital-twin standard, specified in IEC 63278) organizes asset information into **submodels** composed of **submodel elements** (properties, collections, files, operations, references).

- Every element can carry a **`semanticId`**, a reference to an external definition such as an ECLASS or IEC CDD entry.
- **Concept descriptions** can embed definitions, including unit and data type.
- **IDTA submodel templates** (for example Digital Nameplate, Technical Data) standardize common submodels across vendors.
- Serialization formats include JSON, XML, and the packaged `.aasx` format. A standardized API enables registry and repository access.

```json
{
  "idShort": "MaxTemperature",
  "modelType": "Property",
  "valueType": "xs:double",
  "value": "150.0",
  "semanticId": {
    "type": "ExternalReference",
    "keys": [{ "type": "GlobalReference", "value": "0112/2///61987#ABA123#001" }]
  }
}
```

The `semanticId` value above is a placeholder showing the IRDI structure, not a real dictionary entry. [Unverified]

#### W3C Web of Things (WoT) Thing Description

A **Thing Description (TD)** is a JSON-LD document describing a device's **properties**, **actions**, and **events**, together with **forms** that bind each interaction to a concrete protocol endpoint. It separates the abstract capability model from protocol details, so one description can cover HTTP, MQTT, or CoAP bindings.

```json
{
  "@context": [
    "https://www.w3.org/2022/wot/td/v1.1",
    { "unit": "http://qudt.org/vocab/unit/" }
  ],
  "id": "urn:dev:acme:filler-1",
  "title": "Filler",
  "securityDefinitions": { "nosec_sc": { "scheme": "nosec" } },
  "security": "nosec_sc",
  "properties": {
    "temperature": {
      "type": "number",
      "unit": "unit:DEG_C",
      "readOnly": true,
      "forms": [{
        "href": "mqtt://broker.example.com:1883/acme/dallas/packaging/line1/filler/temperature",
        "op": "observeproperty",
        "contentType": "application/json"
      }]
    }
  }
}
```

The `nosec` scheme is for illustration only. Production deployments should use an authenticated and encrypted security scheme.

#### SenML, JSON-LD, and the Semantic Web Stack

- **SenML (RFC 8428)** is a compact JSON/CBOR format for sensor measurements with base names, units, and base times. Its unit identifiers come from an IANA registry.
- **JSON-LD** adds a `@context` to ordinary JSON that maps field names to IRIs, giving existing JSON payloads semantic meaning without restructuring them.
- **RDF / OWL** represent knowledge as subject–predicate–object triples with formal class and property definitions.
- **SHACL** validates RDF graphs against shape constraints. **SPARQL** queries them.
- **Ontologies in common use**: SOSA/SSN (sensors and observations), QUDT (quantities and units), SAREF (smart appliances and IoT), Brick Schema (buildings), OWL-Time (time).

#### Domain-Specific Models

| Model | Domain | Notes |
| --- | --- | --- |
| ISA-95 / IEC 62264 | Enterprise–control integration | Hierarchy model (enterprise, site, area, line, cell), commonly used to structure namespaces |
| ISA-88 | Batch control | Equipment and procedural models |
| MTConnect | CNC / machine tools | Standard vocabulary and semantic model for machine data |
| PackML | Packaging machines | State model and tag structure |
| Project Haystack / Brick | Buildings | Tag-based and ontology-based approaches |
| DTDL | Digital twins (Azure) | JSON-LD-based interface description language |
| NGSI-LD | Context information (smart cities, IoT) | Property graph model with JSON-LD |

### Unified Namespace Pattern

A **Unified Namespace (UNS)** is an architectural pattern in which one broker (typically MQTT) holds the current state of the whole enterprise under a consistent, hierarchical topic structure, commonly derived from ISA-95:

```text
<enterprise>/<site>/<area>/<line>/<cell>/<asset>/<datapoint>
acme/dallas/packaging/line1/filler/temperature
```

**Key Points**

- The topic hierarchy encodes *context* (where), and the payload schema encodes *content* (what).
- Topic naming conventions are the first and most visible semantic agreement. Document them and enforce them.
- A UNS does not remove the need for payload standards. Without agreed payload schemas and units, a UNS becomes a well-organized pile of ambiguous values. [Inference]

### Designing a Data Model

1. **Identify entities**: assets, processes, products, events, and their hierarchy.
2. **Define types**: build reusable types (`MotorType`, `PumpType`) rather than one-off tag lists.
3. **Specify attributes** for each variable: datatype, engineering unit, range, access level, sampling or update semantics.
4. **Attach semantic references**: dictionary IDs, unit IRIs, and ontology classes.
5. **Include metadata for trust**: timestamp (source vs. gateway time), quality/status, and provenance.
6. **Model relationships**: containment, flow, dependency, and "is a" relations explicitly.
7. **Choose serialization** to match constraints: Protobuf or CBOR for bandwidth-constrained links, JSON for readability and cloud tooling.
8. **Version the model** and define compatibility rules.
9. **Validate** payloads automatically at the edge and at ingestion.

**Naming and typing guidance**

- Use stable identifiers that do not encode location or vendor and are not reused after retirement.
- Prefer ISO 8601 / RFC 3339 UTC timestamps, or epoch milliseconds with a documented epoch and unit.
- Distinguish `null` (unknown) from `0` (measured zero) and from a bad-quality reading.
- Represent enumerations as numeric codes *plus* a documented mapping, or as IRIs.

### Raw-to-Engineering Value Mapping

Many PLC analog inputs deliver raw counts that must be scaled to engineering units before they become meaningful. For a linear transmitter:

$$EU = EU_{min} + \frac{raw - raw_{min}}{raw_{max} - raw_{min}} \cdot (EU_{max} - EU_{min})$$

Unit conversion is also linear. For example, $T_K = T_C + 273.15$. Conversion factors and offsets should come from a unit ontology rather than hard-coded constants scattered across applications.

A measure of how much of a deployment is semantically described is the annotation coverage:

$$C_s = \frac{N_{annotated}}{N_{total}}$$

where $N_{annotated}$ is the number of data points carrying a unit, type, and dictionary reference, and $N_{total}$ is the number of published data points. Tracking $C_s$ over time is a practical governance metric. [Inference]

### Mapping and Transformation Pipeline

Data typically passes through several models between the shop floor and the cloud. Each hop is a mapping that must preserve meaning.

```mermaid
flowchart LR
    A[PLC raw tags] --> B[Edge gateway: scaling and typing]
    B --> C[OPC UA information model]
    C --> D[Semantic enrichment: units and dictionary IDs]
    D --> E[MQTT broker: UNS topics]
    E --> F[Cloud ingestion: schema validation]
    F --> G[Time-series store and knowledge graph]
    G --> H[Analytics and applications]
```

**Example**

A gateway function that scales a raw value, attaches semantic metadata, and builds a UNS message:

```python
import json
import time

SEMANTIC_MAP = {
    "PLC1.DB10.TT101_RAW": {
        "topic": "acme/dallas/packaging/line1/filler/temperature",
        "unit_ucum": "Cel",
        "unit_iri": "http://qudt.org/vocab/unit/DEG_C",
        "quantity_kind": "http://qudt.org/vocab/quantitykind/Temperature",
        "raw_range": (0, 27648),
        "eu_range": (-20.0, 150.0),
    }
}

def to_engineering_units(raw, raw_range, eu_range):
    r0, r1 = raw_range
    e0, e1 = eu_range
    return e0 + (raw - r0) / (r1 - r0) * (e1 - e0)

def build_message(tag, raw, quality="good"):
    m = SEMANTIC_MAP[tag]
    value = to_engineering_units(raw, m["raw_range"], m["eu_range"])
    payload = {
        "value": round(value, 3),
        "unit": m["unit_ucum"],
        "unitIri": m["unit_iri"],
        "quantityKind": m["quantity_kind"],
        "quality": quality,
        "timestamp": int(time.time() * 1000),
        "modelVersion": "1.2.0",
    }
    return m["topic"], json.dumps(payload)

topic, body = build_message("PLC1.DB10.TT101_RAW", 13824)
print(topic)
print(body)
```

**Output**

```text
acme/dallas/packaging/line1/filler/temperature
{"value": 65.0, "unit": "Cel", "unitIri": "http://qudt.org/vocab/unit/DEG_C", "quantityKind": "http://qudt.org/vocab/quantitykind/Temperature", "quality": "good", "timestamp": 1790842500000, "modelVersion": "1.2.0"}
```

The timestamp varies per run. The value follows from $-20 + 0.5 \cdot 170 = 65.0$.

### Semantic Annotation with JSON-LD

The same observation expressed with SOSA and QUDT terms makes it directly loadable into a knowledge graph:

```json
{
  "@context": {
    "sosa": "http://www.w3.org/ns/sosa/",
    "qudt": "http://qudt.org/schema/qudt/",
    "xsd": "http://www.w3.org/2001/XMLSchema#"
  },
  "@id": "urn:acme:dallas:line1:filler:tt101:obs:1790842500000",
  "@type": "sosa:Observation",
  "sosa:observedProperty": { "@id": "http://qudt.org/vocab/quantitykind/Temperature" },
  "sosa:hasSimpleResult": 65.0,
  "qudt:hasUnit": { "@id": "http://qudt.org/vocab/unit/DEG_C" },
  "sosa:resultTime": { "@value": "2026-10-01T08:15:00Z", "@type": "xsd:dateTime" }
}
```

### Validation with SHACL

Shapes turn the data contract into an executable check:

```turtle
@prefix sh:   <http://www.w3.org/ns/shacl#> .
@prefix sosa: <http://www.w3.org/ns/sosa/> .
@prefix qudt: <http://qudt.org/schema/qudt/> .
@prefix xsd:  <http://www.w3.org/2001/XMLSchema#> .
@prefix ex:   <http://example.com/shapes#> .

ex:ObservationShape a sh:NodeShape ;
  sh:targetClass sosa:Observation ;
  sh:property [ sh:path sosa:observedProperty ; sh:minCount 1 ; sh:maxCount 1 ; sh:nodeKind sh:IRI ] ;
  sh:property [ sh:path sosa:hasSimpleResult  ; sh:minCount 1 ; sh:datatype xsd:double ] ;
  sh:property [ sh:path qudt:hasUnit          ; sh:minCount 1 ; sh:nodeKind sh:IRI ] ;
  sh:property [ sh:path sosa:resultTime       ; sh:minCount 1 ; sh:datatype xsd:dateTime ] .
```

For constrained pipelines that do not use RDF tooling, JSON Schema provides a lighter structural check:

```json
{
  "type": "object",
  "required": ["value", "unit", "quality", "timestamp", "modelVersion"],
  "properties": {
    "value": { "type": "number" },
    "unit": { "type": "string", "enum": ["Cel", "bar", "m3/h", "rpm"] },
    "quality": { "type": "string", "enum": ["good", "uncertain", "bad"] },
    "timestamp": { "type": "integer", "minimum": 0 },
    "modelVersion": { "type": "string", "pattern": "^[0-9]+\\.[0-9]+\\.[0-9]+$" }
  },
  "additionalProperties": true
}
```

### Comparison of Approaches

| Approach | Strength | Limitation |
| --- | --- | --- |
| OPC UA information models | Rich typing, methods, companion specs, discovery | Heavier stack, requires model-aware clients |
| Sparkplug B | Standard MQTT topics, state awareness, compact payloads | Limited built-in semantics, MQTT-centric |
| AAS | Vendor-neutral asset descriptions, dictionary-linked `semanticId` | Modeling effort, ecosystem still maturing [Inference] |
| WoT TD | Protocol-agnostic capability description, JSON-LD native | Describes interfaces, not a domain vocabulary |
| SenML / plain JSON + schema | Simple, lightweight | Semantics must be added by convention |
| Ontologies (OWL/SHACL) | Formal reasoning, cross-domain integration | Skills, tooling, and performance overhead at scale |

### Governance and Lifecycle

- **Ownership**: assign a data steward per model and per namespace.
- **Versioning**: use semantic versioning. Adding optional fields is backward compatible, while renaming a field or changing a unit is breaking.
- **Registry**: publish schemas, NodeSets, and shapes in a registry that edge and cloud components can fetch.
- **Change control**: review changes through the same process as software (pull requests, automated validation in CI).
- **Monitoring**: track schema-violation rates, annotation coverage, and unknown identifiers at the ingestion layer.
- **Security and trust**: semantic metadata should be integrity-protected, because a tampered unit or type reference can mislead consumers as effectively as a tampered value.

### Common Pitfalls

- Encoding semantics in topic names or tag names only, with no machine-readable definition.
- Free-text units (`"deg"`, `"C"`, `"°C"`, `"celsius"`) across systems.
- Mixing local and UTC time, or gateway and source timestamps, without marking which is which.
- Dropping quality information during protocol translation, so bad values look good downstream.
- Over-modeling: building a deep ontology before any consumer needs it. Start with the questions that analytics and operations must answer.
- Under-modeling: relying on flat tags that force every consumer to reverse-engineer context.
- Unversioned breaking changes (for example silently changing a scaling factor).
- Assuming a retained or birth message always reaches late subscribers. Behavior depends on broker configuration and protocol state handling and may vary.

### Best Practices Summary

1. Model once, at the closest practical point to the source, and reuse the model downstream.
2. Reference public dictionaries and ontologies instead of inventing proprietary terms where an equivalent exists.
3. Keep payloads self-describing enough for independent consumers: value, unit, quality, timestamp, version.
4. Separate structure (schemas), semantics (ontologies and dictionaries), and transport (broker, topics).
5. Automate validation and publish the contracts.
6. Plan for mapping between models, because heterogeneous standards will coexist in most plants.

**Conclusion**

Protocols make devices connectable, but only shared data models and semantics make their data *understandable*. A robust IIoT architecture combines a transport layer (such as MQTT), a structural model (OPC UA types, Sparkplug templates, AAS submodels), and a semantic layer (dictionary identifiers, unit IRIs, ontologies), all kept under validation and governance. The investment pays off when data can be reused across plants, vendors, and analytics platforms without bespoke translation for each pair of systems.

**Related Topics**

- OPC UA companion specifications and NodeSet authoring
- Sparkplug B state management and Protobuf payload design
- Asset Administration Shell submodel templates and registries
- Unified Namespace architecture patterns
- Knowledge graphs and SPARQL for industrial data
- Schema registries and schema evolution in streaming pipelines (Kafka)
- Time-series data modeling and data quality codes
- Engineering unit ontologies (UCUM, UNECE Recommendation 20, QUDT)
- Digital twin modeling (DTDL, NGSI-LD)