## Site Level Versus Company Level Mapping


### Overview

Supply chain mapping can be performed at two fundamentally different levels of granularity:

- **Company-level mapping** records *which legal entities or organizations* do business with each other. The node is an organization (a supplier, a parent, a subsidiary), and the edge is a commercial or ownership relationship.
- **Site-level mapping** records *which physical facilities* (factories, mines, farms, warehouses, ports, data centers) perform which activities and how material and information flow between them. The node is a location with coordinates, and the edge is a physical or logistical flow.

The distinction matters because **risk, compliance, and disruption are experienced at places, while contracts, liability, and payment are held by companies.** A flood, fire, strike, forced-labor finding, or emissions violation occurs at a specific facility; the legal and financial consequences attach to the company that owns or operates it. A mature visibility program needs both views and a reliable link between them.

**Key Points**

- Company-level maps answer "**who** are we dependent on?"; site-level maps answer "**where** does the work actually happen?"
- One company can operate many sites, and one site can be operated, owned, and leased by different companies at different times.
- Company-level mapping is faster and cheaper to build; site-level mapping is slower, more expensive, and more actionable for physical-risk and provenance questions.
- The two are not competing approaches. They are two projections of the same underlying network, connected through a site-to-entity relationship.

### Core Definitions

| Term | Definition |
| --- | --- |
| **Company / legal entity** | A registered organization with legal personality that can contract, own assets, and bear liability. |
| **Site / facility** | A physical location where an activity occurs (manufacturing, extraction, cultivation, storage, processing, assembly, distribution). |
| **Operator** | The company that runs day-to-day operations at a site. |
| **Owner (of site)** | The party holding title to the land or assets, which may differ from the operator (leased plants, industrial parks, toll manufacturing). |
| **Contracting entity** | The legal entity that signs the purchase agreement, which may not be the entity that physically produces the goods. |
| **Supplier of record** | The entity in the buyer's vendor master, used for purchasing and payment. |
| **Tier** | Distance from the focal (buyer) company: Tier-1 supplies directly, Tier-2 supplies Tier-1, and so on. |
| **Node** | A unit in the network graph (an entity or a site). |
| **Edge** | A relationship between nodes (supplies, owns, operates, ships to). |
| **Granularity** | The level of detail at which the network is represented. |
| **Geocoding** | Converting an address or place description into geographic coordinates. |
| **Site-to-entity mapping** | The explicit link between a physical site and the legal entities that own, operate, or lease it. |

### Why the Distinction Matters

#### Contracts Versus Physical Reality

The company on the invoice is often not the company doing the work.

- **Trading companies and agents** hold the contract but source from unnamed factories.
- **Contract and toll manufacturers** produce under another company's brand or instruction.
- **Multi-site suppliers** may make the same part at several plants with different risk profiles, and the plant can change between shipments.
- **Subcontracting** moves production to sites the buyer never approved.

#### Where Risk Materializes

| Risk Type | Materializes At | Why Company-Level Alone Is Insufficient |
| --- | --- | --- |
| Natural hazards (flood, earthquake, typhoon, wildfire) | Site | A company's headquarters location says little about where its plants sit. |
| Labor and human-rights violations | Site | Findings are typically tied to a specific facility or farm. |
| Environmental violations and emissions | Site | Permits, inspections, and enforcement actions are facility-specific. |
| Fire, explosion, industrial accidents | Site | Physical events are local. |
| Geopolitical or conflict exposure | Site or region | Borders and conflict zones cut across corporate structures. |
| Sanctions and ownership risk | Company | The legal entity and its owners are the regulated party. |
| Financial distress and insolvency | Company | Credit risk attaches to the legal entity or group. |
| Cyber incidents | Company and site | An attack may hit corporate IT or a plant's operational technology. |
| Capacity constraints | Site | Capacity is a property of lines, plants, and equipment. |
| Regulatory and trade-origin claims | Site and company | Country-of-origin and substantial-transformation determinations depend on where processing occurred. |

#### Regulatory Drivers

Several regimes push organizations toward site-level or near-site-level visibility, though exact requirements vary by jurisdiction and change over time:

- **Forced-labor import restrictions** (for example, the US Uyghur Forced Labor Prevention Act and Section 307 of the Tariff Act) require tracing goods to their point of production and raw-material origin.
- **Due-diligence statutes** (for example, the German Supply Chain Due Diligence Act, the French Duty of Vigilance Law, and the EU Corporate Sustainability Due Diligence Directive) require identifying and preventing adverse impacts, which are facility-specific.
- **Deforestation regulation** (for example, the EU Deforestation Regulation) requires geolocation of the plots of land where commodities were produced.
- **Conflict-minerals rules** require tracing to smelters and refiners, which are *sites*.
- **Product-level transparency requirements** (for example, digital product passports under EU ecodesign rules) increasingly call for facility-level provenance [Unverified: scope and timelines are evolving; verify against current texts].

### Company-Level Mapping in Depth

#### What It Captures

- Legal name, registration number, jurisdiction, and identifiers (DUNS, LEI, tax ID)
- Corporate hierarchy: parent, subsidiaries, affiliates
- Commercial relationships: who supplies whom, with spend, contract, and criticality metadata
- Financial health, sanctions and adverse-media status
- Ownership and beneficial ownership

#### Typical Data Sources

- ERP and procurement systems (vendor master, purchase orders, invoices)
- Supplier onboarding questionnaires
- Commercial data vendors (corporate family trees, financial and risk data)
- Business registries and regulatory filings
- Sanctions and watch lists

#### Strengths

- **Fast to build** from data the organization already holds (vendor master, AP data).
- **Aligned with legal and financial processes:** contracts, credit, sanctions, audits.
- **Scalable** to thousands of suppliers through automated screening.
- **Stable identifiers** make entities easy to track over time.

#### Limitations

- **Hides physical concentration:** ten suppliers in the same industrial zone appear independent.
- **Blind to intra-company variation:** a company may have one high-risk plant and five low-risk plants, but the company-level score blends them.
- **Misses subcontracted and unapproved production.**
- **Coarse for physical-risk analytics:** a headquarters address is a weak proxy for where production occurs.
- **Insufficient for regulations that require provenance to a facility or plot.**

### Site-Level Mapping in Depth

#### What It Captures

- Name, address, and **geographic coordinates** of each facility
- Facility type and activity (extraction, refining, fabrication, assembly, packaging, warehousing, distribution)
- Operator, owner, and landlord entities
- Products, materials, and processes at the site
- Capacity, production lines, certifications, and permits
- Workforce profile (headcount, use of contract or migrant labor, worker housing)
- Inbound and outbound flows (which sites ship to which)

#### Typical Data Sources

- Supplier-provided site lists (mandatory disclosure in contracts)
- Audit and certification databases (social-compliance audits, quality certifications)
- Trade and shipment data (customs records, bills of lading, port data)
- Satellite imagery and geospatial analytics
- Government permit, environmental-inspection, and industrial-registry data
- Commodity-specific registers (for example, smelter and refiner lists, mill lists, plantation registers)
- Industry consortium data and open datasets (for example, Open Supply Hub for apparel and other sectors)
- On-site visits and third-party inspections

#### Strengths

- **Enables physical-risk analysis:** hazard overlays, weather, proximity to conflict or protest.
- **Supports targeted audits and remediation** at the facility that needs it.
- **Exposes geographic concentration** and shared infrastructure dependencies (a single port, power grid, or industrial park).
- **Meets provenance and geolocation requirements.**
- **Supports scenario modeling** (what happens if this plant is offline for 30 days).

#### Limitations

- **Higher cost and slower:** requires supplier cooperation and multi-source triangulation.
- **Data quality varies:** addresses may be ambiguous, transliterated, or inconsistent.
- **Sites change:** relocations, new plants, and shuttered plants require refresh.
- **Sensitive information:** suppliers may resist disclosing customers, capacity, or sub-tier facilities.
- **Identity is harder than for companies:** there is no universal site identifier comparable to a company registration number.

### Comparison Table

| Dimension | Company-Level Mapping | Site-Level Mapping |
| --- | --- | --- |
| **Primary node** | Legal entity | Physical facility |
| **Primary question** | Who? | Where and what? |
| **Typical identifiers** | DUNS, LEI, registration number, tax ID | Internal site ID, geocoordinates, facility registry IDs, address |
| **Time to build** | Weeks | Months |
| **Cost** | Lower | Higher |
| **Best suited for** | Sanctions, credit, ownership, concentration by group, contracts | Physical risk, labor and environmental audits, capacity, provenance |
| **Blind spots** | Physical concentration; subcontracting; intra-company variation | Ownership and control if not linked to entities; legal liability |
| **Data volatility** | Moderate (ownership changes) | High (openings, closings, relocations) |
| **Depends on supplier disclosure** | Moderate | High |
| **Regulatory fit** | Financial, sanctions, corporate due diligence | Forced labor tracing, deforestation, conflict minerals, environmental compliance |
| **Typical tooling** | Vendor master, risk-screening platforms | GIS, geospatial analytics, multi-tier discovery platforms |

### The Relationship Between the Two Levels

The two levels are connected through **relationship edges between sites and companies**. A single site can have several entity relationships simultaneously.

```mermaid
flowchart TD
    UP[Ultimate Parent Company] --> SUB1[Subsidiary A - Legal Entity]
    UP --> SUB2[Subsidiary B - Legal Entity]
    SUB1 -->|operates| SITE1[Site 1: Plant, Country X]
    SUB1 -->|operates| SITE2[Site 2: Plant, Country Y]
    SUB2 -->|operates| SITE3[Site 3: Warehouse, Country Z]
    LANDLORD[Industrial Park Developer] -->|owns land| SITE2
    TRADER[Trading Company] -->|contracts on behalf of| SUB1
    SITE1 -->|ships to| SITE3
    SITE2 -->|ships to| SITE3
    SITE3 -->|ships to| BUYER[Buyer Distribution Center]
```

**Key Points**

- **One-to-many:** a company operates many sites.
- **Many-to-one:** a site may host multiple operators (industrial parks, shared warehouses, co-packers, toll arrangements).
- **Role diversity:** a single site can have an *owner*, an *operator*, a *lessee*, and a *contracting seller*, each a different entity.
- **Temporal change:** relationships change; a site can be sold, leased to a new operator, or repurposed.
- **Branches versus subsidiaries:** a branch has no separate legal identity, so a site tied to a branch inherits its head-office entity's legal identity.

### Data Model for Dual-Level Mapping

A robust design models **entities and sites as separate node types**, with typed relationships between them, and keeps transactional flows separate from ownership.

#### Node Types

- `LegalEntity`
- `Site` (with `Facility` subtypes such as `Plant`, `Mine`, `Farm`, `Warehouse`, `Port`, `Smelter`)
- `Product` / `Material` / `Component`
- `Location` / `Region` (country, admin area, industrial zone, port cluster)

#### Edge Types

| Edge | From → To | Attributes |
| --- | --- | --- |
| `OWNS` | Entity → Entity | pct, control type, source, dates |
| `OPERATES` | Entity → Site | start/end date, operating role |
| `OWNS_ASSET` / `LEASES` | Entity → Site | lease terms, dates |
| `SUPPLIES_TO` (company-level) | Entity → Entity | spend, contract ID, criticality |
| `SHIPS_TO` (site-level) | Site → Site | product, volume, lead time, transport mode |
| `PRODUCES` | Site → Product | capacity, share of output |
| `LOCATED_IN` | Site → Region | admin hierarchy |
| `SOURCES_FROM` | Site → Site | material or component flow |

#### Essential Site Attributes

```yaml
site:
  site_id: "SITE-000123"          # internal stable ID
  name: "Precision Parts Plant 2"
  aliases: ["PPC Plant II", "精密部件二厂"]
  address:
    line1: ""
    city: ""
    admin_area: ""
    postal_code: ""
    country: "VN"
  geo:
    latitude: 10.9804
    longitude: 106.6519
    accuracy_m: 25                # positional accuracy estimate
    geocode_method: "gps_verified" # gps_verified | address_geocoded | imagery_inferred
  facility_type: "manufacturing"
  activities: ["machining", "heat_treatment", "assembly"]
  operator_entity_id: "ENT-4471"
  owner_entity_id: "ENT-9021"
  products: ["bearing_housing", "shaft"]
  capacity:
    unit: "units_per_month"
    value: 250000
  workforce:
    headcount: 1800
    uses_labor_agents: true
    onsite_housing: false
  certifications: ["ISO 9001", "ISO 14001"]
  status: "active"                # active | idle | closed | planned
  valid_from: "2021-03-01"
  valid_to: null
  provenance:
    - source: "supplier_disclosure"
      date: "2025-01-10"
      confidence: 0.85
```

**Key Points**

- Store **geocoordinates plus an accuracy indicator** so downstream analytics know whether a point is verified or only approximate.
- Keep **aliases and local-script names** for matching.
- Model **status and validity dates** so closed or relocated sites are not silently deleted.
- Never overload a single "supplier" table with both entity and site attributes; separating them avoids the classic "one row per supplier address" ambiguity.

### Mapping Depth and Tier Strategy

Full site-level mapping of every tier is rarely feasible. A **tiered granularity strategy** allocates effort by risk and criticality.

| Segment | Recommended Granularity |
| --- | --- |
| Critical, sole-source, or high-risk Tier-1 | Site-level with verified coordinates, operator and owner entities, sub-tier sites |
| Other Tier-1 | Company-level plus primary production site(s) |
| Critical Tier-2 and Tier-3 (especially raw-material and single-point-of-failure nodes) | Site-level where discoverable (smelters, refiners, mills, plantations) |
| Long-tail, low-spend, low-risk suppliers | Company-level only, with periodic risk-based sampling |

```mermaid
flowchart TD
    A[Start: Supplier Population] --> B[Segment by Spend, Criticality, Risk]
    B --> C{Critical or High Risk?}
    C -- Yes --> D[Site-Level Mapping with Verification]
    C -- No --> E{Medium Importance?}
    E -- Yes --> F[Company-Level + Primary Site]
    E -- No --> G[Company-Level Only]
    D --> H[Link Sites to Entities and Owners]
    F --> H
    G --> H
    H --> I[Screen, Score, Monitor]
    I --> J[Periodic Re-Segmentation]
    J --> B
```

**Key Points**

- Use **risk-based triggers** to upgrade a supplier from company-level to site-level (a new sanctions alert, a hazard event nearby, an audit finding, a regulatory inquiry).
- Prioritize **chokepoint commodities and processing stages** (smelting, refining, wafer fabrication, cell manufacturing) where few sites serve many buyers.
- Revisit the segmentation on a schedule, because criticality changes.

### Geographic Analytics Enabled by Site-Level Data

Once sites carry coordinates, spatial analysis becomes possible.

#### Hazard Overlay

Intersect site coordinates with hazard layers (flood zones, seismic hazard, cyclone tracks, wildfire perimeters, water-stress maps) and produce per-site exposure scores.

#### Geographic Concentration

Detect clusters of supplier sites in the same region or industrial zone. A simple measure is the share of critical sites within a radius of a common point.

$$C_r = \frac{\left|\{s \in S : d(s, p) \le r\}\right|}{|S|}$$

where $S$ is the set of critical sites, $p$ is a candidate epicenter (for example, a port or a fault line), $d$ is distance, and $r$ is the radius of concern.

#### Distance Calculation (Haversine)

The great-circle distance between two coordinates is:

$$d = 2R \arcsin\left(\sqrt{\sin^2\left(\frac{\varphi_2-\varphi_1}{2}\right) + \cos\varphi_1 \cos\varphi_2 \sin^2\left(\frac{\lambda_2-\lambda_1}{2}\right)}\right)$$

where $R$ is Earth's radius (approximately 6,371 km), $\varphi$ is latitude, and $\lambda$ is longitude (in radians).

**Example** (Python: concentration of sites within a radius of an epicenter)

```python
import math

def haversine_km(lat1, lon1, lat2, lon2):
    R = 6371.0
    phi1, phi2 = math.radians(lat1), math.radians(lat2)
    dphi = phi2 - phi1
    dlmb = math.radians(lon2 - lon1)
    a = math.sin(dphi / 2) ** 2 + math.cos(phi1) * math.cos(phi2) * math.sin(dlmb / 2) ** 2
    return 2 * R * math.asin(math.sqrt(a))

critical_sites = [
    {"id": "S1", "lat": 10.98, "lon": 106.65, "company": "Alpha Co"},
    {"id": "S2", "lat": 10.95, "lon": 106.70, "company": "Beta Ltd"},
    {"id": "S3", "lat": 21.03, "lon": 105.85, "company": "Gamma Inc"},
    {"id": "S4", "lat": 10.99, "lon": 106.60, "company": "Delta LLC"},
]

epicenter = (10.97, 106.66)   # e.g., a flood-prone industrial zone
radius_km = 25

inside = [
    s for s in critical_sites
    if haversine_km(s["lat"], s["lon"], *epicenter) <= radius_km
]

share = len(inside) / len(critical_sites)
print("Sites in radius:", [s["id"] for s in inside])
print("Distinct companies affected:", len({s["company"] for s in inside}))
print(f"Concentration share: {share:.0%}")
```

**Output**



```
Sites in radius: ['S1', 'S2', 'S4']
Distinct companies affected: 3
Concentration share: 75%
```

Values are illustrative. Three "independent" companies share one physical exposure, which a company-level map would not reveal.

#### Spatial Join with Hazard Polygons

**Example** (Python with GeoPandas)

```python
import geopandas as gpd
from shapely.geometry import Point

sites = gpd.GeoDataFrame(
    {"site_id": ["S1", "S2", "S3"], "company": ["Alpha", "Beta", "Gamma"]},
    geometry=[Point(106.65, 10.98), Point(106.70, 10.95), Point(105.85, 21.03)],
    crs="EPSG:4326",
)

flood_zones = gpd.read_file("flood_hazard_polygons.geojson").to_crs("EPSG:4326")

exposed = gpd.sjoin(sites, flood_zones, how="inner", predicate="within")
print(exposed[["site_id", "company", "hazard_level"]])
```

**Output**



```
  site_id company hazard_level
0      S1   Alpha         high
1      S2    Beta         high
```

The output depends on the hazard dataset and its coordinate reference system. Ensure all layers are projected consistently before performing spatial operations.

### Entity Resolution for Sites

Site identity is harder than company identity because addresses are inconsistent and there is no universal facility number.

#### Common Problems

- Same site reported with different addresses (street name variants, industrial-park naming, translation).
- Different sites reported with the same address (multi-tenant buildings, industrial parks).
- Transliteration and local-script variants.
- Coordinates that geocode to a city centroid or postal-code centroid rather than the actual facility.
- Sites reported by different tiers using different names.

#### Resolution Approach

1. **Normalize addresses** using a geocoding and address-parsing service; retain the raw address.
2. **Geocode** to coordinates with an accuracy classification (rooftop, street, locality, centroid).
3. **Block** candidate matches by proximity (for example, within 200 m) and country.
4. **Score** candidates by name similarity, address similarity, facility type, and operator entity.
5. **Verify** uncertain or high-value matches through satellite imagery, supplier confirmation, or audit records.
6. **Assign a stable internal site ID** and maintain crosswalks to external identifiers.

**Example** (Python: proximity-blocked matching)

```python
from rapidfuzz import fuzz

def site_match_score(a, b, max_dist_km=0.3):
    dist = haversine_km(a["lat"], a["lon"], b["lat"], b["lon"])
    if dist > max_dist_km:
        return 0.0
    name_sim = fuzz.token_set_ratio(a["name"].lower(), b["name"].lower()) / 100
    type_match = 1.0 if a["type"] == b["type"] else 0.5
    proximity = 1 - (dist / max_dist_km)
    return round(0.5 * name_sim + 0.3 * proximity + 0.2 * type_match, 3)

a = {"name": "Precision Parts Plant 2", "lat": 10.9804, "lon": 106.6519, "type": "manufacturing"}
b = {"name": "PPC Plant II",            "lat": 10.9806, "lon": 106.6521, "type": "manufacturing"}
print(site_match_score(a, b))
```

**Output**



```
0.812
```

Scores and weights are illustrative and should be tuned against labeled examples. Matches below a confidence threshold should be reviewed by a human.

### Building the Site-to-Entity Link

Connecting a site to the right legal entities is the crux of dual-level mapping.

#### Roles to Capture per Site

| Role | Question Answered |
| --- | --- |
| **Operator** | Who runs production here? (labor, environmental, and safety responsibility) |
| **Owner (asset)** | Who holds title? (may matter for expropriation, sanctions, or land-rights issues) |
| **Lessor / landlord** | Who leases the space? |
| **Contracting seller** | Which entity is on our purchase order and invoices? |
| **Brand owner / principal** | For contract manufacturing, whose brand or specification governs? |
| **Ultimate parent** | Who is at the top of the corporate chain? |

#### Linking Approaches

- **Supplier-declared:** require suppliers to list all production sites and the entity operating each.
- **Registry and permit data:** facility permits and industrial registries often name the operator.
- **Trade data:** shipment records link exporter names and origin ports to sites.
- **Audit records:** third-party audits identify the audited entity and the site address.
- **Imagery and signage checks:** confirm the operator's name and activity.

**Key Points**

- Record **which entity signed** versus **which entity operates**; a gap between them is a red flag or at least a diligence prompt.
- Where a trading company or agent is the contracting entity, treat the **underlying producing sites as separate, required disclosures**.
- Site-level screening (sanctions, forced-labor lists) should evaluate the **operator**, **owner**, and **ultimate parent**, not only the contracting entity.

**Example** (Cypher: find sites whose operator differs from the contracting supplier)

```cypher
MATCH (buyer:Org {id:'BUYER'})<-[:SUPPLIES_TO]-(contract:LegalEntity)
MATCH (contract)-[:SUPPLIES_TO*0..1]-(:LegalEntity)-[:OPERATES]->(site:Site)
MATCH (op:LegalEntity)-[:OPERATES]->(site)
WHERE op.id <> contract.id
RETURN contract.name AS contracting_entity,
       site.name     AS site,
       op.name       AS operating_entity;
```

**Output**



```
contracting_entity      site                       operating_entity
Global Trading Ltd      Precision Parts Plant 2    Precision Parts Co
```

The query pattern is a sketch and would be adapted to the actual graph schema; behavior may vary with the database and modeling choices.

### Integrating the Two Levels Analytically

#### Rolling Up (Site → Company → Group)

Site-level risk scores aggregate to company and then to ultimate-parent level. A common approach uses the **maximum** for severity-driven risk and a **weighted average** for exposure-driven risk.

$$R_{company} = \max_{s \in S_c} R_s \quad \text{or} \quad R_{company} = \sum_{s \in S_c} w_s R_s, \quad \sum w_s = 1$$

where $S_c$ is the set of sites operated by company $c$, $R_s$ is the site risk score, and $w_s$ is the site's share of sourced volume or spend.

**Key Points**

- Use **max** when a single bad site is enough to trigger a compliance problem (for example, a forced-labor finding).
- Use **weighted average** when the question is expected exposure or disruption impact.
- Preserve the **site-level detail** in reports so a low company average does not hide a high-risk facility.

**Example** (Python roll-up)

```python
sites = [
    {"site": "S1", "company": "Alpha", "risk": 82, "volume_share": 0.20},
    {"site": "S2", "company": "Alpha", "risk": 35, "volume_share": 0.50},
    {"site": "S3", "company": "Alpha", "risk": 28, "volume_share": 0.30},
]

max_risk = max(s["risk"] for s in sites)
weighted = sum(s["risk"] * s["volume_share"] for s in sites)

print("Alpha (max):", max_risk)
print("Alpha (weighted):", round(weighted, 1))
```

**Output**



```
Alpha (max): 82
Alpha (weighted): 42.3
```

The weighted average (42.3) suggests moderate risk, while the maximum (82) reveals a high-risk facility. Reporting only one number would either overstate or hide the problem.

#### Drilling Down (Company → Site)

When a company-level alert fires (for example, a parent is newly sanctioned), drill down to identify **which sites, products, and downstream customers** are affected, and how much volume is exposed.

**Example** (SQL: sites and spend exposed by a flagged ultimate parent)

```sql
SELECT
    si.site_id,
    si.site_name,
    si.country,
    e.legal_name              AS operating_entity,
    SUM(sp.annual_spend_usd)  AS exposed_spend_usd
FROM entity_hierarchy eh
JOIN legal_entity e   ON e.entity_id = eh.entity_id
JOIN site_operator so ON so.entity_id = e.entity_id AND so.valid_to IS NULL
JOIN site si          ON si.site_id = so.site_id
LEFT JOIN spend sp    ON sp.site_id = si.site_id
WHERE eh.ultimate_parent_id = 'UP-001'
GROUP BY si.site_id, si.site_name, si.country, e.legal_name
ORDER BY exposed_spend_usd DESC;
```

**Output**



```
site_id      site_name                country   operating_entity      exposed_spend_usd
SITE-000123  Precision Parts Plant 2  VN        Precision Parts Co    12,400,000
SITE-000188  Component Assembly       TH        Component Assembly    6,900,000
```

Values are illustrative.

### Site-Level Mapping Process

```mermaid
flowchart TD
    A[Define Scope and Priorities] --> B[Collect Site Lists from Suppliers]
    B --> C[Enrich with Trade, Audit, Permit, Imagery Data]
    C --> D[Normalize Addresses and Geocode]
    D --> E[Resolve Duplicates and Assign Site IDs]
    E --> F[Link Sites to Operator, Owner, Parent]
    F --> G[Verify High-Risk Sites]
    G --> H[Overlay Hazard and Risk Layers]
    H --> I[Score, Prioritize, Act]
    I --> J[Monitor Changes and Refresh]
    J --> B
```

#### Step 1: Scope and Prioritize

Use the tiered strategy above to decide where site-level mapping is warranted, and define minimum data requirements per site (coordinates, operator, products, status).

#### Step 2: Collect Supplier Disclosures

Make site disclosure a **contractual obligation**. A standard request asks for every facility that produces, processes, or stores goods for the buyer, including subcontractors.

**Example** (site disclosure template)

```yaml
supplier_site_disclosure:
  supplier_entity: ""
  reporting_date: ""
  sites:
    - site_name: ""
      local_language_name: ""
      full_address: ""
      gps_coordinates: ""        # decimal degrees preferred
      operator_entity: ""
      owner_entity: ""
      facility_type: ""
      products_or_processes: []
      buyer_products_made_here: []
      approx_share_of_buyer_volume_pct: 0
      headcount: 0
      uses_subcontractors: false
      subcontractors:
        - name: ""
          address: ""
          process: ""
      certifications: []
      last_audit:
        date: ""
        body: ""
        result: ""
  attestation:
    signed_by: ""
    date: ""
```

#### Step 3: Enrich and Corroborate

Cross-check declarations against:

- Trade data (does the exporter's shipment history match the claimed site?)
- Audit and certification records
- Government and industrial registries
- Satellite imagery (does a plant of plausible size exist at these coordinates?)
- Open facility databases

#### Step 4: Normalize and Geocode

Standardize address formats, transliterate local scripts, geocode, and classify accuracy. Flag coordinates that fall on centroids, in water, or in obviously mismatched regions.

#### Step 5: Resolve and Assign IDs

Deduplicate and assign stable internal site IDs, maintaining alias and crosswalk tables.

#### Step 6: Link to Entities

Attach operator, owner, lessee, and contracting entities with dated relationships.

#### Step 7: Verify High-Risk Sites

Use imagery review, unannounced audits, worker interviews, and third-party inspections for sites in high-risk regions or with adverse indicators.

#### Step 8: Overlay Risk Layers and Score

Combine hazard, labor, environmental, conflict, and compliance layers.

#### Step 9: Monitor and Refresh

Subscribe to change signals (permit changes, news, hazard events, ownership changes), and require suppliers to notify of new or closed sites within a defined window.

### Verification Techniques for Sites

- **Satellite imagery review:** confirm that a facility of the claimed type and scale exists at the coordinates, and observe changes over time (expansion, idling, new construction).
- **Trade-flow corroboration:** compare declared production sites with export records and shipping origins.
- **Audit and certification cross-checks:** confirm that audit reports refer to the same site and address.
- **Digital footprint analysis:** websites, job postings, and business listings that mention the facility.
- **Physical verification:** announced or unannounced visits; worker interviews conducted safely and with appropriate protections.
- **Permit and inspection records:** environmental permits, fire-safety certificates, and industrial-park registries.
- **Utility and infrastructure signals** [Inference]: power-consumption or thermal signatures from imagery may help estimate activity levels, but accuracy varies and should be treated as supporting evidence only.

### Challenges and Limitations

**Key Points**

- **Supplier reluctance:** suppliers may regard site and customer information as competitively sensitive. Mitigate through confidentiality agreements, data-sharing platforms, and collaborative industry initiatives.
- **Subcontracting opacity:** unauthorized or informal subcontracting can move production to undisclosed sites.
- **Data staleness:** site status changes quickly; a map that was correct last year may be wrong today.
- **Ambiguous boundaries:** an industrial complex may contain multiple operators or many buildings; decide the unit of "site" and apply it consistently (building, campus, or park).
- **Geocoding errors:** poor-quality geocodes can place a site kilometers from its true location.
- **Scale:** mapping thousands of suppliers at site level requires automation plus targeted human review.
- **Privacy and data protection:** worker-related and personal data collected during site diligence are subject to data-protection laws; apply data minimization and access controls.
- **Sensitive locations:** publishing precise coordinates of critical or vulnerable facilities can create security risk; restrict access appropriately.
- **Mixed and pooled flows:** in commodity chains with mass-balance or pooled sourcing (for example, palm oil, cocoa, or metals), goods from many sites are blended, so provenance to a single site may not be possible for every batch.

### Decision Framework: Which Level for Which Question

| Business Question | Primary Level | Notes |
| --- | --- | --- |
| Is any supplier or its owner sanctioned? | Company (with ownership) | Screen operator, owner, and parent for each site as well. |
| Which suppliers could be disrupted by a typhoon? | Site | Requires coordinates. |
| How dependent are we on one corporate group? | Company (ultimate parent) | Roll site data up to group level. |
| Are any goods made with forced labor? | Site (plus recruitment and labor-agent data) | Trace to production and raw-material sites. |
| Which suppliers share a single port, power grid, or industrial park? | Site | Infrastructure dependency analysis. |
| Can this supplier's credit failure disrupt us? | Company | Financial risk is entity-level. |
| Where should we send auditors first? | Site | Prioritize by site risk and volume share. |
| Do we meet geolocation requirements for a regulated commodity? | Site or plot | Requires precise coordinates of production plots. |
| What is our total spend with this group? | Company | Aggregate by ultimate parent. |
| What is our exposure if Plant X is offline? | Site, then company and product | Model capacity, alternatives, and inventory buffer. |

### Maturity Model

| Level | Description |
| --- | --- |
| **1: Vendor list** | A flat list of Tier-1 suppliers by contracting entity; addresses are headquarters only. |
| **2: Enriched company view** | Corporate hierarchy and ownership added; basic screening. |
| **3: Primary sites** | Production sites disclosed and geocoded for critical Tier-1 suppliers. |
| **4: Multi-tier sites** | Sites mapped across Tier-2 and beyond for key commodities; site-to-entity links maintained; hazard overlays. |
| **5: Dynamic and verified** | Continuous monitoring, imagery and trade-data verification, event-driven updates, scenario simulation, and collaborative data sharing. |

### Common Pitfalls

- Treating the **headquarters address** as the production location.
- Using **one supplier record** to represent multiple distinct plants, or duplicating one plant across many records.
- Failing to distinguish the **contracting entity** from the **operator**.
- Ignoring **trading companies and agents** that mask real production sites.
- Geocoding to **city centroids** and drawing conclusions about proximity and hazard exposure.
- Building the site map once and **never refreshing** it.
- Keeping **company and site data in separate silos** with no reliable link.
- Averaging site risks into a company score and **losing visibility of the worst facility**.
- Attempting **full site coverage** before segmenting by risk, resulting in stalled projects.
- Overlooking **shared infrastructure** (ports, utilities, industrial parks) as a hidden common dependency.
- Collecting **sensitive site or personal data** without adequate security and legal basis.

### Best Practices Summary

- Maintain **both** company-level and site-level views, joined by explicit, dated site-to-entity relationships.
- Apply a **risk-based granularity strategy**: site-level where criticality, risk, or regulation demands; company-level elsewhere.
- Give every site a **stable internal ID**, geocoordinates with an accuracy flag, and provenance metadata.
- Capture **multiple roles** per site (operator, owner, lessee, contracting seller, principal).
- Make **site disclosure contractual**, including subcontractors and change notifications.
- **Triangulate** supplier claims with trade data, audits, permits, and imagery.
- **Roll up** with methods matched to the question (max for severity, weighted for exposure) and always preserve drill-down.
- Screen **operators, owners, and parents** at each site, not only the contracting entity.
- Refresh continuously and **re-segment** as risk and criticality change.
- Protect **sensitive location and personal data** with role-based access and data-minimization controls.
- Treat regulatory interpretation as a **legal and compliance decision**; this material is educational and not legal advice.

### Conclusion

Company-level and site-level mapping answer different questions and fail in different ways. Company-level maps excel at ownership, sanctions, contracts, credit, and group concentration, but they blur the physical reality of where goods are made and hide concentration in shared locations and infrastructure. Site-level maps expose physical, labor, environmental, and provenance risks and enable hazard-based analytics, but they are costlier, more volatile, and dependent on supplier disclosure and careful entity resolution. The effective approach is not to choose one but to model entities and sites as distinct node types, connect them through dated operator, owner, and contracting relationships, allocate granularity according to risk and criticality, and support both roll-up and drill-down analysis. This dual-level structure turns a list of suppliers into a navigable, evidence-backed picture of who the organization depends on and where that dependence physically resides.

**Related Topics**

- Multi-Tier Supplier Discovery and Sub-Tier Identification
- Beneficial Ownership and Parent Company Mapping
- Geocoding, Address Normalization, and Facility Entity Resolution
- Geospatial Risk Analytics and Hazard Overlays
- Trade and Shipment Data for Supply Chain Provenance
- Commodity Traceability and Chain-of-Custody Models
- Supplier Site Disclosure Requirements and Contractual Clauses
- Supply Chain Knowledge Graphs and Graph Data Modeling
- Satellite Imagery and Remote Sensing for Supplier Verification
- Scenario Modeling and Disruption Impact Analysis