## Failure Mode and Effects Analysis for Cost Impact

### Overview

Failure Mode and Effects Analysis (FMEA) is a structured, systematic methodology for identifying how a system or component can fail, what effects each failure would produce, and how severe, frequent, and detectable each failure mode is — traditionally used to prioritize design improvements and reliability engineering effort. This topic examines FMEA specifically through the lens of cost impact: how FMEA's structured failure-mode identification and risk-prioritization process can be adapted and extended to quantify expected cost consequences, feeding directly into the maintenance strategy selection covered under Reliability-Centered Maintenance, the downtime cost modeling developed earlier in this chapter, and the broader life cycle cost model.

### The Standard FMEA Process

FMEA proceeds through a structured, tabular analysis of a system, typically organized as follows:

1. **Identify functions**: define what each component or subsystem is supposed to do.
2. **Identify failure modes**: for each function, identify the ways it can fail to be performed.
3. **Identify effects**: for each failure mode, determine the consequence at the local (component), system, and end-user/customer level.
4. **Identify causes**: determine the underlying mechanism(s) that produce each failure mode.
5. **Assess Severity (S)**: rate the seriousness of the failure's effect, typically on a numeric scale (commonly 1-10).
6. **Assess Occurrence (O)**: rate the likelihood or frequency of the failure mode occurring, typically on the same numeric scale.
7. **Assess Detection (D)**: rate the likelihood that the failure mode (or its underlying cause) would be detected before it produces its effect, again typically 1-10, with a higher number indicating lower detectability.
8. **Calculate Risk Priority Number (RPN)**: $RPN = S \times O \times D$, producing a composite score used to rank failure modes by overall risk/priority.
9. **Recommend and track actions**: for high-RPN failure modes, define corrective or preventive actions (design changes, added inspection, maintenance task assignment) and track their implementation, then recalculate RPN post-mitigation to confirm improvement.

```mermaid
flowchart TD
    A["Identify Function (svg_diagram)"] --> B[Identify Failure Modes]
    B --> C[Identify Effects and Causes]
    C --> D[Rate Severity, Occurrence, Detection]
    D --> E["Calculate RPN = S x O x D"]
    E --> F{RPN Above Threshold?}
    F -->|Yes| G[Define and Implement Mitigating Action]
    F -->|No| H[Accept / Monitor]
    G --> I[Recalculate RPN Post-Mitigation]
```

**Key Points**

- FMEA's standard Severity, Occurrence, and Detection scales are ordinal rating scales (typically 1-10), not directly monetary figures — this is the central limitation that cost-impact-oriented FMEA extensions address, since a pure RPN score does not by itself indicate the dollar magnitude of risk associated with a failure mode.
- The multiplicative RPN formula has a well-documented statistical limitation: because it multiplies three ordinal ratings together, different combinations of S, O, and D can produce the same RPN despite representing very different risk profiles (e.g., a high-severity, low-occurrence failure mode can have the same RPN as a low-severity, high-occurrence one), which is one of the reasons cost-based extensions to FMEA have been developed as a complement or alternative to pure RPN ranking. [Inference: this critique of the multiplicative RPN approach is well established in reliability engineering literature.]

### Extending FMEA to Monetary Cost Impact

Cost-impact FMEA (sometimes discussed under names such as FMECA — Failure Mode, Effects, and Criticality Analysis — when a formal criticality/cost dimension is added) replaces or supplements the ordinal Severity rating with an estimated monetary cost of the failure's effect, and replaces the ordinal Occurrence rating with an estimated failure rate or probability, drawing directly on the reliability metrics (MTBF, Weibull-fitted failure rates) developed under Failure Rates and the Bathtub Curve and Mean Time Between Failures and Mean Time to Repair.

$$\text{Expected Annual Cost Impact} = \lambda_{failure mode} \times C_{effect}$$

Where $\lambda_{failure mode}$ is the estimated annual occurrence rate of the specific failure mode (rather than an ordinal 1-10 occurrence rating), and $C_{effect}$ is the estimated monetary cost of that failure mode's effect — typically built up from the same sub-components used in downtime cost modeling (repair cost, downtime/lost productivity cost, and, where relevant, recovery or compliance cost).

**Key Points**

- This reformulation converts FMEA's output from an ordinal risk-ranking score (RPN) into a directly comparable monetary expected-cost figure for each failure mode, which can be summed across all failure modes to estimate total expected annual failure-related cost for a system — a figure directly usable in a life cycle cost model's maintenance and downtime cost categories.
- Detection rating can similarly be reframed in cost terms: a low-detectability failure mode (one likely to go unnoticed until its full effect manifests) effectively has a higher expected cost than an identical failure mode with strong detection capability, since detection enables intervention before the full failure effect occurs — this can be modeled as a probability-weighted reduction in expected effect cost when detection capability is present (echoing the hidden-failure concept from Reliability-Centered Maintenance, where detectability specifically distinguishes hidden from evident failures).
- Because cost-impact FMEA requires monetary cost and probability estimates for every identified failure mode, it demands more rigorous underlying data than ordinal FMEA — organizations without adequate failure and cost data may find ordinal FMEA more practical as an initial screening tool, reserving cost-impact analysis for the highest-priority failure modes identified through that initial screen.

### Cost Impact FMEA and Maintenance Strategy Selection

**Key Points**

- Cost-impact FMEA directly informs the RCM-style maintenance strategy selection process covered under Condition Based and Reliability Centered Maintenance: a failure mode with high expected annual cost impact justifies greater investment in proactive maintenance (preventive or predictive) or design changes, while a failure mode with low expected cost impact may be appropriately left as a deliberate run-to-failure/corrective decision.
- This creates a direct, quantified link between FMEA's failure-mode-level analysis and the broader cost-benefit comparisons used throughout reliability and maintenance economics — the expected annual cost impact of a failure mode can be directly compared against the cost of a proposed mitigating action (a design change, a monitoring investment, a spare parts stocking decision) to determine whether that action is economically justified.
- Ranking failure modes by expected annual cost impact, rather than by ordinal RPN, provides a prioritization basis that is directly interpretable in budgetary terms — useful when communicating reliability investment priorities to decision-makers who think in terms of cost and budget rather than ordinal risk scores.

### Practical Considerations in Applying Cost-Impact FMEA

- **Data requirements**: cost-impact FMEA requires reasonably reliable failure rate estimates (from MTBF/Weibull analysis, historical data, or vendor figures) and cost estimates for each failure mode's effect (repair cost, downtime cost) — where this data is weak or unavailable, the resulting cost-impact figures inherit that uncertainty and should be presented as estimates with appropriate caveats rather than precise figures.
- **Effort scaling**: performing a full cost-impact analysis for every failure mode of a complex system can be labor-intensive; a common practical approach is to perform an initial ordinal FMEA (faster, using readily available qualitative judgment) to identify the highest-priority failure modes, then apply the more data-intensive cost-impact analysis only to that narrowed subset.
- **Sensitivity to estimation uncertainty**: because expected annual cost impact is the product of an estimated occurrence rate and an estimated cost, and both inputs typically carry meaningful uncertainty, the resulting figure should be treated as a central estimate with a plausible range, particularly for failure modes with limited historical data.

### Example: LGU Document Management System

Applying cost-impact FMEA to the document management system (DMS) infrastructure for a local government unit:

- **Failure mode identification**: functions such as document storage, workflow routing, user authentication, and audit logging are each analyzed for their potential failure modes (e.g., storage subsystem failure, workflow engine crash, authentication service outage, log write failure).
- **Occurrence and effect quantification**: for the storage subsystem failure mode, an estimated annual failure rate (from vendor MTBF data or accumulated operational history) is combined with an estimated effect cost (built from downtime cost modeling — lost staff productivity, delayed citizen service, recovery labor) to produce an expected annual cost impact figure for that specific failure mode.
- **Detection consideration**: the audit logging failure mode may have poor natural detectability (a silent log-write failure might not be noticed until an audit or investigation later requires the missing records), consistent with the hidden-failure concept — this low detectability effectively raises its expected cost impact, since the failure could persist undetected for an extended period before being discovered and its consequences realized.
- **Prioritization and action**: ranking all identified failure modes by expected annual cost impact allows the LGU's IT office to prioritize mitigation investment (e.g., justifying a condition-monitoring investment for the storage subsystem, or a scheduled audit-log integrity check for the logging function) based on which failure modes carry the greatest expected cost, rather than relying on qualitative judgment alone.
- **Investment justification**: for the highest-cost-impact failure mode identified, the expected annual cost impact figure provides a direct, budget-comparable basis for evaluating a proposed mitigation's cost — consistent with the general cost-benefit logic applied throughout maintenance and reliability economics in this chapter.

### Practical Guidance

1. Use ordinal FMEA as an initial, lower-effort screening tool to identify the highest-priority failure modes before committing to the more data-intensive cost-impact analysis for the full failure mode inventory.
2. Build occurrence rate and effect cost estimates for cost-impact FMEA using the same reliability metrics (MTBF, Weibull-fitted failure rates) and downtime cost modeling approaches developed elsewhere in this chapter, rather than treating cost-impact FMEA as an independent estimation exercise.
3. Explicitly account for detection capability's effect on expected cost, particularly for hidden failure modes where poor detectability can substantially raise the effective expected cost of a failure mode beyond what its raw occurrence rate and immediate effect cost alone would suggest.
4. Present cost-impact FMEA results as estimates with an appropriate range or confidence caveat where underlying occurrence rate or cost data is limited, rather than as precise figures.
5. Use the resulting expected annual cost impact ranking to directly justify (or decline) proposed mitigation investments, comparing each investment's cost against the expected cost reduction it would provide for the corresponding failure mode.

**Next Steps**

- Condition Based and Reliability Centered Maintenance
- Failure Rates and the Bathtub Curve
- Availability and Downtime Cost Modeling
- Mean Time Between Failures and Mean Time to Repair
- Hidden Failure Analysis and Functional Testing Strategy
- Risk-Weighted Benefit Quantification Techniques