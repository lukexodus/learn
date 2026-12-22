## Lot Traceability and Recall Management


### Overview and Scope

**Lot traceability** is the ability to identify, at any point in a supply chain, the origin, processing history, and destination of a defined quantity of material or product (a *lot*) using recorded identifiers. **Recall management** is the coordinated set of decisions, communications, and physical actions used to remove or correct nonconforming or unsafe product once it has left, or may have left, the control of the producer.

In a **tiered supply chain**, an OEM or brand owner buys from Tier 1 suppliers, who buy from Tier 2 suppliers, who in turn buy from Tier 3 suppliers and raw-material sources. Traceability must work across these boundaries, because a defect introduced at Tier 3 can propagate through every downstream tier before it is detected. The same applies in reverse: a field failure at the OEM must be traced back to the responsible upstream lot.

This topic covers:

- Terminology and identification standards
- Regulatory drivers
- Data models and event standards
- Trace algorithms
- Single-site and multi-tier architectures
- The recall lifecycle and multi-tier coordination
- Scope optimization, metrics, governance, and failure modes

**Key Points**

- Traceability is a prerequisite for a *targeted* recall. Without it, the only safe option is an over-broad recall.
- Lot granularity, data capture quality, and inter-tier data sharing determine how fast and how precisely scope can be defined.
- Recall management is a cross-functional and cross-company process, not only a quality-department activity.
- Regulatory details, retention periods, and deadlines vary by jurisdiction, industry, and product category. Confirm requirements with regulatory counsel before relying on any summary here.

### Core Terminology

| Term | Definition |
| --- | --- |
| Lot / batch | A defined quantity of material produced or received under uniform conditions and identified by a lot code. Some industries use "batch" for process manufacturing and "lot" for received or shipped quantities. |
| Serial number | A unique identifier for a single unit. Serialization gives finer traceability than lots but costs more to capture and store. |
| GTIN | Global Trade Item Number, the GS1 identifier for a product type (not a specific lot). |
| GLN | Global Location Number, the GS1 identifier for a physical or legal location. |
| SSCC | Serial Shipping Container Code, which identifies a logistics unit such as a pallet. |
| Traceability Resource Unit (TRU) | The ISO 22005 term for the unit of product or material being traced. |
| Critical Tracking Event (CTE) | A point in the supply chain where a lot is created, changed, or moved and a record must be kept (for example receiving, transformation, shipping). |
| Key Data Element (KDE) | A data attribute that must be recorded for a CTE (lot code, quantity, location, date, source, destination). |
| Genealogy | The recorded parent-child relationships between input lots and output lots. |
| Forward trace (where-used / where-shipped) | Identify everything downstream of a given lot. |
| Backward trace (where-from) | Identify every upstream input and supplier lot that contributed to a given lot. |
| One-up / one-down | The minimum regime in which each entity records its immediate supplier and immediate customer. |
| Transformation | An event that consumes input lots and creates output lots (mixing, assembly, cooking, machining). |
| Mass balance | A reconciliation of quantities in, out, waste, and stock for a lot or process step. |
| Recall | A firm's removal or correction of a product that violates regulations or poses a risk. |
| Market withdrawal | Removal or correction for a minor issue that would not trigger regulatory action. |
| Stock recovery | Retrieval of product that has not yet reached consumers, typically from the firm's own control or direct consignees. |

### Why Traceability Matters Across Tiers

- **Visibility gap.** Many companies know only their Tier 1 suppliers. Failures often originate in sub-tiers that the buyer has never mapped.
- **Propagation.** One contaminated resin lot, one off-spec chemical, or one counterfeit component can fan out into many downstream lots through blending, assembly, and kitting.
- **Scope vs. cost.** Precise genealogy lets a recall cover only affected product. Poor genealogy forces recall of everything that *might* be affected.
- **Regulatory and contractual obligation.** Many regimes require lot-level records and fast retrieval, and customer quality agreements typically add flow-down requirements.
- **Time sensitivity.** The cost and harm of a recall grow with the time between detection and containment.

### Regulatory and Standards Landscape

The list below is a representative orientation, not an exhaustive or legally authoritative list.

| Area | Instruments (examples) | Traceability relevance |
| --- | --- | --- |
| Food (US) | FDA FSMA Section 204 Food Traceability Rule; Reportable Food Registry; 21 CFR Part 7 (recall policy) | Requires CTE/KDE records and a traceability lot code for foods on the Food Traceability List, with records provided in an electronic sortable format on request. The compliance date was extended by FDA to July 20, 2028 [Unverified; confirm the current date]. |
| Food (EU) | Regulation (EC) 178/2002 Article 18 | One-up/one-down traceability for food and feed businesses. |
| Pharmaceuticals (US) | Drug Supply Chain Security Act (DSCSA) | Product identifiers, transaction information and history, and interoperable electronic exchange of data. Phase-in and exemption dates have shifted [Unverified; confirm current status]. |
| Medical devices | UDI regimes (FDA 21 CFR Part 830; EU MDR); 21 CFR Part 820 and ISO 13485 | Device identification, lot/serial control, complaint handling, and correction/removal reporting. |
| Automotive | TREAD Act and NHTSA 49 CFR Part 573; IATF 16949 clause 8.5.2 | Defect reporting, owner notification, and identification and traceability requirements for suppliers. |
| Aerospace | AS9100D clause 8.5.2 | Identification and traceability, including serial and lot control where required by contract. |
| Consumer products | CPSC Section 15(b) reporting; EU General Product Safety Regulation (EU) 2023/988; ISO 10393 | Prompt reporting of potential substantial hazards; consumer product recall guidance. |
| Quality systems | ISO 9001:2015 clause 8.5.2; ISO 22005; ISO 22000; GFSI-benchmarked schemes (BRCGS, SQF, FSSC 22000) | Traceability system requirements, with periodic traceability tests and mock recalls required by food-safety schemes. |
| Batteries / sustainability | EU Battery Regulation (EU) 2023/1542; EU Ecodesign for Sustainable Products Regulation (Digital Product Passport) | Product-level data carriers and passports, phased in from 2027 onward [Unverified; confirm timelines]. |
| Data standards | GS1 General Specifications; GS1 Global Traceability Standard; EPCIS 2.0 and Core Business Vocabulary (CBV); GS1 Digital Link | Common identifiers, event vocabulary, and exchange formats. |

Regulatory reporting clocks differ widely. Examples include roughly 24 hours for certain food and consumer-product determinations and about 5 working days for NHTSA defect reports. Each organization should maintain a jurisdiction-specific obligations register, because behavior and deadlines vary by product, region, and regulator.

### Identification Standards and Data Carriers

#### GS1 Application Identifiers

A barcode or 2D symbol (GS1-128, GS1 DataMatrix, GS1 QR) encodes fields using Application Identifiers (AIs):

| AI | Meaning |
| --- | --- |
| (01) | GTIN |
| (10) | Batch / lot number |
| (11) | Production date (YYMMDD) |
| (15) | Best-before date |
| (17) | Expiration date |
| (21) | Serial number |
| (00) | SSCC |
| (414) | GLN of physical location |

**Example**

An illustrative element string for a lot-controlled component:



```
(01)09506000134352(10)LOT2411A(17)271130
```

GTIN-14 `09506000134352` is identified by (01), the lot code is `LOT2411A`, and the expiration date is 30 November 2027.

The GTIN check digit uses a mod-10 algorithm. Weight the data digits $d_i$ from the right with 3, 1, 3, 1, ...:

$$C = \left(10 - \left(\sum_i w_i d_i \bmod 10\right)\right) \bmod 10$$

For the data digits `950600013435`, the weighted sum is $78$. Since $78 \bmod 10 = 8$, the check digit is $C = 2$, giving GTIN-13 `9506000134352`.

A **GS1 Digital Link** expresses the same data as a web URI, for example `https://example.com/01/09506000134352/10/LOT2411A`. This lets a single QR code serve both supply-chain scanning and consumer-facing information.

#### Lot Code Design Rules

- Make lot codes unique within a product and ideally across a legal entity and year, to avoid collisions when codes recur.
- Encode only what is necessary (plant, line, date, sequence). Avoid embedding confidential data.
- Use a fixed format that can be validated at scan time.
- Preserve the supplier's lot code *and* assign an internal lot code at receiving, with both stored and linked.
- Never overwrite or reuse lot codes after reprocessing. Create a new lot and link it by genealogy.

### Traceability Data Model

#### Event-Centric Model

Traceability is best modeled as a stream of immutable **events** that reference **lots**, **locations**, **parties**, and **documents**. The five generic dimensions (what, when, where, why, how) map directly to EPCIS.

| CTE (generic) | Typical KDEs |
| --- | --- |
| Receive | Supplier lot code, internal lot code, GTIN/item, quantity and UoM, receiving location (GLN), date/time, PO/ASN reference, supplier (GLN) |
| Inspect / Test | Lot, test method, result, disposition (release, hold, reject), analyst, instrument |
| Transform (produce / assemble) | Input lots with quantities, output lot(s) with quantities, line/equipment, work order, time window, operator, process parameters |
| Pack / Aggregate | Child lots/serials, parent container (SSCC), packing location |
| Hold / Release | Lot, reason, authority, timestamps |
| Ship | Lot, quantity, ship-from, ship-to, carrier, date, document reference (ASN/BOL) |
| Return / Rework | Original lot, new lot (if reworked), reason |
| Destroy / Dispose | Lot, quantity, method, witness, date |

#### Relational Schema (Illustrative)

```sql
CREATE TABLE lot (
  lot_id       TEXT PRIMARY KEY,
  gtin         TEXT NOT NULL,
  lot_code     TEXT NOT NULL,
  owner_gln    TEXT NOT NULL,
  produced_at  TIMESTAMPTZ,
  expiry_date  DATE,
  status       TEXT CHECK (status IN
               ('RELEASED','QUARANTINE','BLOCKED','CONSUMED','RECALLED'))
);

CREATE TABLE lot_genealogy (
  parent_lot_id TEXT REFERENCES lot(lot_id),
  child_lot_id  TEXT REFERENCES lot(lot_id),
  qty_consumed  NUMERIC,
  uom           TEXT,
  event_id      TEXT,
  PRIMARY KEY (parent_lot_id, child_lot_id, event_id)
);

CREATE TABLE lot_shipment (
  lot_id       TEXT REFERENCES lot(lot_id),
  ship_to_gln  TEXT,
  ship_date    DATE,
  qty          NUMERIC,
  doc_ref      TEXT
);
```

#### Genealogy as a Directed Graph

Model genealogy as a directed acyclic graph $G = (V, E)$ in which each vertex $l \in V$ is a lot and an edge $(u, v) \in E$ means lot $u$ was consumed into lot $v$ (cycles can appear only through poorly recorded rework loops, so algorithms should guard against them).

- Forward closure (everything downstream of $l_0$): $F(l_0) = \{v \in V : \text{there is a path } l_0 \to v\}$
- Backward closure (everything upstream of $l_0$): $B(l_0) = \{u \in V : \text{there is a path } u \to l_0\}$
- Recall scope for a suspect lot $l_0$, with $L_{ship}$ the set of lots that have left the firm's control:

$$S(l_0) = F(l_0) \cap L_{ship}$$

Lots in $F(l_0)$ that are still in inventory are *held and quarantined*, not recalled.

For commingled or blended lots, the fraction of an output lot $v$ attributable to suspect input $u$ is:

$$f_{u \to v} = \frac{q_{u \to v}}{\sum_{p \in \text{parents}(v)} q_{p \to v}}$$

Because a blended lot cannot normally be separated unit by unit, $f_{u \to v} > 0$ typically implies that the *whole* output lot is in scope. The fraction is mainly useful for risk assessment (for example estimating contaminant concentration), not for shrinking scope.

### Lot Sizing and Granularity

Smaller lots reduce the quantity exposed per defect event but raise changeover, labeling, and record-keeping cost. Larger lots and continuous processes concentrate risk.

| Factor | Effect of smaller lots | Effect of larger lots |
| --- | --- | --- |
| Recall scope | Narrower | Broader |
| Record volume | Higher | Lower |
| Changeover / cleaning cost | Higher | Lower |
| Genealogy fan-in/fan-out | Lower per lot | Higher per lot |
| Capture error exposure | More scans, more chances for error | Fewer scans |

Common lot-boundary rules include:

- A lot ends at a validated cleaning or changeover.
- A lot is limited to one production line and one shift or time window.
- A lot is limited to a single input lot of the critical ingredient or material where feasible.
- Continuous processes define artificial lots by time interval or quantity.
- Rework is never merged silently into a new lot without a recorded genealogy link.

**Example**

If a defect is equally likely at any point in a continuous run, the expected affected quantity is proportional to lot size. Halving lot size roughly halves the product exposed per event, subject to capture cost and operational feasibility [Inference: assumes uniform defect arrival and no change in detection delay].

### Single-Site (Internal) Traceability

Each tier node must maintain traceability internally before it can contribute to chain traceability.

| Stage | Required capture |
| --- | --- |
| Receiving | Supplier lot code, GTIN, quantity, certificate of analysis, assignment of internal lot, quality status (quarantine until released) |
| Storage | Lot-by-location in the WMS, status control, FEFO/FIFO enforcement |
| Production | Lot-level material issues to work orders (backflush only if lot selection is controlled), line/equipment IDs, process parameters, operator, start and end times |
| Quality control | Test results linked to lot, retained samples, disposition |
| Packaging / labeling | Label verification, lot/date code printed and verified, aggregation of cases to pallets |
| Shipping | Pick-by-lot, ASN with lot, customer and ship-to, carrier, delivery proof |
| Returns / rework | Return authorization, re-identification, new lot linked to original |

Lot-level material consumption can be implemented in an ERP with batch management and a MES or shop-floor layer for lot confirmation. Most ERP platforms offer a batch where-used capability (for example, SAP's batch where-used list), but its completeness depends on how rigorously lot consumption is recorded at issue and production confirmation.

**Linking lots to process context** (line, machine, shift, tooling, environmental readings) allows recall scope to be narrowed to the specific time window or equipment implicated in the root cause.

### Multi-Tier Traceability Architecture

#### The Core Challenge

Each tier typically has:

- Its own lot-coding conventions
- Its own ERP/MES/WMS and data models
- Commercial confidentiality concerns about disclosing sub-tier suppliers and formulations
- Varying digital maturity (paper records at lower tiers are common)

#### Illustrative Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="100%" role="img" aria-label="Multi-tier lot traceability chain">
<title>Multi-Tier Lot Traceability Chain (svg_diagram)</title>
<rect x="0" y="0" width="880" height="330" fill="#ffffff" />
<text x="440" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Multi-Tier Lot Traceability Chain (svg_diagram)</text>
<rect x="20" y="50" width="140" height="110" rx="8" fill="#e8f0fe" stroke="#1a3d7c" stroke-width="1.5" />
<text x="90" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 3</text>
<text x="90" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Raw material</text>
<text x="90" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lot RM-2290</text>
<rect x="190" y="50" width="140" height="110" rx="8" fill="#e6f4ea" stroke="#1e6b34" stroke-width="1.5" />
<text x="260" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 2</text>
<text x="260" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Component</text>
<text x="260" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lot HSG-5518</text>
<rect x="360" y="50" width="140" height="110" rx="8" fill="#fff4e0" stroke="#9a5b00" stroke-width="1.5" />
<text x="430" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Tier 1</text>
<text x="430" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Module assembly</text>
<text x="430" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lot PUMP-9001</text>
<rect x="530" y="50" width="140" height="110" rx="8" fill="#fde8e8" stroke="#8a1f1f" stroke-width="1.5" />
<text x="600" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">OEM</text>
<text x="600" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Final product</text>
<text x="600" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Lot FG-3301</text>
<rect x="700" y="50" width="160" height="110" rx="8" fill="#f1e8fb" stroke="#58308a" stroke-width="1.5" />
<text x="780" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Distribution</text>
<text x="780" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Retail / customers</text>
<text x="780" y="122" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SSCC / ship-to</text>
<line x1="162" y1="105" x2="188" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="332" y1="105" x2="358" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="502" y1="105" x2="528" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="672" y1="105" x2="698" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="90" y1="205" x2="780" y2="205" stroke="#1a3d7c" stroke-width="2" marker-end="url(#arr)" />
<text x="435" y="195" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Forward trace: where-used / where-shipped</text>
<line x1="780" y1="245" x2="90" y2="245" stroke="#8a1f1f" stroke-width="2" marker-end="url(#arr)" />
<text x="435" y="265" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Backward trace: where-from / which suppliers</text>
<text x="440" y="305" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Each node records KDEs: lot code, quantity, date, location, source, destination</text>
</svg>

#### Architecture Patterns

| Pattern | Description | Strengths | Weaknesses |
| --- | --- | --- | --- |
| Linked one-up/one-down records | Each tier keeps its own records and shares them on request. | Minimal integration, preserves confidentiality | Slow multi-hop traces, depends on every tier responding |
| Central hub or network platform | A common platform (owned by the OEM, a consortium, or a vendor) ingests lot events from all tiers. | Fast end-to-end queries, standardized data | Adoption burden on small suppliers, data-ownership concerns |
| Federated event sharing (EPCIS 2.0) | Each party runs a capture and query endpoint and shares events through standard interfaces. | Interoperable, decentralized, standards-based | Requires event-quality governance and endpoint discovery |
| Ledger-anchored traceability | Event hashes or references are anchored on a shared ledger while detailed data stays off-chain. | Tamper-evidence, shared audit trail | Does not fix bad data at capture; governance and cost overhead |
| Digital product passport | Product-level data carrier (QR, Digital Link) points to lifecycle and origin data. | Consumer and regulator access, supports circularity | Requires standardized data schemas and access control |

No pattern removes the "garbage in, garbage out" problem: the quality of each lot-capture point determines the quality of the chain.

#### Contractual and Operational Flow-Down

A tier-N traceability program is only as strong as its flow-down. A quality agreement or supplier manual commonly requires:

- Lot identification on every shipment and on ASNs or packing documents
- A defined lot definition and a rule against lot commingling without records
- Retention of traceability records for a defined period (often the longer of regulatory minimum, product life, or customer requirement)
- Sub-tier disclosure to a defined depth and notification of sub-tier changes
- Response-time SLAs for trace requests and recall notifications (for example, initial response within hours)
- Participation in mock recalls and audits
- Immediate notification of suspected nonconformity affecting shipped lots
- Cooperation in containment, retrieval, root-cause analysis, and corrective action
- Cost allocation and indemnification for recall-related costs

#### Confidentiality-Preserving Sharing

Suppliers often resist exposing sub-tier relationships. Common approaches include:

- **Need-to-know trace queries**, in which a requester gets only the lots relevant to the incident.
- **Pseudonymized identifiers** that hide supplier identity until an incident is declared.
- **Neutral third-party custody** of mapping data, released under contract triggers.
- **Role-based access** to event data in a shared platform.

### Event Exchange with EPCIS 2.0

EPCIS (Electronic Product Code Information Services) defines a standard way to capture and query supply-chain events. Its main event types are:

| Event type | Typical use |
| --- | --- |
| ObjectEvent | Observation of lots/items (receive, ship, commission, destroy) |
| AggregationEvent | Packing or unpacking of items into containers |
| TransactionEvent | Association of items with a business transaction (PO, invoice) |
| TransformationEvent | Inputs consumed and outputs produced (manufacturing, blending) |
| AssociationEvent | Persistent association between objects (for example a sensor attached to an asset) |

**Example**

An illustrative EPCIS 2.0 JSON-LD document describing a transformation at a molding plant. The identifiers are for demonstration only, and exact field requirements should be validated against the EPCIS 2.0 specification and CBV in use.

```json
{
  "@context": ["https://ref.gs1.org/standards/epcis/epcis-context.jsonld"],
  "type": "EPCISDocument",
  "schemaVersion": "2.0",
  "creationDate": "2026-11-02T08:00:00Z",
  "epcisBody": {
    "eventList": [
      {
        "type": "TransformationEvent",
        "eventTime": "2026-11-02T07:45:00.000Z",
        "eventTimeZoneOffset": "+08:00",
        "inputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:0614141.107346.RM-2290", "quantity": 1200, "uom": "KGM" },
          { "epcClass": "urn:epc:class:lgtin:0614141.107346.RM-2291", "quantity": 800,  "uom": "KGM" }
        ],
        "outputQuantityList": [
          { "epcClass": "urn:epc:class:lgtin:0950600.012345.HSG-5518", "quantity": 4000, "uom": "C62" }
        ],
        "bizStep": "urn:epcglobal:cbv:bizstep:commissioning",
        "readPoint": { "id": "urn:epc:id:sgln:0950600.00777.0" },
        "bizLocation": { "id": "urn:epc:id:sgln:0950600.00888.0" }
      }
    ]
  }
}
```

A backward trace query against such a repository starts from `HSG-5518` and returns the two input lots and their owners. A forward trace from `RM-2290` returns all output lots whose TransformationEvents list it as an input. Cross-company traces require that each party's lot identifiers resolve consistently, which is why GS1 identifiers (GTIN plus lot) are preferred over private codes.

### Trace Query Implementation

#### Recursive SQL (PostgreSQL syntax; dialects vary)

```sql
WITH RECURSIVE fwd AS (
  SELECT child_lot_id AS lot_id,
         1 AS depth,
         ARRAY[parent_lot_id, child_lot_id] AS path
  FROM lot_genealogy
  WHERE parent_lot_id = 'RESIN-L2290'
  UNION ALL
  SELECT g.child_lot_id,
         f.depth + 1,
         f.path || g.child_lot_id
  FROM lot_genealogy g
  JOIN fwd f ON g.parent_lot_id = f.lot_id
  WHERE g.child_lot_id <> ALL (f.path)   -- cycle guard
)
SELECT DISTINCT f.lot_id, f.depth, s.ship_to_gln, s.qty
FROM fwd f
LEFT JOIN lot_shipment s ON s.lot_id = f.lot_id
ORDER BY f.depth, f.lot_id;
```

For a backward trace, swap the join direction (start from `child_lot_id = :lot` and walk to `parent_lot_id`).

#### Graph Database (Cypher)

```cypher
MATCH path = (s:Lot {lotId: $suspectLot})-[:CONSUMED_INTO*1..12]->(d:Lot)
OPTIONAL MATCH (d)-[:SHIPPED_TO]->(c:Customer)
RETURN DISTINCT d.lotId AS lot, length(path) AS depth, collect(DISTINCT c.name) AS customers
ORDER BY depth;
```

Graph stores make variable-depth traversal natural and fast when genealogy is deep or highly branched. Relational stores with recursive queries are adequate when depth is modest and indexes are in place. Performance depends on data volume and engine, so benchmark with representative data.

#### Python Reference Implementation

```python
from collections import defaultdict, deque

genealogy = [
    ("RESIN-L2290", "HSG-L5518"),
    ("RESIN-L2291", "HSG-L5518"),
    ("RESIN-L2290", "HSG-L5519"),
    ("HSG-L5518",   "PUMP-L9001"),
    ("HSG-L5519",   "PUMP-L9002"),
    ("MOTOR-L7710", "PUMP-L9001"),
    ("MOTOR-L7710", "PUMP-L9002"),
    ("MOTOR-L7711", "PUMP-L9003"),
]

shipments = {
    "PUMP-L9001": ["OEM-Plant-Cebu", "DC-Manila"],
    "PUMP-L9002": ["DC-Singapore"],
    "PUMP-L9003": ["DC-Manila"],
}

def trace(edges, start, direction="forward"):
    graph = defaultdict(list)
    for parent, child in edges:
        if direction == "forward":
            graph[parent].append(child)
        else:
            graph[child].append(parent)
    depth = {start: 0}
    queue = deque([start])
    while queue:
        node = queue.popleft()
        for nxt in graph[node]:
            if nxt not in depth:          # visited check also prevents cycles
                depth[nxt] = depth[node] + 1
                queue.append(nxt)
    levels = defaultdict(list)
    for lot, d in depth.items():
        if d > 0:
            levels[d].append(lot)
    return {d: sorted(lots) for d, lots in sorted(levels.items())}

fwd = trace(genealogy, "RESIN-L2290", "forward")
print("Forward trace from RESIN-L2290")
for d, lots in fwd.items():
    print(f"  depth {d}: {', '.join(lots)}")
affected = {lot for lots in fwd.values() for lot in lots}
destinations = sorted({dest for lot in affected for dest in shipments.get(lot, [])})
print("Affected shipment destinations:", ", ".join(destinations))

bwd = trace(genealogy, "PUMP-L9001", "backward")
print("Backward trace from PUMP-L9001")
for d, lots in bwd.items():
    print(f"  depth {d}: {', '.join(lots)}")
```

**Output**



```
Forward trace from RESIN-L2290
  depth 1: HSG-L5518, HSG-L5519
  depth 2: PUMP-L9001, PUMP-L9002
Affected shipment destinations: DC-Manila, DC-Singapore, OEM-Plant-Cebu
Backward trace from PUMP-L9001
  depth 1: HSG-L5518, MOTOR-L7710
  depth 2: RESIN-L2290, RESIN-L2291
```

Lot `PUMP-L9003` is correctly excluded because it descends from a different motor lot and never consumed the suspect resin.

### Recall Management Lifecycle

```mermaid
flowchart TD
    A["Signal detected: complaint, test failure, supplier alert, regulator notice"] --> B["Containment: hold and quarantine suspect lots"]
    B --> C["Activate recall team and open recall case"]
    C --> D["Hazard and risk assessment"]
    D --> E{"Action required?"}
    E -- "No" --> F["Document rationale and monitor"]
    E -- "Yes" --> G["Define scope using forward and backward trace"]
    G --> H{"Action type"}
    H -- "Stock recovery" --> I["Recover from own and consignee stock"]
    H -- "Market withdrawal" --> J["Withdraw for minor issue"]
    H -- "Recall" --> K["Notify regulators, customers, and downstream tiers"]
    I --> L["Retrieve, reconcile, and disposition product"]
    J --> L
    K --> L
    L --> M["Effectiveness checks"]
    M --> N["Root cause analysis and CAPA"]
    N --> O["Regulatory closure and lessons learned"]
```

#### Phase Detail

| Phase | Key activities | Outputs |
| --- | --- | --- |
| 1. Preparedness | Recall plan and policy, trained team, 24/7 contact lists, notification templates, regulator contact points, mock recalls, supplier and customer contact registry | Approved plan, tested contacts, mock-recall report |
| 2. Detection | Intake from complaints, in-process or release testing, supplier notifications, adverse events, audit findings, regulator alerts, social media monitoring | Incident record, initial lot identification |
| 3. Containment | Stop shipment, block lots in ERP/WMS, quarantine physical stock, notify internal sites and 3PLs | Hold records, stock position |
| 4. Assessment | Hazard evaluation (severity, probability, vulnerable populations, detectability), legal and regulatory determination | Risk classification, decision to act |
| 5. Scope definition | Forward and backward trace, time-window bracketing, equipment linkage, mass-balance check | Affected lot list, shipment list, consignee list |
| 6. Decision | Select stock recovery, market withdrawal, or recall, and recall depth (distributor, retailer, consumer) | Recall strategy document |
| 7. Notification | Regulators, direct customers, downstream tiers, upstream suppliers (if root cause is upstream), public notices where required | Notices, acknowledgement tracking |
| 8. Execution | Retrieval logistics, reverse flows, replacement or repair, customer support, disposition | Retrieval and disposition records |
| 9. Effectiveness | Verify consignees received and acted on notice, measure recovery against shipped quantity | Effectiveness report |
| 10. Closure | Root cause, CAPA, regulatory termination request, cost reconciliation, lessons learned, plan update | Closure documentation |

#### Recall Classification (US FDA Illustration)

| Class | Meaning (summary) |
| --- | --- |
| Class I | Reasonable probability that use or exposure will cause serious adverse health consequences or death |
| Class II | Use or exposure may cause temporary or medically reversible adverse health consequences, or the probability of serious consequences is remote |
| Class III | Use or exposure is not likely to cause adverse health consequences |

FDA recall strategies also define **effectiveness check levels** (A through E), ranging from contacting 100% of consignees down to no checks, depending on the health hazard. Other regulators use different taxonomies, so each jurisdiction's scheme should be mapped in the recall plan.

#### Depth of Recall

- **Wholesale / consignee level**: retrieval from distributors and direct customers only.
- **Retail level**: retrieval extends to point of sale.
- **Consumer / user level**: retrieval or correction reaches end users (public notice, direct notification, field repair).

### Multi-Tier Recall Coordination

A recall can start at any tier. The flow of notification differs depending on where the defect is found.

```mermaid
sequenceDiagram
    participant T3 as Tier 3 Supplier
    participant T2 as Tier 2 Supplier
    participant T1 as Tier 1 Supplier
    participant OEM as OEM
    participant REG as Regulator
    participant CUS as Customers
    T3->>T2: Recall notice with suspect lot codes
    T2->>T2: Quarantine stock and run forward trace
    T2->>T1: Notice with affected lot list and ship dates
    T1->>T1: Quarantine stock and run forward trace
    T1->>OEM: Notice with affected lot list and ship dates
    OEM->>OEM: Quarantine stock, trace finished goods
    OEM->>REG: Regulatory report within required timeframe
    OEM->>CUS: Customer notification and retrieval instructions
    CUS-->>OEM: Acknowledgement and returned quantities
    OEM-->>T1: Reconciliation and cost claim
    T1-->>T2: Reconciliation and cost claim
    T2-->>T3: Reconciliation and chargeback
```

#### Upstream-Originated vs. Downstream-Originated Events

| Origin | Trigger | Trace direction | Typical challenge |
| --- | --- | --- | --- |
| Upstream-originated | Supplier discovers a defect in a shipped lot | Forward through all downstream tiers | Slow or incomplete propagation of notices; each tier must correctly identify its own derivative lots |
| Downstream-originated | Field failure, complaint, or regulator finding | Backward to find the responsible lot(s), then forward from that lot to find all other affected product | Confirming root cause before scoping; upstream suppliers may have limited visibility into end use |

#### Responsibilities and Obligations by Tier

- **Legal responsibility** for reporting to regulators generally sits with the manufacturer, importer, or brand owner as defined by the relevant law, regardless of which tier caused the defect.
- **Contractual responsibility** for cost recovery sits with the party at fault, as defined by quality agreements and supply contracts.
- Each tier should maintain a named **recall coordinator** and a documented notification SLA.
- The tier that first becomes aware of a potential issue should notify affected downstream and upstream parties promptly, even before root cause is confirmed.

#### Cost Allocation

$$C_{total} = C_{notify} + C_{logistics} + C_{replace} + C_{disposal} + C_{legal} + C_{regulatory} + C_{brand}$$

An upstream chargeback is often expressed as a share of the direct recall costs:

$$C_{chargeback} = \alpha \cdot C_{direct}, \quad 0 \le \alpha \le 1$$

The value of $\alpha$ is set by contract, contributory fault, and insurance. Indirect costs such as brand damage and lost sales are difficult to quantify and often excluded from contractual recovery. Recall insurance and contaminated-product coverage can offset some costs, subject to policy terms.

### Scope Determination and Optimization

#### Bracketing Techniques

- **Last known good / first known bad**: include all lots produced between the last passing verification and the first failing verification, plus a safety margin.
- **Equipment and time linkage**: restrict scope to the line, tool, or time window implicated in the root cause.
- **Cleaning-boundary logic**: use validated sanitation, changeover, or purge events as hard lot boundaries.
- **Supplier-lot linkage**: restrict scope to output lots that consumed the suspect input lot.
- **Sampling and testing**: test retained samples and in-stock lots to confirm or reduce scope, using a statistically defensible plan.

#### Over-Recall vs. Under-Recall

Under-recall (missing affected product) usually carries much greater harm and liability than over-recall (including unaffected product). This asymmetry resembles the newsvendor problem. If $S^*$ is the uncertain true scope, $c_u$ is the cost per unit of under-scoping, and $c_o$ is the cost per unit of over-scoping, the cost-minimizing scope $s$ satisfies:

$$P(S^* \le s) = \frac{c_u}{c_u + c_o}$$

When $c_u \gg c_o$, the critical ratio approaches 1 and the optimal scope sits at a high quantile of the uncertainty. In practice, safety-critical recalls use conservative scope and narrow it only with strong evidence [Inference: this model is a decision aid, not a regulatory standard].

#### Trace Quality Metrics

Let $R_{rep}$ be the reported recall scope and $R_{true}$ the true affected set (known in a mock recall or post-incident review).

$$\text{Precision} = \frac{|R_{rep} \cap R_{true}|}{|R_{rep}|}, \qquad \text{Sensitivity} = \frac{|R_{rep} \cap R_{true}|}{|R_{true}|}$$

Low precision means over-scoping and wasted cost. Low sensitivity means missed affected product, which is the safety-critical failure.

### Worked Example: Upstream Resin Contamination

**Scenario**

A Tier 3 resin supplier detects an off-specification additive in resin lot `RESIN-L2290` (2,000 kg total). The chain is:

- **Tier 2** molds pump housings from resin.
- **Tier 1** assembles pumps from housings and motors.
- **OEM** ships appliances through distribution centers.

**Facts from genealogy**

- `RESIN-L2290`: 1,200 kg used in `HSG-L5518`, 600 kg used in `HSG-L5519`, and 200 kg remaining in stock
- `HSG-L5518` (4,000 housings) combines 1,200 kg of L2290 and 800 kg of `RESIN-L2291`
- `HSG-L5519` (1,200 housings) contains only L2290 resin (assumes 0.5 kg per housing and ignores scrap)
- `PUMP-L9001` (4,000 pumps): 3,100 shipped, 900 in stock
- `PUMP-L9002` (1,200 pumps): all shipped

**Scope**

- Because resin blends within a lot, every housing in `HSG-L5518` is treated as in scope even though only 60% of its resin mass came from L2290 ($1200/2000 = 0.6$).
- Affected pump lots: `PUMP-L9001` and `PUMP-L9002`
- Affected units: $4000 + 1200 = 5200$
- Shipped (recall scope): $3100 + 1200 = 4300$
- In stock (hold and dispose): $900$

**Timeline (Illustrative)**

| Elapsed time | Action |
| --- | --- |
| T+0 h | Tier 3 notifies Tier 2 with lot codes. Tier 2 blocks the lot and quarantines remaining stock. |
| T+2 h | Tier 2 completes forward trace and notifies Tier 1 with housing lots and ship dates. |
| T+4 h | Tier 1 identifies pump lots, blocks 900 units in stock, lists consignees, and notifies the OEM. |
| T+6 h | OEM completes risk assessment, decides on recall, and files regulatory report as required. |
| T+24 h | Customer notifications issued. Retrieval logistics activated. |
| T+30 d | Effectiveness review: 3,870 of 4,300 shipped units recovered. |

**Recall rate**

$$E_r = \frac{N_{recovered}}{N_{shipped}} = \frac{3870}{4300} = 0.90 = 90\%$$

**Cost (illustrative figures)**

With retrieval and logistics at $18 per unit, replacement at $42 per unit, disposal at $3 per unit, and fixed program costs of $40,000:

$$C_{total} = N_{shipped}(c_{ret} + c_{rep}) + N_{affected}\,c_{disp} + C_{fixed}$$



$$C_{total} = 4300 \times (18 + 42) + 5200 \times 3 + 40000 = 313600$$

The total is $313,600, a portion of which may be recoverable from the Tier 3 supplier under the quality agreement.

**Conclusion of the example**: lot-level genealogy confined the action to 5,200 units. Without genealogy at the housing and pump levels, the Tier 1 and OEM would likely have had to recall every pump built in the relevant period.

### Metrics and KPIs

| KPI | Definition | Use |
| --- | --- | --- |
| Trace time | Elapsed time from trace request to complete, validated affected-lot list | Mock recall and incident performance |
| Trace precision / sensitivity | See formulas above | Scope quality |
| Mass-balance variance | $\dfrac{\lvert Q_{in} - Q_{out} - Q_{waste} - Q_{stock} \rvert}{Q_{in}} \times 100\%$ | Detects missing records, diversion, or capture errors |
| Supplier lot-code compliance | Share of inbound shipments with valid lot codes on label and ASN | Flow-down effectiveness |
| Sub-tier mapping coverage | Share of spend or critical materials mapped to a defined sub-tier depth | Visibility maturity |
| Time to notify | Time from awareness to notification of affected parties | Recall responsiveness |
| Time to quarantine | Time from awareness to confirmed system and physical hold | Containment speed |
| Recall rate | $N_{recovered}/N_{shipped}$ | Effectiveness |
| Cost per recall | Total direct cost and cost per unit | Financial performance |

Food-safety schemes often expect a documented trace test completed within a short time limit (commonly cited in the range of hours) and a mass-balance tolerance set by the organization. Specific limits vary by scheme and customer, so confirm the current scheme requirements.

### Mock Recalls and Traceability Exercises

A mock recall tests the whole system under controlled conditions.

1. **Select scenarios.** Include a finished-product-to-raw-material backward trace and a raw-material-to-customer forward trace. Vary the product, line, and supplier, and occasionally include an unannounced exercise.
2. **Set the clock.** Define target times for trace completion, notification, and quarantine confirmation.
3. **Execute.** Retrieve records from receiving, production, QC, warehouse, and shipping. Identify all customers and quantities.
4. **Reconcile.** Perform mass balance on the traced lots and explain variances.
5. **Include upstream and downstream partners.** Test whether a Tier 1 can obtain Tier 2 information within the SLA.
6. **Score.** Measure time, precision, sensitivity, and documentation completeness.
7. **Corrective action.** Log gaps (missing scans, unlinked rework, unresponsive suppliers) as CAPAs and retest.

### Technology Stack

| Layer | Capabilities | Examples of components |
| --- | --- | --- |
| Capture | Barcode/2D scanning, RFID, vision-based label verification, IoT sensors, manual entry controls | Handhelds, fixed scanners, printers, vision systems |
| Identification | GS1 identifiers, label design, verification and grading | GTIN, GLN, SSCC, AI-encoded symbols |
| Execution systems | Lot-controlled inventory, material consumption, batch records | ERP batch management, WMS, MES |
| Event repository | Immutable storage of CTEs and KDEs, query APIs | EPCIS repository, event streaming platform |
| Genealogy engine | Relational or graph model, forward and backward query | SQL recursive queries, graph database |
| Master data | Suppliers, materials, BOMs, locations, customers | ERP/PLM/MDM |
| Quality system | NCR, CAPA, complaint, recall case management | QMS platform |
| Communication | EDI (ASN with lot), supplier portal, mass notification | X12 856 or EDIFACT DESADV (lot carried in implementation-guide-specific segments, such as GIN with qualifier BN in EDIFACT), email/SMS gateways |
| Analytics | Anomaly detection, scope simulation, supplier risk scoring | BI tools, ML models |
| Security and audit | Access control, audit trail, e-signatures, retention | Identity management, immutable logs |

For regulated industries, audit trails and electronic records often need to satisfy data-integrity principles such as ALCOA+ (attributable, legible, contemporaneous, original, accurate, plus complete, consistent, enduring, available), and, where applicable, electronic-record rules such as 21 CFR Part 11.

### Common Failure Modes

| Failure mode | Impact | Mitigation |
| --- | --- | --- |
| Supplier lot code missing or illegible | Broken backward trace | Receiving hold on unlabeled goods, supplier scorecards, lot capture at dock |
| Lot code reuse or collisions | Ambiguous scope | Unique, structured lot-code policy |
| Commingling without genealogy | Unbounded fan-in | Prohibit commingling or record all inputs as parents |
| Rework or returns re-entering stock without linkage | Hidden contamination path | Rework creates a new lot linked to the original |
| Backflush without lot selection | Wrong lot consumed in records | Require lot confirmation at issue or controlled FEFO logic |
| Cross-docking or 3PL operations dropping lot data | Lost chain of custody | Contractually require lot-level WMS capture and ASN pass-through |
| Packaging and labeling components untraced | Mislabel or packaging defects cannot be scoped | Treat packaging as lot-controlled where risk warrants |
| Clock or time-zone inconsistency | Wrong time-window scoping | Synchronized timestamps with stored offsets |
| Unapproved sub-tier change | Unknown material source | Change-notification clauses and periodic mapping refresh |
| Master-data drift (UoM, item conversions) | Mass-balance errors | Governance on item and UoM master data |
| Untested recall plan or stale contacts | Slow notification | Scheduled mock recalls and contact verification |
| Over-reliance on a central platform | Single point of failure or data gaps at non-participating tiers | Fallback procedures and minimum data requirements per tier |

### Governance and Roles

| Function | Typical recall responsibilities |
| --- | --- |
| Quality / Regulatory | Lead recall team, risk assessment, regulatory reporting, root cause and CAPA |
| Supply chain / Procurement | Supplier communication, containment at suppliers, cost recovery |
| Operations / Manufacturing | Quarantine, lot genealogy retrieval, rework and disposition |
| Logistics / Warehousing | Stock holds, retrieval logistics, returns handling |
| Sales / Customer service | Customer notification, call handling, replacements |
| Legal | Reporting obligations, privilege, contracts, litigation exposure |
| Communications | Public statements, media, social channels |
| IT / Data | Trace queries, data extraction, system holds, audit logs |
| Finance / Insurance | Cost tracking, insurance claims, chargebacks |
| Executive sponsor | Decisions on recall scope, resources, and public disclosure |

A recall plan is typically reviewed at least annually and after every significant incident or mock recall.

### Maturity Model

| Level | Description | Characteristics |
| --- | --- | --- |
| 1. Manual | Paper or spreadsheet records | Slow traces, high error rate, limited sub-tier visibility |
| 2. Digital internal | Lot-controlled ERP/WMS/MES | Fast internal trace, limited external linkage |
| 3. One-up/one-down electronic | ASN and lot data exchanged with immediate partners | Reliable Tier 1 linkage, partial multi-tier visibility |
| 4. Multi-tier event sharing | Standardized events (EPCIS) or shared platform across several tiers | End-to-end trace in hours, supplier mapping to defined depth |
| 5. Predictive and automated | Real-time events, anomaly detection, automated hold and notification workflows | Early detection, automated scope simulation, minimized exposure |

### Emerging Practices

- **EPCIS 2.0 and GS1 Digital Link** simplify web-based capture and query and support consumer-facing and regulatory data access through one carrier.
- **Digital product passports** extend lot- or item-level data to include origin, composition, and compliance information for regulators, repairers, and recyclers.
- **Ledger-anchored event integrity** can add tamper-evidence across organizational boundaries, though data quality at the point of capture remains the limiting factor.
- **Computer vision and automated label verification** reduce lot-code errors at packaging and receiving.
- **Predictive analytics** can flag suppliers, lots, or processes whose signals (complaints, test drift, delivery anomalies) suggest elevated recall risk. Model performance varies and should be validated before operational reliance.
- **Supplier risk mapping beyond Tier 1** using shared bills of materials and procurement data helps uncover hidden concentration and sub-tier exposure.

**Conclusion**

Effective lot traceability and recall management depends on three things working together:

1. Disciplined lot identification and genealogy capture at every node.
2. Reliable, standards-based data exchange across tiers, backed by contractual flow-down.
3. A rehearsed, cross-functional recall process with clear notification paths and metrics.

Organizations that invest in these capabilities can shrink recall scope, shorten response time, and recover costs from the responsible tier. Those that do not often fall back on broad recalls with higher cost and greater risk to customers.

**Related Topics**

- Supplier Quality Agreements and Flow-Down Requirements
- Supplier Corrective Action Requests (SCAR) and 8D Problem Solving
- Multi-Tier Supply Chain Mapping and Sub-Tier Visibility
- GS1 Identification Keys and Barcode Symbology
- EPCIS 2.0 Event Modeling and the Core Business Vocabulary
- Serialization and Track-and-Trace for Regulated Products
- Mass Balance Reconciliation Methods
- Non-Conformance Management and CAPA
- Supply Chain Risk Management and Business Continuity
- Reverse Logistics and Returns Handling
- Recall Insurance and Contractual Risk Allocation
- Digital Product Passports and Regulatory Data Sharing
- Mock Recall Design and Audit Readiness
- Data Privacy and Confidentiality in Shared Traceability Networks