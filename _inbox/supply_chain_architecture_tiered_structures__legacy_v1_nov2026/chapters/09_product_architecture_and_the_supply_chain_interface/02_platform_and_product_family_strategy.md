## Platform and Product Family Strategy


### Overview and Definitions

A **product platform** is a set of shared assets that a family of products is built from. Robertson and Ulrich group these assets into four categories: **components**, **processes**, **knowledge**, and **people and relationships**. A **product family** is the set of derivative products that share a platform while targeting different market segments, price points, or performance tiers. A **derivative** is a family member created by adding, removing, substituting, or scaling modules on the platform.

A **platform and product family strategy** is the deliberate decision about what to share across products (commonality), what to differentiate (variety), and how that split maps onto suppliers, factories, and logistics. This makes it a supply chain architecture decision as well as an engineering one. Every shared part number is a shared demand stream, a shared supplier relationship, and a shared point of failure.

| Term | Definition |
| --- | --- |
| Commonality | Degree to which parts, modules, processes, or interfaces are reused across products |
| Variety | Number of distinct end-product configurations offered to the market |
| Module | A physically or functionally self-contained unit with defined interfaces |
| Interface | The specified boundary (mechanical, electrical, data, process, logistics) between modules or between a supplier and an OEM |
| Derivative | A product built from the platform with limited incremental design effort |
| Tier-1 / Tier-2 / Tier-3 | Supplier levels: module or system integrators, component makers, and sub-component or raw-material providers |

### Why Platform Strategy Is a Supply Chain Decision

Platform choices determine the following supply chain outcomes:

1. **Supplier structure.** Modular platforms let OEMs buy complete modules from Tier-1 suppliers. Integral architectures push the OEM toward in-house integration or tightly coupled co-development.
2. **Demand aggregation.** A common component receives the pooled demand of every derivative that uses it. Pooling reduces relative forecast error and the safety stock needed to cover it.
3. **Purchasing leverage.** Consolidated volume strengthens negotiating position, but it also concentrates dependency on fewer suppliers.
4. **Inventory and flexibility.** Late-stage differentiation, called postponement, becomes possible when derivatives share a common upstream core.
5. **Complexity cost.** Each additional unique part number adds supplier qualification, planning, warehousing, quality, and engineering-change overhead.
6. **Time to market.** Reusing qualified modules and supplier relationships shortens derivative development and ramp-up.

Outcomes vary with industry, demand correlation, and architecture, so the benefits above should be validated with a business case rather than assumed.

### Foundational Concepts

#### Product Architecture: Modular vs. Integral

Ulrich's framework classifies architecture by two properties: how functions map to physical components, and how well-defined the interfaces between components are.

| Dimension | Modular architecture | Integral architecture |
| --- | --- | --- |
| Function-to-component mapping | Mostly one-to-one | Many-to-many |
| Interfaces | Standardized, decoupled | Coupled, product-specific |
| Change impact | Localized to a module | Propagates across components |
| Typical sourcing | Black-box module outsourcing | In-house or co-designed |
| Supply chain flexibility | High (mix and match modules) | Low (tight coupling) |
| Typical weakness | Possible weight, cost, or performance penalty from standard interfaces | Hard to reuse across products |

#### Platform Types

| Platform type | How variety is created | Example pattern |
| --- | --- | --- |
| **Module-based** | Swap, add, or remove modules around a common core | Configurable PCs, modular automotive architectures, modular furniture |
| **Scalable** | Stretch or shrink one or more design parameters | A motor family built by varying stack length, aircraft fuselage stretches |
| **Hybrid** | Both modules and scaling | Automotive platforms with adjustable wheelbase and swappable powertrain modules |

Black & Decker's universal motor family is a well-documented scalable example. A common motor design is scaled (for example by stack length) to serve many power tool models.

#### Real-World Reference Patterns

- **Automotive:** Volkswagen's MQB (transverse-engine modular platform) and MEB (electric) architectures, and Toyota's TNGA, are widely cited examples of platform consolidation across many models. These programs also reshaped Tier-1 supplier relationships around shared modules.
- **Consumer electronics:** Sanderson and Uzumeri's study of the Sony Walkman describes a large number of models built from a small number of core mechanisms.
- **Aerospace:** Airbus's A320 family shares cockpit commonality to cut pilot cross-qualification effort and spares complexity.
- **Computing:** Build-to-order PC makers combine standard modules (processor, memory, storage) in many configurations from a limited set of component part numbers.

### Platform Planning Frameworks

#### Market Segmentation Grid

The grid maps market segments (horizontal axis) against price or performance tiers (vertical axis). Each cell is a potential product. Platform planning decides which cells share which platform.

| Tier / Segment | Home use | Trade professional | Industrial |
| --- | --- | --- | --- |
| Premium | Derivative P3 | Derivative P2 | Derivative P1 |
| Mid | Derivative M3 | Derivative M2 | Derivative M1 |
| Entry | Derivative E3 | (not served) | (not served) |

#### Platform Leveraging Strategies

Meyer and Lehnerd describe how platforms are extended:

- **Horizontal leveraging:** reuse the platform core across multiple market segments at comparable tiers.
- **Vertical leveraging:** serve different performance or price tiers within a segment by scaling the platform or by adding and removing modules.
- **Beachhead approach:** invest in a platform serving a demanding segment (often premium) first, then leverage it downward and across.

#### Product Development Portfolio Mapping

Wheelwright and Clark's aggregate project plan classifies development projects as **breakthrough**, **platform**, **derivative**, and **incremental**. A healthy portfolio balances platform renewals against fast, low-cost derivatives. Over-investing in derivatives without refreshing the platform leads to platform aging. Over-investing in breakthroughs starves the revenue-generating family.

### Platform Architecture and Tiered Supplier Structures

The diagram below shows how a product family, its platform modules, and a multi-tier supplier base relate. It uses a cordless power tool family as the running example.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 400" width="720" height="400" role="img">
<rect width="720" height="400" fill="#ffffff" />
<text x="360" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Platform and Product Family Tier Mapping (svg_diagram)</text>
<text x="10" y="80" font-family="Arial, sans-serif" font-size="12" fill="#333333">Product family</text>
<text x="10" y="164" font-family="Arial, sans-serif" font-size="12" fill="#333333">Platform modules</text>
<text x="10" y="259" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier-1 suppliers</text>
<text x="10" y="349" font-family="Arial, sans-serif" font-size="12" fill="#333333">Tier-2 / Tier-3</text>
<rect x="130" y="50" width="170" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="215" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Entry derivative</text>
<rect x="320" y="50" width="170" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="405" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Mid derivative</text>
<rect x="510" y="50" width="170" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="595" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Premium derivative</text>
<rect x="130" y="130" width="130" height="60" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="195" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Common module</text>
<text x="195" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">controller, battery I/F</text>
<rect x="276" y="130" width="130" height="60" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="341" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Scalable module</text>
<text x="341" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">motor stack length</text>
<rect x="422" y="130" width="130" height="60" rx="6" fill="#ffedd5" stroke="#9a3412" />
<text x="487" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Variant module</text>
<text x="487" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">housing, chuck</text>
<rect x="568" y="130" width="130" height="60" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="633" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Unique module</text>
<text x="633" y="172" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">brake assembly</text>
<rect x="130" y="230" width="170" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="215" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Electronics module maker</text>
<rect x="320" y="230" width="170" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="405" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Drivetrain module maker</text>
<rect x="510" y="230" width="170" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="595" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Housing and tooling maker</text>
<rect x="130" y="320" width="568" height="50" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="414" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Semiconductors, magnets, copper, cells, resins, fasteners</text>
<line x1="215" y1="320" x2="215" y2="283" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="405" y1="320" x2="405" y2="283" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="595" y1="320" x2="595" y2="283" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="195" y1="230" x2="195" y2="193" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="341" y1="230" x2="341" y2="193" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="487" y1="230" x2="487" y2="193" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="215" y1="130" x2="215" y2="103" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="405" y1="130" x2="405" y2="103" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="595" y1="130" x2="595" y2="103" stroke="#444444" stroke-width="1.5" marker-end="url(#arr)" />
<text x="360" y="392" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arrows: materials and modules flow up to the OEM; design rules and interface specifications flow down.</text>
</svg>

#### Module Classification and Sourcing Treatment

| Module class | Definition | Typical sourcing approach |
| --- | --- | --- |
| **Common** | Identical across all derivatives | Long-term agreement, qualified second source, joint forecasting, capacity reservation |
| **Scalable** | One parameter varies in discrete steps | Framework agreement with parametric price schedule (price per size step) |
| **Variant** | Differs per derivative within a defined interface | Competitive bidding per derivative, shorter contracts |
| **Unique** | Exists for one product only | Sole-source with IP protection or in-house, tied to product lifecycle |

#### Black-Box, Gray-Box, and White-Box Supplier Involvement

- **Black-box:** the OEM specifies function and interface, and the supplier owns detailed design. This suits modular architectures and mature Tier-1 capability.
- **Gray-box:** the OEM and supplier co-develop the design and share responsibility.
- **White-box:** the OEM owns the design and the supplier builds to print. This is typical for integral or proprietary-differentiating parts.

Fine's "three-dimensional concurrent engineering" argues that product architecture, supply chain architecture, and organizational structure should be designed together. Aligning them reduces the integration failures that arise when a modular product is built by a tightly coupled organization, or the reverse.

### Interfaces as the Contract Between Platform and Supply Chain

Baldwin and Clark's "design rules" idea holds that modularity works when interfaces and visible design rules are fixed early, so teams or suppliers can innovate independently inside module boundaries.

| Interface type | What is standardized | Supply chain consequence |
| --- | --- | --- |
| Mechanical | Mounting points, envelopes, tolerances | Interchangeable parts across derivatives and suppliers |
| Electrical / data | Connectors, voltages, communication protocols | Independent software and hardware module updates |
| Process | Assembly sequence, test points | Shared line tooling and takt time |
| Quality | Acceptance criteria, inspection plans | Consistent supplier scorecards |
| Logistics | Packaging, labeling, data exchange formats | Shared inbound flow and warehouse slotting |
| Commercial | Pricing structure, change terms | Predictable cost behavior as derivatives are added |

**Key Points**

- Freeze interfaces earlier than internals. Interface changes ripple across every derivative and supplier.
- Interface standardization can cause overdesign, where a low-end derivative carries capability or cost it does not need.
- Version interface specifications and require supplier acknowledgment on each revision.

### Variety, Variant Management, and BOM Structures

Modularity lets a small number of part numbers produce a large number of end configurations. With $m$ module slots and $n_k$ options in slot $k$:

$$N_{config}=\prod_{k=1}^{m} n_k \qquad N_{parts}=\sum_{k=1}^{m} n_k$$

For example, 5 slots with 4 options each yields $4^5 = 1024$ configurations from only $5 \times 4 = 20$ module part numbers. In practice, compatibility rules remove some combinations, so the usable count is lower.

#### BOM Approaches for Product Families

| BOM type | Description | Use |
| --- | --- | --- |
| Platform (core) BOM | Parts common to all derivatives | Planning common-part demand and supply |
| Variant BOM | Derivative-specific parts | Derivative costing and ordering |
| Configurable (super or 150%) BOM | One structure containing all options plus selection rules | Order-driven configuration, ERP and PLM integration |
| Option / feature rules | Constraints between options | Prevent invalid configurations at order entry |

### Postponement and Delayed Differentiation

The **customer order decoupling point (CODP)** is the stage in the flow where a product becomes specific to a customer order or derivative. **Postponement** moves differentiation as far downstream as possible, so inventory stays in generic form longer and is pooled across derivatives.

Classic cases include Benetton dyeing garments after knitting instead of before, and HP's DeskJet printer localization, where region-specific power supplies were added at distribution rather than at the factory (Lee, Billington, and Carter).

Platform strategy enables postponement by pushing the point of divergence toward the end of the process. Postponement has costs, including late-stage assembly capability, possibly higher unit processing cost, and added distribution-center complexity.

### Economics of Commonality

#### Benefits and Penalties

| Benefit | Penalty |
| --- | --- |
| Lower development cost per derivative | Higher up-front platform investment |
| Volume purchasing leverage | Overdesign cost in low-tier derivatives |
| Risk-pooled inventory | Reduced differentiation or cannibalization between derivatives |
| Shared tooling and test equipment | Concentrated supply risk |
| Faster derivative launch | Constraints on innovation within the platform |

The net benefit can be framed as:

$$\Delta NB=\Delta C_{dev}+\Delta C_{tool}+\Delta C_{inv}+\Delta C_{purch}-\Delta C_{over}-\Delta C_{cannibal}-\Delta C_{risk}$$

Each term is the change in that cost category versus the non-platform alternative. Savings terms are positive, and penalty terms are the costs the platform adds.

#### Risk Pooling Effect

If $n$ derivatives use a common component, demand per derivative has standard deviation $\sigma$, and demands are independent, the pooled standard deviation is $\sigma\sqrt{n}$. With correlation $\rho$ between derivative demands:

$$\sigma_{pool}=\sigma\sqrt{n+n(n-1)\rho}$$

Safety stock for a lead time of $L$ periods at service factor $z$ is:

$$SS = z\,\sigma_{pool}\sqrt{L}$$

For independent demands, pooling reduces safety stock by a factor of $1/\sqrt{n}$ compared with holding separate stock for each derivative. The benefit shrinks as $\rho$ approaches 1.

#### Price Breakeven for a Common Component

Replacing dedicated components with one common component pays off on purchase price alone only if the common unit price $P_c$ does not exceed the volume-weighted average of the dedicated prices:

$$P_c \le \frac{\sum_i v_i p_i}{\sum_i v_i}$$

**Example**

A power tool family uses three dedicated controller boards, and each derivative's annual volume $v_i$ and price $p_i$ are:

| Derivative | Annual volume | Dedicated price |
| --- | --- | --- |
| Entry | 500,000 | $5.50 |
| Mid | 300,000 | $7.00 |
| Premium | 100,000 | $9.50 |

Total dedicated spend is $2.75M + $2.10M + $0.95M = $5.80M over 900,000 units, so the breakeven common price is $5.80M / 900,000 ≈ $6.44. If the common board costs $6.80 because it must satisfy premium requirements, purchase spend rises to $6.12M, which is $0.32M worse. The common board then needs offsetting savings from inventory pooling, tooling, qualification, or development to justify it. If a competitive bid at the combined volume yields $6.00, spend falls to $5.40M, a saving of $0.40M per year before those additional benefits.

This shows why commonality is not automatically beneficial. The overdesign penalty falls on the high-volume entry tier, and the analysis should be run before committing to a single common part.

### Measuring Commonality and Platform Health

#### Commonality Indices

Collier's **Degree of Commonality Index (DCI)** is:

$$DCI=\frac{\sum_{i=1}^{d}\phi_i}{d}$$

where $d$ is the number of distinct components and $\phi_i$ is the number of immediate parent items that use component $i$. The minimum value is 1 (no sharing), and higher values mean more reuse.

A normalized commonality index across $N$ products takes the form:

$$CI = 1-\frac{u-\max_j p_j}{\sum_{j=1}^{N} p_j-\max_j p_j}$$

where $u$ is the number of unique parts across all products and $p_j$ is the part count of product $j$. It ranges from 0 (no sharing) to 1 (the smaller products are fully contained in the largest). Index formulations vary across the literature, so verify the exact definition against the chosen reference before benchmarking.

#### Supplier Concentration

The Herfindahl-Hirschman Index for a module's supplier base, with supplier shares $s_i$ expressed in percent, is:

$$HHI=\sum_{i=1}^{S}s_i^2$$

A single-source module scores 10,000. A 70/30 dual-source split scores $70^2+30^2 = 5800$.

#### Platform Scorecard

| Metric | Purpose |
| --- | --- |
| Commonality index (CI, DCI) | Reuse level |
| Platform revenue coverage | Share of revenue from platform-based products |
| Derivative lead time | Platform agility |
| Variant (SKU) count and growth | Complexity creep |
| Engineering change rate per module | Interface stability |
| Supplier HHI on critical modules | Dependency risk |
| Overdesign cost per derivative | Penalty of commonality |

### Worked Computation

**Example**

The script below computes commonality indices for a three-product family and the safety stock effect of replacing three dedicated controllers with one common controller.

```python
from math import sqrt

Z = 1.645            # ~95% cycle service level
SIGMA_WEEKLY = 400   # std dev of weekly demand per derivative (assumed independent)
LEAD_TIME_WEEKS = 9

products = {
    "entry":   {"battery_pack", "controller_pcb", "motor_S", "gearbox_1",
                "housing_A", "chuck_10", "switch"},
    "mid":     {"battery_pack", "controller_pcb", "motor_M", "gearbox_1",
                "housing_B", "chuck_13", "switch", "led_light"},
    "premium": {"battery_pack", "controller_pcb", "motor_L", "gearbox_2",
                "housing_C", "chuck_13", "switch", "led_light", "brake_module"},
}

unique_parts = set().union(*products.values())
u = len(unique_parts)
sizes = [len(p) for p in products.values()]
total_slots = sum(sizes)
max_size = max(sizes)

ci = 1 - (u - max_size) / (total_slots - max_size)

parents = {part: sum(part in p for p in products.values()) for part in unique_parts}
dci = sum(parents.values()) / u

n = len(products)
ss_separate = n * Z * SIGMA_WEEKLY * sqrt(LEAD_TIME_WEEKS)            # 3 dedicated controllers
ss_pooled = Z * SIGMA_WEEKLY * sqrt(n) * sqrt(LEAD_TIME_WEEKS)        # 1 common controller

print(f"Unique parts (u): {u}")
print(f"Total part slots: {total_slots}")
print(f"Commonality index (CI): {ci:.3f}")
print(f"Degree of Commonality Index (DCI): {dci:.3f}")
print(f"Safety stock, 3 dedicated controllers: {ss_separate:.0f}")
print(f"Safety stock, 1 common controller: {ss_pooled:.0f}")
print(f"Reduction: {(1 - ss_pooled / ss_separate) * 100:.1f}%")
```

**Output**



```
Unique parts (u): 15
Total part slots: 24
Commonality index (CI): 0.600
Degree of Commonality Index (DCI): 1.600
Safety stock, 3 dedicated controllers: 5922
Safety stock, 1 common controller: 3419
Reduction: 42.3%
```

The safety stock comparison is a counterfactual for the controller board, and the figures assume independent demand and normally distributed forecast error. Correlated demand across derivatives would shrink the reduction, per the correlation formula above.

### Risks and Failure Modes

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Single point of failure | One shared part or supplier disruption halts every derivative | Qualified second source, strategic buffer, design-for-substitution |
| Recall amplification | A defective common part affects the whole family, possibly across multiple OEMs sharing a supplier | Traceability by lot and serial number, containment plans, supplier quality gates |
| Overdesign | Entry-tier products carry cost they do not need | Scalable or tiered modules for the high-volume tier |
| Differentiation erosion | Derivatives feel too similar to customers | Concentrate commonality in non-visible modules, differentiate visible ones |
| Platform aging | Technology shifts faster than the platform refresh cycle | Scheduled platform renewal, technology roadmaps |
| Supplier lock-in | Deep integration reduces bargaining power | Open interface standards, dual-source clauses, IP and tooling ownership terms |
| Interface drift | Uncontrolled changes break compatibility | Change control board, versioned specifications |
| Outsourcing loss of capability | Black-box sourcing erodes in-house knowledge | Retain architecture and integration competence, selective insourcing of strategic modules |

Industry-wide semiconductor shortages from 2020 onward illustrate the shared-component risk. Manufacturers whose platforms depended on common electronic modules saw production constraints spread across multiple models. Boeing's 787 program, which outsourced major structural modules and design responsibility to partners, is frequently cited in discussions of the coordination risk that comes with deep modular outsourcing.

### Governance and Lifecycle Management

#### Roles

- **Platform manager:** accountable for the platform roadmap, cost targets, and derivative approvals.
- **Architecture board:** owns interface definitions and approves deviations.
- **Supplier council:** aligns strategic suppliers on roadmaps, capacity, and cost-reduction targets.
- **Change control board:** approves engineering changes and evaluates their impact across all derivatives.

#### Lifecycle Stages

1. **Platform definition:** segmentation, architecture selection, interface freeze.
2. **Platform development:** first derivative developed jointly with the platform and key suppliers.
3. **Derivative expansion:** additional derivatives launched at a reduced cost and lead time.
4. **Platform refresh:** scheduled upgrade triggered by technology change, cost targets, or regulation.
5. **Sunset:** phased supplier exit, last-time buys, and spare parts strategy.

### Implementation Roadmap

```mermaid
flowchart TD
    A[Market segmentation grid] --> B[Identify commonality candidates]
    B --> C{Architecture choice}
    C -->|Modular| D[Define modules and interfaces]
    C -->|Scalable| E[Define scaling parameters]
    C -->|Hybrid| F[Define modules plus scaling]
    D --> G[Classify modules: common, scalable, variant, unique]
    E --> G
    F --> G
    G --> H[Sourcing strategy per module class]
    H --> I[Business case: breakeven, risk pooling, overdesign]
    I --> J{Net benefit positive?}
    J -->|No| K[Reduce commonality scope or rework architecture]
    K --> B
    J -->|Yes| L[Freeze interfaces and launch first derivative]
    L --> M[Governance, scorecard, and refresh cadence]
```

#### Step Details

1. **Segment the market.** Build the segmentation grid and identify the number of derivatives and their volume.
2. **Select commonality candidates.** Rank modules by cost share, volume sensitivity, and customer visibility. High-cost, low-visibility modules are the strongest candidates.
3. **Choose architecture.** Select modular, scalable, or hybrid, and decide the interface boundaries.
4. **Classify modules.** Tag each as common, scalable, variant, or unique to drive sourcing.
5. **Run the business case.** Apply the breakeven price, risk pooling, and overdesign analysis per module.
6. **Align the supply base.** Select Tier-1 partners, choose black, gray, or white-box involvement, and set contract structures.
7. **Freeze and launch.** Freeze interfaces, release the platform BOM and variant BOMs, and ramp the first derivative.
8. **Govern.** Operate change control, track the scorecard, and schedule platform renewal.

### Practical Design Guidelines

- Share what customers cannot see or do not value for differentiation (internals, electronics, fasteners). Differentiate what they can see.
- Scale high-volume, cost-sensitive modules instead of forcing one over-specified common design.
- Fix interfaces early and version them. Let internals evolve.
- Negotiate parametric pricing for scalable modules so cost moves predictably across derivative sizes.
- Pair every common critical module with a second-source plan or a documented design-for-substitution path.
- Use postponement where the product can be generic until late in the flow.
- Reassess commonality when volumes shift, because breakeven prices move with the volume mix.

**Key Points**

- A platform is a bundle of shared assets (components, processes, knowledge, relationships), and a product family is the set of derivatives built from it.
- Commonality pools demand and increases purchasing leverage, but it concentrates risk and can impose overdesign cost.
- Architecture choice (modular, scalable, hybrid) defines which supplier tier owns design responsibility.
- Interfaces are the real contract between platform and supply chain, and they should be frozen and versioned.
- Always test a common-part proposal against the volume-weighted breakeven price and the safety stock effect, not intuition.
- Postponement works best when derivatives share a generic upstream core.
- Governance (architecture board, change control, supplier council) keeps the platform coherent over its lifecycle.

**Conclusion**

Platform and product family strategy turns product architecture into a supply chain structure. Decisions about modules, interfaces, and commonality determine supplier tiers, sourcing contracts, inventory behavior, and exposure to disruption. Effective strategies share what the customer does not see, scale what is cost-sensitive, differentiate what is visible, and quantify each trade-off with breakeven, pooling, and concentration metrics before committing.

**Related Topics**

- Modular vs. integral architecture and the design structure matrix (DSM)
- Make-versus-buy decisions and supplier integration depth
- Design for supply chain (DfSC) and design for postponement
- Customer order decoupling point positioning
- Mass customization and configure-to-order models
- Variant management, configurable BOMs, and PLM/ERP integration
- Supplier tier mapping, Tier-N visibility, and supply risk analysis
- Early supplier involvement and joint development agreements
- Complexity cost modeling and SKU rationalization
- Platform renewal planning and technology roadmapping