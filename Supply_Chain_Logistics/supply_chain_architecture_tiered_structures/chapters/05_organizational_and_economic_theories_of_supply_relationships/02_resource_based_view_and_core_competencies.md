## Resource Based View and Core Competencies


### Conceptual Foundation

The Resource-Based View (RBV) explains sustained competitive advantage as a function of a firm's internal, idiosyncratic resource endowment rather than its positioning within an industry structure. Where Porterian industry-structure analysis asks "which industries/positions are attractive?", RBV asks "which internal resources allow a firm to outperform rivals occupying similar positions?" The Core Competence concept (Prahalad and Hamel) is an applied extension of RBV specifically addressing which internal capabilities a firm should retain, develop, and build strategy around versus which activities it should source externally — making RBV the principal theoretical counterpart to TCE in explaining supply chain make-or-buy and outsourcing decisions.

**Key Points**

- RBV locates the source of competitive advantage in the firm's resource bundle, not in market/industry positioning alone
- Not all resources confer advantage — only those meeting specific criteria (detailed below) generate *sustained* advantage
- Core competencies are the subset of a firm's capabilities that are strategically decisive enough to organize the firm's boundary and sourcing decisions around

### The VRIN/VRIO Framework

Barney's formalization specifies four conditions a resource must meet to be a source of *sustained* competitive advantage:

| Criterion | Question | Effect if Absent |
| --- | --- | --- |
| **Valuable** | Does the resource enable the firm to exploit opportunities or neutralize threats? | No advantage at all (resource is a liability or irrelevant) |
| **Rare** | Is the resource possessed by few current or potential competitors? | Competitive parity (many firms can do the same thing) |
| **Inimitable** | Is the resource costly for competitors to imitate or substitute? | Temporary advantage only (competitors catch up) |
| **Non-substitutable** | Are there no equivalent alternative resources competitors can use to achieve the same result? | Advantage erodes via substitute resources even without direct imitation |

The extended **VRIO** version adds **Organization**: whether the firm's structure, systems, and processes are configured to actually exploit the resource's potential — a valuable, rare, and inimitable resource generates no advantage in practice if the firm is not organized to deploy it.

$$\text{Sustained Competitive Advantage} = f(\text{Valuable} \cap \text{Rare} \cap \text{Inimitable} \cap \text{Non-substitutable} \cap \text{Organized to exploit})$$

### Sources of Inimitability

Barney and later contributors identify specific mechanisms that make a resource difficult to imitate, which is typically the analytically decisive VRIN condition since valuable and rare resources are often eventually identifiable by competitors:

- **Unique historical conditions (path dependence)** — the resource was created through a unique historical sequence of events or first-mover timing that cannot be replicated by simply spending money today
- **Causal ambiguity** — the causal link between the resource and the resulting performance advantage is not fully understood, even by the firm possessing it, making deliberate replication by a competitor difficult
- **Social complexity** — the resource is embedded in complex social phenomena (organizational culture, inter-personal trust networks, reputation) that exceed the ability of any single actor to systematically manage or purchase
- **Legal protection** — patents, trade secrets, and other IP mechanisms create legally enforced imitation barriers (a more straightforward mechanism than the above three)

[Inference] Causal ambiguity and social complexity are generally considered the more durable sources of inimitability compared to legal protection, since legal protections have finite duration and defined scope, whereas ambiguous or socially embedded resources may resist imitation indefinitely — though this is a theoretical generalization and the actual durability of any specific resource's advantage remains an empirical, case-by-case question.

### Tangible, Intangible, and Capability Resources

RBV typically classifies firm resources into three broad categories, with capabilities (routines that combine and deploy other resources) generally regarded as the most likely source of sustained advantage since they are inherently harder to trade or imitate than discrete assets:

| Resource Category | Examples | Typical Imitability |
| --- | --- | --- |
| Tangible | Plant, equipment, financial capital, land | Relatively easy to acquire/imitate via markets |
| Intangible | Brand reputation, patents, proprietary data, organizational culture | Moderate to high difficulty depending on legal/social embeddedness |
| Capabilities/Routines | Organizational processes for coordinating resources (e.g., new product development routines, supply chain integration processes) | Typically hardest to imitate — embedded in tacit, socially complex organizational routines |

### Core Competence Theory (Prahalad and Hamel)

Prahalad and Hamel's core competence framework operationalizes RBV for corporate and supply chain strategy by defining three tests a capability must pass to qualify as a **core competence**:

1. **Provides potential access to a wide variety of markets** — the competence is not tied to a single product but can be leveraged across multiple product lines or businesses
2. **Makes a significant contribution to the perceived customer benefits of the end product** — the competence is visible/valuable to the customer, not merely an internal efficiency
3. **Difficult for competitors to imitate** — consistent with VRIN inimitability criteria above

A core competence is explicitly distinguished from a **core product** (the physical embodiment of one or more competencies) and from an **end product** (the final customer-facing good) — the strategic argument is that competition ultimately occurs at the level of competence-building, not merely product-market share, and that a firm which loses sight of its core competencies while outsourcing supporting activities risks inadvertently outsourcing the very capability that constitutes its long-run competitive position.

```mermaid
flowchart TD
    A["Core Competencies<br/>(Underlying Capabilities)"] --> B["Core Products<br/>(Physical Embodiments)"]
    B --> C1["End Product Business 1"]
    B --> C2["End Product Business 2"]
    B --> C3["End Product Business 3"]
    A -.->|"Test 1: Market Access"| D["Leveraged Across<br/>Multiple Businesses"]
    A -.->|"Test 2: Customer Value"| E["Visible Contribution<br/>to End-Product Benefit"]
    A -.->|"Test 3: Inimitability"| F["Difficult for<br/>Rivals to Replicate"]
```

### RBV as a Counterpart to TCE in Sourcing Decisions

RBV and TCE are complementary rather than competing frameworks for the make-or-buy decision, though they emphasize different logics:

| Dimension | TCE Logic | RBV / Core Competence Logic |
| --- | --- | --- |
| Central question | Which governance structure minimizes transaction costs given asset specificity? | Which activities constitute a source of sustained competitive advantage? |
| Default outsourcing criterion | Low asset specificity, low uncertainty → market/buy | Non-core, commodity-like capability → buy |
| Default retention criterion | High asset specificity, hold-up risk → hierarchy/make | Source of VRIN advantage → make, protect, invest |
| Risk emphasized | Ex post opportunism and hold-up | Erosion of long-run distinctive capability and strategic control |
| Weakness in isolation | Can justify integrating a non-specific but strategically unimportant activity if specificity happens to be high (e.g., site specificity in a commodity input) | Does not fully address the transactional hazards (hold-up, contracting costs) associated with a chosen governance mode |

[Inference] In practice, sourcing decisions are frequently justified using both logics jointly — a component may be retained in-house both because it involves high asset specificity (TCE rationale) and because it embodies a core competence the firm does not wish to risk diffusing to a supplier who might use the knowledge to compete or to supply a rival (RBV/knowledge-leakage rationale); the relative weighting of the two logics in actual corporate decision-making processes is not something the theoretical literature specifies precisely and likely varies by firm and industry.

### Strategic Risks in Outsourcing Relative to Core Competence

**Key Points**

- **Competence erosion risk** — outsourcing an activity initially treated as peripheral can, over time, hollow out the firm's own capability in that domain, especially where the activity turns out to have unrecognized strategic significance or embedded learning effects
- **Knowledge/capability transfer to suppliers** — a firm that outsources based purely on cost may inadvertently transfer proprietary process knowledge to a supplier, who can subsequently leverage that same knowledge to serve competitors or to move up the value chain and compete directly (a form of the functional-upgrading dynamic discussed in the value chain governance literature)
- **Boundary misjudgment** — Prahalad and Hamel explicitly warn that firms sometimes misidentify a core competence as a "cost center" and outsource it for short-term efficiency gains, only to discover its strategic centrality after the capability has atrophied and is costly or impossible to reconstitute internally

### Dynamic Capabilities as an Extension

[Inference] The dynamic capabilities perspective (Teece, Pisano, and Shuen) extends static RBV/VRIN analysis by addressing how firms *build, reconfigure, and renew* their resource base over time in response to changing environments — a relevant extension for supply chain strategy because a firm's core competence set is not fixed; sustaining advantage in volatile environments may depend less on the specific resources held at a point in time and more on the firm's ongoing capacity to sense environmental change, seize new opportunities, and reconfigure its resource/supplier base accordingly. This is a widely cited extension of RBV in the strategy literature, though its precise boundary conditions relative to classical RBV remain a subject of ongoing academic discussion rather than settled consensus.

### Worked Example: Semiconductor Design vs. Fabrication

Consider a semiconductor company deciding whether to retain in-house chip fabrication or become "fabless" (design-only, outsourcing fabrication to a foundry):

- **RBV/core-competence analysis:** if the firm's source of sustained advantage lies in chip architecture design and IP (valuable, rare, difficult to imitate due to accumulated design expertise and patents) rather than in fabrication process engineering, core competence logic supports outsourcing fabrication and concentrating investment in design capability
- **Countervailing consideration:** if next-generation chip performance is increasingly dependent on process-node innovation (fabrication capability) rather than architectural design alone, a firm's core competence boundary may need to be reassessed — a dynamic-capabilities-consistent argument for why some firms maintain in-house fabrication (integrated device manufacturers) despite the capital intensity, treating fabrication itself as a core, not peripheral, competence
- **Value chain implication:** this decision directly determines the firm's position in the semiconductor GVC (fabless firm relying on foundry capacity vs. integrated device manufacturer), connecting RBV/core-competence reasoning directly to the value chain governance and lead-firm-power concepts discussed elsewhere in this chapter

**Example**

A firm might apply a simplified screening heuristic before an outsourcing decision:

$$\text{Outsource if: } \text{VRIN}(capability) = \text{False} \quad \text{AND} \quad \text{Asset Specificity}(transaction) = \text{Low}$$



$$\text{Retain/Integrate if: } \text{VRIN}(capability) = \text{True} \quad \text{OR} \quad \text{Asset Specificity}(transaction) = \text{High}$$

illustrating how RBV and TCE criteria can be applied jointly as complementary (rather than substitute) screens, with either condition independently sufficient to argue against outsourcing.

### Related Topics

- VRIN/VRIO Framework Application to Supply Chain Capability Audits
- Core Competence vs. Core Product vs. End Product Distinction (Prahalad and Hamel)
- Dynamic Capabilities Theory (Teece, Pisano, Shuen) as an RBV Extension
- Knowledge Transfer Risk and Supplier Capability Leakage
- Complementary Use of TCE and RBV in Make-or-Buy Screening
- Causal Ambiguity and Social Complexity as Inimitability Mechanisms
- Functional Upgrading and Supplier-to-Competitor Transition Risk
- Fabless vs. Integrated Device Manufacturer Strategy in Semiconductor GVCs