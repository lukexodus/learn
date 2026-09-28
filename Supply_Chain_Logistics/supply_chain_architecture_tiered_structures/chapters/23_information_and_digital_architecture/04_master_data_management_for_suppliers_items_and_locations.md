## Master Data Management for Suppliers, Items, and Locations

### Definition and Scope

Master Data Management (MDM) is the discipline of creating and maintaining a single, authoritative, consistent definition of core business entities — in a multi-tier supply chain context, principally suppliers, items/materials, and locations/facilities — across the full system landscape and, where relevant, across organizational boundaries. MDM directly determines whether the data architecture layer addressed in enterprise architecture layering functions coherently, since inconsistent master data undermines every downstream capability that depends on it: cross-tier visibility, multi-echelon inventory optimization, and integration pattern reliability all assume a shared, accurate master data foundation.

### The Three Core Master Data Domains

**Supplier/Vendor Master Data**

The authoritative record defining each supplier entity: legal identity, qualification and certification status, addresses and contact points, banking/payment terms, and the relationship attributes governing sourcing eligibility (approved commodity categories, quality certifications, compliance status).

**Item/Material Master Data**

The authoritative record defining each SKU, component, or raw material: specifications, unit of measure, classification/commodity codes, packaging data, lead time attributes, and the structural relationships (bill of materials) connecting items to the finished goods or subassemblies they compose.

**Location/Facility Master Data**

The authoritative record defining each physical node in the network: manufacturing plants, distribution centers, supplier hubs, ports, and any other stocking or processing location, including address, capacity attributes, and the network topology relationships connecting locations to one another.

### Why These Three Domains Are Foundational

Nearly every concept addressed elsewhere in this domain depends on the accuracy and consistency of these three master data domains functioning together:

```mermaid
flowchart TD
    A[Supplier Master] -->|"defines qualified source for"| B[Item Master]
    B -->|"defines BOM structure feeding"| C[Cumulative Lead Time Calculation]
    A -->|"defines lead time, location"| C
    D[Location Master] -->|"defines network topology for"| E[Multi-Echelon Inventory Optimization]
    B -->|"defines item attributes for"| E
    A -->|"defines source location for"| D
    D -->|"defines stocking points for"| F[Inventory Positioning Across Tiers]
```

For example, an accurate cumulative lead time calculation (as addressed in lead time cascades and cumulative lead time) requires the item master's bill-of-materials structure, the supplier master's associated lead time attributes for each sourced component, and the location master's transit distances between nodes — a calculation that produces an unreliable result if any one of the three domains contains inconsistent or outdated data.

### Supplier Master Data: Structure and Governance

**Core Data Elements**

- Legal entity identification (tax ID, DUNS number or equivalent business identifier)
- Qualification status and certification records (quality certifications, R2/e-Stewards for reclamation partners as addressed in the reverse supply chain domain, ISO certifications as relevant)
- Commercial terms (payment terms, currency, Incoterms defaults as addressed in inventory ownership and title transfer points)
- Approved commodity/category scope defining what the supplier is authorized to supply
- Risk and performance scorecard data (on-time delivery history, quality metrics)

**Governance Challenge: Duplicate and Fragmented Supplier Records**

A common MDM failure mode is the same physical supplier entity existing as multiple, inconsistent records across different systems or even within the same ERP instance (different subsidiaries or business units onboarding the same supplier independently), undermining aggregate spend visibility and complicating the cross-supplier common-material exposure analysis needed for strategic reserve prioritization, as addressed in strategic reserves and long lead item stocking.

### Item Master Data: Structure and Governance

**Core Data Elements**

- Item identification (part number, often following an internal numbering scheme plus cross-references to supplier or industry-standard part numbers)
- Specifications and engineering attributes (dimensions, material composition, tolerances)
- Unit of measure and packaging/pallet configuration
- Classification codes (commodity code, harmonized system code for customs, as relevant to cross-border waste shipments and general international trade)
- Bill of materials relationships (parent-child structure connecting components to subassemblies to finished goods)
- Lead time and sourcing attributes (standard lead time, preferred/qualified supplier linkage)

**Governance Challenge: Engineering-to-Manufacturing BOM Synchronization**

As noted in the core system landscape discussion, the handoff between PLM's engineering bill of materials and ERP's manufacturing bill of materials is a critical MDM synchronization point; poor governance here is a direct contributor to the obsolescence exposure addressed in inventory obsolescence and write-down exposure, since an item master that does not accurately reflect the current approved design creates risk that inventory is procured or held against an outdated specification.

### Location Master Data: Structure and Governance

**Core Data Elements**

- Location identification and type classification (manufacturing plant, distribution center, supplier hub, customer ship-to location)
- Address and geographic coordinate data
- Capacity attributes (storage capacity, throughput capacity)
- Network relationship data (which locations replenish which other locations, transit lead times between location pairs)
- Operating characteristics (operating hours, handling capabilities, hazmat/regulatory certifications relevant to the location)

**Governance Challenge: Network Topology Currency**

Location master data must be kept current as the physical network evolves (new supplier hubs established, facilities closed or relocated, as addressed in supplier hubs and buffer warehouses), since stale location master data directly undermines the network topology assumptions embedded in multi-echelon inventory optimization models, as addressed in multi-echelon inventory structures.

### MDM Architectural Approaches

**Registry Style (Federated)**

Each source system retains its own local master data, with a central MDM registry maintaining cross-references and identifying which source system's record is authoritative for a given attribute — lower implementation disruption but requires ongoing reconciliation logic to resolve conflicts.

**Consolidation Style**

Master data is aggregated from source systems into a central MDM repository primarily for reporting and analytics purposes, without the central repository becoming the system of record that source systems write back to — useful for cross-tier visibility and reporting but does not eliminate the underlying source-system data quality problem.

**Coexistence Style**

A central MDM hub becomes the authoritative system of record for a given domain, with source systems synchronized bidirectionally against it — higher implementation complexity but provides the strongest data consistency guarantee across the landscape.

**Centralized Style**

All master data creation and maintenance occurs directly within a single central MDM system, with all consuming systems treated as read-only subscribers — the strongest consistency model but requiring the most significant governance and change-management investment to implement across a large existing system landscape.

```mermaid
flowchart LR
    subgraph REGISTRY["Registry Style"]
        R1[ERP local data] -.->|"cross-reference"| RC[Central Registry]
        R2[SCP local data] -.->|"cross-reference"| RC
    end
```

```mermaid
flowchart LR
    subgraph CENTRALIZED["Centralized Style"]
        CC[Central MDM Hub] -->|"authoritative data"| C1[ERP - read only]
        CC -->|"authoritative data"| C2[SCP - read only]
        CC -->|"authoritative data"| C3[WMS - read only]
    end
```

### Cross-Tier MDM Challenges

Unlike internal MDM governance (aligning master data across a single organization's own system landscape), cross-tier master data synchronization — ensuring a shared component's item master data remains consistent between a Tier 1 supplier's system and the OEM's system — involves data governance across organizational boundaries where neither party has direct authority over the other's internal systems.

**Global Data Synchronization Networks**

Industry-level data synchronization initiatives (such as GS1's Global Data Synchronization Network, and industry-specific product data pools) provide a shared, neutral infrastructure for trading partners to publish and subscribe to standardized item master attributes, reducing the need for fully bespoke bilateral item master reconciliation between every pair of trading partners.

[Unverified] The specific current scope, adoption level, and technical architecture of active global data synchronization networks continues to evolve, and current participation and capability details should be verified against the relevant standards body's current publications rather than assumed static.

**Cross-Tier Identifier Alignment**

A foundational cross-tier MDM challenge is aligning item and location identifiers across organizational boundaries — the same physical component may carry a different internal part number at the Tier 1 supplier than at the OEM, requiring an explicit cross-reference mapping (maintained in either party's system or a shared intermediary) to enable any of the visibility, integration, or planning capabilities addressed elsewhere in this domain to function correctly across the tier boundary.

### Illustrative MDM Quality Impact Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 360" font-family="Arial, sans-serif">
<text x="430" y="28" text-anchor="middle" font-size="17" font-weight="bold">Master Data Quality Impact Chain (svg_diagram)</text>
<rect x="40" y="80" width="180" height="60" rx="6" fill="#f4b0b0" stroke="#a12c2c" stroke-width="2" />
<text x="130" y="105" text-anchor="middle" font-size="11" font-weight="bold">Poor Master Data</text>
<text x="130" y="122" text-anchor="middle" font-size="10">Duplicate suppliers, stale BOMs</text>
<rect x="290" y="30" width="180" height="60" rx="6" fill="#f4d9a0" stroke="#a1731e" stroke-width="2" />
<text x="380" y="55" text-anchor="middle" font-size="10">Inaccurate cumulative</text>
<text x="380" y="70" text-anchor="middle" font-size="10">lead time calculation</text>
<rect x="290" y="100" width="180" height="60" rx="6" fill="#f4d9a0" stroke="#a1731e" stroke-width="2" />
<text x="380" y="125" text-anchor="middle" font-size="10">Misaligned safety stock</text>
<text x="380" y="140" text-anchor="middle" font-size="10">in MEIO models</text>
<rect x="290" y="170" width="180" height="60" rx="6" fill="#f4d9a0" stroke="#a1731e" stroke-width="2" />
<text x="380" y="195" text-anchor="middle" font-size="10">Failed cross-tier</text>
<text x="380" y="210" text-anchor="middle" font-size="10">integration transactions</text>
<rect x="580" y="100" width="220" height="60" rx="6" fill="#f4d9df" stroke="#a12c4a" stroke-width="2" />
<text x="690" y="125" text-anchor="middle" font-size="11" font-weight="bold">Stockouts, excess inventory,</text>
<text x="690" y="142" text-anchor="middle" font-size="11" font-weight="bold">obsolescence write-downs</text>
<line x1="220" y1="100" x2="290" y2="60" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="220" y1="110" x2="290" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="220" y1="120" x2="290" y2="200" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="470" y1="60" x2="580" y2="120" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="470" y1="130" x2="580" y2="130" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
<line x1="470" y1="200" x2="580" y2="140" stroke="#333" stroke-width="1.5" marker-end="url(#a7)" />
</svg>

### MDM Governance Roles and Processes

**Data Stewardship**

Designated data stewards (typically functional experts, e.g., a procurement analyst for supplier master, an engineer for item master) are responsible for reviewing and approving changes to master data records, providing a governance checkpoint against uncontrolled proliferation of duplicate or inconsistent records.

**Data Quality Rules and Validation**

Automated validation rules (mandatory field completion, format standardization, duplicate-detection logic run against new supplier or item creation requests) reduce the rate at which poor-quality master data enters the system landscape in the first place, complementing after-the-fact data cleansing efforts.

**Change Management and Approval Workflow**

Formal workflow processes (often implemented through the MDM platform itself or through CLM/PLM system workflow capability, as addressed in core system landscape) govern who can request, approve, and implement changes to master data, particularly critical for item master changes tied to engineering change orders given the direct obsolescence exposure consequences.

### Key Points

- Master Data Management for suppliers, items, and locations provides the foundational data layer that nearly every other capability addressed in this domain depends on, including cumulative lead time calculation, multi-echelon inventory optimization, and cross-tier visibility.
- The three core domains — supplier master, item master, and location master — are structurally interconnected, with supplier and location data feeding lead time and network topology calculations that in turn depend on item master bill-of-materials accuracy.
- MDM architectural approaches range from federated registry style (lower disruption, ongoing reconciliation burden) to fully centralized style (strongest consistency, highest implementation investment), with coexistence and consolidation styles as intermediate options.
- Cross-tier MDM introduces challenges beyond internal governance, particularly identifier misalignment between organizations and the absence of unilateral authority over a trading partner's internal master data, partially addressed through industry data synchronization network initiatives.
- Poor master data quality propagates directly into operational consequences — inaccurate lead time calculations, misaligned multi-echelon safety stock, and failed cross-tier integration transactions — ultimately manifesting as stockouts, excess inventory, or obsolescence write-downs.

**Related Topics**

- Enterprise Architecture Layers: Business, Application, Data, and Technology
- Core System Landscape: ERP, SCM, MES, WMS, TMS, SRM, PLM, and CLM
- Integration Patterns: EDI, API, iPaaS, and Event Driven Architecture
- Lead Time Cascades and Cumulative Lead Time
- Inventory Obsolescence and Write Down Exposure
- GS1 Global Data Synchronization Network and Industry Data Pools