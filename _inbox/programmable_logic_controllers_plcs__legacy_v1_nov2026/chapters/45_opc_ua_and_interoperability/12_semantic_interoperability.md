## Semantic Interoperability

<syllabot_broad_topic/>

### Overview

**Semantic interoperability** is the ability of two or more systems to exchange data and interpret it with the same, unambiguous meaning, without custom, human-negotiated mapping for every pair of systems. Connectivity alone (a working TCP connection, a successfully decoded register) does not provide it. A value of `72.4` read from a PLC is only useful when the receiver also knows *what* it measures (tank level, not temperature), *in which unit* (percent, not millimetres), *about which asset*, *with what quality*, and *under which conditions*.

Interoperability is commonly described in layers:

| Layer | Question answered | Industrial example |
| --- | --- | --- |
| **Technical** | Can bytes get from A to B? | Ethernet, TCP/IP, TLS |
| **Syntactic** | Can the receiver parse the structure? | OPC UA binary encoding, JSON, XML, Protobuf |
| **Semantic** | Does the receiver understand the meaning? | Shared definitions of "Pressure", "SerialNumber", "MachineState" |
| **Pragmatic / organizational** | Can the receiver act correctly on it, and do processes agree? | Alarm handling rules, recipe handover procedures, responsibilities |

This distinction follows the layered interoperability view used in frameworks such as the European Interoperability Framework and the Reference Architecture Model Industry 4.0 (RAMI 4.0). The exact number and naming of layers varies by source.

For PLC engineers, semantic interoperability is the difference between a controller exposing hundreds of vendor-specific tags that each integration project must re-map by hand, and a controller exposing standardized, self-describing information that generic clients, MES systems, and analytics tools can consume with little or no custom work.

**Refresher: OPC UA.** OPC UA (IEC 62541) is a platform-independent communication standard in which a server exposes a typed *address space* of nodes (Objects, Variables, Methods, Events, Types) to clients over secure sessions, with optional publish/subscribe transport. Its information modeling capability is the main OPC UA mechanism for carrying semantics.

**Key Points**

- Semantic interoperability depends on *shared, referenceable definitions*, not on naming conventions alone.
- Syntax solves "how is it encoded", semantics solves "what does it mean".
- OPC UA provides the information modeling framework, while Companion Specifications, semantic dictionaries (ECLASS, IEC CDD), and the Asset Administration Shell provide the shared vocabulary.
- Semantic interoperability reduces engineering effort, but it does not remove the need for validation, since conformance to a model is not proof of correct data.

### The Problem: Syntactic Success, Semantic Failure

Consider three PLCs from different vendors, each reporting a motor temperature:

| Vendor | Tag name | Type | Unit | Meaning of value |
| --- | --- | --- | --- | --- |
| A | `Mot1_Temp` | `INT` | 0.1 °C | Winding temperature, scaled ×10 |
| B | `MotorTemperature` | `REAL` | °C | Housing temperature |
| C | `T_M01` | `WORD` | raw ADC counts | Unscaled sensor reading |

All three are readable over a standard protocol, yet a generic client cannot compare them without human knowledge of naming, scaling, unit, and measurement point. Typical failure modes include:

- **Homonyms**: the same name with different meanings (`Status`, `Mode`, `State`).
- **Synonyms**: different names with the same meaning (`Speed`, `Velocity`, `RPM`).
- **Unit mismatch**: Celsius versus Fahrenheit versus Kelvin, bar versus kPa versus psi.
- **Scaling mismatch**: engineering value versus raw counts or fixed-point integers.
- **Granularity mismatch**: one structured object versus many flat tags.
- **Context loss**: the value is detached from its asset, measurement point, and time.
- **Enumeration mismatch**: `State = 3` means *Running* in one system and *Fault* in another.

### Building Blocks of Semantic Interoperability

```mermaid
flowchart TD
    A["Shared Vocabulary (dictionaries, ontologies)"] --> B["Information Model (types, structure, relationships)"]
    B --> C["Standardized Profiles (Companion Specs, submodel templates)"]
    C --> D["Runtime Representation (OPC UA address space, AAS, JSON payloads)"]
    D --> E["Conformance and Validation (profiles, test tools, schemas)"]
    E --> F["Consumers (MES, SCADA, analytics, other PLCs)"]
```

| Building block | Role | Examples |
| --- | --- | --- |
| **Controlled vocabulary / dictionary** | Defines concepts and properties with unique identifiers, names, units, and data types | ECLASS, IEC CDD (IEC 61360), ISO 13584, QUDT, UCUM |
| **Information model** | Defines types, structure, and relationships | OPC UA information models, AAS metamodel |
| **Profile / template** | Constrains and standardizes a model for a domain | OPC UA Companion Specifications, IDTA submodel templates |
| **Identification scheme** | Gives concepts globally unique identifiers | IRDI (ISO 29002-5), URI/IRI, OPC UA `NamespaceUri` |
| **Units and quantities** | Makes numeric values comparable | OPC UA `EUInformation`, UN/CEFACT unit codes, UCUM, SI |
| **Conformance mechanism** | Verifies that an implementation follows the model | OPC UA Compliance Test Tool (CTT), schema validation |

### Semantics in OPC UA

#### The OPC UA Information Model Concepts

| OPC UA element | Semantic role |
| --- | --- |
| **NodeClass** (Object, Variable, Method, ObjectType, VariableType, DataType, ReferenceType, View) | Distinguishes the *kind* of thing a node is |
| **TypeDefinition** | Links an instance to a type that defines its expected structure and meaning |
| **BrowseName** | Qualified name (namespace index plus name) that identifies a concept within a model |
| **DisplayName / Description** | Human-readable, localizable text (not for machine matching) |
| **References** | Typed relationships (`HasComponent`, `HasProperty`, `Organizes`, `HasSubtype`, `GeneratesEvent`) |
| **DataType** | Structure and encoding of values, including enumerations and structures |
| **Properties** (for example `EngineeringUnits`, `EURange`, `InstrumentRange`) | Metadata attached to a variable |
| **Namespace and NamespaceUri** | Globally unique scope for a model's identifiers |
| **Subtyping** | Specialization hierarchy that lets generic clients treat derived types as their base type |

**Key semantic mechanism:** a client that knows an `ObjectType` such as `DeviceType` can recognize any instance that has that type definition (or a subtype), regardless of its vendor, instance name, or position in the address space.

#### NodeId Versus Semantics

A `NodeId` (for example `ns=2;s=PLC.CpuTemp`) is an *address*, not a *meaning*. NodeIds can differ between servers and across restarts for the same concept, so semantic clients should locate nodes by **type definition and BrowseName** (using browse paths and `TranslateBrowsePathsToNodeIds`), not by hard-coded NodeIds.

Namespace indices (`ns=2`) are server-local. The portable identifier is the `NamespaceUri`, which the client resolves through the server's `NamespaceArray` at runtime.

#### Engineering Units and Ranges

OPC UA carries units through the `EUInformation` structure of an `EngineeringUnits` property.

| Field | Meaning |
| --- | --- |
| `NamespaceUri` | Scheme that defines the unit identifier (for example the UN/CEFACT Common Codes URI) |
| `UnitId` | Numeric identifier in that scheme |
| `DisplayName` | Localized unit symbol |
| `Description` | Localized unit description |

`EURange` carries the engineering low and high limits. Clients should read `EngineeringUnits` and `EURange` rather than assuming them, and should treat a missing unit as "unknown" rather than defaulting to a guess.

#### Enumerations and Status

- Use **OPC UA enumeration DataTypes** (with `EnumStrings` or `EnumValues`) instead of bare integers so the meaning of each value is machine-readable.
- Use **StatusCode** to convey data quality (Good, Uncertain, Bad, with sub-codes) separately from the value.
- Use **TwoStateDiscreteType** or **MultiStateDiscreteType** variable types where discrete states have labels.

### OPC UA Companion Specifications

A **Companion Specification** is a standardized OPC UA information model for a particular device class or industry domain, typically created jointly by the OPC Foundation and an industry organization. It fixes names, types, structure, mandatory/optional elements, and behavior so that all conforming servers present the same semantics.

| Specification | Scope (summary) |
| --- | --- |
| **OPC UA for Devices (DI), OPC 10000-100** | Base model for device identification, topology, firmware update, and device health. Many other companion specifications build on it |
| **OPC UA for Machinery, OPC 40001-1** | Common machine identification, machine building blocks, and machinery-wide concepts |
| **OPC UA for PLCopen, OPC 10000-... / OPC 40...** | Mapping of IEC 61131-3 program organization units and variables to OPC UA |
| **OPC UA for IEC 61131-3 (PLCopen)** | Exposes the PLC programming model (POUs, variables) in a standardized way |
| **OPC UA for Machine Vision, Robotics, Euromap (injection moulding), PackML, Weihenstephan, Umati (machine tools), AutoID, IO-Link, CNC, Pumps, Industrial Automation (IA)** | Domain-specific models |
| **OPC UA for AAS, OPC 30270** | Representation of the Asset Administration Shell as an OPC UA information model |
| **OPC UA for Commercial Kitchen, Glass, Plastics and Rubber, and others** | Additional sector models |

Exact document numbers, names, and release states differ between specifications and change over time. [Unverified] for any particular number or version, so confirm it in the OPC Foundation's current specification catalog.

#### Layered Model Reuse

```mermaid
flowchart BT
    BASE["OPC UA Base Information Model (OPC 10000-5)"]
    DI["Devices (DI)"]
    MACH["Machinery"]
    DOMAIN["Domain Companion Spec (for example Packaging, Robotics, Machine Tools)"]
    VENDOR["Vendor Extension Model"]
    BASE --> DI
    BASE --> MACH
    DI --> DOMAIN
    MACH --> DOMAIN
    DOMAIN --> VENDOR
```

A vendor extension *subtypes* the domain types and adds proprietary elements, so generic clients that only understand the domain or base types still interpret the shared part correctly. This is a key design principle: **extend by subtyping, do not fork**.

#### Example: Identification via DI Properties

A conforming server exposes standardized identification properties on a device object.

| Property (DI) | Meaning |
| --- | --- |
| `Manufacturer` | Name of the manufacturer (localized text) |
| `ManufacturerUri` | Globally unique URI of the manufacturer |
| `Model` | Product model name |
| `ProductCode` | Order number |
| `HardwareRevision` | Hardware version |
| `SoftwareRevision` | Software or firmware version |
| `SerialNumber` | Unique unit identification |
| `DeviceClass` | Classification of the device |

Because every DI-conforming device uses the same BrowseNames in the DI namespace, a single client implementation can read identification from devices of any vendor.

### Semantic Dictionaries and Identification

OPC UA types carry *structural* semantics. Dictionaries add *globally agreed concept definitions* that live outside any single protocol.

| Dictionary / scheme | Description | Typical use |
| --- | --- | --- |
| **ECLASS** | Standardized classification and property dictionary for products and services, with unique IRDIs | Product data, AAS semantic IDs, procurement |
| **IEC CDD (IEC 61360, ISO 13584-42)** | International common data dictionary and data-element-type model | Electrotechnical product properties |
| **IRDI (ISO 29002-5)** | Identifier format for concepts, for example `0173-1#02-AAO677#002` | Globally unique concept references |
| **QUDT, UCUM, UN/CEFACT Rec. 20/21** | Quantity, unit, and unit code vocabularies | Unit interoperability |
| **Schema.org-style or domain ontologies (OWL, RDF)** | Formal ontologies with relationships and reasoning | Knowledge graphs, data lakes |
| **W3C Web of Things Thing Description** | JSON-LD description of device interaction affordances with semantic context | Protocol-agnostic device descriptions |

**Semantic ID principle:** instead of agreeing on a *name*, two parties agree that a property refers to the *same dictionary entry* (for example, an ECLASS IRDI or an IDTA template IRI). Names, languages, and local identifiers may then differ without breaking understanding.

### OPC UA Semantic References: Mapping to Dictionary Concepts

OPC UA allows models to link their elements to external definitions. Mechanisms include:

- **Dictionary references**: a Variable can reference an external dictionary entry using the `DictionaryEntryType` and `HasDictionaryEntry` mechanism from the OPC UA base specification (the dictionary model concepts are described in the "Dictionary References" part of the Address Space model). [Unverified] for how widely servers implement this.
- **Semantic properties**: a model may define a property that holds an IRDI or URI for the concept.
- **Companion Specification publishing**: official NodeSet2 XML files and their namespace URIs act as the shared, versioned definition for the types.

### Asset Administration Shell and Submodel Semantics

**Refresher: Asset Administration Shell (AAS).** The AAS is the standardized digital representation of an industrial asset (IEC 63278-1). It is composed of *submodels*, each containing typed *submodel elements* (Property, Operation, File, and others), and each element can carry a `semanticId` that references an external definition.

In the AAS, semantic interoperability is realized through three tools:

1. **`semanticId`** on every element, pointing to an ECLASS IRDI, an IEC CDD entry, or an IDTA template IRI.
2. **Standardized submodel templates** (Digital Nameplate, Technical Data, Handover Documentation, Time Series Data, Asset Interfaces Description) that fix the structure and meaning.
3. **Concept Descriptions** (typically following IEC 61360) that embed or reference the definition: preferred name, definition, unit, data type, and value format.

| Concern | OPC UA mechanism | AAS mechanism |
| --- | --- | --- |
| Structure | ObjectTypes, VariableTypes, subtyping | Submodel templates, SubmodelElementCollection |
| Concept identity | BrowseName in a namespace, dictionary references | `semanticId` (IRDI or IRI) |
| Units | `EngineeringUnits` / `EUInformation` | Concept Description with unit, `valueType` |
| Enumerations | Enumeration DataTypes | `valueList` data specification, qualifiers |
| Versioning | Namespace publication date and version | `administration.version` and `revision`, template versions |

### Mapping Between OPC UA and AAS Semantics

A gateway that maps OPC UA nodes to AAS submodel elements should preserve meaning, not only values.

| OPC UA | AAS | Semantic caution |
| --- | --- | --- |
| `Variable` with `EngineeringUnits` | `Property` with `semanticId` whose Concept Description carries the unit | Convert or declare units. Do not silently drop them |
| `DataType` enumeration | `Property` with `valueList` or a documented code table | Preserve label-to-value mapping |
| `ObjectType` instance | `SubmodelElementCollection` or `Submodel` | Record the source type as an `Extension` or `supplementalSemanticId` if no standard concept exists |
| `StatusCode` | Quality qualifier or companion property | Do not discard data quality |
| `Method` | `Operation` | Map argument names, types, and units |
| `DeviceType` identification properties | Digital Nameplate elements | Use the template's `semanticId`s, not new names |

### Worked Example: From Raw Tags to Semantic Data

#### Step 1: Raw, Non-Semantic Payload

```json
{
  "Mot1_Temp": 853,
  "Mot1_St": 2
}
```

A consumer cannot know that `853` means 85.3 °C, that `2` means "Running", or which measurement point is meant.

#### Step 2: Semantically Described Payload

**Example**

```json
{
  "asset": "https://example.com/assets/conveyor-12/motor-1",
  "assetType": "https://example.com/types/ElectricMotor",
  "measurements": [
    {
      "concept": "https://example.com/concepts/WindingTemperature",
      "dictionaryRef": "0173-1#02-EXAMPLE#001",
      "value": 85.3,
      "unit": "CEL",
      "unitScheme": "UN/CEFACT-Rec20",
      "quality": "Good",
      "timestamp": "2026-11-15T10:21:07.412Z"
    }
  ],
  "state": {
    "concept": "https://example.com/concepts/OperatingState",
    "value": "Running",
    "code": 2,
    "codeList": "https://example.com/codelists/MotorState/v1"
  }
}
```

The dictionary reference shown is a placeholder IRDI and is illustrative only. [Unverified] for any real ECLASS entry, so always copy identifiers from the official dictionary.

Improvements over Step 1:

- The **asset** and **measurement concept** are globally identified.
- The **value is scaled**, and the **unit** is stated with a named code scheme (`CEL` is the UN/CEFACT Recommendation 20 code for degree Celsius).
- The **enumeration** carries both label and code, with a versioned code list.
- **Quality** and **timestamp** accompany the value.

#### Step 3: Semantic Mapping Configuration

A gateway mapping table can capture the translation rules once, then apply them to every device.

**Example**

```yaml
mappings:
  - source:
      protocol: opcua
      node: "ns=2;s=Mot1_Temp"
      dataType: Int16
    target:
      concept: "https://example.com/concepts/WindingTemperature"
      dictionaryRef: "0173-1#02-EXAMPLE#001"
      unit: "CEL"
      transform:
        type: linear
        scale: 0.1
        offset: 0.0
    quality:
      from: StatusCode
  - source:
      protocol: opcua
      node: "ns=2;s=Mot1_St"
      dataType: Int16
    target:
      concept: "https://example.com/concepts/OperatingState"
      enumeration:
        codeList: "https://example.com/codelists/MotorState/v1"
        values:
          0: Stopped
          1: Starting
          2: Running
          3: Fault
```

The linear transform is expressed as:

$$y = a \cdot x + b$$

where $x$ is the raw value, $a$ is the scale factor, and $b$ is the offset. In the example, $a = 0.1$ and $b = 0$, so $x = 853$ yields $y = 85.3$.

### Python Example: Reading Semantics from an OPC UA Server

The following sketch locates variables by type and browse name, then reads units dynamically, instead of relying on hard-coded NodeIds. API details vary between `asyncua` versions, so confirm names against the installed release.

**Example**

```python
import asyncio
from asyncua import Client, ua

URL = "opc.tcp://plc.example.com:4840"


async def read_with_semantics(var_node):
    """Return value plus engineering unit and range if the server provides them."""
    value = await var_node.read_value()
    result = {"value": value}

    for prop_name in ("EngineeringUnits", "EURange"):
        try:
            prop = await var_node.get_child(f"0:{prop_name}")
            result[prop_name] = await prop.read_value()
        except ua.UaError:
            result[prop_name] = None  # unknown, do not guess
    return result


async def main():
    async with Client(url=URL) as client:
        # Resolve namespace by URI, not by a hard-coded index
        idx = await client.get_namespace_index("http://example.com/UA/Machine/")

        machine = await client.nodes.objects.get_child([f"{idx}:Conveyor12"])
        motor = await machine.get_child([f"{idx}:Motor1"])
        temp = await motor.get_child([f"{idx}:WindingTemperature"])

        info = await read_with_semantics(temp)
        print(info)


asyncio.run(main())
```

Notes:

- Namespace indices are resolved from the **NamespaceUri**, because the index can differ between servers and restarts.
- A missing unit is reported as unknown (`None`) instead of defaulting silently.
- Production clients also check the `StatusCode` of each read and the type definition of the parent object.

### Design Guidelines for Semantic Models

| Guideline | Rationale |
| --- | --- |
| **Reuse an existing standard model before creating a new one** | Avoids fragmentation and keeps generic clients working |
| **Subtype and extend, do not copy and modify** | Preserves base-type recognition |
| **Give each concept one stable, globally unique identifier** | Allows unambiguous reference and versioning |
| **Always declare units, ranges, and data types explicitly** | Prevents silent misinterpretation |
| **Model enumerations as named types with a published code list** | Makes states machine-readable |
| **Carry quality and timestamp with values** | Allows consumers to judge trustworthiness |
| **Separate identity, configuration, and live data** | Eases security, caching, and versioning |
| **Version models and keep backward compatibility within a major version** | Lets consumers evolve independently |
| **Use a namespace URI you control and keep it stable** | Prevents identifier collisions |
| **Document semantics in machine-readable form, not only in PDFs** | Enables automation and tooling |

### Naming and Identification Conventions

- Use **PascalCase** or the target standard's convention for BrowseNames, and keep them stable. Do not encode units, array indices, or vendor codes in names.
- Use **URIs or IRDIs** for concept identity and **names** only for readability.
- Keep **localized display text** separate from machine identifiers.
- Avoid **abbreviations** whose meaning depends on context (`St`, `Md`, `Cnt`).
- Prefer **SI units** and an internationally recognized unit scheme.

### Semantic Interoperability Maturity Levels

[Inference] The following levels are a practical progression often seen in industrial projects, not a normative standard.

| Level | Description | Typical artifact |
| --- | --- | --- |
| 0 | Raw tags, meaning known only to the author | PLC symbol table |
| 1 | Documented tags with units and descriptions | Spreadsheet or PDF interface description |
| 2 | Structured, typed objects with metadata | Vendor-specific OPC UA model |
| 3 | Standardized domain model (Companion Specification) | OPC UA Companion Specification implementation |
| 4 | Globally identified concepts linked to dictionaries | AAS with `semanticId`, ECLASS or IEC CDD references |
| 5 | Machine-reasonable knowledge with formal relationships | Ontology or knowledge graph integrated with engineering data |

### Engineering Workflow

```mermaid
flowchart TD
    S1["1. Define use case and consumers"] --> S2["2. Inventory required data and context"]
    S2 --> S3["3. Search existing standards (Companion Specs, IDTA templates, dictionaries)"]
    S3 --> S4{"Suitable standard found?"}
    S4 -->|"Yes"| S5["4a. Adopt and configure the standard model"]
    S4 -->|"Partly"| S6["4b. Subtype or extend, document deviations"]
    S4 -->|"No"| S7["4c. Define a new model with stable IDs and publish it"]
    S5 --> S8["5. Map PLC variables to model elements (units, scaling, enums)"]
    S6 --> S8
    S7 --> S8
    S8 --> S9["6. Implement in OPC UA server and/or AAS"]
    S9 --> S10["7. Validate (schema, conformance tools, client tests)"]
    S10 --> S11["8. Publish, version, and maintain"]
```

1. **Define consumers and use cases**, because the required level of semantics depends on what the data is used for (monitoring, OEE, predictive maintenance, plug-and-produce).
2. **Inventory the data**, including the asset hierarchy, measurement points, and states.
3. **Search for existing standards** before inventing anything.
4. **Adopt, extend, or define** the model.
5. **Map PLC variables**, including unit conversion, scaling, bit-field decoding, and enumeration mapping.
6. **Implement** the model in the controller's OPC UA server where supported, or in an edge gateway or AAS server.
7. **Validate** with schema validation, OPC UA compliance tools, and a generic client such as an OPC UA browser.
8. **Publish and govern** the model with version control and change management.

### PLC-Level Practices (IEC 61131-3)

Semantic quality begins in the PLC project, because OPC UA servers on controllers often derive nodes directly from the program.

**Example**

```iecst
TYPE E_MotorState :
(
    Stopped  := 0,
    Starting := 1,
    Running  := 2,
    Fault    := 3
) INT;
END_TYPE

TYPE ST_MotorStatus :
STRUCT
    State           : E_MotorState;      // named enumeration, not a bare INT
    WindingTemp_C   : REAL;              // engineering unit in degrees Celsius
    SpeedActual_rpm : REAL;              // revolutions per minute
    CurrentRms_A    : REAL;              // amperes
    FaultCode       : UINT;              // 0 = no fault
END_STRUCT
END_TYPE

VAR_GLOBAL
    Motor1 : ST_MotorStatus;
END_VAR
```

Practices:

- Use **structures** (`STRUCT`) and **enumerations** (`ENUM`) instead of flat, loosely named tags, since many controllers map them to structured OPC UA types and enumeration DataTypes. Whether and how this mapping occurs is vendor- and version-dependent.
- Hold values in **engineering units** inside the exposed interface (floating point in °C, not integer tenths of a degree), and leave raw scaling in the I/O layer.
- Document the **unit in the name or comment** only as a fallback, and declare it formally in the OPC UA `EngineeringUnits` property where the server supports it.
- Use **consistent type libraries** across projects so the same structure produces the same information model each time.
- Prefer **PLCopen- and vendor-library-standard** function blocks and data types where they exist, since several map to standardized OPC UA models.
- Avoid exposing **internal working variables** and temporary flags. Expose only the intended interface.

### Pub/Sub, MQTT, and Payload Semantics

Semantics also matter in publish/subscribe transport, where a payload may arrive without the interactive browse capability of a client/server session.

| Mechanism | How semantics are carried |
| --- | --- |
| **OPC UA PubSub** | `DataSetMetaData` describes fields, types, and units. Writer and reader share the metadata, and a `ConfigurationVersion` signals changes |
| **MQTT with Sparkplug B** | Birth certificates (`NBIRTH`/`DBIRTH`) declare metrics with names, data types, and properties, establishing a shared state |
| **MQTT with plain JSON** | Meaning depends entirely on payload schema and topic conventions, so publish a JSON Schema, a topic namespace, and units explicitly |
| **Web of Things** | A Thing Description (JSON-LD) declares properties, actions, events, data schemas, and semantic context |

**Key Points**

- A payload that arrives without a schema or metadata reference is not semantically interoperable, even if it is syntactically valid.
- Always version metadata, and make consumers handle metadata changes safely.

### Semantic Mapping Challenges

| Challenge | Description | Mitigation |
| --- | --- | --- |
| **Dictionary gaps** | No standardized concept exists for a vendor feature | Define a custom concept with a stable IRI, publish it, and propose it for standardization |
| **Granularity differences** | A model defines one value while a device provides several | Decide on aggregation or extension and document the rule |
| **Semantic drift** | Meaning of a tag changes over time while the name stays the same | Version the model and use change management, never reuse identifiers for new meanings |
| **Context dependence** | Same value means different things in different operating modes | Model context (mode, recipe, product) explicitly |
| **Language and localization** | Names and descriptions in different languages | Use `LocalizedText` and language-tagged strings. Match by identifier, not text |
| **Unit and precision loss** | Conversion introduces rounding or loss | Document precision, convert at one defined place |
| **Legacy devices** | Cannot expose structured information | Add a gateway or adapter that applies a mapping configuration |
| **Governance** | Nobody owns the model | Assign model ownership, a review process, and a registry |

### Validation and Conformance

| Technique | What it checks |
| --- | --- |
| **NodeSet2 XML validation** | Model definitions are well-formed and consistent with the OPC UA schema |
| **OPC UA Compliance Test Tool (CTT)** | Conformance of a server or client to the specification's profiles |
| **Companion-specification-specific test tools or samples** | Compliance to the domain model [Unverified] for availability per specification |
| **JSON Schema / XSD validation** | Payload and AAS serialization structure |
| **AAS metamodel validators** (for example in AASX Package Explorer, aas-core libraries) | Metamodel and template conformance |
| **Semantic checks** (custom) | Unit consistency, required semantic IDs, enumeration completeness |
| **Round-trip tests** | Values survive mapping from PLC to model to consumer and back without change |

Conformance shows that the **structure** matches the model. It does not prove that the **value** is physically correct, so complement it with plausibility checks (range, rate of change) and commissioning verification.

### Security and Governance Considerations

- **Trust in definitions**: fetch dictionary and model definitions from authoritative sources, and pin versions. A tampered NodeSet or concept description can change how data is interpreted.
- **Access control**: semantic metadata (such as network topology or asset hierarchy) may be sensitive, so restrict browsing and metadata access as appropriate.
- **Integrity of mappings**: store gateway mapping configurations in version control with review, since a wrong scaling factor silently corrupts data across all consumers.
- **Standards alignment**: IEC 62443 practices for secure development and zone/conduit segmentation apply to the infrastructure that carries semantic data.

### Troubleshooting

| Symptom | Likely cause | Remedy |
| --- | --- | --- |
| Client cannot find expected nodes | Hard-coded NodeIds or wrong namespace index | Resolve `NamespaceUri` and browse by type and BrowseName |
| Values are 10 or 100 times off | Raw scaled integers exposed without conversion | Convert to engineering units at the source or in the gateway |
| Unit shown as unknown | `EngineeringUnits` property missing | Add the property in the server model or the gateway mapping |
| Enumeration shows numbers only | Bare integer instead of an enumeration DataType | Define an enumeration type and publish its strings |
| Generic client ignores vendor extension | Extension is not a subtype of a standard type | Subtype the standard type instead of defining an unrelated one |
| Two systems disagree on meaning | Different dictionary entries or mixed versions | Align on one `semanticId` and version, review concept definitions |
| Model change breaks consumers | Breaking change inside a major version | Follow versioning rules, add new elements instead of redefining existing ones |
| Mapping works for one device but not another | Vendor-specific scaling or state codes | Parameterize the mapping per device type and test each |
| Text matching fails across languages | Matching by display name | Match by identifier, use display text for UI only |
| AAS import tool rejects model | Missing required `semanticId` or wrong template version | Validate against the current template and metamodel |

### Best Practices

- Start from **use cases**, not from the model. Include only the semantics consumers need.
- **Adopt standards first**: Companion Specifications, IDTA submodel templates, and established dictionaries.
- Identify concepts by **globally unique, stable identifiers**, and treat names as labels.
- Always carry **unit, quality, and timestamp** with process values.
- **Extend by subtyping** and keep deviations documented.
- Put **semantic discipline into the PLC project** (structures, enumerations, engineering units), so every downstream layer benefits.
- Use a **gateway with explicit, version-controlled mapping rules** for legacy devices.
- **Validate** with conformance tools and plausibility checks, and test with at least one independent, third-party client.
- Establish **ownership and governance** of models, dictionaries, and mapping rules.
- Plan for **versioning and lifecycle** from the start.

**Key Points**

- Semantic interoperability means shared, unambiguous meaning, which goes beyond connectivity and data encoding.
- OPC UA supplies the modeling framework (types, subtyping, units, enumerations, namespaces). Companion Specifications and dictionaries such as ECLASS and IEC CDD supply the shared vocabulary. The Asset Administration Shell binds concepts through `semanticId` and standardized submodel templates.
- Identify concepts by globally unique identifiers, locate nodes by type and BrowseName rather than NodeId, and always declare units, enumerations, quality, and timestamps.
- Reuse and extend standards by subtyping, map legacy data through gateways with documented, versioned mapping rules, and validate both structure and plausibility.
- Standards, tool support, and vendor implementations evolve, so verify specification versions and controller capabilities in current documentation.

**Conclusion**

Semantic interoperability turns connected PLCs into systems whose data can be understood, compared, and reused without per-project translation. It is achieved by combining a structural model (OPC UA information models and Companion Specifications), a shared vocabulary (ECLASS, IEC CDD, unit schemes), and a lifecycle-wide representation (the Asset Administration Shell), all supported by disciplined PLC programming, explicit mapping rules, and conformance testing. The practical path begins with well-structured, unit-correct PLC data types, adopts an existing domain Companion Specification wherever one fits, adds globally identified semantics for cross-company exchange, and maintains the models under version control and governance.

**Related Topics**

- OPC UA Information Modeling (ObjectTypes, VariableTypes, NodeSet2 XML)
- OPC UA Companion Specifications (DI, Machinery, PLCopen, PackML, Robotics, Umati)
- Asset Administration Shell and IDTA submodel templates
- ECLASS, IEC CDD (IEC 61360), and IRDI-based identification
- Units of measure standards (UN/CEFACT Rec. 20, QUDT, UCUM)
- OPC UA PubSub metadata and MQTT Sparkplug B
- W3C Web of Things Thing Description and JSON-LD
- Ontologies, RDF, OWL, and industrial knowledge graphs
- OPC UA conformance and the Compliance Test Tool
- Data governance, model versioning, and namespace management
- Gateway-based semantic mapping and edge data modeling
- Plug-and-produce and capability/skill-based engineering