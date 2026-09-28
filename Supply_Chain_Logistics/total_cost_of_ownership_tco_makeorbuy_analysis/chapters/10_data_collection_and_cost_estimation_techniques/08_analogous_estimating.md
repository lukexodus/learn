## Analogous Estimating

### Definition and Purpose

Analogous estimating is a cost estimation technique that derives a cost figure for a current item or alternative by reference to the actual, documented cost of a genuinely comparable past project, asset, or decision, adjusted for known differences between the two cases. It is a specific, well-defined variant within the broader family of top-down estimating: where top-down estimating was described in general terms as including historical/analogous, ratio-based, parametric, and expert-judgment approaches, analogous estimating refers specifically and exclusively to the historical-comparison approach — using one concrete, real prior case as the reference point, rather than an abstract ratio, statistical model, or expert aggregate judgment.

Analogous estimating occupies a distinctive middle position in the estimation technique spectrum: it is faster and less data-intensive than bottom-up estimating, but generally considered more grounded and defensible than pure ratio-based or expert-judgment top-down approaches, because it rests on an actual, verifiable historical outcome rather than a general rule of thumb or an individual's aggregate judgment.

### Core Methodology

#### The Analogy Principle

The technique rests on the premise that sufficiently similar past cases produce sufficiently similar costs, once known and quantifiable differences are explicitly adjusted for. The quality of an analogous estimate is therefore driven almost entirely by two factors: how genuinely comparable the reference case is, and how rigorously the known differences are identified and adjusted.

$$C_{estimate} = C_{analogue} \times A_{scale} \times A_{time} \times A_{complexity}$$

where $C_{analogue}$ is the documented actual cost of the reference case, and $A_{scale}$, $A_{time}$, and $A_{complexity}$ are adjustment factors accounting for differences in scale, time period (typically via escalation), and complexity or scope between the reference case and the current item, respectively. Not every analogous estimate requires all three adjustment types; the specific adjustments applied should reflect the specific, identified differences between the two cases.

#### Standard Process Steps

1. **Identify the most comparable available reference case** — ideally an internal historical decision or asset with a well-documented actual cost, though an external comparable case may be used if no internal analogue exists
2. **Assess and document the degree of comparability** across relevant dimensions: scale, complexity, technology, geography, organizational context, and time period
3. **Identify and quantify specific known differences** between the reference case and the current item
4. **Apply adjustment factors** to correct for each identified difference
5. **Document the adjusted estimate together with the full comparability assessment and adjustment rationale**, consistent with the assumption register discipline

**Key Points**

- The single most important judgment in analogous estimating is the selection of the reference case — a poorly chosen analogue, however precisely adjusted, produces an unreliable estimate, since adjustment factors can only correct for known and quantified differences, not unrecognized ones.
- Analogous estimating should draw preferentially on internal historical data (per internal data sources and systems) where a genuinely comparable internal case exists, since internal cases carry fewer of the comparability uncertainties associated with external benchmarks.
- An analogous estimate is inherently a top-down technique and should be understood to carry the same reduced traceability, relative to bottom-up estimating, described in that technique's limitations.

### Assessing Comparability

A structured comparability assessment should precede any adjustment calculation, since the credibility of the entire estimate depends on this step being performed rigorously rather than superficially.

| Comparability Dimension | Question to Assess | Example Adjustment If Mismatched |
| --- | --- | --- |
| Scale | Is the reference case a similar size (volume, capacity, headcount, square footage)? | Apply a scaling adjustment, potentially non-linear (see parametric scaling in top-down estimating) |
| Time period | How long ago did the reference case occur? | Apply escalation using the relevant category-specific rate (per incorporating discounting and escalation) |
| Technology/methodology | Does the reference case use comparable technology or process approach? | Apply a qualitative adjustment or discount confidence if technology has materially changed |
| Geography | Does the reference case reflect comparable regional cost conditions (labor rates, real estate, regulatory environment)? | Apply a regional cost index adjustment |
| Organizational context | Was the reference case executed under comparable organizational conditions (similar vendor relationships, internal capability maturity)? | Apply a qualitative confidence adjustment; difficult to quantify precisely |
| Complexity/scope | Does the reference case cover an equivalent scope of work? | Adjust for scope differences using a bottom-up-informed scope delta where feasible |

### Analogous Estimating Process Flow

```mermaid
flowchart TD
    A[Cost Element Requiring Estimate] --> B[Search for Comparable Historical Case]
    B --> C{Internal Historical Analogue Available?}
    C -->|Yes| D[Retrieve Documented Actual Cost from Internal Records]
    C -->|No| E{Comparable External Case Documented and Accessible?}
    E -->|Yes| F[Retrieve External Analogue Cost with Source Documentation]
    E -->|No| G[Analogous Estimating Not Feasible; Consider Alternative Technique]
    D --> H[Assess Comparability: Scale, Time, Technology, Geography, Complexity]
    F --> H
    H --> I{Material Differences Identified?}
    I -->|Yes| J[Apply Quantified Adjustment Factors]
    I -->|No| K[Apply Reference Cost with Minimal Adjustment]
    J --> L[Document Estimate, Reference Case, and Adjustment Rationale]
    K --> L
    L --> M[Use as Primary Estimate or Cross-Check Against Bottom-Up Build]
```

**Example**

An organization evaluating the cost of migrating a second business unit's data infrastructure to a cloud provider, having already completed a similar migration for its first business unit eighteen months earlier, might use analogous estimating as follows:

| Factor | Reference Case (Business Unit 1) | Current Case (Business Unit 2) | Adjustment Applied |
| --- | --- | --- | --- |
| Documented actual migration cost | $620,000 | — | Base reference figure |
| Data volume | 40 TB | 65 TB | Scale adjustment: +62.5% proportional to data volume, informed by the linear cost driver observed in Business Unit 1's own bottom-up cost breakdown |
| Time elapsed since reference case | — | 18 months | Escalation adjustment: cloud vendor pricing increased 4% over the period per contractual escalation terms |
| Technology/architecture | Legacy on-premises SQL environment | Similar legacy environment, confirmed comparable | No adjustment needed |
| Organizational learning | First migration of this kind | Second migration; internal team now experienced | Qualitative downward adjustment to labor estimate reflecting demonstrated efficiency gain from the first migration |

The resulting analogous estimate combines the documented actual cost from Business Unit 1's migration with explicit, individually justified adjustments for the identified differences, rather than either assuming an identical cost or building an entirely new bottom-up estimate from scratch — a reasonable middle path given that the two cases are highly comparable in nature and a reliable internal actual cost exists.

### Analogous Estimating as a Cross-Check

Consistent with the general practice of using top-down estimates to validate bottom-up builds, an analogous estimate is a particularly strong form of cross-check specifically because it is anchored to a real, documented actual outcome rather than a purely theoretical calculation. When a bottom-up estimate and a well-chosen analogous estimate diverge significantly, this divergence is often more diagnostically useful than a divergence against a generic ratio or parametric estimate, since the analogous reference case provides a concrete point of comparison that can be directly investigated (e.g., "what specifically was different about this migration that caused the bottom-up estimate to come in 25% higher than the comparable prior case?").

### Strengths and Limitations

| Strengths | Limitations |
| --- | --- |
| Grounded in a real, verifiable historical outcome rather than a theoretical calculation or aggregate judgment | Reference case may not exist, particularly for genuinely novel decisions or first-of-their-kind investments |
| Faster than bottom-up estimating while generally more defensible than ratio or pure expert-judgment top-down approaches | Quality entirely dependent on both the availability of a genuinely comparable case and the rigor of the comparability adjustment |
| Well suited to organizations with a history of similar past decisions (repeat vendor selections, recurring facility types, comparable technology migrations) | Risk of anchoring bias if the reference case itself was atypical, poorly executed, or not representative |
| Provides a concrete, investigable basis for cross-checking a bottom-up build | Adjustment factors for qualitative differences (organizational context, technology maturity) are inherently more judgment-based and less precise than quantitative scale or escalation adjustments |

[Inference] The reliability of analogous estimating generally increases with the number of genuinely comparable past cases an organization has available to draw upon and cross-reference, since a single reference case provides no way to distinguish a representative outcome from an atypical one; where multiple analogous cases exist, triangulating across them (rather than relying on just the single most recent or most convenient case) likely improves estimate reliability, though this should be weighed against the practical effort of assembling multiple historical cases.

### Common Pitfalls

| Pitfall | Consequence |
| --- | --- |
| Selecting the most convenient or most recent reference case without assessing genuine comparability | Produces an estimate anchored to a potentially unrepresentative case |
| Failing to identify and adjust for a material known difference | Understates or overstates the estimate in a specific, identifiable way that a rigorous comparability review would have caught |
| Treating a single analogous case as definitive without considering whether other comparable cases exist | Misses an opportunity to triangulate and increase confidence |
| Applying only quantitative adjustments while ignoring qualitative differences (organizational maturity, vendor relationship quality) | Produces a numerically precise but conceptually incomplete adjustment |
| Not documenting the comparability assessment and adjustment rationale | Breaks the audit trail; a later reviewer cannot assess whether the analogy was reasonable |
| Using an external analogous case without the same rigor of comparability assessment applied to an internal one | Introduces the comparability risks associated with external benchmarks without adequate mitigation |

### Relationship to Downstream Stages

As with all estimation techniques, an analogous estimate should be fully documented in the assumption register, including the specific reference case used, the comparability assessment performed, and each adjustment factor applied with its own rationale, consistent with the practices established during assumption documentation. This documentation is essential for model validation and peer review, where a reviewer must assess not just the final adjusted figure but whether the underlying analogy and its adjustments were reasonably constructed, and for the broader audit trail supporting future reference or dispute.

**Next Steps**

- Top Down Estimating
- Bottom Up Estimating
- Internal Data Sources and Systems
- External Data Sources and Benchmarks
- Incorporating Discounting and Escalation
- Common Modeling Errors and Biases