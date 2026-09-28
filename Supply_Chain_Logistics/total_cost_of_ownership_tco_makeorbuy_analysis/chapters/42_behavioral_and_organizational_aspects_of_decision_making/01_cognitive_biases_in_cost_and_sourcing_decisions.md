## Cognitive Biases in Cost and Sourcing Decisions


### Overview

Cognitive Biases in Cost and Sourcing Decisions address the systematic deviations from rational judgment that affect how individuals and organizations estimate costs, evaluate vendors, and choose between Make and Buy alternatives — independent of any deliberate conflict of interest or ethical lapse. Where Conflict of Interest and Procurement Integrity addresses distortion from competing private interests, this topic addresses distortion arising from the normal, predictable ways human cognition processes information under uncertainty, which affects even well-intentioned, unconflicted decision-makers.

### Core Concept

**Cognitive Bias**

A systematic pattern of deviation from rational judgment, typically arising from mental shortcuts (heuristics) that are usually efficient but produce predictable errors in specific circumstances. Unlike random error, cognitive bias is directional and repeatable — the same bias tends to skew judgment the same way across similar situations, which is what makes it identifiable and, to some degree, correctable through structured decision processes.

### Key Biases Affecting TCO and Make-or-Buy Analysis

**Optimism Bias**

- The tendency to overestimate the likelihood of favorable outcomes and underestimate costs, timelines, and risks, particularly for one's own plans and projects.
- In TCO modeling, optimism bias commonly manifests as underestimating implementation timelines, integration effort, and ongoing maintenance costs for a preferred alternative — frequently observed as a systematic pattern where large project cost estimates prove insufficient relative to actual outturn costs, a phenomenon well-documented in infrastructure and IT project cost literature.

**Anchoring Bias**

- The tendency to rely too heavily on the first piece of information encountered (the "anchor") when making subsequent judgments, even when that initial figure is arbitrary or based on incomplete information.
- In sourcing decisions, an initial vendor quote or a rough internal cost estimate can anchor all subsequent negotiation and comparison, even after better information becomes available — evaluators may judge later quotes as "cheap" or "expensive" relative to the anchor rather than against an independently derived cost baseline.

**Sunk Cost Fallacy**

- The tendency to continue investing in a decision based on cumulative prior investment (time, money, effort) rather than on a forward-looking assessment of future costs and benefits.
- Directly relevant to Make-or-Buy re-evaluation: an organization that has invested heavily in an in-house ("Make") system may resist switching to a superior "Buy" alternative specifically because of the sunk investment, even when the prior investment is economically irrelevant to the forward-looking comparison.

**Confirmation Bias**

- The tendency to seek out, interpret, and recall information in ways that confirm pre-existing beliefs or a preferred conclusion, while discounting contradictory evidence.
- In vendor evaluation, an evaluator who has an early preference for a particular vendor (for legitimate or illegitimate reasons) may unconsciously weight favorable information about that vendor more heavily and scrutinize unfavorable information more critically than they would for a less-preferred alternative.

**Overconfidence Bias**

- The tendency to have excessive confidence in one's own judgments, estimates, or predictions, particularly regarding the precision of cost estimates for unfamiliar or complex undertakings.
- Manifests in TCO models as unrealistically narrow uncertainty ranges around cost estimates, understating the true variance in likely outcomes, especially for novel technology or first-time outsourcing arrangements.

**Framing Effects**

- The tendency for decisions to be influenced by how information is presented (framed), even when the underlying substantive facts are identical — for example, a cost presented as "a 20% reduction" versus "an 80% retention" of current spend can elicit different responses despite mathematical equivalence.

**Availability Heuristic**

- The tendency to overweight the likelihood or importance of information that is more easily recalled, often because it is vivid, recent, or emotionally salient — a recent, well-publicized vendor failure elsewhere in the industry may lead decision-makers to overweight vendor risk in a current sourcing decision beyond what the actual evidence supports, or conversely to underweight risks that have not recently been salient.

**Status Quo Bias**

- A preference for maintaining the current state of affairs, independent of objective merit — relevant to Make-or-Buy re-evaluation where continuing an existing in-house or vendor arrangement may be favored simply because it is the current arrangement, rather than because it outperforms alternatives on a fresh comparison.

### Bias Manifestation Across the Decision Process

```mermaid
flowchart TD
    A[Initial Cost Estimate] --> B[Anchoring Bias Sets Reference Point]
    B --> C[Vendor/Option Evaluation]
    C --> D[Confirmation Bias Filters Evidence]
    D --> E[Risk and Timeline Estimation]
    E --> F[Optimism Bias Understates Risk/Timeline]
    F --> G[Final Decision]
    G --> H{Post-Decision Re-evaluation Needed?}
    H -->|Yes| I[Sunk Cost Fallacy / Status Quo Bias Resist Change]
    I --> J[Suboptimal Continuation]
    H -->|No| K[Decision Stands]
```

### Mitigation Techniques

**Reference Class Forecasting**

- Basing cost and timeline estimates on the actual historical outcomes of a class of comparable prior projects or decisions, rather than bottom-up estimation of the specific case alone — directly counters optimism bias by grounding estimates in empirical base rates rather than case-specific (and often optimistic) reasoning.

**Structured, Independent Evaluation Criteria**

- Predefined, weighted scoring rubrics applied consistently across all options (as discussed in Green and Sustainable Procurement and Supplier Diversity and Local Economic Impact) reduce the scope for confirmation bias to selectively weight evidence, since criteria and their relative importance are fixed before options are evaluated.

**Pre-Mortem Analysis**

- A structured technique in which a team imagines that a decision has already failed and works backward to identify plausible causes, specifically designed to surface risks that optimism bias and overconfidence would otherwise suppress during forward-looking planning.

**Devil's Advocacy / Red Teaming**

- Formally assigning a team member or independent group to argue against the favored option, directly counteracting confirmation bias and groupthink dynamics that can develop around a preferred alternative.

**Blind or Sequential Review**

- Withholding sunk cost information (prior investment figures) or initial anchor estimates from evaluators during a fresh Make-or-Buy comparison, forcing the evaluation to proceed from current, forward-looking data rather than anchored or sunk-cost-influenced reasoning.

**Explicit Uncertainty Ranges**

- Requiring cost estimates to be presented as ranges or probability distributions rather than single point figures, directly countering overconfidence bias by making the acknowledged uncertainty visible and subject to scrutiny.

### Key Points

- **Cognitive biases operate even in the absence of any conflict of interest or bad faith** — this distinguishes bias mitigation from the disclosure-and-recusal mechanisms appropriate for conflicts of interest; structured process design, not personal integrity, is the primary defense against cognitive bias.
- **Sunk cost fallacy is particularly consequential in Make-or-Buy re-evaluation** because the entire premise of the analysis is a forward-looking comparison, and prior investment in an existing "Make" system is, from a purely economic standpoint, irrelevant to which forward-looking option delivers greater future value — despite this being one of the more difficult biases to overcome in practice due to its psychological and organizational (reputational) dimensions.
- **Anchoring effects from initial vendor quotes** can persist through an entire negotiation and evaluation process even when the initial figure is later shown to be unrepresentative, making the sequencing of information disclosure during a procurement process (e.g., soliciting independent estimates before viewing vendor quotes) a practical, low-cost mitigation.
- Bias mitigation techniques (reference class forecasting, pre-mortems, structured rubrics) impose additional process overhead and time cost, meaning their application should be proportionate to the scale and reversibility of the decision — a high-value, difficult-to-reverse Make-or-Buy decision warrants more rigorous debiasing process than a low-value, easily reversible one.
- [Inference] Organizations that have experienced a prior high-profile cost overrun or vendor failure may subsequently overcorrect toward excessive risk aversion in later sourcing decisions due to the availability heuristic, illustrating that debiasing efforts themselves require calibration rather than simply pushing sentiment in the opposite direction of a prior error.

### Example

An organization re-evaluating whether to continue operating its in-house ("Make") document management system or switch to a vendor platform ("Buy") after three years of significant internal investment applies bias mitigation by: (1) using reference class forecasting based on comparable organizations' documented migration costs and timelines rather than relying solely on internal, potentially optimistic estimates, (2) explicitly instructing the evaluation team to disregard prior sunk investment in the current system and evaluate both options purely on forward-looking cost and capability, and (3) assigning a devil's advocate to argue for switching to the vendor platform even if the initial organizational sentiment favors continuing the in-house system. This structured approach surfaces a forward-looking comparison less distorted by the natural human tendency to justify past investment or defend the status quo.

### Related Topics

- Reference Class Forecasting and Base Rate Estimation in Project Costing
- Pre-Mortem Analysis and Structured Risk Identification Techniques
- Groupthink and Organizational Decision-Making Dynamics
- Conflict of Interest and Procurement Integrity
- Sensitivity and Scenario Analysis in TCO Models