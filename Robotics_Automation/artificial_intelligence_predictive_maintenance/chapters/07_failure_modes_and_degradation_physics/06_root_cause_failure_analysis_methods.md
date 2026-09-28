## Root Cause Failure Analysis Methods


### Overview

Root Cause Failure Analysis (RCFA) is the structured process of identifying the fundamental physical, procedural, or organizational cause(s) of an asset failure, rather than stopping at the symptomatic or proximate cause. In a predictive maintenance (PdM) context, RCFA closes the feedback loop between failure events and model improvement: findings validate or invalidate the failure signatures a PdM model was trained to detect, and mislabeled or superficial root causes propagate directly into biased training data.

### Distinguishing Failure Cause Levels

RCFA methodologies universally distinguish between three causal layers:

- **Physical (proximate) cause**: The direct mechanical/electrical mechanism of failure (e.g., bearing raceway spalling, insulation dielectric breakdown).
- **Human cause**: An action or inaction that triggered or permitted the physical cause (e.g., incorrect lubricant selected, alarm threshold acknowledged but not acted upon).
- **Latent/organizational (systemic) cause**: The underlying process, policy, or system gap that allowed the human cause to occur (e.g., no lubrication specification in the maintenance procedure, inadequate alarm-response training, understaffed maintenance team).

**Key Points**

- Stopping analysis at the physical cause produces recurring failures, since the human and organizational causes remain unaddressed.
- PdM systems primarily detect and predict physical causes; RCFA extends the investigation beyond what sensors can observe.

### Core RCFA Methods

#### 5 Whys

An iterative interrogative technique that repeatedly asks "why" to a stated problem until reaching a root cause, typically five iterations, though the number is heuristic rather than fixed.

**Example**

1. Why did the motor fail? → Bearing seized.
2. Why did the bearing seize? → Lubricant had broken down.
3. Why had the lubricant broken down? → Operating temperature exceeded lubricant's thermal rating.
4. Why was operating temperature excessive? → Cooling fan had failed six weeks prior.
5. Why was the failed fan not detected/replaced? → No vibration or thermal monitoring was in place on auxiliary cooling components.

**[Inference]** 5 Whys is effective for single-cause-chain failures but tends to understate failures with multiple contributing factors, since the technique's linear structure discourages branching. It is best used as a preliminary triage tool rather than the sole method for complex or safety-critical failures.

#### Fishbone (Ishikawa) Diagram

A cause-and-effect diagram organizing potential contributing causes into standard categories — commonly **Man, Machine, Method, Material, Measurement, Environment** (the "6 Ms") — branching toward a single effect (the failure).

**Key Points**

- Useful for brainstorming across multiple causal categories simultaneously rather than assuming a single linear chain.
- Typically used as a facilitation tool in cross-functional RCFA workshops, feeding candidate causes into more rigorous methods (FTA, FMEA) for validation.

#### Fault Tree Analysis (FTA)

A deductive, top-down method starting from a defined **top event** (the failure) and mapping backward through logical **AND**/**OR** gates to identify combinations of contributing basic events.

- **AND gate**: All connected sub-causes must occur simultaneously for the parent event to occur.
- **OR gate**: Any single connected sub-cause is sufficient for the parent event to occur.

FTA supports quantitative analysis when basic event probabilities are known, using minimal cut set enumeration to identify the smallest combinations of basic events that produce the top event:

$$P(\text{Top Event}) \approx \sum_{i} P(C_i) - \sum_{i<j} P(C_i \cap C_j) + \dots$$

for cut sets $C_i$, using inclusion-exclusion (commonly approximated by rare-event approximation when probabilities are small, dropping higher-order intersection terms).

**Example**: A transformer failure top event might have two OR-connected branches: "insulation breakdown" and "cooling system failure," where insulation breakdown is further decomposed via an AND gate into "partial discharge present" AND "moisture ingress present," reflecting that either alone is insufficient without the other.

#### Failure Mode and Effects Analysis (FMEA)

A bottom-up, inductive method that systematically enumerates potential failure modes of each component, then assesses their effects, causes, and current controls. Each failure mode is typically scored on three dimensions to produce a **Risk Priority Number (RPN)**:

$$RPN = S \times O \times D$$

where $S$ = severity of effect, $O$ = occurrence likelihood, $D$ = detectability (inverted scale — harder to detect scores higher), each typically rated 1–10.

**Key Points**

- FMEA is proactive/predictive (performed before failures occur, often during design or as a living risk register), in contrast to FTA and 5 Whys, which are typically reactive (performed after a failure).
- **[Inference]** RPN has well-documented mathematical limitations — the same RPN value can result from very different S/O/D combinations, and multiplying ordinal (non-interval) scale values is not strictly valid arithmetically. Many practitioners now use S×O and S×D pairings independently or matrix-based risk ranking instead of a single collapsed RPN score, though RPN remains widely used in industry (per IEC 60812 and AIAG-VDA FMEA handbooks).
- **FMECA** (Failure Mode, Effects, and Criticality Analysis) extends FMEA with formal criticality ranking, often required in aerospace/defense contexts (per MIL-STD-1629A).

#### Reliability-Centered Maintenance (RCM) Logic Tree

A decision-tree framework (per SAE JA1011) that, for each identified failure mode, asks a sequence of structured questions (Is failure evident to operators? Does it affect safety? Does it affect operations?) to determine the appropriate maintenance strategy: condition-based, scheduled restoration, scheduled discard, failure-finding, or run-to-failure.

RCM differs from RCFA in scope: RCM is a proactive maintenance-strategy design methodology, while RCFA is a reactive/diagnostic investigation of an occurred failure — though RCFA findings frequently feed back into RCM failure mode libraries, refining occurrence and detectability assumptions.

#### Barrier Analysis / Bow-Tie Analysis

Bow-tie analysis combines a fault tree (left side, causes leading to the top event) with an event tree (right side, consequences following the top event), with **barriers** (preventive or mitigative controls) placed along each pathway.

**Key Points**

- Particularly used in high-consequence industries (oil & gas, process safety, aviation) to visualize both causation and consequence mitigation in a single diagram.
- RCFA using bow-tie analysis explicitly asks "which barrier failed or was absent?" — directly actionable for identifying control gaps, not just physical mechanisms.

### Comparison of RCFA Methods

| Method | Direction | Best Use Case | Quantitative? |
| --- | --- | --- | --- |
| 5 Whys | Reactive, linear | Quick triage, single-cause failures | No |
| Fishbone/Ishikawa | Reactive, categorical brainstorm | Multi-category cause generation | No |
| Fault Tree Analysis | Reactive/predictive, deductive (top-down) | Complex, multi-causal, safety-critical failures | Yes (with probability data) |
| FMEA/FMECA | Proactive, inductive (bottom-up) | Design-stage risk identification, living risk registers | Semi-quantitative (RPN) |
| RCM Logic Tree | Proactive, decision-based | Maintenance strategy selection | No (decision logic) |
| Bow-Tie Analysis | Reactive/proactive, causal + consequence | High-consequence barrier/control gap analysis | Semi-quantitative |

### RCFA Process Flow

```mermaid
flowchart TD
    A[Failure Event Detected] --> B[Data & Evidence Collection]
    B --> C[Timeline Reconstruction]
    C --> D{Failure Complexity}
    D -->|Simple, single chain| E[5 Whys]
    D -->|Multi-factor, cross-domain| F[Fishbone Diagram]
    D -->|Safety-critical, quantifiable| G[Fault Tree Analysis]
    E --> H[Identify Physical Cause]
    F --> H
    G --> H
    H --> I[Identify Human Cause]
    I --> J[Identify Latent/Organizational Cause]
    J --> K[Corrective Action Plan]
    K --> L[Update FMEA / RCM Failure Mode Library]
    L --> M[Feed Back into PdM Model Training Data]
```

### Integration with Predictive Maintenance Systems

RCFA and PdM form a bidirectional feedback loop rather than a one-directional pipeline:

1. **PdM → RCFA**: When a PdM model flags an anomaly or predicts failure, the eventual physical teardown/RCFA confirms or refutes the model's diagnosis, providing ground-truth labels.
2. **RCFA → PdM**: Root causes identified (e.g., "false positives occurred because vibration sensor placement did not capture the actual fault location") directly inform sensor placement, feature engineering, and label correction for future model iterations.
3. **RCFA → FMEA feedback loop**: Actual occurrence (O) and detectability (D) ratings in a living FMEA should be updated using observed RCFA outcomes rather than left as static design-time estimates — a discipline often neglected in practice. **[Inference]** Organizations that treat FMEA as a one-time document rather than a continuously updated artifact typically see RPN estimates drift out of alignment with observed failure data over time.

**Example**: A wind turbine gearbox PdM system predicts bearing failure via vibration kurtosis; post-failure teardown (RCFA) finds the actual root cause was a misaligned coupling inducing asymmetric loading, not bearing material defect. This RCFA finding prompts the addition of a shaft alignment feature (derived from torque ripple or additional accelerometer axes) to the PdM feature set, improving future diagnostic specificity between "bearing defect" and "alignment-induced bearing stress."

**Related Topics**

- Failure Mode and Effects Analysis (FMEA) Scoring and Living Risk Registers
- Reliability-Centered Maintenance (RCM) Strategy Selection
- Weibull Analysis for Failure Data and Bathtub Curve Modeling
- Ground-Truth Labeling Challenges in PdM Model Training
- Bow-Tie Risk Analysis for Process Safety Assets
- Maintenance Data Quality and CMMS Integration for RCFA