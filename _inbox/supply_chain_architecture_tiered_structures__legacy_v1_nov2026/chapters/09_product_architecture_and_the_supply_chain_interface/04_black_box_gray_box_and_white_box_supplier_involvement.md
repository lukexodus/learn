## Black Box, Gray Box and White Box Supplier Involvement


### Overview and Definitions

**Supplier involvement** describes how much design responsibility, engineering authority, and technical knowledge an original equipment manufacturer (OEM) transfers to a supplier during product development. The three canonical modes are **white box**, **gray box**, and **black box**. They are named by how visible the supplier's design is to the OEM, and by how much of the design the supplier controls.

The terminology is attributed to the product development literature, notably Clark and Fujimoto's study of the automotive industry and Clark's later work on supplier integration. Their research distinguished between suppliers who build to the OEM's drawings, suppliers who co-design with the OEM, and suppliers who design to a functional specification. The terms also resemble those used in software and systems engineering, although the supply chain meaning is specific to responsibility allocation. Different authors define the boundaries slightly differently, so organizations should write their own definitions into policy.

| Term | Definition |
| --- | --- |
| White box (build to print) | The OEM supplies the full detailed design, and the supplier manufactures to it. The supplier contributes process knowledge but not design authority. |
| Gray box (collaborative) | The OEM and supplier share design responsibility. The OEM defines interfaces and key requirements, and both parties contribute to detailed design. |
| Black box (design to specification) | The OEM defines function, performance, and interfaces only. The supplier owns the detailed design, and the OEM does not specify internals. |
| Detail-controlled part | A part whose design is owned by the OEM and delivered as drawings (the white-box case). |
| Supplier-proprietary part | A part whose design is owned by the supplier and sold to multiple customers (a catalog or off-the-shelf item). |
| Interface specification | The defined boundary between the supplied item and the rest of the product. |
| Early supplier involvement (ESI) | Bringing a supplier into the design process before the specification is frozen. |
| Design authority | The right to decide and change the detailed design of an item. |
| Tier-1 / Tier-2 / Tier-3 | Direct suppliers to the OEM, suppliers to Tier-1, and suppliers to Tier-2, often materials and sub-components. |

Catalog parts are sometimes treated as a fourth category. They are bought as-is from a supplier's standard range, and the OEM influences neither the design nor the specification beyond selection.

### The Spectrum of Supplier Involvement

The three modes are points on a continuous scale. In practice, many supplier relationships sit between them, and a single supplier can operate in different modes on different parts.

```mermaid
flowchart LR
    A[In-house design and build] --> B[White box: build to print]
    B --> C[Gray box: co-design]
    C --> D[Black box: design to spec]
    D --> E[Catalog part: supplier standard]
    A -. highest OEM design control .-> A
    E -. highest supplier design control .-> E
```

| Dimension | White box | Gray box | Black box |
| --- | --- | --- | --- |
| OEM provides | Complete drawings and specifications | Interfaces, performance targets, partial design | Functional and interface specification |
| Supplier provides | Manufacturing capacity and process know-how | Co-design, manufacturing, and testing | Full design, sourcing, manufacturing, and test |
| Design authority | OEM | Shared | Supplier |
| OEM engineering effort | High | Moderate to high | Low to moderate on the part, high on the specification and interface |
| Supplier innovation scope | Low (process only) | Moderate | High |
| Design transparency to OEM | Full | Substantial, by agreement | Limited (OEM sees behavior, not internals) |
| IP typically owned by | OEM | Negotiated (often split) | Supplier (with OEM owning the specification) |
| Supplier switching cost | Low to moderate | Moderate to high | Moderate to high (redesign of interface adaptation) |
| Fit with modular architecture | Weak | Moderate | Strong |

### Origins and Empirical Findings

Clark and Fujimoto's research on automotive supply relationships found that Japanese OEMs frequently relied on black-box parts, in which suppliers took responsibility for detailed engineering from a specification, while US and European firms of that period relied more heavily on detail-controlled (white-box) parts. They linked supplier-led design to shorter development lead times and lower engineering hours at the OEM. Subsequent work indicates that the advantage depends on supplier capability, relationship stability, and integration management, so it should not be treated as a universal law. The magnitude of historical differences has been debated, and the practices of firms in all regions have changed over the decades.

Later work on **modular consortia** and **modular sourcing** extended these ideas to full module outsourcing, in which a Tier-1 supplier takes responsibility for assembling, testing, and delivering entire subsystems.

### White Box Supplier Involvement

#### Characteristics

In the white-box mode, the OEM controls the design completely. The supplier is a manufacturing extension, valued for capacity, cost, process capability, and quality.

**Typical conditions favoring white box:**

- The part is a source of competitive differentiation or carries sensitive IP.
- The design is integral and tightly coupled to other parts, so the OEM must control every detail.
- The OEM holds deep engineering knowledge of the item.
- The supplier base is a manufacturing commodity (machining, stamping, casting, simple assembly).
- Regulatory or safety certification requires the OEM to hold the complete design record.
- The OEM wants maximum freedom to switch suppliers.

#### Benefits and Risks

| Benefits | Risks |
| --- | --- |
| Maximum design control and IP protection | High OEM engineering workload and cost |
| Easy supplier substitution because the design belongs to the OEM | Supplier knowledge is under-used, so innovation is limited |
| Clear accountability for design defects | Longer development lead time from sequential design and sourcing |
| Competitive bidding on a common drawing | Design for manufacturability feedback may arrive late |
| Straightforward quality inspection against drawings | Supplier has little incentive to improve the design |

#### Supply Chain Implications

White-box sourcing produces a wide supplier base. The OEM maintains many direct relationships, typically at arm's length, and manages quality through inspection against drawings. The OEM carries design liability. Tooling is commonly OEM-owned or OEM-funded so that the work can move between suppliers.

### Gray Box Supplier Involvement

#### Characteristics

In the gray-box mode, OEM and supplier engineers work together. The OEM sets architecture, interfaces, and top-level requirements. The supplier contributes domain expertise, proposes design solutions, and shares the detailed design work. Both parties see parts of the other's knowledge, under agreed confidentiality terms.

**Typical conditions favoring gray box:**

- The module is strategically important but the OEM lacks full domain expertise.
- Technology is evolving rapidly and the supplier holds frontier know-how.
- Interfaces are partly defined and expected to evolve during development.
- The cost or performance of the module depends on combined OEM and supplier knowledge.
- Both sides have an interest in long-term cooperation and shared investment.

#### Benefits and Risks

| Benefits | Risks |
| --- | --- |
| Combines OEM system knowledge with supplier component expertise | Responsibility for defects can become ambiguous |
| Early manufacturability feedback shortens development | Heavy coordination and communication demands |
| Flexibility to resolve interface issues during development | IP ownership disputes if terms are unclear |
| Shared investment and shared incentives | Mutual dependence and lock-in |
| Transfers knowledge in both directions | Information leakage risk if the supplier serves competitors |

#### Supply Chain Implications

Gray-box sourcing typically involves a smaller set of long-term partners with joint planning, resident engineers, shared development tools, and target-costing arrangements. Contracts need explicit allocation of design responsibility by sub-function, joint-IP rules, change-control procedures, and cost-sharing mechanisms for design changes.

### Black Box Supplier Involvement

#### Characteristics

In the black-box mode, the OEM specifies what the part must do and how it connects, and the supplier decides how to achieve it. The OEM does not need, and often does not receive, the internal design. The supplier is responsible for design, Tier-2 sourcing, manufacturing, internal test, and often validation to the specification.

**Typical conditions favoring black box:**

- The architecture is modular with stable, well-defined interfaces.
- The supplier has strong design capability and its own technology roadmap.
- The part is not a source of differentiation, or the supplier's scale yields better cost and technology.
- Competition exists among capable suppliers to the same specification.
- The OEM wishes to reduce engineering workload and shorten lead time.

#### Benefits and Risks

| Benefits | Risks |
| --- | --- |
| Lower OEM engineering effort on the part | Loss of OEM component-level knowledge over time |
| Supplier innovation and economies of scale | Dependence on supplier capability and continuity |
| Shorter development lead time through parallel work | Limited visibility into sub-tier risk |
| Fewer OEM supplier relationships when modules are bundled | Integration failures if the interface specification is incomplete |
| Clear contractual allocation of design responsibility | Hold-up risk after the OEM has designed around the supplier's module |

#### Supply Chain Implications

Black-box sourcing shifts the OEM to **specification management** and **system integration**. Supplier selection hinges on technical capability, financial strength, and the ability to manage lower tiers. Quality is managed through performance-based acceptance testing and process audits. Black-box suppliers are often first-tier system or module integrators that receive and manage a layer of Tier-2 and Tier-3 suppliers.

### Tier Structure Under Each Mode

The mode chosen for a part shapes the shape of the supply network beneath it. The diagram contrasts the typical number of OEM relationships, locus of design authority, and sub-tier management responsibility.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img">
<rect width="780" height="440" fill="#ffffff" />
<text x="390" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Supplier Involvement and Tier Responsibility (svg_diagram)</text>
<text x="130" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">White box</text>
<text x="390" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Gray box</text>
<text x="650" y="56" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Black box</text>
<line x1="260" y1="66" x2="260" y2="420" stroke="#9ca3af" stroke-dasharray="5,4" />
<line x1="520" y1="66" x2="520" y2="420" stroke="#9ca3af" stroke-dasharray="5,4" />
<rect x="55" y="74" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="130" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM: full design</text>
<rect x="315" y="74" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="390" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM: architecture</text>
<rect x="575" y="74" width="150" height="40" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="650" y="99" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM: specification</text>
<rect x="20" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="55" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sup. A</text>
<rect x="100" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="135" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sup. B</text>
<rect x="180" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="215" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sup. C</text>
<rect x="320" y="170" width="140" height="44" rx="6" fill="#fef9c3" stroke="#854d0e" />
<text x="390" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Partner supplier</text>
<text x="390" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(co-design)</text>
<rect x="580" y="170" width="140" height="44" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="650" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 integrator</text>
<text x="650" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(owns design)</text>
<rect x="20" y="290" width="230" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="135" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lower tiers: OEM-directed</text>
<rect x="290" y="290" width="200" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="390" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lower tiers: jointly managed</text>
<rect x="550" y="290" width="200" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="650" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Lower tiers: Tier-1 managed</text>
<line x1="55" y1="167" x2="105" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrb)" />
<line x1="135" y1="167" x2="130" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrb)" />
<line x1="215" y1="167" x2="155" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrb)" />
<line x1="390" y1="167" x2="390" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrb)" />
<line x1="650" y1="167" x2="650" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrb)" />
<line x1="135" y1="287" x2="135" y2="213" stroke="#444444" stroke-width="1.3" marker-end="url(#arrb)" />
<line x1="390" y1="287" x2="390" y2="217" stroke="#444444" stroke-width="1.5" marker-end="url(#arrb)" />
<line x1="650" y1="287" x2="650" y2="217" stroke="#444444" stroke-width="1.5" marker-end="url(#arrb)" />
<text x="130" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Many relationships, OEM holds design</text>
<text x="390" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Few partners, shared design</text>
<text x="650" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Few integrators, supplier holds design</text>
<text x="390" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arrows show the flow of parts and modules toward the OEM.</text>
</svg>

### Selecting the Mode

#### Decision Factors

| Factor | Pushes toward white box | Pushes toward gray box | Pushes toward black box |
| --- | --- | --- | --- |
| Strategic importance of the part | Core differentiator | Important but shared expertise needed | Non-core or commodity-like |
| Architecture | Integral | Partly modular | Modular with stable interfaces |
| Technology dynamics | Mature, OEM knows it | Rapidly changing, supplier holds frontier | Supplier-led technology roadmap |
| OEM internal capability | Strong | Moderate | Weak or not worth maintaining |
| Supplier capability | Manufacturing only | Design and manufacturing | Full design, integration, and sub-tier management |
| Supplier market | Many manufacturers | Few capable partners | Competitive set of capable designers |
| IP sensitivity | High | Moderate (needs agreed terms) | Low, or IP held by supplier |
| Time to market pressure | Low | Moderate | High |
| Interface maturity | Not required | Partly defined | Fully specified and testable |
| Regulatory design-record needs | OEM must hold full record | Shared record | Supplier holds record, OEM verifies |

#### Decision Flow

```mermaid
flowchart TD
    A[Define item scope and interfaces] --> B{Core differentiator or high IP sensitivity?}
    B -->|Yes| C{OEM has design capability and capacity?}
    B -->|No| D{Interface stable and testable?}
    C -->|Yes| E[White box or in-house]
    C -->|No| F[Gray box with strong IP and exit terms]
    D -->|Yes| G{Capable competitive supplier market?}
    D -->|No| F
    G -->|Yes| H[Black box]
    G -->|No| I{Supplier willing to co-develop?}
    I -->|Yes| F
    I -->|No| J[Reassess: change architecture, develop supplier, or insource]
    E --> K[Define governance and contract terms]
    F --> K
    H --> K
    K --> L[Review mode as technology and market evolve]
    L --> B
```

#### Scoring Approach

A weighted scoring model supports transparent decisions. Each factor $j$ receives a weight $w_j$ (summing to 1) and each mode $m$ is scored $s_{mj}$ on a 1 to 5 scale for fit with that factor:

$$F_m=\sum_{j=1}^{J} w_j\, s_{mj}$$

The mode with the highest $F_m$ is the candidate, subject to qualitative review of risk factors that scores can hide.

**Example**

An OEM evaluates a battery thermal management unit against four factors with weights: strategic importance 0.35, supplier capability 0.25, interface maturity 0.20, time to market 0.20.

| Factor (weight) | White box fit | Gray box fit | Black box fit |
| --- | --- | --- | --- |
| Strategic importance (0.35) | 5 | 4 | 2 |
| Supplier capability (0.25) | 2 | 4 | 5 |
| Interface maturity (0.20) | 2 | 3 | 4 |
| Time to market (0.20) | 2 | 4 | 5 |

$$F_{white}=0.35(5)+0.25(2)+0.20(2)+0.20(2)=1.75+0.50+0.40+0.40=3.05$$



$$F_{gray}=0.35(4)+0.25(4)+0.20(3)+0.20(4)=1.40+1.00+0.60+0.80=3.80$$



$$F_{black}=0.35(2)+0.25(5)+0.20(4)+0.20(5)=0.70+1.25+0.80+1.00=3.75$$

Gray box scores highest at 3.80, narrowly ahead of black box at 3.75. The gap is small and the result depends on the weights, so a sensitivity check is advisable. Increasing the weight of strategic importance favors gray box, and increasing the weight of time to market favors black box. The scores in this example are illustrative.

### Interface Specifications by Mode

The interface specification is the technical boundary of the relationship, and its depth changes by mode.

| Specification element | White box | Gray box | Black box |
| --- | --- | --- | --- |
| Detailed drawings and CAD | Complete, OEM-owned | Shared, jointly controlled | Not provided by OEM (supplier-owned) |
| Functional requirements | Implicit in drawings | Explicit, jointly refined | Explicit, primary contract artifact |
| Mechanical interface | In drawings | Defined and negotiated | Defined envelope, mounting, tolerance |
| Electrical and data interface | In drawings | Interface control document (ICD), jointly maintained | ICD, OEM-owned |
| Test and acceptance criteria | Inspection against drawings | Joint test plan | Performance-based acceptance tests |
| Design reviews | OEM internal | Joint reviews at defined gates | Supplier design reviews with OEM witness points |
| Change control | OEM approves all changes | Joint change board | Supplier controls internal, OEM controls interface |

**Key Points**

- Black-box success depends on a complete and testable interface specification. An incomplete specification is the most common root of integration failure.
- Gray-box success depends on clear role boundaries within the shared design. Without them, responsibility for a defect is disputed.
- White-box success depends on drawing quality and the OEM's ability to specify manufacturing requirements fully.

### Responsibility and Liability Allocation

Responsibility is a bundle that can be allocated separately by dimension. The table shows a typical pattern for each mode.

| Dimension | White box | Gray box | Black box |
| --- | --- | --- | --- |
| Design authority and design defects | OEM | Shared by agreed scope | Supplier |
| Manufacturing quality | Supplier | Supplier | Supplier |
| Tier-2 selection and management | OEM-directed or shared | Joint | Supplier |
| Integration into the product | OEM | OEM with supplier support | OEM (module-level verification by supplier) |
| Design validation | OEM | Joint | Supplier to specification, OEM at system level |
| Warranty cost | OEM for design faults, supplier for build faults | Contractual split | Largely supplier for module faults, defined by contract |
| IP and tooling ownership | OEM | Negotiated | Supplier IP, OEM owns specification, tooling by agreement |
| Regulatory compliance | OEM | Shared | Supplier for module, OEM for product |

Warranty and liability splits vary by contract, product, and jurisdiction. The OEM generally remains answerable to the end customer and regulators regardless of mode, so contract terms allocate cost recovery, but they do not remove the OEM's external obligations.

### Contractual and Commercial Mechanisms

| Mechanism | Relevance by mode |
| --- | --- |
| Build-to-print purchase order and drawing control | Core to white box |
| Joint development agreement | Core to gray box, defines scope, IP, and cost sharing |
| Functional specification and ICD | Core to black box and used in gray box |
| Quality agreement | Required in all modes, content differs |
| IP and tooling ownership clause | Critical in gray box, important in all modes |
| Target costing and open-book terms | Common in gray box, selective in black box |
| Non-disclosure and clean-team rules | Required where a supplier serves competitors |
| Warranty and recall allocation | Required in all modes |
| Dual-source or second-source provisions | Important in black and gray box to limit lock-in |
| Step-in and business continuity rights | Important for black box on critical modules |
| Exit and transition plan | Required where switching is costly |
| Escrow of design data or source code | Used in black box to protect against supplier failure |
| Performance incentives and penalties | Used in all modes |

### Target Costing and Cost Responsibility

Gray-box and black-box suppliers often participate in target costing, where the price is derived from the market:

$$C_{target}=P_{market}-M_{profit}$$

The target cost $C_{target}$ is allocated down the supply chain as module-level cost targets, and the supplier is responsible for meeting its allocated share. The gap between a supplier's estimate and its target drives joint value engineering.

**Example**

An OEM expects to sell a product at $900 with a required margin of $150, giving a target cost of $750. The module's allocated share is 18\%, so the target for the supplier-delivered module is $0.18 \times 750 = \$135$. If the supplier's initial estimate is $148, the gap of $13 must be closed through value engineering, a lower specification, or volume commitments. Whether the gap is closed by the supplier alone, the OEM, or both depends on the mode, with black-box suppliers typically bearing more of it and gray-box suppliers sharing it.

### Economics: OEM Engineering Cost Versus Supplier Cost

Consider a part with design effort $E$ (engineering hours), an hourly rate $r_o$ for the OEM and $r_s$ for the supplier, and a manufacturing cost $m_x$ that varies by mode owing to design quality and scale:

$$C_x = E_x^{OEM}\,r_o + E_x^{sup}\,r_s + m_x + C_x^{coord} + C_x^{risk}$$

where $x \in \{white, gray, black\}$, $C_x^{coord}$ is coordination cost, and $C_x^{risk}$ is the expected cost of integration and dependency risk.

**Example**

For a mid-complexity module, an OEM estimates the following over the program, in thousands of dollars: engineering at the OEM rate, engineering at the supplier rate, unit manufacturing cost times volume, coordination, and risk allowance.

| Mode | OEM engineering | Supplier engineering | Manufacturing total | Coordination | Risk allowance | Total |
| --- | --- | --- | --- | --- | --- | --- |
| White box | 900 | 100 | 5,400 | 150 | 100 | 6,650 |
| Gray box | 500 | 400 | 5,200 | 300 | 200 | 6,600 |
| Black box | 150 | 700 | 5,100 | 120 | 350 | 6,420 |

Black box has the lowest estimated total in this case, but it carries the highest risk allowance. Gray box is only slightly below white box. The result depends on assumptions about supplier manufacturing efficiency and risk, and the figures are illustrative. Sensitivity analysis on the risk allowance and manufacturing cost is advisable before selecting a mode.

### Worked Computation

**Example**

The script computes the weighted mode scores for the earlier example and tests how sensitive the result is to the strategic importance weight.

```python
factors = ["strategic", "capability", "interface", "time"]
weights = {"strategic": 0.35, "capability": 0.25, "interface": 0.20, "time": 0.20}

scores = {
    "white": {"strategic": 5, "capability": 2, "interface": 2, "time": 2},
    "gray":  {"strategic": 4, "capability": 4, "interface": 3, "time": 4},
    "black": {"strategic": 2, "capability": 5, "interface": 4, "time": 5},
}

def fit(mode, w):
    return sum(w[f] * scores[mode][f] for f in factors)

print("Base weights")
for m in scores:
    print(f"  {m:<6} {fit(m, weights):.2f}")

print("\nSensitivity: shift weight between 'strategic' and 'time'")
print(f"{'w_strategic':>12} {'white':>7} {'gray':>7} {'black':>7} {'best':>7}")
for ws in [0.15, 0.25, 0.35, 0.45, 0.55]:
    wt = 0.55 - ws                      # keep strategic + time = 0.55
    w = {"strategic": ws, "capability": 0.25, "interface": 0.20, "time": wt}
    result = {m: fit(m, w) for m in scores}
    best = max(result, key=result.get)
    print(f"{ws:>12.2f} {result['white']:>7.2f} {result['gray']:>7.2f} "
          f"{result['black']:>7.2f} {best:>7}")
```

**Output**



```
Base weights
  white  3.05
  gray   3.80
  black  3.75

Sensitivity: shift weight between 'strategic' and 'time'
 w_strategic   white    gray   black    best
        0.15    2.65    3.80    4.05   black
        0.25    2.85    3.80    3.95   black
        0.35    3.05    3.80    3.75    gray
        0.45    3.25    3.80    3.55    gray
        0.55    3.45    3.80    3.35    gray
```

The output shows that the gray-box recommendation holds when the strategic weight is 0.35 or higher, and black box wins when the strategic weight falls to 0.25 or below. The gray-box score stays constant across the sweep because its strategic and time scores are both 4, so shifting weight between those two factors does not change it.

### Risks and Failure Modes

| Risk | Applies to | Mechanism | Mitigation |
| --- | --- | --- | --- |
| Interface failure | Black box, gray box | Modules pass their own tests but fail when integrated | OEM-owned integration test, ICD discipline, joint integration reviews |
| Capability erosion | Black box | OEM loses component-level knowledge and cannot evaluate supplier proposals | Retain architects and technical specialists, periodic design audits |
| Hold-up and lock-in | Black box, gray box | Supplier-specific tooling and design make switching costly | Tooling ownership, second source, open interface standards |
| Ambiguous responsibility | Gray box | Shared design blurs defect accountability | Explicit allocation by sub-function, joint change board |
| IP leakage | Gray box, white box | Supplier reuses or exposes OEM knowledge | Clean-team rules, NDAs, controlled document access |
| Under-use of supplier knowledge | White box | Supplier proposes no improvements | Value-engineering incentives, supplier suggestion programs |
| Engineering overload | White box | OEM becomes bottleneck on drawings and changes | Prioritize white box for truly critical parts only |
| Hidden sub-tier risk | Black box | OEM does not see Tier-2 and Tier-3 failures | Sub-tier disclosure, audit rights, supplier mapping |
| Late supplier engagement | All | Specification frozen before supplier feedback | Early supplier involvement, design-for-manufacturability reviews |
| Recall amplification | Black box | A common module or sub-tier part affects many products | Lot traceability, flow-down quality clauses, containment plans |

Documented cases of outsourcing deep design responsibility, such as large aerospace programs that distributed design and integration across global partners, are often cited in discussions of coordination risk. The specifics of each program are subject to ongoing analysis and should be checked against primary sources before being relied on.

### Retaining Architectural Knowledge

A frequently cited principle from Brusoni and Prencipe is that firms need to **know more than they make**. An OEM may outsource a component's design and production while retaining the ability to understand and integrate it. Without this capability, the OEM cannot specify interfaces well, judge supplier proposals, detect integration problems early, or respond to supplier failure.

| Knowledge type | Typical allocation in black-box sourcing |
| --- | --- |
| Architectural knowledge (how modules interact, system performance) | Retained by the OEM |
| Interface knowledge (specifications, test methods) | Retained and controlled by the OEM |
| Component knowledge (internal design of the module) | Largely transferred to the supplier |
| Process knowledge (manufacturing of the module) | Supplier |

### Governance and Supplier Management

| Governance element | Purpose |
| --- | --- |
| Sourcing mode policy | Defines criteria for assigning white, gray, or black box to each part class |
| Architecture board | Owns interface definitions and approves deviations |
| Module or part owner | Single OEM point of accountability for cost, quality, and schedule |
| Supplier relationship manager | Leads commercial relationship and performance reviews |
| Change control board | Evaluates cross-module impact of changes |
| Joint integration team | Validates interfaces in gray and black-box programs |
| Supplier scorecard | Tracks delivery, quality, cost, responsiveness, and engineering contribution |
| Periodic mode review | Reassesses whether the mode still fits as technology and markets change |

#### Lifecycle of a Supplier-Involved Module

1. **Scope definition.** Set functions, interfaces, targets, and the candidate mode.
2. **Supplier selection.** Assess capability, financial health, and sub-tier management ability.
3. **Early involvement.** For gray and black box, bring the supplier into specification refinement.
4. **Co-development or design.** Run design reviews, prototype builds, and interface validation.
5. **Industrialization.** Tooling, process validation, first-article inspection, and ramp-up.
6. **Series production.** Deliver, measure, and improve through the scorecard.
7. **Change management.** Control engineering changes through the agreed board.
8. **Mode review.** Revisit the mode as the module matures or the strategy changes.
9. **End of life.** Last-time buy, service parts plan, and managed supplier exit.

### Mode Migration

The right mode for a part can change over its life.

| Migration | Typical trigger |
| --- | --- |
| Black box to gray box | The module becomes strategically important or requires deeper OEM influence |
| Gray box to black box | The interface stabilizes and the technology matures into a supplier-led roadmap |
| White box to black box | The part becomes commodity-like and a supplier can design it at lower cost |
| Black box to white box or in-house | Loss of supplier capability, rising strategic importance, or supply risk |
| Any mode to catalog part | The OEM accepts a supplier standard product to reduce cost and lead time |

Migration planning should address data transfer, tooling ownership, qualification, and knowledge rebuilding. A move toward more OEM control (to white box or in-house) is usually harder than a move toward less control, because the OEM must rebuild capability that may have eroded.

### Practical Guidelines

- Choose the mode per part or module, and not per supplier or per program.
- Use white box where the part is differentiating, integral, or sensitive, and where the OEM has the capability.
- Use gray box where combined OEM and supplier knowledge is needed, and write the responsibility split in detail.
- Use black box where the interface is stable, the supplier market is capable and competitive, and the part is not core.
- Write measurable interface specifications and acceptance tests before awarding a black-box contract.
- Keep architectural and interface knowledge in the OEM even when component knowledge is outsourced.
- Protect against lock-in with tooling ownership, second-source qualification, and escrow of critical design data.
- Require sub-tier visibility and flow-down of quality and compliance requirements.
- Use early supplier involvement for gray and black-box parts to capture manufacturability and cost advice before the design freezes.
- Review the mode at defined intervals and when the business context changes.

**Key Points**

- White, gray, and black box describe how much design authority and design visibility sit with the OEM versus the supplier.
- White box maximizes OEM control and substitutability but consumes OEM engineering capacity and under-uses supplier knowledge.
- Gray box combines OEM and supplier knowledge but requires careful allocation of responsibility and IP.
- Black box minimizes OEM engineering effort and exploits supplier innovation, but it depends on strong interface specifications and exposes the OEM to capability erosion and hold-up.
- The mode choice is driven by strategic importance, architecture, technology dynamics, supplier capability, supplier market structure, and interface maturity.
- Responsibility is a bundle of dimensions that can be allocated separately, and the OEM remains answerable to customers and regulators in every mode.
- Weighted scoring and cost modeling support the decision, and sensitivity analysis should confirm that the result is robust.
- The chosen mode should be reviewed as technology matures and as the strategic role of the part changes.

**Conclusion**

Black-box, gray-box, and white-box involvement define where design authority, knowledge, and risk sit between an OEM and its suppliers. The choice shapes the tier structure, the contract form, the engineering workload, and the exposure to dependency and integration failure. Effective practice assigns the mode part by part, grounds the choice in strategic importance and capability, specifies interfaces in testable terms, retains system-level knowledge inside the OEM, and revisits the allocation as the product and market evolve.

**Related Topics**

- Modularity and supplier responsibility
- Early supplier involvement and joint development agreements
- Interface control documents and systems engineering
- Make-versus-buy and strategic sourcing frameworks
- Target costing and open-book costing
- Intellectual property allocation and tooling ownership
- Supplier tier mapping and Tier-N visibility
- Transaction cost economics and hold-up risk
- Supplier development and capability building
- Supply chain risk management and resilience planning