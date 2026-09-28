## Expert Judgment and Delphi Method


### Definition and Purpose

Expert judgment is a cost estimation technique in which a knowledgeable individual or group provides a cost or parameter estimate based on professional experience and domain expertise, used when no sufficiently reliable historical, vendor, or statistical data source exists to support bottom-up, analogous, or parametric estimating. The Delphi method is a specific, structured process for eliciting and converging expert judgment from multiple experts systematically, designed specifically to reduce the individual biases and social distortions (dominant personalities, groupthink, anchoring on the first-stated opinion) that commonly undermine less structured group estimation approaches such as an open discussion or a single expert's unchallenged opinion.

Within the Total Cost of Ownership (TCO) methodology, expert judgment is generally treated as the estimation technique of last resort in the sense of confidence hierarchy — used specifically for cost elements where bottom-up estimating (per bottom-up estimating), analogous estimating, or parametric estimating cannot be applied due to a genuine absence of decomposable, historical, or statistically sufficient data, most commonly for novel technologies, first-of-their-kind decisions, or highly uncertain hidden/indirect costs identified during cost element list construction.

### When Expert Judgment Is the Appropriate Technique

| Situation | Why Other Techniques Fall Short |
| --- | --- |
| Genuinely novel technology or first-of-its-kind decision | No historical analogue, insufficient data points for a parametric relationship, and no established component costs for a bottom-up build |
| Highly uncertain hidden/indirect costs (e.g., transition disruption, reputational risk) | These costs are inherently difficult to observe directly in any system or historical record |
| Rapidly evolving market conditions | Historical data may be stale or non-representative of current or near-future conditions |
| Early-stage screening before detailed data collection is justified | Expert judgment can provide a fast, provisional estimate pending more rigorous data collection later |
| Risk event probability and impact estimation | Probabilities of rare or unprecedented events are rarely derivable from an organization's own limited historical experience |

**Key Points**

- Expert judgment should be explicitly and prominently flagged with a lower confidence level in the assumption register relative to data-grounded techniques, consistent with the estimation-method-specific confidence characterization applied throughout the methodology.
- The value of structured elicitation techniques like the Delphi method lies specifically in mitigating the well-documented cognitive biases (optimism bias, anchoring bias, groupthink) that unstructured single-expert or open-discussion approaches are especially vulnerable to, as identified in common modeling errors and biases.
- Expert judgment estimates should be treated as provisional pending better data wherever feasible, and flagged as a priority for re-validation during future model maintenance and refresh cycles once actual experience accumulates.

### Basic Expert Elicitation Approaches

| Approach | Description | Primary Weakness Addressed |
| --- | --- | --- |
| Single expert estimate | One individual provides a point estimate or range based on experience | None specifically — most vulnerable to individual bias |
| Structured interview | An analyst systematically interviews an expert using standardized prompts (e.g., requesting optimistic, most likely, and pessimistic values) | Reduces some unstructured variability but still reflects a single perspective |
| Open group discussion | Multiple experts discuss and converge on an estimate collectively | Vulnerable to groupthink, dominant-personality bias, and anchoring on whoever speaks first |
| Delphi method | Structured, iterative, and typically anonymous elicitation from multiple experts across several rounds | Specifically designed to counter groupthink and dominant-personality effects present in open group discussion |

### The Delphi Method: Structured Process

The Delphi method was originally developed for long-range forecasting and has been widely adapted for cost estimation specifically because its core design — anonymous, iterative, and statistically summarized feedback — directly targets the social and cognitive distortions that undermine simpler group estimation approaches.

#### Core Design Principles

- **Anonymity**: expert responses are not attributed to individuals during the process, reducing the influence of seniority, personality, or social pressure on stated opinions
- **Iteration**: the elicitation proceeds across multiple rounds, allowing experts to revise their estimates in light of the group's collective response
- **Controlled feedback**: between rounds, participants receive a statistical summary of the group's responses (e.g., median, interquartile range) rather than each other's raw individual justifications, keeping the focus on the estimate itself rather than personal advocacy
- **Statistical aggregation**: the final estimate is typically derived from a measure of central tendency (often median rather than mean, to reduce the influence of outliers) across the final round of responses

#### Standard Process Steps

```mermaid
flowchart TD
    A[Define Cost Element/Parameter Requiring Expert Estimate] --> B[Select Panel of Qualified, Independent Experts]
    B --> C[Round 1: Each Expert Submits Independent Estimate Anonymously]
    C --> D[Facilitator Compiles Statistical Summary - Median, Range, Rationale Themes]
    D --> E[Distribute Summary to All Experts]
    E --> F[Round 2: Experts Revise Estimates in Light of Group Summary]
    F --> G{Estimates Converged Within Acceptable Range?}
    G -->|No| H[Repeat Additional Round with Updated Summary]
    H --> F
    G -->|Yes| I[Derive Final Estimate from Converged Round - Typically Median]
    I --> J[Document Panel Composition, Rounds, and Convergence Rationale]
```

**Example**

An organization evaluating the TCO of adopting a genuinely novel manufacturing technology with no internal or industry-comparable cost history might use a Delphi panel to estimate the technology's expected annual maintenance cost as a percentage of initial capital investment:

| Round | Expert A | Expert B | Expert C | Expert D | Expert E | Median |
| --- | --- | --- | --- | --- | --- | --- |
| Round 1 (independent) | 4% | 9% | 6% | 12% | 5% | 6% |
| Group summary distributed | Median: 6%; Range: 4–12%; key rationale themes: Expert D cited unproven long-term reliability, Expert A cited manufacturer's warranty coverage |  |  |  |  |  |
| Round 2 (revised) | 5% | 7% | 6% | 8% | 5.5% | 6% |

The convergence between Round 1 and Round 2 (narrowing from a 4–12% range to a 5–8% range, with the median holding stable at 6%) provides both a usable point estimate and a quantified indication of the remaining uncertainty, which can feed directly into subsequent sensitivity analysis using the narrowed range as the basis for optimistic/pessimistic bounds, consistent with the three-point scenario design approach described in scenario and baseline design.

### Selecting a Delphi Panel

| Panel Composition Consideration | Rationale |
| --- | --- |
| Genuine subject matter expertise relevant to the specific cost element | An expert's credibility should be specific to the domain, not general seniority |
| Diversity of perspective (e.g., mixing internal operational staff with external industry specialists) | Reduces the risk that a panel converges on a shared organizational blind spot |
| Independence from a stake in the decision's outcome | Reduces confirmation bias risk, consistent with the independence principle applied to peer review |
| Sufficient panel size (typically a minimum of several experts) | Very small panels reduce the statistical meaningfulness of convergence measures |

[Inference] There is no universally agreed minimum panel size for a Delphi exercise; published applications of the method vary considerably by field and stakes involved, and the appropriate panel size for a given TCO application should be calibrated to the materiality of the decision and the availability of genuinely qualified, independent experts, rather than assumed from a fixed rule.

### Documenting Expert Judgment Estimates

Given the inherently subjective nature of expert judgment relative to data-grounded techniques, documentation rigor is especially important:

| Field | Purpose |
| --- | --- |
| Elicitation method used | Distinguishes a single unstructured opinion from a structured Delphi process, materially affecting confidence characterization |
| Panel composition (roles, count, independence) | Allows a later reviewer to assess the credibility of the expert base |
| Number of rounds and convergence pattern (for Delphi) | Indicates whether the final estimate reflects genuine convergence or persistent disagreement |
| Stated rationale themes | Preserves the reasoning behind the estimate, not just the numerical output |
| Confidence level assigned | Should generally be lower than data-grounded techniques, and explicitly flagged as [Inference] or equivalent in the working model where the estimate feeds a headline figure |

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Enables estimation in genuine data-void situations where no other technique is feasible | Inherently more subjective and less auditable than data-grounded techniques |
| The Delphi method specifically reduces groupthink and dominant-personality bias relative to open discussion | Still vulnerable to shared blind spots if the panel lacks genuine diversity of perspective or independence |
| Provides a quantified sense of expert (dis)agreement through the range/convergence pattern, informing sensitivity analysis | Time- and coordination-intensive relative to a single-expert estimate, particularly across multiple rounds |
| Anonymity reduces social pressure effects present in open group settings | Convergence does not guarantee accuracy — a panel can converge confidently on a collectively mistaken estimate if all experts share the same blind spot |

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Using a single, unstructured expert opinion for a high-materiality cost element without corroboration | Introduces unchecked individual bias into a decision-relevant figure |
| Selecting a panel lacking genuine independence from the decision's preferred outcome | Reintroduces confirmation bias the Delphi method's anonymity is otherwise designed to reduce |
| Treating a converged Delphi estimate as equivalent in confidence to a bottom-up or parametric estimate | Overstates the reliability of an inherently more subjective technique |
| Skipping documentation of the elicitation method and panel composition | Breaks the audit trail; later reviewers cannot assess the estimate's actual basis |
| Not revisiting expert-judgment-based estimates once better data becomes available | Model continues relying on subjective judgment past the point where objective data could have replaced it |
| Facilitator inadvertently biasing the round-two summary by emphasizing certain rationale over others | Undermines the controlled-feedback principle central to the Delphi method's effectiveness |

### Relationship to Downstream Stages

Expert judgment and Delphi-derived estimates should be documented in the assumption register with explicit method, panel, and confidence characterization, consistent with the assumption documentation discipline applied throughout the methodology, and flagged during model validation and peer review for particular scrutiny given their inherently subjective basis. Because these estimates typically carry the widest uncertainty range among the estimation techniques, they are natural priority candidates for sensitivity analysis and should be flagged for re-validation during future model maintenance and refresh cycles as better data sources become available.

**Related Topics**

- Analogous Estimating
- Parametric Estimating
- Bottom Up Estimating
- Documenting Assumptions
- Sensitivity Analysis and Scenario Modeling
- Common Modeling Errors and Biases