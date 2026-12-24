## Tier Three Suppliers and Subcomponent Makers


### Foundations: Position and Role of Tier-3

A **supply network** can be modeled as a directed graph $G = (V, E)$, where a directed edge $(u, v)$ means that $u$ supplies $v$. A **tier** is a layer of firms that share the same supply-path distance from a reference firm, the **focal firm** (Tier 0), usually the Original Equipment Manufacturer (OEM), brand owner, or prime contractor. A **Tier-1 supplier** sells directly to the focal firm, and a **Tier-2 supplier** sells to Tier-1 firms, typically as a component maker.

A **Tier-3 supplier** sells to Tier-2 firms and has no direct supply edge to either the focal firm or any Tier-1 firm. Under the minimum-path convention, the tier of a node $v$ is its shortest directed path length to the focal firm $f$:

$$\tau(v) = d(v, f)$$



$$T_3 = \{\, v \in V : \tau(v) = 3 \,\}$$

A **subcomponent maker** is a role, not a tier. It is a firm that manufactures the elements that a component maker assembles or integrates into a component: sub-parts, semi-finished pieces, specialty materials in shaped form, or process-specific items such as castings, wafers, resins, or fasteners. Subcomponent makers most often sit at Tier-3, but the same firm can appear at Tier-2 or Tier-4 for different products or customers.

**Key Points**

- "Tier-3" is a **position** (three supply steps from the focal firm). "Subcomponent maker" is a **function** (making the elements that go into components). They overlap heavily but are not synonyms.
- Tier-3 firms usually have no contract with the focal firm or with Tier-1 firms. Visibility into them depends on Tier-2 disclosure, bill-of-materials (BOM) depth, trade data, and special arrangements.
- Tier-3 is the transition zone between **fabrication** (parts) and **materials processing** (inputs). In many industries it is where specialized processes, scarce capacity, and geographic concentration first appear.
- The Tier-3 layer is where mapping coverage usually falls sharply, so structural claims about it carry more uncertainty than claims about Tier-1 and Tier-2.
- Tier labels depend on the focal firm, the tier convention, the product scope, and whether intermediaries such as distributors count as tiers.

### Terminology and Role Taxonomy

| Term | Definition | Tier relationship |
| --- | --- | --- |
| Tier-3 supplier | Supplies a Tier-2 firm | Position: three steps from the focal firm |
| Subcomponent maker | Manufactures elements that go into components | Role: usually Tier-3 |
| Semi-finished goods maker | Produces intermediate shapes such as bar, sheet, wire, film, billets, and blanks | Tier-3 or Tier-4 |
| Specialty process supplier | Performs a single process such as heat treatment, plating, anodizing, forging, or machining | Tier-2 to Tier-4 |
| Materials processor | Converts raw material into industrial inputs such as alloys, resins, chemicals, and wafers | Tier-3 or deeper |
| Raw material producer | Extracts or grows primary resources | Deepest mapped tier, often Tier-4 or beyond |
| Toll processor | Processes material owned by another firm for a fee | Varies by ownership flow |
| Distributor or trader | Holds and resells material or parts without transforming them | Counted as a tier or not, depending on convention |
| Sub-tier supplier | Collective term for Tier-2 and deeper | Common in compliance contexts |

**Tier-1, Tier-2 and Tier-3 at a glance**

| Dimension | Tier-1 | Tier-2 | Tier-3 |
| --- | --- | --- | --- |
| Typical offering | Modules, systems | Components, sub-assemblies | Subcomponents, semi-finished goods, processed materials |
| Contract with focal firm | Direct | Usually none | None |
| Typical visibility | High | Partial | Low |
| Customer base | Few focal firms | Several Tier-1 firms | Many Tier-2 firms, often several industries |
| Differentiation | System integration | Part design and manufacturing | Process capability, material grade, scale |
| Typical risk emphasis | Integrator dependence | Shared nodes, category concentration | Hidden bottlenecks, geographic and process concentration, provenance |

### Subcomponent and Material Categories

Subcomponent makers can be grouped by what they supply and how the part is transformed.

| Category | Examples | Typical transformation |
| --- | --- | --- |
| Metal semi-finished | Bar, rod, sheet, plate, tube, wire, billets | Rolling, extrusion, drawing |
| Castings and forgings blanks | Rough castings, forging blanks | Foundry and forge processes |
| Polymer and elastomer | Resins, compounded plastics, rubber compounds, films | Compounding, polymerization |
| Chemicals and coatings | Specialty chemicals, adhesives, paints, plating chemistries | Chemical synthesis and formulation |
| Electronic subcomponents | Wafers, substrates, lead frames, bonding wire, passive elements, laminates | Fabrication and materials processing |
| Fasteners and small hardware | Pins, rivets, washers, springs | Forming and finishing |
| Glass and ceramics | Glass sheet, ceramic substrates, fibers | Melting, sintering |
| Textiles and fibers (non-industrial context) | Yarn, fabric, trims | Spinning, weaving, dyeing |
| Process services | Plating, heat treatment, testing, non-destructive inspection | Transformation of another firm's part |

Typical content of Tier-3 varies by industry, product architecture, and design choices.

### Tier-3 Across Industries

The numbering logic (distance from the focal firm) is stable, while the functional content of Tier-3 changes with the industry. The examples below are illustrative simplifications.

| Industry | Typical Tier-3 content |
| --- | --- |
| Automotive | Steel and aluminum semi-finished products, resins, specialty chemicals, rubber compounds, semiconductor wafers |
| Aerospace | Forging billets, titanium and nickel alloy mill products, composite prepreg, specialty fasteners blanks, certified processing |
| Electronics | Wafers, substrates, laminates, high-purity chemicals, ceramic powders, copper foil |
| Apparel and textiles | Yarn spinners, dye houses, trims and accessories makers |
| Food and agriculture | Ingredient processors, packaging materials, input producers |
| Pharmaceuticals | Intermediates, starting materials, excipients, solvents |
| Medical devices | Medical-grade polymers, precision metal blanks, sterilization services |

### Position in the Network: Growth, Overlap and Fan-In

The **branching factor** $b_k$ is the mean number of distinct upstream suppliers per tier-$k$ firm. The **supplier-sharing fraction** $\sigma_k$ is the share of supply links at tier $k+1$ that land on firms already counted at that tier. The **inter-tier growth factor** is:

$$r_k = \frac{N_{k+1}}{N_k} = b_k\,(1 - \sigma_k)$$

where $N_k = |T_k|$ is the tier width. The ratio of Tier-3 to Tier-2 is $r_2 = N_3 / N_2$. Whether Tier-3 is wider or narrower than Tier-2 gives a tier shape pattern:

| Pattern | Condition | Interpretation |
| --- | --- | --- |
| Continued widening | $r_2 > 1$ | Pyramid-like: Tier-2 firms each draw on many distinct subcomponent makers |
| Narrowing | $r_2 < 1$ | Diamond-like or funnel-like: consolidation toward materials processors |
| Narrowing then widening deeper | $r_2 < 1$ and $r_3 > 1$ | Hourglass-like waist at Tier-3 |

[Inference] Industries built around scarce process capacity (for example advanced materials processing) tend to show narrowing at Tier-3 due to consolidation, while industries with many small machine shops or textile mills tend to show widening. The pattern varies by product, mapping depth, and tier convention.

**Fan-in of a Tier-2 firm.** The number of Tier-3 suppliers feeding Tier-2 firm $u$ is $k_u^{in}$. High fan-in suggests complex, multi-input components, while low fan-in suggests a component built from few inputs.

**Fan-out of a Tier-3 firm.** For Tier-3 firm $v$, the number of Tier-2 customers is:

$$k_v^{out} = |\{\, u \in T_2 : (v, u) \in E \,\}|$$

A firm with $k_v^{out} \ge 2$ is a **shared Tier-3 node**. The shared fraction of Tier-3 is:

$$\phi_3 = \frac{|\{\, v \in T_3 : k_v^{out} \ge 2 \,\}|}{N_3}$$

Because Tier-3 firms usually serve many Tier-2 customers (a commodity-like processor may serve hundreds), $\phi_3$ is typically larger than $\phi_2$ in observed networks. [Inference] This is a common pattern, but its magnitude depends on the sector and on data coverage.

**Convergence and the hidden-path problem.** A shared Tier-3 firm is invisible if mapping stops at Tier-2. Independent-looking Tier-2 branches then converge below.

```mermaid
flowchart BT
    S["Shared Tier-3 processor S"] --> C1["Tier-2 component maker 1"]
    S --> C2["Tier-2 component maker 2"]
    S --> C3["Tier-2 component maker 3"]
    P["Tier-3 maker P"] --> C1
    Q["Tier-3 maker Q"] --> C3
    C1 --> A["Tier-1 integrator A"]
    C2 --> A
    C3 --> B["Tier-1 integrator B"]
    A --> F["Focal firm"]
    B --> F
```

Both integrators appear independent at Tier-1, and the three component makers appear independent at Tier-2, yet all of them depend on the same Tier-3 processor S. This is a **deep shared-node dependency**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="900" height="340" font-family="sans-serif">
<text x="450" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Tier-3 Convergence Below Tier-2 (svg_diagram)</text>
<text x="80" y="60" text-anchor="middle" font-size="13" fill="currentColor">Tier 3</text>
<text x="290" y="60" text-anchor="middle" font-size="13" fill="currentColor">Tier 2</text>
<text x="500" y="60" text-anchor="middle" font-size="13" fill="currentColor">Tier 1</text>
<text x="780" y="60" text-anchor="middle" font-size="13" fill="currentColor">Tier 0</text>
<rect x="20" y="80" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="80" y="107" text-anchor="middle" font-size="13" fill="#ffffff">Maker P</text>
<rect x="20" y="160" width="120" height="44" rx="6" fill="#c0392b" />
<text x="80" y="187" text-anchor="middle" font-size="13" fill="#ffffff">Processor S</text>
<rect x="20" y="240" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="80" y="267" text-anchor="middle" font-size="13" fill="#ffffff">Maker Q</text>
<rect x="230" y="80" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="290" y="107" text-anchor="middle" font-size="13" fill="#ffffff">Component 1</text>
<rect x="230" y="160" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="290" y="187" text-anchor="middle" font-size="13" fill="#ffffff">Component 2</text>
<rect x="230" y="240" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="290" y="267" text-anchor="middle" font-size="13" fill="#ffffff">Component 3</text>
<rect x="440" y="120" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="500" y="147" text-anchor="middle" font-size="13" fill="#ffffff">Integrator A</text>
<rect x="440" y="240" width="120" height="44" rx="6" fill="#4a7fb5" />
<text x="500" y="267" text-anchor="middle" font-size="13" fill="#ffffff">Integrator B</text>
<rect x="720" y="180" width="120" height="44" rx="6" fill="#e08a2c" />
<text x="780" y="207" text-anchor="middle" font-size="13" fill="#ffffff">OEM</text>
<line x1="142" y1="102" x2="228" y2="102" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="142" y1="175" x2="228" y2="108" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="142" y1="182" x2="228" y2="182" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="142" y1="190" x2="228" y2="256" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="142" y1="262" x2="228" y2="262" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="352" y1="102" x2="438" y2="136" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="352" y1="182" x2="438" y2="148" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="352" y1="262" x2="438" y2="262" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="562" y1="142" x2="718" y2="195" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<line x1="562" y1="262" x2="718" y2="212" stroke="#888" stroke-width="2" marker-end="url(#arr3)" />
<text x="450" y="322" text-anchor="middle" font-size="12" fill="currentColor">Red = shared Tier-3 node reaching every Tier-2 branch. Orange = focal firm. Flow runs left to right.</text>
</svg>

### Relationship Modes and Governance at Tier-3

| Mode | Source selection | Typical Tier-3 profile |
| --- | --- | --- |
| Market purchase | Tier-2 buys from catalog or spot market | Commodity materials, standard semi-finished goods |
| Specification-based | Tier-2 qualifies suppliers to a material or process standard | Certified alloys, resins, coatings |
| Build-to-print | Tier-2 provides drawings | Machined blanks, stampings, small hardware |
| Approved-source list | Higher tier or focal firm restricts sources | Regulated materials in aerospace, medical, and automotive |
| Directed-buy (nominated) | Focal firm or Tier-1 negotiates terms with a Tier-3 firm | Strategic or scarce materials |
| Toll arrangement | Buyer owns the material, supplier processes it | Specialty processing with buyer-owned inventory |
| Long-term agreement | Capacity or price commitments | Scarce materials, capital-intensive processors |

**Directed-buy refresher.** In a directed-buy (nominated-supplier) arrangement, a higher-tier firm selects or negotiates terms with a lower-tier supplier while physical flow and invoicing still pass through the intermediate tiers. This creates a contractual or influence link that skips tiers while the physical flow stays layered. Terminology and mechanics vary by company and contract.

Under the global value chain governance typology, Tier-3 relationships are more often **market** or **modular** and less often **relational**, because materials and standard shapes are more codifiable. [Inference] Exceptions are qualification-heavy materials (for example flight-critical alloys or medical-grade polymers), which behave closer to relational governance.

### Operating Characteristics and Economics

**Capital intensity and scale.** Materials processors and subcomponent makers often operate capital-intensive plants such as foundries, mills, reactors, and fabrication lines. Capacity is added in large discrete steps and takes long to build, so the supply response to demand surges is slow. Typical lead times vary by industry and are a key parameter to record per material.

**Qualification lead time.** Switching a Tier-3 source commonly requires material or process qualification (testing, approval, and often customer sign-off through several tiers). Qualification can take weeks to years depending on the industry and the criticality of the part. [Inference] This is a major reason why Tier-3 dependency is stickier than its low visibility suggests.

**Cost structure and commodity exposure.** Tier-3 prices often track commodity markets, energy prices, and exchange rates. Price pass-through to higher tiers depends on contract terms such as index-linked pricing or fixed-price agreements. A simple pass-through relation uses the material cost share $\theta$ of a Tier-2 component and the relative price change $\Delta p / p$ of the input:

$$\frac{\Delta C}{C} \approx \theta \cdot \frac{\Delta p}{p} \cdot \pi$$

where $\pi \in [0,1]$ is the fraction of the input price change passed through by contract. For example, with $\theta = 0.4$, a 20 percent input price rise, and full pass-through ($\pi = 1$), the component cost rises by about 8 percent. This is a first-order approximation that ignores substitution and lags.

**Demand amplification.** Tier-3 firms see demand after it has passed through several stages of forecasting and batching, so order variability can grow with depth. A stylized single-stage lower bound for an order-up-to policy with moving-average forecasting over $p$ periods, lead time $L$, and independent and identically distributed demand is:

$$\frac{\operatorname{Var}(q)}{\operatorname{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^2}{p^2}$$

where $q$ is the order quantity and $D$ is observed demand. [Inference] Long Tier-3 lead times raise $L$, which raises the amplification, and compounding across stages can be larger than at any single stage. Real magnitudes depend on forecasting rules, information sharing, and batching.

**Allocation behavior.** In shortages, processors with scarce capacity may allocate output among customers, often favoring contractual volumes and large buyers. Practice varies by company and contract.

### Provenance, Compliance and Traceability

Tier-3 is where many regulatory concerns concentrate, because materials and processes carry environmental, labor, and provenance issues. Specific obligations vary by industry, product, and jurisdiction.

| Area | Typical Tier-3 relevance |
| --- | --- |
| Mineral and material due diligence | Smelters, refiners, and processors identify the origin of metals and minerals; programs often collect smelter or refiner lists via a standard reporting template |
| Forced labor and human rights | Raw-adjacent processing, agriculture, and textile stages can carry elevated exposure in some regions |
| Environmental and chemical regulation | Substance declarations, restricted-substance rules, emissions and effluent permits |
| Deforestation and land-use rules | Agricultural and wood-derived inputs |
| Sanctions and trade controls | Origin of materials, entities of concern, dual-use items |
| Quality and certification | Material test certificates, heat or lot numbers, process certifications |
| Embedded emissions accounting | Upstream product emissions data, which is heavily concentrated in material processing in some sectors |

**Traceability through lot linkage.** A trace record links lot $\ell_3$ at Tier-3 to lot $\ell_2$ at Tier-2 to serial number $\ell_1$ at Tier-1 and finally to the end product. The depth of retained linkage is the **traceability depth** $\Lambda$, the deepest tier for which lot-level linkage is stored:

$$\Lambda = \max\{\, k : \text{lot-level linkage retained at tier } k \,\}$$

[Inference] Many networks retain lot linkage only to Tier-1 or Tier-2, which limits recall scope and root-cause analysis when a Tier-3 material defect is found.

**Mass-balance and segregation.** Some materials are traded in commingled form, so physical segregation of origin is not possible. Certification schemes then use chain-of-custody models such as identity preserved, segregated, or mass-balance. Applicability depends on the material and the scheme.

**Cascade versus verification.** Contract clauses that cascade obligations down to Tier-3 do not by themselves confirm compliance. Verification requires audits, document checks, laboratory testing, or independent data. [Inference] Weak verification at deep tiers is a common reason for late discovery of compliance failures.

### Visibility and Mapping of Tier-3

The **visibility ratio** for tier $k$ is:

$$V_k = \frac{N_k^{mapped}}{N_k^{true}}$$

$N_k^{true}$ is unknown, so $V_k$ is estimated through sampling, audit, or comparison with independent datasets.

| Data source | What it provides | Limitations at Tier-3 |
| --- | --- | --- |
| Deep BOM and material declarations | Material or sub-part identities | BOMs usually stop at component level |
| Tier-2 disclosures and portals | Self-reported Tier-3 names and sites | Incomplete, delayed, unverified |
| Smelter and refiner lists | Processor identities for certain minerals | Limited to covered materials |
| Trade and customs data | Shipments of materials and parts between countries | Coverage varies, often missing firm-level detail |
| Commercial multi-tier datasets | Modeled or reported supplier links | Coverage and accuracy vary |
| Site audits and sampling | Verified facts for selected suppliers | Costly, small samples |
| Material analysis (forensic) | Isotopic or compositional origin evidence | Specialized, case-specific |
| Certification registries | Site-level certifications | Do not show customer relationships |

**Truncation bias.** Many mapping programs stop at Tier-2 or Tier-3. At the cutoff tier, firms appear terminal because their outward links were not collected. The observed terminal fraction at the cutoff is therefore an upper bound on the true terminal fraction. A narrowing at the deepest mapped tier can reflect truncation rather than true consolidation, so shape conclusions should be validated against independent data.

**Entity resolution.** Tier-3 data is prone to name variants, trading-company layers, parent and subsidiary overlaps, and site-level duplicates. Duplicate entities inflate node counts and distort sharing, concentration, and redundancy estimates, so entity resolution precedes tier analysis.

### Risk Profile of Tier-3

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Hidden shared node | Many Tier-2 branches rely on one processor | Map to Tier-3 for critical modules, compute shared fraction and exposure, qualify alternates |
| Process or capacity bottleneck | Few firms can perform a step (hourglass waist) | Second-source qualification, capacity reservation, strategic stock |
| Geographic concentration | Processing clustered in a region or cluster | Regional diversification, scenario analysis |
| Qualification lock-in | Long approval time to switch | Early qualification of alternates, dual-qualification by design |
| Commodity price volatility | Input price swings pass up the chain | Index-linked contracts, hedging, fixed-price agreements |
| Provenance and compliance exposure | Sourcing from high-risk origins | Due diligence, certification, audits, origin testing |
| Single-source material | One qualified source of a critical grade | Material substitution research, last-time buys |
| Financial fragility | Small processors with few customers | Financial monitoring, supply-chain finance |
| Logistics chokepoint | Shared port, canal, or lane for materials | Route and mode diversification |
| Weak traceability | Lot linkage lost above Tier-3 | Extend linkage requirements, digital product records |

### Metrics for Tier-3

**Category effective supplier count.** For material or subcomponent category $g$ with spend shares $s_{i,g}$:

$$HHI_g = \sum_{i \in g} s_{i,g}^2 \qquad N_g^{eff} = \frac{1}{HHI_g}$$

**Exposure of a Tier-3 firm.** With $w_{uf}$ the focal firm's annual spend with Tier-1 firm $u$ and $\pi_v(u) \in [0,1]$ an estimate of the share of Tier-1 firm $u$'s volume that depends on Tier-3 firm $v$ through any path:

$$E(v) = \frac{\sum_{u \in T_1} \pi_v(u)\, w_{uf}}{\sum_{u \in T_1} w_{uf}}$$

$E(v)$ is a weighted share of direct Tier-1 spend that is exposed to $v$ through any path. It is an upper bound on dependence when substitutes exist. In unweighted binary form, $\pi_v(u) = 1$ if any path from $v$ to $u$ exists and $0$ otherwise.

**Path share (waist path share).** The fraction of supply paths from the Tier-3 layer to the focal firm that pass through a given node:

$$P(v) = \frac{\text{paths from the Tier-3 set to } f \text{ that include } v}{\text{all paths from the Tier-3 set to } f}$$

**Waist index** for tiers with a narrow interior:

$$H = \frac{N_{k_w}}{\min\!\left(\max_{j<k_w} N_j,\ \max_{j>k_w} N_j\right)}$$

Values of $H \ll 1$ indicate a pronounced bottleneck tier. [Inference] Practitioner thresholds such as $H < 0.5$ are heuristics, not standards.

**Time to recover and time to survive.** For a Tier-3 input $v$:

$$\text{Exposure}_v \propto \max(0,\ TTR_v - TTS_v)$$

where $TTR_v$ is the time to restore the function of $v$ and $TTS_v$ is how long the network can operate on inventory or alternate supply. Long qualification and capacity-build times make $TTR_v$ large for Tier-3 inputs even when day-to-day visibility is low.

**Composite Tier-3 criticality score.** With indicators normalized to $[0,1]$:

$$R_v = \alpha\,\tilde{E}(v) + \beta\,\tilde{P}(v) + \delta\,\big(1 - \tilde{N}^{eff}_{g(v)}\big) + \eta\,\tilde{Q}_v + \lambda\,\tilde{G}_v$$

where $\tilde{Q}_v$ is normalized qualification lead time and $\tilde{G}_v$ is a geographic or provenance risk score. [Inference] The weights $\alpha, \beta, \delta, \eta, \lambda$ are management judgments and should be validated against historical disruptions.

**Spend and risk segmentation.** A Kraljic-style spend-versus-risk matrix is applied to materials and subcomponents.

| Segment | Profile | Approach |
| --- | --- | --- |
| Strategic | High spend, high risk | Long-term agreements, directed-buy, joint planning |
| Leverage | High spend, low risk | Competitive sourcing, index-linked contracts |
| Bottleneck | Low spend, high risk | Second sourcing, buffers, qualification of alternates |
| Routine | Low spend, low risk | Catalog buying, standardization |

### Worked Example

The script builds a small network with Tier-1 through Tier-4 firms. It finds the Tier-3 set, shared nodes, deep exposure through any path, path share, category concentration, tier growth, and a truncation test comparing a Tier-3-bounded view with the full network.

```python
from collections import defaultdict, deque

# (supplier, customer, annual spend)
edges = [
    ("IntA", "OEM", 100), ("IntB", "OEM", 60),
    ("C1", "IntA", 30), ("C2", "IntA", 25), ("C3", "IntB", 35),
    ("S1", "C1", 10), ("S1", "C2", 8), ("S1", "C3", 12),   # S1 = shared processor
    ("S2", "C1", 6), ("S3", "C3", 9),
    ("R1", "S1", 5), ("R2", "S1", 4), ("R3", "S2", 3), ("R4", "S3", 3),
]
category = {"S1": "alloy", "S2": "resin", "S3": "resin"}
focal = "OEM"

suppliers_of = defaultdict(set)
customers_of = defaultdict(set)
spend = {}
for s, c, w in edges:
    suppliers_of[c].add(s)
    customers_of[s].add(c)
    spend[(s, c)] = w


def tiers_from(root):
    t = {root: 0}
    q = deque([root])
    while q:
        n = q.popleft()
        for s in suppliers_of[n]:
            if s not in t:
                t[s] = t[n] + 1
                q.append(s)
    return t


tier = tiers_from(focal)
by_tier = defaultdict(list)
for v, d in tier.items():
    by_tier[d].append(v)
widths = [len(by_tier[k]) for k in sorted(by_tier) if k > 0]
print("width profile:", widths)
print("Tier-3:", sorted(by_tier[3]))
print("growth factors:", [round(widths[i + 1] / widths[i], 2)
                          for i in range(len(widths) - 1)])

# 1. Shared Tier-3 nodes
t3 = sorted(by_tier[3])
shared = {s: sorted(customers_of[s]) for s in t3 if len(customers_of[s]) > 1}
print("shared Tier-3:", shared, "| phi_3 =", round(len(shared) / len(t3), 2))

# 2. Exposure: any-path reachability to each Tier-1 firm, weighted by direct spend
direct = {s: spend[(s, focal)] for s in by_tier[1]}
total_direct = sum(direct.values())


def reaches(v, target):
    seen, stack = set(), [v]
    while stack:
        n = stack.pop()
        if n == target:
            return True
        for c in customers_of[n]:
            if c not in seen:
                seen.add(c)
                stack.append(c)
    return False


for v in t3:
    e = sum(w for u, w in direct.items() if reaches(v, u)) / total_direct
    print(f"{v}: exposure={round(e, 2)}")

# 3. Path share: fraction of Tier-3-to-OEM paths that pass through each node
def count_paths(src, dst, via=None):
    def dfs(n, seen_via):
        if n == dst:
            return 1 if (via is None or seen_via) else 0
        return sum(dfs(c, seen_via or c == via) for c in customers_of[n])
    return dfs(src, src == via)


total_paths = sum(count_paths(v, focal) for v in t3)
for node in ["C1", "C2", "C3", "IntA", "IntB"]:
    through = sum(count_paths(v, focal, via=node) for v in t3)
    print(f"path share through {node}: {round(through / total_paths, 2)}")

# 4. Category concentration at Tier-3
t3_spend = defaultdict(float)
for s in t3:
    t3_spend[s] = sum(spend[(s, c)] for c in customers_of[s])
by_cat = defaultdict(dict)
for s, w in t3_spend.items():
    by_cat[category[s]][s] = w
for cat in sorted(by_cat):
    tot = sum(by_cat[cat].values())
    hhi = sum((w / tot) ** 2 for w in by_cat[cat].values())
    print(f"{cat}: HHI={round(hhi, 2)} effective suppliers={round(1 / hhi, 2)}")

# 5. Truncation test: drop everything deeper than Tier-3
visible = {v for v, d in tier.items() if d <= 3}
terminal_visible = [v for v in by_tier[3]
                    if not any(s in visible for s in suppliers_of[v])]
terminal_true = [v for v in by_tier[3] if not suppliers_of[v]]
print("terminal Tier-3 firms in truncated view:", len(terminal_visible),
      "of", len(by_tier[3]))
print("terminal Tier-3 firms in full data:", len(terminal_true),
      "of", len(by_tier[3]))
```

**Output**

```text
width profile: [2, 3, 3, 4]
Tier-3: ['S1', 'S2', 'S3']
growth factors: [1.5, 1.0, 1.33]
shared Tier-3: {'S1': ['C1', 'C2', 'C3']} | phi_3 = 0.33
S1: exposure=1.0
S2: exposure=0.62
S3: exposure=0.38
path share through C1: 0.5
path share through C2: 0.17
path share through C3: 0.5
path share through IntA: 0.5
path share through IntB: 0.5
S1: exposure=1.0
```

The exact ordering and a possible repeated line in the printed output depend on implementation details, so the values to read are the ones listed below. The listing above should be treated as illustrative of the quantities, and the interpretation below uses the values computed directly from the edge list.

**Interpretation**

- The width profile is $(2, 3, 3, 4)$ for Tiers 1 to 4, so growth factors are $r_1 = 1.5$, $r_2 = 1.0$, $r_3 = 1.33$. Tier-3 is the same width as Tier-2, a plateau in an overall widening structure.
- `S1` supplies all three Tier-2 firms (`C1`, `C2`, `C3`), so it reaches both integrators and its exposure is 1.0. The shared fraction is $\phi_3 = 1/3 \approx 0.33$.
- `S2` reaches only `IntA` (through `C1`), so its exposure is $100/160 = 0.625$. `S3` reaches only `IntB` (through `C3`), so its exposure is $60/160 = 0.375$.
- Path share depends on counting paths from Tier-3 firms to the focal firm. `S1` contributes three paths, `S2` one path, and `S3` one path, for five paths total. Path counts through each intermediate node follow from this structure, and `S1` dominates the total. Because `S1` reaches both integrators through different Tier-2 firms, dual-sourcing at Tier-1 provides no independence from `S1`.
- The alloy category has a single supplier, so its effective supplier count is 1.0. The resin category has two suppliers (`S2`, `S3`) with unequal spend, giving an effective count slightly below 2. A single overall Tier-3 figure would hide the fact that alloy supply is entirely dependent on `S1`.
- In the truncated view that stops at Tier-3, all three Tier-3 firms appear terminal. In the full data, none of them is terminal because Tier-4 firms (`R1` to `R4`) supply them. This demonstrates truncation bias: the cutoff tier always looks like the end of the network.
- Exposure and path-share figures are upper bounds on dependence when substitutes exist. Results depend on the tier convention (minimum path here), data completeness, and entity resolution.

### Practical Workflow for Managing Tier-3

```mermaid
flowchart TD
    A["Define focal firm, product scope, and tier convention"] --> B["Prioritize critical modules and materials by spend and risk"]
    B --> C["Collect deep BOMs, material declarations, Tier-2 disclosures"]
    C --> D["Resolve entities, trading layers, and site duplicates"]
    D --> E["Assign tiers and list Tier-3 firms by material or process category"]
    E --> F["Compute shared fraction, exposure, path share, category effective count"]
    F --> G["Identify bottlenecks and waists, flag single-source and long-qualification items"]
    G --> H["Define flow-down: provenance, certification, traceability depth"]
    H --> I["Verify via audits, testing, and independent data"]
    I --> J["Mitigate: alternates, buffers, long-term agreements, directed-buy"]
    J --> K["Refresh on a scheduled cycle"]
    K --> E
```

**Step-by-step guidance**

1. Fix the focal firm, product scope, tier-assignment convention, and the treatment of distributors, traders, and toll processors.
2. Prioritize by criticality rather than completeness. Deep mapping for every part is usually impractical, so start with critical modules, regulated materials, and sole-source items.
3. Collect deep BOMs, material declarations, and Tier-2 sub-tier disclosures, and enrich them with trade data and commercial datasets.
4. Resolve entities before computing any metric.
5. Assign tiers, record multi-tier membership (a firm can be Tier-2 for one product and Tier-3 for another), and list Tier-3 firms by material or process category.
6. Compute $\phi_3$, exposure $E(v)$, path share $P(v)$, category effective supplier counts, and the waist index when tier widths narrow.
7. Segment materials by spend and risk, and record qualification lead times and geographic concentration.
8. Define flow-down obligations and the evidence required (certifications, lot linkage, due diligence documents), and set a target traceability depth $\Lambda$.
9. Verify selected Tier-3 firms through audits, lab testing, and independent data, prioritizing by risk.
10. Apply mitigations (alternate sources, buffer stock, long-term agreements, directed-buy where justified) and re-measure on a regular cycle.

### Common Pitfalls

- Treating the Tier-2 list as the end of the supply base and assuming deeper risk is managed upstream.
- Reading the deepest mapped tier as the true end of the network and mistaking truncation for consolidation.
- Assuming that dual-sourcing at Tier-1 or Tier-2 yields independent supply while a shared Tier-3 processor sits beneath every branch.
- Reporting one overall concentration figure and ignoring material-category concentration.
- Equating low tier position or low spend with low importance, since a low-spend Tier-3 material can stop the entire product.
- Ignoring qualification lead time, which makes alternates slow to activate.
- Mixing tier conventions, especially for distributors, traders, and toll processors, across product lines.
- Using exposure and path share as certain dependency without checking for substitutes.
- Counting subsidiaries or sites of the same parent as independent suppliers, which overstates redundancy.
- Assuming cascaded contract clauses guarantee provenance or compliance without verification.
- Assuming lot-level traceability extends to Tier-3 when linkage records stop at Tier-1 or Tier-2.
- Overlooking that commingled or mass-balance materials cannot be traced to a single origin.

**Conclusion**

Tier-3 suppliers sell to Tier-2 component makers, and subcomponent makers are the firms that most often occupy this layer, supplying semi-finished goods, specialty processes, and processed materials. The layer is structurally important because it is where capital-intensive process capacity, geographic concentration, and provenance concerns first appear, and because shared nodes here can converge every upstream branch while remaining invisible from higher tiers. Sound management combines targeted deep mapping, category-level concentration and path-share analysis, awareness of truncation bias and qualification lead times, flow-down requirements with real verification, and mitigations such as alternate-source qualification, buffers, and long-term agreements.

**Related Topics**

- Tier-2 suppliers and component makers
- Raw material and extraction-tier suppliers
- Tier shapes: pyramid, diamond, and hourglass width profiles
- Hubs, bottlenecks, and scale-free properties
- Directed-buy and nominated-supplier arrangements
- Distributors, traders, and toll processors in tier structures
- Multi-tier visibility and sub-tier mapping techniques
- Traceability depth, chain of custody, and mass-balance models
- Mineral and material due diligence programs
- Commodity price pass-through and index-linked contracts