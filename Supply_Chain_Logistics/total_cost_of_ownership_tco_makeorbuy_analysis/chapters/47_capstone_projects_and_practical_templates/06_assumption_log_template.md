## Assumption Log Template

### Purpose

An assumption log is the audit trail that separates verified fact from estimated or inferred input in a Total Cost of Ownership (TCO) or make-or-buy model. Every financial model rests on inputs of varying certainty — some are contractually fixed (e.g., a quoted vendor price), others are forecasts (e.g., a five-year labor escalation rate), and others are best-guess placeholders pending better data. Without a structured log, these categories blur together, and a reviewer (or the model's own author, months later) cannot tell which numbers to trust, which to challenge, and which to update first when new information arrives.

**Key Points**

- The assumption log exists to make uncertainty visible and traceable, not to eliminate it.
- Every assumption that materially affects the model's conclusion must be logged, sourced, dated, and owned.
- The log is a living document: it should be revisited at defined checkpoints, not written once and archived.

### Core Fields of the Template

A functional assumption log requires, at minimum, the following fields for each entry:

| Field | Description |
| --- | --- |
| ID | Unique identifier (e.g., A-001) for cross-referencing in the model and memo |
| Assumption Statement | A precise, single-fact statement (avoid compound assumptions) |
| Category | Cost category or model area affected (e.g., labor, capital, escalation rate) |
| Value/Range Used | The specific figure or range applied in the model |
| Source | Origin of the figure (vendor quote, internal HR data, industry benchmark, expert judgment) |
| Confidence Level | Verified / Estimated / Inferred / Speculative |
| Date Recorded | When the assumption was entered or last confirmed |
| Owner | Person responsible for validating or updating the assumption |
| Materiality | Whether the assumption meaningfully affects the model outcome (High/Medium/Low) |
| Sensitivity Tested? | Whether this assumption was included in sensitivity/scenario analysis |
| Review Date | Next scheduled date to revisit or reconfirm |

### Confidence Level Taxonomy

Distinguishing confidence levels precisely is the single most important discipline in maintaining a credible assumption log, since it is what allows a reader to calibrate how much weight to place on the conclusion.

- **Verified** — Confirmed by a primary, current source (a signed contract, an executed invoice, a current published rate card). Carries the lowest risk of model error.
- **Estimated** — Derived through a defensible calculation or extrapolation from verified data (e.g., historical cost trend extended forward). Reasonable but not guaranteed.
- **Inferred** — Based on indirect evidence or analogy (e.g., "similar organizations report X," applied to this context without direct confirmation).
- **Speculative** — A placeholder judgment used because no better data exists yet; flagged explicitly for follow-up before the model is finalized.

[Inference] Models presented to executive stakeholders should generally disclose the proportion of high-materiality assumptions falling into the "Inferred" or "Speculative" categories, since a recommendation resting heavily on unverified inputs in high-impact areas warrants more cautious framing in the accompanying executive briefing, even when the calculated result appears decisive.

### Example Log Entries

**Example**

| ID | Assumption Statement | Category | Value Used | Source | Confidence | Materiality | Sensitivity Tested? |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A-001 | Vendor annual price escalation cap per contract terms | Buy/Operating Cost | 4.0% | Signed vendor contract, Section 7.2 | Verified | High | Yes |
| A-002 | Internal labor cost escalation (loaded rate) | Make/Labor | 3.5%/yr | HR compensation planning guidance, FY26 | Estimated | High | Yes |
| A-003 | Facility maintenance cost avoidance if outsourced | Make/Operating Cost | $45,000/yr | Facilities team estimate, no formal quote obtained | Inferred | Medium | Yes |
| A-004 | Residual value of in-house equipment at Year 5 | Make/Disposal | $20,000 | Analyst judgment; no depreciation schedule available | Speculative | Low | No |
| A-005 | Discount rate applied to all cash flows | Financial Methodology | 8.0% | Corporate finance-provided WACC, Q3 2026 | Verified | High | Yes |

Note that A-004, flagged Speculative with Low materiality, is an acceptable inclusion in a finalized model precisely because its low materiality means it does not require further validation before the recommendation can proceed — the log makes this judgment explicit and defensible rather than silently embedding a guess.

### Maintenance Workflow

An assumption log is only as useful as its update discipline. The following workflow should govern how entries move through their lifecycle:

```mermaid
flowchart TD
    A[New Assumption Identified During Model Build] --> B[Log Entry Created: Statement, Source, Confidence]
    B --> C{Materiality Assessed}
    C -->|High| D[Assign Owner + Set Near-Term Review Date]
    C -->|Medium/Low| E[Assign Owner + Set Standard Review Cycle]
    D --> F{Included in Sensitivity Analysis?}
    F -->|No| G[Flag for Sensitivity Testing Before Finalization]
    F -->|Yes| H[Proceed]
    E --> H
    G --> H
    H --> I[Model Finalized with Log Attached as Appendix]
    I --> J[Review Date Reached]
    J --> K{Assumption Still Valid?}
    K -->|Yes| L[Update Date Recorded, Retain Value]
    K -->|No| M[Update Value, Re-run Affected Model Sections]
    M --> I
```

### Integration with the TCO Analysis Checklist and Executive Briefing

The assumption log is not a standalone artifact — it is directly referenced by two other capstone deliverables. The TCO Analysis Checklist's data quality section requires confirmation that every material assumption is logged and sourced. The Executive Briefing and Recommendation Memo's scope and assumptions section should summarize only the highest-materiality entries from the full log (typically the top five to ten), while the full log itself is retained as a supporting appendix rather than presented in the memo body — the executive reader needs to know that rigor exists, not read the full ledger.

### Common Pitfalls

- **Compound assumptions** — logging "labor costs and vendor prices will both rise moderately" as a single entry, which makes it impossible to test or update either variable independently.
- **Undated entries** — an assumption with no recorded date cannot be evaluated for staleness, which is especially problematic for volatile inputs like commodity prices or vendor quotes.
- **No owner assigned** — an assumption with no accountable owner tends to remain unreviewed indefinitely, even past its intended review date.
- **Confusing "Estimated" with "Verified"** — presenting an extrapolated or benchmarked figure with the same confidence framing as a contractually fixed one overstates the model's certainty to its reader.

**Conclusion**

The assumption log converts a model's hidden uncertainty into a visible, auditable structure. Its value is realized not at the moment it is written, but at the moment someone — a peer reviewer, an executive, or the analyst's future self — needs to know exactly how much weight a given number in the model can bear.

**Related Topics**

- Data Quality and Source Verification Standards for Financial Models
- Sensitivity and Scenario Analysis Techniques for Capital Decisions
- TCO Analysis Checklist
- Executive Briefing and Recommendation Memo Construction
- Model Version Control and Audit Trail Practices
- Vendor Quote Validation and Currency Standards