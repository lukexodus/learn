## Traceability and Recall Systems


### Introduction

**Traceability** is the ability to follow the movement of a food, feed, or ingredient through specified stages of production, processing, and distribution (the Codex Alimentarius and ISO 22005 formulation). A **recall system** is the coordinated set of processes, roles, data, and legal procedures that uses traceability data to retrieve or correct unsafe or non-compliant product after it has left the producer's control. Traceability determines the **scope** of an incident (which units, where, and from which inputs). The recall system determines the **action** (hold, notify, retrieve, dispose, and learn).

In food, agriculture, and cold chain settings the two capabilities are tightly coupled. Perishable goods turn over quickly, many ingredients are commingled in single lots, and temperature history is itself a safety attribute.

#### Core Distinctions

| Concept | Meaning |
| --- | --- |
| Tracking (trace-forward) | Following a lot downstream to find every recipient and location |
| Tracing (trace-back) | Following a lot upstream to find the inputs, suppliers, and origin |
| Internal traceability | Linking inputs to outputs inside one facility or company |
| External traceability | Linking lots across trading partners (one-step-back / one-step-forward, or end-to-end) |
| Market withdrawal | Removal of product for minor issues not involving a legal violation, or before it reaches consumers (definitions vary by jurisdiction) |
| Recall | Removal or correction of product that is unsafe or violates law, often down to consumer level |

**Key Points**

- Traceability data quality sets the ceiling on recall precision. Poor lot linkage forces over-broad recalls.
- Traceability is a networked, multi-tier data problem, not a single-company IT problem.
- The same identifiers and events that support recalls also support FEFO (first-expired-first-out) rotation, shrink reduction, provenance claims, and cold chain compliance.
- Recall speed depends on technology and on pre-agreed procedures, decision rights, and rehearsed communications.

### Position in Tiered Supply Chain Architecture

A **tiered supply chain** organizes trading partners by their distance from a **focal firm** (the brand owner, manufacturer, or retailer that anchors the network). By convention, direct suppliers are Tier 1, their suppliers are Tier 2, and so on. Customers are often described as downstream tiers. Numbering conventions vary by organization.

Food networks typically have a **bow-tie topology**. Many growers (wide upstream fan-in) feed a few packers, processors, and distribution centers (the narrow "knot"), which then fan out to thousands of stores and food-service outlets. Commingling and splitting happen at the knot, so the knot is where traceability is most likely to break.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 380" width="900" height="380" role="img">
<title>Tiered Food Supply Chain Traceability Flow (svg_diagram)</title>
<rect width="900" height="380" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Tiered Food Supply Chain Traceability Flow (svg_diagram)</text>
<rect x="20" y="55" width="115" height="85" rx="8" fill="#eaf3e6" stroke="#4b7a3a" stroke-width="1.5" />
<text x="77" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tier 2</text>
<text x="77" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Grower /</text>
<text x="77" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Fisher</text>
<rect x="169" y="55" width="115" height="85" rx="8" fill="#eaf3e6" stroke="#4b7a3a" stroke-width="1.5" />
<text x="226" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Tier 1</text>
<text x="226" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Packer /</text>
<text x="226" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Processor</text>
<rect x="318" y="55" width="115" height="85" rx="8" fill="#fdf1d8" stroke="#b7822a" stroke-width="2" />
<text x="375" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Focal Firm</text>
<text x="375" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Manufacturer /</text>
<text x="375" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Brand Owner</text>
<rect x="467" y="55" width="115" height="85" rx="8" fill="#e4eef8" stroke="#3a6ea5" stroke-width="1.5" />
<text x="524" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Customer Tier 1</text>
<text x="524" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Distributor /</text>
<text x="524" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Cold DC</text>
<rect x="616" y="55" width="115" height="85" rx="8" fill="#e4eef8" stroke="#3a6ea5" stroke-width="1.5" />
<text x="673" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Customer Tier 2</text>
<text x="673" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Retailer /</text>
<text x="673" y="118" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Foodservice</text>
<rect x="765" y="55" width="115" height="85" rx="8" fill="#f1e6f5" stroke="#7a4a8c" stroke-width="1.5" />
<text x="822" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">End User</text>
<text x="822" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Consumer</text>
<line x1="135" y1="97" x2="167" y2="97" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="284" y1="97" x2="316" y2="97" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="433" y1="97" x2="465" y2="97" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="582" y1="97" x2="614" y2="97" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<line x1="731" y1="97" x2="763" y2="97" stroke="#333333" stroke-width="2" marker-end="url(#arrK)" />
<text x="77" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Harvest · Cool</text>
<text x="77" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ship</text>
<text x="226" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Receive · Pack</text>
<text x="226" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Transform · Ship</text>
<text x="375" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Receive · Transform</text>
<text x="375" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Ship</text>
<text x="524" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Receive · Ship</text>
<text x="673" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Receive</text>
<text x="673" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(Transform if RTE)</text>
<text x="822" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Purchase · Consume</text>
<text x="450" y="222" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1b7f3b">Trace-forward (tracking): which customers received the suspect lot?</text>
<line x1="60" y1="235" x2="840" y2="235" stroke="#1b7f3b" stroke-width="2.5" marker-end="url(#arrG)" />
<line x1="840" y1="285" x2="60" y2="285" stroke="#b03a2e" stroke-width="2.5" marker-end="url(#arrR)" />
<text x="450" y="312" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#b03a2e">Trace-back (tracing): which inputs and suppliers contributed to the lot?</text>
<text x="450" y="352" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Every handoff should carry a Traceability Lot Code (TLC) and Key Data Elements (KDEs) so each tier's records can be linked.</text>
</svg>

#### The Multi-Tier Visibility Problem

- **Adjacent-only records.** Most regulations and contracts require partners to know only their immediate supplier and customer (one-step-back / one-step-forward). End-to-end visibility therefore depends on stitching many separate records together.
- **Broken-chain risk.** A single tier that overwrites, drops, or fails to propagate a lot identifier ends the trace. The chain is only as strong as its weakest tier.
- **Latency accumulates by depth.** For a trace of depth $N$ tiers, partners at the same tier can be queried in parallel, but each tier usually depends on the answer from the previous one:

$$T_{trace} = \sum_{k=1}^{N} \max_{s \in S_k} t_{k,s}$$

where $S_k$ is the set of partners at hop $k$ and $t_{k,s}$ is partner $s$'s response time. With phone, email, and spreadsheet exchange, each $t_{k,s}$ is measured in hours. With machine-readable queries it is measured in seconds. This is an illustrative model, and actual times vary with organizational practice.

### Core Terminology

| Term | Definition |
| --- | --- |
| Traceability Lot | A set of units of a product that share the same lot identity and are treated as a unit for traceability purposes |
| TLC (Traceability Lot Code) | The identifier assigned to a traceability lot (the FSMA 204 term) |
| TLCS (TLC Source) | The location where the TLC was assigned, such as a packer or manufacturer |
| CTE (Critical Tracking Event) | A supply chain event that must be recorded, such as shipping, receiving, or transformation |
| KDE (Key Data Element) | A required data attribute recorded at a CTE |
| FTL (Food Traceability List) | The FDA list of foods subject to enhanced recordkeeping |
| GTIN | Global Trade Item Number, a product identifier at the trade-item level |
| GLN | Global Location Number, an identifier for parties and physical or digital locations |
| SSCC | Serial Shipping Container Code, a unique identifier for a logistic unit such as a pallet |
| EPCIS | Electronic Product Code Information Services, a GS1 standard for exchanging visibility events |
| CBV | Core Business Vocabulary, the standardized business-step and disposition values used with EPCIS |
| Transformation | An event that changes a food or its packaging, creating a new lot (cooking, cutting, mixing, repacking) |
| Commingling | Combining multiple input lots into one output lot or storage location |
| HHE | Health Hazard Evaluation, the risk assessment that supports recall decisions |
| CAPA | Corrective and Preventive Action |

### Regulatory and Standards Landscape

#### United States: FSMA Section 204 Food Traceability Rule

The FDA Food Traceability Rule implements Section 204(d) of the Food Safety Modernization Act. It requires entities that manufacture, process, pack, or hold foods on the Food Traceability List to keep enhanced records. Those records include Traceability Lot Codes and Key Data Elements captured at Critical Tracking Events, and entities must produce them to the FDA within 24 hours of a request. Large retailers and foodservice distributors have often written these requirements into supplier contracts with timelines earlier than the regulatory date. [reliamag](https://reliamag.com/topics/guides/fsma-rule-204-compliance)

**Compliance timeline.** The original compliance date was January 20, 2026. FDA proposed a 30-month extension to July 20, 2028, and a later appropriations act directed FDA not to enforce the rule before that date. Guidance written before the extension may cite the earlier date, so confirm the current date against FDA's official page before planning. [fda](https://www.fda.gov/food/food-safety-modernization-act-fsma/fsma-final-rule-requirements-additional-traceability-records-certain-foods?stream=top)

**Cross-border note.** Canada's Safe Food for Canadians Regulations traceability requirements are not equivalent to FSMA 204, so meeting one does not establish compliance with the other. [canada](https://inspection.canada.ca/en/exporting-food-plants-animals/food-exports/requirements-library/fsma-204)

**Illustrative Food Traceability List categories:** leafy greens, fresh herbs, cucumbers, peppers, tomatoes, melons, tropical tree fruits, fresh-cut fruits and vegetables, sprouts, shell eggs, soft and fresh cheeses, nut butters, ready-to-eat deli salads, finfish, crustaceans, and molluscan shellfish. The FDA list is authoritative and may be revised. Foods under exclusive USDA jurisdiction (meat, poultry, and processed egg products) are governed by separate FSIS requirements.

#### Critical Tracking Events and Key Data Elements

The table summarizes the FSMA 204 event model. It is a simplified summary, so consult 21 CFR Part 1, Subpart S for the authoritative KDE lists and exemptions.

| CTE | Typical actor | Representative KDEs | TLC handling |
| --- | --- | --- | --- |
| Harvesting | Grower | Farm location, field or container ID (produce), harvest date, commodity and variety, quantity and unit of measure, immediate recipient, reference document | No TLC required |
| Cooling (before initial packing) | Cooler or packer | Cooling location, cooling date, description of cooling, quantity | No TLC required |
| Initial packing | Packer of a raw agricultural commodity | Packing location, pack date, quantity, harvester and farm details, field and harvest date | Assigns the TLC |
| First land-based receiving | Receiver of seafood from a fishing vessel | Landing date, vessel, receiving location, quantity | Assigns the TLC |
| Shipping | Any shipper | TLC, quantity and unit, ship-from and ship-to locations, ship date, TLC source or reference, reference document | Carries the TLC |
| Receiving | Any receiver | TLC, receiving location, receipt date, TLC source reference, quantity, reference document | Carries the TLC |
| Transformation | Manufacturer, processor, repacker | New TLC, input TLCs, transformation date and location, product description, quantity | Assigns a new TLC and links to input TLCs |

Records must be available in an electronic, sortable form such as a spreadsheet, supported by a written **traceability plan**. The plan describes the procedures for maintaining records, identifies the FTL foods handled, explains how TLCs are assigned, names a point of contact, and (for growers) includes a farm map. Retention is generally two years.

#### Recall Authority and Classification (United States)

| FDA classification | Definition (summary) |
| --- | --- |
| Class I | Reasonable probability that use of or exposure to the product will cause serious adverse health consequences or death |
| Class II | Use or exposure may cause temporary or medically reversible adverse health consequences, or the probability of serious consequences is remote |
| Class III | Use or exposure is not likely to cause adverse health consequences |

- Most food recalls are initiated voluntarily by the firm. FSMA also gave FDA **mandatory recall authority** for most human food when voluntary action is not taken.
- The **Reportable Food Registry** requires reporting within 24 hours when there is a reasonable probability that an article of food will cause serious adverse health consequences or death.
- FDA's recall regulations (21 CFR Part 7) describe recall strategy elements, including the **depth of recall** (consumer, retail, or wholesale level), public warning, and **effectiveness checks** graded by the proportion of consignees contacted.
- USDA FSIS has parallel recall classes for meat, poultry, and processed egg products.

#### Other Regimes and Standards

- **European Union:** Regulation (EC) 178/2002, Article 18, requires one-step-back / one-step-forward traceability for food and feed businesses. Implementing rules add lot-level and sprout-specific requirements. The RASFF (Rapid Alert System for Food and Feed) supports cross-border notification.
- **Codex Alimentarius:** The principles for traceability and product tracing (CAC/GL 60-2006) frame traceability as a tool within the food control system.
- **ISO 22005:** Sets requirements and principles for feed and food chain traceability system design.
- **GFSI-benchmarked schemes** (BRCGS, SQF, FSSC 22000, and others): Require documented traceability and periodic mock recalls. Specific timing expectations differ by scheme and customer.
- **GS1 Global Traceability Standard:** A voluntary, technology-neutral framework for identifying traceable resource units and recording relationships among them.

### Identification and Data Carriers

#### Identifier Hierarchy

| Identifier | Identifies | Typical use in traceability |
| --- | --- | --- |
| GLN | Party or location (farm, field, plant, DC, store, dock door) | Source, destination, and event location in every record |
| GTIN | Product type (trade item) | Product identity on cases and consumer units |
| Lot / batch (AI 10) | Production lot of a GTIN | Core traceability key, forming the GTIN + lot pair |
| SSCC | A single logistic unit (pallet, tote) | Pallet-level chain of custody and aggregation |
| Serial (AI 21) | Individual unit | High-value items or unit-level recalls |

#### Common GS1 Application Identifiers

| AI | Meaning |
| --- | --- |
| (00) | SSCC |
| (01) | GTIN |
| (10) | Batch or lot number |
| (11) | Production date |
| (13) | Packaging date |
| (15) | Best-before date |
| (17) | Expiration date |
| (21) | Serial number |
| (310n) | Net weight in kilograms |
| (414) | Identification of a physical location (GLN) |

A GS1-128 label for a case might encode `(01)09506000134352(13)261101(10)PK0615A(17)261115`.

**GS1 Digital Link** expresses the same identifiers as a web-resolvable URI, allowing one 2D code to serve both supply chain scanning and consumer information:

```text
https://id.example.com/01/09506000134352/10/PK0615A?17=261115
```

#### Data Carriers

| Carrier | Typical placement | Cold chain considerations |
| --- | --- | --- |
| GS1-128 (1D) | Cases and pallets | Frost and condensation can impair optical reads, so use freezer-grade labels and adhesives and verify scan rates at temperature |
| GS1 DataMatrix / QR (2D) | Consumer units, cases, produce stickers | Holds more data in less space, and the industry is migrating retail scanning toward 2D codes |
| GS1 DataBar | Small items, produce, variable-weight | Compact, and useful where space is limited |
| UHF RFID (EPC Gen2) | Pallets, totes, returnable containers | Liquids and metal affect read range, so test tag placement on actual products |
| Direct marking or inkjet | Packaging at the line | Choose inks and materials suited to moisture and low temperatures |

#### Lot Definition Rules

A lot boundary should reflect a real change in risk or process, such as:

1. A **sanitation or clean-down cycle**, because contamination that persists on equipment can span a lot but is usually bounded by cleaning.
2. A change of **raw material source**, so mixed inputs do not hide their origin.
3. A **line or shift change** where equipment or conditions differ.
4. A **maximum time or quantity window** set by policy.

Using a best-before date as a lot code is a common weakness. Distinct production runs can share a date and become impossible to separate.

### Event Model and Data Exchange

#### EPCIS 2.0

EPCIS records **visibility events** that answer **what** (the objects or lots), **when** (the time), **where** (the read point and business location), and **why** (the business step and disposition). EPCIS 2.0 adds JSON/JSON-LD bindings, REST-style capture and query interfaces, and a structure for sensor data.

| Event type | Typical traceability use |
| --- | --- |
| ObjectEvent | Observe, receive, or ship identified objects or lots |
| AggregationEvent | Pack and unpack relationships, such as cases onto a pallet |
| TransactionEvent | Link objects to a business transaction such as a purchase order or ASN |
| TransformationEvent | Record inputs and outputs of a process (the core event for lot genealogy) |
| AssociationEvent | Associate objects with other entities, such as a sensor with a container |

**Example: shipping event and transformation event (illustrative payload)**

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-02T09:15:00.000Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-11-01T14:20:00.000Z",
        "eventTimeZoneOffset": "+00:00",
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "inputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:7001234.000017.FARM-LOT-A", "quantity": 900, "uom": "KGM" },
          { "epcClass": "urn:epc:class:lgtin:7001234.000017.FARM-LOT-B", "quantity": 600, "uom": "KGM" }
        ],
        "outputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.012345.PK0615A", "quantity": 480, "uom": "CS" }
        ]
      },
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-02T08:55:00.000Z",
        "eventTimeZoneOffset": "+00:00",
        "action": "OBSERVE",
        "bizStep": "urn:epcglobal:cbv:bizstep:shipping",
        "disposition": "urn:epcglobal:cbv:disp:in_transit",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00001.0" },
        "quantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.012345.PK0615A", "quantity": 480, "uom": "CS" }
        ],
        "sourceList": [
          { "type": "urn:epcglobal:cbv:sdt:location", "source": "urn:epc:id:sgln:4012345.00001.0" }
        ],
        "destinationList": [
          { "type": "urn:epcglobal:cbv:sdt:location", "destination": "urn:epc:id:sgln:5098765.00002.0" }
        ],
        "bizTransactionList": [
          { "type": "urn:epcglobal:cbv:btt:desadv", "bizTransaction": "urn:epcglobal:cbv:bt:4012345000010:ASN-88231" }
        ]
      }
    ]
  }
}
```

**Sensor data attachment (illustrative):** EPCIS 2.0 allows a sensor summary to ride along with an event.

```json
"sensorElementList": [{
  "sensorMetadata": { "startTime": "2026-11-02T02:00:00Z", "endTime": "2026-11-02T08:00:00Z", "deviceID": "urn:epc:id:giai:4012345.LOGGER-0091" },
  "sensorReport": [
    { "type": "gs1:Temperature", "minValue": 1.8, "maxValue": 4.6, "meanValue": 3.1, "uom": "CEL" }
  ]
}]
```

Vocabulary URNs, field names, and permitted values differ across EPCIS and CBV versions. Validate payloads against the schema and vocabulary versions that your trading partners support.

#### FSMA 204 Sortable Spreadsheet (Illustrative Columns)

```text
Record_ID, CTE, Event_Date, TLC, TLC_Source_GLN, Product_Description, Quantity, UoM,
Ship_From_GLN, Ship_To_GLN, Reference_Doc_Type, Reference_Doc_No, Input_TLCs, Temperature_Min_C, Temperature_Max_C
```

A single normalized event table with one row per CTE can feed regulatory spreadsheets, EPCIS exports, and internal analytics.

### Reference Architecture

```mermaid
flowchart TB
    subgraph L1["Layer 1: Identification"]
        A1["GLN: parties and locations"]
        A2["GTIN + lot / TLC: products and lots"]
        A3["SSCC: logistic units"]
    end
    subgraph L2["Layer 2: Capture"]
        B1["Scanners, RFID, vision verification"]
        B2["ERP / WMS / MES / TMS events"]
        B3["IoT sensors and data loggers"]
    end
    subgraph L3["Layer 3: Share"]
        C1["EPCIS 2.0 capture and query API"]
        C2["EDI ASN with lot data"]
        C3["Partner portals and sortable spreadsheets"]
    end
    subgraph L4["Layer 4: Analyze and Act"]
        D1["Lot genealogy graph"]
        D2["Recall scoping engine"]
        D3["Notification and reconciliation"]
    end
    L1 --> L2 --> L3 --> L4
```

| Layer | Responsibilities | Typical systems |
| --- | --- | --- |
| Identification | Master data for parties, products, lots, and logistic units; lot-coding policy | GS1 registries, product information management, GDSN |
| Capture | Record CTEs at the point of work with minimal manual keying | Line scanners, handhelds, ERP batch management, WMS, TMS, IoT gateways |
| Share | Exchange events with partners securely and in standard formats | EPCIS repositories, EDI/ASN, APIs, secure file exchange |
| Analyze and Act | Build the genealogy, scope incidents, manage holds, and run recalls | Graph or relational store, quality management system, recall workflow, customer notification |

#### Integration Principles

1. **Capture once, use many times.** One scan or system event should populate regulatory records, partner messages, and internal analytics.
2. **Make the lot the join key.** Every system (ERP batch, WMS inventory, quality hold, shipment document) should carry the same TLC or GTIN + lot pair.
3. **Model transformations explicitly.** Input-to-output lot relationships are the most commonly missing data.
4. **Bind sensor data to lots or logistic units** rather than only to vehicles or rooms.
5. **Keep events immutable and append-only.** Corrections are new events that reference the original.

### Lot Genealogy and Trace Algorithms

#### Graph Model

Model the network as a directed acyclic graph $G = (V, E)$. Each node $v \in V$ is a pair (traceability lot, location). Each edge $e \in E$ is either a **shipment** (the same lot moves between locations) or a **transformation** (input lots produce a new output lot). Then:

- **Trace-forward** from a seed set $S$ is the descendant set $D(S)$.
- **Trace-back** from a seed set is the ancestor set $A(S)$.
- Both are breadth-first traversals with time complexity $O(|V| + |E|)$.

```mermaid
flowchart LR
    FA["Farm Lot A @ Farm 1"] --> PA["Farm Lot A @ Packer"]
    FB["Farm Lot B @ Farm 2"] --> PB["Farm Lot B @ Packer"]
    PA --> P1["Pack Lot PK-0615-01 @ Packer"]
    PB --> P1
    PB --> P2["Pack Lot PK-0615-02 @ Packer"]
    P1 --> D1["PK-0615-01 @ DC 1"]
    D1 --> S7["PK-0615-01 @ Store 7"]
    D1 --> S9["PK-0615-01 @ Store 9"]
    P2 --> S11["PK-0615-02 @ Store 11"]
```

The commingling at pack lot PK-0615-01 means a trace-back from Store 7 returns both Farm Lot A and Farm Lot B as suspects. Only further evidence (a test result, an outbreak link) can narrow it.

#### Example: In-Memory Trace Engine (Python)

```python
from collections import defaultdict, deque

Node = tuple[str, str]  # (traceability lot code, location GLN)

class LotGraph:
    def __init__(self):
        self.fwd = defaultdict(set)
        self.rev = defaultdict(set)

    def add_edge(self, src: Node, dst: Node) -> None:
        self.fwd[src].add(dst)
        self.rev[dst].add(src)

    @staticmethod
    def _walk(seeds, adjacency) -> set[Node]:
        seen: set[Node] = set()
        queue = deque(seeds)
        while queue:
            node = queue.popleft()
            for nxt in adjacency.get(node, ()):
                if nxt not in seen:
                    seen.add(nxt)
                    queue.append(nxt)
        return seen

    def trace_forward(self, seeds) -> set[Node]:
        return self._walk(seeds, self.fwd)

    def trace_back(self, seeds) -> set[Node]:
        return self._walk(seeds, self.rev)


g = LotGraph()
edges = [
    (("FARM-LOT-A", "GLN-FARM1"),   ("FARM-LOT-A", "GLN-PACKER")),
    (("FARM-LOT-B", "GLN-FARM2"),   ("FARM-LOT-B", "GLN-PACKER")),
    (("FARM-LOT-A", "GLN-PACKER"),  ("PK-0615-01", "GLN-PACKER")),
    (("FARM-LOT-B", "GLN-PACKER"),  ("PK-0615-01", "GLN-PACKER")),
    (("FARM-LOT-B", "GLN-PACKER"),  ("PK-0615-02", "GLN-PACKER")),
    (("PK-0615-01", "GLN-PACKER"),  ("PK-0615-01", "GLN-DC1")),
    (("PK-0615-01", "GLN-DC1"),     ("PK-0615-01", "GLN-STORE7")),
    (("PK-0615-01", "GLN-DC1"),     ("PK-0615-01", "GLN-STORE9")),
    (("PK-0615-02", "GLN-PACKER"),  ("PK-0615-02", "GLN-STORE11")),
]
for src, dst in edges:
    g.add_edge(src, dst)

affected = g.trace_forward([("FARM-LOT-A", "GLN-FARM1")])
print("Trace-forward locations:", sorted({gln for _, gln in affected}))
print("Lots in scope:", sorted({tlc for tlc, _ in affected}))

suspects = g.trace_back([("PK-0615-01", "GLN-STORE7")])
print("Trace-back source lots:",
      sorted({tlc for tlc, gln in suspects if gln.startswith("GLN-FARM")}))
```

**Output**

```text
Trace-forward locations: ['GLN-DC1', 'GLN-PACKER', 'GLN-STORE7', 'GLN-STORE9']
Lots in scope: ['FARM-LOT-A', 'PK-0615-01']
Trace-back source lots: ['FARM-LOT-A', 'FARM-LOT-B']
```

Store 11 is correctly excluded from a Farm Lot A recall because pack lot PK-0615-02 was made only from Farm Lot B.

#### Example: Recursive SQL (PostgreSQL)

```sql
-- lot_edge(parent_tlc, parent_gln, child_tlc, child_gln, event_type, event_ts, qty_kg)
WITH RECURSIVE forward AS (
    SELECT parent_tlc, parent_gln, child_tlc, child_gln, 1 AS depth
    FROM lot_edge
    WHERE parent_tlc = 'FARM-LOT-A' AND parent_gln = 'GLN-FARM1'
  UNION
    SELECT e.parent_tlc, e.parent_gln, e.child_tlc, e.child_gln, f.depth + 1
    FROM lot_edge e
    JOIN forward f
      ON e.parent_tlc = f.child_tlc AND e.parent_gln = f.child_gln
    WHERE f.depth < 50            -- safety guard against malformed (cyclic) data
)
SELECT DISTINCT child_gln, child_tlc
FROM forward
ORDER BY child_gln, child_tlc;
```

#### Example: Graph Query (Cypher)

```cypher
MATCH (src:Lot {tlc: 'FARM-LOT-A', gln: 'GLN-FARM1'})-[:FLOWS_TO*1..30]->(dst:Lot)
RETURN DISTINCT dst.gln AS location, dst.tlc AS lot;
```

Behavior and performance vary by database engine, version, indexing, and data volume. Index the parent and child (lot, location) keys, and test traversal depth limits against realistic network sizes.

#### Traceability Quality Dimensions

Economic research on food traceability (notably USDA Economic Research Service work) describes three dimensions that help compare systems:

| Dimension | Meaning |
| --- | --- |
| Breadth | How much information about the product is recorded |
| Depth | How far upstream and downstream the system can trace |
| Precision | How narrowly the system can pinpoint a problem (lot size and granularity) |

#### Mass Balance for Validation

At each transformation, reconcile input and output quantities:

$$\sum_{i} m_i^{in} = \sum_{j} m_j^{out} + m^{waste} + m^{\Delta inv}$$

The yield is $Y = \frac{\sum_j m_j^{out}}{\sum_i m_i^{in}}$. A yield or balance that deviates beyond normal process variation signals unrecorded rework, mislabeled lots, or lost material. This is why mass balance is a standard mock recall test.

### Lot Sizing and Recall Scope Economics

Smaller lots narrow a recall, but they add labeling, changeover, and record-keeping cost. A simplified model captures the trade-off. Let $Q$ be annual volume, $n$ the number of lots, $c_l$ the administrative cost per lot, $c_u$ the recall cost per unit, and $p$ the expected number of contamination events per year, each assumed to affect one lot:

$$T(n) = c_l\,n + p\,c_u\,\frac{Q}{n}, \qquad n^* = \sqrt{\frac{p\,c_u\,Q}{c_l}}$$

**Example**

Assume $Q = 1{,}000{,}000$ units, $c_l = 150$ USD per lot, $c_u = 8$ USD per unit, and $p = 0.5$ events per year.

$$n^* = \sqrt{\frac{0.5 \times 8 \times 1{,}000{,}000}{150}} \approx 163 \text{ lots}$$

That implies a lot size of roughly 6,100 units and a total expected cost near $49,000 per year, split about evenly between administration and expected recall cost.

**Limits of the model:** It ignores systemic contamination that spans many lots, reputational losses that scale non-linearly, and the practical constraint that lots usually follow production runs and sanitation cycles. Treat it as a way to reason about trade-offs, not as a precise optimizer.

### Cold Chain Integration

Temperature history is a safety attribute, so a traceability system for refrigerated and frozen foods should link lots to environmental data.

#### Temperature Data Linked to Lots

- **Logger granularity:** Place sensors at pallet, tote, or container level where feasible, and associate each logger with the lots it protects (an Association event or a logger-to-pallet record).
- **Transport legs:** Record the equipment ID (trailer, reefer unit, container) and the lots carried so that a trailer-level excursion maps to specific lots.
- **Critical points:** Hand-offs such as dock transfers, cross-docking, and staging are where product often sits outside controlled conditions.
- **Limits and setpoints:** Product-specific. As general reference points, the US Food Code sets cold holding of time/temperature-controlled foods at 41 °F (5 °C) or below, and frozen storage is commonly held near −18 °C (0 °F). Defer to product specifications and applicable regulation.

#### Excursion Decision Matrix

| Situation | Typical action |
| --- | --- |
| Within specification | Release normally |
| Minor excursion, still in house | QA evaluation using time-temperature data and shelf-life rationale, then release, downgrade, or reduce shelf life |
| Major excursion, still in house | Hold, test as appropriate, and dispose if safety cannot be demonstrated |
| Excursion discovered after shipment | Hold-and-release instruction to customers, then recall if risk cannot be excluded |

#### Quantifying Temperature History

**Mean kinetic temperature (MKT)** converts a variable temperature record into the single isothermal temperature that would cause equivalent chemical degradation:

$$T_K = \frac{\Delta H / R}{-\ln\left(\dfrac{1}{n}\sum_{i=1}^{n} e^{-\Delta H/(R\,T_i)}\right)}$$

where $T_i$ are the recorded temperatures in kelvin, $R = 8.3144$ J/(mol·K), and $\Delta H$ is the activation energy (a value of 83.144 kJ/mol is a common default convention). MKT originated in pharmaceutical storage. For foods it is an approximation, because microbial growth does not follow a single activation energy.

**Arrhenius-type rate dependence** underlies many shelf-life models:

$$k = A\,e^{-E_a/(R\,T)}$$

Use validated, product-specific shelf-life models rather than generic defaults when deciding whether an excursion consumes remaining shelf life.

#### Cold Chain Traceability Gaps to Design Out

1. **Pallet building and cross-docking** that mix lots without recording the association between pallet and lot.
2. **Case picking** at distribution centers that splits lots across customers without capturing lot at the pick.
3. **Retail point of sale** that records the product but not the lot, which limits consumer-level notification to date-range or loyalty-card approaches.
4. **Returnable containers** that carry lot residue in the data, such as a tote reused before its previous association is closed.
5. **Label failure** from frost, moisture, or abrasion that breaks scannability.

### Tiered Data-Sharing Patterns

| Pattern | How it works | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Point-to-point EDI / ASN | Each shipment message carries lot and quantity data to the next tier | Mature, familiar, easy to audit | Linkage only to adjacent partners, and lot data are often missing from legacy messages |
| Central repository / hub | Partners submit events to one shared platform | Fast cross-tier queries, single view | Requires a governing operator, raises commercial-confidentiality concerns, creates concentration risk |
| Federated EPCIS query | Each partner runs its own repository and answers standardized queries | Data stays with its owner, scales across partners | Requires partner discovery, authentication, and consistent identifiers |
| Distributed ledger (permissioned) | Partners write event hashes or records to a shared, tamper-evident ledger | Strong audit trail, shared state | Does not fix bad source data, adds governance and integration cost |
| Regulator-facing export | Sortable spreadsheet or API delivered to the regulator on request | Satisfies the 24-hour request model | Reactive, and it does not by itself give partners shared visibility |

[Inference] A distributed ledger is often presented as a traceability solution, but its guarantees begin only after data are recorded. The "oracle problem" (trusting what is recorded about the physical world) and the cost of partner onboarding usually dominate the outcome. Well-governed standards and good scanning discipline matter at least as much as the storage technology.

#### Confidentiality in Shared Traceability

Partners may be reluctant to reveal supplier identities or recipes. Common mitigations include:

- Role-based access that exposes only lot linkage, not commercial terms.
- Regulator-only or incident-only disclosure of upstream sources.
- Hashed or tokenized identifiers for partners who should not see each other.
- Contractual data-sharing agreements that specify purpose, retention, and audit rights.

### Recall Lifecycle and Operations

```mermaid
flowchart TD
    T["Trigger: complaint, test result, regulator alert, supplier notice, sensor excursion"] --> H["Hold affected inventory"]
    H --> S["Scope: trace-forward and trace-back"]
    S --> E["Health hazard evaluation"]
    E --> D{"Reasonable probability of harm or violation?"}
    D -- "No" --> R["Release or rework with documented rationale"]
    D -- "Yes" --> C["Classify and choose recall depth"]
    C --> N["Notify regulators, customers, and public as required"]
    N --> X["Retrieve, quarantine, and disposition product"]
    X --> RC["Reconcile quantities and check effectiveness"]
    RC --> Q{"Recovery adequate?"}
    Q -- "No" --> N
    Q -- "Yes" --> RT["Root cause, CAPA, and closure report"]
```

#### Phase Detail

1. **Detect and hold.** Triggers include consumer complaints, positive pathogen or allergen tests, supplier notifications, regulator alerts, foreign-material findings, and sensor-detected excursions. Place all potentially affected inventory on hold immediately, before scope is final.
2. **Scope.** Run trace-forward and trace-back from the implicated lots. Include adjacent lots that shared the same line, sanitation interval, or input lots, because contamination does not always respect lot boundaries.
3. **Assess.** Perform a health hazard evaluation that considers the hazard's severity, likelihood, the vulnerability of exposed populations (infants, older adults, immunocompromised people), and how widely and how long the product was distributed.
4. **Decide and classify.** Select the recall depth (consumer, retail, or wholesale level) and prepare regulatory notifications. Decide whether the action is a recall, a withdrawal, or a hold-and-release.
5. **Notify.** Contact regulators, direct customers, and (where needed) the public. Customer notices should identify product, GTIN, lot codes, dates, distribution, hazard, and required action. Consumer-level communication can include press releases, website notices, retailer signage, and loyalty-program messages.
6. **Retrieve and dispose.** Instruct recipients to stop sale, quarantine, and return or destroy product. Document the quantity, location, method, and witness for each disposition.
7. **Reconcile and verify.** Compare quantity produced, distributed, recovered, destroyed, and unaccounted for. Run effectiveness checks (confirming that consignees received and acted on notices).
8. **Close and learn.** Complete root cause analysis and CAPA, report to regulators, and update hazard analyses, supplier controls, and lot policies.

#### Roles in a Recall Management Team

| Role | Primary responsibility |
| --- | --- |
| Executive sponsor | Authority to commit resources and approve public communications |
| Recall coordinator / QA lead | Runs the process and owns the timeline and documentation |
| Regulatory and legal | Regulatory notifications, legal exposure, and privilege |
| Operations and logistics | Holds, retrieval, transport, and disposition |
| Supply chain and customer service | Customer notification, call center scripts, and returns |
| Communications | Media, consumer messaging, and social channels |
| Finance and insurance | Cost tracking and insurer notification |

#### Recall Metrics

$$E_{recall} = \frac{q_{recovered}}{q_{distributed}}, \qquad A = \frac{q_{recovered} + q_{destroyed} + q_{verified\ consumed}}{q_{distributed}}$$

$E_{recall}$ is the recovery rate and $A$ is the accountability of the distributed quantity. Consumer-level recoveries are often low because product has been consumed or discarded, so accountability and effectiveness checks matter alongside raw recovery.

| KPI | What it shows |
| --- | --- |
| Time to scope | Time from trigger to a defined list of lots and recipients |
| Time to notify | Time from decision to customer contact |
| Percentage of consignees acknowledging | Effectiveness of communication |
| Reconciliation rate | Completeness of the quantity picture |
| Recall cost per unit distributed | Financial exposure |

### Mock Recalls and Testing

A mock recall tests the system before an incident. Regulators, customers, and GFSI schemes commonly expect periodic testing.

**Procedure**

1. Select a finished-product lot, ideally one with multiple ingredient lots, rework, or complex distribution.
2. Start a timer and run trace-back to all ingredient and packaging lots, and trace-forward to all customers.
3. Reconcile quantities at each stage, including mass balance through transformations.
4. Test the communication chain by confirming that notices can be generated and reach the right contacts.
5. Record gaps, assign CAPA, and repeat after fixes.

**Acceptance criteria** are set by company policy, customer requirements, and certification scheme. A frequently cited industry benchmark is completing the trace within about four hours, and regulatory regimes can set their own response windows (24 hours under the FSMA 204 request model). Quantity reconciliation is usually judged against a tolerance band around 100%, and the width of the band varies by organization and product.

| Test item | Pass indicator |
| --- | --- |
| Ingredient lots identified | 100% of lots linked, with suppliers named |
| Customer list complete | All consignees identified with contact details |
| Quantity reconciled | Within the organization's tolerance band |
| Records retrievable | Produced in the required format within the target time |
| Communication tested | Notice drafted and contact validated |

Test different scenarios over time, including trace-back from a consumer complaint, trace-forward from an ingredient supplier alert, and a multi-site incident, rather than repeating one easy lot.

### Implementation Blueprint

#### Phased Approach

1. **Scope and gap assessment.** Identify which products fall under the FTL or customer mandates, map the supply network by tier, and document where lot identity is lost today.
2. **Define the lot policy.** Decide how TLCs are formed, when a new lot is created, and which events must record them. Document the rules in the traceability plan.
3. **Fix master data.** Clean GLNs, GTINs, and supplier and customer records so identifiers are unique and consistently used.
4. **Instrument capture points.** Add scanning or system events at receiving, transformation, packing, shipping, and storage, favoring automation over manual keying.
5. **Build or buy the data layer.** Choose an event repository (relational, graph, or EPCIS-compliant platform) that supports trace queries and regulatory exports.
6. **Integrate partners.** Onboard suppliers and customers in waves, starting with the highest-risk or highest-volume partners. Provide templates, training, and scanning guidance.
7. **Operationalize recall.** Write procedures, assign roles, prepare notification templates, and integrate holds with the warehouse and quality systems.
8. **Test and improve.** Run mock recalls, track KPIs, and feed findings back into supplier requirements and lot policy.

#### Maturity Model

| Level | Description |
| --- | --- |
| 0 | Paper or ad hoc records, with traceability dependent on individuals |
| 1 | Internal lot records in ERP or spreadsheets, one-step-back / one-step-forward from documents |
| 2 | Standardized identifiers (GLN, GTIN + lot), digital CTE capture, regulator-ready exports |
| 3 | Automated capture with transformation genealogy, sensor linkage, and rapid multi-tier trace |
| 4 | Network-integrated, event sharing with partners, predictive risk analytics, and rehearsed recall automation |

#### Common Failure Modes

- **Lot overwrite or relabeling** at co-packers, repackers, or distributors.
- **Rework** that reintroduces product into new lots without linking the lineage.
- **Commingled storage** (bulk bins, tanks, silos) without recorded fill and draw events.
- **Mixed identifiers** across systems, such as the ERP batch number differing from the label lot.
- **Late or batch-uploaded records** that make real-time holds impossible.
- **Poor contact data** for customers or consignees, delaying notification.
- **Unrehearsed decision rights**, with no one authorized to order a recall at the critical moment.

### Governance, Security, and Data Quality

- **Data ownership and access.** Define who may read, write, and export traceability data, and log all access.
- **Integrity.** Store events as append-only with timestamps and the source system, and use cryptographic hashing or ledger anchoring where tamper-evidence is required.
- **Retention.** Keep records for the period required by regulation and contract, such as two years under FSMA 204, and longer where shelf life or litigation risk warrants.
- **Privacy.** Consumer-level notification via loyalty or e-commerce data may be subject to privacy law (for example, GDPR in the EU). Limit data to what is needed and document legal basis.
- **Data quality monitoring.** Track scan rates, missing-lot rates, orphan events, and mass balance exceptions as ongoing KPIs.
- **Business continuity.** Maintain offline procedures and exportable records so a system outage does not stop a recall.
- **Supplier assurance.** Make traceability performance a supplier approval criterion, with audits and scorecards.

### Emerging Developments

- **EPCIS 2.0 and CBV 2.0** are improving interoperability, with JSON-LD payloads, REST-style APIs, and sensor data support.
- **2D barcodes at retail.** Industry initiatives target point-of-sale readiness for 2D codes carrying lot and expiry data, which would extend traceability to the checkout.
- **IoT and edge analytics.** Low-cost connected loggers enable continuous cold chain visibility and automatic excursion flags linked to lots.
- **Machine learning for anomaly detection.** [Inference] Models can flag unusual temperature patterns, yield deviations, or supplier behavior that precede incidents, but their value depends on data quality and validation against real events.
- **Regulatory timelines.** FSMA 204 enforcement has been pushed to July 20, 2028, but buyer requirements and voluntary adoption continue to move faster in many networks. [fda](https://www.fda.gov/food/food-safety-modernization-act-fsma/fsma-final-rule-requirements-additional-traceability-records-certain-foods?stream=top)

### Practical Example: End-to-End Scenario

A fresh-cut salad maker receives lettuce from two growers, commingles it into one packed lot, and ships to a cold-chain distributor serving retail stores.

1. **Harvest and ship (growers).** Each grower records farm, field, harvest date, and quantity, and ships with a reference document.
2. **Receive and pack (packer).** The packer assigns TLCs `FARM-LOT-A` and `FARM-LOT-B` on receipt and creates pack lot `PK-0615-01` through a transformation event that links both inputs.
3. **Ship to the DC.** The packer ships pallets with SSCCs, an ASN containing GTIN + lot, and a temperature logger associated with each pallet.
4. **Distribute to stores.** The DC picks cases to stores and records lot at pick.
5. **Trigger.** A positive pathogen result is reported on a retained sample from Farm Lot A.
6. **Hold and scope.** Trace-forward from Farm Lot A returns pack lot `PK-0615-01`, one DC, and two stores. The lot `PK-0615-02` (made only from Farm Lot B) is not implicated.
7. **Assess and act.** The team evaluates the hazard, classifies the recall, notifies the regulator and customers, and instructs the stores to remove and destroy product.
8. **Reconcile.** Units produced, shipped, sold (from POS or loyalty data where available), recovered, and destroyed are reconciled and verified by effectiveness checks.
9. **Close.** Root cause analysis points to the grower's water source. CAPA includes enhanced grower testing and tighter lot boundaries at the packer.

**Conclusion**

Effective traceability and recall systems rest on three foundations: consistent identification of parties, products, and lots; reliable capture of critical tracking events, especially transformations and hand-offs between tiers; and a rehearsed process that converts trace results into decisive action. Regulation such as FSMA 204 sets minimum recordkeeping, and in tiered food networks the commercial pressure for speed and precision often goes further. Organizations that treat traceability as shared network infrastructure, integrate cold chain data with lots, and test through realistic mock recalls shorten response times, narrow recall scope, and protect both consumers and brand value.

**Next Steps**

- Map your own supply network by tier and mark the points where lot identity is created, merged, split, or lost.
- Draft a lot-coding policy and a traceability plan aligned with the applicable regulation and key customer requirements.
- Implement a normalized CTE event table and test trace-forward and trace-back queries on real data.
- Run a mock recall, record the time to scope and the reconciliation result, and prioritize CAPA.

**Related Topics**

- GS1 Global Traceability Standard and EPCIS 2.0 implementation
- FSMA 204 compliance programs and traceability plan authoring
- Cold chain monitoring, IoT sensor architecture, and shelf-life modeling
- Supplier approval, audit, and risk-based sourcing in multi-tier food networks
- Health hazard evaluation and recall communication planning
- Distributed ledger and federated data-sharing models for supply chain provenance
- Digital Link, 2D barcodes, and retail point-of-sale lot capture
- Allergen management and labeling controls
- Food fraud and authenticity verification
- Reverse logistics and product disposition for recalled goods