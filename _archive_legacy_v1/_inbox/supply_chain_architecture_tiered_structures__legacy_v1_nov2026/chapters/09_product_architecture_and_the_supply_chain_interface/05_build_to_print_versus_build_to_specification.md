## Build to Print Versus Build to Specification


### Overview and Definitions

**Build to print** (BTP) is a sourcing and contracting model in which the buyer (typically an original equipment manufacturer, OEM) supplies a complete, detailed design package, and the supplier manufactures the item exactly as documented. The supplier contributes process capability, capacity, and manufacturing quality, but not design authority. It is also called *build to drawing*, *detail-controlled sourcing*, or *contract manufacturing to customer design*.

**Build to specification** (BTS) is a model in which the buyer defines the required function, performance, interfaces, environmental limits, and acceptance criteria, and the supplier owns the detailed design, selects materials and processes, and manufactures the item. It is also called *design to spec*, *performance-based sourcing*, or *functional specification sourcing*.

These two models correspond closely to the white-box and black-box ends of the supplier involvement spectrum. A white-box supplier works to the OEM's detailed design. A black-box supplier designs to the OEM's functional requirements. Build to specification also covers gray-box arrangements when the OEM and supplier share design work against a specification. Terminology varies by industry, so contracts should define the terms explicitly.

| Term | Definition |
| --- | --- |
| Technical data package (TDP) | The complete set of design documents for an item: drawings, CAD models, bill of materials, material and process specifications, tolerances, and inspection criteria |
| Functional specification | A document defining what an item must do, under which conditions, and how conformance is verified, without prescribing how it is built |
| Interface control document (ICD) | The controlled description of the mechanical, electrical, data, thermal, and process boundary between an item and the product it joins |
| Design authority | The right to decide and approve changes to the detailed design |
| Form, fit, and function (FFF) | The three attributes that must be preserved for an item to be interchangeable: physical shape and mounting, interface compatibility, and performance |
| Acceptance criteria | The measurable conditions an item must meet to be accepted by the buyer |
| First article inspection (FAI) | A documented verification that the first production item conforms to all design requirements |
| Source control drawing | A drawing that restricts supply to named suppliers or part numbers, used when design depends on qualified sources |
| Catalog part | A supplier-standard product bought as offered, with no buyer-specific design |

### Position Within the Supplier Involvement Spectrum

```mermaid
flowchart LR
    A[In-house design and build] --> B[Build to print]
    B --> C[Shared design to specification]
    C --> D[Build to specification]
    D --> E[Catalog part]
    A -. highest buyer design control .-> A
    E -. highest supplier design control .-> E
```

Build to print and build to specification are endpoints of a continuum, and many real arrangements blend them. A common hybrid fixes critical dimensions and materials by drawing while leaving non-critical features to the supplier's discretion. Another hybrid specifies a function but names an approved material list or an approved Tier-2 supplier.

### Core Comparison

| Dimension | Build to print | Build to specification |
| --- | --- | --- |
| Buyer provides | Complete TDP | Functional requirements, interfaces, acceptance tests |
| Supplier provides | Manufacturing and process know-how | Design, sourcing, manufacturing, test |
| Design authority | Buyer | Supplier (buyer controls interface and specification) |
| Who is liable for design defects | Buyer (typically) | Supplier (typically, within the specification) |
| Who is liable for workmanship defects | Supplier | Supplier |
| Supplier innovation scope | Low, process only | High, product and process |
| Buyer engineering effort | High | Low on the item, high on specification quality |
| Development lead time | Longer when design is sequential | Shorter when design is parallel |
| Switching suppliers | Easier, the same drawing goes elsewhere | Harder, the design belongs to the supplier |
| Pricing basis | Piece-price quotes against a common drawing | Price against function, often with target cost |
| Typical IP owner | Buyer | Supplier (buyer owns the specification) |
| Quality verification | Inspection against drawings | Performance tests against acceptance criteria and process audits |
| Typical supplier relationship | Arm's length, competitive bidding | Partnership or long-term agreement |
| Typical architecture | Integral | Modular with stable interfaces |

### Build to Print in Depth

#### The Technical Data Package

A build-to-print contract is only as good as the TDP. The TDP is the legal and technical definition of what is bought.

| TDP element | Content |
| --- | --- |
| Detailed drawings and 3D models | Geometry, dimensions, tolerances, surface finish, datum scheme |
| Geometric dimensioning and tolerancing (GD&T) | Form, orientation, position, and runout controls, commonly per ASME Y14.5 or ISO GPS standards |
| Bill of materials (BOM) | Parts, quantities, approved sources, revision levels |
| Material specification | Grade, heat treatment, certification requirements |
| Process specification | Welding, coating, plating, heat treatment, cleaning, assembly torque |
| Inspection and test plan | Characteristics, methods, sampling, gauges, records |
| Packaging and labeling | Protection, quantities, markings, traceability |
| Revision control | Revision history, effectivity dates, change notices |
| Special characteristics | Safety-critical and key characteristics flagged for tighter control |

#### Responsibilities Under Build to Print

| Activity | Buyer | Supplier |
| --- | --- | --- |
| Design and its correctness | Responsible | Consulted (through manufacturability feedback) |
| Tolerance allocation | Responsible | Consulted |
| Process planning and tooling | Approves or funds | Responsible |
| Material procurement | Specifies and may direct | Responsible for purchasing to specification |
| Manufacturing conformance | Verifies | Responsible |
| Inspection to drawing | Verifies | Responsible |
| Design changes | Initiates and approves | Evaluates impact, implements |
| Manufacturability improvement proposals | Evaluates | Proposes |

#### Benefits and Limits

| Benefits | Limits |
| --- | --- |
| Maximum design control and IP protection | OEM carries full engineering workload and design risk |
| Low switching cost, since the design is portable | Supplier knowledge is under-used |
| Strong price competition on a shared drawing | Late manufacturability feedback can cause rework |
| Clear inspection and acceptance basis | Tolerance stack and over-specification can raise cost |
| Suits regulated products needing a full design record | Slower development when design finishes before sourcing starts |

#### Design for Manufacturability Feedback

Pure build to print does not preclude supplier input. A **request for manufacturability review** during quotation lets the supplier flag features that raise cost, such as tight tolerances without functional need, difficult tool access, or non-standard materials. Structured feedback loops reduce the main weakness of the model without moving design authority.

### Build to Specification in Depth

#### The Functional Specification

A build-to-specification contract depends on a complete, testable specification. Every requirement should be measurable, and each should have a defined verification method.

| Specification element | Content |
| --- | --- |
| Function and performance | Outputs, capacities, response times, efficiency, accuracy |
| Operating envelope | Temperature, humidity, vibration, shock, ingress protection, electromagnetic environment |
| Interfaces | Mechanical envelope and mounting, electrical and data interfaces, thermal boundary, fluid connections |
| Life and reliability | Design life, failure rate targets, duty cycle, maintenance intervals |
| Safety and compliance | Applicable standards, certifications, hazard requirements |
| Weight, size, and cost targets | Mass, envelope, target price |
| Software and data | Protocols, versioning, cybersecurity requirements |
| Verification | Test method, sample size, pass criteria for each requirement |
| Documentation deliverables | Design records, test reports, certificates, manuals |
| Logistics | Packaging, delivery, sequencing, labeling |

A useful discipline is to write each requirement in a **verifiable form**: a condition, a measurable limit, and a test method. For example, a requirement might read: "The unit shall deliver at least 2.0 kW continuous output at an inlet temperature of 40 °C, verified by the steady-state bench test in the test plan."

#### Responsibilities Under Build to Specification

| Activity | Buyer | Supplier |
| --- | --- | --- |
| Functional specification and interface definition | Responsible | Consulted |
| Detailed design | Reviews at gates | Responsible |
| Design validation to specification | Witnesses or audits | Responsible |
| Tier-2 and Tier-3 sourcing | Informed or consulted | Responsible |
| Manufacturing and process validation | Audits | Responsible |
| Production test and acceptance | Defines criteria | Responsible for execution |
| System-level integration and validation | Responsible | Supports |
| Change control inside the item | Informed | Responsible |
| Change control at the interface | Responsible | Consulted |
| Warranty for item failures | Contractual split | Largely responsible |

#### Benefits and Limits

| Benefits | Limits |
| --- | --- |
| Lower OEM engineering effort on the item | Depends on specification completeness and testability |
| Supplier innovation and economies of scale | Loss of component-level knowledge in the OEM over time |
| Shorter lead time through parallel development | Limited visibility into sub-tier risk |
| Clear allocation of design responsibility | Hold-up risk once the OEM designs around the supplier's item |
| Supplier can reuse proven designs and platforms | Specification gaps surface as integration failures late in the program |

### Tier Structure and Supply Chain Implications

The model chosen shapes the network beneath the buyer. Build to print tends to produce a broad supplier base where the buyer manages many relationships and often directs lower tiers. Build to specification tends to produce a narrower base of capable Tier-1 suppliers who manage their own Tier-2 and Tier-3 networks.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Build to Print vs. Build to Specification Tier Flow (svg_diagram)</text>
<text x="190" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Build to print</text>
<text x="570" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Build to specification</text>
<line x1="380" y1="64" x2="380" y2="400" stroke="#9ca3af" stroke-dasharray="5,4" />
<rect x="95" y="70" width="190" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="190" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buyer: owns full design (TDP)</text>
<rect x="20" y="170" width="100" height="44" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="70" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fabricator A</text>
<rect x="140" y="170" width="100" height="44" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="190" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fabricator B</text>
<rect x="260" y="170" width="100" height="44" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="310" y="197" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fabricator C</text>
<rect x="20" y="290" width="340" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="190" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Materials and processes: specified or directed by buyer</text>
<line x1="70" y1="167" x2="140" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<line x1="190" y1="167" x2="190" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<line x1="310" y1="167" x2="240" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<line x1="70" y1="287" x2="70" y2="217" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<line x1="190" y1="287" x2="190" y2="217" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<line x1="310" y1="287" x2="310" y2="217" stroke="#444444" stroke-width="1.3" marker-end="url(#arrp)" />
<rect x="475" y="70" width="190" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="570" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Buyer: owns specification</text>
<rect x="400" y="170" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="475" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 supplier X</text>
<text x="475" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(owns design)</text>
<rect x="580" y="170" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="655" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 supplier Y</text>
<text x="655" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">(owns design)</text>
<rect x="400" y="290" width="330" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="565" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-2 / Tier-3: selected and managed by Tier-1</text>
<line x1="475" y1="167" x2="540" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="655" y1="167" x2="600" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="475" y1="287" x2="475" y2="223" stroke="#444444" stroke-width="1.5" marker-end="url(#arrp)" />
<line x1="655" y1="287" x2="655" y2="223" stroke="#444444" stroke-width="1.5" marker-end="url(#arrp)" />
<text x="190" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Many relationships, one shared drawing</text>
<text x="570" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Few relationships, competing designs</text>
<text x="380" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arrows show the flow of parts and modules toward the buyer.</text>
</svg>

### Selecting Between the Two Models

#### Decision Factors

| Factor | Favors build to print | Favors build to specification |
| --- | --- | --- |
| Strategic differentiation | High, design is the product advantage | Low, function matters more than form |
| IP sensitivity | High | Low or supplier-held |
| Architecture | Integral, tightly coupled | Modular, stable interfaces |
| Technology maturity | Mature, well understood by buyer | Evolving, supplier holds expertise |
| Buyer design capability | Strong and available | Limited or not worth maintaining |
| Supplier capability | Manufacturing only | Design plus manufacturing plus sub-tier management |
| Supplier market | Many capable fabricators | Competitive set of capable designers |
| Volume | Low to medium, the buyer can absorb design cost | High, supplier scale benefits both |
| Regulatory design record | Buyer must hold complete record | Supplier holds record, buyer verifies |
| Time pressure | Low | High |
| Interface definability | Not critical | Must be complete and testable |
| Switching flexibility | Priority | Secondary to performance and cost |

```mermaid
flowchart TD
    A[Define item and interface boundary] --> B{Design is a differentiator or IP sensitive?}
    B -->|Yes| C{Buyer has design capability and capacity?}
    B -->|No| D{Interface complete and testable?}
    C -->|Yes| E[Build to print]
    C -->|No| F[Shared design to specification with strong IP terms]
    D -->|Yes| G{Capable competitive supplier market?}
    D -->|No| H[Build to print or invest in interface definition]
    G -->|Yes| I[Build to specification]
    G -->|No| F
    E --> J[Define governance and contract terms]
    F --> J
    H --> J
    I --> J
    J --> K[Review model as technology and market evolve]
    K --> B
```

#### Weighted Scoring

A weighted model supports transparent comparison. For factors $j = 1, \dots, J$ with weights $w_j$ summing to 1, and fit scores $s_{mj}$ on a 1 to 5 scale for model $m$:

$$F_m=\sum_{j=1}^{J} w_j\, s_{mj}$$

**Example**

A buyer compares the two models for a hydraulic valve block using four factors.

| Factor (weight) | Build to print fit | Build to specification fit |
| --- | --- | --- |
| Strategic differentiation (0.30) | 5 | 2 |
| Supplier design capability (0.30) | 2 | 5 |
| Interface completeness (0.20) | 3 | 4 |
| Switching flexibility (0.20) | 5 | 2 |

$$F_{BTP}=0.30(5)+0.30(2)+0.20(3)+0.20(5)=1.50+0.60+0.60+1.00=3.70$$



$$F_{BTS}=0.30(2)+0.30(5)+0.20(4)+0.20(2)=0.60+1.50+0.80+0.40=3.30$$

Build to print scores higher at 3.70. The result is sensitive to the weights, particularly supplier design capability and switching flexibility, so a sensitivity check should confirm the choice. The scores are illustrative.

### Economics

#### Total Cost Comparison

For a given item, the total program cost under model $x \in \{BTP, BTS\}$ can be written as:

$$C_x = E_x^{buyer}\,r_b + E_x^{sup}\,r_s + m_x\,V + C_x^{coord} + C_x^{risk}$$

where $E$ is engineering effort in hours, $r_b$ and $r_s$ are hourly rates for the buyer and supplier, $m_x$ is the unit manufacturing price, $V$ is total volume, $C^{coord}$ is coordination cost, and $C^{risk}$ is the expected cost of integration failure, dependency, and design defects.

**Example**

For a bracket assembly over a program, the buyer estimates the following:

| Item | Build to print | Build to specification |
| --- | --- | --- |
| Buyer engineering | 600 hours at $110/hour = $66,000 | 150 hours at $110/hour = $16,500 |
| Supplier engineering | 80 hours at $95/hour = $7,600 | 500 hours at $95/hour = $47,500 |
| Unit price | $41.00 | $38.50 |
| Volume | 120,000 units | 120,000 units |
| Manufacturing total | $4,920,000 | $4,620,000 |
| Coordination | $40,000 | $30,000 |
| Risk allowance | $60,000 | $140,000 |
| **Total** | $5,093,600 | $4,854,000 |

Build to specification is cheaper by about $239,600, or 4.7 percent, driven mainly by the unit price. The risk allowance is more than double, so if the integration risk or supplier dependency were underestimated, the advantage would shrink. A sensitivity test on unit price and risk allowance is advisable. The figures are illustrative.

#### Breakeven Volume for Design Cost

If build to specification requires a one-time supplier design charge (non-recurring engineering, NRE) and yields a lower unit price, the breakeven volume is:

$$V^{*}=\frac{NRE_{BTS}-NRE_{BTP}}{p_{BTP}-p_{BTS}}$$

where $NRE$ is the one-time engineering cost and $p$ is the unit price.

**Example**

Using the figures above, the NRE under BTP is $66,000 + $7,600 = $73,600, and under BTS is $16,500 + $47,500 = $64,000. Because BTS has lower NRE and a lower unit price, it is cheaper at every volume before risk and coordination are considered. If the supplier instead charged $150,000 NRE under BTS, the breakeven would be:

$$V^{*}=\frac{150000-73600}{41.00-38.50}=\frac{76400}{2.50}=30560 \text{ units}$$

Below about 30,560 units, build to print would be cheaper, and above it build to specification would be cheaper, before risk and coordination adjustments. When the buyer plans for volumes well above the breakeven, build to specification is favored on cost alone.

### Interface and Change Control

#### Interface Control Under Each Model

| Aspect | Build to print | Build to specification |
| --- | --- | --- |
| Primary controlled artifact | Drawing and TDP | Functional specification and ICD |
| Who can change the design | Buyer only | Supplier inside the item, buyer at the interface |
| Change trigger | Buyer design change, supplier proposal | Specification change, interface change, supplier improvement |
| Change evaluation | Supplier assesses manufacturability and cost | Buyer assesses system impact, supplier assesses design impact |
| Revision control | Drawing revision with effectivity | Specification version and design baseline |
| Cost of change | Usually borne by buyer | Depends on whether the change is a specification change or a supplier improvement |

#### Change Classification

A practical change classification clarifies who pays and who approves:

| Class | Definition | Typical handling |
| --- | --- | --- |
| Class I (form, fit, or function affected) | Changes interchangeability, interface, safety, or performance | Buyer approval required, cost typically follows initiator |
| Class II (no effect on form, fit, or function) | Internal change with no external effect | Supplier notifies, buyer approval may not be required |
| Supplier-initiated improvement | Cost, quality, or manufacturability improvement | Evaluate benefit, share savings per contract |
| Buyer-initiated specification change | Change to requirements | Equitable adjustment of price and schedule |

Class I and Class II terminology is widely used in configuration management, though definitions vary by industry and standard.

### Quality, Verification, and Acceptance

| Aspect | Build to print | Build to specification |
| --- | --- | --- |
| Acceptance basis | Conformance to drawing | Conformance to specification |
| Typical inspection | Dimensional and material verification, certificates | Performance test, qualification test, process audit |
| First article | FAI against drawing | Design qualification and FAI against design baseline |
| Process control | Capability studies on drawing characteristics | Process validation on supplier's design and process |
| Supplier quality system | Required, often to a recognized quality standard | Required, with design control included |
| Sampling | Per characteristic | Per requirement and per lot |
| Buyer audit focus | Manufacturing process and inspection | Design process, validation, sub-tier management |

#### Process Capability

For a characteristic with specification limits $USL$ and $LSL$, process mean $\mu$, and standard deviation $\sigma$:

$$C_p=\frac{USL-LSL}{6\sigma} \qquad C_{pk}=\min\!\left(\frac{USL-\mu}{3\sigma},\frac{\mu-LSL}{3\sigma}\right)$$

Build-to-print buyers commonly require minimum $C_{pk}$ values on flagged characteristics, with thresholds set by industry practice and the criticality of the feature. The specific threshold is a contract decision.

**Example**

A shaft diameter has $LSL = 24.980$ mm and $USL = 25.020$ mm. The supplier's process has $\mu = 25.002$ mm and $\sigma = 0.005$ mm.

$$C_p=\frac{25.020-24.980}{6(0.005)}=\frac{0.040}{0.030}=1.33$$



$$C_{pk}=\min\!\left(\frac{25.020-25.002}{0.015},\frac{25.002-24.980}{0.015}\right)=\min(1.20,\,1.47)=1.20$$

The process is capable in spread but off-center, so $C_{pk}$ is lower than $C_p$. Whether 1.20 is acceptable depends on the contract threshold.

### Intellectual Property and Tooling

| Topic | Build to print | Build to specification |
| --- | --- | --- |
| Design IP | Buyer | Supplier, unless otherwise agreed |
| Specification IP | Buyer | Buyer |
| Manufacturing process IP | Supplier | Supplier |
| Tooling | Typically buyer-owned or buyer-funded | Negotiated, often supplier-owned unless buyer pays for dedicated tooling |
| Improvements | Buyer typically owns design improvements, supplier owns process improvements | Supplier owns design improvements, buyer may require license or exclusivity |
| Software and firmware | Buyer | Supplier, with escrow or license terms |
| Data rights | Buyer holds full data rights | Buyer holds specification and interface data, access to design data by agreement |

In build to print, a supplier that holds no design rights cannot sell the same design to others, which protects the buyer. In build to specification, the buyer should negotiate for **design data escrow**, **license-back rights**, or **tooling ownership** where dependency is material.

### Contractual Mechanisms

| Mechanism | Build to print | Build to specification |
| --- | --- | --- |
| Core document | Purchase order with drawing reference and revision | Supply agreement with specification and ICD |
| Warranty | Workmanship and conformance to drawing | Performance to specification, design warranty |
| Liability for design defects | Buyer | Supplier, up to defined limits |
| Quality agreement | Inspection, certification, traceability | Design control, validation, change notification |
| Price structure | Piece price, tooling charges | Piece price, NRE, target-cost roadmap |
| Cost-reduction mechanism | Supplier process improvement sharing | Open-book cost, annual price-down, gain-sharing |
| Dual-source clause | Natural, same drawing | Requires specification-compliant second design or license |
| Business continuity | Drawing transfer and tooling access | Step-in rights, design escrow, last-time buy |
| Termination and transition | Drawing and tooling handover | Design transfer terms, licensed continued use |

Warranty and liability splits depend on the contract, the product, and the governing jurisdiction. Buyers remain answerable to end customers and regulators in either model, so contract terms allocate cost recovery between the parties but do not remove external obligations.

### Risks and Failure Modes

| Risk | Model | Mechanism | Mitigation |
| --- | --- | --- | --- |
| Over-specification | Build to print | Unnecessary tight tolerances or materials raise cost | Manufacturability review, tolerance analysis, functional need review |
| Late manufacturability issues | Build to print | Supplier discovers problems after design freeze | Early supplier review, prototype builds |
| Buyer engineering bottleneck | Build to print | Buyer cannot keep pace with drawing changes | Reserve build to print for critical items |
| Under-use of supplier knowledge | Build to print | No supplier-led improvements | Value-engineering incentives, suggestion programs |
| Incomplete specification | Build to specification | Gaps lead to disputes and integration failure | Requirements reviews, verifiable requirement format, joint reviews |
| Capability erosion | Build to specification | Buyer loses ability to evaluate or replace the design | Retain architects, periodic design audits |
| Hold-up and lock-in | Build to specification | Supplier-specific design raises switching cost | Second source, escrow, tooling ownership |
| Hidden sub-tier risk | Build to specification | Buyer cannot see Tier-2 and Tier-3 failures | Sub-tier disclosure, audit rights, supplier mapping |
| Specification drift | Build to specification | Requirements change without cost and schedule adjustment | Formal change control, equitable adjustment rules |
| Counterfeit or unauthorized substitution | Both | Parts or materials differ from the documented design | Traceability, certificates of conformance, approved source lists |
| Ambiguous responsibility in hybrids | Hybrid | Unclear who owns which part of the design | Responsibility matrix, explicit design authority statements |

### Hybrid Models

Real programs often combine both models within a single item.

| Hybrid pattern | Description | Use |
| --- | --- | --- |
| Controlled critical features | Critical dimensions, materials, and processes fixed by drawing, remaining features left to supplier | Items where only part of the design is differentiating |
| Source-controlled specification | Functional specification plus an approved vendor or material list | Safety-critical or qualified-source items |
| Reference design | Buyer provides an example design, supplier may deviate if specification is met | Speeds quoting while preserving supplier freedom |
| Staged transition | Start with build to specification for speed, then convert to build to print for dual sourcing | Programs needing early launch and later cost competition |
| Supplier design with buyer ownership | Supplier performs design work under a development contract, buyer owns the resulting TDP | Combines supplier expertise with buyer portability |

### Worked Computation

**Example**

The script computes the total cost comparison, the breakeven volume with an alternative NRE, and the process capability indices from the earlier examples.

```python
# Total cost comparison
RATE_BUYER = 110
RATE_SUP = 95
VOLUME = 120_000

models = {
    "build_to_print": {
        "buyer_hours": 600, "sup_hours": 80, "unit_price": 41.00,
        "coord": 40_000, "risk": 60_000,
    },
    "build_to_spec": {
        "buyer_hours": 150, "sup_hours": 500, "unit_price": 38.50,
        "coord": 30_000, "risk": 140_000,
    },
}

totals = {}
for name, m in models.items():
    eng_buyer = m["buyer_hours"] * RATE_BUYER
    eng_sup = m["sup_hours"] * RATE_SUP
    manufacturing = m["unit_price"] * VOLUME
    total = eng_buyer + eng_sup + manufacturing + m["coord"] + m["risk"]
    totals[name] = total
    print(f"{name}: engineering={eng_buyer + eng_sup:,.0f}, "
          f"manufacturing={manufacturing:,.0f}, total={total:,.0f}")

diff = totals["build_to_print"] - totals["build_to_spec"]
print(f"BTS advantage: {diff:,.0f} ({100 * diff / totals['build_to_print']:.1f}%)")

# Breakeven volume with alternative BTS NRE
nre_btp = 600 * RATE_BUYER + 80 * RATE_SUP
nre_bts_alt = 150_000
breakeven = (nre_bts_alt - nre_btp) / (41.00 - 38.50)
print(f"Breakeven volume (BTS NRE 150,000): {breakeven:,.0f} units")

# Process capability
usl, lsl, mu, sigma = 25.020, 24.980, 25.002, 0.005
cp = (usl - lsl) / (6 * sigma)
cpk = min((usl - mu) / (3 * sigma), (mu - lsl) / (3 * sigma))
print(f"Cp={cp:.2f}, Cpk={cpk:.2f}")
```

**Output**



```
build_to_print: engineering=73,600, manufacturing=4,920,000, total=5,093,600
build_to_spec: engineering=64,000, manufacturing=4,620,000, total=4,854,000
BTS advantage: 239,600 (4.7%)
Breakeven volume (BTS NRE 150,000): 30,560 units
Cp=1.33, Cpk=1.20
```

The results match the hand calculations above. The cost figures are illustrative, and the model excludes factors such as tooling investment differences, inventory effects, and currency or logistics cost.

### Governance and Lifecycle

| Governance element | Purpose |
| --- | --- |
| Sourcing model policy | Defines criteria for assigning build to print, build to specification, or hybrid by part class |
| Design authority register | Records who owns the design for each item |
| Configuration management | Controls drawing revisions or specification baselines |
| Change control board | Evaluates cross-item impact of changes |
| Supplier scorecard | Tracks delivery, quality, cost, responsiveness, and engineering contribution |
| Interface control board | Owns ICDs and approves interface deviations |
| Periodic model review | Reassesses whether the model still fits as technology and strategy evolve |

#### Lifecycle Stages

1. **Requirements and scope.** Define function, interface, and candidate sourcing model.
2. **Supplier selection.** Assess capability, financial health, and quality system.
3. **Quotation.** For build to print, quote against the TDP. For build to specification, quote against the specification and target cost.
4. **Design or design release.** Build to print finalizes the TDP. Build to specification runs supplier design and gate reviews.
5. **Qualification.** FAI, design qualification, process validation.
6. **Ramp-up and series production.** Deliver, measure, and improve.
7. **Change management.** Control revisions or baselines through the agreed board.
8. **Model review.** Assess migration between models.
9. **End of life.** Last-time buy, service parts plan, and managed exit.

### Model Migration

| Migration | Typical trigger | Key actions |
| --- | --- | --- |
| Build to specification to build to print | Dual-sourcing need, IP concern, supplier performance issue | Acquire or generate a TDP, qualify second sources, transfer tooling |
| Build to print to build to specification | Supplier capability grows, item becomes commodity-like | Write functional specification and ICD, define acceptance tests, invite supplier design |
| Either to catalog part | Standard product meets the need at lower cost | Validate FFF equivalence, qualify the catalog item |
| Either to in-house | Strategic importance rises or supply risk grows | Rebuild capability, transfer design and process knowledge |

Migration toward more buyer control is usually harder than migration toward less, because the buyer must reconstruct design knowledge or negotiate data rights that may not have been secured.

### Practical Guidelines

- Choose the model per item, not per supplier or per program.
- Use build to print when the design is differentiating, integral, IP-sensitive, or when portability across suppliers is a priority.
- Use build to specification when the interface is stable and testable, the supplier market is capable, and the item is not core.
- Treat the TDP and the functional specification as the contract. Review them for completeness before sourcing.
- Write each specification requirement in verifiable form, with a limit and a test method.
- Seek supplier manufacturability feedback in build to print before the design is released.
- Retain architectural and interface knowledge even when component design is outsourced.
- Negotiate escrow, license-back, or tooling ownership where build to specification creates dependency.
- Classify changes and define who pays for each class before production begins.
- Require sub-tier visibility and flow-down of quality and compliance requirements.
- Review the sourcing model at defined intervals and when technology or strategy changes.

**Key Points**

- Build to print gives the buyer design authority and portability, and it relies on a complete technical data package.
- Build to specification gives the supplier design authority and innovation scope, and it relies on a complete and testable functional specification.
- The two models correspond to the white-box and black-box ends of the supplier involvement spectrum, and hybrids are common.
- Model choice depends on strategic differentiation, architecture, technology maturity, supplier capability, supplier market structure, interface definability, and volume.
- Responsibility for design defects follows design authority, while the buyer remains answerable to customers and regulators in either model.
- Cost comparisons must include engineering effort, unit price, coordination, and risk, and a sensitivity test should confirm the result.
- Build to specification requires protection against lock-in through escrow, tooling ownership, and second-source planning.
- Change classification and configuration management keep either model controlled over the item's lifecycle.

**Conclusion**

Build to print and build to specification represent two ways of dividing design authority between a buyer and a supplier. Build to print keeps the design with the buyer and uses the supplier for manufacturing capability. Build to specification gives the supplier design responsibility against a functional specification. The right choice follows from the strategic role of the item, the maturity of the interface, the capability of the supplier base, and the buyer's need for control and portability. Strong documentation, measurable acceptance criteria, clear change control, and protective contract terms make either model workable, and periodic review keeps the choice aligned with the evolving product and market.

**Related Topics**

- Black box, gray box, and white box supplier involvement
- Modularity and supplier responsibility
- Technical data packages and configuration management
- Interface control documents and requirements engineering
- Early supplier involvement and joint development agreements
- Make-versus-buy and strategic sourcing frameworks
- Target costing and open-book costing
- Intellectual property allocation, tooling ownership, and design data escrow
- First article inspection and production part approval processes
- Supplier tier mapping and supply chain risk management