## Risk Register Template

### Purpose

A risk register is the structured inventory of identified risks affecting a Total Cost of Ownership (TCO) or make-or-buy decision, each entry capturing the risk's nature, likelihood, impact, and mitigation status in a consistent, trackable format. Where the assumption log tracks uncertainty in model inputs, the risk register tracks uncertainty in outcomes — events that may or may not occur, but which, if they do, could materially change the cost, feasibility, or desirability of the chosen option. It is a living document maintained not only during the analysis phase but throughout implementation, since sourcing risk does not end once a decision is approved.

**Key Points**

- A risk register captures potential future events, distinct from an assumption log's focus on the certainty of current input values.
- Every risk should be scored on both likelihood and impact, since a high-impact/low-likelihood risk requires different treatment than a low-impact/high-likelihood one.
- Risks should be explicitly linked to the option(s) they affect, since make and buy options typically carry different risk profiles even when their financial outputs are similar.

### Core Fields of the Template

| Field | Description |
| --- | --- |
| Risk ID | Unique identifier (e.g., R-001) for cross-referencing |
| Risk Description | A clear, single-event statement (avoid vague or compound risks) |
| Category | Financial, Operational, Strategic, Compliance/Legal, Vendor/Supply Chain |
| Affects Option | Make / Buy / Both |
| Likelihood | Qualitative or quantitative probability (e.g., Low/Medium/High, or a percentage) |
| Impact | Qualitative or quantitative severity if the risk materializes |
| Risk Score | Likelihood × Impact, on a defined scale |
| Mitigation Strategy | Action(s) to reduce likelihood or impact |
| Contingency Plan | Response if the risk materializes despite mitigation |
| Owner | Person accountable for monitoring and response |
| Status | Open / Mitigated / Accepted / Closed / Materialized |
| Review Date | Next scheduled reassessment |

### Likelihood and Impact Scales

A 1–5 scale is standard for both dimensions, allowing a simple multiplicative risk score and straightforward heat-map visualization.

| Score | Likelihood | Impact (Financial/Operational) |
| --- | --- | --- |
| 1 | Rare (<10% over horizon) | Negligible (<1% of TCO) |
| 2 | Unlikely (10–30%) | Minor (1–5% of TCO) |
| 3 | Possible (30–50%) | Moderate (5–15% of TCO) |
| 4 | Likely (50–75%) | Major (15–30% of TCO) |
| 5 | Near-certain (>75%) | Severe (>30% of TCO, or feasibility-threatening) |

$$RiskScore = Likelihood \times Impact$$

Scores of 15 or above (on a 25-point scale) are typically treated as requiring active mitigation and executive visibility, rather than passive monitoring alone. [Inference] This threshold is a common convention rather than a universal standard; organizations with lower risk tolerance for a specific decision (e.g., one affecting regulatory compliance) may reasonably set the escalation threshold lower.

### Example Register Entries

**Example**

| ID | Risk Description | Category | Affects | Likelihood | Impact | Score | Mitigation | Owner | Status |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R-001 | Selected vendor experiences financial distress or insolvency within contract term | Vendor/Supply Chain | Buy | 2 | 5 | 10 | Require financial covenants; monitor credit rating quarterly | Procurement Lead | Open |
| R-002 | Internal labor cost escalation exceeds modeled 3.5%/yr assumption due to market wage pressure | Financial | Make | 3 | 3 | 9 | Build escalation sensitivity into contract renewal cycle; lock multi-year internal budget | Finance Analyst | Open |
| R-003 | Vendor fails to meet agreed service-level thresholds, causing operational disruption | Operational | Buy | 3 | 4 | 12 | Include penalty clauses and right-to-audit in contract | Contract Manager | Mitigated |
| R-004 | Loss of institutional knowledge if in-house team is dissolved and buy decision is later reversed | Strategic | Make | 2 | 4 | 8 | Document processes; retain minimal internal capability as fallback | Operations Director | Accepted |
| R-005 | Data security breach at vendor exposes company data covered under regulatory obligations | Compliance/Legal | Buy | 2 | 5 | 10 | Require SOC 2 or equivalent certification; include breach notification clause | Legal/Compliance | Open |

### Risk Heat Map Representation

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 500 420">
\<style\>
.axis{stroke:#333;stroke-width:1.5;}
.lbl{font-family:sans-serif;font-size:12px;fill:#1a1a1a;}
.t{font-family:sans-serif;font-size:14px;fill:#1a1a1a;font-weight:bold;}
.c1{fill:#c8e6c9;} .c2{fill:#dcedc8;} .c3{fill:#fff9c4;} .c4{fill:#ffe0b2;} .c5{fill:#ffcdd2;}
.pt{font-family:sans-serif;font-size:11px;fill:#1a1a1a;font-weight:bold;}
\</style\>
<text x="90" y="20" class="t">Risk Likelihood x Impact Heat Map (svg_diagram)</text>
<rect x="60" y="40" width="60" height="60" class="c1" /><rect x="120" y="40" width="60" height="60" class="c1" /><rect x="180" y="40" width="60" height="60" class="c2" /><rect x="240" y="40" width="60" height="60" class="c3" /><rect x="300" y="40" width="60" height="60" class="c4" />
<rect x="60" y="100" width="60" height="60" class="c1" /><rect x="120" y="100" width="60" height="60" class="c2" /><rect x="180" y="100" width="60" height="60" class="c3" /><rect x="240" y="100" width="60" height="60" class="c4" /><rect x="300" y="100" width="60" height="60" class="c5" />
<rect x="60" y="160" width="60" height="60" class="c2" /><rect x="120" y="160" width="60" height="60" class="c3" /><rect x="180" y="160" width="60" height="60" class="c4" /><rect x="240" y="160" width="60" height="60" class="c5" /><rect x="300" y="160" width="60" height="60" class="c5" />
<rect x="60" y="220" width="60" height="60" class="c3" /><rect x="120" y="220" width="60" height="60" class="c4" /><rect x="180" y="220" width="60" height="60" class="c5" /><rect x="240" y="220" width="60" height="60" class="c5" /><rect x="300" y="220" width="60" height="60" class="c5" />
<rect x="60" y="280" width="60" height="60" class="c4" /><rect x="120" y="280" width="60" height="60" class="c5" /><rect x="180" y="280" width="60" height="60" class="c5" /><rect x="240" y="280" width="60" height="60" class="c5" /><rect x="300" y="280" width="60" height="60" class="c5" />
<text x="85" y="315" class="pt">R-004</text>
<text x="145" y="255" class="pt">R-002</text>
<text x="205" y="195" class="pt">R-003</text>
<text x="85" y="135" class="pt">R-001</text>
<text x="85" y="135" class="pt" dy="14" />
<text x="325" y="135" class="pt">R-005</text>
<text x="20" y="315" class="lbl">Likelihood 1</text>
<text x="20" y="255" class="lbl">2</text>
<text x="20" y="195" class="lbl">3</text>
<text x="20" y="135" class="lbl">4</text>
<text x="20" y="75" class="lbl">5</text>
<text x="80" y="360" class="lbl">Impact 1</text>
<text x="140" y="360" class="lbl">2</text>
<text x="200" y="360" class="lbl">3</text>
<text x="260" y="360" class="lbl">4</text>
<text x="320" y="360" class="lbl">5</text>
</svg>

### Risk Register Maintenance Workflow

```mermaid
flowchart TD
    A[Risk Identified During Analysis or Implementation] --> B[Log: Description, Category, Affected Option]
    B --> C[Assess Likelihood and Impact]
    C --> D[Calculate Risk Score]
    D --> E{Score Above Escalation Threshold?}
    E -->|Yes| F[Assign Owner + Define Mitigation Strategy]
    E -->|No| G[Assign Owner + Monitor at Standard Review Cycle]
    F --> H[Implement Mitigation]
    H --> I{Mitigation Effective?}
    I -->|Yes| J[Update Status: Mitigated]
    I -->|No| K[Reassess Score / Escalate]
    K --> F
    G --> L[Review Date Reached]
    L --> C
    J --> M[Retain in Register Through Implementation Phase]
```

### Integration with Other Capstone Deliverables

The risk register directly supplies the "Sensitivity and Risk Assessment" section of the Executive Briefing and Recommendation Memo, and its highest-scored open risks should be explicitly cross-referenced in the Make-or-Buy Decision Checklist's quality/risk section. Where a risk's financial impact can be reasonably quantified (e.g., R-002's labor escalation risk), it should also appear as a variable in the Cost Breakdown Structure's sensitivity testing rather than existing only as a qualitative register entry — the two artifacts are complementary, not redundant.

### Common Pitfalls

- **Vague risk statements** — "vendor risk" as an entry is not actionable; a specific, single-event description (as in the template examples) is required to assign meaningful likelihood and impact scores.
- **Static registers** — treating the register as a one-time deliverable produced for the executive briefing rather than a document actively maintained through implementation, when many sourcing risks (vendor performance, integration issues) only become observable after go-live.
- **Ignoring risk interdependencies** — scoring risks independently when two risks may be correlated (e.g., vendor financial distress and service-level failure often co-occur), which can understate combined exposure.
- **No contingency plan for accepted risks** — marking a risk "Accepted" without a documented fallback response if it later materializes, leaving the organization unprepared despite having formally acknowledged the exposure.

**Conclusion**

The risk register makes explicit what a purely financial TCO comparison tends to obscure: that both make and buy options carry forward-looking uncertainty beyond their modeled cost figures. A decision informed by a well-maintained risk register is not necessarily the lowest-risk option, but it is one made with full visibility into the risks being accepted, mitigated, or transferred.

**Related Topics**

- Assumption Log Template and Data Quality Standards
- Sensitivity and Scenario Analysis Techniques for Capital Decisions
- Vendor Due Diligence and Financial Stability Assessment
- Business Continuity Planning for Outsourced Functions
- Make or Buy Decision Checklist
- Executive Briefing and Recommendation Memo Construction