## Resource Based View of the Firm


### Overview

The Resource-Based View (RBV), most closely associated with the foundational work of Jay Barney and preceded by earlier contributions from Edith Penrose and Birger Wernerfelt, provides a theoretical account of sourcing decisions that is structurally distinct from Transaction Cost Economics. Where TCE asks "which governance structure minimizes the cost of conducting this transaction, given its specificity, uncertainty, and frequency characteristics," RBV asks a different question entirely: "does this activity rely on a resource or capability that is a source of sustained competitive advantage, and if so, does the firm control it?" RBV is the direct theoretical ancestor of "core competency" language used throughout the make-or-buy decision lifecycle, and provides the analytical rigor behind what is otherwise often an intuitive or politically-contested classification exercise.

### Core Premise: The Firm as a Bundle of Resources

RBV's foundational claim is that firms are heterogeneous bundles of resources and capabilities, and that this heterogeneity — not merely industry structure or market positioning, as emphasized in earlier strategy frameworks like Porter's Five Forces — is the primary source of sustained differences in firm performance. Two firms in the identical industry, facing identical market structures, can achieve very different competitive outcomes because they possess different underlying resources.

**Definitions**

- **Resources**: Tangible and intangible assets a firm owns or controls — physical capital, financial capital, human capital, and organizational capital (formal reporting structures, informal relations, planning systems).
- **Capabilities**: A firm's capacity to deploy resources, usually in combination, to achieve a desired outcome — capabilities are typically embedded in organizational processes and routines rather than existing as standalone assets.

### The VRIO Framework

Barney's VRIO framework (an evolution of his earlier VRIN model) is the primary operational tool for determining whether a given resource or capability is a source of competitive advantage, and by extension, whether it should be sourced internally ("make," in RBV terms: retained and invested in) or externally ("buy," in RBV terms: acquired as a commodity input since it confers no differentiating advantage).

**The Four Criteria**

| Criterion | Question | Implication if "No" | Implication if "Yes" |
| --- | --- | --- | --- |
| Value | Does the resource enable the firm to exploit opportunities or neutralize threats? | Competitive disadvantage | Proceed to Rarity |
| Rarity | Is the resource possessed by few competitors? | Competitive parity | Proceed to Imitability |
| Imitability | Is the resource costly for competitors to imitate or substitute? | Temporary competitive advantage | Proceed to Organization |
| Organization | Is the firm organized (systems, processes, culture) to exploit the resource's full potential? | Unrealized competitive advantage | Sustained competitive advantage |

```mermaid
flowchart TD
    A[Candidate Resource/Capability] --> B{Valuable?}
    B -->|No| C[Competitive Disadvantage - Likely Buy]
    B -->|Yes| D{Rare?}
    D -->|No| E[Competitive Parity - Likely Buy or Commodity Build]
    D -->|Yes| F{Costly to Imitate?}
    F -->|No| G[Temporary Advantage - Build, but Expect Erosion]
    F -->|Yes| H{Organized to Exploit?}
    H -->|No| I[Unrealized Advantage - Build, but Fix Organizational Gaps]
    H -->|Yes| J[Sustained Competitive Advantage - Build and Protect]
```

**Detailed Treatment of Each Criterion**

- **Value**: A resource is valuable only in the context of a specific environment — a capability valuable in one market or competitive context may not be valuable in another, meaning the value assessment must be tied to the firm's actual strategy and market position rather than assessed abstractly. `[Inference]` This context-dependence is frequently the source of "make" decisions made under one strategic context becoming stranded investments when strategy shifts, since a resource valuable under a prior strategy may cease to be valuable under a new one even though its intrinsic characteristics have not changed.
- **Rarity**: A valuable resource possessed by many competitors yields only competitive parity, not advantage — parity is not worthless (a firm lacking a valuable-but-common resource faces disadvantage), but it does not justify treating the resource as core/differentiating for sourcing purposes.
- **Imitability**: The most theoretically rich criterion. Barney identified several distinct mechanisms that make a resource costly to imitate:
  - **Unique historical conditions**: The resource emerged from a particular time/place/sequence of events (a "path dependency") that competitors cannot simply replicate by writing a check today.
  - **Causal ambiguity**: The causal link between the resource and the competitive advantage it produces is not fully understood, even internally — making it difficult for competitors to know precisely what to imitate.
  - **Social complexity**: The resource is embedded in complex social phenomena (organizational culture, interpersonal relationships, reputation) that exceed the ability of any single actor to systematically manage or replicate.
- **Organization**: A firm can possess a valuable, rare, and inimitable resource and still fail to capture its full competitive potential if internal organizational systems, reporting structures, or incentive alignment do not support the resource's exploitation — meaning a "build" decision creates full value only when paired with the organizational capacity to actually leverage what is built.

### Applying VRIO to Make-or-Buy Classification

**Key Points**

Mapping VRIO outcomes onto make-or-buy sourcing recommendations:

| VRIO Outcome | Competitive Implication | Sourcing Recommendation |
| --- | --- | --- |
| Not valuable | Competitive disadvantage if absent | Buy (commodity) if needed at all; do not invest in building |
| Valuable, not rare | Competitive parity | Buy or build to industry-standard baseline; avoid over-investment |
| Valuable, rare, imitable | Temporary advantage | Build if speed-to-market captures value before imitation; otherwise buy and focus resources on more durable differentiators |
| Valuable, rare, inimitable, organized | Sustained competitive advantage | Build and protect; strongest possible case for internal control and continued investment |

This table operationalizes the "core competency" classification introduced in the make-or-buy decision lifecycle's Phase 3 — a capability's position in this table is precisely the analytical output that classification step should produce.

### RBV Compared and Contrasted with Transaction Cost Economics

**Key Points**

RBV and TCE are complementary rather than competing frameworks, but they answer different questions and can, in some cases, point toward different sourcing conclusions for the same capability:

| Dimension | Transaction Cost Economics | Resource-Based View |
| --- | --- | --- |
| Core question | Which governance structure minimizes transaction costs? | Does this resource/capability generate sustained competitive advantage? |
| Unit of analysis | The individual transaction | The resource or capability itself |
| Primary driver of "make" | High asset specificity + high uncertainty (holdup avoidance) | High value + rarity + inimitability (advantage capture) |
| Treats commoditized-but-hard-to-transact activities | May favor "make" due to specificity/uncertainty even if not strategically differentiating | Favors "buy" since the activity confers no competitive advantage regardless of transaction cost |
| Treats easy-to-transact but strategically vital activities | May favor "buy" if specificity/uncertainty are low | Favors "make" to protect and exploit the advantage, even if market transaction would be cheap/easy |

**Points of Tension — A Worked Example**

Consider a capability that is easy to transact via a standard market contract (low asset specificity, low uncertainty — TCE would favor "buy") but that Barney's VRIO analysis identifies as valuable, rare, and inimitable due to social complexity (e.g., a proprietary way of combining a common technology with unique internal process knowledge — RBV would favor "build"):

`[Inference]` In such cases, practitioners generally weight the RBV conclusion more heavily for the specific proprietary configuration/application layer (build the differentiating combination internally) while applying the TCE conclusion to the underlying commodity inputs (buy the standardized technology components that feed into that proprietary configuration) — a resolution frequently seen in the hybrid/composable architecture pattern discussed under governance structures, where organizations buy commodity infrastructure while building a proprietary orchestration or application layer on top.

### Dynamic Capabilities: RBV's Extension for Changing Environments

David Teece and colleagues extended RBV with the **dynamic capabilities** framework, addressing a limitation of static VRIO analysis: in rapidly changing environments, today's VRIO-qualifying resource can become tomorrow's competitive parity or even liability if the firm cannot adapt it. Dynamic capabilities are defined as the firm's capacity to **sense** opportunities/threats, **seize** them through resource reconfiguration, and **transform** the resource base as circumstances change.

**Relevance to Make-or-Buy**

`[Inference]` Dynamic capabilities theory suggests that the make-or-buy classification exercise should not be treated as a one-time VRIO assessment but revisited on a cadence proportional to the rate of change in the relevant domain — a fast-moving technical domain (e.g., a rapidly evolving AI/ML sub-field) may require the core-competency classification to be reassessed annually or even more frequently, while a slow-moving, stable domain may reasonably be reassessed only every several years. This directly reinforces the review trigger conditions specified in the make-or-buy decision lifecycle's post-implementation review phase.

### Practical Application Worked Example

Consider a company evaluating whether to build a proprietary machine learning model for a specific business function versus using a third-party pre-trained model/API:

- **Value**: Assess whether the specific predictive task genuinely drives a measurable business outcome (revenue, cost reduction, customer satisfaction) — if the model addresses a peripheral, low-impact use case, it fails the Value criterion regardless of technical sophistication.
- **Rarity**: Assess whether the specific combination of proprietary training data, domain-specific feature engineering, and business-process integration is available to competitors — a model trained only on data available to any market participant (e.g., public datasets) is unlikely to be rare, whereas a model trained on genuinely proprietary, hard-to-replicate data (unique customer interaction history, proprietary sensor data) may be.
- **Imitability**: Assess whether competitors could replicate the outcome even with comparable general-purpose technology — if the advantage stems from years of accumulated proprietary data and organizational learning about which features matter (causal ambiguity and path dependency), imitability is low even though the underlying ML techniques themselves may be widely known and commoditized.
- **Organization**: Assess whether the firm has the MLOps infrastructure, cross-functional processes, and incentive alignment to actually operationalize and continuously improve the model in production — a technically excellent model with no organizational capacity for monitoring, retraining, and integration into decision workflows fails to realize its potential advantage.

`[Inference]` This decomposition frequently reveals that the *general machine learning technique* (the algorithm, the training framework) is not the source of competitive advantage and can reasonably be sourced from open-source libraries or commodity cloud ML platforms, while the *proprietary data and organizational integration* are the genuine VRIO-qualifying resources worth protecting through internal build/control — reinforcing the pattern of buying commodity technical infrastructure while building the differentiating proprietary layer.

### Critiques and Limitations of RBV

- **Difficulty of ex-ante identification**: Critics note that VRIO criteria (particularly imitability, with its reliance on causal ambiguity and social complexity) are often easier to identify retrospectively (explaining why a firm succeeded) than prospectively (predicting which resource to invest in before the fact) — a limitation sometimes termed the framework's "tautology problem."
- **Underweights transaction and governance costs**: Symmetrically to TCE's underweighting of strategic differentiation, RBV's focus on competitive advantage does not natively address the governance/holdup risks TCE identifies — a resource correctly identified as valuable, rare, and inimitable might still be efficiently accessed through a well-designed hybrid governance structure (per the markets-hybrids-hierarchies framework) rather than requiring full internal ownership, a nuance pure VRIO analysis does not resolve on its own.
- **Static bias without the dynamic capabilities extension**: As addressed above, base RBV/VRIO analysis has a static bias that the dynamic capabilities extension partially addresses, but `[Speculation]` some scholars argue the dynamic capabilities framework itself has been critiqued for definitional imprecision and difficulty of empirical measurement, making it more useful as a conceptual orientation than as a precisely operationalizable tool.

**Related Topics**

- Transaction Cost Economics: Coasean and Williamsonian Foundations
- Core Competency Classification in the Make-or-Buy Decision Lifecycle
- Dynamic Capabilities and Organizational Learning Theory
- Combining VRIO and TCE for Integrated Sourcing Decisions
- Causal Ambiguity and Knowledge Management for Sustaining Advantage
- Applying VRIO to Proprietary Data and Machine Learning Assets