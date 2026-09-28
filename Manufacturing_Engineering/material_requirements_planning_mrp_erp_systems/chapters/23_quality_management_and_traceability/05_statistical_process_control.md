## Statistical Process Control


### Overview

Statistical Process Control (SPC) is a methodology for monitoring and controlling a process through statistical analysis of process output, distinguishing between normal (common cause) variation inherent to a stable process and abnormal (special cause) variation signaling a problem requiring investigation. Within ERP Quality Management, SPC transforms inspection data from individual lot accept/reject decisions into continuous process health monitoring, enabling detection and correction of process drift before defective product is produced.

### Core Statistical Foundation

**Common Cause vs. Special Cause Variation**

| Variation Type | Description | Response |
| --- | --- | --- |
| Common Cause | Natural, inherent variation from many small, random sources; process is "in control" | No individual reaction needed; requires process redesign to reduce |
| Special Cause | Assignable, identifiable source (tool wear, material change, operator error, equipment malfunction); process is "out of control" | Investigate and eliminate the specific cause |

This distinction, foundational to SPC theory (originating with Walter Shewhart), prevents two costly errors: reacting to normal random variation as if it were a real problem (tampering, which increases variation), and failing to react to a genuine special cause because it falls within a wide, poorly-monitored tolerance band.

**Process Capability**

Before SPC monitoring is meaningful, process capability establishes whether the process is inherently able to meet specification limits:

$$C_p = \frac{USL - LSL}{6\sigma}$$



$$C_{pk} = \min\left(\frac{USL - \bar{X}}{3\sigma}, \frac{\bar{X} - LSL}{3\sigma}\right)$$

Where $USL$/$LSL$ are upper/lower specification limits, $\bar{X}$ is the process mean, and $\sigma$ is the process standard deviation. $C_p$ measures potential capability (spread only); $C_{pk}$ accounts for process centering. A $C_{pk} \geq 1.33$ is a commonly cited industry benchmark for an adequately capable process, though required thresholds vary by industry and risk classification.

[Inference] Specific $C_{pk}$ acceptance thresholds (1.33, 1.67, etc.) are customary industry conventions rather than universal statistical requirements; actual required values are typically set by customer specification, industry standard (e.g., automotive core tools), or internal quality policy.

### Control Chart Types

Control charts are the primary visual/statistical tool of SPC, distinguishing chart selection by data type (variable/continuous vs. attribute/discrete) and subgroup structure.

```mermaid
flowchart TD
    A[Data Type] --> B{Variable / Continuous?}
    B -->|Yes| C{Subgroup Size}
    C -->|n = 1| D[Individuals-Moving Range - I-MR]
    C -->|n = 2-10| E[X-bar / R Chart]
    C -->|n greater than 10| F[X-bar / S Chart]
    B -->|No, Attribute/Discrete| G{Defect or Defective?}
    G -->|Count of Defectives, fixed n| H[np Chart]
    G -->|Proportion Defective, variable n| I[p Chart]
    G -->|Count of Defects per unit, fixed n| J[c Chart]
    G -->|Defects per unit, variable n| K[u Chart]
```

**X-bar and R Chart (Variables Data)**

Most common SPC chart pair — monitors process mean ($\bar{X}$) and variability (Range, $R$) using subgroups.

$$\text{Centerline}_{\bar{X}} = \bar{\bar{X}}, \quad UCL_{\bar{X}} = \bar{\bar{X}} + A_2\bar{R}, \quad LCL_{\bar{X}} = \bar{\bar{X}} - A_2\bar{R}$$



$$\text{Centerline}_R = \bar{R}, \quad UCL_R = D_4\bar{R}, \quad LCL_R = D_3\bar{R}$$

Where $A_2$, $D_3$, $D_4$ are standard control chart constants that vary by subgroup size $n$ (commonly tabulated in SPC reference tables).

**Individuals-Moving Range (I-MR) Chart**

Used when subgrouping is impractical (e.g., one measurement per batch, destructive testing, low-volume production).

$$UCL_I = \bar{X} + 2.66\overline{MR}, \quad LCL_I = \bar{X} - 2.66\overline{MR}$$

**p Chart (Proportion Defective)**

Attribute chart for the fraction of defective units when sample size varies:

$$\bar{p} = \frac{\sum \text{defectives}}{\sum n}, \quad UCL_p = \bar{p} + 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}$$

**c Chart (Count of Defects)**

Attribute chart for the count of defects per unit when the opportunity for defects is constant (fixed inspection unit size):

$$\bar{c} = \frac{\sum \text{defects}}{\text{number of samples}}, \quad UCL_c = \bar{c} + 3\sqrt{\bar{c}}$$

### Out-of-Control Detection Rules

Beyond simple UCL/LCL breaches, standard rule sets (commonly referenced as Western Electric Rules or Nelson Rules) detect non-random patterns indicating special cause variation even when all points fall within control limits:

**Common Rule Set (Western Electric / Nelson Rules — representative subset)**

1. One point beyond 3σ (outside UCL/LCL)
2. Nine consecutive points on the same side of the centerline
3. Six consecutive points steadily increasing or decreasing (trend)
4. Two of three consecutive points beyond 2σ on the same side
5. Fourteen consecutive points alternating up and down
6. Fifteen consecutive points within 1σ of the centerline (indicating reduced variation, potentially a measurement or stratification issue)

[Inference] The exact numbered rule sets and their sequence vary somewhat between the original Western Electric Rules (1956) and the later Nelson Rules (1984); different SPC software packages may implement a subset or variant of these rules, so the specific rule numbering referenced in any given system should be confirmed against that system's documentation.

```mermaid
flowchart TD
    A[Data Point Plotted] --> B{Beyond 3-sigma?}
    B -->|Yes| C[Out of Control - Investigate]
    B -->|No| D{Run/Trend Rule Triggered?}
    D -->|Yes| C
    D -->|No| E[Process In Control - Continue Monitoring]
```

### SPC Within ERP Quality Management Architecture

```mermaid
flowchart TD
    A[Inspection Characteristic Flagged SPC-Relevant] --> B[Results Recorded at Inspection]
    B --> C[SPC Engine: Subgroup Formation]
    C --> D[Control Limit Calculation]
    D --> E[Chart Plotting and Rule Evaluation]
    E --> F{Out of Control Signal?}
    F -->|Yes| G[Alert Generated]
    G --> H[Quality Notification Created]
    F -->|No| I[Continue Monitoring]
    D --> J[Control Limits Periodically Recalculated]
```

**Configuration Elements in ERP SPC Modules**

- **SPC-relevant characteristic flag**: Set at the inspection characteristic level (within the inspection plan), determining which measured data feeds control charts
- **Subgroup formation rules**: How individual measurements are grouped (by time interval, by inspection lot, by shift) into rational subgroups
- **Control limit calculation method**: Whether limits are calculated from historical baseline data, fixed/specified limits, or recalculated on a rolling basis
- **Out-of-control action triggers**: Automatic notification/alert generation when rule violations occur, often creating a quality notification for investigation

**Example**

An injection molding operation monitors part wall thickness via X-bar/R chart, with subgroups of n=5 parts sampled every 2 hours at Operation 0020. Control limits were established from 25 baseline subgroups during process qualification: $\bar{\bar{X}} = 2.50mm$, $\bar{R} = 0.08mm$. Using $A_2 = 0.577$ for n=5: $UCL_{\bar{X}} = 2.50 + (0.577 \times 0.08) = 2.546mm$. During routine monitoring, 7 consecutive subgroup means fall below the centerline — triggering the "9 consecutive points one side" rule (approaching threshold) and prompting investigation, which identifies a gradual mold temperature drift as the special cause, corrected before any subgroup approaches the specification limit itself.

### SPC vs. Lot Acceptance Sampling — Key Distinction

| Aspect | SPC (Control Charts) | Acceptance Sampling (AQL-based) |
| --- | --- | --- |
| Question Answered | Is the process stable and predictable? | Should this specific lot be accepted or rejected? |
| Focus | Process behavior over time | Individual lot disposition |
| Action on Signal | Investigate and correct process cause | Accept, reject, or sort the lot |
| Data Requirement | Time-ordered subgroup data | Single-point-in-time sample from a lot |
| Preventive Value | High — detects drift before defects occur | Low — detects defects after they exist |

SPC and acceptance sampling are complementary, not substitutes: a process can be statistically "in control" while still producing output outside specification (if $C_{pk}$ is inadequate), and a lot can pass acceptance sampling while the underlying process is trending toward an out-of-control state.

### Integration with CAPA and Traceability

Out-of-control signals are a common trigger for quality notifications and, where recurring or systemic, formal CAPA investigation. SPC data also supports:

- **Process qualification and re-qualification**: Establishing and periodically re-validating control limits, particularly after equipment maintenance, tooling changes, or material source changes
- **Supplier process monitoring**: Some organizations require key suppliers to submit SPC data for critical characteristics as part of ongoing supplier quality agreements
- **Regulatory documentation**: In regulated industries, SPC records often form part of the objective evidence required for process validation (e.g., IQ/OQ/PQ documentation in medical device/pharma contexts)

### Common ERP/SPC Software Implementations

- **SAP QM**: SPC functionality integrated with inspection characteristics, control chart evaluation, and QM information system reporting
- **Oracle Fusion Quality Management**: Statistical process control integrated with Quality Inspection and Manufacturing Cloud
- **Dedicated SPC software**: InfinityQS, Minitab (widely used for offline statistical analysis and capability studies), QI Macros (Excel-based), Zontec — often integrated to core ERP/MES for real-time shop-floor data collection

[Inference] Specific module names, real-time charting capabilities, and integration architecture vary considerably between native ERP SPC modules (often more limited) and dedicated SPC/MES platforms (typically more full-featured for real-time process monitoring); current vendor documentation should be consulted for capability comparison relevant to a specific implementation.

### Common Implementation Pitfalls

- Flagging characteristics as SPC-relevant without establishing valid baseline control limits from a stable, qualified process (limits calculated from an already out-of-control process are meaningless)
- Confusing specification limits (customer/design requirement) with control limits (statistically derived from actual process performance) — these serve different purposes and are frequently mislabeled
- Reacting to every individual point near the control limit as a special cause ("tampering"), which paradoxically increases process variation
- Failing to periodically recalculate/re-baseline control limits after legitimate process changes (new tooling, material, equipment)
- Treating SPC purely as a compliance/documentation exercise rather than an active process improvement tool feeding CAPA

### Related Topics

- Quality Planning, Inspection Plans, and Sampling
- Incoming, In Process, and Final Inspection
- Nonconformance and Corrective and Preventive Action
- Process Capability Studies ($C_p$/$C_{pk}$)
- Failure Mode and Effects Analysis (FMEA)
- Measurement System Analysis (Gage R&R)
- Manufacturing Execution Systems (MES) Integration for Real-Time SPC