## Supplier Quality Scorecards and Rating Systems


### Overview

Supplier quality scorecards and rating systems aggregate a supplier's ongoing performance data — defect rates, delivery performance, audit findings, corrective action responsiveness, and related metrics — into a structured, periodically-updated composite rating used to drive sourcing decisions, escalation, and supplier development. Where audits (covered earlier in this chapter) provide point-in-time, deep-dive assessments, scorecards provide the **continuous, aggregated signal** between audits — the operational instrument that answers "how is this supplier actually performing right now" rather than "how did this supplier perform during the last scheduled assessment." Architecturally, scorecards function as the quality-domain's own change-monitoring layer, structurally parallel to the regulatory change monitoring item covered earlier in this document: both continuously ingest incoming signal and surface it as prioritized, actionable status against a supplier or compliance record.

### Core Scorecard Dimensions

Most supplier scorecard frameworks aggregate performance across a common set of dimensions, typically weighted and combined into a composite score:

| Dimension | Typical Metrics | What It Signals |
| --- | --- | --- |
| **Quality** | Defect parts per million (PPM), first-pass yield, incoming-inspection reject rate, customer returns | Product conformance performance |
| **Delivery** | On-time delivery percentage, fill rate, lead time adherence | Supply continuity reliability |
| **Corrective action responsiveness** | Time to root-cause submission, time to corrective action closure, recurrence rate | Whether quality issues get genuinely resolved or merely acknowledged |
| **Cost/commercial** | Price competitiveness, cost-reduction contribution, warranty cost exposure | Commercial performance (often weighted lower or tracked separately from the quality-specific composite) |
| **Compliance/audit standing** | Open major nonconformities, certification status, audit finding trend | Structural/systemic risk, linking directly to the audit architecture covered earlier |

$$\text{Composite Score} = \sum_{i} w_i \times \text{DimensionScore}_i \quad \text{where} \sum_i w_i = 1$$

**Key Points**

- Dimension weightings are program- and industry-specific — a safety-critical aerospace or medical device program typically weights quality and compliance/audit standing more heavily than commercial dimensions, while a high-volume, lower-criticality consumer goods program may weight delivery and cost more heavily relative to quality, reflecting differing risk profiles across the sectors already distinguished under the QMS standards item earlier in this chapter.

### Defect Rate Metrics

**Parts Per Million (PPM)** is the standard normalized defect-rate metric, enabling comparison across suppliers with widely varying shipment volumes:

$$\text{PPM} = \frac{\text{Defective Units}}{\text{Total Units Shipped}} \times 1{,}000{,}000$$

**Key Points**

- PPM is typically tracked both as a rolling metric (e.g., trailing 12-month) and against a program-specific target ceiling — many automotive and aerospace programs set PPM targets in the low single digits or even sub-1 range for critical components, reflecting the safety/reliability expectations distinctive to those sectors.
- A single high-severity defect (particularly one linked to a safety or regulatory consequence, echoing the Severity rating concept from FMEA covered earlier in this chapter) may warrant escalation independent of its statistical impact on the aggregate PPM figure — a scorecard architecture that only reacts to composite-score threshold breaches, without a severity-independent escalation path for individual high-consequence events, risks under-reacting to rare but critical incidents that a purely statistical rolling metric would dilute.

### Rating Tiers and Consequence Structure

```mermaid
flowchart TD
    A[Ongoing Performance Data Ingested] --> B[Composite Score Calculated per Period]
    B --> C{Score Tier}
    C -->|Preferred/Strategic| D[Increased Sourcing Consideration, Reduced Audit Frequency]
    C -->|Approved/Standard| E[Continue Standard Sourcing Eligibility, Standard Audit Cadence]
    C -->|Conditional/Watch| F[Increased Monitoring, Development Plan Required]
    C -->|Probation/Restricted| G[Sourcing Freeze on New Business, Mandatory Improvement Plan]
    C -->|Disqualified| H[Removed from Approved Supplier List]
    F --> I{Improvement Plan Meets Milestones?}
    I -->|Yes| E
    I -->|No| G
    G --> J{Improvement Plan Meets Milestones?}
    J -->|Yes| F
    J -->|No| H
```

**Key Points**

- Rating tiers typically drive concrete sourcing consequences rather than functioning as a purely informational label — a supplier in a "probation" or "restricted" tier is commonly barred from receiving new business awards even while continuing to ship existing production, creating a forward-looking sourcing signal distinct from a stop-shipment action on current product.
- Movement between tiers is generally not purely automatic on a single period's score — many programs require sustained performance across multiple periods before a tier upgrade, while a single severe event (a safety-related field issue, a major third-party audit nonconformity) can trigger immediate tier downgrade regardless of the trailing composite score, mirroring the asymmetric urgency treatment already established for compliance change monitoring earlier in this document (a single sanctions match demanding immediate action versus a routine metric drift warranting scheduled review).

### Data Model for Scorecard Systems

```typescript
interface SupplierScorecard {
  scorecardId: string;
  supplierId: string;
  evaluationPeriod: string; // e.g., '2026-Q3', 'trailing-12-month'
  dimensionScores: DimensionScore[];
  compositeScore: number;
  ratingTier: 'PREFERRED' | 'APPROVED' | 'CONDITIONAL_WATCH' | 'PROBATION_RESTRICTED' | 'DISQUALIFIED';
  previousPeriodTier?: string;
  tierChangeReason?: string;
}

interface DimensionScore {
  dimension: 'QUALITY' | 'DELIVERY' | 'CORRECTIVE_ACTION_RESPONSIVENESS' |
             'COST_COMMERCIAL' | 'COMPLIANCE_AUDIT_STANDING';
  weight: number;
  rawMetrics: Record<string, number>; // e.g., { ppm: 42, onTimeDeliveryPercent: 97.5 }
  normalizedScore: number; // 0-100 or equivalent scale
}

interface PpmRecord {
  supplierId: string;
  period: string;
  unitsShipped: number;
  defectiveUnits: number;
  ppm: number;
  targetPpm: number;
  meetsTarget: boolean;
}

interface SeverityIndependentEscalation {
  escalationId: string;
  supplierId: string;
  triggeringEventType: 'SAFETY_RELATED_FIELD_ISSUE' | 'MAJOR_AUDIT_NONCONFORMITY' |
                        'REGULATORY_NONCOMPLIANCE' | 'RECALL_LINKED_DEFECT';
  bypassesNormalScoringCycle: boolean; // true - triggers immediate tier review regardless of composite score
  triggeredTierReviewDate: string;
}

interface SupplierDevelopmentPlan {
  planId: string;
  supplierId: string;
  triggeringScorecardId: string;
  improvementActions: {
    actionDescription: string;
    responsibleParty: string;
    targetDate: string;
    status: 'PLANNED' | 'IN_PROGRESS' | 'COMPLETE' | 'MISSED';
  }[];
  milestoneReviewDates: string[];
  planOutcome?: 'SUCCESSFUL_EXIT' | 'EXTENDED' | 'ESCALATED_TO_PROBATION';
}
```

### Integration With Audit and Corrective Action Data

**Key Points**

- Scorecards should not treat audit findings and corrective action data as a separate reporting stream from routine performance metrics — the `COMPLIANCE_AUDIT_STANDING` dimension directly consumes `AuditFinding` and `CorrectiveActionRequest` data from the audit architecture covered earlier in this chapter, meaning a supplier's scorecard should automatically reflect an open major nonconformity from a recent second-party audit without requiring separate manual data entry into the scorecard system.
- **[Inference]** Because corrective action responsiveness is itself a scored dimension, and because a for-cause audit (covered earlier in this chapter) is commonly triggered by a pattern of scorecard-visible nonconformity, the scorecard and audit systems form a feedback loop rather than a one-directional data flow: scorecard data can trigger a for-cause audit, and that audit's findings then feed back into the scorecard's compliance dimension for the following period — a supply chain platform's data architecture should model this bidirectionally rather than as two independently-updated systems that happen to reference the same supplier.

### Supplier Development vs. Disqualification Decision

**Key Points**

- Movement into a conditional or restricted tier typically triggers a formal **Supplier Development Plan** rather than immediate disqualification for most performance shortfalls — reflecting the practical reality that requalifying a replacement supplier (itself requiring the full PPAP/APQP cycle covered earlier in this chapter) carries substantial cost and lead time, making supplier improvement the generally preferred first response over disqualification wherever the underlying issue appears correctable.
- Disqualification is typically reserved for sustained failure to meet improvement milestones, a severe safety/regulatory event, or loss of required certification (e.g., third-party certification withdrawal, as covered under the audit item earlier in this chapter) — mirroring the "disengagement as last resort, not default response" principle already established for mHREDD supplier relationships earlier in this document, though the underlying rationale differs (cost/continuity pragmatism here, versus worker-impact mitigation there).

### Practical Example

A Tier 1 electronics manufacturer's supply chain platform processes a quarterly scorecard cycle for a connector supplier:

1. `PpmRecord` for the quarter shows 38 PPM against a target of 25 PPM — `meetsTarget: false`, contributing a below-target `QUALITY` dimension score.
2. `DELIVERY` dimension remains strong at 98.5% on-time performance; `COMPLIANCE_AUDIT_STANDING` reflects one still-open minor nonconformity from the prior quarter's second-party audit, automatically pulled from the linked `AuditFinding` record rather than separately re-entered.
3. Composite score calculation places the supplier at the boundary between `APPROVED` and `CONDITIONAL_WATCH`; given the PPM miss combined with the still-open audit finding, the supplier is moved to `CONDITIONAL_WATCH`, `tierChangeReason` documented referencing both contributing factors.
4. A `SupplierDevelopmentPlan` is generated, requiring the supplier to close the open audit nonconformity and submit a root-cause analysis for the PPM excursion within 60 days, with a milestone review scheduled before the next quarterly cycle.
5. Independently, a `SeverityIndependentEscalation` is separately triggered mid-quarter when a single field-returned unit is linked to a safety-relevant intermittent connection failure — this bypasses the normal quarterly scoring cycle entirely, triggering an immediate tier review regardless of the otherwise-favorable delivery performance, and prompting a for-cause audit per the audit architecture covered earlier in this chapter.

### Next Steps

- **PPM Target-Setting Methodology by Industry and Component Criticality**
- **Weighted Composite Scoring Model Design and Dimension Calibration**
- **Supplier Development Plan Structure and Milestone Governance**
- **Real-Time vs Periodic Scorecard Architecture: Streaming Metrics Integration**
- **Disqualification and Requalification Process Design**
- **Scorecard-to-Sourcing-Decision Integration in Procurement Systems**