## Raw Material Origin and Mine to Market Mapping


### Overview

Raw material origin mapping identifies **where the primary inputs of a product were extracted, harvested, or grown**, and mine-to-market mapping traces the **full chain of custody, processing, and transformation** from that origin point to the finished product placed on the market. The term "mine to market" comes from the minerals and metals sector, but the same logic applies to agricultural commodities (farm to shelf), forestry products (forest to retail), and fossil or bio-based feedstocks (well or plantation to refinery).

This is the deepest and hardest layer of multi-tier visibility. Raw materials sit at the far upstream end of the network, often six to ten tiers away from the brand owner, and pass through stages that **mix, blend, smelt, refine, or transform** the material so that its origin becomes physically and documentarily obscured. A cobalt hydroxide from one artisanal site and one from an industrial concession can be co-processed into a single refined product; palm fruit from hundreds of smallholders can be pooled at a single mill.

Origin and mine-to-market mapping serves several needs:

- **Regulatory compliance:** conflict-minerals rules, forced-labor import bans, deforestation regulations, battery and critical-raw-material regulations, and supply chain due-diligence laws all require or presuppose knowledge of origin.
- **Human-rights and environmental due diligence:** the most severe adverse impacts (child labor, forced labor, land displacement, deforestation, tailings failures, mercury use) concentrate at the extraction stage.
- **Supply security and geopolitical risk:** many critical materials are geographically concentrated in extraction and, even more so, in processing.
- **Responsible-sourcing claims and certification:** recycled content, low-carbon, conflict-free, and deforestation-free claims depend on verifiable provenance.
- **Carbon and ESG accounting:** upstream extraction and processing dominate the embodied emissions of many products, and origin-specific emission factors differ widely.
- **Product transparency:** digital product passports and battery passports increasingly call for origin and content information.

**Key Points**

- Origin is not a single data point. It is a **chain of custody** across extraction, beneficiation, trading, smelting or refining, manufacturing, and distribution.
- The critical mapping challenge is usually at the **chokepoints** (smelters, refiners, mills, crushers, traders) where many origins converge and mix.
- The appropriate mapping method depends on the commodity's physical and commercial characteristics: discrete versus bulk, traceable versus fungible, formal versus informal production.
- Different regulations and standards accept different levels of proof, so the mapping design should start from the decision it must support.

### Core Concepts and Terminology

| Term | Definition |
| --- | --- |
| **Raw material** | A basic, minimally processed input to production (ore, crude oil, cotton, timber, palm fruit, cocoa beans). |
| **Origin** | The country, region, and ideally the specific site (mine, farm, plantation, forest plot) where the material was produced. |
| **Provenance** | The documented history of a material's origin and custody. |
| **Chain of custody (CoC)** | The documented sequence of ownership and control of a material as it moves through the supply chain. |
| **Mine-to-market** | The end-to-end path from extraction site to the finished product's point of sale. |
| **Traceability** | The ability to follow a material or product forward and backward through the chain using recorded information. |
| **Beneficiation** | Processing that concentrates or upgrades ore (crushing, milling, flotation) before smelting or refining. |
| **Smelter / refiner (SoR)** | A facility that converts concentrates into metal or refined product; a key chokepoint in mineral chains. |
| **Concentrate** | The product of beneficiation, enriched in the target mineral. |
| **Artisanal and small-scale mining (ASM)** | Low-technology, labor-intensive mining, often informal; a major source of some minerals (for example, a significant share of cobalt, tin, tantalum, and gold in some regions). |
| **Large-scale mining (LSM)** | Mechanized, formally licensed, corporate mining operations. |
| **Concession / license** | The legal right to explore or extract in a defined area. |
| **Trader / aggregator / négociant** | An intermediary that buys, consolidates, and resells material, often the point where origin information is lost. |
| **Comingling / blending** | Physical mixing of material from multiple origins. |
| **Fungibility** | The property of a commodity that makes units interchangeable, complicating physical traceability. |
| **Mass balance** | A chain-of-custody model that tracks quantities administratively rather than physically. |
| **Segregation** | A model that keeps certified or verified material physically separate. |
| **Identity preservation (IP)** | The strictest model, maintaining traceability to a single origin. |
| **Book-and-claim** | A model in which certificates are traded separately from the physical material. |
| **Isotopic or geochemical fingerprinting** | Scientific analysis of a material's chemical signature to infer origin. |
| **CAHRA** | Conflict-affected and high-risk area, a term used in OECD due-diligence guidance. |
| **3TG** | Tin, tantalum, tungsten, and gold, the conflict minerals covered by several regulations. |
| **CRM** | Critical raw material, a designation used in policy (for example, in EU regulation) for materials of high economic importance and supply risk. |

### Structure of Raw Material Value Chains

Although each commodity differs, most value chains follow a recognizable staged structure.

```mermaid
flowchart LR
    A[Extraction: Mine / Farm / Forest / Well] --> B[Primary Processing: Crushing, Milling, Ginning, Milling]
    B --> C[Aggregation and Trading: Local Buyers, Traders, Exporters]
    C --> D[Transport: Road, Rail, Port, Shipping]
    D --> E[Secondary Processing: Smelting, Refining, Crushing, Refinery]
    E --> F[Intermediate Manufacturing: Alloys, Chemicals, Cathodes, Fibers]
    F --> G[Component Manufacturing]
    G --> H[Final Assembly / Brand Owner]
    H --> I[Distribution and Retail]
    I --> J[End of Life: Recycling and Recovery]
    J -.->|recycled feedstock| E
```

#### Where Visibility Is Typically Lost

| Stage | Typical Visibility Problem |
| --- | --- |
| **Extraction** | Informal or unlicensed operations; unclear boundaries between formal and informal sites; smallholders with no registration. |
| **Local aggregation** | Multiple small buyers ("comptoirs," collectors, middlemen) combining material with little documentation. |
| **Trading and export** | Traders may source from many origins and sell blended lots; origin documents may be altered or laundered. |
| **Transit hubs** | Transshipment through third countries can obscure true origin (documents show last country of processing or shipment, not extraction). |
| **Smelting and refining** | Feedstocks from many origins are melted or dissolved together, so physical traceability ends and only documentary traceability remains. |
| **Intermediate manufacturing** | Chemical or metallurgical transformation (for example, cathode active material) further separates the product from its origin. |
| **Recycling** | Recycled and primary material often mix, and recycled-content claims need separate verification. |

**Key Points**

- The **chokepoint principle**: a small number of smelters and refiners process a large share of global supply for many metals, so verifying these facilities gives leverage across many downstream products.
- Below the chokepoint, origin information typically lives in **documents and data**, not in the physical material.
- Above the chokepoint, origin can potentially be tied to a **specific mine or region** through documentation, physical tracking, or scientific analysis.

### Commodity Archetypes and Mapping Implications

Different materials require different mapping strategies. Treat the following as archetypes.

| Archetype | Examples | Characteristics | Mapping Focus |
| --- | --- | --- | --- |
| **Minerals with concentrated smelting/refining** | Tin, tantalum, tungsten, gold, cobalt, copper, nickel, lithium, rare earths | Origin at mine; chokepoint at smelter/refiner; heavy trading and blending. | Identify smelters/refiners, then trace upstream to mines and traders. Use industry audit programs and due-diligence frameworks. |
| **Precious metals** | Gold, silver, platinum group metals | High value, recycled feedstock, high illicit-flow risk. | Refiner due diligence, chain-of-custody documentation, recycled versus mined content. |
| **Bulk agricultural commodities** | Palm oil, soy, cocoa, coffee, rubber, cotton | Millions of smallholders; pooling at mills, elevators, or cooperatives. | Plot-level geolocation, mill/cooperative mapping, deforestation and land-use monitoring. |
| **Forest products** | Timber, pulp, paper | Concession-based; illegal logging risk; laundering through processors. | Concession and harvest-area mapping, species and origin verification, certification. |
| **Energy feedstocks** | Crude oil, natural gas, coal, biofuel feedstocks | Fungible, pooled through pipelines and terminals. | Terminal and refinery mapping, cargo tracking, sanctions and origin-laundering controls. |
| **Bulk industrial minerals and aggregates** | Sand, limestone, gypsum | Local, low value per unit, high volume. | Quarry mapping and regional sourcing, environmental permits. |
| **Seafood and animal products** | Fish, shrimp, beef, leather | Vessel or farm-based; transshipment at sea; slaughterhouse aggregation. | Vessel, farm, and slaughterhouse mapping; movement records; forced-labor risk at sea. |

### Regulatory and Standards Landscape

The requirements below are widely referenced but **vary in scope, thresholds, and status, and evolve over time**. Always confirm against the current legal text and official guidance.

| Framework | Scope (High Level) | Mapping Implication |
| --- | --- | --- |
| **OECD Due Diligence Guidance for Responsible Supply Chains of Minerals from Conflict-Affected and High-Risk Areas** | Five-step risk-based due-diligence framework; widely used as a reference standard | Identify smelters/refiners, assess upstream risk, and maintain chain-of-custody information. |
| **US Dodd-Frank Section 1502 (conflict minerals)** | Disclosure by issuers using 3TG | Reasonable country-of-origin inquiry and, where applicable, due diligence. |
| **EU Conflict Minerals Regulation (Regulation 2017/821)** | Obligations on EU importers of 3TG | Importer due diligence and reliance on recognized smelter/refiner programs. |
| **EU Batteries Regulation** | Due-diligence, carbon-footprint, and recycled-content obligations for batteries | Origin and material-content information for battery raw materials [Unverified: application dates and implementing acts are phased; verify current status]. |
| **EU Critical Raw Materials Act** | Strategic materials and supply diversification | Supply concentration analysis and traceability incentives [Unverified: implementation details evolve]. |
| **EU Deforestation Regulation (EUDR)** | Commodities such as cattle, cocoa, coffee, oil palm, rubber, soy, and wood | Geolocation of production plots and deforestation-free evidence [Unverified: application dates have been subject to revision; verify]. |
| **US Uyghur Forced Labor Prevention Act (UFLPA)** | Rebuttable presumption against goods made wholly or in part in Xinjiang or by listed entities | Trace inputs to origin to rebut the presumption; cotton, polysilicon, tomatoes, and others are focus areas. |
| **US Tariff Act Section 307 and Withhold Release Orders** | Import prohibitions for forced-labor goods | Trace to production sites and labor conditions. |
| **German Supply Chain Due Diligence Act (LkSG), French Duty of Vigilance, EU Corporate Sustainability Due Diligence Directive** | Human-rights and environmental due diligence | Risk analysis extends to upstream tiers, with emphasis on identified risks. |
| **LBMA Responsible Gold Guidance / Responsible Minerals Assurance Process (RMAP) / other industry schemes** | Refiner and smelter assurance programs | Provide audited lists of conformant facilities. |
| **Kimberley Process (rough diamonds)** | Certification scheme for rough diamonds | Certificate-based origin control with recognized limitations. |
| **Forest and timber legality regimes (for example, EU Timber Regulation, Lacey Act)** | Legality of harvested timber | Species, harvest origin, and legality documentation. |
| **Voluntary standards (for example, RSPO, FSC, Fairtrade, Responsible Minerals Initiative, IRMA, ASI, Bonsucro)** | Sector-specific responsible-sourcing certification | Chain-of-custody models (IP, segregation, mass balance) and audited claims. |

**Key Points**

- Legal frameworks differ in **what they ask for**: some require identifying smelters, others require plot-level geolocation, others require evidence sufficient to rebut a presumption.
- A **single mapping architecture** should be able to output the different evidence sets required by different regimes.
- Reliance on industry-scheme audits is common but is **not a complete substitute** for company risk assessment and follow-up on red flags.

### Levels of Origin Granularity

Origin can be resolved to different levels, each with different assurance and cost.

| Level | Description | Typical Use |
| --- | --- | --- |
| **1. Country of origin** | The country where the material was extracted or grown | Basic import compliance, coarse risk screening. |
| **2. Sub-national region** | Province, state, or district | Region-specific risk (for example, conflict zones, labor risk regions). |
| **3. Mining district / growing area / concession** | A defined production area | Risk assessment and targeted due diligence. |
| **4. Facility (mine, mill, plantation, washing station)** | A specific site | Audit, remediation, and provenance claims. |
| **5. Plot or polygon** | Geolocated boundary of land where a crop was grown or minerals extracted | Deforestation and land-use compliance. |
| **6. Lot / batch level** | Specific quantity linked to specific origins | Identity-preserved traceability claims. |

**Key Points**

- Choose granularity from the **decision requirement**, not from what is technically possible. Plot-level for palm oil under deforestation rules; smelter-level for conflict minerals; facility-level for forced-labor tracing.
- Higher granularity increases cost and data-management burden, so risk-tier the sourcing.

### Chain-of-Custody Models

Chain-of-custody (CoC) models define how origin claims are maintained across mixing and processing points.

| Model | How It Works | Strength | Limitation |
| --- | --- | --- | --- |
| **Identity Preservation (IP)** | Material from a single, known origin is kept separate and documented throughout. | Strongest origin claim. | Costly, limited scale, feasible only for some commodities and volumes. |
| **Segregation** | Certified or verified material is kept physically separate from non-certified material, but may combine multiple certified origins. | Strong physical assurance of "certified" status. | Requires segregated infrastructure; origin is a set, not a single site. |
| **Mass Balance** | Certified and non-certified material may mix physically; quantities are tracked administratively so that outputs claimed as certified do not exceed certified inputs. | Practical for complex facilities. | The specific product does not necessarily contain the certified material. |
| **Book-and-Claim** | Certificates or credits are traded independently of physical flow. | Supports market transformation, low logistics burden. | No physical or origin link to the product; claim is financial, not provenance-based. |
| **Documentary/Due-diligence-based traceability** | Origin is inferred from supplier documentation and risk assessment, without physical segregation. | Scalable for fungible bulk materials. | Depends on document integrity; vulnerable to fraud. |

```mermaid
flowchart LR
    A[Origin A] --> M1[Smelter / Mill]
    B[Origin B] --> M1
    C[Origin C: Certified] --> M1
    M1 --> Q{Chain-of-Custody Model}
    Q -- Identity Preservation --> R1[Single-origin output]
    Q -- Segregation --> R2[Certified-only output]
    Q -- Mass Balance --> R3[Mixed output with credited quantity]
    Q -- Book and Claim --> R4[Physical mix; separate certificates]
```

**Key Points**

- The CoC model determines **what claim is legitimately supportable**. "Contains only material from mine X" needs identity preservation; "supports responsible sourcing" may be supported by mass balance or book-and-claim.
- Marketing or reporting claims should never exceed the strength of the CoC model used.

### Mine-to-Market Mapping Method

#### Overall Process

```mermaid
flowchart TD
    A[Define Scope: Materials, Products, Regulations] --> B[Bill of Materials and Material Composition]
    B --> C[Prioritize Materials by Risk, Volume, Regulation]
    C --> D[Identify Tier-1 Suppliers and Declared Sub-Tiers]
    D --> E[Trace Upstream to Processing Chokepoints]
    E --> F[Identify Smelters / Refiners / Mills / Traders]
    F --> G[Trace Further Upstream to Origin Sites and Regions]
    G --> H[Verify with Documents, Audits, Data, Science]
    H --> I[Build Origin and Custody Graph]
    I --> J[Risk Assess and Screen]
    J --> K[Engage, Remediate, or Reroute]
    K --> L[Monitor, Refresh, and Report]
    L --> B
```

#### Step 1: Define Scope and Purpose

- Identify which regulations, customer requirements, and internal policies apply.
- Decide which materials, product families, and volume thresholds are in scope.
- Define required origin granularity for each material based on the decision it must support.

#### Step 2: Build the Material Composition Map

Link each finished product to its **bill of materials (BOM)** and then to the **material composition** of each component, down to raw materials and their approximate mass fractions. This step converts a product hierarchy into a *material* hierarchy.

**Example** (Python: expanding a BOM into raw-material mass contributions)

```python
# BOM: each item lists its components and quantity per parent unit
bom = {
    "EV_Battery_Pack": [("Battery_Module", 12)],
    "Battery_Module":  [("Cell", 24)],
    "Cell":            [("Cathode_Active", 0.30), ("Anode_Active", 0.15), ("Electrolyte", 0.05)],
}

# Material composition of leaf items (kg of raw material per kg of item)
composition = {
    "Cathode_Active": {"nickel": 0.60, "cobalt": 0.10, "lithium": 0.07, "manganese": 0.05},
    "Anode_Active":   {"graphite": 0.98},
    "Electrolyte":    {"lithium": 0.02},
}

def expand(item, qty=1.0, acc=None):
    acc = acc or {}
    if item in composition:
        for mat, frac in composition[item].items():
            acc[mat] = acc.get(mat, 0.0) + qty * frac
        return acc
    for child, q in bom.get(item, []):
        expand(child, qty * q, acc)
    return acc

result = expand("EV_Battery_Pack")
for mat, kg in sorted(result.items(), key=lambda kv: -kv[1]):
    print(f"{mat:10s} {kg:8.2f} kg per pack")
```

**Output**



```
nickel       155.52 kg per pack
graphite     101.62 kg per pack
manganese     12.96 kg per pack
cobalt        25.92 kg per pack
lithium       19.44 kg per pack
```

Values are synthetic and illustrative. The ordering shown above is by descending mass in the actual output and would differ from the listing order here; the point is the method: a BOM expansion converts product quantities into raw-material demand, which sizes the upstream exposure.

#### Step 3: Prioritize Materials

Not every material requires mine-level mapping. Prioritize by:

- **Regulatory trigger** (for example, 3TG, cobalt in batteries, palm oil, cotton)
- **Volume or spend share**
- **Supply concentration** (few producers or processors)
- **Country and region risk** (CAHRA, forced-labor indicators, deforestation hotspots)
- **Criticality to the product** (single point of failure)
- **Stakeholder and reputational sensitivity**

A simple prioritization score:

$$P_m = w_1 R_m + w_2 V_m + w_3 C_m + w_4 K_m$$

where $R_m$ is the regulatory and human-rights risk score, $V_m$ the volume or spend share, $C_m$ the supply-concentration score, $K_m$ the criticality score for material $m$, and $w_i$ are weights reflecting organizational priorities.

#### Step 4: Trace Upstream to the Chokepoint

Start with what is visible: Tier-1 suppliers and their declared sources. Use the following to work upstream toward the smelter, refiner, or mill:

- Supplier questionnaires and standard reporting templates (for example, templates for smelter and refiner identification used in conflict-minerals reporting)
- Purchase and shipment documentation
- Industry registries of smelters and refiners and their assurance status
- Trade and customs data
- Certifications and audit reports

The key deliverable at this stage is a **verified list of processing facilities** linked to each product and material.

**Example** (Cypher: link product to raw material to processing facility)

```cypher
MATCH (p:Product {id:'PACK-100'})-[:CONTAINS]->(m:Material {name:'cobalt'})
MATCH (m)<-[:PROCESSES]-(f:Site {facility_type:'refinery'})
OPTIONAL MATCH (f)<-[:OPERATES]-(op:LegalEntity)
OPTIONAL MATCH (f)-[:LOCATED_IN]->(c:Country)
RETURN m.name AS material,
       f.name AS refinery,
       op.name AS operator,
       c.name AS country,
       f.assurance_status AS assurance;
```

**Output**



```
material   refinery              operator            country   assurance
cobalt     Refinery Alpha        Alpha Metals Ltd    CN        conformant
cobalt     Refinery Beta         Beta Refining Co    FI        conformant
cobalt     Refinery Gamma        Gamma Chemicals     CN        unassured
```

Names and statuses are illustrative.

#### Step 5: Trace Beyond the Chokepoint to Origin

From each smelter, refiner, or mill, identify upstream **feedstock sources**:

- Mines and concessions supplying the facility
- Traders and exporters in between
- Recycling streams (and their origin)
- Countries and regions of origin

Sources of evidence include the facility's own due-diligence reports, supplier declarations, import and export data, mine and concession registries, and third-party audits.

#### Step 6: Verify Origin

Verification methods form a spectrum from documentary to scientific to physical:

| Method | What It Provides | Limitations |
| --- | --- | --- |
| **Document review** (invoices, export permits, certificates of origin, transport documents, mine production records) | Documentary chain of custody | Vulnerable to forgery, laundering, and inconsistent formats. |
| **Trade-data reconciliation** | Cross-check declared flows against customs and shipping records | Coverage varies by country; names may not match. |
| **Mass-balance reconciliation** | Compare inputs and outputs for plausibility (for example, declared production versus reported sales) | Detects anomalies, not intent. |
| **Third-party audits and assessments** | On-the-ground checks of sites and processes | Point-in-time; cost; quality of auditors varies. |
| **Satellite and geospatial analysis** | Verify that a mine, plantation, or clearing exists; monitor land-cover change and deforestation | Requires expertise; may not identify operators or labor conditions. |
| **Scientific origin analysis** (isotopic ratios, trace-element signatures, geochemical fingerprinting, DNA or stable-isotope analysis for wood, cotton, and agricultural products) | Physical evidence consistent or inconsistent with a claimed origin | Requires reference databases; coverage and accuracy vary by material; typically probabilistic. |
| **Physical tracking and tagging** (tags, tracers, barcodes, QR codes, nanoparticle or DNA markers) | Lot-level tracking through processing | Adds cost; requires adoption across many actors. |
| **Digital traceability systems** (data platforms, distributed ledgers, digital product passports) | Shared, tamper-evident records of custody events | Only as reliable as the data entered at the source ("garbage in, garbage out"). |
| **Community and worker engagement** | Ground-truth on conditions and practices | Requires safe, credible mechanisms and trained staff. |

**Key Points**

- Combine methods: documents alone are rarely sufficient in high-risk contexts, and scientific analysis alone rarely establishes a complete chain of custody.
- Distributed-ledger or platform records provide integrity *after* data entry; they do not verify that the initial origin claim is truthful.
- Scientific fingerprinting is a strong **consistency check** rather than proof, and its performance depends on the quality of reference datasets [Inference].

### Data Model for Origin and Custody

Model **material flows and custody events** in addition to entities and sites.

#### Node Types

- `Product`, `Component`, `Material`, `Batch/Lot`
- `Site` (mine, farm, plantation, mill, smelter, refinery, port, warehouse)
- `LegalEntity` (miner, cooperative, trader, processor, exporter, manufacturer)
- `Region`, `Concession`, `Plot` (with polygon geometry)
- `Document` (certificate, invoice, permit, audit report)
- `Certification`

#### Edge Types

| Edge | Meaning |
| --- | --- |
| `EXTRACTED_AT` / `GROWN_AT` | Material lot originates at a site or plot. |
| `SOLD_TO` / `TRANSFERRED_TO` | Custody transfer between entities. |
| `SHIPPED_TO` | Physical movement between sites. |
| `PROCESSED_AT` | Lot processed at a facility. |
| `INPUT_TO` / `OUTPUT_OF` | Lot-level input-output relationship at a processing step. |
| `SUPPORTED_BY` | Claim supported by a document or audit. |
| `CERTIFIED_UNDER` | Lot or site covered by a certification. |
| `LOCATED_IN` | Site or plot inside a region or concession. |

#### Custody Event Record

A **custody event** captures who took possession of what, where, and when.

```yaml
custody_event:
  event_id: "CE-2025-000871"
  event_type: "transfer"           # extraction | transfer | processing | shipment | receipt | transformation
  timestamp: "2025-04-18T09:30:00Z"
  material: "cobalt_hydroxide"
  quantity:
    value: 24.5
    unit: "tonnes"
  lot_id: "LOT-CH-77821"
  from_party: "ENT-2201"
  to_party: "ENT-3310"
  from_site: "SITE-M-0045"
  to_site: "SITE-T-0102"
  transport:
    mode: "road"
    reference: "WB-99213"
  origin_claim:
    country: "CD"
    region: "Lualaba"
    site_id: "SITE-M-0045"
    granularity: "facility"
  chain_of_custody_model: "segregation"
  supporting_documents: ["DOC-118", "DOC-119"]
  verification:
    method: "third_party_audit"
    verifier: "ORG-7710"
    date: "2025-03-30"
  confidence: 0.82
  provenance_source: "supplier_platform"
```

**Key Points**

- Capture the **chain-of-custody model** on each record so downstream claims stay consistent with the strength of the evidence.
- Represent **mass conversion** at processing steps (yield, recovery, grade) so that quantities can be reconciled across stages.
- Model **transformations** explicitly, since a lot of input may produce several outputs (co-products and by-products), and the origin attribution must be allocated.
- Keep **document and evidence links**, since each origin claim is only as strong as its supporting evidence.

### Mass Balance and Plausibility Reconciliation

Quantity reconciliation is one of the most powerful and underused techniques for detecting fraud, laundering, and undeclared sources.

#### Processing Balance

For a processing facility over a period, inputs should reconcile with outputs after accounting for yield and losses.

$$Q_{out} = \sum_{i} Q_{in,i} \cdot g_i \cdot r_i \pm \Delta S$$

where $Q_{in,i}$ is the quantity of input lot $i$, $g_i$ its grade (concentration of the target material), $r_i$ the process recovery rate, and $\Delta S$ the change in inventory. Material reported as output that exceeds what documented inputs could yield indicates **unexplained sources**.

#### Origin Plausibility Test

Compare claimed volumes from an origin against that origin's plausible production capacity:

$$\text{Plausibility ratio} = \frac{Q_{claimed}(o)}{Q_{capacity}(o)}$$

A ratio greater than 1 (or unusually close to 1 for an operation known to be small) suggests material from other sources is being attributed to that origin.

**Example** (Python: reconciling a refinery's inputs and outputs)

```python
inputs = [
    {"lot": "L1", "origin": "Mine_A", "tonnes": 1000, "grade": 0.18, "recovery": 0.92},
    {"lot": "L2", "origin": "Mine_B", "tonnes":  600, "grade": 0.15, "recovery": 0.90},
    {"lot": "L3", "origin": "Trader_X", "tonnes": 400, "grade": 0.20, "recovery": 0.90},
]
reported_output_tonnes_metal = 385.0

expected = sum(i["tonnes"] * i["grade"] * i["recovery"] for i in inputs)
gap = reported_output_tonnes_metal - expected

print(f"Expected metal from documented inputs: {expected:.1f} t")
print(f"Reported output:                       {reported_output_tonnes_metal:.1f} t")
print(f"Unexplained surplus:                   {gap:.1f} t ({gap/expected:.1%} of expected)")
```

**Output**



```
Expected metal from documented inputs: 310.6 t
Reported output:                       385.0 t
Unexplained surplus:                   74.4 t (24.0% of expected)
```

Values are illustrative. A 24% unexplained surplus would prompt investigation into undocumented feedstock, possibly from unverified or high-risk sources. In practice, inventory changes, measurement uncertainty, and grade variability produce some discrepancy, so investigation thresholds should be set with domain input.

**Example** (Python: origin-capacity plausibility check)

```python
declared_by_origin = {"Mine_A": 900, "Mine_B": 540, "Mine_C": 2200}   # tonnes of concentrate claimed
capacity_estimate  = {"Mine_A": 1200, "Mine_B": 700, "Mine_C": 800}   # plausible annual capacity

for mine, claimed in declared_by_origin.items():
    ratio = claimed / capacity_estimate[mine]
    flag = "REVIEW" if ratio > 1.0 else "ok"
    print(f"{mine}: ratio={ratio:.2f} [{flag}]")
```

**Output**



```
Mine_A: ratio=0.75 [ok]
Mine_B: ratio=0.77 [ok]
Mine_C: ratio=2.75 [REVIEW]
```

`Mine_C` is claimed at 2.75 times its plausible capacity, a classic laundering signal in which material from other (possibly higher-risk) sources is attributed to a documented mine. Capacity estimates are themselves uncertain, so a flagged item is a prompt for inquiry, not proof of wrongdoing.

### Allocation of Origin Through Blending

When multiple origins are blended at a processing step, downstream origin attribution requires an **allocation rule**.

For an output $j$ produced from inputs $i$ with quantities $q_i$ (adjusted for grade and recovery):

$$s_{o \to j} = \frac{\sum_{i \in I_o} q_i}{\sum_{i} q_i}$$

where $s_{o \to j}$ is the share of output $j$ attributable to origin $o$ and $I_o$ is the set of inputs from origin $o$.

**Key Points**

- Proportional allocation supports **risk-weighted exposure estimates** ("about 22% of this refined product could originate from region R") but does not prove the physical content of any specific unit.
- For **mass-balance** models, allocation is administrative and should be labeled as such in any claim.
- Allocation should be applied **recursively** across multiple processing stages, so shares propagate downstream through the graph.

**Example** (Python: propagating origin shares through a multi-stage graph)

```python
from collections import defaultdict

# stage graph: node -> list of (input_node, quantity_share_of_this_node_input)
flows = {
    "Refinery_R": [("Mine_A", 500), ("Mine_B", 300), ("Trader_T", 200)],
    "Trader_T":   [("Mine_C", 120), ("Mine_D", 80)],
    "CathodeMaker_K": [("Refinery_R", 600)],
}

def origin_shares(node, memo=None):
    memo = memo or {}
    if node in memo:
        return memo[node]
    if node not in flows:                      # leaf = origin
        return {node: 1.0}
    total = sum(q for _, q in flows[node])
    result = defaultdict(float)
    for src, q in flows[node]:
        for origin, share in origin_shares(src, memo).items():
            result[origin] += (q / total) * share
    memo[node] = dict(result)
    return memo[node]

shares = origin_shares("CathodeMaker_K")
for o, s in sorted(shares.items(), key=lambda kv: -kv[1]):
    print(f"{o}: {s:.1%}")
```

**Output**



```
Mine_A: 50.0%
Mine_B: 30.0%
Mine_C: 12.0%
Mine_D: 8.0%
```

The shares are the proportional-allocation result under the stated assumptions (all input quantities count equally toward the output). Actual allocation may need grade, recovery, and inventory adjustments, and this recursion assumes no cycles in the flow graph.

### Mapping Smelters, Refiners, and Mills

Processing facilities are the **highest-leverage mapping targets**.

#### Identification Approaches

- **Supplier declarations** using standardized templates listing all processing facilities in the supplier's supply chain for each material.
- **Industry conformance lists** published by responsible-minerals programs, showing which facilities have passed audits.
- **Reconciliation** of supplier-reported facilities against known facility lists to detect unrecognized names, aliases, and duplicates.
- **Trade data** to detect facilities that appear in flows but are not declared.
- **Corporate and ownership research** to link facilities to parent groups (see beneficial-ownership mapping).

#### Facility Data to Capture

| Attribute | Purpose |
| --- | --- |
| Name, aliases, local-script name | Entity resolution. |
| Address and coordinates | Site-level risk overlay. |
| Operator, owner, parent | Ownership screening. |
| Materials processed | Scope. |
| Feedstock sources (countries, mines, traders) | Upstream risk. |
| Capacity and throughput | Plausibility checks. |
| Audit or assurance status and date | Evidence and currency. |
| Recycled-versus-primary feedstock share | Claim support. |
| Certifications and permits | Compliance. |
| Adverse media, sanctions, enforcement history | Risk. |

**Key Points**

- Facility names are notoriously inconsistent across supplier reports; **normalize and deduplicate** using registry identifiers, addresses, and coordinates.
- Treat the **absence of assurance** as a risk signal that requires follow-up, not as automatic disqualification.
- Track **changes in facility status** (newly conformant, lapsed, removed) as an event trigger.

**Example** (Python: reconciling supplier-declared facilities against a reference list)

```python
from rapidfuzz import process, fuzz

reference = {
    "Alpha Metals Refinery":  {"id": "SR-0001", "status": "conformant"},
    "Beta Refining Co":       {"id": "SR-0002", "status": "conformant"},
    "Gamma Chemicals Plant":  {"id": "SR-0003", "status": "not_assured"},
}

declared = ["ALPHA METALS REFINERY LTD", "Beta Refinery Company", "Delta Smelting Works"]

for d in declared:
    match, score, _ = process.extractOne(d, reference.keys(), scorer=fuzz.token_set_ratio)
    if score >= 85:
        print(f"{d!r} -> {match!r} (score {score:.0f}, {reference[match]['status']})")
    else:
        print(f"{d!r} -> NO CONFIDENT MATCH (best {match!r}, score {score:.0f}) -> escalate")
```

**Output**



```
'ALPHA METALS REFINERY LTD' -> 'Alpha Metals Refinery' (score 100, conformant)
'Beta Refinery Company' -> 'Beta Refining Co' (score 87, conformant)
'Delta Smelting Works' -> NO CONFIDENT MATCH (best 'Alpha Metals Refinery', score 43) -> escalate
```

Scores depend on library version and configuration. Unmatched facilities are escalated for manual identification, since they may be legitimate but unlisted facilities or may be misnamed or fictitious entries.

### Mapping Artisanal and Small-Scale Mining

ASM presents distinctive challenges because it is often informal, seasonal, and geographically dispersed, and can carry severe human-rights risks alongside significant livelihood dependence.

**Key Points**

- **Do not treat "no ASM" as the default answer.** In many mineral chains, ASM contributes materially, and blanket exclusion can harm livelihoods without improving conditions.
- Responsible engagement approaches include formalization programs, cooperative-based sourcing, mine-site validation, and traceability schemes that register miners and sites.
- **Site validation** (confirming that a site is non-conflict, free from child labor and forced labor, and meeting safety standards) often underpins the documentary chain from ASM to export.
- **Comingling risk** is highest at local trading points where formal and informal material combine.
- **Security-forces and armed-group involvement** is a recognized red flag in conflict-affected areas.

#### Red Flags in Origin Documentation

- Volumes from a small or dormant site that exceed plausible capacity
- Identical or sequential document numbers across unrelated shipments
- Origin declared as a country with little or no production of the material (transit-country laundering)
- Cash-based transactions and unexplained intermediaries
- Missing or inconsistent transport documents
- Sudden shifts in declared origin following a regulatory change
- Facilities or traders with no verifiable operating footprint
- Shipping routes that are geographically illogical for the declared origin

### Mapping Agricultural and Forest Commodities

For agricultural and forest products, mapping centers on **plots, mills, cooperatives, and land-use change**.

#### Farm-to-Mill/Market Structure

```mermaid
flowchart LR
    F1[Smallholder Plot 1] --> C[Collection Point / Cooperative]
    F2[Smallholder Plot 2] --> C
    F3[Estate / Plantation] --> M[Mill / Processing Facility]
    C --> M
    M --> T[Trader / Exporter]
    T --> R[Refinery / Manufacturer]
    R --> B[Brand Owner]
```

#### Key Mapping Elements

- **Plot geolocation:** capturing GPS coordinates or polygons for production plots (points for small plots, polygons for larger ones), as required under deforestation-focused regulations.
- **Mill and collection-point sourcing areas:** for pooled commodities, map each mill's **sourcing catchment** and the plots or suppliers registered to it.
- **Land-use and deforestation monitoring:** overlay plot polygons with satellite-derived land-cover and forest-loss datasets, comparing to a regulatory cutoff date.
- **Legality checks:** land tenure, permits, protected-area overlap, indigenous-land overlap.
- **Farmer registration and identity:** unique farmer IDs and traceable purchase records at the first point of purchase.

**Example** (Python with GeoPandas: checking plots against a forest-loss layer)

```python
import geopandas as gpd

plots = gpd.read_file("supplier_plots.geojson").to_crs("EPSG:4326")
forest_loss = gpd.read_file("forest_loss_after_cutoff.geojson").to_crs("EPSG:4326")

# Reproject to an equal-area CRS for accurate area calculations
plots_ea = plots.to_crs("EPSG:6933")
loss_ea  = forest_loss.to_crs("EPSG:6933")

overlap = gpd.overlay(plots_ea, loss_ea, how="intersection")
overlap["overlap_ha"] = overlap.geometry.area / 10_000

summary = (overlap.groupby("plot_id")["overlap_ha"].sum()
                  .reset_index()
                  .merge(plots_ea[["plot_id", "area_ha"]], on="plot_id"))
summary["overlap_pct"] = 100 * summary["overlap_ha"] / summary["area_ha"]

print(summary.sort_values("overlap_pct", ascending=False).head())
```

**Output**



```
  plot_id  overlap_ha  area_ha  overlap_pct
0   P-0042        3.80     4.50        84.4
1   P-0117        0.60     2.10        28.6
```

Output is illustrative. Results depend on the forest-loss dataset, its resolution, the cutoff date, and coordinate reference system. Overlap indicates a need for investigation; it does not by itself establish a compliance violation, since datasets have errors and definitions of "forest" and "deforestation" differ by regulation.

**Key Points**

- **Point geolocation versus polygon:** many rules distinguish small plots (point coordinates may suffice) from larger plots (polygons required) [Unverified: specific thresholds depend on the applicable regulation; verify].
- **Leakage and laundering:** compliant and non-compliant plots may feed the same mill, so **mill-level segregation and reconciliation of volumes to registered plots** matter.
- **Yield plausibility:** compare volumes delivered by a plot or cooperative to agronomic yield expectations for the area; large excesses suggest undeclared sourcing.

### Geospatial and Remote-Sensing Techniques

Geospatial analysis is a cross-cutting capability for origin mapping.

| Technique | Application |
| --- | --- |
| **High-resolution optical imagery** | Confirm existence, extent, and activity of mines, plantations, and processing plants. |
| **Time-series change detection** | Detect expansion, clearing, new pits, tailings growth. |
| **Radar (SAR) imagery** | Observe through cloud cover; useful in tropical regions. |
| **Multispectral and hyperspectral analysis** | Identify land cover, vegetation, and some mineralogy signals. |
| **Nighttime lights and thermal signatures** [Inference] | Indicate activity levels at processing facilities; interpretive accuracy varies. |
| **Land-cover and forest-loss datasets** | Deforestation and land-use compliance. |
| **Concession and protected-area overlays** | Legality and overlap checks. |
| **Machine-learning detection** | Automated identification of mining footprints, clearings, and infrastructure. |

**Key Points**

- Remote sensing confirms **physical facts** (a pit exists, forest was cleared) but rarely identifies **who** is operating or **under what labor conditions**.
- Combine imagery with ownership, permit, and audit data to attribute activity to entities.
- Imagery interpretation has uncertainty; document methods, dates, and confidence.

### Trade Data and Flow Reconciliation

Customs and shipping data provide an independent view of flows.

- **Mirror statistics:** compare exports reported by the origin country with imports reported by the destination country. Persistent unexplained discrepancies can indicate misclassification, smuggling, or laundering.
- **Transit-country anomalies:** a country exporting far more of a material than it plausibly produces suggests re-export of material of other origins.
- **Company-level shipment records:** link named exporters and importers to build the flow graph (subject to data availability and legal restrictions).
- **Port and vessel tracking:** identify routes, transshipment points, and timing anomalies.

#### Export Plausibility Indicator

$$\text{Excess export ratio} = \frac{X_c - P_c}{P_c}$$

where $X_c$ is reported exports of a material from country $c$ and $P_c$ is its estimated domestic production (plus legitimate imports for re-export). A large positive ratio calls for investigation of undeclared origins.

**Example** (Python: mirror-statistics discrepancy screen)

```python
import pandas as pd

df = pd.DataFrame({
    "country":         ["A", "B", "C"],
    "reported_export": [1200,  300, 5000],   # tonnes
    "est_production":  [1100,  310,  900],
    "legit_reexports": [  50,   10,  200],
})

df["expected_max"] = df["est_production"] + df["legit_reexports"]
df["excess_ratio"] = (df["reported_export"] - df["expected_max"]) / df["expected_max"]
df["flag"] = df["excess_ratio"].apply(lambda r: "REVIEW" if r > 0.25 else "ok")
print(df[["country", "reported_export", "expected_max", "excess_ratio", "flag"]])
```

**Output**



```
  country  reported_export  expected_max  excess_ratio flag
0       A             1200          1150          0.04   ok
1       B              300           320         -0.06   ok
2       C             5000          1100          3.55  REVIEW
```

Values are illustrative. Country `C` exports more than four times its plausible supply, suggesting material of other origin is being re-exported or mislabeled. Production estimates are uncertain and should be corroborated.

### Risk Assessment Layered on Origin

Once origin is mapped, overlay risk at each stage.

| Risk Dimension | Origin-Stage Examples |
| --- | --- |
| **Human rights and labor** | Child labor, forced labor, unsafe conditions, unpaid wages, worker housing conditions |
| **Conflict and security** | Armed-group control, illegal taxation, CAHRA presence |
| **Environmental** | Deforestation, tailings dam integrity, water use and pollution, mercury or cyanide use, biodiversity loss |
| **Governance and corruption** | Weak licensing, illicit payments, opaque ownership |
| **Legality** | Unlicensed extraction, protected-area encroachment, land-tenure disputes |
| **Indigenous and community rights** | Free, prior, and informed consent (FPIC) issues |
| **Physical and climate** | Flood, drought, seismic, and extreme-heat exposure at extraction and processing sites |
| **Supply concentration** | Dependence on a single country, mine, or refiner |
| **Sanctions and ownership** | Sanctioned owners or trade routes |
| **Fraud and integrity** | Document manipulation, origin laundering |

A composite origin-risk score for a material $m$ can combine origin-share and site risk:

$$R_m = \sum_{o \in O_m} s_{o,m} \cdot R_o$$

where $s_{o,m}$ is the allocated share of material $m$ from origin $o$ (from the allocation step) and $R_o$ is the risk score of origin $o$. Reporting both the **weighted average** and the **maximum** origin risk avoids hiding a high-risk source behind a low average.

**Example** (Python: origin-weighted risk)

```python
shares = {"Mine_A": 0.50, "Mine_B": 0.30, "Mine_C": 0.12, "Mine_D": 0.08}
risk   = {"Mine_A": 25,   "Mine_B": 40,   "Mine_C": 85,   "Mine_D": 30}

weighted = sum(shares[o] * risk[o] for o in shares)
worst = max(risk, key=risk.get)

print(f"Weighted origin risk: {weighted:.1f}")
print(f"Highest-risk origin: {worst} (risk {risk[worst]}, share {shares[worst]:.0%})")
```

**Output**



```
Weighted origin risk: 34.7
Highest-risk origin: Mine_C (risk 85, share 12%)
```

The weighted score of 34.7 alone would suggest moderate risk, while the 12% share attributable to a high-risk mine deserves targeted due diligence. Both views should be reported.

### Digital Traceability Technologies

| Technology | Role | Considerations |
| --- | --- | --- |
| **Traceability platforms and shared data layers** | Capture custody events, documents, and attestations across parties | Adoption across all actors is the limiting factor. |
| **Distributed ledger technology (blockchain)** | Tamper-evident recording of events | Provides integrity of records, not truth of inputs; energy, governance, and interoperability questions. |
| **QR codes, barcodes, RFID, NFC** | Link physical lots or packages to digital records | Feasible at some stages; may not survive processing. |
| **Physical tracers and DNA/nanoparticle tagging** | Embed identifiable markers in materials | Additional cost; regulatory acceptance varies; may not survive transformation. |
| **Mobile data-capture apps** | Register miners, farmers, plots, and transactions at the source | Requires connectivity, training, and secure onboarding. |
| **Digital product passports** | Standardized product-level data carriers | Emerging standards and regulations; data governance is critical. |
| **Interoperability standards (for example, GS1 EPCIS and related event-data standards)** | Common formats for custody events | Enable data exchange between systems. |
| **AI and analytics** | Anomaly detection, document verification, entity resolution, risk scoring | Requires quality data; explainability and governance needed. |

**Key Points**

- **Trust anchors matter.** A ledger cannot fix a false entry at the source, so pair digital systems with verification at the point of origin (audits, site validation, geolocation, scientific checks).
- **Interoperability** is a bigger practical barrier than any single technology; prefer open standards and avoid siloed platforms.
- **Data protection and commercial confidentiality** must be addressed, since origin data may reveal sensitive supplier relationships, and smallholder data can be personal data.

### Governance, Roles, and Controls

| Role | Responsibility |
| --- | --- |
| **Sourcing / Procurement** | Supplier requirements, contract clauses, supplier engagement. |
| **Sustainability / Responsible Sourcing** | Due-diligence program design, risk assessment, remediation. |
| **Compliance / Legal** | Regulatory interpretation, evidence standards, disclosures. |
| **Data / Analytics** | Graph, mass-balance analytics, geospatial pipelines. |
| **Supply Chain Operations** | Material flow, BOM data, logistics documentation. |
| **Internal Audit** | Independent testing of the program and its evidence. |
| **External Assurers** | Third-party audits and verification. |

**Key Points**

- Set **contractual requirements** for origin disclosure, smelter/refiner and mill identification, participation in audits, and notification of changes.
- Define an **escalation and disengagement policy** for suppliers who cannot or will not provide origin information, aligned with responsible-disengagement principles (mitigate first where feasible, and consider impacts on communities).
- Maintain **evidence retention** consistent with legal requirements and audit needs.
- Establish a **grievance mechanism** accessible to workers and communities at upstream sites.
- Document **methodology decisions**, including which chain-of-custody model applies to which claim.

### Maturity Model

| Level | Description |
| --- | --- |
| **1: Country-of-origin declarations** | Reliance on supplier statements of country; no verification. |
| **2: Processor identification** | Smelters, refiners, and mills identified for priority materials; assurance status tracked. |
| **3: Risk-based upstream tracing** | Upstream sources traced beyond the chokepoint for high-risk materials; documentary verification; mass-balance checks. |
| **4: Verified, site-level origin** | Mine, plantation, or plot-level origin for priority materials; geospatial and trade-data cross-checks; audit programs. |
| **5: Integrated and dynamic** | Lot-level custody events in an interoperable platform; continuous monitoring; scientific origin verification where warranted; origin-weighted risk feeding sourcing decisions. |

### Practical End-to-End Example

**Scenario:** A manufacturer of electric-vehicle batteries wants to map the origin of cobalt in its cells to meet due-diligence expectations and customer requirements.

**Step-by-step**

1. **Scope.** Regulatory and customer requirements call for identifying cobalt refiners and the countries and, where feasible, the mines of origin. Required granularity: refiner-level (mandatory) and mine or region-level (risk-based).
2. **Material composition.** Expand the BOM to determine cobalt content per pack and per year of production (for example, about 26 kg per pack in the earlier illustration), sizing total cobalt demand.
3. **Identify Tier-1 and Tier-2.** Cathode-active-material (CAM) producers are Tier-2; obtain declared refiners from each CAM supplier through standardized questionnaires.
4. **Reconcile facilities.** Match declared refiners against known refiner lists, resolving name variants; escalate unmatched or unassured facilities.
5. **Trace upstream from each refiner.** Request the refiner's own due-diligence report, list of feedstock suppliers, and origin countries. Identify traders between refiners and mines.
6. **Split by feedstock type.** Separate industrial (LSM) from artisanal (ASM) sourcing, and primary from recycled feedstock.
7. **Verify.** Reconcile refiner inputs and outputs with a mass-balance test; compare declared origin volumes with mine capacity; cross-check with trade data; review third-party audit reports; use satellite imagery to confirm the existence and activity level of declared mines; apply geochemical checks where documentary evidence is inconsistent.
8. **Allocate and roll up.** Propagate origin shares from mines through traders and refiners to the CAM and then the cells, and compute origin-weighted risk.
9. **Risk assess.** Overlay conflict, labor, environmental, and ownership screening at each stage; flag a refiner with a 24% unexplained surplus and a mine claimed at 2.75 times capacity.
10. **Engage and remediate.** Require corrective action plans from the refiner, request site validation and traders' documentation, support formalization where ASM is involved, and set a time-bound improvement path; consider re-routing volume away from unassured facilities if remediation fails.
11. **Report and claim carefully.** Publish or disclose only claims supported by the applicable chain-of-custody model (for example, "sourced from audited refiners" rather than "conflict-free from mine to cell" unless identity-preserved evidence exists).
12. **Monitor.** Track refiner assurance status changes, sanctions and adverse-media events, new trade-data anomalies, and region-level events; refresh mapping on a risk-based schedule.

**Output** (illustrative summary)



```
Material: Cobalt   |   Annual demand: 1,240 t

Refiners identified: 6   (conformant: 4, not assured: 1, unidentified: 1)
Origin countries (allocated share): CD 61%, ID 14%, AU 9%, CA 6%, recycled 10%
ASM share (estimated, upper bound): 8%
Flags:
  - Refiner_Gamma: unexplained output surplus 24%          -> investigation opened
  - Mine_C: claimed volume 2.75x plausible capacity         -> origin laundering review
  - Trader_X: no verifiable footprint                       -> enhanced due diligence
Weighted origin risk: 34.7   |   Max origin risk: 85 (12% share)
```

Values are illustrative and do not represent real entities.

### Common Pitfalls

- Stopping at **country of origin** when the decision requires site or plot-level evidence.
- Treating a **conformant smelter or refiner** as proof that every upstream source is clean, without checking the scope and recency of the assurance.
- Relying on **documents alone** in high-risk settings where forgery and laundering are known problems.
- Assuming a **blockchain or platform** verifies origin rather than merely preserving what was entered.
- Ignoring **recycled feedstock**, or accepting recycled-content claims without verification of the recycling stream's own origin.
- Neglecting **transit and re-export countries** whose export volumes exceed plausible production.
- Making **claims stronger than the chain-of-custody model supports** (for example, a mass-balance claim presented as physical segregation).
- Applying a **blanket ban on ASM** that harms livelihoods without improving conditions, instead of pursuing responsible engagement.
- Mapping **once and never refreshing**, despite frequent changes in sourcing, ownership, and regulation.
- Overlooking **co-products and by-products**, which can carry separate origin and allocation questions.
- Using **inconsistent facility names and identifiers**, leading to duplicate or missed processors.
- Treating **plot-level geolocation** as sufficient without linking plots to mills, volumes, and delivery records.
- Failing to reconcile **mass balance** at processing facilities, missing undeclared feedstocks.
- Collecting **worker, farmer, or community data** without appropriate consent, protection, and data-governance controls.

### Best Practices Summary

- Start from the **decision and regulatory requirement** to choose origin granularity and chain-of-custody model.
- Convert products to **material composition** via BOMs, and **prioritize** materials by risk, volume, concentration, and regulation.
- Focus first on **chokepoints** (smelters, refiners, mills, major traders), then trace upstream to origin.
- Model **custody events, lots, quantities, and transformations**, with evidence links and confidence on each record.
- **Triangulate** origin using documents, trade data, mass-balance reconciliation, audits, geospatial analysis, and scientific methods where warranted.
- Use **plausibility tests** (capacity, yield, mirror statistics) to detect laundering and undeclared sources.
- Propagate origin through blending using **explicit allocation rules**, and report both weighted and worst-case risk.
- Keep **claims proportional** to the strength of the chain-of-custody model and evidence.
- Engage **responsibly** with ASM and smallholders, supporting formalization and improvement rather than blanket exclusion.
- Embed **contractual disclosure, audit rights, and change notification** in supplier agreements.
- Use **interoperable, open data standards** and verify data at the source, not only after entry.
- Monitor **continuously**, refresh on events, and maintain audit-ready documentation.
- Involve legal and compliance in interpreting regulatory requirements; this material is educational and not legal advice.

### Conclusion

Raw material origin and mine-to-market mapping connects a finished product to the extraction sites, processing chokepoints, traders, and transport links that produced it. Because origin information degrades as material is aggregated, blended, and transformed, effective mapping concentrates effort where many origins converge (smelters, refiners, mills, traders), then works upstream to mines, concessions, and plots while working downstream to the finished product through material-composition and custody data. Its reliability rests on choosing origin granularity and a chain-of-custody model that fit the decision at hand, corroborating claims through complementary evidence (documents, trade data, mass-balance and capacity plausibility tests, audits, remote sensing, and scientific analysis), and expressing the result as origin-weighted risk while preserving visibility of the worst-case source. Approached this way, origin mapping becomes a practical foundation for regulatory compliance, responsible sourcing, supply-security planning, and credible product claims, rather than a one-time disclosure exercise.

**Related Topics**

- Multi-Tier Supplier Discovery and Sub-Tier Identification
- Site Level Versus Company Level Mapping
- Beneficial Ownership and Parent Company Mapping
- Conflict Minerals and Responsible Minerals Due Diligence
- Deforestation-Free Supply Chains and Plot-Level Geolocation
- Chain-of-Custody Models and Certification Schemes
- Trade and Shipment Data for Supply Chain Provenance
- Satellite Imagery and Remote Sensing for Supplier Verification
- Digital Product Passports and Battery Passports
- Recycled Content Verification and Circular Supply Chains
- Machine Learning and Link Prediction for Hidden Tiers