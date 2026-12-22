## Item, Supplier, Location and Bill of Materials Data Models


### Overview and Purpose

Four master data domains form the structural backbone of every supply chain information architecture. Each describes a different dimension of the network:

| Domain | Question it answers | Typical core entities |
| --- | --- | --- |
| **Item** | What is being made, bought, moved or sold? | Item, item revision, unit of measure, packaging level, item-location, identifier |
| **Supplier** | Who provides it, and under what terms? | Party, party role, supplier site, qualification, item-source, supplier relationship |
| **Location** | Where is it stored, transformed or transferred? | Location, location hierarchy, calendar, lane, capability |
| **Bill of Materials (BOM)** | What is it made of, in what quantities? | BOM header, BOM line, substitute, effectivity |

**Master data** is the slowly changing, shared reference information describing the business entities that transactions refer to. Transactional data (purchase orders, shipments, work orders) points to master data by key. In a **tiered supply structure**, the focal company (often called the OEM) buys from Tier 1 suppliers, who buy from Tier 2 suppliers, and so on. The BOM, supplier and location models must therefore represent relationships that cross organizational boundaries, not only structures inside one enterprise.

The four models are tightly coupled:

- A BOM line references an **item**.
- An item is sourced from a **supplier site**, which is a physical **location**.
- That item is stocked and planned at other **locations**.
- Each BOM may be valid only at specific locations.

Design flaws in one domain (for example, free-text supplier names on item records) propagate into planning, risk analysis, compliance reporting and visibility across tiers.

### Master Data Foundations

#### Data Classes

| Class | Description | Example | Change rate |
| --- | --- | --- | --- |
| Reference data | Controlled code lists | Country codes, UoM codes, incoterms | Very low |
| Master data | Core business entities | Item, supplier, location, BOM | Low to medium |
| Transactional data | Business events | PO line, ASN, work order | High |
| Derived data | Computed from the above | Cumulative lead time, supplier tier, where-used | Recomputed |

#### Key Strategy

- **Surrogate key** (system-generated, such as `item_id BIGINT`): stable, compact, used for joins and foreign keys.
- **Natural / business key** (such as `item_number`): human-readable, unique within a defined scope, shown in user interfaces.
- **Cross-reference identifiers**: external identifiers held in a separate table so one entity can have many identifiers (GTIN, manufacturer part number, supplier part number, customer part number).

#### Standard Identifiers

| Identifier | Applies to | Format (summary) | Issuer / standard |
| --- | --- | --- | --- |
| GTIN (8, 12, 13, 14 digits) | Trade item | Numeric with mod-10 check digit | GS1 |
| GLN | Location or legal entity | 13 digits with check digit | GS1 |
| SSCC | Logistic unit (pallet, shipment) | 18 digits | GS1 |
| DUNS number | Legal entity | 9 digits | Dun and Bradstreet |
| LEI | Legal entity | 20 alphanumeric characters | ISO 17442 |
| UN/LOCODE | Trade and transport location | 5 characters (2-letter country + 3-letter place) | UNECE |
| Country / currency / date | Reference data | ISO 3166-1 alpha-2, ISO 4217, ISO 8601 | ISO |
| HS code | Customs commodity | 6 digits internationally, longer nationally | World Customs Organization |

#### Temporal Modeling

Supply chain master data changes meaning over time (new revision, new lead time, supplier approval lapses). Two common patterns:

- **Effectivity columns** (`effective_from`, `effective_to`) on relationship and structure rows. These are mandatory for BOM lines and sourcing rules.
- **Slowly changing dimension Type 2 history** for descriptive attributes, where each change closes the old row and opens a new one.

### Domain Model Overview

The entity-relationship diagram below shows the integrated logical model. Attribute lists are abbreviated.

```mermaid
erDiagram
    PARTY ||--o{ PARTY_ROLE : plays
    PARTY ||--o{ SUPPLIER_SITE : operates
    LOCATION ||--o| SUPPLIER_SITE : "is physical site of"
    PARTY ||--o{ SUPPLIER_RELATIONSHIP : "buyer side"
    PARTY ||--o{ SUPPLIER_RELATIONSHIP : "supplier side"
    LOCATION ||--o{ LOCATION : "parent of"
    LOCATION ||--o{ LANE : origin
    LOCATION ||--o{ LANE : destination
    ITEM ||--o{ ITEM_REVISION : "has revisions"
    ITEM ||--o{ ITEM_UOM_CONVERSION : "converts via"
    ITEM ||--o{ ITEM_IDENTIFIER : "known as"
    ITEM ||--o{ ITEM_LOCATION : "planned at"
    LOCATION ||--o{ ITEM_LOCATION : "stocks"
    ITEM ||--o{ ITEM_SOURCE : "sourced via"
    SUPPLIER_SITE ||--o{ ITEM_SOURCE : "supplies"
    LOCATION ||--o{ ITEM_SOURCE : "ships to"
    ITEM ||--o{ BOM_HEADER : "is parent in"
    BOM_HEADER ||--|{ BOM_LINE : contains
    ITEM ||--o{ BOM_LINE : "is component in"
    BOM_LINE ||--o{ BOM_SUBSTITUTE : "may be replaced by"
    ITEM ||--o{ BOM_SUBSTITUTE : "is substitute"
    PARTY {
        bigint party_id PK
        string legal_name
        string duns_number
        string lei
        string country_code
    }
    LOCATION {
        bigint location_id PK
        string location_code UK
        string gln
        string location_type
        bigint parent_location_id FK
    }
    ITEM {
        bigint item_id PK
        string item_number UK
        string item_type
        string base_uom
        string lifecycle_status
    }
    ITEM_SOURCE {
        bigint item_source_id PK
        bigint item_id FK
        bigint supplier_site_id FK
        int lead_time_days
        decimal moq
        date effective_from
    }
    BOM_HEADER {
        bigint bom_id PK
        bigint parent_item_id FK
        bigint owner_party_id FK
        string bom_type
        string revision_code
        date effective_from
    }
    BOM_LINE {
        bigint bom_line_id PK
        bigint bom_id FK
        bigint component_item_id FK
        decimal qty_per
        decimal scrap_pct
        string line_type
    }
```

### Item Data Model

#### Concepts

- **Item** (global definition): the identity and intrinsic attributes of a thing, independent of where it is stocked (description, type, base unit of measure, classification, hazard class, customs code).
- **Item-location** (also called item-site or item-organization assignment): the attributes that vary by place, such as planning method, lead time, lot sizing rule, safety stock, make/buy code, and storage constraints.
- **SKU** (stock keeping unit): in many implementations, an item at a location, or an item-variant. Terminology varies by vendor, so document the exact definition in your data dictionary.
- **Item revision**: a controlled version of form, fit or function. A revision is distinct from a lifecycle status change.
- **Variant / configurable item**: items sharing a family definition but differing in option values (color, voltage, size).

#### Attribute Layering

| Layer | Examples | Owner |
| --- | --- | --- |
| Global (enterprise) | Item number, description, type, base UoM, classification, hazmat, HS code | Product data steward |
| Logistics | Dimensions, weight, packaging hierarchy, GTIN per level | Logistics data steward |
| Item-location (planning) | Lead time, lot size rule, min/max, safety stock, planner code, make/buy | Supply planning |
| Item-source (procurement) | Supplier part number, MOQ, price breaks, supplier lead time | Procurement |
| Compliance | Country of origin, REACH/RoHS flags, certifications | Compliance |

#### Item Types

| Type | Meaning |
| --- | --- |
| RAW_MATERIAL | Purchased or extracted input, no further BOM beneath it in this enterprise |
| COMPONENT | Purchased or made part consumed by an assembly |
| SUBASSEMBLY | Intermediate assembly with its own BOM |
| FINISHED_GOOD | Sold to customers |
| PACKAGING | Consumed at packing and shipping |
| SERVICE | Non-stocked item (labor, freight) |

#### Units of Measure and Packaging

Every item has a **base unit of measure** (for example, EA, M, KG). Other units convert to the base unit by a factor:

$$q_{base} = q_{alt} \times f_{alt \to base}$$

A case of 12 each with $f = 12$ gives $5 \text{ cases} \to 60 \text{ EA}$. Conversion factors are usually **item-specific** (a case of one item is not a case of another), so they belong in an item-level table. A generic conversion table is only appropriate for universal conversions such as KG to G.

The GS1 packaging hierarchy (each, inner pack, case, pallet) is modeled as levels, each with its own GTIN, dimensions and quantity of the next-lower level.

#### Lifecycle

A typical lifecycle status set is `DRAFT → PROTOTYPE → ACTIVE → PHASE_OUT → OBSOLETE`. Status controls which transactions are permitted. For example, new purchase orders may be blocked for `OBSOLETE`, and new BOM usage may be blocked for `DRAFT`.

#### Reference DDL (PostgreSQL syntax)

```sql
CREATE TABLE item (
  item_id             BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  item_number         TEXT NOT NULL UNIQUE,
  description         TEXT NOT NULL,
  item_type           TEXT NOT NULL CHECK (item_type IN
                        ('RAW_MATERIAL','COMPONENT','SUBASSEMBLY',
                         'FINISHED_GOOD','PACKAGING','SERVICE')),
  base_uom            TEXT NOT NULL,
  category_id         BIGINT,
  lifecycle_status    TEXT NOT NULL DEFAULT 'DRAFT',
  is_lot_controlled   BOOLEAN NOT NULL DEFAULT FALSE,
  is_serial_controlled BOOLEAN NOT NULL DEFAULT FALSE,
  hazmat_class        TEXT,
  hs_code             TEXT,
  created_at          TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE TABLE item_revision (
  item_id         BIGINT NOT NULL REFERENCES item,
  revision_code   TEXT   NOT NULL,
  change_order_ref TEXT,
  effective_from  DATE   NOT NULL,
  effective_to    DATE,
  PRIMARY KEY (item_id, revision_code)
);

CREATE TABLE item_uom_conversion (
  item_id      BIGINT NOT NULL REFERENCES item,
  from_uom     TEXT   NOT NULL,
  to_uom       TEXT   NOT NULL,
  factor       NUMERIC(18,8) NOT NULL CHECK (factor > 0),
  PRIMARY KEY (item_id, from_uom, to_uom)
);

CREATE TABLE item_identifier (
  item_id      BIGINT NOT NULL REFERENCES item,
  id_type      TEXT   NOT NULL CHECK (id_type IN
                 ('GTIN','UPC','MPN','SUPPLIER_PN','CUSTOMER_PN')),
  id_value     TEXT   NOT NULL,
  party_id     BIGINT,                 -- issuing manufacturer/supplier/customer when applicable
  UNIQUE (id_type, id_value, party_id)
);

CREATE TABLE item_location (
  item_id            BIGINT NOT NULL REFERENCES item,
  location_id        BIGINT NOT NULL,   -- REFERENCES location
  make_buy_code      TEXT   NOT NULL CHECK (make_buy_code IN ('MAKE','BUY','TRANSFER')),
  planning_method    TEXT,
  lead_time_days     INT    CHECK (lead_time_days >= 0),
  lot_size_rule      TEXT,
  min_order_qty      NUMERIC(18,6),
  safety_stock_qty   NUMERIC(18,6) DEFAULT 0,
  planner_code       TEXT,
  PRIMARY KEY (item_id, location_id)
);
```

#### Example Item Payload (API representation)

```json
{
  "itemNumber": "SPK-01",
  "description": "Stainless spoke 2.0 mm, 260 mm",
  "itemType": "COMPONENT",
  "baseUom": "EA",
  "lifecycleStatus": "ACTIVE",
  "identifiers": [
    { "type": "MPN", "value": "SL-2026-260", "issuer": "SpokeLine" }
  ],
  "uomConversions": [
    { "from": "BOX", "to": "EA", "factor": 500 }
  ],
  "locations": [
    { "locationCode": "PLT-MNL", "makeBuy": "BUY", "leadTimeDays": 5, "safetyStockQty": 2000 }
  ]
}
```

**Key Points**

- Separate the global item from item-location attributes so the same item can have different planning parameters per site.
- Store external identifiers in a cross-reference table rather than as columns on the item.
- Keep conversion factors at item level and always define a single base UoM per item.
- Keep revision, lifecycle status and effectivity as distinct concepts.

### Location Data Model

#### Concepts

A **location** is any physical or logical node where inventory is held, work is performed or custody changes. Modeling all node kinds in one table with a **type** discriminator keeps the network graph uniform for planning and visibility.

| Location type | Examples |
| --- | --- |
| PLANT | Manufacturing site |
| DC | Distribution or fulfillment center |
| STORE | Retail point of sale |
| SUPPLIER_SITE | Physical site of a supplier |
| CUSTOMER_SITE | Ship-to location |
| PORT / TERMINAL | Ocean, air, rail or road hub |
| CROSS_DOCK | Transfer-only facility |
| VIRTUAL | In-transit, consignment, quality hold |

#### Hierarchy

Locations nest. A common internal hierarchy follows the ISA-95 / IEC 62264 equipment model, from enterprise down to site, area, work center and work unit. Warehouses add building, zone, aisle, rack and bin levels. Model the hierarchy with a `parent_location_id` adjacency list, optionally augmented with a closure table for fast ancestor/descendant queries. Geographic roll-ups (region, country) are better held as a **separate hierarchy** so one location can belong to several reporting hierarchies (sales region, logistics region, legal entity).

#### Lanes and the Network Graph

A **lane** is a directed edge between two locations with a transport mode and time and cost parameters. Locations are the nodes and lanes the arcs of the supply network graph $G = (V, E)$, with $V$ = locations and $E$ = lanes.

Total transit time along a path $P$ of lanes is:

$$T(P) = \sum_{e \in P} \left( t^{transit}_e + t^{dwell}_{dest(e)} \right)$$

where $t^{dwell}$ is handling or customs time at the arrival node.

#### Reference DDL

```sql
CREATE TABLE party (
  party_id      BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  legal_name    TEXT NOT NULL,
  duns_number   CHAR(9),
  lei           CHAR(20),
  country_code  CHAR(2) NOT NULL,
  status        TEXT NOT NULL CHECK (status IN
                  ('PROSPECT','ACTIVE','ON_HOLD','BLOCKED','INACTIVE'))
);

CREATE TABLE location (
  location_id        BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  location_code      TEXT NOT NULL UNIQUE,
  name               TEXT NOT NULL,
  location_type      TEXT NOT NULL CHECK (location_type IN
                       ('PLANT','DC','STORE','SUPPLIER_SITE','CUSTOMER_SITE',
                        'PORT','CROSS_DOCK','VIRTUAL')),
  parent_location_id BIGINT REFERENCES location,
  owner_party_id     BIGINT REFERENCES party,
  gln                CHAR(13),
  un_locode          CHAR(5),
  country_code       CHAR(2) NOT NULL,
  latitude           NUMERIC(9,6),
  longitude          NUMERIC(9,6),
  time_zone          TEXT NOT NULL,       -- IANA name, e.g. Asia/Manila
  calendar_id        BIGINT,              -- working-day calendar
  is_active          BOOLEAN NOT NULL DEFAULT TRUE
);

CREATE TABLE lane (
  lane_id            BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  origin_location_id BIGINT NOT NULL REFERENCES location,
  dest_location_id   BIGINT NOT NULL REFERENCES location,
  transport_mode     TEXT NOT NULL CHECK (transport_mode IN
                       ('ROAD','RAIL','OCEAN','AIR','PARCEL')),
  transit_days       NUMERIC(6,2) NOT NULL CHECK (transit_days >= 0),
  cost_per_unit      NUMERIC(18,6),
  currency_code      CHAR(3),
  effective_from     DATE NOT NULL,
  effective_to       DATE,
  CHECK (origin_location_id <> dest_location_id)
);
```

**Key Points**

- Use one location table with a type discriminator, plus a separate geographic hierarchy.
- Always store the time zone and a working calendar. Lead-time arithmetic is calendar-dependent.
- Model transport as directed lanes with effectivity so the network can be treated as a graph.
- Locations are identified by GLN or UN/LOCODE where available, which supports data exchange with partners.

### Supplier Data Model

#### Party-Role Pattern

A single legal entity can be a supplier, a customer, a carrier and a contract manufacturer. The **party-role** pattern stores the entity once in `party` and records each function as a row in `party_role`. This avoids duplicate records for the same company across supplier and customer masters.

#### Supplier Structure

```text
Party (legal entity)
 └── Party role: SUPPLIER
      └── Supplier site (physical or remitting site; links to Location)
           ├── Contacts, payment terms, incoterms
           ├── Qualifications and certifications (ISO 9001, IATF 16949, etc.)
           ├── Risk and performance scores
           └── Item-source rows (what the site can supply, to where, on what terms)
```

#### Item-Source (Approved Source) Model

An **item-source** row (also known as an approved vendor list entry, purchasing info record or sourcing rule, depending on the system) binds an item to a supplier site with commercial and logistics terms:

| Attribute | Purpose |
| --- | --- |
| `supplier_item_number` | Supplier's own part number |
| `destination_location_id` | Receiving plant or DC |
| `approval_status` | Approved, conditional, blocked |
| `allocation_pct` and `priority` | Split sourcing and fallback order |
| `lead_time_days`, `moq`, `lot_multiple` | Planning inputs |
| price breaks (child table) | Quantity-dependent unit price with currency and validity |
| `effective_from`, `effective_to` | Validity window |

When several manufacturers of the same part are qualified, an approved manufacturer list (AML) distinguishes the **manufacturer** from the **distributor** that sells it. Both are parties, and the item-source row records which party plays which role.

#### Supplier Relationships and Tiers

Tier is a property of a **relationship path** relative to a focal buyer, not an intrinsic attribute of a supplier. The same company can be Tier 1 to one customer and Tier 2 to another, or even Tier 1 and Tier 2 to the same customer through different products. Model the network as a directed graph of buyer-supplier edges:

```sql
CREATE TABLE supplier_site (
  supplier_site_id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  party_id         BIGINT NOT NULL REFERENCES party,
  location_id      BIGINT NOT NULL REFERENCES location,
  site_code        TEXT   NOT NULL,
  payment_terms    TEXT,
  incoterm         CHAR(3),
  status           TEXT   NOT NULL DEFAULT 'ACTIVE',
  UNIQUE (party_id, site_code)
);

CREATE TABLE supplier_relationship (
  relationship_id   BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  buyer_party_id    BIGINT NOT NULL REFERENCES party,
  supplier_party_id BIGINT NOT NULL REFERENCES party,
  relationship_type TEXT   NOT NULL CHECK (relationship_type IN
                      ('SUPPLIES','SUBCONTRACTS','DISTRIBUTES')),
  item_id           BIGINT,            -- optional: edge scoped to a specific item
  source_system     TEXT,              -- declared by buyer, declared by supplier, inferred
  confidence        NUMERIC(3,2) CHECK (confidence BETWEEN 0 AND 1),
  valid_from        DATE NOT NULL,
  valid_to          DATE,
  CHECK (buyer_party_id <> supplier_party_id)
);

CREATE TABLE item_source (
  item_source_id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  item_id                 BIGINT NOT NULL REFERENCES item,
  supplier_site_id        BIGINT NOT NULL REFERENCES supplier_site,
  destination_location_id BIGINT NOT NULL REFERENCES location,
  supplier_item_number    TEXT,
  approval_status         TEXT NOT NULL DEFAULT 'APPROVED',
  priority                INT  NOT NULL DEFAULT 1,
  allocation_pct          NUMERIC(5,2) CHECK (allocation_pct BETWEEN 0 AND 100),
  lead_time_days          INT  CHECK (lead_time_days >= 0),
  moq                     NUMERIC(18,6),
  effective_from          DATE NOT NULL,
  effective_to            DATE
);

CREATE TABLE item_source_price_break (
  item_source_id BIGINT NOT NULL REFERENCES item_source,
  min_qty        NUMERIC(18,6) NOT NULL,
  unit_price     NUMERIC(18,6) NOT NULL,
  currency_code  CHAR(3) NOT NULL,
  PRIMARY KEY (item_source_id, min_qty)
);
```

#### Sourcing Concentration

For item $i$ with sourcing shares $s_{ik}$ (as fractions summing to 1) across suppliers $k$, a Herfindahl-Hirschman-style concentration index is:

$$HHI_i = \sum_{k} s_{ik}^2$$

A 70/30 split gives $0.7^2 + 0.3^2 = 0.58$. A single-source item gives $1.0$. An even split across four suppliers gives $0.25$. Lower values indicate diversification. Where thresholds for "acceptable" concentration sit is an organizational policy decision rather than a standard.

**Key Points**

- Use the party-role pattern so one legal entity is stored once, regardless of how many functions it performs.
- Separate legal entity (party), physical site (supplier site and location) and commercial terms (item-source).
- Model supplier tier as a derived property of a directed relationship graph, not as a column on the supplier.
- Record the provenance and confidence of sub-tier relationships. Beyond Tier 1, data is frequently declared by suppliers or inferred, so it varies in reliability [Inference].

### Bill of Materials Data Model

#### Concepts

A **bill of materials** is the structured list of components and quantities needed to make one parent item (or one base quantity of it). A **multi-level BOM** arises because components can themselves be parents of other BOMs.

| Term | Definition |
| --- | --- |
| Parent / component | The item produced and the items consumed |
| Quantity per | Component quantity needed per base quantity of parent |
| Scrap factor | Expected loss, applied to inflate gross requirements |
| Effectivity | Date range (or serial/lot range) in which a structure is valid |
| Alternate BOM | A different valid recipe for the same parent (for example, a different routing or plant) |
| Substitute | An item that may replace a specific component line, with priority and ratio |
| Phantom | A subassembly not stocked; exploded through as if its components belonged directly to the parent |
| Co-product / by-product | Outputs produced alongside the parent (common in process manufacturing) |
| Explosion | Expanding a parent into all components at all levels with extended quantities |
| Where-used (implosion) | Finding every parent that consumes a given component |

#### BOM Views

| View | Purpose | Typical owner |
| --- | --- | --- |
| EBOM (engineering) | Design intent, as designed | Engineering / PLM |
| MBOM (manufacturing) | As built, with process-oriented grouping and consumables | Manufacturing engineering |
| Planning BOM | Used for forecasting or modular families | Planning |
| Service BOM | Spare parts structure for maintenance | After-sales |
| Software BOM | Component inventory of software, with formats such as SPDX and CycloneDX | Security / engineering |

#### Ownership Boundary in Tiered Chains

A buyer's BOM normally stops at the item it **purchases**. If wheel assemblies are bought from a Tier 1 supplier, the OEM's BOM contains the wheel assembly as a leaf, and the internal structure of that assembly lives in the **supplier's** BOM. To support multi-tier visibility, add `owner_party_id` to the BOM header. A traversal can then follow a component from one party's BOM into the next party's BOM, producing an **extended (multi-tier) BOM**. Many organizations hold only the top tier or two [Inference], so the model should tolerate missing sub-tier BOMs and mark them as unknown rather than empty.

#### Reference DDL

```sql
CREATE TABLE bom_header (
  bom_id          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  parent_item_id  BIGINT NOT NULL REFERENCES item,
  owner_party_id  BIGINT NOT NULL REFERENCES party,
  location_id     BIGINT REFERENCES location,    -- NULL = valid at all locations
  bom_type        TEXT NOT NULL CHECK (bom_type IN
                    ('EBOM','MBOM','PLANNING','SERVICE')),
  alt_code        TEXT NOT NULL DEFAULT '01',
  revision_code   TEXT,
  status          TEXT NOT NULL CHECK (status IN ('DRAFT','RELEASED','OBSOLETE')),
  base_qty        NUMERIC(18,6) NOT NULL DEFAULT 1 CHECK (base_qty > 0),
  base_uom        TEXT NOT NULL,
  effective_from  DATE NOT NULL,
  effective_to    DATE,
  UNIQUE (parent_item_id, owner_party_id, location_id, bom_type, alt_code, effective_from)
);

CREATE TABLE bom_line (
  bom_line_id         BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  bom_id              BIGINT NOT NULL REFERENCES bom_header ON DELETE CASCADE,
  line_no             INT    NOT NULL,
  component_item_id   BIGINT NOT NULL REFERENCES item,
  qty_per             NUMERIC(18,6) NOT NULL CHECK (qty_per > 0),
  uom                 TEXT   NOT NULL,
  scrap_pct           NUMERIC(6,3) NOT NULL DEFAULT 0 CHECK (scrap_pct >= 0),
  line_type           TEXT   NOT NULL DEFAULT 'STANDARD' CHECK (line_type IN
                        ('STANDARD','PHANTOM','CO_PRODUCT','BY_PRODUCT','REFERENCE')),
  lead_time_offset_days INT  NOT NULL DEFAULT 0,
  reference_designator TEXT,
  effective_from      DATE,
  effective_to        DATE,
  UNIQUE (bom_id, line_no)
);

CREATE TABLE bom_substitute (
  bom_line_id        BIGINT NOT NULL REFERENCES bom_line ON DELETE CASCADE,
  substitute_item_id BIGINT NOT NULL REFERENCES item,
  priority           INT    NOT NULL,
  ratio              NUMERIC(10,6) NOT NULL DEFAULT 1 CHECK (ratio > 0),
  PRIMARY KEY (bom_line_id, substitute_item_id)
);
```

#### Quantity Explosion

For a root item $r$ and a component $c$ reachable via one or more paths, the extended quantity per one unit of the root is:

$$Q_c = \sum_{P \in paths(r \to c)} \; \prod_{(p,k) \in P} q_{p,k}\,\bigl(1 + s_{p,k}\bigr)$$

where $q_{p,k}$ is the quantity per of component $k$ in parent $p$ (normalized to the parent's base quantity) and $s_{p,k}$ is the scrap fraction ($s = \text{scrap\_pct}/100$). For demand $D$ of the root, the gross requirement is $D \cdot Q_c$. Systems differ on whether scrap compounds multiplicatively per level, is applied once, or is expressed as a yield divisor $q/y$, so confirm the convention of your planning engine before reusing this formula.

#### Cumulative Lead Time

The time needed to obtain an item from raw materials, assuming no stock, is its **cumulative lead time** $CLT$:

$$CLT(i) = LT(i) + \max_{c \in children(i)} CLT(c), \qquad CLT(i) = LT(i) \text{ for leaf items}$$

The chain of items that attains the maximum is the **critical path**. It identifies where lead-time reduction or buffer stock has the most effect on delivery time.

#### Explosion Algorithm

```mermaid
flowchart TD
    A[Start: root item, demand D, as-of date, location] --> B[Select released BOM header valid on as-of date and location]
    B --> C{BOM found?}
    C -- No --> D[Treat item as leaf: purchased or unknown sub-tier]
    C -- Yes --> E[For each effective BOM line]
    E --> F[Compute extended qty = parent qty x qty_per x 1 + scrap]
    F --> G{Component already on current path?}
    G -- Yes --> H[Raise cycle error and stop branch]
    G -- No --> I{Line type is phantom?}
    I -- Yes --> J[Skip stocking, recurse into its BOM]
    I -- No --> K[Record component requirement]
    K --> L[Recurse into component BOM]
    J --> B
    L --> B
    D --> M[Aggregate requirements by component]
    H --> M
    M --> N[End: explosion result]
```

#### Explosion and Where-Used Queries

```sql
-- Multi-level explosion with cycle guard (PostgreSQL recursive CTE)
WITH RECURSIVE explosion AS (
  SELECT 1                                  AS level,
         h.parent_item_id                   AS root_item_id,
         l.component_item_id,
         (l.qty_per / h.base_qty) * (1 + l.scrap_pct / 100.0) AS ext_qty,
         ARRAY[h.parent_item_id, l.component_item_id]         AS path
  FROM bom_header h
  JOIN bom_line   l ON l.bom_id = h.bom_id
  WHERE h.parent_item_id = :root_item_id
    AND h.status = 'RELEASED'
    AND CURRENT_DATE BETWEEN h.effective_from AND COALESCE(h.effective_to, DATE '9999-12-31')
    AND CURRENT_DATE BETWEEN COALESCE(l.effective_from, h.effective_from)
                         AND COALESCE(l.effective_to, DATE '9999-12-31')
  UNION ALL
  SELECT e.level + 1,
         e.root_item_id,
         l.component_item_id,
         e.ext_qty * (l.qty_per / h.base_qty) * (1 + l.scrap_pct / 100.0),
         e.path || l.component_item_id
  FROM explosion e
  JOIN bom_header h ON h.parent_item_id = e.component_item_id
                   AND h.status = 'RELEASED'
                   AND CURRENT_DATE BETWEEN h.effective_from AND COALESCE(h.effective_to, DATE '9999-12-31')
  JOIN bom_line   l ON l.bom_id = h.bom_id
                   AND CURRENT_DATE BETWEEN COALESCE(l.effective_from, h.effective_from)
                                        AND COALESCE(l.effective_to, DATE '9999-12-31')
  WHERE NOT (l.component_item_id = ANY (e.path))      -- cycle guard
)
SELECT i.item_number, MIN(e.level) AS min_level, SUM(e.ext_qty) * :demand AS gross_requirement
FROM explosion e
JOIN item i ON i.item_id = e.component_item_id
GROUP BY i.item_number
ORDER BY min_level, i.item_number;
```

```sql
-- Where-used (implosion): every ancestor of a component, with depth
WITH RECURSIVE where_used AS (
  SELECT 1 AS depth, h.parent_item_id, ARRAY[l.component_item_id, h.parent_item_id] AS path
  FROM bom_line l
  JOIN bom_header h ON h.bom_id = l.bom_id AND h.status = 'RELEASED'
  WHERE l.component_item_id = :component_item_id
  UNION ALL
  SELECT w.depth + 1, h.parent_item_id, w.path || h.parent_item_id
  FROM where_used w
  JOIN bom_line   l ON l.component_item_id = w.parent_item_id
  JOIN bom_header h ON h.bom_id = l.bom_id AND h.status = 'RELEASED'
  WHERE NOT (h.parent_item_id = ANY (w.path))
)
SELECT DISTINCT parent_item_id, MIN(depth) AS depth
FROM where_used
GROUP BY parent_item_id;
```

```sql
-- Derive supplier tiers relative to a focal buyer
WITH RECURSIVE tiers AS (
  SELECT r.supplier_party_id, 1 AS tier,
         ARRAY[r.buyer_party_id, r.supplier_party_id] AS path
  FROM supplier_relationship r
  WHERE r.buyer_party_id = :focal_party_id
    AND r.relationship_type = 'SUPPLIES'
    AND CURRENT_DATE BETWEEN r.valid_from AND COALESCE(r.valid_to, DATE '9999-12-31')
  UNION ALL
  SELECT r.supplier_party_id, t.tier + 1, t.path || r.supplier_party_id
  FROM tiers t
  JOIN supplier_relationship r ON r.buyer_party_id = t.supplier_party_id
   AND r.relationship_type = 'SUPPLIES'
   AND CURRENT_DATE BETWEEN r.valid_from AND COALESCE(r.valid_to, DATE '9999-12-31')
  WHERE NOT (r.supplier_party_id = ANY (t.path))
)
SELECT supplier_party_id, MIN(tier) AS shallowest_tier, MAX(tier) AS deepest_tier
FROM tiers
GROUP BY supplier_party_id;
```

Behavior and performance of recursive queries vary by database engine, version and data volume. Validate execution plans on representative data.

**Key Points**

- Store effectivity on both header and line, and always filter by an as-of date when exploding.
- Normalize quantities to the parent's base quantity and handle unit conversions explicitly.
- Guard every recursion against cycles. A circular BOM is a data error that should be rejected at entry time and also defended against at query time.
- Add `owner_party_id` so the structure can span supplier boundaries without merging different parties' proprietary BOMs into one record.
- Treat a missing sub-tier BOM as "unknown" rather than "no components".

### Integrating the Four Models

The diagram below shows how the models combine in a three-tier chain. Boxes are party and site records, edges are `supplier_relationship` rows, and labels in parentheses are the items supplied.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 960 430" width="960" height="430" role="img" aria-labelledby="t1">
<title id="t1">Tiered Supply Network with Data Model Anchors (svg_diagram)</title>
<rect x="0" y="0" width="960" height="430" fill="#fafafa" />
<text x="480" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Tiered Supply Network with Data Model Anchors (svg_diagram)</text>
<text x="90" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Tier 3</text>
<text x="270" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Tier 2</text>
<text x="480" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Tier 1</text>
<text x="700" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Focal OEM</text>
<text x="885" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Downstream</text>
<rect x="20" y="90" width="140" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="90" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">AlloyExtrude</text>
<text x="90" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(RAW-ALX)</text>
<rect x="20" y="170" width="140" height="44" rx="6" fill="#e8f0fe" stroke="#335599" />
<text x="90" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">WireRod Steel</text>
<text x="90" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(RAW-SWR)</text>
<rect x="200" y="90" width="140" height="44" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="270" y="109" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">RimForm</text>
<text x="270" y="125" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(RIM-26)</text>
<rect x="200" y="170" width="140" height="44" rx="6" fill="#e6f4ea" stroke="#2e7d32" />
<text x="270" y="189" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">SpokeLine</text>
<text x="270" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(SPK-01)</text>
<rect x="400" y="130" width="160" height="44" rx="6" fill="#fff4e0" stroke="#b26a00" />
<text x="480" y="149" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">WheelWorks</text>
<text x="480" y="165" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(WHL-A)</text>
<rect x="400" y="210" width="160" height="44" rx="6" fill="#fff4e0" stroke="#b26a00" />
<text x="480" y="229" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">FrameCraft</text>
<text x="480" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(FRM-A)</text>
<rect x="400" y="290" width="160" height="44" rx="6" fill="#fff4e0" stroke="#b26a00" />
<text x="480" y="309" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">DriveTech</text>
<text x="480" y="325" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">(DRV-A)</text>
<rect x="620" y="190" width="160" height="90" rx="6" fill="#fde8e8" stroke="#a02020" />
<text x="700" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">BikeCo Plant</text>
<text x="700" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">assembles BIKE-100</text>
<rect x="830" y="150" width="110" height="44" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="885" y="177" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Distribution Center</text>
<rect x="830" y="260" width="110" height="44" rx="6" fill="#eeeeee" stroke="#555555" />
<text x="885" y="287" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Customer Site</text>
<line x1="160" y1="112" x2="198" y2="112" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="160" y1="192" x2="198" y2="192" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="112" x2="398" y2="145" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="340" y1="192" x2="398" y2="162" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="560" y1="152" x2="618" y2="215" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="560" y1="232" x2="618" y2="235" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="560" y1="312" x2="618" y2="258" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="780" y1="222" x2="828" y2="180" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="885" y1="194" x2="885" y2="258" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="20" y="372" font-family="Arial, sans-serif" font-size="12" fill="#222222">Edges upstream of the plant = SUPPLIER_RELATIONSHIP rows. Boxes = PARTY plus SUPPLIER_SITE or LOCATION. Parentheses = ITEM supplied.</text>
<text x="20" y="392" font-family="Arial, sans-serif" font-size="12" fill="#222222">Each supplier owns the BOM of the item it makes (BOM_HEADER.owner_party_id). Tier is relative to the focal buyer, not a supplier attribute.</text>
<text x="20" y="412" font-family="Arial, sans-serif" font-size="12" fill="#222222">Downstream edges (plant to distribution center to customer) are LANE rows between LOCATION nodes.</text>
</svg>

### Worked Example

**Example**

A bicycle OEM (BikeCo) builds `BIKE-100` at plant `PLT-MNL`. The data below is illustrative.

#### Item Master (excerpt)

| Item | Type | Base UoM | Lead time (days) | Made or bought by |
| --- | --- | --- | --- | --- |
| BIKE-100 | FINISHED_GOOD | EA | 3 (assembly) | BikeCo (make) |
| FRM-A | SUBASSEMBLY | EA | 4 | FrameCraft (Tier 1) |
| WHL-A | SUBASSEMBLY | EA | 2 | WheelWorks (Tier 1) |
| DRV-A | SUBASSEMBLY | EA | 2 | DriveTech (Tier 1) |
| TUBE-AL | COMPONENT | EA | 15 | Tier 2 of FrameCraft (not shown in the diagram) |
| FRK-01 | COMPONENT | EA | 12 | Tier 2 of FrameCraft (not shown) |
| RIM-26 | COMPONENT | EA | 6 | RimForm (Tier 2) |
| SPK-01 | COMPONENT | EA | 5 | SpokeLine (Tier 2) |
| HUB-01 | COMPONENT | EA | 21 | WheelWorks (bought) |
| TIR-26 | COMPONENT | EA | 7 | WheelWorks (bought) |
| CRK-01, CHN-01, CAS-01 | COMPONENT | EA | 20, 5, 10 | DriveTech (bought) |
| RAW-ALX | RAW_MATERIAL | M | 14 | AlloyExtrude (Tier 3) |
| RAW-SWR | RAW_MATERIAL | M | 10 | WireRod Steel (Tier 3) |

#### BOM Lines (qty per parent, by owner)

| BOM owner | Parent | Component | Qty per | UoM | Scrap % |
| --- | --- | --- | --- | --- | --- |
| BikeCo | BIKE-100 | FRM-A | 1 | EA | 0 |
| BikeCo | BIKE-100 | WHL-A | 2 | EA | 0 |
| BikeCo | BIKE-100 | DRV-A | 1 | EA | 0 |
| FrameCraft | FRM-A | TUBE-AL | 1 | EA | 0 |
| FrameCraft | FRM-A | FRK-01 | 1 | EA | 0 |
| WheelWorks | WHL-A | RIM-26 | 1 | EA | 0 |
| WheelWorks | WHL-A | SPK-01 | 36 | EA | 2 |
| WheelWorks | WHL-A | HUB-01 | 1 | EA | 0 |
| WheelWorks | WHL-A | TIR-26 | 1 | EA | 0 |
| DriveTech | DRV-A | CRK-01 / CHN-01 / CAS-01 | 1 each | EA | 0 |
| RimForm | RIM-26 | RAW-ALX | 0.9 | M | 0 |
| SpokeLine | SPK-01 | RAW-SWR | 0.28 | M | 0 |

#### Supplier Relationships

| Buyer | Supplier | Item | Relative to BikeCo |
| --- | --- | --- | --- |
| BikeCo | WheelWorks, FrameCraft, DriveTech | WHL-A, FRM-A, DRV-A | Tier 1 |
| WheelWorks | RimForm, SpokeLine | RIM-26, SPK-01 | Tier 2 |
| RimForm | AlloyExtrude | RAW-ALX | Tier 3 |
| SpokeLine | WireRod Steel | RAW-SWR | Tier 3 |

**Output**

Explosion of a demand of 100 `BIKE-100` units (multi-level quantity calculation):

| Level | Component | Qty per bike (extended) | Gross requirement for 100 bikes |
| --- | --- | --- | --- |
| 1 | FRM-A | 1 | 100 EA |
| 1 | WHL-A | 2 | 200 EA |
| 1 | DRV-A | 1 | 100 EA |
| 2 | TUBE-AL | 1 | 100 EA |
| 2 | FRK-01 | 1 | 100 EA |
| 2 | RIM-26 | 2 | 200 EA |
| 2 | SPK-01 | $2 \times 36 \times 1.02 = 73.44$ | 7,344 EA |
| 2 | HUB-01 | 2 | 200 EA |
| 2 | TIR-26 | 2 | 200 EA |
| 2 | CRK-01, CHN-01, CAS-01 | 1 each | 100 EA each |
| 3 | RAW-ALX | $2 \times 0.9 = 1.8$ | 180.0 M |
| 3 | RAW-SWR | $73.44 \times 0.28 = 20.5632$ | 2,056.32 M |

Cumulative lead time (days), computed bottom-up with $CLT(i) = LT(i) + \max_c CLT(c)$:

| Item | $LT$ | Max child $CLT$ | $CLT$ |
| --- | --- | --- | --- |
| RIM-26 | 6 | 14 (RAW-ALX) | 20 |
| SPK-01 | 5 | 10 (RAW-SWR) | 15 |
| WHL-A | 2 | 21 (HUB-01) | 23 |
| FRM-A | 4 | 15 (TUBE-AL) | 19 |
| DRV-A | 2 | 20 (CRK-01) | 22 |
| BIKE-100 | 3 | 23 (WHL-A) | **26** |

The critical path is `BIKE-100 → WHL-A → HUB-01`, giving 26 days. Shortening the raw-material lead time at Tier 3 would not shorten the total, because the hub path dominates. Tier derivation from `PLT-MNL`'s owner gives WheelWorks, FrameCraft and DriveTech as Tier 1, RimForm and SpokeLine as Tier 2, and AlloyExtrude and WireRod Steel as Tier 3.

### Data Quality, Governance and Validation

#### Governance Roles

| Domain | Typical data owner | Typical steward activity |
| --- | --- | --- |
| Item | Product management / engineering | Attribute completeness, classification, revision control |
| Supplier | Procurement / supplier management | Onboarding, deduplication, certification expiry |
| Location | Network design / logistics | Address and geocode validity, calendar upkeep |
| BOM | Engineering and manufacturing engineering | Release control, effectivity, change orders |

#### Master Data Management Styles

| Style | Description | Fit |
| --- | --- | --- |
| Registry | Hub holds only keys and cross-references; data stays in source systems | Fast to adopt, limited consistency |
| Consolidation | Hub merges data for reporting; sources remain authoring systems | Analytics-oriented |
| Coexistence | Hub and sources both author, with synchronization | Mixed landscapes |
| Centralized (transactional) | Hub is the single authoring system | Highest consistency, highest change effort |

#### Validation Rules

| Rule | Entity | Example check |
| --- | --- | --- |
| Uniqueness | Item, location, party | No duplicate `item_number`; no duplicate DUNS among active parties |
| Referential integrity | BOM line | Component item exists and is not `OBSOLETE` on release |
| Cycle prohibition | BOM | No component appears among its own ancestors |
| Effectivity consistency | BOM, item-source | `effective_from <= effective_to`; no overlapping validity for the same key |
| Unit consistency | BOM line | Line UoM convertible to the component's base UoM |
| Identifier check digits | Item, location | GTIN and GLN check digits valid |
| Geographic validity | Location | Latitude in $[-90, 90]$, longitude in $[-180, 180]$, valid IANA time zone |
| Sourcing sanity | Item-source | Allocation percentages for an item and destination sum to 100 for the active window |

GTIN check digit validation (mod-10, weights 3 and 1 alternating from the digit nearest the check digit):

```python
def gtin_check_digit_valid(gtin: str) -> bool:
    if not gtin.isdigit() or len(gtin) not in (8, 12, 13, 14):
        return False
    body, check = gtin[:-1], int(gtin[-1])
    total = sum(int(d) * (3 if i % 2 == 0 else 1)
                for i, d in enumerate(reversed(body)))
    return (10 - total % 10) % 10 == check

print(gtin_check_digit_valid("4006381333931"))   # True
print(gtin_check_digit_valid("4006381333932"))   # False
```

**Output**

```text
True
False
```

#### Completeness Metric

For a record set requiring $n$ mandatory attributes per record:

$$C = \frac{\text{populated mandatory attribute values}}{N_{records} \times n}$$

Track $C$ separately per domain and per attribute layer, and publish it as a scorecard owned by the stewards.

### Physical Design and Scalability

#### Hierarchy and Graph Storage Options

| Pattern | Read ancestors/descendants | Write/move cost | Notes |
| --- | --- | --- | --- |
| Adjacency list (`parent_id`) | Recursive query needed | Very low | Simplest; relies on recursive CTE support |
| Closure table | Single join | Higher (rows per ancestor pair) | Good for read-heavy hierarchies such as item categories and location trees |
| Materialized path | Prefix match | Moderate (rewrite subtree paths) | Compact, index-friendly |
| Nested set | Range scan | High | Rarely suited to frequently changing data |
| Property graph database | Native traversal | Low | Natural fit for multi-tier supplier networks and deep where-used |

Relative cost and speed depend on the database engine and data shape, so benchmark with realistic volumes before committing to a pattern.

An equivalent graph query for tier-n supplier discovery in a property graph database (Cypher-style notation, illustrative):

```text
MATCH p = (focal:Party {partyId: $focal})<-[:SUPPLIES*1..5]-(s:Party)
RETURN s.legalName, length(p) AS tier
```

#### Indexing and Caching Guidance

- Index `bom_line (component_item_id)` to make where-used efficient, and `bom_header (parent_item_id, status, effective_from)` for explosion.
- Index `item_source (item_id, destination_location_id, effective_from)` and `supplier_relationship (buyer_party_id, supplier_party_id)`.
- Precompute and cache derived values (low-level codes, cumulative lead time, tier assignment) and refresh them on BOM release, sourcing change or relationship change, rather than recomputing on every planning run.
- Keep an immutable snapshot of each released BOM version for audit and traceability.

#### Integration and Exchange

- Use stable external keys (item number, GLN, DUNS) in messages and keep surrogate keys internal.
- Version API schemas, and carry `effective_from`/`effective_to` and source-system metadata on exchanged records.
- When partners send sub-tier data, store provenance and confidence per edge so downstream risk analytics can discount low-confidence relationships.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Supplier name stored as free text on item or PO | Duplicates, impossible tier or risk analysis | Party master with role and site; foreign keys everywhere |
| Tier stored as a supplier attribute | Wrong when a supplier serves multiple buyers or tiers | Derive tier from the relationship graph per focal buyer |
| BOM without effectivity or revision | Cannot reproduce past builds or plan engineering changes | Effectivity on header and line; released snapshots |
| Missing UoM or conversion on BOM lines | Silent quantity errors | Mandatory UoM, item-level conversion table, validation on release |
| Single global lead time on the item | Plans ignore site and source differences | Item-location and item-source lead times |
| No cycle check | Infinite loops in explosion | Reject at entry; guard at query time |
| One location table without type or calendar | Wrong lead-time arithmetic, mixed semantics | Type discriminator, time zone, working calendar |
| Sub-tier BOM treated as empty when unknown | Understated risk exposure | Explicit "unknown" state for unshared structures |
| Merging partners' BOMs into one record | Intellectual property and ownership conflicts | Separate BOMs by `owner_party_id` and link them through components |

**Conclusion**

Item, supplier, location and BOM models are interdependent master data domains. Items define what flows, locations define where it flows, suppliers define who provides it, and BOMs define what it is made from. Reliable tiered visibility depends on four design commitments: stable identifiers, effectivity on every structural relationship, the party-role pattern with explicit ownership of structures, and derived (not stored) tier assignments computed from a relationship graph. Strong validation and governance keep these models trustworthy as they feed planning, sourcing, risk and compliance processes.

**Related Topics**

- Product lifecycle management and engineering change management (change orders, revision release)
- Master data management hub architectures and golden record survivorship rules
- Multi-tier supply chain mapping, sub-tier discovery and data-sharing agreements
- Routing and work center models (the process counterpart of the BOM)
- Calendars, lead-time offsetting and available-to-promise logic
- Graph databases for supply network analytics and risk propagation
- GS1 standards (GTIN, GLN, SSCC, EPCIS) and electronic data interchange for partner data exchange
- Software bills of materials (SPDX, CycloneDX) and component provenance
- Supplier risk scoring and sourcing concentration analytics
- Data quality scorecards and stewardship operating models