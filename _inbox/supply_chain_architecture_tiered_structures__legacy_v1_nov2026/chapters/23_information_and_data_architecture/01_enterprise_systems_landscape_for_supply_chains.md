## Enterprise Systems Landscape for Supply Chains


### Overview and Purpose

The **enterprise systems landscape** is the inventory and arrangement of applications, data stores, integration mechanisms and infrastructure that support supply chain processes. Those processes span planning, sourcing, production, fulfillment, transportation and returns. No single application covers all of them, so a supply chain information architecture is a portfolio of specialized systems connected by an integration layer and a shared master data foundation.

In a **tiered supply structure**, the focal company buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. Each tier runs its own landscape, so the architecture has two scopes:

- **Intra-enterprise landscape**: ERP, planning, execution and operational technology inside one organization.
- **Inter-enterprise landscape**: EDI, APIs, portals, visibility platforms and data-sharing agreements that connect the landscapes of buyers, suppliers, carriers and customers.

Landscape design decisions determine data latency, planning accuracy, traceability, resilience to disruption and the cost of change.

**Key Points**

- The landscape is a layered portfolio, not a monolith. Each system category has a distinct role, time horizon and data ownership.
- Integration architecture and master data ownership matter as much as the applications themselves.
- Tiered supply chains add a heterogeneous inter-enterprise layer in which partners differ widely in system maturity.
- Vendor names and product portfolios change. Treat vendor examples here as illustrative and verify current offerings.

### Landscape Taxonomy

Systems can be classified by the role they play in the information architecture.

| Role | Description | Typical systems | Data character |
| --- | --- | --- | --- |
| Systems of record | Authoritative store for a business entity or transaction | ERP, PLM, MDM hub, CRM | Master and transactional, strongly consistent |
| Systems of execution | Run physical or operational work in real time | WMS, TMS, MES, yard and dock management, order management | Transactional, high frequency |
| Systems of insight | Plan, optimize, forecast and analyze | Demand planning, APS, S&OP/IBP, analytics, digital twin | Derived, scenario-based |
| Systems of engagement and collaboration | Interact with external partners and users | Supplier portal, customer portal, B2B gateway, control tower | Exchange and event data |
| Systems of integration | Move and transform data between systems | API gateway, iPaaS, ESB, event streaming, EDI translator | Messages, events, files |
| Systems of control | Sense and actuate physical processes | PLC, SCADA, IoT, RFID, telematics | Time-series and event data |

#### Functional Hierarchy for Manufacturing (ISA-95 / IEC 62264)

The ISA-95 model (standardized as IEC 62264) and the related Purdue reference model partition enterprise and control systems into levels. They are widely used to separate business systems from plant systems.

| Level | Name | Typical systems | Typical time scale |
| --- | --- | --- | --- |
| 4 | Business planning and logistics | ERP, APS, SCM suites | Days to months |
| 3 | Manufacturing operations management | MES, MOM, quality, maintenance | Shifts to hours |
| 2 | Monitoring and supervisory control | SCADA, HMI | Seconds to minutes |
| 1 | Sensing and manipulating | PLC, sensors, actuators | Milliseconds to seconds |
| 0 | Physical process | Machines, production lines | Continuous |

### Reference Layered Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 980 560" width="980" height="560" role="img" aria-labelledby="landscape-title">
<title id="landscape-title">Layered Supply Chain Systems Landscape (svg_diagram)</title>
<rect x="0" y="0" width="980" height="560" fill="#fafafa" />
<text x="490" y="30" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Layered Supply Chain Systems Landscape (svg_diagram)</text>
<rect x="20" y="50" width="760" height="76" rx="6" fill="#eef3fb" stroke="#335599" />
<text x="30" y="68" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#223355">Layer 1: Business Network and Collaboration (inter-enterprise)</text>
<rect x="30" y="78" width="165" height="38" rx="5" fill="#ffffff" stroke="#335599" />
<text x="112.5" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supplier Portal</text>
<rect x="220" y="78" width="165" height="38" rx="5" fill="#ffffff" stroke="#335599" />
<text x="302.5" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">B2B and EDI Gateway</text>
<rect x="410" y="78" width="165" height="38" rx="5" fill="#ffffff" stroke="#335599" />
<text x="492.5" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Visibility Control Tower</text>
<rect x="600" y="78" width="165" height="38" rx="5" fill="#ffffff" stroke="#335599" />
<text x="682.5" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Customer Portal</text>
<rect x="20" y="136" width="760" height="76" rx="6" fill="#eef7ee" stroke="#2e7d32" />
<text x="30" y="154" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1f4d22">Layer 2: Planning and Decision Support</text>
<rect x="30" y="164" width="165" height="38" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="112.5" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Demand Planning</text>
<rect x="220" y="164" width="165" height="38" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="302.5" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">S&amp;OP and IBP</text>
<rect x="410" y="164" width="165" height="38" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="492.5" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Supply Planning (APS)</text>
<rect x="600" y="164" width="165" height="38" rx="5" fill="#ffffff" stroke="#2e7d32" />
<text x="682.5" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Network Design Twin</text>
<rect x="20" y="222" width="760" height="76" rx="6" fill="#fff6e8" stroke="#b26a00" />
<text x="30" y="240" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5c3800">Layer 3: Transactional Core and Master Data (systems of record)</text>
<rect x="30" y="250" width="165" height="38" rx="5" fill="#ffffff" stroke="#b26a00" />
<text x="112.5" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">ERP and Finance</text>
<rect x="220" y="250" width="165" height="38" rx="5" fill="#ffffff" stroke="#b26a00" />
<text x="302.5" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLM</text>
<rect x="410" y="250" width="165" height="38" rx="5" fill="#ffffff" stroke="#b26a00" />
<text x="492.5" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MDM Hub</text>
<rect x="600" y="250" width="165" height="38" rx="5" fill="#ffffff" stroke="#b26a00" />
<text x="682.5" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CRM and OMS</text>
<rect x="20" y="308" width="760" height="76" rx="6" fill="#fdeeee" stroke="#a02020" />
<text x="30" y="326" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a1212">Layer 4: Execution (warehouse, transport, production)</text>
<rect x="30" y="336" width="165" height="38" rx="5" fill="#ffffff" stroke="#a02020" />
<text x="112.5" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">WMS</text>
<rect x="220" y="336" width="165" height="38" rx="5" fill="#ffffff" stroke="#a02020" />
<text x="302.5" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">TMS</text>
<rect x="410" y="336" width="165" height="38" rx="5" fill="#ffffff" stroke="#a02020" />
<text x="492.5" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">MES and MOM</text>
<rect x="600" y="336" width="165" height="38" rx="5" fill="#ffffff" stroke="#a02020" />
<text x="682.5" y="360" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Yard and Fleet</text>
<rect x="20" y="394" width="760" height="76" rx="6" fill="#f1f1f1" stroke="#555555" />
<text x="30" y="412" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Layer 5: Operational Technology and Edge</text>
<rect x="30" y="422" width="165" height="38" rx="5" fill="#ffffff" stroke="#555555" />
<text x="112.5" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">PLC and SCADA</text>
<rect x="220" y="422" width="165" height="38" rx="5" fill="#ffffff" stroke="#555555" />
<text x="302.5" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">IoT and RFID</text>
<rect x="410" y="422" width="165" height="38" rx="5" fill="#ffffff" stroke="#555555" />
<text x="492.5" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Telematics</text>
<rect x="600" y="422" width="165" height="38" rx="5" fill="#ffffff" stroke="#555555" />
<text x="682.5" y="446" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Edge Gateways</text>
<rect x="800" y="50" width="70" height="420" rx="6" fill="#e8e8f8" stroke="#4a4a9a" />
<text transform="translate(840,260) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#22225a">Integration Layer: APIs, events, EDI, iPaaS</text>
<rect x="890" y="50" width="70" height="420" rx="6" fill="#e6f2f4" stroke="#1f6f7a" />
<text transform="translate(930,260) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0f3f46">Data and Analytics Platform: lakehouse, CDC, BI, ML</text>
<line x1="780" y1="88" x2="800" y2="88" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="780" y1="174" x2="800" y2="174" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="780" y1="260" x2="800" y2="260" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="780" y1="346" x2="800" y2="346" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="780" y1="432" x2="800" y2="432" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<line x1="870" y1="260" x2="890" y2="260" stroke="#444444" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="20" y="500" font-family="Arial, sans-serif" font-size="12" fill="#222222">Plans and orders flow downward from layers 2 and 3 to execution. Confirmations, events and sensor data flow upward.</text>
<text x="20" y="520" font-family="Arial, sans-serif" font-size="12" fill="#222222">Layer 1 connects this landscape to the landscapes of suppliers, carriers and customers in other tiers.</text>
<text x="20" y="540" font-family="Arial, sans-serif" font-size="12" fill="#222222">IT and OT zones should be segmented, with controlled conduits between layer 4 and layer 5.</text>
</svg>

### Core System Categories

| Category | Primary purpose | Key data owned | Typical integrations | Illustrative vendor examples |
| --- | --- | --- | --- | --- |
| ERP | Financials, procurement, inventory valuation, production orders, sales orders | POs, sales orders, inventory valuation, general ledger | Nearly all systems | SAP S/4HANA, Oracle Fusion Cloud, Microsoft Dynamics 365, Infor |
| PLM | Product definition, engineering BOM, change control | Item design data, EBOM, revisions, documents | ERP, MES, MDM | Siemens Teamcenter, PTC Windchill, Dassault ENOVIA |
| MDM | Governed master data and golden records | Item, supplier, customer, location masters | ERP, PLM, WMS, TMS, analytics | Informatica, Reltio, Stibo Systems, Profisee |
| Demand and supply planning (APS, S&OP/IBP) | Forecast, balance supply and demand, constrained planning | Forecasts, plans, scenarios | ERP, WMS, B2B | Kinaxis, o9, Blue Yonder, SAP IBP |
| Procurement and supplier management (SRM, P2P, CLM) | Sourcing, contracts, supplier onboarding, performance | Contracts, supplier qualification, scorecards | ERP, MDM, B2B | SAP Ariba, Coupa, Jaggaer |
| Order management (OMS) | Capture, promise and orchestrate customer orders | Order lifecycle, available-to-promise views | ERP, WMS, TMS, e-commerce | Manhattan Active Omni, IBM Sterling OMS |
| WMS | Receiving, putaway, picking, packing, inventory by bin | Bin-level inventory, tasks, waves | ERP, TMS, automation | Manhattan Associates, Blue Yonder, SAP EWM |
| TMS | Load planning, carrier selection, freight execution and settlement | Shipments, loads, rates, freight invoices | ERP, WMS, carriers, visibility | Oracle Transportation Management, SAP TM, Descartes |
| MES / MOM | Shop-floor execution, genealogy, quality, OEE | Work-in-process, machine states, lot genealogy | ERP, SCADA, PLM | Siemens Opcenter, AVEVA, Dassault DELMIA Apriso |
| Visibility and control tower | Track shipments and inventory across partners, raise exceptions | Milestone events, ETAs, alerts | TMS, carriers, B2B, ERP | project44, FourKites |
| B2B / EDI network | Exchange standard documents with partners | Message logs, partner profiles | ERP, WMS, TMS | OpenText, SPS Commerce, Cleo, IBM Sterling B2B |
| Supplier risk management | Monitor financial, geopolitical, ESG and cyber risk | Risk scores, alerts, supplier relationship maps | MDM, SRM, news feeds | Specialist vendors and analytics suites |
| Trade compliance (GTM) | Customs, classification, restricted party screening | HS codes, licenses, declarations | ERP, TMS | SAP GTM, Descartes, Oracle GTM |
| Quality management (QMS) | Inspections, nonconformances, corrective actions, audits | Quality records, certificates | ERP, MES, supplier portal | Domain-specific vendors |
| Maintenance (EAM / CMMS) | Asset health, preventive maintenance | Assets, work orders, spares | ERP, MES, IoT | IBM Maximo, SAP PM, Infor EAM |

Vendor names are illustrative, not endorsements. Product scope and ownership change, so verify against current vendor documentation.

#### ERP and Material Requirements Planning

ERP is typically the transactional backbone. Its planning engine, **material requirements planning (MRP)**, converts independent demand into time-phased requirements for dependent items. For each period $t$:

$$NR_t = \max\bigl(0,\; GR_t + SS - POH_{t-1} - SR_t\bigr)$$

where $GR_t$ is gross requirements, $SS$ is safety stock, $POH_{t-1}$ is projected on-hand from the prior period, $SR_t$ is scheduled receipts, and $NR_t$ is net requirements. A planned order receipt is sized from $NR_t$ by the lot-sizing rule. The planned order release is offset earlier by the item's lead time:

$$t_{release} = t_{receipt} - LT$$

In a tiered chain, ERP planning outputs (planned orders, forecasts, schedules) become the demand signal sent to suppliers, which links the landscape to partner collaboration.

#### Advanced Planning and S&OP/IBP

APS and IBP platforms add capabilities that ERP planning typically lacks: finite-capacity and constraint-based optimization, multi-echelon inventory optimization, scenario simulation and consensus demand planning. Their typical relationship with ERP is that the planning system **reads** master data, inventory and open orders from ERP and **writes back** planned or confirmed orders. Planning engines are only as good as the master data they read, particularly lead times, lot sizes and BOMs.

#### Execution Systems

- **WMS** owns bin-level inventory. ERP usually keeps only a plant and storage-location balance, so reconciling the two is a recurring task.
- **TMS** plans loads and selects carriers using rates and lane data, then publishes shipment milestones.
- **MES** executes production orders released from ERP and reports confirmations, scrap, genealogy and machine states.
- **OMS** orchestrates fulfillment by deciding which node ships each order line.

### Planning Horizons and System Mapping

| Horizon | Decisions | Typical time bucket | Systems |
| --- | --- | --- | --- |
| Strategic | Network design, make-or-buy, supplier base | Years | Network design and simulation tools, digital twin |
| Tactical | S&OP, capacity and sourcing plans | Months | S&OP/IBP, demand planning |
| Operational | Master scheduling, MRP, distribution requirements planning | Weeks to days | ERP, APS |
| Execution | Picking, loading, production dispatching | Hours to minutes | WMS, TMS, MES |
| Real-time control | Machine and conveyor control | Seconds or less | SCADA, PLC, warehouse control systems |

```mermaid
flowchart LR
    A[Strategic network design] --> B[S and OP or IBP monthly cycle]
    B --> C[Master scheduling weekly]
    C --> D[MRP and DRP daily]
    D --> E[Execution in WMS TMS and MES]
    E -->|actuals and exceptions| D
    D -->|capacity and constraint feedback| C
    C -->|feasibility feedback| B
```

### Process-to-System Mapping

The SCOR model from ASCM organizes supply chain processes. The classic version uses Plan, Source, Make, Deliver, Return and Enable. The SCOR Digital Standard restructures these into Orchestrate, Plan, Order, Source, Transform, Fulfill and Return. The table maps the classic process families to system categories.

| SCOR process | Example activities | Primary systems |
| --- | --- | --- |
| Plan | Forecasting, S&OP, supply planning | Demand planning, APS, IBP |
| Source | Sourcing, PO issue, receiving, supplier payment | SRM, ERP, B2B, WMS, supplier portal |
| Make | Production scheduling, execution, quality | ERP, MES, QMS, EAM |
| Deliver | Order capture, warehousing, transport, delivery | OMS, WMS, TMS, visibility |
| Return | Returns authorization, reverse logistics, disposition | OMS, ERP, WMS, returns management |
| Enable | Master data, performance, risk, compliance | MDM, analytics, risk and compliance tools |

#### Procure-to-Pay Across Systems and Tiers

```mermaid
sequenceDiagram
    participant Plan as Planning System
    participant ERP as Buyer ERP
    participant B2B as B2B Gateway
    participant Sup as Supplier ERP
    participant Vis as Visibility Platform
    participant WMS as Buyer WMS
    Plan->>ERP: Planned order release
    ERP->>B2B: Purchase order
    B2B->>Sup: PO via EDI or API
    Sup-->>B2B: PO acknowledgment
    B2B-->>ERP: Confirmed dates and quantities
    Sup->>B2B: Advance ship notice
    B2B->>Vis: Shipment milestones
    Vis-->>ERP: Updated ETA
    ERP->>WMS: Expected receipt
    WMS->>ERP: Goods receipt confirmation
    Sup->>B2B: Invoice
    B2B->>ERP: Invoice for three-way match
```

The **three-way match** compares the purchase order, the goods receipt and the supplier invoice before payment is released.

### Data Ownership and Systems of Record

Each business entity needs a clearly designated **system of record (SoR)**, the authoritative source for that entity or attribute group. Other systems are consumers or maintain replicated copies. Ownership may be split by attribute: a single item record can have engineering attributes owned by PLM and planning attributes owned by ERP.

| Entity | Typical system of record | Notes |
| --- | --- | --- |
| Item (engineering attributes) | PLM | Revision and change control |
| Item (planning and commercial attributes) | ERP or MDM | Lead times, lot sizes, costing |
| Engineering BOM | PLM | Design intent |
| Manufacturing BOM | ERP or MES | Derived from EBOM and process |
| Supplier legal and financial data | MDM or ERP | Tax, bank, legal identifiers |
| Supplier qualification and performance | SRM or supplier management platform | Certifications, scorecards |
| Customer master | CRM, MDM or ERP | Depends on operating model |
| Location (plant, DC) | MDM or ERP | Bin-level structure in WMS |
| Price and contract | ERP or CLM | Effective-dated |
| Financial inventory balance | ERP | Valuation |
| Physical inventory by bin | WMS | Operational truth for stock |
| Work-in-process | MES | Real-time state |
| Purchase order | ERP or P2P platform | Single owner per PO |
| Shipment and load | TMS | Tracking events enrich from visibility platform |
| Forecast and plan | APS or IBP | Consensus versions |
| Customer order | OMS or ERP | Orchestration state in OMS |

**Governance practices**

- Maintain a **canonical data model** (a vendor-neutral shared schema) at the integration layer so each system maps to one model instead of to every other system.
- Define **survivorship and conflict rules** for replicated attributes, such as "latest timestamp wins" or "source rank wins".
- Use stable cross-system identifiers (item number, GLN for locations, DUNS or LEI for legal entities) rather than system-generated keys in messages.
- Publish a **data contract** for each interface: schema, semantics, latency, error handling and owner.

### Integration Architecture

#### Integration Patterns

| Pattern | Description | Strengths | Weaknesses | Typical supply chain use |
| --- | --- | --- | --- | --- |
| Point-to-point | Direct interface per system pair | Fast to build for one link | Interface count grows quadratically, brittle | Small landscapes, legacy links |
| Hub-and-spoke / ESB | Central broker routes and transforms messages | Reuse, central monitoring | Hub can become a bottleneck and a heavy dependency | Enterprise application integration |
| iPaaS | Cloud-hosted integration platform with connectors | Faster delivery, SaaS connectors | Platform lock-in, usage-based cost | SaaS and hybrid landscapes |
| API-led | Layered system, process and experience APIs | Reusable, governed, partner-friendly | Needs API governance and lifecycle management | Partner and portal integration |
| Event-driven | Producers publish events to a broker, consumers subscribe | Decoupling, near-real-time, replayable | Eventual consistency, ordering and idempotency challenges | Inventory changes, shipment milestones |
| File / batch (SFTP) | Scheduled file exchange | Simple, universal | High latency, weak error semantics | Legacy partners, bulk loads |
| B2B / EDI over VAN, AS2 or SFTP | Standard business documents via secure channels | Industry standards, partner reach | Mapping effort per partner, rigid formats | Orders, ship notices, invoices |
| Change data capture (CDC) | Stream database changes to downstream stores | Low impact on sources, near-real-time | Technical schema coupling | Feeding analytics platforms |
| Data virtualization | Query across sources without copying | No replication | Performance and source load risk | Exploratory and cross-system reporting |

For $n$ systems, direct pairwise connectivity needs up to

$$P = \frac{n(n-1)}{2}$$

undirected connections, while a hub needs only $n$ connections. For $n = 12$, that is 66 versus 12. Each point-to-point connection often carries its own mapping, monitoring and testing burden, and in practice many connections are directional, which increases the count further.

#### Latency Classes and Fit

| Class | Typical latency | Suited to | Example |
| --- | --- | --- | --- |
| Real-time | Sub-second to seconds | Shop-floor control, ATP checks, tracking events | Machine state to MES |
| Near-real-time | Seconds to minutes | Inventory movements, shipment milestones | Goods receipt event to ERP |
| Batch | Hours to daily | Forecast loads, financial postings, master data sync | Nightly plan upload |

Choose the least demanding latency class that meets the business need. Real-time interfaces cost more to build, operate and secure.

#### Common EDI and Messaging Standards

| Standard | Family | Examples of messages | Notes |
| --- | --- | --- | --- |
| ANSI X12 | EDI | 850 Purchase Order, 855 PO Acknowledgment, 856 Advance Ship Notice, 810 Invoice, 830 Planning Schedule, 862 Shipping Schedule, 846 Inventory Advice, 214 Carrier Shipment Status, 204 Load Tender, 990 Tender Response, 940/945 Warehouse Order and Advice | Dominant in North America |
| UN/EDIFACT | EDI | ORDERS, ORDRSP, DESADV, INVOIC, DELFOR, DELJIT, IFTMIN, IFTSTA, INVRPT | International standard, common in Europe |
| GS1 standards | Identification, EDI and events | GTIN, GLN, SSCC, EPCIS events, GS1 XML | Product, location and logistic unit identification and event capture |
| RosettaNet, OAGIS, cXML, PEPPOL | XML and e-business | Partner interface processes, business object documents, punchout catalogs, e-invoicing | Vary by industry and region |

#### Reliability Patterns

- **Idempotency**: every message or API call carries a unique key so a retry does not duplicate a PO or goods receipt.
- **Transactional outbox**: write the business change and the outgoing event in the same database transaction, then publish from the outbox, which avoids lost or phantom events.
- **Dead-letter queue**: messages that fail repeatedly are parked for investigation rather than blocking the stream.
- **Saga / compensating actions**: multi-system business transactions use a sequence of local transactions with defined compensations instead of distributed locks.
- **Schema versioning**: evolve message schemas with backward-compatible changes and explicit version numbers.

Illustrative event in CloudEvents style, published when a warehouse posts a goods receipt:

```json
{
  "specversion": "1.0",
  "id": "evt-20261107-000184",
  "source": "urn:system:wms:plt-mnl",
  "type": "com.example.scm.goodsreceipt.posted",
  "time": "2026-11-07T10:15:30Z",
  "datacontenttype": "application/json",
  "data": {
    "poNumber": "4500012345",
    "poLine": 10,
    "itemNumber": "SPK-01",
    "receivedQty": 7344,
    "uom": "EA",
    "locationCode": "PLT-MNL",
    "lotNumber": "L-2026-1107-A",
    "asnReference": "ASN-98812"
  }
}
```

Illustrative idempotent API call to create a purchase order:

```text
POST /v1/purchase-orders
Idempotency-Key: 7b1f0c52-3f0e-4d7a-9b8a-5f2f6f1d9a10
Content-Type: application/json

{
  "supplierSiteCode": "WW-01",
  "destinationLocationCode": "PLT-MNL",
  "lines": [ { "itemNumber": "WHL-A", "quantity": 200, "uom": "EA", "requestedDate": "2026-11-30" } ]
}
```

### Inter-Enterprise Connectivity in Tiered Supply Chains

#### Connectivity Mechanisms

| Mechanism | Description | Best fit | Limitations |
| --- | --- | --- | --- |
| Direct EDI (AS2, SFTP) | Bilateral document exchange | Large trading partners with EDI capability | Per-partner mapping and onboarding effort |
| VAN or B2B network | Intermediary routes and translates documents | Many partners with varied formats | Fees, dependency on the network operator |
| Direct APIs | Real-time request and response or webhook | Digitally mature partners | Needs both sides to build and maintain interfaces |
| Web portal / web EDI | Partner keys in or uploads data through a web form | Small suppliers without ERP integration | Manual effort, data quality risk |
| Visibility platform | Aggregates carrier, supplier and sensor events across parties | Multi-tier tracking and exception management | Depends on partner data availability and quality |
| Industry data ecosystems | Federated, sovereignty-preserving data exchange between companies (for example, automotive initiatives such as Catena-X) | Regulated or collaborative industry ecosystems | Maturity and adoption vary by industry [Inference] |

#### Tier Heterogeneity

Landscape maturity typically declines with depth in the supply network. The following pattern is common but varies by industry and region [Inference].

| Tier | Typical landscape [Inference] | Typical connectivity | Data-sharing gaps |
| --- | --- | --- | --- |
| Focal company | Full ERP, planning, execution, analytics | EDI, APIs, portals | Limited sub-tier visibility |
| Tier 1 | ERP plus some planning and MES | EDI or API with focal company | Often hold own supplier data privately |
| Tier 2 | ERP or accounting package, spreadsheets for planning | EDI via network, web portals, email | Late or partial data on inventory and capacity |
| Tier 3 and below | Accounting software, spreadsheets, paper | Email, phone, occasional portal | Little structured data, sub-tier relationships often undeclared |

Architecture should therefore support multiple connectivity tiers at once (full API, EDI, portal, manual upload) rather than assuming uniform digital capability.

#### Information Distortion and the Bullwhip Effect

When each tier forecasts from the orders of the tier below instead of from end-customer demand, order variance amplifies upstream. For a single stage using an order-up-to policy with a moving average of $p$ demand observations and replenishment lead time $L$, the lower bound on the ratio of order variance to demand variance is

$$\frac{Var(q)}{Var(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

and for $k$ stages that each forecast from the stage below, the bound compounds as a product of the per-stage terms. This result comes from a stylized model with independent, identically distributed demand and specific policy assumptions, so real-world amplification differs. The practical implication for landscape design is that sharing consumption signals (point-of-sale data, planning schedules, inventory positions) across tiers reduces distortion.

For $L = 2$ and $p = 5$, one stage gives $1 + 0.8 + 0.32 = 2.12$, and three stages compound to about $2.12^3 \approx 9.53$.

### Data and Analytics Platform

A supply chain analytics platform consolidates data from the operational landscape for reporting, forecasting, risk analysis and optimization.

**Typical flow**

1. **Ingest**: CDC streams, event subscriptions, API pulls, file drops from partners.
2. **Land and refine**: raw zone, cleansed and conformed zone, then curated business zone (often called a medallion pattern).
3. **Model**: conformed dimensions (item, location, supplier, calendar) and fact tables (inventory snapshots, shipments, orders, receipts).
4. **Serve**: semantic layer, dashboards, planning inputs, machine learning features, partner data products.
5. **Govern**: lineage, quality rules, access policies, retention.

**Use cases**: inventory and service-level analytics, supplier performance, lead-time variability analysis, control tower exception detection, disruption simulation, digital twin calibration.

Reconciliation across systems is a standard recurring analytic. The example below compares ERP plant-level stock with WMS available stock. Table and column names are illustrative.

```sql
WITH erp AS (
  SELECT item_number, plant_code, SUM(unrestricted_qty) AS erp_qty
  FROM erp_inventory
  GROUP BY item_number, plant_code
),
wms AS (
  SELECT item_number, plant_code, SUM(on_hand_qty) AS wms_qty
  FROM wms_inventory
  WHERE status = 'AVAILABLE'
  GROUP BY item_number, plant_code
)
SELECT COALESCE(erp.item_number, wms.item_number) AS item_number,
       COALESCE(erp.plant_code,  wms.plant_code)  AS plant_code,
       COALESCE(erp.erp_qty, 0)                   AS erp_qty,
       COALESCE(wms.wms_qty, 0)                   AS wms_qty,
       COALESCE(erp.erp_qty, 0) - COALESCE(wms.wms_qty, 0) AS variance
FROM erp
FULL OUTER JOIN wms
  ON erp.item_number = wms.item_number
 AND erp.plant_code  = wms.plant_code
WHERE COALESCE(erp.erp_qty, 0) <> COALESCE(wms.wms_qty, 0)
ORDER BY ABS(COALESCE(erp.erp_qty, 0) - COALESCE(wms.wms_qty, 0)) DESC;
```

### Non-Functional Architecture Considerations

#### Availability of Chained Systems

When a business process depends serially on several systems, end-to-end availability is the product of component availabilities:

$$A_{chain} = \prod_{i=1}^{m} A_i$$

Three systems at 99.9% each give $0.999^3 \approx 0.997$, roughly 26 hours of expected downtime per year. Asynchronous, queue-based integration lets upstream systems keep working while a downstream system is unavailable, which is one reason event-driven designs are used for resilience.

#### Other Quality Attributes

| Attribute | Considerations |
| --- | --- |
| Resilience and recovery | Define recovery point and recovery time objectives per system and per interface, and test failover |
| Scalability | Peak events such as seasonal order surges and EDI batch arrival, scan and sensor event volume |
| Security | Identity federation and single sign-on, API authentication and authorization, partner onboarding controls, encryption in transit and at rest |
| IT and OT security | Segment plant networks into zones with controlled conduits, as described in the IEC 62443 series for industrial automation security |
| Compliance | Financial controls, data protection laws, customs and trade rules, product traceability regulations (requirements vary by industry and jurisdiction) |
| Data residency | Where partner and personal data may be stored and processed |
| Observability | End-to-end tracing and business-level monitoring (for example, orders stuck between systems), not only technical health checks |
| Cost model | Licensing, usage-based fees, integration run costs, partner onboarding cost |

### Deployment Models and Trends

| Model | Description | Considerations |
| --- | --- | --- |
| On-premises | Customer-hosted | Control and customization, higher operational burden |
| Hosted / private cloud | Vendor or provider operates a dedicated instance | Fewer infrastructure tasks, upgrade cadence still customer-managed |
| SaaS | Multi-tenant vendor-operated service | Faster updates, constrained customization, integration via vendor APIs |
| Hybrid | Mix of the above | Common during migration, adds integration complexity |
| Two-tier ERP | Corporate ERP at headquarters with lighter ERP at subsidiaries or plants | Balances standardization and local needs, requires consolidation interfaces |
| Composable architecture | Best-of-breed services connected by APIs and events | Flexibility, higher integration and governance demand |

**Emerging directions** (adoption and maturity vary by organization [Inference]):

- Event streaming as an integration backbone for inventory and shipment events.
- Digital twins that combine planning data with live execution data for scenario analysis.
- Machine learning for demand sensing, lead-time prediction and anomaly detection, with generative AI assistants layered on planning and procurement workflows.
- IoT and edge computing for condition monitoring and real-time asset tracking.
- Distributed ledger pilots for provenance and multi-party records, where adoption has been selective.

### Landscape Assessment and Rationalization

#### Application and Interface Inventory

A maintained registry is the foundation for governance. A minimal relational design:

```sql
CREATE TABLE application (
  app_id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  app_name          TEXT NOT NULL UNIQUE,
  category          TEXT NOT NULL,          -- ERP, WMS, TMS, MES, APS, MDM, ...
  hosting_model     TEXT NOT NULL,          -- ON_PREM, HOSTED, SAAS
  business_owner    TEXT,
  technical_owner   TEXT,
  lifecycle_status  TEXT NOT NULL,          -- PLAN, ACTIVE, SUNSET, RETIRED
  go_live_date      DATE,
  vendor_support_end DATE
);

CREATE TABLE interface (
  interface_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  source_app_id     BIGINT NOT NULL REFERENCES application,
  target_app_id     BIGINT NOT NULL REFERENCES application,
  pattern           TEXT NOT NULL,          -- API, EVENT, EDI, FILE, DB_LINK
  latency_class     TEXT NOT NULL,          -- REAL_TIME, NEAR_REAL_TIME, BATCH
  business_object   TEXT NOT NULL,          -- PO, ASN, INVENTORY, ITEM, ...
  data_owner        TEXT,
  criticality       TEXT,
  CHECK (source_app_id <> target_app_id)
);

CREATE TABLE entity_ownership (
  entity_name       TEXT NOT NULL,
  attribute_group   TEXT NOT NULL,
  system_of_record  BIGINT NOT NULL REFERENCES application,
  PRIMARY KEY (entity_name, attribute_group)
);
```

#### TIME Model for Portfolio Decisions

| Disposition | Meaning | Typical trigger |
| --- | --- | --- |
| Tolerate | Keep with minimal investment | Adequate value, low risk |
| Invest | Enhance or expand | High business value, good technical fit |
| Migrate | Move to a new platform | High value but poor technical fit or end of support |
| Eliminate | Retire | Low value or duplicated capability |

A weighted score supports comparison:

$$S = \sum_{j} w_j \, s_j, \qquad \sum_j w_j = 1$$

For example, with weights of 0.4 (business value), 0.3 (technical fit), 0.2 (cost efficiency), 0.1 (risk posture, higher is better) and scores of 4, 2, 3, 5, the score is $0.4(4) + 0.3(2) + 0.2(3) + 0.1(5) = 3.3$. The scale and weights are organizational choices, not standards.

#### Migration Strategies

Rehost (move as-is), replatform (minor changes), refactor (re-architect), repurchase (replace with SaaS), retire, and retain. Choose per application, and plan interface cutover and master data migration as first-class workstreams.

### Worked Example

**Example**

A mid-size manufacturer, Meridian Cycles, runs 12 applications: ERP, PLM, MDM, APS, WMS, TMS, MES, OMS, supplier portal, B2B gateway, visibility platform and data lakehouse. The data below is illustrative.

#### Step 1: Interface Count

Direct connections between every pair would be $\frac{12 \times 11}{2} = 66$. A hub-based integration layer needs 12 connections. Meridian adopts an integration layer (API gateway plus event streaming plus an EDI translator) and a canonical data model.

#### Step 2: Time-Phased Requirement for One Component

Component `SPK-01`: starting on-hand 50, one scheduled receipt of 30 in week 2, lead time 2 weeks, safety stock 0, lot-for-lot sizing.

| Week | Gross requirement | Scheduled receipt | Projected on-hand (before planned receipts) | Net requirement | Planned receipt | Projected on-hand (end) | Planned release |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 20 | 0 | 30 | 0 | 0 | 30 | 40 |
| 2 | 40 | 30 | 20 | 0 | 0 | 20 | 0 |
| 3 | 60 | 0 | -40 | 40 | 40 | 0 | 80 |
| 4 | 0 | 0 | 0 | 0 | 0 | 0 | 0 |
| 5 | 80 | 0 | -80 | 80 | 80 | 0 | 0 |

Using $NR_t = \max(0, GR_t + SS - POH_{t-1} - SR_t)$: week 3 gives $\max(0, 60 + 0 - 20 - 0) = 40$ and week 5 gives $\max(0, 80 + 0 - 0 - 0) = 80$. With a 2-week lead time, the week 3 receipt is released in week 1 and the week 5 receipt in week 3.

#### Step 3: Order Flow Across Systems

1. The ERP planning run produces a planned order of 40 for week 1. It is converted to a purchase order.
2. The B2B gateway sends the PO to the supplier as an EDI 850 or an API call.
3. The supplier returns an acknowledgment (855) with confirmed dates.
4. The supplier sends an advance ship notice (856). The visibility platform tracks the shipment and updates the ETA in ERP.
5. The WMS posts the goods receipt and publishes the event shown earlier, and ERP updates the inventory balance.
6. The supplier invoice (810) arrives and ERP performs the three-way match before payment.

#### Step 4: Computation Check

```python
def p2p_pairs(n):
    return n * (n - 1) // 2

def bullwhip_lower_bound(L, p):
    return 1 + 2 * L / p + 2 * L ** 2 / p ** 2

for n in (6, 12, 20):
    print(n, p2p_pairs(n), n)

print(round(bullwhip_lower_bound(2, 5), 2))
print(round(bullwhip_lower_bound(2, 5) ** 3, 2))
```

**Output**

```text
6 15 6
12 66 12
20 190 20
2.12
9.53
```

Systems and ownership decisions for Meridian:

| Decision | Choice |
| --- | --- |
| Item planning attributes | ERP owns, MDM distributes |
| Engineering BOM | PLM owns, released to ERP as manufacturing BOM |
| Bin-level stock | WMS owns, daily reconciliation to ERP using the SQL pattern above |
| Shipment tracking | TMS owns plans, visibility platform enriches with carrier and supplier events |
| Partner onboarding | Large Tier 1 suppliers by EDI or API, smaller suppliers through the supplier portal |
| Analytics | CDC and event streams land in the lakehouse for inventory, supplier and lead-time analytics |

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Unclear system of record | Conflicting data and endless reconciliation | Document ownership per entity and attribute group |
| Point-to-point sprawl | Fragile, costly changes | Integration layer and canonical model |
| Real-time everywhere | High cost and complexity with little benefit | Match latency class to business need |
| Customized ERP core | Upgrade friction and lock-in | Keep the core standard, extend through APIs and side-by-side services |
| Ignoring partner capability differences | Low supplier adoption | Offer multiple connectivity options by tier |
| Weak master data governance | Planning and execution errors | Stewardship, data contracts, quality rules |
| IT and OT not segmented | Cyber risk reaching plant systems | Zoned architecture with controlled conduits |
| No interface monitoring at the business level | Silent failures such as orders stuck between systems | Business-event monitoring and alerting |
| Planning from order signals only | Bullwhip amplification | Share consumption and inventory signals across tiers |
| Undocumented landscape | Slow impact analysis, hidden dependencies | Maintain application and interface registry |

**Conclusion**

The enterprise systems landscape for supply chains is a layered portfolio of systems of record, execution, insight, collaboration, integration and control, joined by an integration layer and governed master data. Effective architectures assign a clear system of record to each entity, choose integration patterns by latency and coupling needs, and support heterogeneous partner connectivity across tiers. They also maintain an inventory of applications and interfaces so the landscape can be assessed and rationalized deliberately, not allowed to grow by accretion.

**Related Topics**

- Master data models for items, suppliers, locations and bills of materials
- API design and governance for supply chain partners
- Event-driven architecture and event streaming patterns
- EDI implementation and partner onboarding
- Control tower design and multi-tier visibility
- Data lakehouse design for supply chain analytics
- IT and OT security architecture (IEC 62443)
- ERP modernization and composable architecture strategies
- Digital twin architecture for supply chain simulation
- Data sharing agreements, data sovereignty and industry data ecosystems