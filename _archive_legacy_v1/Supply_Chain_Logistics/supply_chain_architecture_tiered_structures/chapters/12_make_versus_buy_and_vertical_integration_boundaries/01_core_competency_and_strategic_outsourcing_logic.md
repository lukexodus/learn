## Core Competency and Strategic Outsourcing Logic


### Overview

Core competency logic is a strategic lens for deciding which activities a firm should perform itself and which it should source from external partners. The idea, popularized by Prahalad and Hamel in 1990, holds that a firm's durable advantage comes from a small set of collective capabilities (skills, technologies, and integrated know-how) that are valuable to customers, hard for rivals to imitate, and extensible across multiple products and markets. Activities that draw on those capabilities are candidates for internalization; activities that do not are candidates for outsourcing, provided the firm can manage the resulting dependence.

Strategic outsourcing logic is the decision discipline that follows from this lens. Rather than outsourcing simply to cut cost, the firm asks what it must own to protect its competitive position, what it can buy without weakening that position, and how to structure the relationship so that access to external capability does not create unacceptable risk, dependency, or capability erosion. In tiered supply structures, this logic determines where the boundary between the OEM, Tier 1, Tier 2, and deeper tiers is drawn, who holds design authority, who holds process knowledge, and who carries the exposure when something fails.

Core competency reasoning is one of several complementary theories for make versus buy. It is strongest on *strategic value and capability protection*, weaker on *transaction-level cost*, and silent on some operational risks, so it is normally combined with transaction cost economics, the resource-based view, total cost of ownership, and risk analysis (see Related Topics).

**Key Points**

- A core competency is defined by three tests (customer value, competitive differentiation, extensibility), not by size, headcount, or historical habit.
- Core competency is not the same as "what we do well." Being good at an activity does not make it strategic, and a strategic activity may be one the firm does poorly and must build.
- Outsourcing non-core activities can free capital, management attention, and flexibility, but outsourcing an activity that feeds a core competency can hollow out the firm.
- The boundary should follow both strategic importance and supply market conditions: strategic and thin-market activities are kept close, commodity and thick-market activities are bought.
- The dimensions are dynamic. Competencies must be renewed, and today's peripheral activity can become tomorrow's source of advantage (and the reverse).
- Outsourcing shifts, but does not remove, accountability; governance, visibility, and exit options must be designed in.

---

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| Core competency | A bundle of skills and technologies, integrated across the firm, that provides disproportionate customer value, is difficult to imitate, and opens access to multiple markets |
| Capability | An organizational ability to coordinate resources and perform a task repeatedly and reliably |
| Strategic activity | An activity whose performance materially affects competitive position |
| Non-core (peripheral) activity | An activity that is necessary but does not differentiate the firm |
| Outsourcing | Contracting an external party to perform an activity previously or otherwise performed in-house |
| Insourcing (backsourcing) | Bringing a previously outsourced activity back in-house |
| Vertical integration | Owning multiple successive stages of the value chain |
| Make-versus-buy | The decision to produce internally or procure externally |
| Asset specificity | The degree to which an investment is specialized to one relationship and loses value in alternative uses |
| Resource-based view (RBV) | Theory that sustained advantage arises from valuable, rare, inimitable, and non-substitutable (VRIN) resources |
| Dynamic capabilities | The ability to integrate, build, and reconfigure competencies in changing environments |
| Hollowing out | Loss of internal capability caused by excessive outsourcing |
| Knowledge leakage | Unintended transfer of proprietary know-how to a partner |
| Hold-up | Opportunistic renegotiation by a partner after the firm has committed to a relationship-specific investment |
| Dependency | The degree to which the firm relies on a supplier and lacks alternatives |
| Design authority | Control over specifications, interfaces, and technical decisions for a product or module |

---

### Theoretical Foundations

#### Core Competency Framework

Prahalad and Hamel's framework treats the firm as a portfolio of competencies rather than a portfolio of businesses. Three tests identify a core competency:

| Test | Question | Failing Example |
| --- | --- | --- |
| Customer value | Does it make a disproportionate contribution to perceived customer benefits? | An efficient but invisible back-office process |
| Competitor differentiation | Is it difficult for competitors to replicate? | A widely available commodity service |
| Extensibility | Does it provide access to a variety of markets or products? | A skill tied to a single, narrow product |

An activity that passes all three is a strong candidate to keep in-house and invest in. An activity that fails all three is a candidate for outsourcing or standardized procurement.

#### Resource-Based View (VRIN)

The resource-based view (Barney) evaluates resources on four attributes:

| Attribute | Meaning |
| --- | --- |
| Valuable | Enables the firm to exploit opportunities or neutralize threats |
| Rare | Not possessed by many competitors |
| Inimitable | Costly or slow for others to copy (causal ambiguity, path dependence, social complexity) |
| Non-substitutable | No equivalent alternative resource achieves the same result |

Resources meeting all four support sustained advantage. The RBV complements the core competency view by focusing on the *resource base* underlying the competency.

#### Transaction Cost Economics (TCE)

Williamson's transaction cost economics addresses *governance* rather than strategic value. It predicts that as asset specificity, uncertainty, and transaction frequency rise, market exchange becomes riskier and hierarchical (in-house) or hybrid governance becomes more attractive, because of hold-up risk and contracting difficulty.

A stylized comparison of governance costs treats total cost as production cost plus governance cost:

$$TC_{make} = PC_{make} + GC_{make}, \qquad TC_{buy} = PC_{buy} + GC_{buy}$$

Where $PC$ is production cost and $GC$ is governance (coordination, monitoring, contracting, and adaptation) cost. Buying is favored when:

$$PC_{buy} + GC_{buy} < PC_{make} + GC_{make}$$

Markets often have lower production cost (scale, specialization) but higher governance cost when asset specificity and uncertainty are high; internal production often has higher production cost but lower governance cost for such transactions. [Inference] The empirical strength of these predictions varies by industry and context.

#### Relating the Theories

| Theory | Primary Question | Strength | Limitation |
| --- | --- | --- | --- |
| Core competency | Which activities define competitive advantage? | Strategic focus and capability protection | Vague boundaries; hard to operationalize |
| Resource-based view | Which resources sustain advantage? | Explains why some capabilities are worth owning | Limited guidance on governance design |
| Transaction cost economics | Which governance structure minimizes exchange cost? | Explicit treatment of hold-up and specificity | Underweights strategic and dynamic factors |
| Total cost of ownership | Which option costs less over the full lifecycle? | Quantitative comparison | May ignore strategic value and risk asymmetry |
| Dynamic capabilities | How should capabilities be renewed? | Handles change and learning | Difficult to measure |
| Supply risk / resilience view | What exposures does each option create? | Links to disruption vulnerability | Requires probabilistic inputs |

**Key Points**

- No single theory suffices; robust make-versus-buy decisions triangulate across several.
- Core competency logic answers *whether an activity is strategically important*; TCE answers *how to govern it*; TCO and risk analysis answer *what it costs and what can go wrong*.

---

### The Strategic Outsourcing Logic

The logic proceeds from strategic importance to supply-market conditions to governance design.

```mermaid
flowchart TD
    A[Candidate activity] --> B{Does it pass core competency tests: customer value, differentiation, extensibility?}
    B -->|Yes| C{Does the firm already hold or can it build superior capability?}
    C -->|Yes| D[Keep in-house and invest: protect and extend]
    C -->|No| E[Build, acquire, or form a deep strategic partnership with protection]
    B -->|No| F{Is the activity closely linked to a core competency or key interface?}
    F -->|Yes| G[Retain design authority; outsource execution with tight governance]
    F -->|No| H{Is the supply market competitive and capable?}
    H -->|Yes| I[Outsource: market or standard contract]
    H -->|No| J[Outsource with risk controls: dual source, buffers, or partial insourcing]
    D --> K[Reassess periodically]
    E --> K
    G --> K
    I --> K
    J --> K
```

#### Strategic Decision Matrix

The two principal dimensions are strategic importance (to competitive advantage) and relative internal capability (versus best external providers).

|  | Internal capability superior or on par | Internal capability inferior |
| --- | --- | --- |
| **High strategic importance** | Keep in-house; invest and protect (core) | Build, acquire, or partner intensively; do not simply outsource without protection |
| **Low strategic importance** | Consider outsourcing if external provider is cheaper or frees resources; keep if cost-effective | Outsource to capable providers |

#### Supply Market and Dependency Overlay

Strategic importance is combined with supply-market structure, as in a Kraljic-style portfolio:

| Segment | Strategic Importance / Profit Impact | Supply Risk | Typical Make-or-Buy Stance |
| --- | --- | --- | --- |
| Strategic | High | High | In-house, or long-term partnership with joint governance and capability protection |
| Leverage | High | Low | Buy; compete suppliers; consolidate volume |
| Bottleneck | Low | High | Secure supply; buffer; seek alternatives; consider limited insourcing if critical |
| Non-critical | Low | Low | Buy; standardize; automate purchasing |

**Key Points**

- Strategic importance without regard to supply risk can lead to needless insourcing of items the market supplies well.
- Supply risk without regard to strategic importance can lead to over-investment in protecting minor activities.

---

### Identifying Core Competencies in Practice

#### Diagnostic Questions

| Question | Purpose |
| --- | --- |
| Which activities do customers pay a premium for or choose us because of? | Tests customer value |
| Which capabilities would competitors most want to copy, and why can't they? | Tests differentiation and inimitability |
| Which capabilities enable us to enter new product or market areas? | Tests extensibility |
| If we lost this activity tomorrow, would our differentiation erode? | Tests criticality |
| Does this activity accumulate know-how that compounds over time? | Tests learning and path dependence |
| Does performing this activity give us knowledge needed to evaluate suppliers or design future products? | Tests absorptive and architectural knowledge |
| Is this activity a source of proprietary data or intellectual property? | Tests information advantage |

#### Distinguishing Core from Merely Important

| Category | Description | Example (Illustrative) | Typical Stance |
| --- | --- | --- | --- |
| Core competency | Differentiating, extensible, hard to copy | Proprietary battery cell chemistry for an electric vehicle maker | Keep, invest |
| Strategic support | Necessary and closely linked to core but not differentiating on its own | Battery pack assembly tooling | Own design authority; may outsource execution |
| Critical non-core | Essential for operation, but standard | Freight forwarding for inbound components | Outsource with SLAs and alternates |
| Commodity | Widely available, low differentiation | Cafeteria services, standard fasteners | Buy; standardize |

**Example**

A consumer electronics firm analyzes five activities:

| Activity | Customer Value | Differentiation | Extensibility | Classification |
| --- | --- | --- | --- | --- |
| Industrial design and user interface | High | High | High | Core |
| Proprietary chip architecture | High | High | High | Core |
| Contract assembly | Medium | Low | Low | Outsource candidate |
| Component sourcing of passive parts | Low | Low | Low | Buy (commodity) |
| Firmware for differentiating features | High | High | Medium | Core / keep design authority |

**Output**

The firm keeps design, chip architecture, and differentiating firmware, outsources assembly and standard component sourcing, and retains design authority and quality oversight over assembly to protect the product experience. Illustrative classification only.

---

### Quantitative Decision Support

Core competency judgments are qualitative and strategic, but they should be tested against quantitative comparisons.

#### Weighted Scoring

A weighted scoring model rates options on criteria reflecting both strategic and operational factors:

$$S_o = \sum_{k=1}^{K} w_k \cdot s_{o,k}, \qquad \sum_{k=1}^{K} w_k = 1$$

Where $S_o$ is the total score for option $o$ (make, buy, or partner), $w_k$ is the weight of criterion $k$, and $s_{o,k}$ is the score of option $o$ on criterion $k$.

**Example**

| Criterion | Weight $w_k$ | Make $s$ | Buy $s$ | Partner $s$ |
| --- | --- | --- | --- | --- |
| Strategic/IP protection | 0.30 | 9 | 3 | 6 |
| Cost (TCO) | 0.25 | 5 | 8 | 7 |
| Capability and quality | 0.20 | 7 | 8 | 8 |
| Flexibility and scalability | 0.15 | 4 | 8 | 7 |
| Risk and resilience | 0.10 | 6 | 5 | 7 |

$$S_{make} = 0.30(9) + 0.25(5) + 0.20(7) + 0.15(4) + 0.10(6) = 2.70 + 1.25 + 1.40 + 0.60 + 0.60 = 6.55$$



$$S_{buy} = 0.30(3) + 0.25(8) + 0.20(8) + 0.15(8) + 0.10(5) = 0.90 + 2.00 + 1.60 + 1.20 + 0.50 = 6.20$$



$$S_{partner} = 0.30(6) + 0.25(7) + 0.20(8) + 0.15(7) + 0.10(7) = 1.80 + 1.75 + 1.60 + 1.05 + 0.70 = 6.90$$

**Output**

The partner option scores highest (6.90), followed by make (6.55) and buy (6.20). Scores and weights are judgment-based and should be tested with sensitivity analysis; weights that heavily favor strategic protection will shift results toward make. [Inference]

#### Total Cost of Ownership Comparison

$$TCO_{o} = C_{acq} + C_{trans} + C_{inv} + C_{qual} + C_{coord} + C_{risk} + C_{trans\text{-}exit}$$

Where the terms are acquisition or production cost, transportation and logistics, inventory carrying, quality, coordination and governance, expected risk cost, and transition or exit cost. In-house production replaces $C_{acq}$ with internal production cost including capital, labor, overhead, and utilization effects.

**Example (annual, hypothetical)**

| Cost Element | Make | Buy |
| --- | --- | --- |
| Acquisition / production | $8,000,000 | $7,200,000 |
| Transportation and logistics | $150,000 | $450,000 |
| Inventory carrying | $300,000 | $500,000 |
| Quality and rework | $200,000 | $320,000 |
| Coordination and governance | $250,000 | $400,000 |
| Expected risk cost | $180,000 | $350,000 |
| Amortized transition/exit | $0 | $120,000 |
| **TCO** | **$9,080,000** | **$9,340,000** |

**Output**

Although the purchase price is 10% below internal production cost, the total cost of ownership is about $260,000 higher for buying once transportation, inventory, quality, coordination, risk, and transition costs are included. The result is sensitive to assumptions, especially the internal utilization rate and risk cost estimates. Hypothetical figures.

#### Internal Fixed Cost and Utilization

In-house economics depend heavily on capacity utilization. If internal fixed cost is $F$ per year, variable cost per unit is $v$, and annual volume is $Q$:

$$C_{make}(Q) = F + vQ$$

For an external price $p$ per unit (plus per-unit governance cost $g$), the indifference volume is:

$$Q^* = \frac{F}{(p + g) - v}$$

For volumes above $Q^*$, making is cheaper (if $p + g > v$); below it, buying is cheaper.

**Example**

| Parameter | Value |
| --- | --- |
| Fixed cost $F$ | $2,400,000 per year |
| Internal variable cost $v$ | $14.00 per unit |
| External price $p$ | $20.00 per unit |
| Governance cost $g$ | $1.00 per unit |

$$Q^* = \frac{2{,}400{,}000}{(20 + 1) - 14} = \frac{2{,}400{,}000}{7} \approx 342{,}857 \text{ units per year}$$

**Output**

Above roughly 343,000 units per year, in-house production is cheaper on a pure cost basis; below that, buying is cheaper. Core competency logic can justify making even below $Q^*$ if the activity is strategically critical, in which case the cost premium is treated as a deliberate investment in capability protection. Hypothetical figures.

#### Valuing Strategic Protection

The strategic premium a firm is willing to pay to keep an activity in-house can be framed as the expected value of protected advantage:

$$V_{protect} = \Delta \pi_{adv} \cdot P_{loss|outsource}$$

Where $\Delta \pi_{adv}$ is the annual profit attributable to the differentiating capability and $P_{loss|outsource}$ is the incremental probability (or fraction) of losing that advantage through outsourcing (via leakage, erosion, or supplier opportunism). Make is justified on strategic grounds when:

$$V_{protect} > TCO_{make} - TCO_{buy}$$

[Inference] Both $\Delta \pi_{adv}$ and $P_{loss|outsource}$ are difficult to estimate and are typically handled through scenarios and ranges rather than point estimates.

**Example**

| Parameter | Value |
| --- | --- |
| Annual profit attributable to capability $\Delta \pi_{adv}$ | $6,000,000 |
| Incremental probability of losing advantage if outsourced | 0.25 |
| TCO premium of making versus buying | $500,000 |

$$V_{protect} = 6{,}000{,}000 \times 0.25 = \$1{,}500{,}000$$

**Output**

Because $1.5 million of protected value exceeds the $500,000 cost premium, making is justified under these assumptions. Hypothetical figures.

---

### Risks of Outsourcing and How They Interact with Core Competency

| Risk | Description | Core Competency Relevance |
| --- | --- | --- |
| Capability hollowing | Loss of skills and learning after outsourcing | Erodes present and future competencies |
| Knowledge leakage | Transfer of proprietary know-how to supplier, who may serve competitors | Directly threatens differentiation |
| Supplier hold-up | Partner exploits relationship-specific investment | Increases with asset specificity |
| Dependency and concentration | Few alternatives; supplier failure halts operations | Links to disruption vulnerability |
| Loss of design authority | Supplier controls technical decisions | Can shift power and margin to supplier |
| Supplier forward integration | Supplier becomes a competitor | Threatens market position |
| Coordination and interface cost | Added handoffs and misalignment | Raises complexity |
| Reduced ability to evaluate suppliers | Firm loses the technical knowledge needed to judge quality and cost | "Buying blind" |
| Innovation and learning lag | Supplier improvements do not flow back | Slows competency renewal |
| Quality, compliance, and reputational risk | Supplier failures attributed to the brand | Especially in regulated or brand-sensitive contexts |
| Exit and switching costs | Cost of reversing the decision | Reduces future flexibility |

#### The Dependency Formulation

Buyer dependence on a supplier can be expressed as the product of the supplier's importance and the difficulty of replacing it:

$$Dep_i = Imp_i \times \left(1 - Sub_i\right)$$

Where $Imp_i \in [0,1]$ is the importance of the supplier's output to the buyer and $Sub_i \in [0,1]$ is the ease of substitution. High $Dep_i$ signals that governance must be tighter or that insourcing or alternate development is warranted. [Inference] This is an indicative score, not a standardized metric.

#### Capability Erosion Illustration

If an outsourced activity contributes to learning that sustains related core capabilities, erosion can be modeled as decay in an internal knowledge stock $K$:

$$K_{t+1} = (1 - \delta)K_t + I_t$$

Where $\delta$ is the depreciation rate and $I_t$ is the investment in learning and practice. When production is outsourced and internal practice falls, $I_t$ falls toward zero and $K_t$ decays geometrically.

**Example**

Starting stock $K_0 = 100$, decay $\delta = 0.15$ per year, and internal practice ceases ($I_t = 0$).

| Year | $K_t$ |
| --- | --- |
| 0 | 100.0 |
| 1 | 85.0 |
| 3 | 61.4 |
| 5 | 44.4 |

**Output**

Internal knowledge falls to roughly 44% of its initial level in five years, illustrating why retaining some practice, design authority, or joint development can be necessary to keep evaluation and renewal capability alive. The decay rate is illustrative. [Inference]

---

### Structuring Outsourcing to Protect Core Competencies

#### Retain Architecture and Design Authority

The firm keeps control of system architecture, interfaces, and specifications, even when execution is external. This preserves the ability to switch suppliers, integrate modules, and evolve the product (see Modularization as a Complexity Management Lever).

#### Outsource Modules, Not Integrating Knowledge

Outsourcing components with clean interfaces and low interdependence is lower-risk than outsourcing interdependent, knowledge-rich activities whose boundaries are ambiguous. The more integral the architecture, the more tacit knowledge crosses the boundary and the higher the leakage and coordination cost.

| Architecture | Outsourcing Implication |
| --- | --- |
| Modular with stable interfaces | Easier to outsource modules; supplier interchangeability |
| Integral with tight interdependence | Outsourcing risks loss of integration knowledge; retain or use deep partnership |

#### Protect IP and Know-How

| Protection Mechanism | Description |
| --- | --- |
| Contractual IP provisions | Ownership of jointly developed IP, licensing terms, non-compete and non-disclosure clauses |
| Information partitioning | Share only the minimum specification needed; retain critical process parameters |
| Split-manufacturing | Distribute sensitive steps across suppliers so none holds the complete know-how |
| Tooling and asset ownership | Firm owns critical tooling, molds, and test equipment placed at the supplier |
| Access and audit rights | Rights to audit facilities, process controls, and data handling |
| Key-personnel and knowledge-transfer controls | Limits on staff movement and documentation flows |
| Legal jurisdiction and enforcement planning | Contract and enforcement strategy suited to the supplier's location |

#### Keep Exit and Re-entry Options

- Qualified second source or secondary supplier for critical outsourced items.
- Documented process and technical data package to enable transfer.
- Retained minimum internal capability (pilot line, engineering team) to keep the option to insource.
- Contractual transition assistance and step-in rights.
- Term and termination clauses aligned with switching time.

#### Governance Intensity by Relationship Type

| Relationship Type | Description | Governance |
| --- | --- | --- |
| Market / transactional | Standard, competitive purchases | Price, specification, spot or short-term contracts |
| Contracted service | Defined scope and SLAs | Performance-based contracts, periodic review |
| Strategic partnership / alliance | Long-term, joint planning, shared risk | Joint governance board, shared roadmaps, open-book elements |
| Joint venture / equity stake | Shared ownership | Shareholder governance, formal control rights |
| Captive / in-house | Full ownership | Internal management and budget |

Governance intensity should rise with strategic importance, asset specificity, and dependency.

---

### Tiered Structure Implications

In tiered supply networks, core competency logic applies at every tier and across tier boundaries.

| Tier | Typical Competency Focus | Outsourcing Implications |
| --- | --- | --- |
| OEM | System architecture, brand, final integration, key differentiating technology, customer relationship | Retains design authority; outsources modules and commodity items; manages Tier 1 |
| Tier 1 | Module or system integration, engineering of subsystems, program management | May itself outsource components to Tier 2; must be held to flow-down obligations |
| Tier 2 | Component manufacturing, specialized processes | May depend on Tier 3 for materials and sub-processes |
| Tier 3+ | Raw materials, basic processing | Highly commoditized, but potential hidden chokepoints |

**Key Points**

- When an OEM outsources to a Tier 1 integrator, the integrator's own make-versus-buy choices become part of the OEM's exposure; the OEM must ensure that critical sub-tier dependencies are visible and governed.
- If the OEM outsources broadly to integrators and loses system-level knowledge, it may lose the ability to evaluate module suppliers, negotiate on technical merit, or switch sources.
- Some OEMs deliberately retain or directly control certain sub-tier items ("directed buy") when those items carry strategic or concentration risk.
- Tier 1 suppliers that gain both design responsibility and integration knowledge can become powerful and may forward-integrate, so power dynamics must be managed.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 500" width="900" height="500" font-family="Arial, Helvetica, sans-serif">
<title>Core Competency Boundary Across Tiers (svg_diagram)</title>
<rect x="0" y="0" width="900" height="500" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-size="18" font-weight="bold" fill="#1f2937">Core Competency Boundary Across Tiers (svg_diagram)</text>


<text x="20" y="100" font-size="13" font-weight="bold" fill="`#374151`">OEM</text>

<text x="20" y="215" font-size="13" font-weight="bold" fill="`#374151`">Tier 1</text>

<text x="20" y="325" font-size="13" font-weight="bold" fill="`#374151`">Tier 2</text>

<text x="20" y="435" font-size="13" font-weight="bold" fill="`#374151`">Tier 3</text>


<rect x="250" y="65" width="400" height="70" rx="8" fill="#bfdbfe" stroke="#1d4ed8" stroke-width="2" />
<text x="450" y="90" text-anchor="middle" font-size="13" font-weight="bold" fill="#1e3a8a">OEM Core (kept in-house)</text>
<text x="450" y="110" text-anchor="middle" font-size="12" fill="#1e3a8a">Architecture, interfaces, brand, differentiating technology</text>
<text x="450" y="126" text-anchor="middle" font-size="12" fill="#1e3a8a">Design authority, supplier evaluation knowledge</text>

<rect x="130" y="180" width="200" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="230" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#14532d">Tier 1: Module A</text>
<text x="230" y="224" text-anchor="middle" font-size="12" fill="#14532d">Outsourced execution,</text>
<text x="230" y="240" text-anchor="middle" font-size="12" fill="#14532d">governed by OEM spec</text>
<rect x="370" y="180" width="200" height="70" rx="8" fill="#dcfce7" stroke="#15803d" />
<text x="470" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#14532d">Tier 1: Module B</text>
<text x="470" y="224" text-anchor="middle" font-size="12" fill="#14532d">Strategic partnership,</text>
<text x="470" y="240" text-anchor="middle" font-size="12" fill="#14532d">joint development</text>
<rect x="610" y="180" width="200" height="70" rx="8" fill="#fef9c3" stroke="#a16207" />
<text x="710" y="205" text-anchor="middle" font-size="13" font-weight="bold" fill="#713f12">Tier 1: Commodity Items</text>
<text x="710" y="224" text-anchor="middle" font-size="12" fill="#713f12">Market purchase,</text>
<text x="710" y="240" text-anchor="middle" font-size="12" fill="#713f12">standard contracts</text>

<rect x="130" y="290" width="200" height="60" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="230" y="316" text-anchor="middle" font-size="12" fill="#374151">Tier 2 components</text>
<text x="230" y="334" text-anchor="middle" font-size="11" fill="#374151">Flow-down obligations apply</text>
<rect x="370" y="290" width="200" height="60" rx="8" fill="#fee2e2" stroke="#b91c1c" stroke-width="2" />
<text x="470" y="316" text-anchor="middle" font-size="12" font-weight="bold" fill="#7f1d1d">Critical Tier 2 node</text>
<text x="470" y="334" text-anchor="middle" font-size="11" fill="#7f1d1d">Directed buy / visibility required</text>
<rect x="610" y="290" width="200" height="60" rx="8" fill="#f3f4f6" stroke="#6b7280" />
<text x="710" y="316" text-anchor="middle" font-size="12" fill="#374151">Tier 2 commodity</text>
<text x="710" y="334" text-anchor="middle" font-size="11" fill="#374151">Managed by Tier 1</text>

<rect x="370" y="405" width="200" height="55" rx="8" fill="#fee2e2" stroke="#b91c1c" />
<text x="470" y="428" text-anchor="middle" font-size="12" fill="#7f1d1d">Tier 3 specialty input</text>
<text x="470" y="446" text-anchor="middle" font-size="11" fill="#7f1d1d">Hidden chokepoint risk</text>

<g stroke="#6b7280" stroke-width="1.4" fill="none">
<line x1="450" y1="135" x2="230" y2="180" />
<line x1="450" y1="135" x2="470" y2="180" />
<line x1="450" y1="135" x2="710" y2="180" />
<line x1="230" y1="250" x2="230" y2="290" />
<line x1="470" y1="250" x2="470" y2="290" />
<line x1="710" y1="250" x2="710" y2="290" />
<line x1="470" y1="350" x2="470" y2="405" />
</g>

<text x="450" y="485" text-anchor="middle" font-size="12" fill="`#374151`">Retain design authority and critical-node visibility even when execution is outsourced (svg_diagram)</text>

</svg>

---

### Strategic Outsourcing Archetypes

| Archetype | Description | When It Fits | Key Risks |
| --- | --- | --- | --- |
| Transactional outsourcing | Buy standard goods or services at market price | Commodity, thick market, low specificity | Minimal strategic risk; price and continuity risk |
| Functional outsourcing | Outsource a defined function (logistics, IT operations, payroll) under SLAs | Non-core functions with capable providers | Service quality, lock-in |
| Contract manufacturing | Third-party produces to the firm's design | Non-core production with retained design and brand | Quality, IP leakage, capacity |
| Original design manufacturing | Supplier designs and produces, firm brands it | Non-differentiating product lines | Weak control of design; commoditization |
| Strategic partnership / co-development | Joint development with shared risk and reward | Complex, evolving, capability-complementing needs | Governance cost, IP disputes, dependence |
| Joint venture / equity alliance | Shared ownership of a specific activity | High specificity, shared strategic interest | Control conflicts, exit complexity |
| Selective insourcing / backsourcing | Bring previously outsourced activity back | Capability loss, quality/IP risk, changed economics | Rebuild cost, transition disruption |
| Hybrid (make and buy) | Produce part in-house and buy the remainder | Partial capacity retention; benchmarking and leverage | Diseconomies of scale, coordination |

**Key Points**

- A hybrid "make and buy" approach can maintain internal capability, provide benchmark information, and give negotiating leverage, at the cost of duplicated fixed investment.
- Outsourcing decisions should specify the archetype, not just the yes-or-no choice, because governance needs differ substantially.

---

### Decision Process

```mermaid
flowchart TD
    A[Define scope: activity, product, or capability under review] --> B[Map value chain and dependencies across tiers]
    B --> C[Assess strategic importance: core competency tests and VRIN attributes]
    C --> D[Assess internal capability versus best external providers]
    D --> E[Assess supply market: competition, capacity, geography, concentration]
    E --> F[Assess asset specificity, uncertainty, and interface complexity]
    F --> G[Compute TCO and strategic protection value for make, buy, partner options]
    G --> H[Assess risks: leakage, hollowing, dependency, resilience, compliance]
    H --> I[Select archetype and governance model]
    I --> J[Design protections: IP, design authority, exit and re-entry options]
    J --> K[Pilot or phased transition with stage gates]
    K --> L[Monitor performance and capability health]
    L --> M{Periodic review: has strategic importance or market changed?}
    M -->|Yes| A
    M -->|No| L
```

#### Step Details

1. **Define scope**: activity boundaries, volumes, and interfaces.
2. **Map dependencies**: how the activity connects to other activities, tiers, and the product architecture.
3. **Assess strategic importance**: apply core competency tests and VRIN attributes.
4. **Assess relative capability**: benchmark internal cost, quality, and innovation against external providers.
5. **Assess supply market**: number of qualified suppliers, capacity, geographic spread, concentration and switching cost.
6. **Assess asset specificity and uncertainty**: dedicated tooling, co-location, knowledge specificity, demand and technology uncertainty.
7. **Quantify**: TCO, break-even volume, and strategic protection value with scenarios.
8. **Assess risks**: knowledge leakage, hollowing out, dependency, disruption, regulatory and reputational factors.
9. **Select archetype and governance**: match governance intensity to importance and dependency.
10. **Design protections**: contractual, structural, and capability-retention measures.
11. **Pilot and stage-gate**: phased transition to reduce irreversibility.
12. **Monitor and review**: track performance, capability health, and changes in strategy or markets.

---

### Dynamic View: Competencies Change Over Time

Core status is not permanent.

| Dynamic | Description | Implication |
| --- | --- | --- |
| Commoditization | Once-differentiating activities become widely available | Reclassify and consider outsourcing |
| Technology shifts | New technologies alter which capabilities matter | Build or acquire new competencies; sunset obsolete ones |
| Modularization and standard interfaces | Standardization moves activities into markets | Opens outsourcing options; reduces differentiation of the activity itself |
| Supplier capability growth | Suppliers develop superior capability | Reconsider outsourcing; risk of supplier competitive entry |
| Regulatory and geopolitical change | Compliance, tariffs, and security requirements shift | May force insourcing or regionalization of critical activities |
| Learning and experience | Internal knowledge accumulates or decays | Affects relative capability |

A useful lens is to classify activities by lifecycle stage and revisit the classification on a schedule (for example, annually or upon major technology or market change). [Inference] The pace of change varies widely by industry.

**Key Points**

- Outsourcing an activity that is *currently* non-core but *likely to become core* can foreclose future options.
- Conversely, holding on to activities that have commoditized ties up capital and management attention.

---

### Worked Example: Outsourcing Decision for a Precision Component

**Example**

A medical device manufacturer (OEM) considers whether to make or buy a precision sensor module used in a differentiating diagnostic product.

**Facts**

| Item | Value |
| --- | --- |
| Annual volume | 400,000 units |
| Internal fixed cost $F$ | $3,200,000 per year |
| Internal variable cost $v$ | $18.00 per unit |
| External price $p$ | $25.00 per unit |
| Governance and coordination cost $g$ | $1.50 per unit |
| Annual profit attributable to sensor performance advantage | $5,000,000 |
| Estimated incremental probability of losing advantage if outsourced (leakage and erosion) | 0.30 |
| Supply market | Two capable suppliers, both concentrated in one region |

**Step 1: Cost comparison**

$$C_{make} = 3{,}200{,}000 + 18 \times 400{,}000 = 3{,}200{,}000 + 7{,}200{,}000 = \$10{,}400{,}000$$



$$C_{buy} = (25 + 1.50) \times 400{,}000 = 26.50 \times 400{,}000 = \$10{,}600{,}000$$

Making is cheaper by $200,000 per year on direct cost. Break-even volume:

$$Q^* = \frac{3{,}200{,}000}{26.50 - 18.00} = \frac{3{,}200{,}000}{8.50} \approx 376{,}471 \text{ units}$$

At 400,000 units, volume is above break-even, so making is favored on cost.

**Step 2: Strategic protection value**

$$V_{protect} = 5{,}000{,}000 \times 0.30 = \$1{,}500{,}000$$

**Step 3: Combined view**

Making is cheaper by $200,000 and also protects an estimated $1.5 million of expected advantage, for a combined favorable margin of about $1.7 million per year.

**Step 4: Risk and resilience check**

- In-house production concentrates operations at one site: add business continuity measures (second qualified line or qualified backup supplier for surge and disruption).
- Both external suppliers share regional exposure, so buying would not by itself provide independence.

**Step 5: Decision and structure**

- **Make** the sensor module core assembly and calibration in-house (the differentiating part).
- **Buy** standard sub-components (connectors, housings, passive parts) from competitive markets under standard contracts.
- Retain a **qualified secondary source** for surge and continuity, sized to cover the exposure gap.
- Keep design authority and interface control documents in-house.

**Output**

The OEM keeps the differentiating element in-house, outsources commodity content, and maintains a qualified alternate to manage resilience. If volume were to drop substantially below the break-even level, the decision would be revisited, weighing the cost premium against the strategic protection value. All figures are hypothetical.

---

### Governance and Organizational Aspects

| Element | Description |
| --- | --- |
| Competency map | A maintained inventory of core competencies and supporting capabilities, with owners |
| Make-or-buy policy | Documented criteria, decision rights, and escalation paths |
| Cross-functional decision team | Strategy, engineering, procurement, operations, finance, legal, and risk |
| Gate for outsourcing critical activities | Requires strategic protection analysis and exit plan |
| Supplier relationship management (SRM) | Tiered relationship strategy and governance for strategic suppliers |
| Capability retention plan | Commitments to maintain minimum internal skills, pilot lines, and design authority |
| IP and knowledge protection program | Contractual and operational safeguards |
| Periodic strategic review | Scheduled reassessment of core status and outsourcing decisions |
| Linkage to complexity governance | Outsourcing decisions evaluated against complexity and resilience guardrails (see Complexity Governance and Ownership) |

---

### Key Performance Indicators

| KPI | Definition | Indicates |
| --- | --- | --- |
| Share of value chain activities classified as core | Proportion of activities and spend in core category | Focus of internal effort |
| Share of spend under strategic partnership governance | Portion of outsourced spend with intensive governance | Governance coverage |
| Supplier dependency scores for critical outsourced items | $Dep_i$ or similar | Dependence exposure |
| Number of critical outsourced items with qualified alternates | Redundancy coverage | Resilience |
| Internal capability health indicators | Skills inventory, patent output, pilot-line utilization | Risk of hollowing |
| Time and cost to insource (estimated) | Reversibility measure | Exit readiness |
| Knowledge leakage incidents and audit findings | Security and IP breaches | IP protection effectiveness |
| Outsourcing TCO versus baseline | Realized versus planned savings | Economic performance |
| Supplier performance (OTIF, quality, innovation contribution) | Service and value delivered | Relationship health |
| Innovation contribution from partners | Number or value of supplier-originated improvements | Partnership value |
| Share of outsourced activities with documented data package | Transfer readiness | Exit capability |
| Frequency of strategic reviews completed on schedule | Governance discipline | Dynamic management |

---

### Common Pitfalls

| Pitfall | Description | Consequence |
| --- | --- | --- |
| Equating core competency with current strengths | Keeping everything the firm does well | Retaining commodity activities; capital tied up |
| Outsourcing for short-term cost only | Ignoring strategic and capability effects | Hollowing out; loss of differentiation |
| Outsourcing integral, knowledge-rich activities | Tacit knowledge crosses the boundary | Leakage, coordination failure, loss of control |
| Losing design authority | Supplier controls specifications and interfaces | Dependence and margin transfer |
| Underestimating governance and transition cost | Focusing on price only | Savings do not materialize |
| Ignoring supplier forward integration | Partner becomes competitor | Loss of market position |
| Overlooking sub-tier dependencies | Assuming outsourcing ends the firm's exposure | Hidden chokepoints and concentration |
| Static classification | Core status not revisited | Misallocated investment as technology and markets change |
| No exit or re-entry plan | Irreversible decisions | High switching cost and lock-in |
| Over-insourcing | Building in-house capacity for low-value, well-supplied items | Low utilization, higher cost, reduced flexibility |
| Relying on a single theoretical lens | Using only cost or only strategy | Incomplete, biased decisions |
| Weak IP protection | Insufficient contractual and operational safeguards | Value transfer to suppliers and competitors |

---

### Limitations and Accuracy Notes

- Core competency identification is inherently judgmental; the three tests and VRIN attributes guide analysis but do not yield precise, objective classification. Critics note the concept can be vague or self-serving in practice. [Inference]
- The formulas for break-even volume, weighted scoring, protection value, and knowledge decay are simplified. Actual decisions involve nonlinear costs, capacity steps, learning curves, and correlated risks.
- Estimates for strategic protection value and leakage probability are speculative and best handled via scenarios and sensitivity analysis. [Inference]
- Transaction cost economics predictions on integration versus outsourcing have mixed empirical support across contexts. [Unverified]
- Cost and volume figures in examples are hypothetical and illustrate method rather than predict outcomes.
- Outcomes of outsourcing depend on supplier capability, contract enforceability (varying by jurisdiction), relationship management, and market conditions; results vary.

**Conclusion**

Core competency and strategic outsourcing logic directs the make-versus-buy boundary by asking which activities create disproportionate customer value, are difficult to imitate, and extend across markets, and therefore deserve internal ownership and investment. Activities outside that core, especially those in competitive supply markets, are candidates for outsourcing, but only after testing for linkage to core capabilities, asset specificity, knowledge leakage, dependency, and resilience impact. Robust decisions triangulate across strategic logic, transaction cost reasoning, total cost of ownership, and risk analysis, and they are structured to retain design authority, protect intellectual property, preserve exit and re-entry options, and maintain visibility into critical sub-tier nodes. Because competencies and markets evolve, the boundary must be governed and reviewed continuously rather than set once.

**Related Topics**

- Transaction Cost Economics and Asset Specificity
- Resource-Based View and VRIN Analysis
- Total Cost of Ownership Modeling for Make-versus-Buy
- Vertical Integration Strategies and Boundaries
- Kraljic Portfolio and Supplier Segmentation
- Contract Manufacturing and Original Design Manufacturing Models
- Strategic Partnerships, Alliances, and Joint Ventures
- Intellectual Property Protection in Outsourced Supply Chains
- Backsourcing, Reshoring, and Insourcing Decisions
- Complexity Governance and Ownership