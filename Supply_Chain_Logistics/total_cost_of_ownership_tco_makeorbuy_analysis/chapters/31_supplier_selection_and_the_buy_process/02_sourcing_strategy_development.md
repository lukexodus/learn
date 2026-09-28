## Sourcing Strategy Development


### Overview

Sourcing strategy development is the process of determining the overall approach an organization will take to bring a defined requirement to market — how many suppliers to engage, what competitive dynamics to employ, what relationship model to pursue, and how the category fits within broader organizational sourcing objectives. It sits between requirements definition (see **Requirements Definition and Specification Writing**) and active supplier engagement (RFx issuance), translating a well-specified need into a deliberate plan for how that need will be sourced from the market.

### Purpose and Position in the Buy Process

**Key Points**

- Sourcing strategy answers questions distinct from requirements definition: not *what* is needed, but *how* the organization will approach the market to acquire it — single-source or competitive, short-term transactional or long-term strategic, domestic or global, and which of the sourcing models discussed elsewhere in this curriculum (outsourcing, multisourcing, PaaS, and others) best fits the category.
- A deliberate sourcing strategy prevents **default sourcing**, where an organization simply repeats its prior sourcing approach out of habit rather than actively reassessing whether that approach remains optimal given current market conditions, category maturity, and organizational priorities.
- Sourcing strategy development typically occurs at the **category level** (a recurring class of spend, such as "packaging materials" or "IT infrastructure services") rather than purely at the individual transaction level, allowing the organization to apply consistent strategic logic across similar future sourcing events within the same category.

### Category Positioning Frameworks

A widely used tool for informing sourcing strategy is a **supply positioning matrix** (often derived from the Kraljic matrix approach), which segments spend categories along two dimensions to inform differentiated sourcing strategy:

| Category Type | Profit/Business Impact | Supply Market Complexity/Risk | Typical Sourcing Strategy Implication |
| --- | --- | --- | --- |
| Strategic items | High | High | Deep, collaborative long-term relationships; consider **Vested Outsourcing** or joint venture structures for highest-criticality items |
| Leverage items | High | Low | Competitive bidding to capture negotiating leverage; multiple qualified suppliers, aggressive price competition |
| Bottleneck items | Low | High | Risk mitigation focus — secure supply continuity even at higher cost; consider **Cosourcing and Multisourcing** for diversification |
| Non-critical/routine items | Low | Low | Efficiency-focused, transactional sourcing; automation, catalog buying, minimal sourcing-cycle investment |

**[Inference]** This category positioning approach is widely taught and applied in procurement/sourcing strategy practice, though the specific quadrant boundaries and terminology vary across organizations and consulting frameworks; the underlying principle — that sourcing strategy should be differentiated by business impact and supply risk rather than applying a single uniform approach across all categories — is broadly consistent regardless of the specific framework's naming conventions.

### Illustrative Sourcing Strategy Development Workflow

```mermaid
flowchart TD
    A[Requirements finalized per Requirements Definition and Specification Writing] --> B[Assess category: business impact and supply market complexity/risk]
    B --> C{Category position?}
    C -->|Strategic| D[Long-term relationship strategy, limited competitive field]
    C -->|Leverage| E[Broad competitive strategy, price-focused negotiation]
    C -->|Bottleneck| F[Supply continuity risk mitigation strategy]
    C -->|Non-critical| G[Efficient transactional/catalog strategy]
    D --> H[Select sourcing model: single-source, multisource, JV, or hybrid per chapter models]
    E --> H
    F --> H
    G --> H
    H --> I[Define competitive approach: number of suppliers to engage, evaluation methodology]
    I --> J[Sourcing Committee review per Decision Rights framework]
```

### Core Elements of a Sourcing Strategy

**Key Points**

- **Supplier base strategy**: how many suppliers will be engaged competitively, and what the target end-state supplier base looks like — single-source, dual-source, or broad multisource (see **Cosourcing and Multisourcing** for the underlying trade-offs this decision draws on).
- **Relationship model selection**: which of the broader sourcing models addressed in this curriculum (standard outsourcing, managed services, vested outsourcing, joint venture, or others) best fits the category's strategic importance and risk profile, informed by the category positioning assessment above.
- **Geographic sourcing approach**: whether the category strategy favors onshore, nearshore, offshore, or friendshored supply sources (see **Onshoring, Nearshoring, Offshoring, and Friendshoring**), and whether geographic diversification is warranted for risk mitigation.
- **Competitive process design**: whether to run an open competitive bid, a limited/invited competition among pre-qualified suppliers, or a negotiated single-source approach, and what evaluation methodology (weighted scoring, best-value versus lowest-cost, structured negotiation) will be applied.
- **Contract term and relationship duration strategy**: target contract length, renewal/extension provisions, and whether the category benefits from longer-term commitment (to secure pricing stability or investment from suppliers) versus shorter-term flexibility (to preserve re-competition leverage).
- **Risk mitigation provisions**: what specific risk mitigation elements the strategy should incorporate — dual-sourcing requirements, geographic diversification, financial health screening thresholds, or specific contractual protections — tailored to the category's risk profile.

### Competitive Approach Options

| Approach | Description | Best Suited For |
| --- | --- | --- |
| Open competitive bid | Broadly solicited, open to any qualified respondent | Leverage and non-critical categories with a deep, accessible supplier market |
| Limited/invited competition | Competition restricted to a pre-qualified or pre-selected supplier shortlist | Strategic or bottleneck categories where supplier quality/capability screening is critical before competition |
| Negotiated single-source | Direct negotiation with a single identified supplier, without competitive bidding | Situations with a genuinely limited or sole-source supply market, or where an existing strategic relationship makes competitive re-sourcing counterproductive |
| Reverse auction | Real-time competitive bidding mechanism, typically price-focused, among multiple qualified suppliers | Well-specified, commoditized leverage-category items where price is the primary differentiator |

**[Unverified]** The appropriateness of reverse auctions specifically has been debated in procurement practice, with some organizations reporting strong cost savings and others noting risk of supplier relationship strain or quality trade-offs if applied to categories with meaningful quality/service differentiation; suitability should be assessed against the specific category's characteristics rather than assumed universally beneficial for all competitive sourcing situations.

### Aligning Sourcing Strategy with Organizational Objectives

**Key Points**

- Sourcing strategy should reflect broader organizational priorities beyond pure cost minimization — supplier diversity objectives, sustainability/ESG commitments, innovation access goals, and risk tolerance all legitimately inform strategy design and may justify approaches that are not purely lowest-cost-optimized.
- Category strategies should be periodically reassessed rather than treated as permanent, particularly as market conditions evolve — a category previously positioned as "leverage" (many suppliers, low risk) could shift toward "bottleneck" positioning if market consolidation reduces supplier availability, warranting a corresponding sourcing strategy shift.
- Sourcing strategy development should explicitly consider the review-trigger discipline described in **Post Decision Review Triggers**, building in planned strategy reassessment points rather than only reactively revisiting strategy after a problem emerges.

### Governance and Approval

Sourcing strategy, particularly for strategic or high-spend categories, typically requires formal review and approval before proceeding to supplier engagement, following the governance principles described in **Sourcing Committees and Decision Rights** — the strategy itself (not only the eventual supplier selection) should be validated by relevant stakeholders (finance, risk, category-relevant technical/business stakeholders) before committing to a specific competitive approach or relationship model, since the chosen strategy materially shapes what outcomes are achievable in the subsequent sourcing process.

### Example

**Example**

A company sourcing a specialized electronic component initially treated the category as "leverage" (assuming a broad, competitive supplier market) and ran an open competitive bid focused primarily on price. Market analysis conducted as part of a more rigorous sourcing strategy development process revealed that global supply for this specific component had consolidated to only two viable manufacturers over the preceding several years, repositioning the category as "bottleneck" (low competitive leverage, high supply risk) rather than "leverage." This reassessment shifted the sourcing strategy from a pure price-competition approach toward a risk-mitigation-focused strategy incorporating dual-sourcing requirements across both remaining manufacturers, longer-term volume commitments to secure priority capacity allocation, and enhanced supplier financial-health monitoring — a fundamentally different sourcing approach than the original leverage-category assumption would have produced, illustrating why category positioning should be explicitly assessed and periodically revisited rather than assumed static.

### Related Topics

- Supply positioning matrix (Kraljic-style) category segmentation methodology
- Reverse auction suitability assessment for commoditized categories
- Dual-sourcing and geographic diversification strategy design
- Category strategy reassessment triggers and cadence
- Aligning sourcing strategy with supplier diversity and ESG objectives