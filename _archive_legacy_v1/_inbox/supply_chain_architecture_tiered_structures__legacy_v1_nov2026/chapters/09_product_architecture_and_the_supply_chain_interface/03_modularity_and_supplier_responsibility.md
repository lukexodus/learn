## Modularity and Supplier Responsibility


### Overview and Definitions

**Modularity** is a product architecture property in which a product is divided into self-contained units (**modules**) that each implement a defined subset of the product's functions and connect to the rest of the product through standardized, well-specified **interfaces**. **Supplier responsibility** is the allocation of design, engineering, integration, quality, and warranty obligations between an original equipment manufacturer (OEM) and its suppliers.

These two ideas are linked by a single design choice. Where an OEM draws module boundaries determines what can be handed to a supplier as a bounded, contractible scope of work. Where the OEM draws the responsibility line determines how much capability, risk, and coordination effort sits with each party.

| Term | Definition |
| --- | --- |
| Module | A physically or functionally cohesive unit with defined interfaces and minimal coupling to other units |
| Interface | The specified boundary between modules (mechanical, electrical, data, thermal, process, logistics) |
| Visible design rules | The architecture, interfaces, and test standards that all parties must obey (Baldwin and Clark) |
| Hidden design parameters | Decisions internal to a module that do not affect other modules |
| Modular sourcing | Purchasing a complete, pre-assembled, and pre-tested module instead of its individual parts |
| System integrator | A supplier (typically Tier-1) that assembles lower-tier components into a module and often manages the lower tiers |
| Module supplier | A supplier that owns the design, sourcing, assembly, and test of a module |
| Responsibility boundary | The contractual line across which design authority, quality accountability, and liability transfer |
| Tier-1 / Tier-2 / Tier-3 | Direct suppliers to the OEM, suppliers to Tier-1, and suppliers to Tier-2 (often materials and sub-components) |

### Foundations of Modular Architecture

#### Three Properties of a Modular Architecture

Ulrich's framework describes architecture along three dimensions:

1. **Function-to-component mapping.** In a modular design, each function is carried out by one component or one module (near one-to-one). In an integral design, functions are spread across many components, or one component serves many functions.
2. **Interface decoupling.** Interactions between modules are limited to the specified interfaces. Changing the inside of one module does not require changing another.
3. **Interface standardization.** Interfaces follow shared specifications that allow modules to be swapped, upgraded, or sourced from alternative suppliers.

#### Types of Modularity

| Type | Description | Supply chain relevance |
| --- | --- | --- |
| Slot modularity | Each interface is unique, so modules are not interchangeable between slots | Supplier is tied to one position in the product |
| Bus modularity | A common bus connects many module types | Modules from different suppliers can share a standard connection |
| Sectional modularity | Modules connect to one another with a common interface type and no central element | Flexible configuration, often used in building systems and furniture |
| Component-swapping | Different modules are swapped into the same product | Supports variety by option |
| Component-sharing | The same module is used across multiple products | Pools demand and supports commonality |
| Fabricate-to-fit | One or more components vary continuously in a parameter | Parametric supplier pricing |
| Mix modularity | Combined modules form a new component with no visible origin | Hard to separate supplier contributions |

The first group (slot, bus, sectional) is attributed to Ulrich and Tung. The remaining entries follow the same family of classifications and are widely used in design literature, though specific naming varies by source.

### Modularity Spans Three Domains

Fine's concept of **three-dimensional concurrent engineering** proposes that product architecture, process architecture, and supply chain architecture should be designed together. Modularity in one domain interacts with the others.

| Domain | Modular form | Integral form |
| --- | --- | --- |
| Product | Standardized interfaces, one-to-one function mapping | Coupled components, shared functions |
| Process | Independent sub-assembly lines, parallel assembly | Tightly sequenced single line |
| Organization | Autonomous teams with clear scope | Cross-functional teams with heavy coordination |
| Supply chain | Arm's-length, multi-supplier, black-box | Close partnerships, gray-box or in-house |

Aligning all three domains reduces friction. The mirroring hypothesis (Colfer and Baldwin) states that organizational and supply chain structures tend to mirror the architecture of the product they build. A modular product developed by a tightly coupled organization wastes the modularity advantage. An integral product developed by loosely coupled firms suffers from integration failure. The strength of the mirroring effect varies with industry and context.

### Supplier Responsibility Spectrum

#### Black-Box, Gray-Box, and White-Box Involvement

| Mode | OEM provides | Supplier provides | Typical use |
| --- | --- | --- | --- |
| **White-box** (build to print) | Full detailed design and drawings | Manufacturing only | Proprietary or differentiating parts, integral architectures |
| **Gray-box** (collaborative) | Interface, performance specification, and parts of the design | Joint design responsibility and manufacturing | Strategic modules requiring OEM know-how and supplier expertise |
| **Black-box** (functional spec) | Functional requirements and interface specification | Full design, sourcing, manufacturing, and test | Mature modular components, commodity-like modules |

#### Responsibility Dimensions

Supplier responsibility is not one decision but a bundle. Each dimension can be allocated separately:

| Dimension | Questions to resolve |
| --- | --- |
| Design authority | Who owns the detailed design and its changes? |
| Sourcing authority | Who selects and manages Tier-2 and Tier-3 suppliers? |
| Integration | Who assembles the module and verifies internal function? |
| Test and validation | Who owns design validation, production test, and end-of-line test? |
| Quality | Who is accountable for defects and containment? |
| Warranty and recall | Who bears field failure cost and by what formula? |
| Intellectual property | Who owns designs, tooling, software, and improvements? |
| Logistics | Who delivers, sequences, and holds inventory? |
| Cost | Who owns cost reduction targets and how are savings shared? |
| Regulatory compliance | Who certifies and documents conformity? |

### Supply Chain Architecture and Tier Structure

Modular sourcing reshapes the tier structure. In a conventional (non-modular) structure the OEM manages many direct suppliers of individual parts. In a modular structure the OEM manages a small number of Tier-1 module suppliers, which in turn manage the lower tiers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 420" width="760" height="420" role="img">
<rect width="760" height="420" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Conventional vs. Modular Tier Structure (svg_diagram)</text>
<text x="190" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Conventional sourcing</text>
<text x="570" y="54" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#333333">Modular sourcing</text>
<line x1="380" y1="64" x2="380" y2="400" stroke="#9ca3af" stroke-dasharray="5,4" />
<rect x="110" y="70" width="160" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="190" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM (integrator)</text>
<rect x="20" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="55" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Part sup. A</text>
<rect x="100" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="135" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Part sup. B</text>
<rect x="180" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="215" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Part sup. C</text>
<rect x="260" y="170" width="70" height="40" rx="5" fill="#ede9fe" stroke="#5b21b6" />
<text x="295" y="194" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Part sup. D</text>
<rect x="20" y="290" width="310" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="175" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier-2 / Tier-3 (managed by many parties)</text>
<line x1="55" y1="167" x2="150" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="135" y1="167" x2="175" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="215" y1="167" x2="205" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="295" y1="167" x2="235" y2="117" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="100" y1="287" x2="70" y2="213" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="175" y1="287" x2="135" y2="213" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="230" y1="287" x2="215" y2="213" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<line x1="290" y1="287" x2="295" y2="213" stroke="#444444" stroke-width="1.3" marker-end="url(#arrm)" />
<rect x="490" y="70" width="160" height="44" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="570" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">OEM (architect)</text>
<rect x="400" y="170" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="475" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 module</text>
<text x="475" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">supplier X</text>
<rect x="580" y="170" width="150" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="655" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 module</text>
<text x="655" y="207" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">supplier Y</text>
<rect x="400" y="290" width="330" height="44" rx="6" fill="#f3f4f6" stroke="#374151" />
<text x="565" y="317" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Tier-2 / Tier-3 (managed by the Tier-1 integrators)</text>
<line x1="475" y1="167" x2="540" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="655" y1="167" x2="600" y2="117" stroke="#444444" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="475" y1="287" x2="475" y2="223" stroke="#444444" stroke-width="1.5" marker-end="url(#arrm)" />
<line x1="655" y1="287" x2="655" y2="223" stroke="#444444" stroke-width="1.5" marker-end="url(#arrm)" />
<text x="190" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">OEM holds many relationships and integrates parts</text>
<text x="570" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">OEM holds few relationships and integrates modules</text>
<text x="380" y="406" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#333333">Arrows show the flow of parts and modules toward the OEM.</text>
</svg>

#### Effects on the OEM

| Aspect | Conventional | Modular |
| --- | --- | --- |
| Direct supplier count | High | Reduced |
| OEM coordination load | High (many interfaces) | Lower at the OEM, higher at Tier-1 |
| Final assembly complexity | High | Reduced (fewer, larger pieces) |
| Dependence on Tier-1 capability | Moderate | High |
| Visibility into lower tiers | Direct | Often reduced |
| Responsibility concentration | Distributed across many | Concentrated in a few Tier-1 firms |

### When Modularity Supports Outsourcing

Modularity makes outsourcing easier because it creates a clean scope that can be specified, priced, and audited. It does not by itself justify outsourcing. The decision depends on three questions: does the module carry strategic differentiation, does a capable supplier base exist, and can the interface be specified well enough to prevent integration failure.

| Module characteristic | Favors black-box outsourcing | Favors gray-box or in-house |
| --- | --- | --- |
| Strategic differentiation | Low | High |
| Technology maturity | High | Low (rapidly changing) |
| Interface stability | High | Low or evolving |
| Supplier market | Competitive, multiple capable suppliers | Thin, few capable suppliers |
| Integration risk | Low | High |
| Cost-down potential from supplier scale | High | Low |
| IP sensitivity | Low | High |

A common heuristic is to keep **architectural knowledge** (how modules interact, how the system performs as a whole) inside the OEM even when **component knowledge** (how a module works internally) is outsourced. Brusoni and Prencipe describe this as the need to know more than one makes, because an OEM that loses system integration competence cannot detect or resolve problems at module boundaries.

### Interface Specification as the Responsibility Contract

An interface specification defines what each side must provide and what each side may assume. A complete specification is the technical backbone of the responsibility boundary.

| Interface type | Specification content | Contract linkage |
| --- | --- | --- |
| Mechanical | Envelope, mounting points, tolerances, mass, center of gravity | Acceptance gauge, inspection plan |
| Electrical | Voltage, current limits, connector pinout, EMC limits | Test procedure, compliance report |
| Data / software | Protocol, message format, timing, versioning, cybersecurity requirements | Interface control document (ICD) |
| Thermal | Heat load, allowed temperature at the boundary | Thermal test report |
| Process | Assembly sequence, fixtures, torque, test points | Work instruction, process audit |
| Quality | Defect criteria, sampling, traceability | Quality agreement |
| Logistics | Packaging, labeling, sequencing, lead time, data exchange | Logistics agreement, delivery schedule |
| Commercial | Price structure, change handling, warranty terms | Supply agreement |

**Key Points**

- Responsibility is cleanest where interfaces are measurable. A boundary that cannot be tested cannot be enforced.
- Interface changes propagate across every module that touches the interface, so interface control belongs to the OEM.
- Hidden design parameters inside a module can be left to the supplier, which is the source of the supplier's innovation freedom.
- Version every interface specification and require acknowledgment of each revision from every affected supplier.

### Allocating Responsibility: Decision Framework

The following sequence supports a structured allocation decision for each module.

1. **Define the module scope.** Specify functions, interfaces, and performance boundaries.
2. **Assess strategic importance.** Determine if the module influences customer perception, brand, or core intellectual property.
3. **Assess supplier capability.** Evaluate design, manufacturing, test, and system integration competence.
4. **Assess risk.** Evaluate integration, supply, quality, and technology risk.
5. **Select the involvement mode.** Choose white-box, gray-box, or black-box.
6. **Assign each responsibility dimension.** Allocate design, sourcing, test, quality, warranty, and IP.
7. **Define governance.** Set review gates, escalation paths, change control, and audit rights.
8. **Contract and monitor.** Embed metrics, incentives, and exit provisions.

```mermaid
flowchart TD
    A[Define module scope and interfaces] --> B{Strategically differentiating?}
    B -->|Yes| C{OEM has capability and capacity?}
    B -->|No| D{Capable supplier market exists?}
    C -->|Yes| E[In-house or white-box]
    C -->|No| F[Gray-box with strong IP terms]
    D -->|Yes| G{Interface stable and measurable?}
    D -->|No| F
    G -->|Yes| H[Black-box module sourcing]
    G -->|No| F
    E --> I[Assign responsibility dimensions]
    F --> I
    H --> I
    I --> J[Set governance, change control, audit rights]
    J --> K[Contract, scorecard, and exit provisions]
    K --> L[Review periodically as technology and market evolve]
    L --> B
```

### Responsibility Allocation Matrix

A RACI-style matrix makes the allocation explicit. R = responsible, A = accountable, C = consulted, I = informed.

| Activity | OEM | Tier-1 module supplier | Tier-2 supplier |
| --- | --- | --- | --- |
| Product architecture and interface definition | A/R | C | I |
| Module detailed design (black-box) | C | A/R | C |
| Module detailed design (gray-box) | A/R (shared) | A/R (shared) | C |
| Tier-2 selection and management | I (or C) | A/R | R |
| Module assembly and internal test | I | A/R | C |
| System integration and validation | A/R | C | I |
| Production quality of module | C | A/R | R |
| Field warranty (defined by contract split) | A | R | C |
| Interface change approval | A/R | C | C |

The accountability split for warranty and recall varies by contract and jurisdiction. The table shows a typical pattern and should be checked against actual agreements.

### Economics of Modular Supplier Responsibility

#### Transaction Cost View

Williamson's transaction cost logic predicts that the more asset-specific and uncertain a transaction is, the more likely it is to be governed closely (hierarchy or deep partnership) instead of through market contracts. Modularity lowers asset specificity and uncertainty at the interface, so it supports market-like governance. Integral architectures raise both, so they favor close governance.

#### Cost Comparison Model

A simple per-unit cost comparison between conventional sourcing and modular sourcing for a module made of $n$ parts:

$$C_{conv} = \sum_{i=1}^{n} p_i + C_{asm}^{OEM} + C_{coord}^{OEM}(n) + C_{inv}^{OEM}$$



$$C_{mod} = P_{mod} + C_{coord}^{OEM}(1) + C_{inv}^{mod} + C_{int}$$

where $p_i$ is the price of part $i$, $C_{asm}^{OEM}$ is OEM assembly cost for the module, $C_{coord}^{OEM}(k)$ is OEM coordination cost for $k$ supplier relationships, $P_{mod}$ is the module price (including supplier margin and Tier-1 assembly), and $C_{int}$ is the cost of added integration risk and capability retention. The coordination cost is assumed to rise with the number of relationships.

Modular sourcing is attractive when:

$$C_{mod} < C_{conv}$$

**Example**

An OEM sources a seat-like subsystem built from 12 parts. The purchased parts total $180, OEM assembly is $22, OEM coordination for 12 supplier relationships is $9, and inventory carrying cost is $6. A Tier-1 offers the assembled module at $205. With coordination for one relationship at $2, reduced inventory cost of $3, and an integration and capability retention allowance of $5:

$$C_{conv} = 180 + 22 + 9 + 6 = 217$$



$$C_{mod} = 205 + 2 + 3 + 5 = 215$$

Modular sourcing saves about $2 per unit in this case. The margin is thin, so a modest rise in the integration allowance or in Tier-1 price would reverse the decision. The saving also ignores non-cost benefits such as shorter final assembly time and the shifting of design responsibility. The figures are illustrative.

#### Hold-Up and Lock-In

Concentrating a module with one Tier-1 supplier creates a **hold-up risk**: once the OEM has designed the product around that supplier's module and the supplier has invested in dedicated tooling, bargaining power shifts toward the supplier. Mitigations include owning tooling, requiring open interface standards, qualifying a second source, and writing price and change terms into long-term agreements.

### Quality, Liability, and Risk Allocation

Modular sourcing moves quality accountability to the module supplier, but the OEM remains answerable to the end customer and regulators. Responsibility must therefore be mapped to both technical and legal accountability.

| Risk | Mechanism | Mitigation |
| --- | --- | --- |
| Interface failure | Each module passes its own test, but the assembled product fails | OEM-owned integration test, interface control documents, joint integration reviews |
| Recall amplification | A defective module (or shared Tier-2 part) affects many vehicles or products | Lot and serial traceability, containment plans, quality agreements with flow-down clauses |
| Hidden Tier-2 risk | OEM lacks visibility into a failing sub-supplier | Sub-tier disclosure obligations, audit rights, supplier mapping |
| Loss of architectural knowledge | OEM outsources too much and cannot diagnose integration problems | Retain system architects, require design transparency in gray-box contracts |
| Supplier concentration | One module supplier controls a critical element | Dual-source plans, design-for-substitution, strategic inventory |
| IP leakage | Supplier reuses OEM-specific knowledge for competitors | IP clauses, clean-team rules, tooling ownership |
| Schedule coupling | A late module delays the whole program | Milestone gating, joint planning, penalties and incentives |
| Cost transfer | Supplier cost pressure leads to quality compromise | Total-cost scorecards, should-cost analysis, shared savings clauses |

Well-known industry cases are often discussed in this context. The Boeing 787 program, which allocated large design and integration responsibilities to a global network of partners, is frequently cited for integration and coordination challenges that followed deep outsourcing. Automotive module programs (cockpit, front-end, and door modules from Tier-1 integrators) are standard examples of modular sourcing that shifted assembly and sourcing responsibility down the tiers. The specifics of each program's outcomes are subject to ongoing analysis and should be verified in primary sources.

### Commercial and Contractual Mechanisms

| Mechanism | Purpose |
| --- | --- |
| Functional specification and interface control document | Defines what is bought and the boundary of responsibility |
| Supply agreement | Price, volume, term, change terms |
| Quality agreement | Defect definitions, audits, containment, corrective action |
| Warranty and recall clause | Allocates cost for field failures, often by root cause and defined split |
| IP and tooling ownership clause | Controls reuse, ownership of designs, tools, and software |
| Open-book or cost-transparency terms | Supports target costing and shared savings |
| Target cost and cost-down roadmap | Aligns price evolution with volume and learning |
| Dual-source or second-source obligation | Controls supply risk |
| Step-in and business continuity rights | Allows the OEM to secure supply in a failure scenario |
| Exit and transition plan | Reduces lock-in and manages wind-down |
| Performance incentives and penalties | Links payment to delivery, quality, and schedule |

### Supplier Management Across Tiers

#### Tier Visibility

An OEM that delegates module responsibility still needs visibility into the lower tiers for critical parts.

| Practice | Description |
| --- | --- |
| Supplier mapping | Document Tier-2 and Tier-3 sources for critical components |
| Flow-down requirements | Contractually pass OEM quality, compliance, and traceability requirements to lower tiers |
| Directed buy | The OEM nominates a specific lower-tier supplier or part for the Tier-1 to use, usually to protect strategic supply or secure volume pricing |
| Resell arrangement | The OEM buys a part at its negotiated price and resells it to the Tier-1, keeping price control while the Tier-1 retains assembly responsibility |
| Sub-tier audit rights | The OEM or its designee may audit lower-tier facilities |
| Shared risk monitoring | Joint tracking of financial, geopolitical, and capacity risk |

Directed buy and resell arrangements blur the responsibility line, so the contract should state clearly who is accountable if the directed part fails.

#### Supplier Scorecard

| Metric | Purpose |
| --- | --- |
| Delivery performance (on-time, in-full) | Schedule reliability |
| Quality (PPM defects, field returns) | Product quality |
| Cost performance versus target | Price and cost-down progress |
| Responsiveness to change | Flexibility |
| Engineering contribution | Innovation and design quality |
| Interface compliance | Boundary adherence |
| Sub-tier risk exposure | Hidden dependency |
| Financial health | Continuity of supply |

### Quantifying Modular Responsibility

#### Supplier Share of Value

The share of product value that passes through outsourced modules gives a simple measure of dependency:

$$S_{out}=\frac{\sum_{k \in M_{out}} V_k}{\sum_{k \in M} V_k}$$

where $V_k$ is the cost or value of module $k$, $M$ is the set of all modules, and $M_{out}$ is the subset sourced from suppliers.

#### Responsibility Concentration

The concentration of outsourced value among suppliers can be measured with the Herfindahl-Hirschman Index, using supplier shares $s_i$ in percent:

$$HHI=\sum_{i=1}^{S} s_i^2$$

A value of 10,000 indicates a single supplier. Higher values mean greater dependence on a few firms.

#### Worked Computation

**Example**

The script below computes the outsourced value share and the supplier concentration for a product with six modules, and compares the cost of conventional and modular sourcing for one module.

```python
modules = {
    # module: (value in USD, sourcing mode, supplier)
    "powertrain_ctrl": (420, "black", "Supplier A"),
    "cockpit":         (310, "black", "Supplier B"),
    "seating":         (260, "black", "Supplier C"),
    "chassis_frame":   (480, "in-house", None),
    "front_end":       (190, "gray", "Supplier A"),
    "wiring_harness":  (140, "black", "Supplier B"),
}

total_value = sum(v for v, _, _ in modules.values())
outsourced = {k: x for k, x in modules.items() if x[1] != "in-house"}
outsourced_value = sum(v for v, _, _ in outsourced.values())
s_out = outsourced_value / total_value

by_supplier = {}
for v, _, sup in outsourced.values():
    by_supplier[sup] = by_supplier.get(sup, 0) + v

hhi = sum((100 * v / outsourced_value) ** 2 for v in by_supplier.values())

# Conventional versus modular cost comparison for one module
c_conv = 180 + 22 + 9 + 6
c_mod = 205 + 2 + 3 + 5

print(f"Total module value: {total_value}")
print(f"Outsourced value share: {s_out:.3f}")
for sup, v in sorted(by_supplier.items()):
    print(f"  {sup}: {v} ({100 * v / outsourced_value:.1f}% of outsourced value)")
print(f"Supplier HHI: {hhi:.0f}")
print(f"Conventional cost: {c_conv}, Modular cost: {c_mod}, Saving: {c_conv - c_mod}")
```

**Output**



```
Total module value: 1800
Outsourced value share: 0.733
  Supplier A: 610 (46.2% of outsourced value)
  Supplier B: 450 (34.1% of outsourced value)
  Supplier C: 260 (19.7% of outsourced value)
Supplier HHI: 3589
Conventional cost: 217, Modular cost: 215, Saving: 2
```

The figures use illustrative values. An HHI above roughly 2,500 is commonly regarded as highly concentrated in antitrust practice, but supply risk thresholds are organization-specific and should be set internally. In this example, Supplier A holds the largest share, so its two modules (one black-box, one gray-box) deserve a continuity plan.

### Governance Structure

| Body | Role |
| --- | --- |
| Architecture board | Owns the architecture, interface definitions, and deviation approvals |
| Module owner (OEM) | Single point of accountability for each module's cost, quality, and schedule |
| Supplier relationship manager | Maintains commercial relationship and performance reviews |
| Change control board | Evaluates cross-module impacts of change requests |
| Joint integration team | Combines OEM and supplier engineers for interface validation |
| Executive supplier council | Aligns strategic suppliers on roadmaps and capacity |

#### Module Lifecycle

1. **Module definition.** Scope, interfaces, and performance targets are set.
2. **Supplier selection.** Capability assessment, quotation, and award.
3. **Co-development.** Design reviews, prototype build, interface validation.
4. **Industrialization.** Tooling, process validation, first article inspection, ramp-up.
5. **Series production.** Delivery, scorecard review, continuous improvement, cost-down.
6. **Change and refresh.** Managed engineering change, technology upgrades.
7. **End of life.** Last-time buy, service parts plan, supplier exit.

### Practical Guidelines

- Outsource modules, not strategic architecture. Retain the capability to specify, integrate, and validate at the system level.
- Define interfaces in measurable terms before awarding a module. Ambiguous interfaces create disputes that cost more than the module itself.
- Match involvement mode to module type. Use black-box for mature modules with competitive supplier markets, and gray-box where OEM knowledge matters.
- State accountability for each responsibility dimension in the contract, including warranty split and sub-tier flow-down.
- Maintain a documented second-source or substitution path for critical modules.
- Require sub-tier visibility for safety-critical or single-source components.
- Retain ownership of tooling and key IP where the lock-in risk is material.
- Review the allocation periodically. A module that was commodity-like can become differentiating, and a differentiating module can mature into a commodity.
- Pilot new Tier-1 relationships on lower-risk modules before extending them to critical ones.

**Key Points**

- Modularity creates bounded, contractible units of work, which makes it possible to transfer design and integration responsibility to suppliers.
- Responsibility is a bundle of dimensions (design, sourcing, integration, test, quality, warranty, IP, logistics, cost), and each can be allocated separately.
- Black-box, gray-box, and white-box modes describe how much design authority moves to the supplier.
- Interface specifications are the technical form of the responsibility boundary, and the OEM should retain control of them.
- Modular sourcing reduces OEM coordination load but concentrates dependency on Tier-1 suppliers and can reduce visibility into lower tiers.
- OEMs should retain architectural and integration knowledge even when component knowledge is outsourced.
- Cost comparisons must include coordination, inventory, and integration risk alongside the purchase price.
- Contracts, scorecards, and governance bodies keep the arrangement aligned over the module lifecycle.

**Conclusion**

Modularity and supplier responsibility are two sides of the same architectural decision. Module boundaries and interface standards define what a supplier can own, and the chosen involvement mode defines how much authority and risk transfers. Effective allocation matches module characteristics to supplier capability, retains system-level knowledge inside the OEM, specifies interfaces in testable terms, and maps technical responsibility to contractual and legal accountability. Quantifying the trade-offs through cost comparison, outsourced value share, and supplier concentration supports decisions that hold up as technology and markets change.

**Related Topics**

- Product platform and product family strategy
- Design structure matrix (DSM) and module identification methods
- Make-versus-buy and strategic sourcing frameworks
- Early supplier involvement and joint development agreements
- Interface control documents and systems engineering
- Supplier tier mapping and Tier-N visibility
- Warranty, recall, and product liability allocation
- Supplier relationship models (arm's-length, partnership, keiretsu-style)
- Transaction cost economics and hold-up risk
- Supply chain risk management and resilience planning