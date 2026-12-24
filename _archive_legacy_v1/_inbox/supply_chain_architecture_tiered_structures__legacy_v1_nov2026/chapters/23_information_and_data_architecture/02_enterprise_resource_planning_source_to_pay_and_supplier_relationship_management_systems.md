## Enterprise Resource Planning, Source to Pay and Supplier Relationship Management Systems


### Scope and Purpose

Enterprise Resource Planning (ERP), Source to Pay (S2P) and Supplier Relationship Management (SRM) systems form the transactional and relational backbone of a company's supplier-facing information architecture. Together they answer three questions:

1. **What did we buy, from whom, at what price, and was it paid correctly?** This is the ERP's role as system of record for financial and logistics transactions.
2. **How do we find, select, contract and buy from suppliers efficiently and in compliance?** This is the S2P suite's role.
3. **How do we qualify, segment, monitor, develop and de-risk suppliers over their lifecycle?** This is the SRM's role.

In a tiered supply chain, a *tier* is a position relative to a focal company. Tier-1 suppliers sell directly to the focal company, Tier-2 suppliers sell to Tier-1 suppliers, and so on upstream toward raw materials. These three systems are natively strongest at Tier-1, where contractual and transactional relationships exist. Extending visibility to Tier-2 and beyond requires deliberate data architecture: relationship modeling, supplier collaboration networks and external data enrichment.

**Key Points**

- ERP is the system of record for financial and inventory transactions. S2P is the system of engagement for sourcing, contracting and purchasing. SRM is the system of insight and governance for the supplier base.
- Vendors package these differently. Some sell a single suite, and others sell best-of-breed S2P or SRM overlays that integrate with one or more ERPs.
- The supplier master (legal entity, site, bank, tax, hierarchy, certifications) is the most contested data object. A "golden record" strategy is a precondition for reliable spend analytics, risk scoring and tier mapping.
- Tier-2 and Tier-3 visibility generally does not come from ERP transactions. It comes from supplier-declared data, BOM-linked mapping, network data and third-party intelligence.

---

### Conceptual Foundations

#### Definitions

| Term | Definition | Primary Users |
| --- | --- | --- |
| **ERP** | Integrated suite of modules (finance, procurement, inventory, manufacturing, sales, HR) sharing a common data model and transaction ledger | Finance, procurement operations, planners, warehouse |
| **Source to Pay (S2P)** | End-to-end process and software spanning spend analysis, sourcing, contracting, requisitioning, ordering, receiving, invoicing and payment | Category managers, buyers, requesters, AP |
| **Source to Contract (S2C)** | The upstream half of S2P: spend analysis, sourcing events, negotiation and contract management | Category managers, legal |
| **Procure to Pay (P2P)** | The downstream half of S2P: requisition through payment | Requesters, buyers, AP |
| **Supplier Relationship Management (SRM)** | Discipline and tooling for supplier onboarding, segmentation, performance, risk, collaboration and development | Supplier managers, quality, risk, sustainability |
| **Supplier Information Management (SIM)** | The data-management core of SRM: onboarding, profile maintenance, document collection, validation | Supplier enablement, master data teams |
| **Supplier Lifecycle Management (SLM)** | Lifecycle view of supplier status from prospect through offboarding | Supplier managers |

#### Comparative Positioning

| Dimension | ERP | S2P Suite | SRM |
| --- | --- | --- | --- |
| Core purpose | Record and control transactions | Streamline and govern buying | Manage supplier value, performance and risk |
| Typical system of record for | GL postings, inventory, POs (financial commitments), vendor payment | Sourcing events, contracts, catalogs, approvals (in best-of-breed designs) | Supplier qualification status, scorecards, risk ratings, development plans |
| Data granularity | Transaction-level | Event, contract and document-level | Supplier and relationship-level |
| Time orientation | Real-time posting, periodic close | Cycle-driven (sourcing events, renewals) | Continuous monitoring and periodic review |
| Tier coverage | Tier-1 (vendors paid) | Tier-1 (plus prospects) | Tier-1 primarily, with extension to sub-tier through questionnaires and data feeds |
| External integration | EDI, APIs, banks | Supplier networks, punchout, e-invoicing | Risk data providers, certification bodies, supplier portals |

---

### Enterprise Resource Planning

#### ERP Modules Relevant to Supplier Management

| Module Area | Procurement-Relevant Capabilities | Typical Data Objects |
| --- | --- | --- |
| Financial accounting | General ledger, accounts payable (AP), accruals, tax, payment runs | Vendor ledger, open items, invoices, payments |
| Materials management or procurement | Requisitions, RFQs, POs, goods receipts, invoice verification, scheduling agreements | Material master, purchasing info record, source list, PO |
| Inventory and warehouse | Stock movements, quality inspection, valuation | Stock, batches, inspection lots |
| Production planning | MRP, BOMs, routings, demand-supply planning | BOM, planned orders, schedules |
| Quality management | Inspection plans, nonconformance, certificates | Quality notifications, certificates |
| Treasury and banking | Payment formats, bank reconciliation, cash forecasting | Bank accounts, payment files |

#### Core ERP Procurement Data Model

Using SAP's data model as a widely documented reference, key objects are:

| Object | Purpose | Example SAP Structures (version-dependent) |
| --- | --- | --- |
| Vendor or business partner master | Legal and commercial identity, payment terms, bank data | Vendor general data (`LFA1`), company-code data (`LFB1`), purchasing-org data (`LFM1`); in S/4HANA the business partner model (`BUT000`) with customer-vendor integration |
| Material master | Item definition, units, procurement type | `MARA` and plant-level extensions |
| Purchasing info record | Supplier-material price and lead-time relationship | `EINA`, `EINE` |
| Purchase requisition | Internal demand request | `EBAN` |
| Purchase order | Financial commitment to supplier | `EKKO` (header), `EKPO` (item), `EKBE` (history) |
| Invoice document | Supplier invoice verification | `RBKP` (header), `RSEG` (item) |
| Accounting document | Financial postings | `BKPF`, `BSEG` (or the universal journal in S/4HANA) |

Equivalent concepts exist in Oracle Fusion, Microsoft Dynamics 365, Infor and other ERPs under different names and schemas. Table names and structures vary by product and release.

#### What the ERP Does Well and Where It Stops

**Strengths**

- Transactional integrity: ACID-compliant postings, audit trails, period-end controls.
- Tight coupling of procurement with inventory valuation, MRP and finance.
- Enforced controls: budget checks, tolerance-based invoice blocks, authorization objects.

**Limits Relevant to Tiered Architectures**

- The vendor master represents entities that are *paid*. Sub-tier suppliers who never invoice the focal company do not exist in it.
- Native ERP supplier onboarding and sourcing functionality is typically thinner than specialized S2P or SRM tools. [Inference: this varies materially by vendor and release.]
- Relationship hierarchies (parent-child corporate structures, tier links) are often limited to simple reference fields.
- Performance analytics are usually built on top (BI or data warehouse) instead of being native to the transaction engine.

---

### Source to Pay

#### Process Flow

```mermaid
flowchart LR
    subgraph S2C["Source to Contract"]
        A["Spend analysis"] --> B["Category strategy"]
        B --> C["Sourcing event: RFI, RFP, RFQ, auction"]
        C --> D["Award and negotiation"]
        D --> E["Contract authoring and repository"]
    end
    subgraph P2P["Procure to Pay"]
        F["Catalog or punchout requisition"] --> G["Approval workflow"]
        G --> H["Purchase order"]
        H --> I["Goods receipt or service entry"]
        I --> J["Invoice capture"]
        J --> K["Three-way match"]
        K --> L["Payment"]
    end
    E --> F
    L --> M["Spend data and performance feedback"]
    M --> A
```

#### Stage-by-Stage Detail

| Stage | Description | Key Outputs | Typical System of Record |
| --- | --- | --- | --- |
| Spend analysis | Aggregate, cleanse and classify historical spend by supplier, category and business unit | Spend cube, addressable spend, savings opportunities | S2P analytics module or data warehouse |
| Category strategy | Define sourcing approach per category using market analysis and supplier positioning | Category plan, sourcing roadmap | S2P or collaboration tooling |
| Sourcing | Run RFI, RFP, RFQ or reverse auctions with qualified suppliers | Bids, scoring, award decision | S2P sourcing module |
| Contracting | Draft, negotiate, approve, sign and store contracts with clause libraries and obligation tracking | Executed contract, pricing schedule, obligations | Contract lifecycle management (CLM) module |
| Catalog and requisition | Employees buy from contracted catalogs, punchout sites or free-text forms | Requisition | S2P (frontend), ERP (budget) |
| Approval | Rules-based workflow by amount, category, cost center | Approved requisition | S2P or ERP workflow |
| Purchase order | Transmit commitment to supplier | PO | ERP (financial commitment), S2P (workflow and transmission) |
| Receiving | Confirm goods or service delivery | Goods receipt, service entry sheet | ERP |
| Invoicing | Receive invoices via e-invoicing, EDI, portal or OCR capture | Invoice object | S2P or AP automation, then ERP |
| Matching | Compare invoice to PO and receipt, then route exceptions | Matched or blocked invoice | ERP and S2P |
| Payment | Schedule and execute payment, capture discounts | Payment, remittance advice | ERP and bank |

#### Matching Logic

Three-way match compares the purchase order (PO), the goods receipt (GR) and the supplier invoice. Two-way match compares only PO and invoice, which is common for services or non-stock items.

Quantity condition per PO line:

$$Q_{inv} \le Q_{gr} - Q_{prev}$$

where $Q_{inv}$ is the invoiced quantity, $Q_{gr}$ is the cumulative goods-receipt quantity and $Q_{prev}$ is the quantity already invoiced on prior posted invoices.

Price condition with tolerance:

$$|P_{inv} - P_{po}| \le \max(\tau_{abs},\ \tau_{pct} \cdot P_{po})$$

where $\tau_{abs}$ is an absolute tolerance and $\tau_{pct}$ is a percentage tolerance configured per company or category.

**Example: Matching Outcomes**

A PO line is for 100 units at $50.00 (total $5,000). Goods receipt is 90 units. Price tolerance is 2%.

| Invoice | Qty | Unit Price | Result | Reason |
| --- | --- | --- | --- | --- |
| A | 100 | $50.00 | Blocked (quantity) | $100 > 90 - 0$ |
| B | 90 | $51.50 | Blocked (price) | Variance is $1.50, tolerance is $1.00 |
| C | 90 | $50.50 | Auto-approved | Variance $0.50 is within $1.00 |

#### Procurement Channels and Policies

- **Catalog buying:** pre-negotiated items and prices loaded into the S2P catalog. Contract compliance is enforced by design.
- **Punchout (cXML):** the buyer's S2P system opens the supplier's web store, the requester builds a cart, and the cart returns to the S2P system as a requisition.
- **Free-text or non-catalog requisition:** subject to stricter approvals.
- **Services and statements of work:** purchase orders with service entry or milestone confirmation.
- **Blanket orders and scheduling agreements:** release-based consumption against a contract or framework, common for direct materials.
- **"No PO, no pay" policy:** invoices without a valid PO are rejected or routed for retrospective approval. This is a primary lever for spend visibility.

#### Direct and Indirect Spend Differences

| Aspect | Direct (production) | Indirect (non-production) |
| --- | --- | --- |
| Planning driver | MRP, demand forecasts, schedules | Employee or department requests |
| ERP integration depth | Very high: BOM, inventory, scheduling | Moderate: cost center, GL account |
| Supplier collaboration | ASN, forecast sharing, VMI, quality data | Catalog, invoice, service confirmation |
| Tier visibility need | High: sub-tier components and materials | Lower, with exceptions such as labor, outsourced services |

---

### Supplier Relationship Management

#### Lifecycle Model

| Phase | Activities | Data Captured |
| --- | --- | --- |
| Identify | Market scanning, supplier discovery, RFI | Prospect profile, capabilities |
| Qualify and onboard | Registration, questionnaires, document collection, due diligence, approval | Legal identity, tax IDs, bank details, certificates, sanctions screening results |
| Contract and activate | Create vendor in ERP, load contracts and catalogs, enable network connection | ERP vendor number, contract link |
| Operate and monitor | Performance measurement, risk monitoring, issue resolution | KPIs, incidents, audits |
| Develop | Joint improvement plans, innovation workshops, capability building | Development plans, targets |
| Review and renew | Periodic requalification, contract renewal | Review outcomes |
| Offboard | Wind-down, data retention, access revocation | Termination records, exit checks |

#### Segmentation

Supplier segmentation allocates management effort proportionally to value and risk. The Kraljic portfolio model classifies purchased items (and by extension suppliers) on two axes, profit impact and supply risk:

| Quadrant | Profit Impact | Supply Risk | Typical Relationship Posture |
| --- | --- | --- | --- |
| Strategic | High | High | Partnership, joint planning, executive sponsorship |
| Leverage | High | Low | Competitive bidding, volume consolidation |
| Bottleneck | Low | High | Secure supply, buffer stock, qualify alternates |
| Non-critical | Low | Low | Automate and standardize, catalog buying |

#### Performance Management

A weighted scorecard computes a composite score $S_i$ for supplier $i$:

$$S_i = \sum_{j=1}^{m} w_j \cdot k_{ij}, \qquad \sum_{j=1}^{m} w_j = 1$$

where $k_{ij}$ is the normalized score (0 to 1) of KPI $j$ and $w_j$ is its weight.

On-time in-full (OTIF) rate:

$$\text{OTIF} = \frac{\text{order lines delivered on time and in full}}{\text{total order lines due in period}}$$

Common KPI families:

| Category | KPI Examples | Typical Data Source |
| --- | --- | --- |
| Delivery | OTIF, lead-time variance, ASN accuracy | ERP goods receipts, ASN |
| Quality | PPM defects, first-pass yield, corrective-action closure time | Quality management, inspection data |
| Cost | Price variance vs contract, total cost of ownership index | ERP, contracts |
| Responsiveness | RFQ response time, issue resolution time | S2P, SRM tickets |
| Compliance | Certificate validity, audit findings, ESG score | SRM, third-party providers |
| Innovation | Ideas submitted and implemented | SRM workflow |

#### Supplier Risk Management

Risk categories monitored through SRM include financial health, operational and capacity risk, geopolitical and country risk, cybersecurity, sanctions and regulatory exposure, and ESG and human-rights due diligence.

A basic exposure estimate for supplier $s$:

$$R_s = P_s \times I_s$$

where $P_s$ is the estimated probability of a disruption event over a horizon and $I_s$ is the estimated impact (for example revenue at risk). [Inference: probability estimates are typically judgment- or model-based and carry significant uncertainty; treat as a ranking aid rather than a precise forecast.]

Concentration risk within a category uses the Herfindahl-Hirschman Index (HHI):

$$HHI = \sum_{i=1}^{n} s_i^2$$

where $s_i$ is supplier $i$'s share of category spend in percent. For shares of 60, 25 and 15:

$$HHI = 60^2 + 25^2 + 15^2 = 3600 + 625 + 225 = 4450$$

A higher HHI indicates greater concentration. Threshold interpretations are conventions and vary by organization.

#### SRM and Tiered Visibility

SRM is where sub-tier information is typically captured. Common mechanisms:

| Mechanism | How Tier-2+ Data Is Obtained | Limitations |
| --- | --- | --- |
| Supplier questionnaires | Tier-1 suppliers declare their critical sub-suppliers and sites | Self-reported, varying completeness and freshness |
| BOM-linked mapping | Components in the focal company's BOM are mapped to supplier sites and, via supplier input, to their upstream sources | Labor-intensive, coverage concentrated on critical parts |
| Network-based visibility | Shared platforms where multiple tiers are connected | Requires sub-tier adoption |
| Third-party intelligence | Commercial providers infer relationships from trade, corporate and news data | Inferred links carry confidence levels and may be wrong or stale |
| Regulatory disclosures | Due-diligence or conflict-minerals reporting | Often limited to specific materials |

---

### Reference Architecture

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 620" width="960" height="620" font-family="Arial, Helvetica, sans-serif">
<title>ERP, S2P and SRM Reference Architecture (svg_diagram)</title>
<rect x="0" y="0" width="960" height="620" fill="#FFFFFF" />
<text x="20" y="30" font-size="18" font-weight="bold" fill="#111111">ERP, S2P and SRM Reference Architecture (svg_diagram)</text>
<rect x="20" y="50" width="640" height="70" rx="8" fill="#E8F1FB" stroke="#444444" />
<text x="34" y="74" font-size="14" font-weight="bold" fill="#111111">Engagement Layer</text>
<text x="34" y="96" font-size="12" fill="#111111">Buyer UI, mobile approvals, supplier portal, punchout storefronts, collaboration</text>
<rect x="20" y="132" width="640" height="80" rx="8" fill="#FDEFD9" stroke="#444444" />
<text x="34" y="156" font-size="14" font-weight="bold" fill="#111111">SRM / SIM</text>
<text x="34" y="178" font-size="12" fill="#111111">Onboarding, segmentation, scorecards, risk monitoring, CAPA, development plans</text>
<text x="34" y="196" font-size="12" fill="#111111">Tier relationship registry, sub-tier disclosure workflows</text>
<rect x="20" y="224" width="640" height="90" rx="8" fill="#E6F5E9" stroke="#444444" />
<text x="34" y="248" font-size="14" font-weight="bold" fill="#111111">Source-to-Pay Suite</text>
<text x="34" y="270" font-size="12" fill="#111111">Spend analysis, sourcing events, contract lifecycle management, catalogs</text>
<text x="34" y="288" font-size="12" fill="#111111">Requisition, approvals, PO transmission, invoice capture, e-invoicing, payments</text>
<rect x="20" y="326" width="640" height="70" rx="8" fill="#F3E8FA" stroke="#444444" />
<text x="34" y="350" font-size="14" font-weight="bold" fill="#111111">Integration Layer</text>
<text x="34" y="372" font-size="12" fill="#111111">APIs, iPaaS or middleware, EDI/cXML/Peppol gateways, event bus, file transfer</text>
<rect x="20" y="408" width="640" height="90" rx="8" fill="#FBE6E6" stroke="#444444" />
<text x="34" y="432" font-size="14" font-weight="bold" fill="#111111">ERP Core (System of Record)</text>
<text x="34" y="454" font-size="12" fill="#111111">Finance (GL, AP), procurement, inventory, manufacturing, planning (MRP)</text>
<text x="34" y="472" font-size="12" fill="#111111">Vendor master, material master, POs, goods receipts, invoice postings</text>
<rect x="20" y="510" width="640" height="80" rx="8" fill="#EEEEEE" stroke="#444444" />
<text x="34" y="534" font-size="14" font-weight="bold" fill="#111111">Data and Analytics Layer</text>
<text x="34" y="556" font-size="12" fill="#111111">Master data management (supplier golden record), data warehouse or lakehouse</text>
<text x="34" y="574" font-size="12" fill="#111111">Spend cube, KPI marts, supplier graph, lineage and data quality rules</text>
<line x1="662" y1="361" x2="698" y2="361" stroke="#333333" stroke-width="2" marker-start="url(#arr)" marker-end="url(#arr)" />
<rect x="700" y="50" width="240" height="540" rx="8" fill="#FFF8D6" stroke="#444444" />
<text x="712" y="72" font-size="14" font-weight="bold" fill="#111111">External Ecosystem</text>
<rect x="712" y="86" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="110" font-size="12" font-weight="bold" fill="#111111">Tier-1 Suppliers</text>
<text x="722" y="128" font-size="11" fill="#111111">Direct vendors, paid by ERP</text>
<rect x="712" y="160" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="184" font-size="12" font-weight="bold" fill="#111111">Tier-2 Suppliers</text>
<text x="722" y="202" font-size="11" fill="#111111">Supply Tier-1, mapped via SRM</text>
<rect x="712" y="234" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="258" font-size="12" font-weight="bold" fill="#111111">Tier-3 and Raw Materials</text>
<text x="722" y="276" font-size="11" fill="#111111">Sparse, inferred or declared</text>
<rect x="712" y="308" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="332" font-size="12" font-weight="bold" fill="#111111">Logistics and Customs</text>
<text x="722" y="350" font-size="11" fill="#111111">Carriers, forwarders, brokers</text>
<rect x="712" y="382" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="406" font-size="12" font-weight="bold" fill="#111111">Banks and Tax Authorities</text>
<text x="722" y="424" font-size="11" fill="#111111">Payments, e-invoicing clearance</text>
<rect x="712" y="456" width="216" height="62" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="480" font-size="12" font-weight="bold" fill="#111111">Risk and ESG Data Providers</text>
<text x="722" y="498" font-size="11" fill="#111111">Financial, sanctions, news feeds</text>
<rect x="712" y="530" width="216" height="48" rx="6" fill="#FFFFFF" stroke="#666666" />
<text x="722" y="552" font-size="12" font-weight="bold" fill="#111111">Supplier Networks</text>
<text x="722" y="568" font-size="11" fill="#111111">Multi-party collaboration hubs</text>
</svg>

#### Deployment Archetypes

| Archetype | Description | Advantages | Trade-offs |
| --- | --- | --- | --- |
| ERP-centric suite | ERP vendor's native procurement and supplier modules cover most S2P and SRM needs | Single data model, fewer integrations | Functional depth may lag specialized tools |
| ERP plus cloud S2P overlay | ERP handles finance and inventory. A cloud S2P platform handles sourcing, contracts, catalogs and invoicing, synchronized with the ERP | Strong user experience and supplier network, faster innovation | Integration and master data synchronization effort |
| Best-of-breed multi-tool | Separate tools for sourcing, CLM, P2P, SRM and risk | Maximum functional fit | Highest integration and governance burden |
| Multi-ERP federation | Several ERPs (from M&A or regional history) feed one S2P and analytics layer | Consolidated spend visibility without a full ERP replacement | Requires strong MDM and canonical data model |

Representative platforms (non-exhaustive; portfolios, branding and acquisitions change, so verify current offerings): SAP S/4HANA with SAP Business Network (which includes the former Ariba Network), Oracle Fusion Cloud procurement and supplier management, Microsoft Dynamics 365, Infor, Coupa, Jaggaer, Ivalua, GEP SMART and Zycus.

---

### Information and Data Architecture

#### Data Domains and System of Record

| Data Object | Authoritative System (typical) | Consumers | Notes |
| --- | --- | --- | --- |
| Supplier legal entity and site | MDM or SIM (golden record) | ERP, S2P, SRM, analytics | ERP vendor numbers are downstream identifiers |
| Supplier bank details | ERP or SIM with verified workflow | AP, treasury | High fraud sensitivity |
| Supplier qualification and risk status | SRM | S2P (sourcing eligibility), ERP (purchasing block) | Status drives blocks and approvals |
| Material and item master | ERP or PLM and MDM | S2P catalogs, planning | Direct spend depends on accurate item data |
| Contracts and pricing | CLM (S2P) with price conditions pushed to ERP | ERP, catalogs | Price and terms must remain synchronized |
| Purchase orders | ERP (commitment) or S2P (if S2P originates POs, then synchronized) | Suppliers, AP, planners | Single owner must be defined per design |
| Goods receipts | ERP | Matching, scorecards | Basis for delivery performance |
| Invoices and payments | ERP financials, S2P e-invoicing front end | Suppliers, auditors | Legal record retention applies |
| Scorecards and KPIs | SRM or analytics layer | Category managers | Computed from ERP and S2P facts |
| Tier relationships | SRM supplier graph | Risk, resilience, ESG analytics | Needs confidence and provenance attributes |

#### Supplier Identity and Cross-Reference

A single real-world supplier appears under many identifiers. A cross-reference (crosswalk) table maps them to one golden-record ID.

| Identifier | Scope | Purpose |
| --- | --- | --- |
| ERP vendor number | Per ERP instance and company code | Transaction posting |
| S2P supplier ID | S2P platform | Sourcing and contracts |
| Network ID | Supplier network | Electronic document exchange |
| Tax ID, VAT number | Jurisdiction | Compliance, duplicate detection |
| D-U-N-S Number | Commercial registry | Corporate hierarchy, risk data matching |
| LEI (Legal Entity Identifier) | Financial entities | Legal entity matching |
| Golden record ID | Enterprise MDM | Unifies all of the above |

**Entity Model**

```mermaid
erDiagram
    SUPPLIER_GROUP ||--o{ LEGAL_ENTITY : "owns"
    LEGAL_ENTITY ||--o{ SUPPLIER_SITE : "operates"
    SUPPLIER_SITE ||--o{ BANK_ACCOUNT : "has"
    SUPPLIER_SITE ||--o{ ITEM_SOURCE : "supplies"
    LEGAL_ENTITY ||--o{ SUPPLIER_RELATIONSHIP : "is customer in"
    LEGAL_ENTITY ||--o{ SUPPLIER_RELATIONSHIP : "is supplier in"
    LEGAL_ENTITY ||--o{ CERTIFICATION : "holds"
    LEGAL_ENTITY ||--o{ SCORECARD : "is evaluated by"
    LEGAL_ENTITY ||--o{ RISK_EVENT : "is exposed to"
    LEGAL_ENTITY ||--o{ CONTRACT : "is party to"
    CONTRACT ||--o{ CONTRACT_LINE : "contains"
    CONTRACT_LINE }o--|| ITEM_SOURCE : "prices"
    SUPPLIER_RELATIONSHIP {
        string customer_id
        string supplier_id
        int tier_level
        string commodity_code
        string evidence_source
        float confidence
        date valid_from
        date valid_to
    }
```

Design notes:

- **Legal entity versus site:** contracts and tax attach to the legal entity. Delivery, quality and risk (for example flooding or fire) attach to the site.
- **Tier is relative:** `tier_level` is derived by traversing from a chosen focal company. It should not be stored as an immutable property of the supplier, because the same entity can be Tier-1 for one product and Tier-3 for another.
- **Provenance and confidence:** tier links obtained from inference or third parties should carry an evidence source and confidence value so that downstream risk models can weight them.

**Example: Traversing Tiers with a Recursive Query (PostgreSQL syntax)**

```sql
WITH RECURSIVE tier_tree AS (
    SELECT r.supplier_id,
           1 AS tier,
           '>' || r.supplier_id || '>' AS path,
           r.commodity_code,
           r.confidence
    FROM supplier_relationship r
    WHERE r.customer_id = 'FOCAL-001'
      AND r.valid_to IS NULL
    UNION ALL
    SELECT r.supplier_id,
           t.tier + 1,
           t.path || r.supplier_id || '>',
           r.commodity_code,
           LEAST(t.confidence, r.confidence)
    FROM tier_tree t
    JOIN supplier_relationship r
      ON r.customer_id = t.supplier_id
     AND r.valid_to IS NULL
    WHERE t.tier < 4
      AND t.path NOT LIKE '%>' || r.supplier_id || '>%'
)
SELECT tier,
       COUNT(DISTINCT supplier_id) AS suppliers,
       ROUND(AVG(confidence)::numeric, 2) AS avg_confidence
FROM tier_tree
GROUP BY tier
ORDER BY tier;
```

**Output** (illustrative)

```text
 tier | suppliers | avg_confidence
------+-----------+----------------
    1 |       420 |           1.00
    2 |       965 |           0.74
    3 |       610 |           0.51
    4 |       180 |           0.38
```

The declining confidence and coverage at deeper tiers is typical, because direct contractual data gives way to declared or inferred data. Exact behavior depends on the data model, and recursive-query syntax varies across database engines.

**Visibility coverage ratio** at tier $n$:

$$V_n = \frac{|S_n^{mapped}|}{|S_n^{total}|}$$

where $|S_n^{total}|$ is usually unknown and must be estimated. [Inference: reported coverage values at deep tiers are generally estimates and should be labeled as such.]

#### Canonical Supplier Record

A canonical JSON representation used between MDM, SRM and S2P:

```json
{
  "goldenRecordId": "SUP-0001842",
  "legalName": "Northwind Precision Components GmbH",
  "status": "ACTIVE",
  "identifiers": {
    "taxId": "DE123456789",
    "duns": "123456789",
    "lei": null,
    "erpVendorIds": [
      { "system": "ERP-EU", "companyCode": "1000", "vendorNo": "0000104455" },
      { "system": "ERP-NA", "companyCode": "2000", "vendorNo": "0000398120" }
    ],
    "s2pSupplierId": "S2P-77412",
    "networkId": "AN-0099001"
  },
  "hierarchy": {
    "ultimateParentId": "SUP-0000311",
    "parentId": "SUP-0000311"
  },
  "sites": [
    {
      "siteId": "SITE-001",
      "country": "DE",
      "roles": ["MANUFACTURING", "REMIT_TO"],
      "bankAccounts": [
        { "ibanMasked": "DE89****************3000", "verified": true, "verifiedOn": "2026-09-14" }
      ]
    }
  ],
  "segmentation": { "kraljic": "STRATEGIC", "criticality": "A" },
  "riskProfile": {
    "financialScore": 62,
    "sanctionsScreen": "CLEAR",
    "lastAssessed": "2026-10-02"
  },
  "tierLinks": [
    {
      "supplierId": "SUP-0005520",
      "direction": "UPSTREAM",
      "commodity": "Bar stock, alloy steel",
      "evidence": "SUPPLIER_DECLARED",
      "confidence": 0.8
    }
  ]
}
```

#### Integration Patterns and Standards

| Pattern | Typical Use | Characteristics |
| --- | --- | --- |
| Real-time API (REST, OData, SOAP) | Vendor creation, PO status, budget checks | Low latency, requires robust error handling and idempotency |
| Event-driven messaging | Risk alerts, status changes, goods receipt events | Decoupled, scalable, requires schema governance |
| Batch or file transfer | Large catalog loads, historical spend, bank files | Simple, higher latency, reconciliation required |
| EDI via value-added network or AS2 | High-volume direct-material trading partners | Mature, standardized, mapping effort per partner |
| Supplier network (cXML, network-native) | PO, order confirmation, ASN, invoice exchange with many suppliers | Onboard once, many connections |
| Peppol (4-corner model) | Cross-border and government e-invoicing | Standardized document formats (UBL-based), access-point routing |

**Common Document Standards**

| Business Document | ANSI X12 | UN/EDIFACT | cXML |
| --- | --- | --- | --- |
| Purchase order | 850 | ORDERS | OrderRequest |
| PO change | 860 | ORDCHG | OrderRequest (update) |
| Order acknowledgment | 855 | ORDRSP | ConfirmationRequest |
| Advance ship notice | 856 | DESADV | ShipNoticeRequest |
| Invoice | 810 | INVOIC | InvoiceDetailRequest |
| Payment and remittance | 820 | REMADV | PaymentRemittanceRequest |
| Forecast or planning schedule | 830 | DELFOR | n/a (network-specific) |
| Functional acknowledgment | 997 | CONTRL | Status or acknowledgment response |

**Example: X12 850 Purchase Order (illustrative)**

```text
ISA*00*          *00*          *ZZ*BUYERID        *ZZ*SUPPLIERID     *261107*0930*U*00401*000000101*0*P*>~
GS*PO*BUYERID*SUPPLIERID*20261107*0930*101*X*004010~
ST*850*0001~
BEG*00*NE*PO-4500012345**20261107~
CUR*BY*USD~
REF*VR*SUP-001234~
DTM*002*20261120~
N1*BT*Acme Manufacturing*92*1000~
N1*ST*Acme Plant 01*92*P01~
PO1*1*500*EA*12.40**BP*PN-77881*VP*SUP-PART-9~
PID*F****Hydraulic fitting 3/8 inch~
CTT*1~
SE*11*0001~
GE*1*101~
IEA*1*000000101~
```

Segment qualifiers, envelope identifiers and mandatory elements vary by trading-partner implementation guide, so treat this as a structural illustration.

**Example: End-to-End Document Flow**

```mermaid
sequenceDiagram
    participant Req as Requester
    participant S2P as S2P Platform
    participant ERP as ERP
    participant SN as Supplier Network
    participant Sup as Supplier
    participant Bank as Bank
    Req->>S2P: Submit requisition from catalog
    S2P->>S2P: Budget check and approvals
    S2P->>ERP: Create purchase order commitment
    ERP-->>S2P: Return PO number
    S2P->>SN: Transmit PO via cXML, EDI 850 or API
    SN->>Sup: Deliver PO
    Sup->>SN: Order confirmation and ASN
    SN->>S2P: Forward confirmation and ASN
    Req->>ERP: Post goods receipt
    Sup->>SN: Submit e-invoice
    SN->>S2P: Forward invoice
    S2P->>ERP: Match against PO and goods receipt
    ERP->>Bank: Payment run and payment file
    Bank-->>Sup: Funds and remittance advice
```

**Example: Risk Event Payload for Event-Driven Integration**

```json
{
  "eventType": "supplier.risk.alert",
  "eventId": "evt-2026-11-07-00918",
  "occurredAt": "2026-11-07T04:12:00Z",
  "goldenRecordId": "SUP-0001842",
  "siteId": "SITE-001",
  "category": "FINANCIAL",
  "severity": "HIGH",
  "details": { "indicator": "credit_rating_downgrade", "previous": "B+", "current": "CCC" },
  "recommendedActions": ["REVIEW_OPEN_POS", "TRIGGER_CONTINGENCY_SOURCING"],
  "source": "THIRD_PARTY_RISK_FEED",
  "confidence": 0.85
}
```

A subscribing S2P workflow can place a soft hold on new sourcing awards, and the ERP can flag open purchase orders for planner review.

#### Master Data Governance and Quality

| Quality Dimension | Supplier Data Example | Control |
| --- | --- | --- |
| Completeness | Missing tax ID or remit-to address | Mandatory fields enforced by onboarding workflow |
| Uniqueness | Same supplier created twice | Fuzzy name matching plus tax ID, bank account and address matching |
| Validity | Malformed IBAN or VAT number | Format and checksum validation, registry lookups |
| Accuracy | Wrong bank account | Verification callback or bank-account validation service |
| Timeliness | Expired certificate | Expiry alerts, periodic recertification |
| Consistency | Different payment terms in ERP and S2P | Single source of truth with synchronized replication |

**Example: Duplicate Detection by Shared Bank Account**

```sql
SELECT b.bank_account_hash,
       COUNT(DISTINCT v.vendor_id)            AS vendor_count,
       STRING_AGG(v.vendor_name, ' | ')       AS vendor_names
FROM vendor_bank_account b
JOIN vendor v ON v.vendor_id = b.vendor_id
WHERE v.status = 'ACTIVE'
GROUP BY b.bank_account_hash
HAVING COUNT(DISTINCT v.vendor_id) > 1
ORDER BY vendor_count DESC;
```

Matching on bank account is a common duplicate-vendor and fraud-detection heuristic. Legitimate cases exist, such as shared service centers or factoring arrangements, so results require review.

#### Spend Analytics

A spend cube is a multi-dimensional fact table of purchasing amounts, with dimensions such as supplier (rolled up to ultimate parent), category taxonomy, business unit, cost center, geography and time. Common taxonomies include UNSPSC, eCl@ss and GS1 GPC, usually mapped to an internal category hierarchy.

```sql
SELECT c.category_l2,
       s.ultimate_parent_id,
       d.fiscal_period,
       SUM(f.amount_usd)          AS spend_usd,
       COUNT(DISTINCT f.po_id)    AS po_count
FROM fact_spend f
JOIN dim_supplier s ON s.supplier_key = f.supplier_key
JOIN dim_category c ON c.category_key = f.category_key
JOIN dim_date d     ON d.date_key     = f.date_key
GROUP BY c.category_l2, s.ultimate_parent_id, d.fiscal_period;
```

```sql
WITH cat_spend AS (
    SELECT category_code, supplier_parent_id, SUM(amount_usd) AS spend
    FROM fact_spend
    GROUP BY category_code, supplier_parent_id
),
tot AS (
    SELECT category_code, SUM(spend) AS total_spend
    FROM cat_spend
    GROUP BY category_code
)
SELECT c.category_code,
       SUM(POWER(100.0 * c.spend / t.total_spend, 2)) AS hhi
FROM cat_spend c
JOIN tot t USING (category_code)
GROUP BY c.category_code
ORDER BY hhi DESC;
```

Rolling spend up to ultimate parent matters because Tier-1 spend appears fragmented across subsidiaries, hiding concentration and negotiating leverage.

---

### Metrics and Quantitative Practice

| Metric | Formula | Interpretation |
| --- | --- | --- |
| Spend under management | $\dfrac{\text{spend through managed channels}}{\text{total addressable spend}}$ | Share of spend governed by contracts or sourcing strategy |
| PO compliance | $\dfrac{\text{invoice value with PO before invoice date}}{\text{total invoice value}}$ | Maturity of "no PO, no pay" |
| Catalog or contract compliance | $\dfrac{\text{spend on contracted items and prices}}{\text{spend in contracted categories}}$ | Maverick spend indicator |
| First-pass match rate | $\dfrac{\text{invoices matched without human touch}}{\text{invoices received}}$ | Invoice automation effectiveness |
| Touchless invoice rate | $\dfrac{\text{invoices processed with no manual intervention}}{\text{invoices received}}$ | Straight-through processing |
| Cost per invoice | $\dfrac{\text{AP operating cost}}{\text{invoices processed}}$ | Efficiency measure |
| Savings (price) | $(P_{base} - P_{new}) \times Q$ | Negotiated saving against baseline |
| Early-payment discount capture | $\dfrac{\text{discounts taken}}{\text{discounts available}}$ | Working-capital and treasury effectiveness |
| OTIF | See SRM section | Delivery reliability |
| Onboarding cycle time | Request date to approved date | Supplier enablement speed |
| Sub-tier visibility coverage | $V_n$ | Depth of tier mapping |

**Example: Savings Calculation**

Baseline price $12.00 per unit, new negotiated price $11.40, annual volume 500,000 units:

$$\text{Savings} = (12.00 - 11.40) \times 500000 = 300000$$

That is $300,000 annualized price reduction against baseline. Finance usually distinguishes *cost reduction* (a lower price paid against prior actuals) from *cost avoidance* (a smaller increase than market or supplier requested). The two should be tracked separately to avoid overstating results.

**Example: Supplier Scorecard Implementation (Python)**

```python
WEIGHTS = {"otif": 0.35, "quality": 0.30, "cost": 0.20, "responsiveness": 0.15}
assert abs(sum(WEIGHTS.values()) - 1.0) < 1e-9

BANDS = [(0.90, "Preferred"), (0.75, "Approved"), (0.0, "Watchlist")]

def composite(scores: dict) -> float:
    """scores: KPI name -> normalized value in [0, 1]."""
    return sum(WEIGHTS[k] * min(max(scores[k], 0.0), 1.0) for k in WEIGHTS)

def band(score: float) -> str:
    for threshold, label in BANDS:
        if score >= threshold:
            return label

supplier = {"otif": 0.92, "quality": 0.97, "cost": 0.85, "responsiveness": 0.80}
s = composite(supplier)
print(f"composite={s:.3f} band={band(s)}")
```

**Output**

```text
composite=0.903 band=Preferred
```

The calculation is $0.35(0.92) + 0.30(0.97) + 0.20(0.85) + 0.15(0.80) = 0.322 + 0.291 + 0.170 + 0.120 = 0.903$. Weights and band thresholds are organizational choices and should reflect the supplier's segment. A strategic supplier may weight innovation and risk more heavily, while a commodity supplier may weight cost and delivery.

---

### Worked Scenario: Multi-Tier Automotive Programme

A vehicle manufacturer (focal company) buys a braking subassembly from a Tier-1 supplier. The Tier-1 buys cast housings from a Tier-2 foundry, and the foundry buys alloy ingot from a Tier-3 smelter.

| Step | System | Action |
| --- | --- | --- |
| 1 | S2P (sourcing) | RFQ issued to pre-qualified Tier-1 candidates, with bids scored on cost, quality and risk |
| 2 | S2P (CLM) | Contract created with price schedule, quality clauses and a sub-tier disclosure obligation |
| 3 | SRM | Supplier onboarded, with questionnaire capturing critical Tier-2 sources and site locations |
| 4 | MDM and ERP | Golden record created. ERP vendor, purchasing info record and scheduling agreement established |
| 5 | ERP (MRP) | Planned orders generate release schedules, transmitted via EDI 830 or network equivalents |
| 6 | Supplier network | Supplier returns confirmations and ASNs, and ERP posts goods receipts |
| 7 | SRM and analytics | OTIF and PPM computed monthly. A scorecard feeds quarterly business reviews |
| 8 | SRM (risk) | Third-party feed flags financial distress at the Tier-2 foundry |
| 9 | SRM, ERP | Supplier graph traversal identifies affected Tier-1 part numbers and open schedules. Planners trigger contingency sourcing and safety-stock review |

Step 9 is only possible because the architecture stored the Tier-2 relationship at the part or commodity level with a validity period, and because the ERP part numbers are linked to supplier sites through the golden record.

---

### Security, Controls and Compliance

#### Key Internal Controls

| Control | Purpose | Typical Implementation |
| --- | --- | --- |
| Segregation of duties | Prevent one person from creating a vendor, approving an invoice and releasing payment | Role design in ERP and S2P, periodic access reviews |
| Bank detail change verification | Reduce payment diversion and fraud | Callback to known contact, dual approval, change logs |
| Vendor creation workflow | Ensure only vetted suppliers are payable | Onboarding approval in SIM before ERP creation |
| Purchase approval matrix | Enforce delegation of authority | Rule-based workflow by amount and category |
| Invoice tolerance management | Limit overpayment | Configured tolerances with exception routing |
| Sanctions and watchlist screening | Regulatory compliance | Screening at onboarding and continuously |
| Audit trail and retention | Support audit and legal obligations | Immutable logs, retention policies |

#### Regulatory and Standards Drivers

- **E-invoicing mandates:** several jurisdictions require clearance or structured electronic invoicing (for example via national platforms or Peppol). Requirements and timelines differ by country and change, so verify current rules per jurisdiction.
- **Financial reporting controls:** public companies typically align procure-to-pay controls with internal-control frameworks.
- **Supply chain due diligence laws:** legislation in several regions requires risk analysis and remediation across the supply chain, creating demand for sub-tier data capture in SRM. Scope and thresholds vary by law.
- **Data protection:** supplier contact and sole-proprietor data may be personal data, which requires lawful basis, retention limits and access control.
- **Cybersecurity:** supplier portals and API integrations expand the attack surface and need authentication, authorization, monitoring and third-party security assessment.

---

### Implementation Approach

#### Phased Roadmap

| Phase | Focus | Representative Deliverables |
| --- | --- | --- |
| 1. Foundation | Process baseline, data audit, governance | Spend baseline, supplier master cleanse, ownership model |
| 2. Core P2P | Catalog, requisition, PO, invoice automation | Catalog coverage, e-invoicing channel, matching rules |
| 3. Strategic sourcing and contracts | Sourcing events, CLM, contract-to-catalog | Repository, templates, price synchronization |
| 4. SRM | Onboarding, segmentation, scorecards, risk | Onboarding portal, scorecard cadence, risk alerts |
| 5. Extended visibility | Sub-tier mapping, network collaboration, analytics | Supplier graph, multi-tier dashboards, resilience playbooks |
| 6. Optimization | Automation, advanced analytics, continuous improvement | Touchless rates, predictive alerts |

#### Selection Criteria

- Fit with the ERP landscape: certified connectors, data model alignment and master data synchronization approach.
- Supplier network reach: overlap between the vendor's network and your own supplier base.
- Data model flexibility: ability to represent hierarchies, tier links and custom attributes.
- Openness: published APIs, event capabilities and bulk data export.
- Localization: tax, e-invoicing and language coverage for your operating countries.
- Total cost of ownership: licensing, integration, supplier enablement and change-management costs.

#### Data Migration and Cutover

1. Profile the legacy vendor data. Identify duplicates, inactive vendors and missing attributes.
2. Define the golden record schema and survivorship rules (which source wins per attribute).
3. Cleanse and enrich, then load to MDM or SIM first and to ERP and S2P second.
4. Reconcile counts and open items (open POs, open invoices, open contracts) between old and new systems.
5. Run parallel validation for at least one payment cycle before decommissioning legacy processes.

---

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating ERP vendor ID as the supplier identity | Fragmented spend and risk views across entities and instances | Golden record with crosswalk and ultimate-parent hierarchy |
| Duplicate ownership of POs between ERP and S2P | Out-of-sync commitments, reconciliation failures | Define a single originator and a synchronization contract |
| Contract prices not synchronized to ERP | Invoice blocks, maverick spend, supplier disputes | Automated price-condition publishing from CLM |
| Scorecards without data lineage | Disputes over KPI values, loss of supplier trust | Document KPI definitions, data sources and calculation rules |
| Tier mapping as a one-time project | Stale supply chain maps | Validity dates, refresh cadence, supplier attestation cycles |
| Over-weighting self-declared sub-tier data | False confidence in resilience posture | Confidence scoring and cross-validation with external data |
| Neglecting supplier enablement | Low adoption of portals and e-invoicing, so paper and email persist | Dedicated enablement program, tiered onboarding paths |
| Ignoring change management | Users bypass the system | Training, policy enforcement, executive sponsorship |

---

### Emerging Directions

- **AI-assisted procurement:** classification of spend, contract clause extraction, invoice coding and negotiation support. [Inference: adoption maturity and accuracy vary by use case, and human review remains standard practice for high-value decisions.]
- **Supplier graph analytics:** graph databases and network analysis for propagation of disruption across tiers, a natural extension of the recursive tier model above.
- **Composable and API-first architecture:** replacing monolithic suites with orchestrated services, requiring strong master data and event governance.
- **Continuous risk sensing:** streaming external signals into SRM, with automated workflows into S2P and ERP.
- **Sustainability and traceability data:** growing requirements for product-level and material-level provenance, increasing the importance of structured sub-tier data exchange.
- **Procurement orchestration layers:** tools that coordinate processes across multiple ERPs and S2P systems without replacing them. [Speculation: the market structure and naming in this area are still evolving.]

---

**Key Points**

- ERP records, S2P orchestrates, SRM governs. Clear system-of-record boundaries prevent duplicated or conflicting data.
- Supplier master data quality, including hierarchy, identifiers and bank verification, is the foundation for spend analytics, controls and risk.
- Three-way match, tolerance rules and "no PO, no pay" policies deliver both financial control and spend visibility.
- Tier-n visibility must be explicitly modeled with relationships, validity periods, evidence sources and confidence, because ERP transactions do not reveal sub-tier suppliers.
- Integration patterns (EDI, cXML, APIs, Peppol, events) should be chosen by volume, partner capability and latency needs.

**Conclusion**

ERP, S2P and SRM systems are complementary layers rather than substitutes. The ERP provides authoritative financial and operational transactions, the S2P suite makes buying faster, compliant and measurable, and the SRM layer converts supplier data into segmentation, performance management and risk insight. Extending these capabilities beyond Tier-1 requires a deliberate data architecture: a supplier golden record, a relationship graph with provenance and confidence, governed integration patterns, and continuous data refresh. Organizations that treat supplier data as a managed enterprise asset can move from reactive transaction processing to proactive, multi-tier supply chain management.

**Related Topics**

- Master Data Management for suppliers and materials
- Supplier segmentation and the Kraljic matrix in depth
- Contract Lifecycle Management and obligation tracking
- E-invoicing standards and country-specific clearance models
- EDI, cXML and Peppol implementation guides
- Multi-tier supply chain mapping and supplier graph databases
- Supplier risk scoring methodologies and early-warning indicators
- Spend classification taxonomies (UNSPSC, eCl@ss, GPC)
- Procurement analytics, data warehouses and KPI governance
- Segregation of duties and procure-to-pay fraud controls
- Supplier collaboration platforms and supplier networks
- Sustainability, due diligence and traceability data requirements