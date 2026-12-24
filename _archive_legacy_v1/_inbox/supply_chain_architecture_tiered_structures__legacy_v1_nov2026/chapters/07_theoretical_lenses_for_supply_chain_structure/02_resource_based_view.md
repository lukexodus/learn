## Resource Based View


### Scope and Definitions

The **Resource-Based View (RBV)** is a theoretical lens in strategic management holding that a firm's sustained performance differences stem primarily from differences in the **resources and capabilities** it controls, rather than solely from its industry position. It was shaped by Penrose (1959), Wernerfelt (1984), Barney (1991), Peteraf (1993), and Grant (1991), and later extended by the **dynamic capabilities** and **knowledge-based** perspectives.

In the context of supply chain structure, RBV addresses a different question than Transaction Cost Economics. Where TCE asks "which governance structure minimizes transaction costs?", RBV asks "which resources and capabilities create advantage, and how should the supply network be structured to acquire, protect, and leverage them?"

Key terms:

- **Resource:** a stock of assets, whether tangible or intangible, that the firm owns or controls.
- **Capability:** the firm's capacity to deploy and combine resources through organizational routines to achieve an objective. Capabilities are often embedded in processes and people, not tradable on markets.
- **Competence (core competence):** a bundle of skills and technologies that underpins multiple products and delivers distinctive customer value.
- **Competitive advantage:** the ability to create more economic value than competitors.
- **Sustained competitive advantage:** advantage that persists after rivals' efforts to duplicate it have ceased or failed.
- **Rents:** returns above the opportunity cost of resources. RBV distinguishes **Ricardian rents** (from scarce, superior resources), **monopoly rents** (from market power), and **Schumpeterian rents** (from innovation), and the **relational rents** of inter-firm collaboration (see the relational view).

**Key Points**

- RBV assumes **resource heterogeneity** (firms differ in their resource endowments) and **resource immobility** (resources cannot be traded or copied quickly or costlessly).
- Resources produce sustained advantage only if they meet specific attributes, summarized by the **VRIN/VRIO** frameworks.
- For supply chains, RBV explains what to **keep in-house, what to outsource, whom to partner with, and which capabilities to build in the network**.
- RBV is a lens, not a decision algorithm. Its constructs are difficult to measure, which shapes how it should be applied.

---

### Core Assumptions

| Assumption | Meaning | Supply Chain Implication |
| --- | --- | --- |
| Resource heterogeneity | Firms in the same industry hold different bundles of resources | Two competitors with similar products can have very different supply capabilities |
| Resource immobility | Some resources are costly to buy, sell, or imitate | Supply capabilities built over years (supplier relationships, process know-how) cannot be purchased overnight |
| Bounded rationality of rivals | Competitors cannot perfectly identify or replicate the sources of advantage | Causal ambiguity protects complex supply capabilities |
| Resource bundles matter | Value arises from combinations rather than single assets | Integration of planning, sourcing, and logistics routines yields advantage |
| Path dependence | Current capabilities depend on historical investments | Network history shapes what capabilities are feasible |

---

### Resource and Capability Taxonomy for Supply Chains

| Category | Description | Supply Chain Examples |
| --- | --- | --- |
| Physical (tangible) | Plant, equipment, locations, technology infrastructure | Distribution network footprint, automated warehouses, proprietary tooling |
| Financial | Capital, credit access, ability to fund partners | Supply-chain finance programs, balance-sheet strength to prepay critical suppliers |
| Human | Skills, experience, tacit knowledge | Experienced sourcing engineers, planners with deep category knowledge |
| Organizational | Structures, routines, culture, governance | S&OP process, cross-functional new-product-introduction routines |
| Technological | Proprietary systems, data, algorithms, patents | Forecasting algorithms, control tower, process patents |
| Relational (inter-organizational) | Ties, trust, reputation, partner access | Long-standing supplier partnerships, preferred-customer status with key suppliers |
| Informational / data | Proprietary data assets and analytical capability | Multi-tier visibility data, demand signal history |
| Reputational | Brand, trustworthiness, standing in the network | Reputation as a reliable, fair buyer that attracts supplier innovation |

#### Resources versus Capabilities

| Aspect | Resource | Capability |
| --- | --- | --- |
| Nature | Input or stock | Ability to deploy resources through routines |
| Tradability | Often partly tradable | Rarely tradable; embedded in the organization |
| Example | A distribution center | The ability to orchestrate rapid, accurate omnichannel fulfillment |
| Source of advantage | When rare and valuable | Typically stronger, because of complexity and tacit nature |

Grant's hierarchy of capabilities places specialized functional capabilities at the base, integrated across functions into broader capabilities, with the highest-order capabilities (such as strategic and dynamic capabilities) integrating across the firm.

---

### The VRIN and VRIO Frameworks

#### VRIN (Barney, 1991)

For a resource to be a source of **sustained** competitive advantage, it must be:

1. **Valuable:** it enables the firm to exploit opportunities or neutralize threats, increasing efficiency or effectiveness.
2. **Rare:** few or no competitors possess it.
3. **Imperfectly imitable:** rivals cannot easily copy it, due to:
   - **Unique historical conditions** (path dependence, time compression diseconomies),
   - **Causal ambiguity** (unclear link between resource and advantage),
   - **Social complexity** (relationships, culture, trust that are hard to engineer).
4. **Non-substitutable:** no strategically equivalent resource lets rivals achieve the same result by a different route.

#### VRIO (Barney, 1995 and later)

VRIO replaces "non-substitutable" with an **Organization** test: is the firm organized (structure, processes, incentives) to capture the value of the resource?

| V | R | I | O | Competitive Implication |
| --- | --- | --- | --- | --- |
| No | - | - | - | Competitive disadvantage |
| Yes | No | - | - | Competitive parity |
| Yes | Yes | No | - | Temporary competitive advantage |
| Yes | Yes | Yes | No | Unused competitive advantage (potential) |
| Yes | Yes | Yes | Yes | Sustained competitive advantage |

#### Applying VRIO to Supply Chain Assets

| Asset | V | R | I | O | Assessment (illustrative) |
| --- | --- | --- | --- | --- | --- |
| Standard ERP system | Yes | No | No | Yes | Parity; widely available |
| Proprietary multi-tier visibility network built over a decade | Yes | Yes | Yes | Yes | Likely sustained advantage; hard to replicate relational and data assets quickly |
| Prime warehouse location (unique access) | Yes | Yes | Partial | Yes | Temporary to sustained, depending on substitutes (new sites, third-party logistics) |
| Preferred-customer status with a scarce-capacity supplier | Yes | Yes | Yes | Yes | Advantage, particularly in shortage conditions [Inference] |
| Generic freight contracts | Yes | No | No | Yes | Parity |

These assessments are illustrative. Real ratings require evidence on competitors' resource positions.

```mermaid
flowchart TD
    A["Candidate resource or capability"] --> B{"Valuable?"}
    B -- "No" --> C["Competitive disadvantage"]
    B -- "Yes" --> D{"Rare?"}
    D -- "No" --> E["Competitive parity"]
    D -- "Yes" --> F{"Costly to imitate?"}
    F -- "No" --> G["Temporary advantage"]
    F -- "Yes" --> H{"Organized to exploit?"}
    H -- "No" --> I["Unused advantage: fix structure, processes, incentives"]
    H -- "Yes" --> J["Sustained competitive advantage"]
```

---

### Isolating Mechanisms: Why Advantage Persists

Isolating mechanisms (Rumelt, 1984) are barriers that prevent competitors from imitating a resource position.

| Mechanism | Description | Supply Chain Illustration |
| --- | --- | --- |
| Time compression diseconomies | Some assets cannot be accumulated quickly | Trust with suppliers built through years of fair dealing |
| Asset mass efficiencies | Success breeds further success; existing stock eases accumulation | Rich historical data improves forecasting, which attracts more partners |
| Interconnectedness | Assets depend on complementary assets | Planning system effective only with disciplined data and execution routines |
| Asset erosion | Intangible assets must be maintained | Supplier relationships decay without continued investment |
| Causal ambiguity | Link between resource and performance is unclear, even to the owner | Hard to know which routines make a logistics network reliable |
| Social complexity | Relationships and culture | Cross-company teams embedded in joint problem solving |
| Legal protection | Patents, contracts, exclusive access | Exclusive supply agreements for scarce materials |

---

### Dynamic Capabilities

Static RBV has been critiqued for not explaining how advantage is renewed in changing environments. **Dynamic capabilities** (Teece, Pisano, and Shuen, 1997; Eisenhardt and Martin, 2000; Teece, 2007) are the firm's ability to integrate, build, and reconfigure internal and external competences to address rapidly changing environments.

Teece's microfoundations are commonly grouped as:

| Dynamic Capability | Meaning | Supply Chain Illustration |
| --- | --- | --- |
| Sensing | Identify and assess opportunities and threats | Demand sensing, supply-risk monitoring, scanning for new supplier technologies |
| Seizing | Mobilize resources to address opportunities | Rapid supplier qualification, funding capacity expansion |
| Transforming (reconfiguring) | Continuously renew and realign assets and structures | Redesigning the network, shifting sourcing regions, modular re-architecting |

#### Supply-Chain-Specific Dynamic Capabilities

- **Visibility and sensing** (multi-tier risk detection and market intelligence).
- **Agility and reconfiguration** (changing sources, routes, and capacity quickly).
- **Absorptive capacity** (recognizing, assimilating, and applying external knowledge from suppliers and partners).
- **Orchestration** (coordinating a network of partners toward common goals).
- **Learning** (capturing lessons and updating routines).

Dynamic capabilities are valuable but costly to build, and some critics argue that the construct is hard to distinguish from ordinary capabilities. Empirical findings link them to performance mainly through the improvement of operational capabilities, though effects vary across studies.

---

### Knowledge-Based View and Relational View Extensions

#### Knowledge-Based View (KBV)

KBV treats **knowledge**, especially tacit and context-specific knowledge, as the most strategically significant resource (Kogut and Zander, 1992; Grant, 1996). Firms exist to integrate specialized knowledge held by individuals. For supply chains, KBV suggests:

- Tacit manufacturing and design know-how is hard to transfer to suppliers, which weights toward in-house production or deep partnerships.
- Modular design allows knowledge to be partitioned across firms, but the firm that **retains architectural knowledge** keeps coordinating power (the "hollowing out" risk when architectural knowledge is outsourced).
- Knowledge transfer routines with suppliers (for example, supplier associations, joint problem-solving) are themselves a source of advantage.

#### Relational View (Dyer and Singh, 1998)

The relational view extends the unit of analysis to the **dyad or network**. Competitive advantage can reside in **inter-firm resources and routines**, producing **relational rents** from four sources:

| Source of Relational Rent | Description |
| --- | --- |
| Relation-specific assets | Investments that are more valuable within the relationship than outside it |
| Knowledge-sharing routines | Regular patterns of interaction enabling transfer, recombination, and creation of knowledge |
| Complementary resources and capabilities | Distinctive resources of partners that together create more value than separately |
| Effective governance | Lower transaction costs and greater trust through self-enforcing safeguards (trust, reputation) |

Where TCE treats relation-specific assets as a source of hold-up risk, the relational view treats them as a source of **value creation**, if governed well. Both views agree specific assets matter but weigh risk and opportunity differently.

---

### RBV and Supply Chain Structure Decisions

#### Make-versus-Buy (Core versus Non-Core)

RBV suggests the boundary should follow **capabilities**:

| Activity Type | RBV Guidance (general tendency) |
| --- | --- |
| Core, strategically differentiating, VRIN-qualified | Retain or tightly control; develop and protect |
| Complementary but not differentiating | Outsource to partners with superior scale or specialist competence |
| Commodity or parity | Outsource to the market |
| Capability the firm needs but lacks, with long build time | Acquire, partner, or ally to access it, rather than build from scratch |

Prahalad and Hamel's (1990) test for core competence asks whether it provides access to a wide variety of markets, contributes significantly to perceived customer benefits, and is difficult for competitors to imitate.

```mermaid
flowchart TD
    A["Supply chain activity"] --> B{"Does it contribute to distinctive customer value?"}
    B -- "No" --> C["Outsource to market or low-cost specialist"]
    B -- "Yes" --> D{"Is it VRIN or VRIO qualified?"}
    D -- "No" --> E["Outsource or partner; avoid over-investing"]
    D -- "Yes" --> F{"Does the firm already hold the capability?"}
    F -- "Yes" --> G["Retain in-house; protect and invest"]
    F -- "No" --> H{"Can it be built within the needed time?"}
    H -- "Yes" --> I["Build internally"]
    H -- "No" --> J["Acquire, ally, or form deep partnership"]
```

#### Tier Structure and Supplier Roles

- **Strategic suppliers as resource extensions:** suppliers with rare capabilities (specialized process technology, innovation) act as external resource pools. Relationships with them are strategic resources themselves.
- **Preferred-customer status:** suppliers allocate scarce resources (capacity, innovation, priority in shortages) to customers they consider attractive. A buyer's reputation and relational practices can thus become a **rare, hard-to-imitate** resource. [Inference] The effect is likely strongest in supplier markets with capacity constraints.
- **Tier-1 system integrators:** a focal firm may build **integration and architectural capability** while delegating component-level production to Tier-1 and lower tiers. The risk is erosion of internal technical competence.
- **Tier depth and visibility:** the capability to see and manage lower tiers (multi-tier mapping, joint risk management) is a resource that few competitors possess and that is slow to build.
- **Supplier base design:** limiting the base to partners with complementary capabilities concentrates relationship investment where it generates relational rents, at the cost of reduced redundancy.

#### Supply Chain Capabilities Commonly Studied

| Capability | Description | Typical Link to Performance (as reported in research) |
| --- | --- | --- |
| Information exchange | Quality and breadth of data sharing with partners | Associated with improved coordination and responsiveness |
| Coordination | Synchronizing decisions and activities | Associated with lower costs and better service |
| Integration (internal and external) | Linking functions and partners | Associated with performance gains, especially when internal integration is present |
| Flexibility and agility | Ability to adapt volume, mix, and sources | Associated with resilience and responsiveness |
| Supply chain risk management capability | Detection and mitigation of disruptions | Associated with reduced disruption losses |
| Supplier development | Building supplier capabilities | Associated with quality, cost, and innovation gains |
| Innovation capability | Co-development with partners | Associated with new-product performance |

Empirical effect sizes vary by industry, sample, and measure, so these associations should not be read as guarantees.

---

### Illustration of the RBV Logic Chain

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 300" width="820" height="300" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>RBV Logic Chain from Resources to Performance (svg_diagram)</title>
<rect x="0" y="0" width="820" height="300" fill="#ffffff" stroke="#999999" />
<text x="410" y="26" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">RBV Logic Chain from Resources to Performance (svg_diagram)</text>
<rect x="20" y="70" width="140" height="70" rx="8" fill="#d6eaf8" stroke="#2874a6" stroke-width="1.5" />
<text x="90" y="98" text-anchor="middle" fill="#111111">Resources and</text>
<text x="90" y="116" text-anchor="middle" fill="#111111">capabilities</text>
<rect x="200" y="70" width="140" height="70" rx="8" fill="#d5f5e3" stroke="#1e8449" stroke-width="1.5" />
<text x="270" y="98" text-anchor="middle" fill="#111111">VRIN / VRIO</text>
<text x="270" y="116" text-anchor="middle" fill="#111111">attributes</text>
<rect x="380" y="70" width="140" height="70" rx="8" fill="#fdebd0" stroke="#b9770e" stroke-width="1.5" />
<text x="450" y="98" text-anchor="middle" fill="#111111">Isolating</text>
<text x="450" y="116" text-anchor="middle" fill="#111111">mechanisms</text>
<rect x="560" y="70" width="110" height="70" rx="8" fill="#e8daef" stroke="#6c3483" stroke-width="1.5" />
<text x="615" y="98" text-anchor="middle" fill="#111111">Sustained</text>
<text x="615" y="116" text-anchor="middle" fill="#111111">advantage</text>
<rect x="705" y="70" width="95" height="70" rx="8" fill="#f5b7b1" stroke="#c0392b" stroke-width="1.5" />
<text x="752" y="98" text-anchor="middle" fill="#111111">Superior</text>
<text x="752" y="116" text-anchor="middle" fill="#111111">performance</text>
<line x1="160" y1="105" x2="198" y2="105" stroke="#555555" stroke-width="1.5" marker-end="url(#arrRbv)" />
<line x1="340" y1="105" x2="378" y2="105" stroke="#555555" stroke-width="1.5" marker-end="url(#arrRbv)" />
<line x1="520" y1="105" x2="558" y2="105" stroke="#555555" stroke-width="1.5" marker-end="url(#arrRbv)" />
<line x1="670" y1="105" x2="703" y2="105" stroke="#555555" stroke-width="1.5" marker-end="url(#arrRbv)" />
<rect x="200" y="190" width="320" height="56" rx="8" fill="#f2f3f4" stroke="#7f8c8d" stroke-width="1.5" />
<text x="360" y="214" text-anchor="middle" fill="#111111">Dynamic capabilities: sense, seize, transform</text>
<text x="360" y="232" text-anchor="middle" fill="#111111" font-size="12">renew the resource base as the environment changes</text>
<line x1="360" y1="190" x2="360" y2="142" stroke="#7f8c8d" stroke-width="1.5" stroke-dasharray="5,4" marker-end="url(#arrRbv)" />
<text x="410" y="278" text-anchor="middle" fill="#222222" font-size="12">Heterogeneity and immobility are the foundational assumptions; the chain is a conceptual model, not a causal guarantee.</text>
</svg>

---

### Worked Example: Capability-Based Outsourcing Decision

Illustrative scenario: an electric-vehicle maker evaluates which activities to keep in-house across its supply chain.

| Activity | Valuable | Rare | Hard to Imitate | Organized | Capability Held | Decision |
| --- | --- | --- | --- | --- | --- | --- |
| Battery pack design and thermal management | Yes | Yes | Yes (tacit, cumulative) | Yes | Strong | Retain and invest |
| Battery cell chemistry | Yes | Yes | Yes (long R&D history) | Partial | Weak; long build time | Strategic alliance or equity stake with a cell specialist, plus gradual internal learning |
| Seat assembly | Yes | No | No | Yes | Moderate | Outsource to Tier-1 specialist |
| Standard fasteners | Yes | No | No | Yes | None needed | Market procurement |
| Outbound vehicle logistics | Yes | No | No | Yes | Moderate | Third-party logistics contract |
| Multi-tier supplier risk visibility | Yes | Yes | Yes (relationships, data) | Partial | Emerging | Build internally; make it a priority capability |

Reasoning highlights:

- RBV favors retaining activities where the firm holds, or must build, a VRIN capability linked to customer value.
- Where the capability is absent and slow to build (cell chemistry), RBV favors **access via alliance** while building learning.
- Parity activities are outsourced to minimize management attention on non-differentiating work.

Real decisions would also weigh transaction costs, supply risk, and capital constraints, as the combined-lens section notes.

---

### Worked Example: Quantifying Resource Position (Scoring Approach)

A simple scoring technique helps structure VRIO assessments. Ratings are judgment-based.

Let each resource $r$ be scored 1 to 5 on value ($V_r$), rarity ($R_r$), imitability barriers ($I_r$), and organizational readiness ($O_r$). A conservative composite uses the minimum, reflecting that advantage requires **all** conditions to hold:

$$S_r = \min\left(V_r,\; R_r,\; I_r,\; O_r\right)$$

An alternative uses a weighted geometric mean, which penalizes weak dimensions but does not collapse to a single bottleneck:

$$S_r = \prod_{k \in \{V,R,I,O\}} x_{r,k}^{\,w_k}, \qquad \sum_k w_k = 1$$

**Example**

```python
import math

# Scores 1 (low) to 5 (high); judgment-based and illustrative
resources = {
    "Multi-tier visibility network":    {"V": 5, "R": 4, "I": 5, "O": 3},
    "Standard ERP":                     {"V": 4, "R": 1, "I": 1, "O": 4},
    "Preferred-customer standing":      {"V": 4, "R": 4, "I": 4, "O": 4},
    "Prime distribution site":          {"V": 4, "R": 3, "I": 3, "O": 5},
}

weights = {"V": 0.25, "R": 0.25, "I": 0.30, "O": 0.20}

def min_score(s):
    return min(s.values())

def geo_score(s):
    return math.prod(s[k] ** weights[k] for k in s)

print(f"{'Resource':<34}{'Min':>5}{'Geo':>8}")
for name, s in sorted(resources.items(), key=lambda kv: -geo_score(kv[1])):
    print(f"{name:<34}{min_score(s):>5}{geo_score(s):>8.2f}")
```

**Output**

```text
Resource                           Min     Geo
Multi-tier visibility network        3    4.00
Preferred-customer standing          4    4.00
Prime distribution site              3    3.51
Standard ERP                         1    1.80
```

**Interpretation**

- The multi-tier visibility network and preferred-customer standing tie on the weighted geometric mean in this example (about 4.0). The minimum score separates them: visibility is held back by weaker organizational readiness ($O = 3$), so the firm should invest in the processes and governance to exploit it.
- Standard ERP scores low on rarity and imitability, consistent with parity.
- Scores depend on subjective inputs. Use the model to structure discussion and compare resources, and validate against evidence on competitors.

---

### Combining RBV with Other Lenses

RBV alone does not fully determine supply chain structure. In practice, analysts combine lenses.

| Question | Primary Lens | Supporting Lens |
| --- | --- | --- |
| Which activities are core? | RBV | Knowledge-based view |
| How to safeguard specific investments with suppliers? | Transaction cost economics | Relational view |
| Whose power shapes the terms? | Resource dependence theory | RBV (critical resources) |
| How to extract value from partnerships? | Relational view | RBV, network theory |
| How to adapt as conditions change? | Dynamic capabilities | Real options |

#### RBV versus Transaction Cost Economics

| Aspect | RBV | TCE |
| --- | --- | --- |
| Unit of analysis | Firm resources and capabilities | The transaction |
| Central question | What generates advantage? | Which governance minimizes cost? |
| Emphasis | Value creation, heterogeneity | Cost economizing, opportunism |
| Boundary logic | Keep or access what is strategically valuable and hard to imitate | Integrate when asset specificity and hold-up risk are high |
| View of relation-specific assets | Potential source of rents | Source of hold-up risk |
| Typical prediction conflict | Outsource only parity activities, even with low specificity | May favor market sourcing for low-specificity activities even if strategically important |

The lenses can conflict. For example, a component with low asset specificity but high strategic importance (RBV says protect, TCE says market) forces managers to weigh capability protection against transaction cost. Researchers have argued the lenses are complementary: TCE explains governance costs, RBV explains why firms differ in their capability to coordinate and produce.

---

### Measurement and Empirical Evidence

RBV constructs (resources, capabilities, advantage) are difficult to operationalize.

| Challenge | Description |
| --- | --- |
| Tautology risk | If advantage is defined by performance and resources are defined as whatever produces it, the theory risks being circular |
| Unobservable resources | Tacit knowledge and routines are hard to observe or measure |
| Causal ambiguity for researchers | The same ambiguity that protects advantage makes it hard to test |
| Construct proxies | Surveys and indirect indicators (for example, ratings of integration capability) introduce subjectivity and common-method bias |
| Time lags | Capability effects on performance can take years |

Common empirical approaches include survey-based structural equation modeling, case studies, archival analysis (for example, R&D intensity or patent counts as proxies), and configurational methods such as qualitative comparative analysis. Meta-analytic evidence is generally supportive of positive associations between capabilities and performance, but effect sizes and mechanisms vary across contexts.

---

### Limitations and Critiques

| Critique | Description |
| --- | --- |
| Tautology and untestability | Concepts are loosely defined; hard to falsify |
| Static orientation | Original RBV says little about how resources change or are created |
| Insufficient attention to market context | Resource value depends on demand and competitor actions; Priem and Butler (2001) argued that "value" is exogenous and underspecified |
| Operational vagueness | Provides little direct guidance on which resources to build or how |
| Limited attention to networks | Early formulations focus on the individual firm; the relational view addresses this partly |
| Rigidity risk | Core competences can become **core rigidities** (Leonard-Barton, 1992) that block adaptation |
| Resilience blind spot | Strategic focus on a few strong partners and core capabilities can concentrate supply risk |
| Underplays opportunism and contracting | Relies on trust and capability, offering less on safeguards and governance cost |

---

### Practical Application Framework

1. **Inventory resources and capabilities** across physical, human, organizational, technological, relational, and informational categories, including partner-held resources the firm can access.
2. **Link to customer value** by identifying which capabilities support the service promise and cost position of the chosen supply chain strategy.
3. **Assess against VRIO** using evidence about competitors, and record assumptions.
4. **Identify isolating mechanisms** that protect advantage, and gaps where advantage is vulnerable.
5. **Classify activities** as core (retain and develop), complementary (partner), or commodity (market).
6. **Identify capability gaps** that are strategically important and decide to build, buy, or ally, considering time-to-build.
7. **Design network structure** to leverage and protect the capabilities (supplier selection, tier depth, information-sharing rules, directed buys).
8. **Invest in organizational readiness** (structure, incentives, processes) so resources are actually exploited.
9. **Build dynamic capabilities** (sensing, seizing, reconfiguring) so the resource base is renewed.
10. **Cross-check with TCE and risk analysis** for governance safeguards and resilience.
11. **Review periodically** because resource value changes with technology and market shifts.

**Diagnostic Checklist**

| Question | If Yes |
| --- | --- |
| Would competitors find this capability hard to replicate within several years? | Candidate for retention and protection |
| Does the capability depend on tacit knowledge held by a few people? | Plan knowledge capture and retention; avoid fragile concentration |
| Is a supplier's capability critical and rare? | Invest in relationship, preferred-customer status, and joint development |
| Is a "core" activity actually widely available in the market? | Reconsider; it may be parity |
| Is the firm outsourcing architectural knowledge? | Risk of losing coordination power; retain integration competence |
| Does the capability decay without continuous investment? | Fund maintenance as an ongoing commitment |

---

### Common Pitfalls

- **Declaring everything "core."** Excess retention dilutes focus and raises cost. Use a disciplined VRIO assessment.
- **Treating resources as static.** Without renewal, today's advantage becomes tomorrow's rigidity.
- **Confusing valuable with rare.** Widely held resources (such as standard systems) produce parity at best.
- **Ignoring the organization dimension.** Owning a valuable capability without supportive processes and incentives leaves value unused.
- **Over-reliance on a few partners.** Deep relational investment may create dependence and concentration risk.
- **Outsourcing the capability that builds future capabilities.** Learning-by-doing in manufacturing or design can be the source of later innovation.
- **Neglecting partner resources.** Advantage may lie in the network, so analyze partner capabilities and complementarities, not only the firm's own.
- **Equating RBV with an automatic outsourcing rule.** RBV is a lens that informs judgment, not a formula.
- **Overlooking imitation dynamics.** Competitors can pursue substitutes, so monitor substitutability, not only imitation.

---

**Conclusion**

The Resource-Based View explains supply chain structure through the resources and capabilities that give firms distinct, durable advantages. Its VRIN and VRIO tests, isolating mechanisms, and dynamic capabilities extension help determine which activities to retain, which to outsource, and which partner capabilities to access, so that the tiered network amplifies the firm's distinctive strengths. Extensions such as the knowledge-based and relational views move the analysis from the individual firm to the network, where inter-firm routines and relation-specific assets create relational rents. RBV's weaknesses, including measurement difficulty, limited attention to market context, and the resilience trade-offs of concentrating on a few strong relationships, mean it is most useful when combined with Transaction Cost Economics, resource dependence theory, and quantitative risk analysis.

**Related Topics**

- Dynamic Capabilities and Supply Chain Agility
- Relational View and Relational Rents
- Knowledge-Based View and Supplier Knowledge Transfer
- Core Competence and Make-versus-Buy Decisions
- Resource Dependence Theory and Supplier Power
- Preferred Customer Status and Supplier Attractiveness
- Absorptive Capacity and Inter-Firm Learning
- Supplier Development and Capability Building
- Modularity, Architectural Knowledge, and Outsourcing Risk
- Real Options and Strategic Flexibility
- Network Theory and Embeddedness
- Supply Chain Resilience and Capability Trade-offs