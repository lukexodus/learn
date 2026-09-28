## Estimate Classes and Accuracy Ranges

### Overview

Estimate classification systems provide a standardized way to communicate how mature, detailed, and reliable a cost estimate is at a given point in a project or decision-making lifecycle. In a Total Cost of Ownership (TCO) or Make-or-Buy analysis, the estimate class determines how much confidence decision-makers should place in the resulting cost comparison, what level of engineering or scope definition underlies the figures, and what contingency margin should be applied. Using an estimate classification framework prevents the common failure mode of presenting an early, low-definition estimate with the same apparent precision as a fully engineered one.

**Key Points**

- Estimate class is driven primarily by the level of project/scope definition available at the time of estimating, not by the estimator's skill or the estimating method alone.
- Accuracy ranges widen substantially at lower estimate classes, and this range should be reported alongside the point estimate, not omitted.
- The most widely referenced framework in cost engineering practice is AACE International's Recommended Practice 18R-97, which defines five estimate classes (Class 5 through Class 1).
- Estimate class should be explicitly stated whenever a TCO or Make-or-Buy figure is presented, since the same dollar figure carries very different decision-making weight depending on its underlying maturity.

### The AACE Estimate Classification Framework

AACE International's Recommended Practice 18R-97, "Cost Estimate Classification System," is the most commonly referenced framework across cost engineering, capital projects, and process industries for characterizing estimate maturity. It defines five classes, ordered from least to most mature.

| Estimate Class | Level of Project Definition (% complete) | Typical Purpose | Typical Accuracy Range (Low / High) | Preparation Effort (relative) |
| --- | --- | --- | --- | --- |
| Class 5 | 0% to 2% | Concept screening, feasibility | -20% to -50% / +30% to +100% | Very low (1) |
| Class 4 | 1% to 15% | Concept study, early feasibility | -15% to -30% / +20% to +50% | Low (2 to 4) |
| Class 3 | 10% to 40% | Budget authorization, preliminary control | -10% to -20% / +10% to +30% | Medium (3 to 10) |
| Class 2 | 30% to 70% | Control/bid/tender, detailed budget | -5% to -15% / +5% to +20% | Medium-high (5 to 20) |
| Class 1 | 50% to 100% | Check estimate, bid evaluation, final control | -3% to -10% / +3% to +15% | High (10 to 100) |

[Unverified] The specific numeric accuracy ranges shown are those commonly cited from AACE's published guidance; the exact percentages can vary somewhat by industry sector (process industries, infrastructure, software/IT) and by the specific AACE recommended-practice sub-document referenced, so these should be treated as representative rather than treated as fixed universal constants. The general ordering and widening-range pattern across classes is the durable, transferable concept.

### Reading the Table

#### Level of Project Definition

This is the primary driver of estimate class — not the estimating technique used, though technique and class are correlated in practice. Level of definition refers to how much of the scope is actually known and engineered: at Class 5, the decision is often still "should we do this at all," whereas at Class 1, detailed engineering, vendor quotes, and finalized specifications are largely in hand.

#### Accuracy Range Asymmetry

Accuracy ranges are frequently asymmetric (e.g., -20%/+30% rather than a symmetric ±25%), reflecting the empirical tendency of early estimates to understate final cost more often and more severely than they overstate it — a pattern widely observed in capital project cost overrun literature. [Inference] This asymmetry reflects the common tendency for early estimates to omit scope elements or underestimate complexity rather than to over-provision; the specific degree of asymmetry is context-dependent and should not be treated as a fixed ratio across all project or cost types.

#### Preparation Effort

Higher-class (more mature) estimates require proportionally more effort to prepare, reflecting the additional scope definition, vendor engagement, and detailed engineering underlying them. This effort itself is a cost that must be weighed against the value of increased estimate precision — preparing a Class 1 estimate for an early-stage concept screening decision is generally not an efficient use of estimating resources.

### Applying Estimate Classes to TCO / Make-or-Buy Analysis

#### Mapping TCO Analysis Stages to Estimate Classes

```mermaid
flowchart TD
    A[Initial Make-or-Buy screening: Class 5] --> B[Business case / feasibility comparison: Class 4]
    B --> C[Preliminary budget approval: Class 3]
    C --> D[Vendor selection / detailed proposal comparison: Class 2]
    D --> E[Final contract negotiation / implementation budget: Class 1]
```

Early-stage Make-or-Buy screening — comparing a rough build cost against a rough buy cost to decide whether the analysis is worth pursuing further — is appropriately a Class 5 estimate, using order-of-magnitude figures, analogous cost data, or parametric models. As the analysis progresses toward a funding decision or contract signature, the estimate class should mature correspondingly, incorporating vendor quotes, detailed labor and overhead figures (as developed through direct data-collection techniques), and validated reliability/maintenance data.

#### Consequence of Estimate Class Mismatch

A common and consequential error is presenting a Class 5-level estimate (rough order of magnitude) as though it carries Class 1-level precision — for example, stating a TCO comparison to the nearest thousand dollars when the underlying scope definition and data collection would only support a range accurate to within 30–50%. This creates false confidence and can lead decision-makers to select an option based on a cost difference that falls entirely within the estimate's true uncertainty band.

**Example**

A Make-or-Buy comparison at the Class 4 stage produces:

| Option | Point estimate | Accuracy range (per Class 4) | True range |
| --- | --- | --- | --- |
| Make (5-year TCO) | $1,200,000 | -20% / +40% | $960,000 – $1,680,000 |
| Buy (5-year TCO) | $1,350,000 | -20% / +40% | $1,080,000 – $1,890,000 |

At this estimate class, the ranges overlap substantially — the point-estimate difference ($150,000 favoring "make") is well within the combined uncertainty of both figures, meaning the analysis does not yet support a confident selection between the two options at this level of scope definition. This is itself a valid and actionable output: it indicates that further scope definition (advancing toward Class 3 or Class 2) is warranted before committing to a decision, rather than an analytical failure.

### Contingency and Estimate Class

Contingency — the reserve added to a base estimate to account for known-unknowns within the defined scope — should be set as a function of estimate class, decreasing as the estimate matures and scope uncertainty narrows.

$$C_{total\ estimate} = C_{base} \times (1 + K_{contingency})$$

Where $K_{contingency}$ is typically set toward the higher end of the estimate class's accuracy range for conservative budgeting purposes (e.g., a Class 4 estimate with a +20% to +50% range might apply a 35–50% contingency for budget-setting purposes, while the same estimate's midpoint might be used for comparative analysis purposes).

[Inference] The convention of applying contingency near the upper bound of the accuracy range (rather than the midpoint) reflects a risk-averse budgeting posture common in capital project practice; the appropriate contingency-setting convention for a given organization should follow its own finance/project-controls policy rather than a single universal rule.

### Beyond AACE: Adapting Estimate Classes to IT and Software TCO

While AACE's framework originated in capital-intensive process industries and engineering/construction, the underlying concept — estimate maturity should be explicitly classified and its accuracy range disclosed — transfers directly to IT, software, and services-based Make-or-Buy analysis, even where a formal AACE-aligned classification is not adopted verbatim.

| Analogous IT/Software Estimate Stage | Rough AACE Analogy | Typical Basis |
| --- | --- | --- |
| Initial concept / rough sizing | Class 5 | Analogous system comparison, industry benchmark |
| Business case for executive approval | Class 4 | High-level requirements, vendor list-price research |
| RFP/RFI response comparison | Class 3 | Vendor proposals, preliminary architecture |
| Detailed vendor proposal evaluation | Class 2 | Formal vendor quotes, detailed requirements, pilot results |
| Contract-ready final comparison | Class 1 | Negotiated contract terms, validated integration scope |

[Unverified] There is no single universally adopted formal estimate-classification standard specific to IT/software Make-or-Buy analysis equivalent to AACE 18R-97 for capital projects; organizations commonly adapt the AACE structure informally, and practice varies. Where a domain-specific standard exists for a particular organization or industry, it should take precedence over this generalized adaptation.

### Communicating Estimate Class to Stakeholders

#### Best Practices

- State the estimate class (or equivalent maturity descriptor) explicitly alongside every TCO figure presented to decision-makers.
- Report the accuracy range, not just the point estimate, particularly at Class 5–3 maturity levels.
- Revisit and reclassify the estimate as the analysis matures, rather than treating the estimate class as fixed at the point of first calculation.
- Avoid presenting early-stage estimates with a level of numeric precision (e.g., to the dollar) that implies a maturity the underlying data does not support.

```mermaid
flowchart LR
    A[Determine level of scope/project definition] --> B[Assign estimate class per AACE 18R-97 or organizational equivalent]
    B --> C[Apply class-appropriate accuracy range and contingency]
    C --> D[Report point estimate + range + class label to stakeholders]
    D --> E{Decision requires higher confidence?}
    E -- Yes --> F[Advance scope definition, re-estimate at higher class]
    E -- No --> G[Proceed with decision at current estimate class]
```

### Common Pitfalls

- Presenting a low-maturity (Class 5/4) estimate with false numeric precision, implying a confidence level the underlying data does not support.
- Failing to disclose the accuracy range alongside the point estimate, leading decision-makers to over-interpret small point-estimate differences between options.
- Using a flat contingency percentage regardless of estimate class, rather than scaling contingency to the actual level of scope definition.
- Comparing a "make" option estimated at one class against a "buy" option (e.g., a finalized vendor quote) estimated at a materially different class, creating an apples-to-oranges comparison without disclosing the mismatch.
- Treating estimate classification as a one-time labeling exercise rather than revisiting and upgrading the estimate class as the analysis and scope definition mature.
- Assuming AACE's process-industry-derived numeric accuracy ranges apply unmodified to unrelated domains (e.g., software licensing TCO) without validating against domain-appropriate benchmarks.

**Next Steps / Related Topics**

- Cost Forecasting and Trend Analysis
- Contingency and Risk Loading in TCO Models
- Interviews, Surveys, and Workshops
- Building the Baseline (Status-Quo) Cost Model
- Sensitivity Analysis and Tornado Diagrams
- Parametric and Analogous Cost Estimation Methods
- Vendor Quotes and RFP-Based Cost Data Collection