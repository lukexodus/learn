## Statistical Process Control and Capability Analysis


### Overview

Statistical Process Control (SPC) is the application of statistical methods to monitor and control a manufacturing process in real time, distinguishing routine process variation from variation signaling an actionable, assignable cause. Process capability analysis quantifies whether a process, once shown to be statistically stable, is actually capable of consistently producing output within specification limits. Together they form the quantitative backbone referenced throughout this chapter — the Control Plan's `controlMethod: SPC` designation (covered under FMEA and Control Plans), the initial process capability studies required in PPAP submissions (covered under APQP/PPAP), and the PPM metrics driving supplier scorecards (covered under Supplier Quality Scorecards) all depend on SPC and capability analysis as their underlying statistical methodology.

### Common Cause vs. Special Cause Variation

**Key Points**

- SPC's foundational distinction is between **common cause variation** — the inherent, expected variation present in any process due to its normal combination of materials, methods, equipment, and environment — and **special cause variation** — variation arising from a specific, identifiable, assignable event (a tool wearing out of tolerance, a material lot change, an operator error, an equipment malfunction) that is not part of the process's normal behavior.
- A process exhibiting only common cause variation is described as being **in statistical control** — predictable within its natural variation range, even if that range does not necessarily satisfy the specification limits (a distinct question addressed by capability analysis below). A process exhibiting special cause variation is **out of control**, and the objective is to identify and eliminate the assignable cause, not to adjust the process based on a single out-of-control point as though it reflected normal behavior.
- Reacting to common cause variation as though each individual point were special cause (a practice sometimes called "tampering" or over-adjustment) is a recognized SPC pitfall — it introduces additional variation into the process by prompting unnecessary adjustments, typically making overall process performance worse rather than better.

### Control Charts

Control charts are the primary SPC tool, plotting a process characteristic over time against statistically derived control limits, distinguishing chart types by data type:

| Chart Type | Data Type | Common Use |
| --- | --- | --- |
| **X-bar and R chart** | Variable (continuous) data, subgroups | Monitoring a continuous characteristic's mean (X-bar) and range (R) across small subgroups |
| **X-bar and S chart** | Variable data, larger subgroups | Similar to X-bar/R but using standard deviation, preferred for larger subgroup sizes |
| **Individuals and Moving Range (I-MR) chart** | Variable data, single measurements | Used when subgrouping isn't practical (e.g., low-volume production, destructive testing) |
| **p-chart** | Attribute data (proportion defective) | Monitoring the fraction of nonconforming units in variable-size samples |
| **np-chart** | Attribute data (count defective) | Monitoring the count of nonconforming units in fixed-size samples |
| **c-chart / u-chart** | Attribute data (defect counts) | Monitoring the number of defects (c-chart, fixed sample size) or defects per unit (u-chart, variable sample size) |

```mermaid
flowchart TD
    A[Process Data Collected per Sampling Plan] --> B{Data Type}
    B -->|Variable/Continuous| C[X-bar/R, X-bar/S, or I-MR Chart]
    B -->|Attribute/Count| D[p, np, c, or u Chart]
    C --> E[Plot Against Control Limits: typically Mean plus-minus 3 sigma]
    D --> E
    E --> F{Point Outside Control Limits or Pattern Rule Violated?}
    F -->|No| G[Process In Control - Common Cause Variation Only]
    F -->|Yes| H[Special Cause Signal - Investigate Assignable Cause]
    H --> I[Identify and Eliminate Root Cause]
    I --> J[Verify Process Returns to Stable State]
    J --> G
    G --> K{Process Also Meets Specification Limits?}
    K -->|Assess via Capability Analysis| L[Cp/Cpk or Pp/Ppk Study]
```

**Key Points**

- Control limits are statistically derived from the process's own observed variation (typically ±3 standard deviations from the process mean), and are fundamentally different from specification limits, which are externally imposed customer/design requirements — a process can be perfectly in statistical control (predictable, common-cause-only variation) while still producing output that falls outside specification limits, if the process's natural variation is simply too wide relative to the tolerance band. This distinction is the precise reason capability analysis exists as a separate discipline from control charting.
- Out-of-control signals are detected not only by points falling outside the calculated control limits but also by pattern-based rules (commonly referenced as Western Electric or Nelson rules) — such as runs of consecutive points on one side of the centerline, trending sequences, or unusual patterns of variation — which can indicate an emerging special cause before any single point actually crosses a control limit.

### Process Capability Indices

Capability indices quantify how well a process's natural variation fits within the specification tolerance band:

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\left(\frac{USL - \bar{X}}{3\sigma}, \frac{\bar{X} - LSL}{3\sigma}\right)$$

Where $USL$ and $LSL$ are the upper and lower specification limits, $\bar{X}$ is the process mean, and $\sigma$ is the process standard deviation.

**Key Points**

- $C_p$ measures potential capability — how well the specification width compares to the process spread — **assuming the process is perfectly centered** on the target; it does not account for whether the process mean is actually centered within the tolerance band.
- $C_{pk}$ measures actual capability, accounting for process centering by taking the minimum of the distance from the mean to each specification limit — a process can have a high $C_p$ (narrow spread relative to tolerance) but a much lower $C_{pk}$ if the process mean is shifted off-center toward one specification limit, since $C_{pk}$ will always be less than or equal to $C_p$, with equality only when the process is perfectly centered.
- **Pp and Ppk** are the corresponding *performance* indices, calculated using the overall (long-term) standard deviation rather than the within-subgroup (short-term) standard deviation used for Cp/Cpk — Pp/Ppk therefore reflect actual observed performance including any process shifts and drift over the study period, while Cp/Cpk reflect the process's inherent short-term capability if it remained perfectly stable. The initial process capability study referenced in PPAP submissions (covered earlier in this chapter) is commonly a preliminary Ppk-type study, given the limited production run available at that stage, before sufficient long-term data exists for full ongoing capability tracking.

### Interpreting Capability Values

| Index Value | Common Interpretation |
| --- | --- |
| $C_{pk} < 1.0$ | Process not capable — will produce a meaningful rate of out-of-specification output even if in statistical control |
| $C_{pk} = 1.0$ | Marginally capable — process spread just fits the tolerance, essentially no margin |
| $1.0 \leq C_{pk} < 1.33$ | Capable but with limited margin — commonly flagged for improvement, especially for special/key characteristics |
| $C_{pk} \geq 1.33$ | Generally considered adequately capable for many standard applications |
| $C_{pk} \geq 1.67$ or higher | Often required for safety-critical or special/key characteristics in aerospace/automotive programs |

**[Unverified]** Specific minimum Cpk/Ppk thresholds required for a given characteristic vary by industry, program, and whether the characteristic is designated special/key — the values above represent commonly cited general benchmarks rather than a universal requirement; the actual threshold applicable to any specific special characteristic should be confirmed against the customer-specific requirements already referenced under the QMS Standards and quality flow-down items earlier in this chapter, rather than assumed from a generic table.

### Data Model for SPC/Capability-Aware Supply Chain Systems

```typescript
interface SpcMonitoringPlan {
  planId: string;
  characteristicId: string; // links to ControlPlanLine characteristic
  chartType: 'XBAR_R' | 'XBAR_S' | 'INDIVIDUALS_MOVING_RANGE' | 'P_CHART' | 'NP_CHART' | 'C_CHART' | 'U_CHART';
  subgroupSize?: number;
  samplingFrequency: string;
  upperControlLimit: number;
  lowerControlLimit: number;
  centerline: number;
}

interface SpcDataPoint {
  pointId: string;
  spcMonitoringPlanId: string;
  timestamp: string;
  subgroupValues?: number[];
  calculatedMean?: number;
  calculatedRange?: number;
  withinControlLimits: boolean;
  patternRuleViolation?: string; // e.g., 'seven consecutive points above centerline'
}

interface OutOfControlInvestigation {
  investigationId: string;
  triggeringDataPointId: string;
  assignableCauseIdentified?: string;
  correctiveActionTaken?: string;
  processReturnedToControlDate?: string;
  linkedFmeaEntryId?: string; // connects to FMEA/Control Plan revision, if the root cause reveals a new failure mode
}

interface CapabilityStudy {
  studyId: string;
  characteristicId: string;
  studyType: 'PRELIMINARY_PPK' | 'ONGOING_CPK';
  sampleSize: number;
  processMean: number;
  processStandardDeviation: number;
  upperSpecLimit: number;
  lowerSpecLimit: number;
  cpValue?: number;
  cpkValue?: number;
  ppValue?: number;
  ppkValue?: number;
  meetsMinimumThreshold: boolean;
  minimumThresholdRequired: number;
  studyDate: string;
}
```

### Integration With Control Plans and PPAP

**Key Points**

- The `controlMethod: SPC` designation on a `ControlPlanLine` (established under FMEA and Control Plans earlier in this chapter) is the direct trigger for creating a corresponding `SpcMonitoringPlan` — special/key characteristics designated for SPC control require an active, ongoing control chart, not merely a one-time capability study at qualification.
- An `OutOfControlInvestigation`'s identified assignable cause frequently surfaces a failure mode not previously captured in the PFMEA (covered earlier in this chapter) — closing this loop by linking the investigation back to a new or revised FMEA entry ensures the risk analysis stays current with actual observed process behavior, consistent with the "living document" principle already established for FMEA and Control Plans.
- A capability study's outcome (`meetsMinimumThreshold: false`) for a characteristic tied to an active production part represents exactly the kind of severity-independent signal that should escalate directly, bypassing routine scorecard cycles, per the `SeverityIndependentEscalation` pattern already established under Supplier Quality Scorecards earlier in this chapter — a documented capability shortfall on a special characteristic is a structural risk regardless of whether recent shipped lots happened to pass incoming inspection by chance.

### Practical Example

A Tier 1 supplier monitors a critical bore-diameter characteristic on a machined component, previously flagged as a special characteristic in the PFMEA and Control Plan covered earlier in this chapter:

1. `SpcMonitoringPlan` established with an X-bar/R chart, subgroup size of 5, sampled every 30 minutes during production, with control limits calculated from an initial 25-subgroup baseline study.
2. Ongoing `SpcDataPoint` entries remain within control limits for several weeks, confirming the process is in statistical control — routine common-cause variation only, no special-cause signals.
3. A pattern rule violation is detected: seven consecutive subgroup means trending upward, though still technically within the calculated control limits — `patternRuleViolation` flagged, triggering investigation before any point actually breaches a control limit.
4. `OutOfControlInvestigation` traces the trend to gradual tool wear; corrective action (tool replacement per a revised preventive maintenance interval) is implemented, and the process is verified to return to stable, centered behavior.
5. The tool-wear-driven drift pattern was not previously captured as a distinct failure mode in the existing PFMEA — `linkedFmeaEntryId` connects this investigation to a new FMEA entry documenting gradual tool wear as a cause, with a revised preventive maintenance control added to the Control Plan, closing the loop between real-time SPC monitoring and the risk-analysis documents covered earlier in this chapter. A subsequent `CapabilityStudy` confirms Cpk remains above the customer-specified minimum threshold for this special characteristic following the corrective action.

### Next Steps

- **Western Electric and Nelson Rules for Control Chart Pattern Detection**
- **Subgroup Size and Sampling Frequency Selection for Different Process Types**
- **Short-Term vs Long-Term Variation: Reconciling Cpk and Ppk Study Design**
- **Measurement Systems Analysis (Gage R&R) as a Prerequisite for Valid SPC Data**
- **Automated SPC Software Integration with Manufacturing Execution Systems (MES)**
- **Preventive Maintenance Program Design Informed by SPC Drift Patterns**