## Failure Mode and Effects Analysis


### Overview

Failure Mode and Effects Analysis (FMEA) is a structured, systematic methodology for identifying potential ways a system, process, or component can fail, evaluating the effects and severity of each failure mode, and prioritizing which failure modes warrant mitigation effort. Originally developed for aerospace and military reliability applications in the 1940s–1960s and later widely adopted in automotive and manufacturing industries, FMEA provides the systematic failure-mode inventory that underlies Reliability Centered Maintenance's function-by-function analysis and directly informs which assets and failure modes are the best candidates for predictive maintenance investment.

### Key Points

- FMEA systematically works through each function of a system, identifying potential **failure modes** (the ways a function can fail), their **effects** (consequences of that failure), and their **causes** (root mechanisms leading to the failure).
- Each identified failure mode is scored across three dimensions — **Severity**, **Occurrence**, and **Detection** — which combine into a **Risk Priority Number (RPN)** used to prioritize mitigation effort.
- Two common variants are **Design FMEA (DFMEA)**, applied during product/system design to identify inherent design weaknesses, and **Process FMEA (PFMEA)**, applied to manufacturing or operational processes.
- FMEA output directly informs Reliability Centered Maintenance's function/failure-mode analysis and provides the structured failure-mode inventory needed to determine where predictive maintenance sensing and modeling investment is most justified.

### The FMEA Process

**Key Points**

- **Step 1 — Define scope and functions**: identify the system, subsystem, or component under analysis and enumerate its intended functions and performance requirements.
- **Step 2 — Identify failure modes**: for each function, systematically list the ways it could fail to be performed (e.g., a valve's function "regulate flow" might fail via "fails open," "fails closed," or "fails to regulate to setpoint").
- **Step 3 — Identify effects**: for each failure mode, determine the local effect (on the immediate component), the next-level effect (on the subsystem), and the end effect (on the overall system or end user).
- **Step 4 — Identify causes**: determine the root mechanisms that could produce each failure mode (e.g., bearing wear, seal degradation, material fatigue, contamination).
- **Step 5 — Score Severity, Occurrence, and Detection**: assign standardized numerical ratings (commonly 1–10 scales) for each dimension.
- **Step 6 — Calculate RPN and prioritize**: multiply the three scores to compute the Risk Priority Number, and prioritize mitigation actions for the highest-RPN failure modes.
- **Step 7 — Recommend and implement actions**: define specific corrective or preventive actions, assign ownership, and re-score after implementation to confirm risk reduction.

### The Three FMEA Scoring Dimensions

| Dimension | Question It Answers | Typical Scale |
| --- | --- | --- |
| Severity (S) | How serious are the effects of this failure mode if it occurs? | 1 (no effect) to 10 (hazardous, no warning) |
| Occurrence (O) | How likely/frequent is this failure mode or its cause? | 1 (extremely unlikely) to 10 (almost certain) |
| Detection (D) | How likely is the current control/monitoring scheme to detect the failure before it causes the effect? | 1 (almost certain detection) to 10 (no detection possible) |

**Key Points**

- **Severity** is typically assessed independent of how likely the failure is to occur — a catastrophic but extremely rare failure mode can still warrant significant mitigation attention specifically because of its severity score, a principle consistent with RCM's treatment of safety/environmental consequences.
- **Detection** is scored inversely to detection capability: a high Detection score (near 10) indicates *poor* detectability (the failure would likely go unnoticed until its effects manifest), while a low score indicates the failure would almost certainly be caught by an existing control before causing harm.
- This inverse Detection scoring is directly relevant to predictive maintenance: a failure mode with a high Detection score (poor current detectability) is a strong candidate for investment in new condition-monitoring/PdM capability, since doing so would directly reduce that dimension's contribution to overall risk.

### Risk Priority Number (RPN)

$$\text{RPN} = S \times O \times D$$

**Key Points**

- RPN provides a single composite risk score (ranging from 1 to 1000 on the standard 10-point scales) that enables ranking and prioritization of failure modes across a large system with many potential failure modes.
- A common and well-documented critique of RPN is that it treats the three dimensions as equally weighted multiplicatively, which can produce misleading rankings — for example, a failure mode with moderate scores across all three dimensions (e.g., 5×5×5=125) can outrank one with an extremely high severity score but low occurrence and good detectability (e.g., 10×2×2=40), even though the high-severity failure mode may warrant more attention regardless of its lower RPN.
- Because of this limitation, many modern FMEA practices supplement or replace RPN-based prioritization with an approach that gives severity a form of priority override (e.g., automatically flagging any failure mode above a severity threshold for mandatory action regardless of computed RPN) — an approach conceptually aligned with RCM's treatment of safety/environmental consequences as requiring action independent of a pure cost-benefit or composite-score calculation. [Unverified: the specific alternative scoring methodology or severity-override threshold used varies across organizations and standards, and no single alternative has become as universally standardized as the classic RPN formula itself.]

### FMEA Worksheet Structure — Example

**Example**

```python
# Conceptual representation of an FMEA worksheet as a structured record
fmea_entries = [
    {
        "component": "Centrifugal pump",
        "function": "Deliver fluid at rated flow and pressure",
        "failure_mode": "Bearing seizure",
        "effect": "Complete pump stoppage; unplanned production downtime",
        "cause": "Insufficient lubrication; bearing wear over service life",
        "severity": 8,
        "occurrence": 4,
        "detection": 6,  # currently detected only via periodic manual inspection
        "current_controls": "Quarterly manual vibration check",
        "recommended_action": "Install continuous vibration monitoring for early detection",
    },
    {
        "component": "Centrifugal pump",
        "function": "Deliver fluid at rated flow and pressure",
        "failure_mode": "Seal leakage",
        "effect": "Fluid loss; potential environmental/safety hazard depending on fluid",
        "cause": "Seal material degradation; misalignment",
        "severity": 6,
        "occurrence": 5,
        "detection": 3,  # visible leak, readily detected during routine walkthrough
        "current_controls": "Daily visual inspection walkthrough",
        "recommended_action": "Monitor seal wear indicators; no major change needed",
    },
]

def calculate_rpn(entry):
    return entry["severity"] * entry["occurrence"] * entry["detection"]

for entry in fmea_entries:
    rpn = calculate_rpn(entry)
    print(f"{entry['failure_mode']}: RPN={rpn} (S={entry['severity']}, "
          f"O={entry['occurrence']}, D={entry['detection']})")
```

### The FMEA Workflow

```mermaid
flowchart TD
    A[Define system scope and functions] --> B[Identify failure modes per function]
    B --> C[Identify effects: local, subsystem, end-effect]
    C --> D[Identify root causes/mechanisms]
    D --> E[Score Severity, Occurrence, Detection]
    E --> F[Calculate RPN, apply severity-override rules]
    F --> G{High-priority failure mode?}
    G -->|Yes| H[Define and assign corrective/preventive action]
    G -->|No| I[Monitor; re-assess periodically]
    H --> J[Implement action]
    J --> K[Re-score Occurrence/Detection post-action]
    K --> L[Confirm risk reduction, update FMEA record]
```

### FMEA's Relationship to RCM and Predictive Maintenance

**Key Points**

- FMEA's function-failure mode-effect structure directly parallels the first four of Reliability Centered Maintenance's seven questions (functions, functional failures, failure modes, failure effects) — the two methodologies are often used together, with FMEA providing the detailed failure-mode inventory that RCM's consequence-based logic then uses to select the appropriate maintenance strategy.
- A failure mode identified in FMEA with a poor current Detection score (high D rating) and significant Severity is a direct, structured signal that predictive/condition-based monitoring investment for that specific failure mode may be justified — the FMEA process itself thereby produces a data-driven shortlist of PdM investment candidates rather than requiring a separate, unstructured prioritization exercise.
- After a predictive maintenance capability is implemented for a given failure mode (e.g., new vibration monitoring installed), the FMEA should be re-scored — the Detection score should improve given the new monitoring capability, appropriately reducing the RPN and reflecting the risk-reduction value that the PdM investment has delivered.

### Common Pitfalls

- Treating RPN as a precise, universally comparable risk score across an entire organization, when the categorical 1–10 scales used to derive it are inherently somewhat subjective and can be applied inconsistently across different teams or facilitators.
- Using RPN as the sole prioritization criterion without a severity-override safeguard, risking that a low-occurrence but catastrophic-severity failure mode is deprioritized below several moderate-risk failure modes with a higher composite RPN.
- Conducting FMEA as a one-time exercise rather than a living document, failing to re-score failure modes after implementing corrective actions (including new PdM monitoring capability) and thereby losing the ability to demonstrate quantified risk reduction over time.
- Scoring Occurrence based on intuition or anecdote rather than actual historical failure data where such data is available, reducing the objectivity and reliability of the resulting prioritization.

**Related Topics**

- Reliability Centered Maintenance Principles
- Bathtub Curve and Failure Rate Analysis
- Common Failure Mechanisms in Rotating Machinery (Bearings, Gears, Shafts)
- Root Cause Analysis Techniques
- Maintenance KPIs and Benchmarking
- Stochastic Processes for Degradation Modeling
- Fault Tree Analysis