## EPCIS and Traceability Event Data


### Overview and Purpose

**EPCIS** (Electronic Product Code Information Services) is a GS1 standard for capturing and sharing **supply chain visibility events**. It is published as ISO/IEC 19987. A companion standard, the **Core Business Vocabulary (CBV, ISO/IEC 19988)**, fixes the meaning of the values used inside events, such as business steps and dispositions. An EPCIS event is an immutable record that states what happened to which identified objects, when, where and why.

The standard builds on three GS1 identification keys:

- **GTIN** (Global Trade Item Number): identifies a trade item at any packaging level.
- **GLN** (Global Location Number): identifies a party or a physical location.
- **SSCC** (Serial Shipping Container Code): identifies one logistic unit, such as a pallet.

In a **tiered supply structure**, the focal company buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. Each tier keeps its own internal lot, batch and handling-unit numbers, and these cannot be linked across companies on their own. Traceability across tiers therefore depends on two things:

- Shared identifiers (GTIN and lot, SSCC, GLN) on every shipping and receiving event.
- Each party's internal records linking the inputs it consumed to the outputs it made.

**Key Points**

- EPCIS standardizes the **event record and the exchange interfaces**. It does not decide which events a company should capture, how detailed they must be, or who may see them.
- Traceability quality is set by **granularity** (lot or serial), **completeness** (no missing handoffs) and **linkage** (inputs tied to outputs). Event syntax matters less.
- Internal events, especially transformations, reveal formulations and sourcing. Sharing is normally limited to the events a partner needs.
- Versions, vocabulary values and regulatory timelines change. Verify the current standard text and the rule that applies to your industry and jurisdiction.

### Traceability Concepts

| Term | Meaning |
| --- | --- |
| Traceable item | Anything whose history may need reconstruction: a trade item, lot, serialized unit, logistic unit or ingredient |
| Lot (batch) | A group of units made under the same conditions and treated alike. It is a **class-level** identity |
| Serial | A unique identity for one physical unit. It is an **instance-level** identity |
| Tracking | Following an item **forward** from origin toward its destination |
| Tracing | Reconstructing an item's origin and history **backward** |
| Critical tracking event (CTE) | A point in the chain that must be recorded, such as shipping, receiving or transformation |
| Key data element (KDE) | A data attribute that must accompany a CTE, such as lot code, quantity or location |
| Chain of custody | The ordered sequence of parties and places that held an item |
| Internal traceability | Linking inputs received to outputs produced inside one organization |
| External traceability | Linking each organization to its **direct** upstream and downstream partners ("one step back, one step forward") |
| Trace scope | The set of items, lots and locations affected by a quality or safety problem |

Full-chain traceability is the combination of external links between organizations and internal links within each one. If either is missing at any tier, the chain breaks at that tier.

### Standards Landscape

| Standard | Role in traceability | Notes |
| --- | --- | --- |
| EPCIS | Event data model, capture interface, query interface | EPCIS 2.0 (ratified 2022) adds a JSON/JSON-LD binding, a REST interface and sensor data. XML remains supported |
| CBV | Standard vocabularies for business steps, dispositions, transaction types, source and destination types, error reasons | Defines URN forms and, in version 2.0, web URI forms |
| EPC Tag Data Standard | Pure-identity URN forms of GS1 keys, and RFID encodings | Source of the `urn:epc:id:...` and `urn:epc:class:...` patterns |
| GS1 General Specifications | Keys, Application Identifiers, barcodes | Defines what is printed and scanned |
| GS1 Digital Link | Keys expressed as web URIs | EPCIS 2.0 permits Digital Link URIs as object identifiers |
| GDSN | Master data synchronization for trade items | Supplies the product attributes that events refer to by GTIN |
| GS1 Global Traceability Standard | Process and data framework for internal and external traceability | Technology-neutral, so it can be implemented with EPCIS or other formats |
| GS1 EDI (EANCOM, GS1 XML) | Business documents such as orders and ship notices | Events and documents are linked by business transaction references |

Edition numbers, ISO publication years and conformance programs change over time, so verify them against current GS1 and ISO sources.

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1000 470" width="1000" height="470" role="img" aria-labelledby="epcis-arch-title">
<title id="epcis-arch-title">EPCIS Capture and Query Architecture (svg_diagram)</title>
<rect x="0" y="0" width="1000" height="470" fill="#fafafa" />
<text x="500" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">EPCIS Capture and Query Architecture (svg_diagram)</text>
<rect x="20" y="60" width="210" height="300" rx="8" fill="#f1f1f1" stroke="#555555" />
<text x="125" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Event sources</text>
<rect x="30" y="95" width="190" height="45" rx="5" fill="#ffffff" stroke="#555555" />
<text x="125" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scanners and RFID readers</text>
<rect x="30" y="152" width="190" height="45" rx="5" fill="#ffffff" stroke="#555555" />
<text x="125" y="179" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">WMS and TMS transactions</text>
<rect x="30" y="209" width="190" height="45" rx="5" fill="#ffffff" stroke="#555555" />
<text x="125" y="236" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MES and ERP confirmations</text>
<rect x="30" y="266" width="190" height="45" rx="5" fill="#ffffff" stroke="#555555" />
<text x="125" y="293" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IoT and condition sensors</text>
<rect x="265" y="80" width="170" height="260" rx="8" fill="#fff6e8" stroke="#b26a00" />
<text x="350" y="104" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5c3800">Capture application</text>
<text x="350" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Map scans to events</text>
<text x="350" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Enrich with context</text>
<text x="350" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Validate events</text>
<text x="350" y="218" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Deduplicate reads</text>
<text x="350" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Assign event IDs</text>
<text x="350" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Buffer when offline</text>
<text x="350" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Retry with idempotency</text>
<rect x="470" y="70" width="230" height="290" rx="8" fill="#eef7ee" stroke="#2e7d32" />
<text x="585" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f4d22">EPCIS system</text>
<rect x="485" y="100" width="200" height="65" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="585" y="128" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Capture interface</text>
<text x="585" y="146" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">REST or document upload</text>
<rect x="485" y="185" width="200" height="75" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="585" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Event repository</text>
<text x="585" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">plus master data vocabularies</text>
<rect x="485" y="280" width="200" height="65" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="585" y="308" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Query interface</text>
<text x="585" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#333333">queries and subscriptions</text>
<rect x="745" y="95" width="235" height="50" rx="5" fill="#e8f0fe" stroke="#335599" />
<text x="862" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Trading partners</text>
<rect x="745" y="160" width="235" height="50" rx="5" fill="#e8f0fe" stroke="#335599" />
<text x="862" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Recall and trace analytics</text>
<rect x="745" y="225" width="235" height="50" rx="5" fill="#e8f0fe" stroke="#335599" />
<text x="862" y="255" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Regulators and auditors</text>
<rect x="745" y="290" width="235" height="50" rx="5" fill="#e8f0fe" stroke="#335599" />
<text x="862" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Control tower and alerts</text>
<line x1="220" y1="117" x2="263" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="220" y1="174" x2="263" y2="174" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="220" y1="231" x2="263" y2="231" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="220" y1="288" x2="263" y2="288" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="435" y1="132" x2="483" y2="132" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="585" y1="165" x2="585" y2="183" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="585" y1="260" x2="585" y2="278" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="700" y1="312" x2="743" y2="120" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="700" y1="312" x2="743" y2="185" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="700" y1="312" x2="743" y2="250" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<line x1="700" y1="312" x2="743" y2="315" stroke="#444444" stroke-width="1.5" marker-end="url(#epcarr)" />
<text x="20" y="395" font-family="Arial, sans-serif" font-size="12" fill="#222222">The capture application turns raw reads and system transactions into well-formed EPCIS events before they reach the repository.</text>
<text x="20" y="415" font-family="Arial, sans-serif" font-size="12" fill="#222222">Consumers read through the query interface under access control, and may receive pushed events through subscriptions.</text>
<text x="20" y="435" font-family="Arial, sans-serif" font-size="12" fill="#222222">Each organization normally operates its own EPCIS system and shares a filtered subset of events with partners.</text>
</svg>

| Component | Responsibility |
| --- | --- |
| Event sources | Produce raw observations: scans, RFID reads, system postings, sensor readings |
| Capture application | Maps observations to EPCIS events using business rules, enriches them with context, validates them, deduplicates reads and assigns event IDs |
| Capture interface | Accepts events from authorized capture applications, either as documents or through a REST endpoint |
| Repository | Stores events immutably, together with master data (vocabularies) that describe locations, products and parties |
| Query interface | Returns events matching filters, and can push matching events to subscribers |
| Consumers | Partners, analytics, regulators and alerting systems that read events they are permitted to see |

The capture and query interfaces are standardized, but how a repository stores its data is not. Repository design is a local decision.

### Event Model

Every event answers up to five questions.

| Dimension | Question | EPCIS fields |
| --- | --- | --- |
| What | Which objects? | `epcList`, `childEPCs`, `quantityList`, `childQuantityList`, `inputEPCList`, `outputEPCList`, and the quantity lists for inputs and outputs |
| When | At what time? | `eventTime` with `eventTimeZoneOffset`, plus a repository-assigned `recordTime` |
| Where | At which place? | `readPoint` (most specific place of capture), `bizLocation` (where the objects are expected to be until the next event) |
| Why | For what business reason? | `bizStep`, `disposition`, `bizTransactionList`, `sourceList`, `destinationList` |
| How | Under which measured conditions? | `sensorElementList` (EPCIS 2.0), plus `certificationInfo` and other context |

`eventTime` is when the event occurred in the real world and is supplied by the capturer. `recordTime` is when the repository received it and is assigned by the repository. The difference is the **capture latency**:

$$L = t_{record} - t_{event}$$

Large or erratic $L$ values indicate offline buffering, batch uploads or clock problems. Consumers must therefore handle **late and out-of-order events** and must not assume that arrival order equals real-world order.

#### Event Types

| Type | Purpose | Key fields | Typical business steps |
| --- | --- | --- | --- |
| ObjectEvent | Something happened to one or more objects | `epcList` or `quantityList`, `action`, `bizStep`, `disposition` | commissioning, receiving, shipping, storing, destroying |
| AggregationEvent | Objects were added to or removed from a physical container | `parentID`, `childEPCs` or `childQuantityList`, `action` | packing, unpacking, loading |
| TransactionEvent | Objects were associated with a business transaction | `bizTransactionList` (required), optional `parentID`, objects | shipping against an order, receiving against an ASN |
| TransformationEvent | Inputs were consumed and outputs produced | input lists, output lists, `transformationID` | assembling, producing, repackaging |
| AssociationEvent | Objects were associated with something that is **not** a physical container (EPCIS 2.0) | `parentID`, children, `action` | Linking a sensor or asset to an object |

The `action` field has three values. The same value means slightly different things in each event type:

| Action | ObjectEvent | AggregationEvent |
| --- | --- | --- |
| ADD | Objects come into existence or are newly registered (for example, commissioning) | Children are added to the parent (packing) |
| OBSERVE | Objects were seen, with no change of existence | Children were observed in the parent without a change |
| DELETE | Objects cease to exist or are removed from the registry (for example, destruction) | Children are removed from the parent (unpacking) |

TransformationEvent has no `action`. It always means that inputs were consumed and outputs were produced.

#### Object Identifiers

EPCIS identifies objects with URNs derived from GS1 keys. Company prefixes below are sample values.

| Scheme | Pattern | Granularity | Example |
| --- | --- | --- | --- |
| SGTIN | `urn:epc:id:sgtin:<prefix>.<indicator+itemRef>.<serial>` | Instance (one serialized unit) | `urn:epc:id:sgtin:5012345.100010.000123` |
| LGTIN | `urn:epc:class:lgtin:<prefix>.<indicator+itemRef>.<lot>` | Class (a lot) | `urn:epc:class:lgtin:4012345.100001.WHL-L2611` |
| SSCC | `urn:epc:id:sscc:<prefix>.<extension+serialRef>` | Instance (logistic unit) | `urn:epc:id:sscc:4012345.1234567890` |
| SGLN | `urn:epc:id:sgln:<prefix>.<locationRef>.<extension>` | Location or sub-location | `urn:epc:id:sgln:4012345.00002.5` |
| GRAI | `urn:epc:id:grai:<prefix>.<assetType>.<serial>` | Returnable asset |  |
| GIAI | `urn:epc:id:giai:<prefix>.<assetRef>` | Individual asset |  |
| GDTI | `urn:epc:id:gdti:<prefix>.<docType>.<serial>` | Document |  |

In the EPC URN form the check digit is dropped, and the GTIN indicator digit is moved in front of the item reference. EPCIS 2.0 also accepts **GS1 Digital Link URIs** as identifiers, for example `https://id.example.com/01/10614141123459/10/L2611A` for a lot. Choose one identifier form for each data product and normalize on ingest, because the same object written as a URN in one event and as a URI in another will not match in a simple string comparison.

**Class-level versus instance-level capture** is the main granularity decision. A `quantityList` with an LGTIN says "N units of this lot", which is cheap and sufficient for many recalls. An `epcList` of SGTINs says exactly which serialized units, which supports unit-level scoping but requires serialization at the source and far more data.

#### Core Business Vocabulary

CBV values can be written in three forms:

- A URN: `urn:epcglobal:cbv:bizstep:shipping`
- A short name inside JSON-LD, which is `shipping` in an EPCIS 2.0 JSON document with the standard context
- A web URI in CBV 2.0, such as `https://ref.gs1.org/cbv/BizStep-shipping`

Verify the exact forms against the CBV edition you implement.

| Vocabulary | Representative values |
| --- | --- |
| `bizStep` | commissioning, decommissioning, packing, unpacking, loading, unloading, shipping, receiving, storing, picking, inspecting, assembling, disassembling, repackaging, retail_selling, destroying, holding, departing, arriving |
| `disposition` | active, inactive, in_progress, in_transit, available, unavailable, sellable_accessible, sellable_not_accessible, non_sellable_other, damaged, expired, recalled, destroyed, returned, stolen |
| Business transaction `type` | po, desadv, recadv, inv, bol, rma, prodorder, pedigree |
| Source and destination `type` | owning_party, possessing_party, location |
| Error `reason` | incorrect_data, did_not_occur |

**Disposition** states the condition of the objects after the event, and **bizStep** the process step that produced it. In EPCIS 2.0, `persistentDisposition` adds `set` and `unset` lists for statuses that last across events, such as a recall hold.

#### Business Transactions, Parties and Master Data

- **Business transaction references** link an event to a document in another system. The CBV pattern is `urn:epcglobal:cbv:bt:<GLN>:<transactionID>`, where the GLN identifies the party that issued the document.
- **Source and destination lists** record the owning party, the possessing party or the location a shipment moved from and to. The possessing party can differ from the owning party, as with a carrier or a 3PL.
- **Master data (vocabulary)** describes entities named in events: location address, party name, product description. It is exchanged as EPCIS master data, through GDSN for trade items, or through bilateral reference data.
- **Instance and lot master data (ILMD)** attaches attributes to objects created by an event, typically lot number, expiration date or production details, on a commissioning or transformation event.

#### Sensor Data

EPCIS 2.0 lets an event carry sensor readings in a `sensorElementList`. Each element has metadata (time window, device) and one or more reports (measurement type, value or min/max/mean, unit of measure). Typical uses are temperature during transport, humidity and shock. The values below are illustrative.

```json
"sensorElementList": [
  {
    "sensorMetadata": {
      "startTime": "2026-11-07T06:00:00.000+08:00",
      "endTime": "2026-11-07T09:30:00.000+08:00"
    },
    "sensorReport": [
      { "type": "gs1:Temperature", "minValue": 2.1, "maxValue": 7.8, "meanValue": 4.9, "uom": "CEL" }
    ]
  }
]
```

The `gs1:` prefix is defined by the standard JSON-LD context, so declare that context in the document. Exact property names follow the published standard version.

#### Corrections and Error Declarations

Events are immutable. A mistake is fixed by **declaring** the erroneous event wrong and, if needed, capturing a corrective event.

```json
{
  "type": "ObjectEvent",
  "eventTime": "2026-11-07T09:30:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "eventID": "urn:uuid:7f6c1d2e-5b8a-4a41-9f10-0a2c3d4e5f60",
  "action": "OBSERVE",
  "bizStep": "shipping",
  "epcList": ["urn:epc:id:sscc:4012345.1234567890"],
  "errorDeclaration": {
    "declarationTime": "2026-11-07T11:00:00.000+08:00",
    "reason": "incorrect_data",
    "correctiveEventIDs": ["urn:uuid:0c9b44f1-8e0d-4d5a-a2f7-3b1e6c7d8a91"]
  }
}
```

A declared-error event stays in the repository for audit. Traceability queries should exclude it from normal results and include it only in an audit view. EPCIS 2.0 also defines a hash-based event ID (an `ni:` URI computed from the canonical event content, with the CBV version in its query string), so two parties can compute the same ID for the same event.

### Event Examples

All identifiers below are samples. The first example shows the document wrapper, and later examples show only the event element.

**Example**

A Tier 1 wheel maker, WheelWorks, packs and ships a pallet to the buyer's distribution center, which receives it.

Commissioning wheels (ObjectEvent with `ADD`):

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/2.0.0/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-07T08:00:00.000+08:00",
  "epcisBody": {
    "eventList": [
      {
        "type": "ObjectEvent",
        "eventTime": "2026-11-07T07:45:00.000+08:00",
        "eventTimeZoneOffset": "+08:00",
        "action": "ADD",
        "bizStep": "commissioning",
        "disposition": "active",
        "readPoint": { "id": "urn:epc:id:sgln:4012345.00002.1" },
        "bizLocation": { "id": "urn:epc:id:sgln:4012345.00002.0" },
        "quantityList": [
          { "epcClass": "urn:epc:class:lgtin:4012345.100001.WHL-L2611", "quantity": 200 }
        ]
      }
    ]
  }
}
```

Packing cases onto a pallet (AggregationEvent):

```json
{
  "type": "AggregationEvent",
  "eventTime": "2026-11-07T09:30:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "action": "ADD",
  "parentID": "urn:epc:id:sscc:4012345.1234567890",
  "childQuantityList": [
    { "epcClass": "urn:epc:class:lgtin:4012345.100001.WHL-L2611", "quantity": 200 }
  ],
  "bizStep": "packing",
  "disposition": "in_progress",
  "readPoint": { "id": "urn:epc:id:sgln:4012345.00002.3" },
  "bizLocation": { "id": "urn:epc:id:sgln:4012345.00002.0" }
}
```

Shipping the pallet, with order and ship-notice references and source and destination:

```json
{
  "type": "ObjectEvent",
  "eventTime": "2026-11-07T11:20:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "action": "OBSERVE",
  "epcList": ["urn:epc:id:sscc:4012345.1234567890"],
  "bizStep": "shipping",
  "disposition": "in_transit",
  "readPoint": { "id": "urn:epc:id:sgln:4012345.00002.5" },
  "bizTransactionList": [
    { "type": "po",     "bizTransaction": "urn:epcglobal:cbv:bt:5012345000015:PO-4500012345" },
    { "type": "desadv", "bizTransaction": "urn:epcglobal:cbv:bt:4012345000023:ASN-98812" }
  ],
  "sourceList": [
    { "type": "owning_party", "source": "urn:epc:id:sgln:4012345.00000.0" },
    { "type": "location",     "source": "urn:epc:id:sgln:4012345.00002.0" }
  ],
  "destinationList": [
    { "type": "owning_party", "destination": "urn:epc:id:sgln:5012345.00000.0" },
    { "type": "location",     "destination": "urn:epc:id:sgln:5012345.00001.0" }
  ]
}
```

Receiving at the buyer's dock door:

```json
{
  "type": "ObjectEvent",
  "eventTime": "2026-11-12T08:05:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "action": "OBSERVE",
  "epcList": ["urn:epc:id:sscc:4012345.1234567890"],
  "bizStep": "receiving",
  "disposition": "in_progress",
  "readPoint": { "id": "urn:epc:id:sgln:5012345.00001.12" },
  "bizLocation": { "id": "urn:epc:id:sgln:5012345.00001.0" },
  "bizTransactionList": [
    { "type": "desadv", "bizTransaction": "urn:epcglobal:cbv:bt:4012345000023:ASN-98812" }
  ]
}
```

Making wheels from spokes and hubs (TransformationEvent):

```json
{
  "type": "TransformationEvent",
  "eventTime": "2026-11-07T07:30:00.000+08:00",
  "eventTimeZoneOffset": "+08:00",
  "transformationID": "urn:example:wheelworks:workorder:WO-77120",
  "inputQuantityList": [
    { "epcClass": "urn:epc:class:lgtin:0614141.100002.SPK-L2611", "quantity": 7200 },
    { "epcClass": "urn:epc:class:lgtin:3012345.100003.HUB-L2610", "quantity": 200 }
  ],
  "outputQuantityList": [
    { "epcClass": "urn:epc:class:lgtin:4012345.100001.WHL-L2611", "quantity": 200 }
  ],
  "bizStep": "assembling",
  "disposition": "active",
  "readPoint": { "id": "urn:epc:id:sgln:4012345.00002.1" },
  "bizLocation": { "id": "urn:epc:id:sgln:4012345.00002.0" }
}
```

The XML binding of the shipping fragment is equivalent:

```xml
<ObjectEvent>
  <eventTime>2026-11-07T11:20:00.000+08:00</eventTime>
  <eventTimeZoneOffset>+08:00</eventTimeZoneOffset>
  <epcList><epc>urn:epc:id:sscc:4012345.1234567890</epc></epcList>
  <action>OBSERVE</action>
  <bizStep>urn:epcglobal:cbv:bizstep:shipping</bizStep>
  <disposition>urn:epcglobal:cbv:disp:in_transit</disposition>
  <readPoint><id>urn:epc:id:sgln:4012345.00002.5</id></readPoint>
</ObjectEvent>
```

**Key Points**

- The SSCC on the shipping and receiving events and the ASN reference are the **join keys** between the two companies' event streams.
- The transformation event is an **internal** link. Partners need not see it unless an agreement requires it.
- The event lists above are simplified. Real events carry only the fields the use case needs, but must satisfy the standard's required fields.

### Event Lifecycle Across a Chain

```mermaid
flowchart LR
    A["Tier 2: commission lot"] --> B["Tier 2: pack onto pallet"]
    B --> C["Tier 2: ship with ASN"]
    C --> D["Tier 1: receive and map supplier lot"]
    D --> E["Tier 1: transform inputs to outputs"]
    E --> F["Tier 1: pack and ship"]
    F --> G["Focal company: receive"]
    G --> H["Focal company: build finished goods"]
    H --> I["Focal company: ship to customers"]
    I --> J["Customer: receive"]
```

Each box is one or more events recorded by the organization named in it. The links between organizations are the shipping and receiving pairs, joined by SSCC, ASN reference and location identifiers.

### Capture Design

#### Mapping Source Signals to Events

| Source signal | Typical EPCIS event | Notes |
| --- | --- | --- |
| Production confirmation with lot assignment | ObjectEvent `ADD`, bizStep commissioning | Attach lot number and expiry as ILMD or in the LGTIN |
| Backflush or actual consumption posting | TransformationEvent | Distinguish **actual** lot consumption from **theoretical** BOM backflush (see below) |
| Pack confirmation | AggregationEvent `ADD` | One event per parent unit, with the child list |
| Unpack, repack | AggregationEvent `DELETE`, then `ADD` | New parent identity for a rebuilt unit |
| Goods issue or shipment confirmation | ObjectEvent `OBSERVE`, bizStep shipping, disposition in_transit | Include business transaction, source and destination |
| Goods receipt scan | ObjectEvent `OBSERVE`, bizStep receiving | Link to the ASN reference |
| Putaway | ObjectEvent `OBSERVE`, bizStep storing | Update `bizLocation` to the storage location |
| Quarantine or hold | ObjectEvent with disposition, or `persistentDisposition` | Marks stock unavailable for sale or use |
| Scrap or destruction | ObjectEvent `DELETE`, bizStep destroying | Needed to close the mass balance |
| Sensor summary | Sensor data on an ObjectEvent | Summarize instead of sending every reading |

#### Backflush Versus Actual Consumption

Manufacturing systems often **backflush**: they deduct components from stock using the BOM quantity after a production confirmation, without recording which input lot went into which output lot. A TransformationEvent built from backflush data lists inputs by BOM, so it may link the wrong input lot to an output lot when several input lots are on the line. Where recall precision matters, capture actual lot consumption at the line (scan the container loaded). Where that is impractical, record the event with an explicit **confidence or method flag** as user extension data, and treat the lineage as an upper bound.

#### RFID and Scan Noise

Raw read streams contain many repeated reads, cross-reads of neighboring tags, and reads of items that are merely nearby. A capture application typically does the following:

1. Suppresses repeat reads of the same tag within a time window.
2. Resolves ambiguous reads, for example by antenna order or signal strength.
3. Waits for a quiet period or a process trigger (a forklift passing a portal, a pack station completing) before emitting one event per business action.
4. Emits **business events**, not raw reads.

#### Event Volume and Granularity

Reporting at the container level once an aggregation exists reduces event volume. For 1,000,000 cases per month, 48 cases per pallet and 6 business steps per handling unit:

- Case-level events: $1{,}000{,}000 \times 6 = 6{,}000{,}000$.
- Pallet-level events: $\lceil 1{,}000{,}000 / 48 \rceil = 20{,}834$ pallets, so $20{,}834 \times 6 = 125{,}004$ events, plus 20,834 aggregation events, for 145,838 in total.

$$\text{reduction} = 1 - \frac{145{,}838}{6{,}000{,}000} \approx 0.976$$

The saving costs **query indirection**: a case-level question must be answered by resolving the case to its pallet through the aggregation events. Containment data therefore must be complete and correctly time-ordered.

#### Capture over REST

```text
POST /capture
Authorization: Bearer <access token>
Content-Type: application/json
GS1-EPCIS-Version: 2.0.0
GS1-CBV-Version: 2.0.0

{ "@context": [...], "type": "EPCISDocument", ... }
```

A typical asynchronous response is `202 Accepted` with a `Location` header pointing to a capture-job resource that reports success or the validation errors. Header names and the response model follow the EPCIS 2.0 REST binding, so verify them in the standard and in your product's documentation.

#### Reliability

- Give every event a stable `eventID` (a UUID generated once at the source, or the hash form) so a retried upload does not create a duplicate. How a repository treats duplicate IDs is implementation-defined, so test it.
- Buffer events locally when the network is down and upload them later. Late arrival is normal and shows up as high $L$.
- Validate before upload: required fields, identifier syntax, vocabulary values, time zone offset and event time not in the future.

```python
import re
from datetime import datetime, timezone

OFFSET_RE = re.compile(r"^[+-](0\d|1[0-4]):[0-5]\d$")
TYPES = {"ObjectEvent", "AggregationEvent", "TransactionEvent",
         "TransformationEvent", "AssociationEvent"}

def validate_event(ev, now=None):
    errors = []
    t = ev.get("type")
    if t not in TYPES:
        return ["UNKNOWN_EVENT_TYPE"]
    if "eventTime" not in ev:
        errors.append("MISSING_EVENT_TIME")
    if not OFFSET_RE.match(ev.get("eventTimeZoneOffset", "")):
        errors.append("BAD_TIMEZONE_OFFSET")
    if t != "TransformationEvent" and ev.get("action") not in {"ADD", "OBSERVE", "DELETE"}:
        errors.append("BAD_ACTION")
    if t == "AggregationEvent" and ev.get("action") == "ADD":
        if not ev.get("parentID"):
            errors.append("MISSING_PARENT_ID")
        if not (ev.get("childEPCs") or ev.get("childQuantityList")):
            errors.append("NO_CHILDREN")
    if t == "TransactionEvent" and not ev.get("bizTransactionList"):
        errors.append("MISSING_BIZ_TRANSACTION")
    if t == "TransformationEvent":
        if not (ev.get("inputEPCList") or ev.get("inputQuantityList")):
            errors.append("NO_INPUTS")
        if not (ev.get("outputEPCList") or ev.get("outputQuantityList")):
            errors.append("NO_OUTPUTS")
    if "eventTime" in ev:
        try:
            dt = datetime.fromisoformat(ev["eventTime"].replace("Z", "+00:00"))
            if dt > (now or datetime.now(timezone.utc)):
                errors.append("EVENT_TIME_IN_FUTURE")
        except ValueError:
            errors.append("BAD_EVENT_TIME")
    return errors

NOW = datetime(2026, 11, 7, 12, 0, tzinfo=timezone.utc)
ok = {"type": "AggregationEvent", "eventTime": "2026-11-07T09:30:00.000+08:00",
      "eventTimeZoneOffset": "+08:00", "action": "ADD",
      "parentID": "urn:epc:id:sscc:4012345.1234567890",
      "childQuantityList": [{"epcClass": "urn:epc:class:lgtin:4012345.100001.WHL-L2611",
                             "quantity": 200}]}
bad = {"type": "AggregationEvent", "eventTime": "2026-11-07T09:35:00.000+08:00",
       "eventTimeZoneOffset": "8:00", "action": "ADD"}
future = {"type": "ObjectEvent", "eventTime": "2026-11-08T09:00:00.000+08:00",
          "eventTimeZoneOffset": "+08:00", "action": "OBSERVE"}
for ev in (ok, bad, future):
    print(validate_event(ev, NOW))
```

**Output**

```text
[]
['BAD_TIMEZONE_OFFSET', 'MISSING_PARENT_ID', 'NO_CHILDREN']
['EVENT_TIME_IN_FUTURE']
```

This validator checks a few structural rules only. It is not a replacement for validating against the official JSON schema or XSD of the standard version in use.

### Query and Sharing

#### Query Interface

The EPCIS 2.0 REST interface exposes events as resources. Resource and parameter names below follow the standard's pattern, so verify exact spellings and supported parameters in the published binding.

| Operation | Typical request | Purpose |
| --- | --- | --- |
| Query events | `GET /events?EQ_bizStep=shipping&GE_eventTime=2026-11-01T00:00:00%2B08:00` | Filter by step, time, location, object or transaction |
| Query by object | `GET /events?MATCH_epc=urn:epc:id:sscc:4012345.1234567890` | History of one identifier |
| Query by any identifier role | `GET /events?MATCH_anyEPC=...` | Matches the identifier in any list in the event |
| Retrieve one event | `GET /events/{eventID}` | Fetch by ID |
| Discover capabilities | `GET /eventTypes`, `GET /queries` | Event types and named queries supported |
| Subscribe | Create a subscription on a named query with a callback URL | Push matching events as they are captured |

Typical filter families include equality on `bizStep`, `disposition`, `readPoint` and `bizLocation`, time ranges on `eventTime` and `recordTime`, and identifier matching. Large result sets are paged. Older EPCIS versions also define a SOAP-based Query Interface with polling and subscription.

#### Sharing Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Direct push | The shipper sends its shipping events (or an EPCIS document) to the receiver with or after the ASN | Simple, receiver gets what it needs | Per-partner connections and mappings |
| Direct pull | The partner queries your EPCIS endpoint | Partner controls timing | Requires access control, rate limiting and partner onboarding |
| Network or hub | Both parties publish to or query a shared platform | One connection per party | Platform dependence and fees |
| Event reference in business document | The ASN or invoice carries the SSCC, lot and transaction ID, and events are fetched on demand | Low volume | Needs a way to find the partner's endpoint |
| Ledger-based exchange | Event hashes or events are recorded on a shared ledger | Shared tamper-evident record | Adoption selective, governance heavy |

No universally adopted discovery layer exists that tells a consumer which parties hold events about a given identifier. Partners usually exchange endpoint details bilaterally or through a network [Inference].

#### Access Control and Confidentiality

- Share only events that involve the partner's own shipments and transactions. Filter by source and destination or by business transaction.
- Treat transformation events as sensitive because they expose formulations, suppliers and yields. Share the **linkage a recall needs** (which output lots contain which input lot) when contractually required, not full recipes.
- Authenticate every partner with OAuth 2.0 client credentials or mutual TLS, and authorize per resource and per organization at the data layer, not only in the interface.
- Log every query and every export for audit.
- Agree retention periods and permitted use in the data-sharing agreement.

### Repository Data Model

A relational design that keeps the original event and normalizes the fields used for queries (PostgreSQL syntax, illustrative):

```sql
CREATE TABLE epcis_event (
  event_pk          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  event_id          TEXT UNIQUE,
  event_type        TEXT NOT NULL CHECK (event_type IN
                      ('ObjectEvent','AggregationEvent','TransactionEvent',
                       'TransformationEvent','AssociationEvent')),
  event_time        TIMESTAMPTZ NOT NULL,
  event_tz_offset   TEXT NOT NULL,
  record_time       TIMESTAMPTZ NOT NULL DEFAULT now(),
  action            TEXT CHECK (action IN ('ADD','OBSERVE','DELETE')),
  biz_step          TEXT,                 -- normalized to one vocabulary form on ingest
  disposition       TEXT,
  read_point        TEXT,
  biz_location      TEXT,
  parent_id         TEXT,
  transformation_id TEXT,
  capture_source    TEXT,
  declared_error    BOOLEAN NOT NULL DEFAULT FALSE,
  raw_event         JSONB NOT NULL
);

CREATE TABLE epcis_event_object (
  event_pk   BIGINT NOT NULL REFERENCES epcis_event ON DELETE CASCADE,
  role       TEXT   NOT NULL CHECK (role IN ('EPC','CHILD','INPUT','OUTPUT')),
  object_id  TEXT   NOT NULL,            -- instance identifier, SSCC or class-level LGTIN
  is_class   BOOLEAN NOT NULL DEFAULT FALSE,
  quantity   NUMERIC(18,6),
  uom        TEXT,
  PRIMARY KEY (event_pk, role, object_id)
);

CREATE TABLE epcis_event_txn (
  event_pk  BIGINT NOT NULL REFERENCES epcis_event ON DELETE CASCADE,
  txn_type  TEXT   NOT NULL,
  txn_id    TEXT   NOT NULL,
  PRIMARY KEY (event_pk, txn_type, txn_id)
);

CREATE TABLE epcis_event_party (
  event_pk    BIGINT NOT NULL REFERENCES epcis_event ON DELETE CASCADE,
  direction   TEXT   NOT NULL CHECK (direction IN ('SOURCE','DESTINATION')),
  party_type  TEXT   NOT NULL,
  party_id    TEXT   NOT NULL,
  PRIMARY KEY (event_pk, direction, party_type, party_id)
);

CREATE TABLE epcis_vocabulary (
  vocab_type  TEXT NOT NULL,             -- LOCATION, PARTY, PRODUCT
  vocab_id    TEXT NOT NULL,
  attributes  JSONB NOT NULL,
  valid_from  TIMESTAMPTZ NOT NULL DEFAULT now(),
  PRIMARY KEY (vocab_type, vocab_id, valid_from)
);

CREATE INDEX ix_evt_time    ON epcis_event (event_time);
CREATE INDEX ix_evt_step    ON epcis_event (biz_step, event_time);
CREATE INDEX ix_evt_parent  ON epcis_event (parent_id);
CREATE INDEX ix_obj_lookup  ON epcis_event_object (object_id, role);
CREATE INDEX ix_txn_lookup  ON epcis_event_txn (txn_type, txn_id);
```

Design notes:

- Store identifiers as **text** and normalize vocabulary and identifier forms on ingest so that joins match.
- Keep `raw_event` so the original can be re-emitted to partners and regulators unchanged.
- Partition `epcis_event` by `event_time` once volumes reach hundreds of millions of rows. Behavior and benefit depend on the database engine, so benchmark with realistic data.
- Corrections never update an event. They set `declared_error` and add the corrective event.

### Traceability Analytics

#### Chain of Custody for One Identifier

```sql
SELECT e.event_time, e.event_type, e.biz_step, e.disposition,
       e.read_point, e.biz_location, e.capture_source
FROM epcis_event e
JOIN epcis_event_object o ON o.event_pk = e.event_pk
WHERE o.object_id = :object_id
  AND e.declared_error = FALSE
ORDER BY e.event_time, e.record_time;
```

#### Lineage Graph

Transformations link inputs to outputs, and aggregations link children to the parent container. A view that exposes both as directed edges supports both trace directions:

```sql
CREATE VIEW lineage_edge AS
SELECT i.object_id AS from_id, o.object_id AS to_id,
       e.event_pk, 'TRANSFORM' AS edge_type, e.event_time
FROM epcis_event e
JOIN epcis_event_object i ON i.event_pk = e.event_pk AND i.role = 'INPUT'
JOIN epcis_event_object o ON o.event_pk = e.event_pk AND o.role = 'OUTPUT'
WHERE e.event_type = 'TransformationEvent' AND e.declared_error = FALSE
UNION ALL
SELECT c.object_id, e.parent_id, e.event_pk, 'PACK', e.event_time
FROM epcis_event e
JOIN epcis_event_object c ON c.event_pk = e.event_pk AND c.role = 'CHILD'
WHERE e.event_type = 'AggregationEvent' AND e.action = 'ADD'
  AND e.declared_error = FALSE;
```

Trace-forward from a suspect lot, respecting time order so a walk does not move backward in time through reused identifiers:

```sql
WITH RECURSIVE fwd AS (
  SELECT le.to_id AS object_id, 1 AS depth, le.event_time,
         ARRAY[le.from_id, le.to_id] AS path
  FROM lineage_edge le
  WHERE le.from_id = :suspect_id
  UNION ALL
  SELECT le.to_id, f.depth + 1, le.event_time, f.path || le.to_id
  FROM fwd f
  JOIN lineage_edge le ON le.from_id = f.object_id
                      AND le.event_time >= f.event_time
  WHERE NOT (le.to_id = ANY (f.path))
)
SELECT object_id, MIN(depth) AS depth
FROM fwd
GROUP BY object_id
ORDER BY MIN(depth), object_id;
```

Trace-back is the same query with `from_id` and `to_id` swapped and the time comparison reversed. Container membership at a point in time is not the set of `ADD` events, because `DELETE` events remove children. Determine current containment with the latest event per child:

```sql
WITH latest AS (
  SELECT DISTINCT ON (c.object_id)
         c.object_id AS child_id, e.parent_id, e.action, e.event_time
  FROM epcis_event e
  JOIN epcis_event_object c ON c.event_pk = e.event_pk AND c.role = 'CHILD'
  WHERE e.event_type = 'AggregationEvent'
    AND e.declared_error = FALSE
    AND e.event_time <= :as_of
  ORDER BY c.object_id, e.event_time DESC
)
SELECT child_id, parent_id FROM latest WHERE action = 'ADD';
```

This simplified form assumes each child is in at most one parent at a time. Nested containers (cases in pallets in containers) need the query repeated up the parent chain.

#### Detecting Missing Handoffs

Shipments with no receiving event after an expected transit window point to missing data or lost goods:

```sql
SELECT s.event_time AS shipped_at, o.object_id AS sscc
FROM epcis_event s
JOIN epcis_event_object o ON o.event_pk = s.event_pk AND o.role = 'EPC'
WHERE s.event_type = 'ObjectEvent'
  AND s.biz_step = 'shipping'
  AND s.declared_error = FALSE
  AND s.event_time < now() - INTERVAL '14 days'
  AND NOT EXISTS (
        SELECT 1
        FROM epcis_event r
        JOIN epcis_event_object ro ON ro.event_pk = r.event_pk AND ro.role = 'EPC'
        WHERE r.biz_step = 'receiving'
          AND ro.object_id = o.object_id
          AND r.event_time >= s.event_time)
ORDER BY s.event_time;
```

The 14-day window is an example. Set it per lane from the expected transit time plus tolerance.

#### Capture Latency

```sql
SELECT capture_source,
       percentile_cont(0.95) WITHIN GROUP (
         ORDER BY EXTRACT(EPOCH FROM (record_time - event_time))) AS p95_latency_seconds
FROM epcis_event
GROUP BY capture_source
ORDER BY p95_latency_seconds DESC;
```

#### Mass Balance Check

A transformation should be consistent with its BOM. For an output quantity $Q_{out}$, quantity per unit $q$ and scrap fraction $s$, the expected input is

$$Q_{in}^{expected} = Q_{out} \cdot q \cdot (1 + s)$$

and the variance in percent is

$$v = 100 \cdot \frac{Q_{in}^{actual} - Q_{in}^{expected}}{Q_{in}^{expected}}$$

A large $|v|$ suggests unrecorded scrap, a wrong lot link or a backflush mismatch. A related **conservation check** across all events for an object class asks whether quantity received equals quantity consumed, shipped, scrapped or still on hand.

### Recall Scoping

Model the supply chain as a directed graph $G = (V, E)$. The nodes $V$ are traceable items (lots, serials, logistic units). The edges $E$ are transformations and containments. For a suspect node $s$, the **trace-forward scope** is the set of descendants $D(s)$ in the graph. The **trace-back scope** of a finished unit $u$ is its ancestor set $A(u)$.

Lot-level tracing is an **over-approximation**. If an output lot consumed even a part of a suspect input lot, the entire output lot is in scope, even if some of its units contain none of the suspect input. Unit-level tracing narrows the scope but needs serialized capture. If an output lot has $n$ units, each consuming $k$ units of the suspect input type, and $m$ suspect input units went into the lot, then, assuming the suspect inputs are spread over units without any finer record:

$$\underline{N} = \min\bigl(n, \lceil m/k \rceil\bigr), \qquad \overline{N} = \min(n, m)$$

$\underline{N}$ is the case where affected inputs are packed into as few units as possible, and $\overline{N}$ is the case where each affected input sits in a different unit. These bounds do not use actual positions. With serialized capture of which input went into which unit, the true count replaces the range.

Scope **precision** compares what was reported with what was truly affected:

$$P = \frac{|A_{true}|}{|A_{reported}|}$$

Higher precision means fewer unnecessary recalls and lower cost. Useful operating metrics are **time to scope** (hours from the problem report to a defensible list of lots and locations) and **scope coverage** (share of affected units for which downstream location is known).

### Multi-Tier Traceability

#### Linking Lots Across Companies

External traceability links two organizations at each handoff. The standard match key is the combination of **SSCC, ASN reference and ship-from/ship-to GLNs**, supported by GTIN and lot.

Two situations break the link:

1. **Supplier does not use GS1 identifiers.** The receiving company must create its own identifier at receipt and record the supplier's lot as an attribute or cross-reference. That cross-reference is the only bridge between the two lot numbering systems, so it must be captured at the dock, not reconstructed later.
2. **Relabeling or repacking.** A new SSCC or lot is created. A transformation or aggregation event must record which old identifiers became which new ones.

#### What Each Tier Can Usually Provide

The pattern below is common but varies by industry and region [Inference].

| Tier | Typical capability | Typical granularity | Typical gap |
| --- | --- | --- | --- |
| Focal company | EPCIS or equivalent repository, serialization on finished goods | Serial or lot | Limited sight upstream of Tier 1 |
| Tier 1 | WMS and MES with lot control, some EPCIS or EDI-based events | Lot | Backflush consumption, supplier lot cross-references incomplete |
| Tier 2 | ERP lot control, paper or spreadsheet records | Lot, sometimes batch date only | Records may not be electronic or shareable |
| Tier 3 and raw material | Minimal structured data | Batch or delivery | Origin records on paper, no link to downstream lots |

Architecture should accept several levels of data quality at once and record, for each lineage link, **how it was established** (scanned, system-posted, theoretical BOM, manually entered) so downstream analytics can discount weak links.

#### Practical Roadmap

| Stage | Capability | Result |
| --- | --- | --- |
| 1 | Lot-level shipping and receiving events with ASN references and a supplier-lot cross-reference | One step back, one step forward |
| 2 | Internal transformation events with actual lot consumption | Lot lineage inside the company |
| 3 | Serialization and aggregation for finished goods and logistic units | Unit-level scoping |
| 4 | Sensor data and condition events | Evidence for quality and compliance decisions |
| 5 | Query access and subscriptions for partners | Faster cross-company tracing |

### Regulatory and Industry Context

The table orients the reader. It is not legal advice, and applicability, dates and exemptions change and differ by jurisdiction, so verify the current rule before acting.

| Regime | Traceability relevance | Relationship to EPCIS |
| --- | --- | --- |
| US FDA Food Traceability Rule (FSMA Section 204) | Requires CTEs and KDEs for foods on the Food Traceability List, with records available to the FDA on request. The compliance date has been extended, so verify the current date | EPCIS and CBV events are a common way to carry the required data [Inference]. Mapping of each CTE to an event type and business step should follow current industry guidance |
| US Drug Supply Chain Security Act (DSCSA) | Electronic, interoperable exchange of transaction information and history for prescription drugs, with product identifiers | GS1 standards and EPCIS are widely used for the data exchange. Enforcement dates and exemptions have changed, so verify |
| EU General Food Law | Operators must identify suppliers and customers one step back and one step forward | Compatible with shipping and receiving events, though the law does not require EPCIS |
| EU Falsified Medicines Directive | Serialization with 2D data carriers and verification against a repository | Uses unique identifiers and verification, not event exchange between trading partners |
| Medical device unique device identification | Device identifiers and registration in regulatory databases | Mostly identifier and master data requirements, with EPCIS used by some stakeholders for events |
| EU product sustainability and digital product passport initiatives | Product-level data accessible through a data carrier | GS1 Digital Link and EPCIS are candidate technologies, depending on delegated rules [Inference] |

Industries differ in how much event data they exchange, so scope the design to the requirement that applies.

### Data Quality and Governance

| Rule | Check |
| --- | --- |
| Required fields | `eventTime`, `eventTimeZoneOffset` and `action` are present where the type requires them |
| Identifier syntax | Valid URN or URI pattern, valid check digits on the underlying GS1 keys |
| Vocabulary | `bizStep`, `disposition` and types come from CBV or a declared extension, normalized to one form |
| Time sanity | Event time not in the future, no implausible gaps, time zone offset consistent with the site |
| Hierarchy | A child is in one parent at a time, and DELETE events match prior ADD events |
| Handoff pairing | Every shipping event has a matching receiving event within the expected window |
| Quantity | Mass balance within tolerance, quantities positive |
| Transformation | Inputs and outputs both present, lot lineage consistent with BOM |
| Duplicates | One event per `eventID`, no duplicate scans |
| Corrections | Every declared error has a corrective event or a documented reason |

Metrics to track by site, source system and partner:

$$\text{Handoff completeness} = \frac{\text{shipments with a matching receipt}}{\text{shipments older than the transit window}}$$



$$\text{Lineage coverage} = \frac{\text{output lots with at least one linked input lot}}{\text{output lots}}$$



$$\text{Schema pass rate} = \frac{\text{events accepted at capture}}{\text{events submitted}}$$

Governance practices:

- Assign an owner for event design (which events, which fields) and for each capture application.
- Publish an **event implementation guide** per business process, listing required fields, vocabularies, identifier forms and examples.
- Test with partners before go-live using sample documents and a conformance checklist.
- Define retention, access and deletion rules per event class.
- Rehearse a mock recall at least periodically and measure time to scope.

### Worked Example

**Example**

A bicycle maker (the focal company) wants to scope a recall for a suspect lot of spokes. All numbers are illustrative.

| Lot | Made by | Quantity | Notes |
| --- | --- | --- | --- |
| SPK-L2611 | SpokeLine (Tier 2) | 10,080 spokes | Suspect lot |
| SPK-L2612 | SpokeLine (Tier 2) | 4,320 spokes | Not suspect |
| HUB-L2610 | Hub supplier | 400 hubs | Not suspect |
| WHL-L2611 | WheelWorks (Tier 1) | 200 wheels | Uses 7,200 spokes (36 per wheel) |
| WHL-L2612 | WheelWorks (Tier 1) | 80 wheels | Uses 2,880 spokes (36 per wheel) |
| WHL-L2613 | WheelWorks (Tier 1) | 120 wheels | Uses 4,320 spokes from SPK-L2612 |
| BIKE-B2611 | Focal company | 100 bikes | 2 wheels each, all from WHL-L2611 |
| BIKE-B2612 | Focal company | 100 bikes | 2 wheels each, from WHL-L2612 and WHL-L2613 |

```mermaid
flowchart LR
    SPK1["SPK-L2611 suspect 10080 spokes"] --> W1["WHL-L2611 200 wheels"]
    SPK1 --> W2["WHL-L2612 80 wheels"]
    SPK2["SPK-L2612 4320 spokes"] --> W3["WHL-L2613 120 wheels"]
    HUB["HUB-L2610 400 hubs"] --> W1
    HUB --> W2
    HUB --> W3
    W1 --> B1["BIKE-B2611 100 bikes"]
    W2 --> B2["BIKE-B2612 100 bikes"]
    W3 --> B2
```

#### Step 1: Trace Forward and Backward

The lineage edges come from three sources: SpokeLine's shipping event (received by WheelWorks), WheelWorks' transformation events, and the focal company's transformation events.

```python
import math
from collections import defaultdict, deque

edges = [  # (input lot, output lot, input quantity consumed)
    ("SPK-L2611", "WHL-L2611", 7200),
    ("HUB-L2610", "WHL-L2611", 200),
    ("SPK-L2611", "WHL-L2612", 2880),
    ("HUB-L2610", "WHL-L2612", 80),
    ("SPK-L2612", "WHL-L2613", 4320),
    ("HUB-L2610", "WHL-L2613", 120),
    ("WHL-L2611", "BIKE-B2611", 200),
    ("WHL-L2612", "BIKE-B2612", 80),
    ("WHL-L2613", "BIKE-B2612", 120),
]
produced = {"WHL-L2611": 200, "WHL-L2612": 80, "WHL-L2613": 120,
            "BIKE-B2611": 100, "BIKE-B2612": 100}

children, parents = defaultdict(list), defaultdict(list)
for src, dst, _ in edges:
    children[src].append(dst)
    parents[dst].append(src)

def bfs(start, graph):
    depth = {start: 0}
    queue = deque([start])
    while queue:
        cur = queue.popleft()
        for nxt in graph[cur]:
            if nxt not in depth:
                depth[nxt] = depth[cur] + 1
                queue.append(nxt)
    return depth

forward = bfs("SPK-L2611", children)
print("Forward from SPK-L2611:", forward)
backward = bfs("BIKE-B2612", parents)
print("Backward from BIKE-B2612:", backward)

wheels_per_bike = 2
affected_wheels = sum(produced[l] for l in forward if l.startswith("WHL"))
print("Affected wheels:", affected_wheels)

lo = hi = lot_level = 0
for bike_lot in [l for l in forward if l.startswith("BIKE")]:
    n_bikes = produced[bike_lot]
    m = sum(q for s, d, q in edges if d == bike_lot and s in forward)
    lot_level += n_bikes
    lo += min(n_bikes, math.ceil(m / wheels_per_bike))
    hi += min(n_bikes, m)
print("Lot-level scope (bikes):", lot_level)
print("Serial-level range (bikes):", lo, "to", hi)
```

**Output**

```text
Forward from SPK-L2611: {'SPK-L2611': 0, 'WHL-L2611': 1, 'WHL-L2612': 1, 'BIKE-B2611': 2, 'BIKE-B2612': 2}
Backward from BIKE-B2612: {'BIKE-B2612': 0, 'WHL-L2612': 1, 'WHL-L2613': 1, 'SPK-L2611': 2, 'HUB-L2610': 2, 'SPK-L2612': 2}
Affected wheels: 280
Lot-level scope (bikes): 200
Serial-level range (bikes): 140 to 180
```

#### Step 2: Interpret the Result

- The suspect spoke lot reaches two wheel lots and two bike lots. The third wheel lot (`WHL-L2613`, 120 wheels) is **not** affected and can be left out of the recall.
- At lot level, all 200 bikes in `BIKE-B2611` and `BIKE-B2612` are in scope.
- `BIKE-B2611` is fully affected, because all 200 of its wheels come from an affected wheel lot, so all 100 bikes are in scope with certainty.
- `BIKE-B2612` used 80 affected wheels and 120 unaffected wheels. With only lot-level data, the number of bikes carrying at least one affected wheel is between $\lceil 80/2 \rceil = 40$ and $\min(100, 80) = 80$.
- The unit-level range for the whole population is therefore 140 to 180 bikes. That is 10% to 30% fewer than the lot-level scope of 200:

$$\frac{200-180}{200} = 0.10, \qquad \frac{200-140}{200} = 0.30$$

If wheels are serialized and each bike's wheel serials are recorded in an aggregation or association event, the range collapses to an exact count.

#### Step 3: Mass Balance Check

WheelWorks' event for `WHL-L2613` is tested against the BOM quantity of 36 spokes per wheel, with a 2% tolerance. The third row is a hypothetical event that consumed 4,500 spokes instead of 4,320.

```python
def mass_balance(output_qty, qty_per, consumed, tol_pct=2.0):
    expected = output_qty * qty_per
    variance = consumed - expected
    pct = 100.0 * variance / expected
    return expected, variance, round(pct, 2), abs(pct) <= tol_pct

for out, per, used in [(200, 36, 7200), (80, 36, 2880), (120, 36, 4500)]:
    print(out, per, used, mass_balance(out, per, used))
```

**Output**

```text
200 36 7200 (7200, 0, 0.0, True)
80 36 2880 (2880, 0, 0.0, True)
120 36 4500 (4320, 180, 4.17, False)
```

The third event fails with a variance of 180 spokes (4.17%). It should be investigated for unrecorded scrap, a wrong lot link or a quantity entry error before it is used in a recall scope.

#### Step 4: Cross-Company Join

To confirm that SpokeLine's spokes reached WheelWorks, the focal company asks WheelWorks (under the data-sharing agreement) for its receiving event and ASN reference. The join key is the SSCC on SpokeLine's shipping event and WheelWorks' receiving event, plus the ASN reference and the ship-from and ship-to GLNs. If SpokeLine used no SSCC, the join falls back to the supplier-lot cross-reference that WheelWorks recorded at goods receipt.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Capturing raw reads as events | Floods the repository, produces false history | Convert reads into business events at the capture application |
| No linkage between inputs and outputs | Trace stops inside the factory | Capture transformation events with actual lot consumption |
| Backflush treated as actual consumption | Wrong lot lineage, over- or under-scoped recalls | Scan actual consumption or flag lineage confidence |
| Supplier lot not recorded at receipt | Cross-company link lost | Mandatory supplier-lot cross-reference at the dock |
| Mixed identifier forms (URN and URI, padded and unpadded GTIN) | Failed matches | Normalize on ingest and publish an identifier policy |
| Mixed vocabulary forms | Queries miss events | Normalize `bizStep` and `disposition` to one form |
| Treating arrival order as event order | Corrupted containment and state | Order by `eventTime`, tolerate late events, use versions |
| Updating or deleting events to fix errors | Loss of audit trail | Error declarations and corrective events |
| Missing unpack events | Stale containment, wrong scope | Capture `DELETE` aggregations and check containment consistency |
| No handoff pairing checks | Silent gaps between companies | Missing-receipt monitoring per lane |
| Sharing transformation events with every partner | Disclosure of recipes and sourcing | Share linkage as required, filter by partner |
| Uniform expectations across tiers | Low participation of small suppliers | Offer portal entry, lot-level minimum, assisted onboarding |
| Over-collecting data at unit level without a use case | High cost and storage with little benefit | Match granularity to recall, regulatory and quality needs |
| Never testing a recall | Unknown time to scope | Run mock recalls and measure |

**Conclusion**

EPCIS gives supply chain partners a common way to record and exchange what happened to identified objects, when, where and why, and CBV gives the event fields shared meanings. Traceability depends on more than the standard. It requires shared identifiers at every handoff, internal links between inputs and outputs, complete and well-ordered events, and a deliberate choice of granularity. In tiered chains, each organization records its own events and shares the subset a partner needs, so a trace walks from tier to tier through shipping and receiving pairs. Data quality checks, handoff monitoring and rehearsed recalls decide whether the event data produces a defensible scope when it is needed.

**Related Topics**

- GS1 identifiers, Application Identifiers and Digital Link
- GS1 Global Traceability Standard and internal traceability design
- CBV vocabulary extension and event implementation guides
- RFID deployment, tag encoding and read-event filtering
- EPCIS 2.0 REST capture and query implementation
- Serialization and aggregation at packaging lines
- Sensor data and condition monitoring in cold chain
- Recall management and mock recall exercises
- Multi-tier supplier mapping and data-sharing agreements
- Graph databases for lineage and impact analysis
- Event-driven integration and webhook delivery
- Regulatory traceability requirements by industry