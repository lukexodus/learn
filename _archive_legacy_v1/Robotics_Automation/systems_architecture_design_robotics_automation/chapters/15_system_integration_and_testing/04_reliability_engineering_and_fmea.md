## Reliability engineering and FMEA


### Overview

Reliability engineering is the discipline concerned with designing, predicting, and improving the probability that a system will perform its intended function without failure over a specified period and under specified conditions. Failure Mode and Effects Analysis (FMEA) is one of the most widely used structured methodologies within reliability engineering, providing a systematic approach to identifying potential failure modes, their causes, and their effects before they occur in the field.

### Core Reliability Metrics

| Metric | Definition | Typical Use |
| --- | --- | --- |
| MTBF (Mean Time Between Failures) | Average time between failures for a repairable system | Comparing reliability of repairable equipment (motors, drives, sensors) |
| MTTF (Mean Time To Failure) | Average time to failure for a non-repairable item | Components typically replaced rather than repaired (e.g., bearings, disposable filters) |
| MTTR (Mean Time To Repair) | Average time required to restore a failed system to operation | Maintenance planning, spare parts strategy |
| Availability | Proportion of time a system is operational and capable of performing its function | Overall system uptime assessment |
| Failure rate ($\lambda$) | Number of failures per unit time (often per hour) | Input to reliability calculations, often assumed constant during useful life |

#### Availability Calculation

$$Availability = \frac{MTBF}{MTBF + MTTR}$$

**Example**

A conveyor motor with an MTBF of 8,000 hours and an MTTR of 4 hours has an availability of $8000/(8000+4) = 99.95\%$. This calculation illustrates why reducing MTTR (faster diagnosis and repair) can meaningfully improve availability even without improving the underlying failure rate, since availability is a function of both failure frequency and repair duration.

### Reliability Function and Failure Rate

**Key Points**

- [Confirmed] The reliability function $R(t)$ represents the probability that a system survives without failure up to time $t$, and is related to the failure rate function through the exponential relationship commonly assumed during a component's useful-life period (the flat portion of the bathtub curve).

$$R(t) = e^{-\lambda t}$$

Where $\lambda$ is the constant failure rate during the useful-life period. [Confirmed] This exponential reliability model assumes a constant failure rate, which is a reasonable approximation during a component's useful-life period but does not hold during the infant-mortality or wear-out phases of the bathtub curve, where failure rate is not constant; the Weibull distribution is commonly used instead when failure rate varies over time, since it can model increasing, decreasing, or constant failure rate through its shape parameter.

#### Weibull Distribution for Non-Constant Failure Rates

$$R(t) = e^{-(t/\eta)^\beta}$$

Where $\eta$ is the scale parameter (characteristic life) and $\beta$ is the shape parameter. [Confirmed] A shape parameter $\beta < 1$ indicates a decreasing failure rate (consistent with infant mortality), $\beta = 1$ reduces to the constant-failure-rate exponential case, and $\beta > 1$ indicates an increasing failure rate (consistent with wear-out mechanisms).

### System Reliability: Series and Parallel Configurations

| Configuration | Reliability Formula | Characteristic |
| --- | --- | --- |
| Series (all components must function) | $R_{system} = R_1 \times R_2 \times \cdots \times R_n$ | System reliability is always lower than the least reliable component |
| Parallel (redundant, any one component functioning is sufficient) | $R_{system} = 1 - (1-R_1)(1-R_2)\cdots(1-R_n)$ | System reliability exceeds the reliability of any individual component |

**Example**

A safety system with three independent sensors, each with individual reliability $R = 0.95$, configured in a parallel (redundant, any-one-sufficient) voting arrangement has a system reliability of $1 - (1-0.95)^3 = 1 - 0.000125 = 0.999875$, substantially higher than any single sensor's reliability, illustrating the reliability benefit of redundancy—though [Inference] this simplified calculation assumes independent failure modes between the redundant sensors, and common-cause failures (a single event, such as a power supply failure, affecting all redundant channels simultaneously) would reduce the actual achieved reliability improvement below what the independence assumption predicts, which is why redundant safety system designs typically also address common-cause failure sources separately.

#### Series vs Parallel System Diagram

```mermaid
flowchart LR
    subgraph Series["Series Configuration"]
        S1[Component A] --> S2[Component B] --> S3[Component C]
    end
    subgraph Parallel["Parallel Configuration"]
        direction TB
        P1[Component A]
        P2[Component B]
        P3[Component C]
    end
```

### Failure Mode and Effects Analysis (FMEA)

**Key Points**

- [Confirmed] FMEA is a bottom-up, structured methodology that systematically identifies potential ways a system, subsystem, or component could fail (failure modes), the potential effects of each failure mode, and the potential causes, in order to prioritize design or process improvements before failures occur.
- FMEA is typically conducted as a cross-functional team exercise, since identifying comprehensive failure modes and their effects generally benefits from combined design, manufacturing, quality, and field service perspectives rather than a single discipline's viewpoint alone.

#### Types of FMEA

| Type | Focus | Example Application |
| --- | --- | --- |
| Design FMEA (DFMEA) | Potential failure modes arising from the product/system design itself | Analyzing a robotic gripper design for potential mechanical failure modes |
| Process FMEA (PFMEA) | Potential failure modes arising from the manufacturing/assembly process | Analyzing a PCB assembly process for potential solder joint defects |
| System FMEA | Failure modes at the overall system level, including interactions between subsystems | Analyzing an entire robotic work cell for failure modes spanning multiple integrated subsystems |

### FMEA Process Flow

```mermaid
flowchart TD
    A[Define system/process scope and boundaries] --> B[Identify functions of each component/step]
    B --> C[Identify potential failure modes<br/>for each function]
    C --> D[Identify potential effects<br/>of each failure mode]
    D --> E[Identify potential causes<br/>of each failure mode]
    E --> F[Rate Severity, Occurrence, Detection]
    F --> G[Calculate Risk Priority Number RPN]
    G --> H[Prioritize and define<br/>corrective actions]
    H --> I[Implement actions]
    I --> J[Re-evaluate RPN<br/>after mitigation]
```

### Risk Priority Number (RPN) Calculation

**Key Points**

- [Confirmed] Each identified failure mode is rated on three factors—Severity (S), Occurrence (O), and Detection (D)—typically using a 1-10 scale for each, where the specific scale definitions are commonly standardized within an organization or industry (e.g., AIAG-VDA FMEA handbook scales in the automotive industry).

$$RPN = Severity \times Occurrence \times Detection$$

| Factor | Scale Meaning (1-10) | Low End | High End |
| --- | --- | --- | --- |
| Severity | Seriousness of the failure's effect | No noticeable effect | Hazardous, safety/regulatory impact |
| Occurrence | Likelihood of the failure cause occurring | Very unlikely | Very high, near-certain |
| Detection | Likelihood of detecting the failure before it reaches the customer/next process | Almost certain to detect | Almost impossible to detect |

**Example**

A robotic weld cell's gripper failure mode "gripper jaw slips during transport" might be rated Severity = 7 (part drop could damage the part and cause line stoppage), Occurrence = 3 (infrequent but has occurred), Detection = 4 (part-presence sensor usually catches a dropped part before the next station), yielding $RPN = 7 \times 3 \times 4 = 84$. This RPN is then compared against other identified failure modes to prioritize which ones warrant corrective action first, typically starting with the highest RPN values or any failure mode with a high Severity rating regardless of RPN, since some rating frameworks treat high-severity failure modes (particularly safety-related ones) as requiring action regardless of their calculated RPN.

[Inference] Because RPN is a multiplicative combination of three independently rated factors, two failure modes with very different individual factor ratings can produce the same numerical RPN (e.g., $9 \times 2 \times 2 = 36$ versus $3 \times 3 \times 4 = 36$), which is a recognized limitation of using RPN alone as a prioritization tool, since these two scenarios likely warrant different corrective action approaches (the first driven by a rare but severe failure, the second by a moderate-severity failure that's harder to detect)—this is a documented critique in FMEA methodology literature, which has led some frameworks (such as the newer AIAG-VDA harmonized FMEA methodology) to supplement or replace RPN-based prioritization with action priority tables that consider the three factors' combinations more explicitly rather than relying solely on the multiplied score.

### FMEA Worksheet Structure (Example)

| Item/Function | Potential Failure Mode | Potential Effect | Severity | Potential Cause | Occurrence | Current Controls | Detection | RPN | Recommended Action |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Gripper - part retention | Jaw slips during transport | Part drop, line stoppage, potential damage | 7 | Insufficient grip force setting | 3 | Part-presence sensor after pick | 4 | 84 | Add force sensor feedback to gripper |
| Vision system - part location | Fails to detect part in low light | Missed pick, cycle fault | 5 | Ambient light variation | 4 | None currently | 6 | 120 | Add dedicated enclosure lighting |

### FMEA Integration with Design and Process Development

[Confirmed] FMEA is generally intended to be a living document, updated iteratively as the design or process matures and as field/production data becomes available, rather than a one-time exercise performed once and archived; corrective actions identified through FMEA are typically tracked to closure, and the RPN is recalculated after mitigation to confirm the corrective action achieved the intended risk reduction (typically through improved Occurrence or Detection ratings, or occasionally Severity if the failure's consequence itself was reduced through design change).

### Fault Tree Analysis (FTA) as a Complementary Method

- [Confirmed] Fault Tree Analysis is a top-down, deductive reliability analysis method that starts from a defined undesired top-level event (e.g., "robot cell causes injury") and works backward to identify the combinations of lower-level component failures or events that could cause it, using logic gates (AND, OR) to represent how failures combine.
- FTA and FMEA are generally considered complementary rather than competing methods: FMEA works bottom-up from component failure modes to system effects, while FTA works top-down from a defined system-level hazard to its contributing causes, and [Inference] using both methods together is sometimes recommended for safety-critical systems specifically because each method can reveal failure combinations or causal paths the other might not surface as directly, given their opposite analytical directions—though applying both is not universally required and the decision to use one, the other, or both depends on the specific industry standard, project risk level, and available analysis resources.

#### Fault Tree Structure (Conceptual)

```mermaid
flowchart TD
    Top["TOP EVENT:<br/>Robot contacts operator"]
    Top --> AND1{AND}
    AND1 --> G1["Operator enters<br/>hazard zone"]
    AND1 --> G2["Safety system<br/>fails to stop robot"]
    G2 --> OR1{OR}
    OR1 --> E1["Light curtain fails"]
    OR1 --> E2["Safety PLC logic fault"]
    OR1 --> E3["E-stop circuit fault"]
```

### Reliability-Centered Maintenance (RCM)

[Inference] Reliability-Centered Maintenance is a structured methodology, often building on FMEA outputs, for determining the most appropriate maintenance strategy (run-to-failure, scheduled preventive, condition-based/predictive) for each identified failure mode based on its consequences and characteristics, rather than applying a uniform maintenance approach across all equipment—the specific maintenance strategy selected for a given failure mode generally depends on factors such as failure consequence severity, whether the failure is age-related (favoring scheduled maintenance) or random (favoring condition monitoring or run-to-failure), and the cost/feasibility of monitoring or preventing that specific failure mode, a decision framework commonly represented as an RCM decision logic tree in reliability engineering practice.

**Related Topics**

- Anomaly detection for predictive maintenance (condition-based maintenance informed by reliability/failure mode understanding)
- Environmental and stress testing (reliability verification through accelerated and environmental testing)
- Functional safety standards (ISO 13849, IEC 61508) and their reliance on FMEA/FTA for risk assessment
- Verification and validation methods (reliability testing as a category of verification activity)
- Robotic work cell design (safety architecture informed by FMEA/FTA hazard analysis)