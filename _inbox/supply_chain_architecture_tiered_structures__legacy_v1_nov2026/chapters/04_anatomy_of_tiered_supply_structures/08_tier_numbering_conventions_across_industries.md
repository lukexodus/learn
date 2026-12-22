## Tier Numbering Conventions Across Industries


### Overview

A **tier number** is an ordinal label describing how far a supplier sits from a reference company in a supply network. The reference company is the **focal firm**, the buyer from whose perspective the network is described (for example, a vehicle maker, an airframe manufacturer, or an apparel brand). A **direct supplier** (Tier 1) sells to the focal firm under its own contract. An **indirect supplier** (Tier 2 and deeper) sells to the focal firm only through other suppliers.

No single international standard defines how tiers are numbered. Each industry, company, regulator, and certification program has developed its own convention. The same word, "Tier 2", can therefore mean a component maker in automotive, a fabric mill in apparel, an API manufacturer in pharmaceuticals, or a second-level subcontractor in construction. Combining tier data from different sources without normalization produces silent errors.

**Key Points**

- A tier number is only meaningful with its reference point, counting origin, and tier basis stated.
- Three common bases exist: **relationship path** (contractual distance), **functional role** (what the supplier does), and **value-chain stage** (where in the transformation sequence it operates).
- Multi-path networks give one supplier several possible tier numbers. A rule (minimum, maximum, or per-path) must be declared.
- Industry conventions are broadly similar in direction (Tier 1 closest to the buyer, higher numbers deeper) but differ in what each tier contains and where labeling stops.
- Several unrelated concepts also use "tier" (criticality tiers, support tiers, data-center tiers, logistics party levels) and must be kept in separate fields.
- Regulation more often uses "direct" and "indirect" or "chain of activities" than numeric tiers.

### What a Tier Number Encodes

Every tier label carries implicit parameters. Making them explicit is the first step of any cross-industry comparison.

| Parameter | Question it answers | Common values |
| --- | --- | --- |
| **Reference point** | Tier relative to whom? | The focal firm (OEM, brand, prime contractor); sometimes a specific program or site |
| **Counting origin** | What number does the focal firm itself get? | Tier 0 (explicitly numbered) or unnumbered, with suppliers starting at Tier 1 |
| **Tier basis** | What defines the tier? | Relationship path, functional role, value-chain stage |
| **Multi-path rule** | Which number applies when several paths exist? | Minimum (shortest path), maximum (longest path), per-path, weighted |
| **Scope** | What does the label apply to? | A supplier overall, a specific item or commodity, a program |
| **Direction** | Upstream or downstream? | Upstream positive numbers; downstream customers numbered separately or with signed values |

**Reading a tier label: checklist**

1. Who is the focal firm?
2. Is the focal firm Tier 0, or are its suppliers Tier 1 with no number for the focal firm?
3. Is the number based on contracts, function, or stage?
4. What happens if a supplier appears at more than one depth?
5. Does the label apply to this supplier for all items, or only one item or program?
6. Is "tier" being used for network position at all, or for criticality, service level, or capability?

### Meanings of "Tier" That Are Not Network Position

| Usage | What the number means | Example | Direction of "importance" |
| --- | --- | --- | --- |
| **Network position** | Distance from the focal firm | Tier 2 supplier of seat foam | Higher number is deeper |
| **Criticality or segmentation tier** | Strategic importance, spend, or risk | "Tier 1 critical vendor" in a vendor risk program | Lower number is more important |
| **Capability or size rank** | Market standing of a provider | "Tier 1 oilfield service company" | Lower number is larger or more capable |
| **Support or service level** | Escalation level | Tier 1/2/3 technical support | Higher number is more specialized |
| **Facility classification** | Redundancy or availability class | Data-center tiers I to IV (Uptime Institute) | Higher number is more resilient |
| **Logistics party level** | Degree of outsourced logistics integration | 1PL, 2PL, 3PL, 4PL | Higher number is more integrated |

A supplier can be a network-position Tier 3 supplier and a criticality "Tier 1" vendor at once. Storing both in a single column corrupts analysis.

### Foundational Convention: Upstream Numbering From a Focal Firm

The dominant convention numbers suppliers by distance upstream from the focal firm $f$. Let $\mathcal{P}(f,v)$ be the set of directed buyer-to-supplier paths from $f$ to supplier $v$, and let $\ell(p)$ be the number of edges in path $p$.

$$T_{\min}(v)=\min_{p\in\mathcal{P}(f,v)}\ell(p)$$



$$T_{\max}(v)=\max_{p\in\mathcal{P}(f,v)}\ell(p)$$

With $T(f)=0$, these satisfy the recurrences $T_{\min}(v)=1+\min_{u\in\mathrm{pred}(v)}T_{\min}(u)$ and $T_{\max}(v)=1+\max_{u\in\mathrm{pred}(v)}T_{\max}(u)$, where $\mathrm{pred}(v)$ is the set of buyers of $v$. $T_{\max}$ is well defined only when the reachable network is acyclic. Networks with circular supply relationships (for example, mutual toll-processing between two firms) need cycle handling before a longest-path tier is meaningful.

The **tier spread** flags convention-sensitive suppliers:

$$\Delta(v)=T_{\max}(v)-T_{\min}(v)$$

When $\Delta(v)>0$, the supplier's tier depends on the multi-path rule. When flow volumes or spend $w_p$ are known per path, a weighted tier can summarize the position:

$$\bar{T}(v)=\frac{\sum_{p}w_p\,\ell(p)}{\sum_{p}w_p}$$

The weighted tier is a heuristic for analysis, not a standard industry measure.

**Signed tiers and downstream numbering.** Downstream customers (distributors, retailers, end users) are not covered by the upstream convention. Some analyses use signed values, with suppliers at $+k$ and customers at $-k$ relative to the focal firm. This is an analytical convention, not a standard [Inference].

**Source normalization.** When a source declares an offset $\delta_s$ for the focal firm's own label (for example, a dataset that labels the focal firm "1" and its suppliers "2"), a canonical value can be recovered as:

$$T_{\text{canon}}=T_{\text{source}}-\delta_s$$

### Tier Basis: Path, Function, or Stage

| Basis | Definition | Strengths | Weaknesses | Typical industries |
| --- | --- | --- | --- | --- |
| **Relationship path** | Number of buyer-supplier links from the focal firm | Objective and computable from contract or transaction data | Depends on how the network is contracted; directed buys distort it | Automotive, defense contracting, construction, regulatory due diligence |
| **Functional role** | Tier names a type of supplier (integrator, component, material) | Intuitive; matches engineering and procurement vocabulary | Same function can occur at different depths; boundaries are fuzzy | Automotive, aerospace |
| **Value-chain stage** | Tier names a stage in the transformation sequence (assembly, fabric, yarn, fiber) | Stable across companies in the same sector; suited to social and environmental programs | Ignores actual contracts; the same stage may be contracted at different depths | Apparel, footwear, food, agriculture, batteries |

Many real programs blend the bases. A brand may say "Tier 1 is final assembly" (stage) while its procurement system records "Tier 1 is whoever we pay" (path).

### Industry Conventions

The diagram shows typical tier mappings across five industries. These are illustrative; any specific company or program may define its tiers differently.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 475" width="900" height="475" role="img" font-family="Arial, Helvetica, sans-serif">
<title>Typical Tier Labels by Industry (svg_diagram)</title>
<rect x="0" y="0" width="900" height="475" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Typical Tier Labels by Industry (svg_diagram)</text>
<rect x="95" y="40" width="156" height="30" rx="4" fill="#263238" />
<text x="173" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#ffffff">Automotive</text>
<rect x="255" y="40" width="156" height="30" rx="4" fill="#263238" />
<text x="333" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#ffffff">Aerospace / Defense</text>
<rect x="415" y="40" width="156" height="30" rx="4" fill="#263238" />
<text x="493" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#ffffff">Apparel / Footwear</text>
<rect x="575" y="40" width="156" height="30" rx="4" fill="#263238" />
<text x="653" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#ffffff">Consumer Electronics</text>
<rect x="735" y="40" width="156" height="30" rx="4" fill="#263238" />
<text x="813" y="60" text-anchor="middle" font-size="12" font-weight="bold" fill="#ffffff">Pharmaceuticals</text>
<rect x="10" y="80" width="80" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="50" y="110" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tier 0</text>
<text x="50" y="126" text-anchor="middle" font-size="10" fill="#111111">focal firm</text>
<rect x="95" y="80" width="156" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="173" y="107" text-anchor="middle" font-size="11" fill="#111111">OEM</text>
<text x="173" y="125" text-anchor="middle" font-size="11" fill="#111111">(vehicle maker)</text>
<rect x="255" y="80" width="156" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="333" y="107" text-anchor="middle" font-size="11" fill="#111111">OEM or prime</text>
<text x="333" y="125" text-anchor="middle" font-size="11" fill="#111111">contractor</text>
<rect x="415" y="80" width="156" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="493" y="107" text-anchor="middle" font-size="11" fill="#111111">Brand or retailer</text>
<text x="493" y="125" text-anchor="middle" font-size="11" fill="#111111">(buyer of finished goods)</text>
<rect x="575" y="80" width="156" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="653" y="107" text-anchor="middle" font-size="11" fill="#111111">Brand owner</text>
<text x="653" y="125" text-anchor="middle" font-size="11" fill="#111111">(product OEM)</text>
<rect x="735" y="80" width="156" height="64" rx="4" fill="#e3f2fd" stroke="#90caf9" />
<text x="813" y="107" text-anchor="middle" font-size="11" fill="#111111">Marketing authorization</text>
<text x="813" y="125" text-anchor="middle" font-size="11" fill="#111111">holder (MAH)</text>
<rect x="10" y="152" width="80" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="50" y="182" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tier 1</text>
<text x="50" y="198" text-anchor="middle" font-size="10" fill="#111111">direct</text>
<rect x="95" y="152" width="156" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="173" y="179" text-anchor="middle" font-size="11" fill="#111111">Systems and modules</text>
<text x="173" y="197" text-anchor="middle" font-size="11" fill="#111111">(seats, brakes, ECUs)</text>
<rect x="255" y="152" width="156" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="333" y="179" text-anchor="middle" font-size="11" fill="#111111">Major structures,</text>
<text x="333" y="197" text-anchor="middle" font-size="11" fill="#111111">systems, engines</text>
<rect x="415" y="152" width="156" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="493" y="179" text-anchor="middle" font-size="11" fill="#111111">Cut-make-trim</text>
<text x="493" y="197" text-anchor="middle" font-size="11" fill="#111111">(assembly factories)</text>
<rect x="575" y="152" width="156" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="653" y="179" text-anchor="middle" font-size="11" fill="#111111">EMS / ODM final</text>
<text x="653" y="197" text-anchor="middle" font-size="11" fill="#111111">assembly</text>
<rect x="735" y="152" width="156" height="64" rx="4" fill="#e8f5e9" stroke="#a5d6a7" />
<text x="813" y="179" text-anchor="middle" font-size="11" fill="#111111">Drug product CMO,</text>
<text x="813" y="197" text-anchor="middle" font-size="11" fill="#111111">packaging</text>
<rect x="10" y="224" width="80" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="50" y="254" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tier 2</text>
<text x="50" y="270" text-anchor="middle" font-size="10" fill="#111111">indirect</text>
<rect x="95" y="224" width="156" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="173" y="251" text-anchor="middle" font-size="11" fill="#111111">Components</text>
<text x="173" y="269" text-anchor="middle" font-size="11" fill="#111111">(sensors, castings)</text>
<rect x="255" y="224" width="156" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="333" y="251" text-anchor="middle" font-size="11" fill="#111111">Sub-assemblies,</text>
<text x="333" y="269" text-anchor="middle" font-size="11" fill="#111111">machined parts</text>
<rect x="415" y="224" width="156" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="493" y="251" text-anchor="middle" font-size="11" fill="#111111">Fabric mills,</text>
<text x="493" y="269" text-anchor="middle" font-size="11" fill="#111111">dyeing, trims</text>
<rect x="575" y="224" width="156" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="653" y="251" text-anchor="middle" font-size="11" fill="#111111">Component makers</text>
<text x="653" y="269" text-anchor="middle" font-size="11" fill="#111111">(ICs, displays)</text>
<rect x="735" y="224" width="156" height="64" rx="4" fill="#fff3e0" stroke="#ffcc80" />
<text x="813" y="251" text-anchor="middle" font-size="11" fill="#111111">API manufacturer</text>
<text x="813" y="269" text-anchor="middle" font-size="11" fill="#111111">(drug substance)</text>
<rect x="10" y="296" width="80" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="50" y="326" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tier 3</text>
<text x="50" y="342" text-anchor="middle" font-size="10" fill="#111111">indirect</text>
<rect x="95" y="296" width="156" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="173" y="323" text-anchor="middle" font-size="11" fill="#111111">Materials</text>
<text x="173" y="341" text-anchor="middle" font-size="11" fill="#111111">(steel, resin, wire)</text>
<rect x="255" y="296" width="156" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="333" y="323" text-anchor="middle" font-size="11" fill="#111111">Raw material and</text>
<text x="333" y="341" text-anchor="middle" font-size="11" fill="#111111">special processes</text>
<rect x="415" y="296" width="156" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="493" y="323" text-anchor="middle" font-size="11" fill="#111111">Yarn spinning,</text>
<text x="493" y="341" text-anchor="middle" font-size="11" fill="#111111">fiber processing</text>
<rect x="575" y="296" width="156" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="653" y="323" text-anchor="middle" font-size="11" fill="#111111">Wafer fabs, materials,</text>
<text x="653" y="341" text-anchor="middle" font-size="11" fill="#111111">chemicals</text>
<rect x="735" y="296" width="156" height="64" rx="4" fill="#fbe9e7" stroke="#ffab91" />
<text x="813" y="323" text-anchor="middle" font-size="11" fill="#111111">Intermediates,</text>
<text x="813" y="341" text-anchor="middle" font-size="11" fill="#111111">excipients</text>
<rect x="10" y="368" width="80" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="50" y="398" text-anchor="middle" font-size="12" font-weight="bold" fill="#111111">Tier 4</text>
<text x="50" y="414" text-anchor="middle" font-size="10" fill="#111111">indirect</text>
<rect x="95" y="368" width="156" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="173" y="395" text-anchor="middle" font-size="11" fill="#111111">Mining, smelting</text>
<text x="173" y="413" text-anchor="middle" font-size="11" fill="#111111">(often unlabeled)</text>
<rect x="255" y="368" width="156" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="333" y="395" text-anchor="middle" font-size="11" fill="#111111">Mining, smelting</text>
<text x="333" y="413" text-anchor="middle" font-size="11" fill="#111111">(often unlabeled)</text>
<rect x="415" y="368" width="156" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="493" y="395" text-anchor="middle" font-size="11" fill="#111111">Ginning, farms,</text>
<text x="493" y="413" text-anchor="middle" font-size="11" fill="#111111">raw fiber</text>
<rect x="575" y="368" width="156" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="653" y="395" text-anchor="middle" font-size="11" fill="#111111">Smelters, refiners,</text>
<text x="653" y="413" text-anchor="middle" font-size="11" fill="#111111">mines</text>
<rect x="735" y="368" width="156" height="64" rx="4" fill="#f3e5f5" stroke="#ce93d8" />
<text x="813" y="395" text-anchor="middle" font-size="11" fill="#111111">Starting materials,</text>
<text x="813" y="413" text-anchor="middle" font-size="11" fill="#111111">raw chemicals</text>
<text x="450" y="458" text-anchor="middle" font-size="12" fill="#111111">Illustrative mappings only. Each company, standard, or program may define tiers differently.</text>
</svg>

The table below summarizes each industry's convention and the quirks that most often cause mislabeling.

| Industry | Reference point | Dominant basis | Tier 1 typically means | Common quirks |
| --- | --- | --- | --- | --- |
| **Automotive** | Vehicle OEM | Path and function | Suppliers of systems, modules, or major assemblies sold directly to the OEM | Labels often stop at Tier 3 (materials). Informal terms such as "Tier 1.5" are not standardized. |
| **Aerospace and defense** | Airframe or engine OEM, or government prime contractor | Path and function | Major structures, systems, and engines; often design-responsible partners | Build-to-print suppliers sit deeper. Special-process providers (heat treat, plating, non-destructive testing) often form their own sub-tier. |
| **Consumer electronics** | Brand owner | Function and stage | Final assembly (EMS or ODM) and sometimes key module vendors | Brands may buy critical components directly, so path tier and functional tier diverge. |
| **Apparel and footwear** | Brand or retailer | Stage | Cut-make-trim (final assembly) factories | Disclosure programs often cover only Tier 1 and Tier 2. Unauthorized subcontracting adds unlisted facilities. |
| **EV batteries** | Vehicle OEM | Stage and function | Cell or pack manufacturers | Direct offtake agreements with refiners or miners bypass intermediate tiers. |
| **Pharmaceuticals** | Marketing authorization holder | Process step | Drug product (finished-dose) manufacturers and packagers | Regulatory vocabulary uses process steps (starting material, intermediate, API), not numeric tiers. |
| **Food and agriculture** | Retailer or brand | Stage | Manufacturers and co-packers | Programs often name stages (mill, crusher, refinery, farm) rather than numbers. |
| **Construction** | Project owner | Path | General contractor or construction manager (relationship to the owner) | "First-tier" and "second-tier" subcontractor are contractual terms with legal consequences. |
| **Government contracting** | Prime contractor | Path | First-tier subcontractors | Reporting and flow-down duties are defined by contract and regulation, not by industry convention. |

#### Automotive

The OEM is the focal firm. **Tier 1** suppliers deliver systems or modules (seating systems, braking systems, electronic control units) directly to the OEM. **Tier 2** suppliers supply components to Tier 1 (sensors, castings, stampings). **Tier 3** suppliers provide basic materials and parts (steel, resin, wire). The convention is mostly path-based, but the vocabulary of "systems, components, materials" reflects functional roles. Informal labels such as "Tier 0.5" or "Tier 1.5" are sometimes used for suppliers that behave like integrators or that straddle tiers, but they have no standard definition [Unverified].

#### Aerospace and Defense

The airframe or engine manufacturer is the focal firm. **Tier 1** suppliers typically provide major structures, systems, or engines. Some take design responsibility and share program risk as partners. **Tier 2** suppliers supply sub-assemblies and machined parts, often build-to-print (manufactured to the customer's drawings). **Tier 3** suppliers include raw material producers and special-process providers, which are commonly accredited through programs such as Nadcap. Quality standards such as AS9100 require organizations to control externally provided products and processes, which in practice leads to flow-down of requirements through the tiers. In government work, the contractual structure uses **prime contractor**, **first-tier subcontractor**, and **lower-tier subcontractor**, and reporting rules for subawards generally apply to the first tier. Flow-down duties (for example, cybersecurity clauses when covered defense information is involved) are defined by contract and regulation. Verify the current clauses with legal counsel.

#### Consumer Electronics

The brand owner is the focal firm. **Tier 1** usually denotes final assembly by an **EMS** (electronics manufacturing services, build-to-specification) or an **ODM** (original design manufacturer, which designs and builds). **Tier 2** denotes component makers (integrated circuits, displays, batteries, connectors). **Tier 3** covers wafer fabrication, materials, and chemicals. **Tier 4** reaches smelters, refiners, and mines. A recurring complication is **directed buy** (or consigned components), where the brand negotiates price and supply with a component vendor while the EMS handles purchasing. Under a path convention that vendor may be Tier 1 or Tier 2 depending on who holds the contract. Distributors add a link without adding a value-chain stage, so many programs exclude them from tier counts and map the manufacturer behind the distributor instead. For conflict minerals, the **smelter or refiner** is a common chokepoint because audits of those facilities cover many upstream buyers.

#### Apparel and Footwear

The brand or retailer is the focal firm. Programs usually number by **stage**. **Tier 1** is cut-make-trim (final assembly). **Tier 2** covers fabric mills, wet processing (dyeing and finishing), and trim suppliers. **Tier 3** covers yarn spinning and fiber processing. **Tier 4** covers raw-material production (farms, ginning, polymer production). Many corporate disclosures list only Tier 1 and a subset of Tier 2. Some programs fold stages together or split them differently, so a brand's "Tier 2" may not match another's [Inference: varies by disclosure program].

#### EV Batteries

The vehicle OEM is the focal firm. **Tier 1** is the pack or cell manufacturer. **Tier 2** covers cell materials (cathode active material, anode material, separator, electrolyte). **Tier 3** covers precursors and refined chemicals. **Tier 4** covers mining and primary processing. OEMs increasingly sign offtake or supply agreements directly with refiners or miners, so path-based tiers and stage-based tiers diverge. Battery due diligence and passport requirements (for example, under the EU Battery Regulation) shape how the deeper tiers are documented, and phase-in dates should be verified.

#### Pharmaceuticals

The marketing authorization holder is the focal firm. Pharma vocabulary typically follows **manufacturing steps**: finished dosage form (drug product), active pharmaceutical ingredient (API), intermediates, and starting materials, with excipients and packaging components alongside. Regulatory guidance on designating API starting materials (ICH Q7 and ICH Q11) informs where full GMP expectations begin, and therefore where companies often draw the deeper-tier boundary. Contract manufacturing organizations (CMOs) are commonly described as Tier 1 when they make the drug product.

#### Food and Agriculture

The retailer or brand is the focal firm. Numeric tiers are less common than named stages: farm, aggregator or cooperative, trader, mill or crusher, refinery, processor, manufacturer. Commodity programs often define traceability targets by stage (for example, traceability to the mill or to the plantation in palm oil programs). Food safety traceability requirements are generally framed as "one step back, one step forward," a direct-neighbor principle that applies at every node rather than a numbering scheme.

#### Construction

The project owner is the reference point. The **general contractor** or construction manager contracts with the owner. **First-tier subcontractors** contract with the general contractor, and **second-tier subcontractors** (sub-subcontractors) contract with them, and so on. Tier terminology here is contractual and legal. Payment, lien, and notice rights often depend on how many contractual steps separate a party from the owner, and the rules vary by jurisdiction.

### Worked Example: One Chain, Two Labelings

Consider a cotton T-shirt chain: Brand → cut-make-trim (CMT) factory → fabric mill → yarn spinner → ginner → farm. Suppose the brand also holds its own supply agreement with the fabric mill (a nominated or directed-buy arrangement), so the fabric mill is reachable by two paths: Brand → fabric mill (length 1) and Brand → CMT → fabric mill (length 2).

| Entity | Stage convention (apparel) | Path tier $T_{\min}$ | Path tier $T_{\max}$ |
| --- | --- | --- | --- |
| CMT factory | Tier 1 | 1 | 1 |
| Fabric mill | Tier 2 | 1 | 2 |
| Yarn spinner | Tier 3 | 2 | 3 |
| Ginner | Tier 4 | 3 | 4 |
| Farm | Tier 4 | 4 | 5 |

The stage convention gives a single stable label per stage, while the path convention gives a range that depends on contracts. A report that mixes the two would show the fabric mill as both Tier 1 and Tier 2. Stage labels group ginning and farming into one raw-material tier here, though some programs split them [Inference].

### Normalizing Tier Labels From Multiple Sources

```mermaid
flowchart TD
    A[Receive tier label from a source] --> B{Focal firm stated?}
    B -- No --> C[Flag as unresolved and request or infer focal firm]
    B -- Yes --> D{Focal firm labeled Tier 0 in source?}
    D -- No --> E[Apply declared offset to normalize]
    D -- Yes --> F{What is the tier basis?}
    E --> F
    F -- Relationship path --> G[Store tier_min and tier_max and path_count]
    F -- Functional role --> H[Map role to canonical functional class]
    F -- Value chain stage --> I[Map stage to canonical stage]
    G --> J[Write canonical record with tier_basis and as_of_date]
    H --> J
    I --> J
    C --> J
```

### Canonical Data Model for Tier Labels

A normalized record keeps the original label alongside the interpreted values so that no information is lost.

| Field | Type | Purpose |
| --- | --- | --- |
| `focal_firm_id` | identifier | Reference point of the tier |
| `supplier_id` | identifier | The supplier being labeled |
| `source_label` | string | Verbatim label as supplied ("Tier 2", "first-tier", "fabric mill") |
| `source_offset` | integer | Declared offset of the source's counting origin |
| `tier_basis` | enum | `path`, `function`, `stage`, or `criticality` |
| `tier_min` | integer | Shortest-path tier (path basis) |
| `tier_max` | integer or null | Longest-path tier; null if the network contains cycles |
| `path_count` | integer | Number of distinct paths from the focal firm |
| `stage_code` | string | Canonical value-chain stage (for stage basis) |
| `item_scope` | string | Item, commodity, or program the label applies to |
| `direction` | enum | `upstream` or `downstream` |
| `as_of_date` | date | Date the relationship was valid |
| `evidence_source` | string | Contract, survey, customs data, or third-party provider |

Keep criticality tiers and network-position tiers in separate fields.

### Practical Example: Computing Path Tiers With Multi-Path Rules

The script computes $T_{\min}$, $T_{\max}$, and the number of paths for each supplier. It uses a topological order of a directed acyclic graph, so each supplier's values are final before they propagate to its own suppliers.

**Example**

```python
from collections import defaultdict, deque

FOCAL = "OEM"

# (buyer, supplier) relationships. D sells directly to the OEM
# and also through A and B.
edges = [
    ("OEM", "A"), ("OEM", "B"), ("OEM", "D"),
    ("A", "C"), ("A", "D"),
    ("B", "D"), ("B", "E"),
    ("C", "F"), ("D", "F"),
    ("E", "G"),
    ("F", "H"),
]

graph = defaultdict(list)
indegree = defaultdict(int)
nodes = set()
for buyer, supplier in edges:
    graph[buyer].append(supplier)
    indegree[supplier] += 1
    nodes.update((buyer, supplier))

# Topological order (Kahn's algorithm); a cycle leaves some nodes unprocessed.
indeg = {n: indegree[n] for n in nodes}
queue = deque(n for n in nodes if indeg[n] == 0)
order = []
while queue:
    n = queue.popleft()
    order.append(n)
    for s in graph[n]:
        indeg[s] -= 1
        if indeg[s] == 0:
            queue.append(s)
if len(order) != len(nodes):
    raise ValueError("Cycle detected: longest-path tiers are undefined")

t_min = {FOCAL: 0}
t_max = {FOCAL: 0}
paths = {FOCAL: 1}
for n in order:
    if n not in t_min:          # not reachable from the focal firm
        continue
    for s in graph[n]:
        t_min[s] = min(t_min.get(s, float("inf")), t_min[n] + 1)
        t_max[s] = max(t_max.get(s, 0), t_max[n] + 1)
        paths[s] = paths.get(s, 0) + paths[n]

print(f"{'supplier':<9}{'t_min':>6}{'t_max':>6}{'paths':>6}  classification")
for n in sorted(t_min, key=lambda x: (t_min[x], x)):
    if n == FOCAL:
        continue
    cls = "direct" if t_min[n] == 1 else "indirect"
    note = " (multi-depth)" if t_min[n] != t_max[n] else ""
    print(f"{n:<9}{t_min[n]:>6}{t_max[n]:>6}{paths[n]:>6}  {cls}{note}")
```

**Output**

```text
supplier  t_min t_max paths  classification
A             1     1     1  direct
B             1     1     1  direct
D             1     2     3  direct (multi-depth)
C             2     2     1  indirect
E             2     2     1  indirect
F             2     3     4  indirect (multi-depth)
G             3     3     1  indirect
H             3     4     4  indirect (multi-depth)
```

**Interpretation**

- `D` is a direct supplier ($T_{\min}=1$) but also reaches the OEM through `A` and `B`, so $T_{\max}=2$. Its label depends on the multi-path rule, which is why both values should be stored.
- `F` has four distinct paths from the OEM (through `D` directly, through `A` then `D`, through `B` then `D`, and through `A` then `C`), so $\Delta(F)=1$.
- A report that shows only $T_{\min}$ would label `F` and `H` as Tier 2 and Tier 3, while a report built on $T_{\max}$ would label them Tier 3 and Tier 4. Both are defensible and neither is wrong, but they must not be mixed.
- This script assumes a single focal firm and an acyclic network, and behavior on real data will depend on data quality and on how relationships are recorded. Networks with cycles need condensation or a different tier definition.

### Regulatory and Standards Notes

Regulations and standards generally avoid numeric tiers. Check current text with legal counsel, since requirements change.

- **German Supply Chain Due Diligence Act (LkSG)** distinguishes a company's own operations, direct suppliers, and indirect suppliers, with indirect suppliers triggered by substantiated knowledge of a possible violation.
- **EU Corporate Sustainability Due Diligence Directive (CSDDD)** uses a "chain of activities" concept rather than tier numbers [Unverified current scope and timelines].
- **Quality standards** such as IATF 16949 (automotive) and AS9100 (aerospace) require control of externally provided products and processes, which in practice leads to flow-down of requirements through the tiers.
- **Government contracting rules** use prime and first-tier or lower-tier subcontractor language, and subaward reporting generally concerns first-tier subawards. Flow-down clauses depend on the contract.
- **Industry assurance programs** for minerals and commodities usually organize by stage (smelter or refiner, mill, plantation) rather than by number.

### Pitfalls and Best Practices

**Pitfalls**

- Treating "Tier 2" as a universal category. It is meaningful only relative to a focal firm, counting origin, and basis.
- Mixing path-based and stage-based labels in one dataset without a `tier_basis` field.
- Mixing criticality tiers, capability ranks, and service levels with network position.
- Assuming a supplier has a single tier when it appears on several paths or in several programs.
- Counting distributors as a tier when they add a link but no value-chain stage (or the reverse, silently dropping them).
- Assuming disclosed supplier lists are complete. Many disclose only Tier 1 and part of Tier 2, and unauthorized subcontracting adds unlisted facilities.
- Copying a tier label from a customer's request into a supplier master record without the focal firm attached.

**Best practices**

1. Record the focal firm, counting origin, basis, and multi-path rule with every tier value.
2. Store $T_{\min}$, $T_{\max}$, and path count (or at least the spread $\Delta$) instead of a single integer.
3. Keep source labels verbatim and derive canonical values separately.
4. Maintain a mapping table of stage names to canonical stages for each industry.
5. Version the tier assignment with an as-of date, since sourcing changes alter tiers.
6. Define a written policy for edge cases (distributors, directed buys, intra-group affiliates, cycles) and apply it consistently.
7. Prioritize deeper-tier effort by risk and regulatory need rather than by tier number.

**Conclusion**

Tier numbering is a shared vocabulary without a shared standard. The direction is consistent (Tier 1 is closest to the focal firm, higher numbers go deeper), but what each tier contains differs by industry, and the basis (path, function, stage) changes what a number means. Reliable multi-tier analysis comes from making the implicit parameters explicit: the focal firm, the counting origin, the basis, the multi-path rule, and the item scope. Storing those parameters, along with the verbatim source label, lets data from automotive, apparel, electronics, pharmaceutical, and construction sources be compared without silent errors.

**Related Topics**

- Direct versus indirect supplier classification and dual-role suppliers
- Multi-tier supply network mapping and graph data models
- Directed buy, nominated suppliers, and tripartite agreements
- Supplier criticality segmentation and vendor risk tiering
- Value-chain stage taxonomies for apparel, food, and battery supply chains
- Flow-down clauses and sub-tier quality requirements
- Traceability, conflict minerals programs, and digital product passports
- Cycle handling and longest-path analysis in supply networks
- Mandatory due diligence regulation and multi-tier scope
- Logistics party levels (1PL to 4PL) and their relationship to supplier tiers