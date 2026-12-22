## Risk Management in Projects


### Overview

Risk management is the systematic process of identifying, analyzing, responding to, and monitoring uncertainty that could affect project objectives. ISO 31000 defines risk as the "effect of uncertainty on objectives." In a Programmable Logic Controller (PLC) project, those objectives typically include safe operation, functional correctness, schedule, cost, quality, and cybersecurity. The uncertainty can come from incomplete specifications, hardware lead times, firmware incompatibilities, site conditions, staff availability, or integration with legacy equipment.

Risk is not always negative. A risk can be a **threat** (negative effect) or an **opportunity** (positive effect), and both are managed with the same process.

**Key Points**

- Risk management is continuous. It starts at project concept and ends at handover and warranty closure.
- A risk is a *potential* event. Once it occurs it becomes an **issue** and is managed through issue and change control.
- Project risk (schedule, cost, scope, quality) is distinct from functional safety risk (harm to people or environment) and cybersecurity risk, although the three interact.
- Every risk needs an owner, a score, a response, and a trigger condition.
- A risk register that is created once and never reviewed provides no protection.

### Relevant Standards and Frameworks

| Framework | Scope | Relevance to PLC Projects |
| --- | --- | --- |
| ISO 31000 | Generic risk management principles and process | Overall philosophy and vocabulary |
| IEC 62198 | Managing risk in projects | Project-specific application guidelines |
| IEC 31010 | Risk assessment techniques | Catalog of techniques such as FMEA, HAZOP, and bow-tie |
| PMBOK Guide (risk processes) | Project management practice | Plan, Identify, Analyze, Respond, Implement, Monitor |
| ISO 12100 | Machinery risk assessment | Hazard identification that drives safety requirements |
| ISO 13849-1 / IEC 62061 | Machinery functional safety | Performance Level (PL) and Safety Integrity Level (SIL) targets |
| IEC 61508 / IEC 61511 | Functional safety (general, process industry) | Safety Instrumented Systems and safety lifecycle |
| IEC 62443 | Industrial automation and control systems security | Zones, conduits, and security levels |

Standards are revised periodically. Verify the current edition and the applicable regional or contractual requirements before relying on any clause.

### Types of Risk in a PLC Project

| Concept | Question It Answers | Typical Output |
| --- | --- | --- |
| Project risk | Will we deliver on time, on budget, and to scope? | Risk register, contingency reserve |
| Safety (hazard) risk | Could the machine or process harm people or the environment? | Hazard log, required PL or SIL, Safety Requirements Specification |
| Cybersecurity risk | Could the control system be compromised? | Zone and conduit model, target security levels |
| Operational risk | Will the system be maintainable and available after handover? | Spares strategy, training plan, backup procedures |

Safety and security assessments feed the project as *requirements*. If a required safety function is missed or poorly specified, that omission becomes a project risk, with potentially large rework cost during validation.

### The Risk Management Process

```mermaid
flowchart TD
    A["Plan Risk Management"] --> B["Identify Risks"]
    B --> C["Qualitative Analysis"]
    C --> D["Quantitative Analysis"]
    D --> E["Plan Risk Responses"]
    E --> F["Implement Responses"]
    F --> G["Monitor and Control"]
    G -->|"New or changed risks"| B
    G --> H["Close Out and Capture Lessons Learned"]
```

#### Step 1: Plan Risk Management

The Risk Management Plan defines how risk will be handled on the project. A typical plan contains:

- Methodology, tools, and templates (register format, scoring scales)
- Roles and responsibilities (project manager, lead controls engineer, safety engineer, OT security lead, procurement, client representative)
- Budget and time allocated for risk activities
- A Risk Breakdown Structure (RBS) of categories
- Definitions of probability and impact scales
- Risk appetite and thresholds (for example, any risk scoring 15 or more is escalated to the steering committee)
- Review frequency and reporting formats

#### Step 2: Identify Risks

Risks should be written in a structured cause–event–effect form so they can be analyzed and owned:

> Because of **[cause]**, **[event]** may occur, leading to **[effect on objective]**.

**Example**

> Because the I/O list was compiled from outdated drawings, field devices may be missing from the PLC configuration, leading to rework during Factory Acceptance Test (FAT) and a delay to shipment.

Common identification techniques:

| Technique | Typical Use in a PLC Project |
| --- | --- |
| Brainstorming and workshops | Kick-off sessions with controls, electrical, mechanical, operations, and procurement staff |
| Checklists | Reuse of risk lists from earlier PLC projects |
| Document and assumption analysis | Review of the specification, P&IDs, I/O lists, network drawings, and vendor datasheets for gaps and conflicts |
| Lessons-learned review | Mining records of previous commissioning problems |
| Interviews and Delphi technique | Anonymous expert rounds on schedule risk or technology choice |
| SWOT analysis | Strategic view of vendor, team, and technology choices |
| Pre-mortem | "Imagine the cutover failed: why?" |
| FMEA / FMECA | Failure modes of hardware architecture, networks, and control logic |
| HAZOP / What-if / LOPA | Process hazards that define safety functions |

#### Risk Categories for a PLC Project

| Category | Example Risks |
| --- | --- |
| Technical | Unclear functional specification; I/O count growth; CPU scan-time or memory shortfall; fieldbus load or determinism problems; firmware and engineering-software version incompatibility; third-party protocol integration; legacy code conversion errors |
| Schedule | Late field data; long-lead hardware; FAT slippage; limited shutdown windows; site access restrictions |
| Cost | Scope growth; rework; expediting charges; currency or material price changes |
| Quality | Insufficient testing; incomplete documentation; missing as-built updates |
| Resource | Skill gaps; key-person dependency; contractor availability |
| Commercial / Contractual | Ambiguous scope boundaries; liquidated damages; licensing; ownership of source code |
| Safety / HSE | Energized testing; unexpected motion during commissioning; lockout/tagout (LOTO) errors; unvalidated safety functions |
| Cybersecurity | Default credentials; unmanaged remote access; removable media; unpatched engineering workstations |
| Operational | Insufficient operator training; no rollback plan; poor spare-parts planning |
| External | Supplier insolvency; regulatory change; weather; logistics disruption |

#### Step 3: Qualitative Analysis

Qualitative analysis ranks risks by probability and impact, using agreed ordinal scales.

**Probability scale**

| Score | Description | Likelihood |
| --- | --- | --- |
| 1 | Rare | 10% or less |
| 2 | Unlikely | 11–30% |
| 3 | Possible | 31–50% |
| 4 | Likely | 51–70% |
| 5 | Almost certain | Above 70% |

**Impact scale**

| Score | Cost | Schedule | Quality / Performance | Safety |
| --- | --- | --- | --- | --- |
| 1 | Under $5,000 | Under 1 day | Negligible | No injury potential |
| 2 | $5,000 to under $15,000 | 1–3 days | Minor function degraded | Minor first-aid potential |
| 3 | $15,000 to under $30,000 | 4–10 days | Moderate function degraded | Lost-time injury potential |
| 4 | $30,000 to under $50,000 | 11–20 days | Major function lost | Serious injury potential |
| 5 | $50,000 or more | More than 20 days | Project objective failed | Fatality potential |

The cost and schedule thresholds are illustrative. Organizations scale them to project size, so calibrate them to your own budget. For the overall impact score, use the highest score across the dimensions. Any risk with a safety impact must also go through a formal safety assessment, regardless of its score on this matrix.

The risk score is the product of the two scores:

$$R = P \times I$$

Each risk is then placed on a probability–impact matrix and given a rating:

| Rating | Score Range | Typical Action |
| --- | --- | --- |
| Low | 1–4 | Accept and monitor |
| Medium | 5–9 | Respond if cost-effective; review monthly |
| High | 10–14 | Active mitigation plan; review weekly |
| Critical | 15–25 | Escalate; immediate response; steering committee visibility |

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 580 420" width="580" height="420" role="img" font-family="sans-serif">
<title>Probability–Impact Risk Matrix (svg_diagram)</title>
<text x="290" y="30" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Probability–Impact Risk Matrix (svg_diagram)</text>
<rect x="110" y="60" width="60" height="60" fill="#fff176" stroke="#555" /><text x="140" y="96" text-anchor="middle" font-size="14" fill="#222">5</text>
<rect x="170" y="60" width="60" height="60" fill="#ffb74d" stroke="#555" /><text x="200" y="96" text-anchor="middle" font-size="14" fill="#222">10</text>
<rect x="230" y="60" width="60" height="60" fill="#e57373" stroke="#555" /><text x="260" y="96" text-anchor="middle" font-size="14" fill="#222">15</text>
<rect x="290" y="60" width="60" height="60" fill="#e57373" stroke="#555" /><text x="320" y="96" text-anchor="middle" font-size="14" fill="#222">20</text>
<rect x="350" y="60" width="60" height="60" fill="#e57373" stroke="#555" /><text x="380" y="96" text-anchor="middle" font-size="14" fill="#222">25</text>
<rect x="110" y="120" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="140" y="156" text-anchor="middle" font-size="14" fill="#222">4</text>
<rect x="170" y="120" width="60" height="60" fill="#fff176" stroke="#555" /><text x="200" y="156" text-anchor="middle" font-size="14" fill="#222">8</text>
<rect x="230" y="120" width="60" height="60" fill="#ffb74d" stroke="#555" /><text x="260" y="144" text-anchor="middle" font-size="14" fill="#222">12</text><text x="260" y="166" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">R2</text>
<rect x="290" y="120" width="60" height="60" fill="#e57373" stroke="#555" /><text x="320" y="156" text-anchor="middle" font-size="14" fill="#222">16</text>
<rect x="350" y="120" width="60" height="60" fill="#e57373" stroke="#555" /><text x="380" y="156" text-anchor="middle" font-size="14" fill="#222">20</text>
<rect x="110" y="180" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="140" y="216" text-anchor="middle" font-size="14" fill="#222">3</text>
<rect x="170" y="180" width="60" height="60" fill="#fff176" stroke="#555" /><text x="200" y="216" text-anchor="middle" font-size="14" fill="#222">6</text>
<rect x="230" y="180" width="60" height="60" fill="#fff176" stroke="#555" /><text x="260" y="204" text-anchor="middle" font-size="14" fill="#222">9</text><text x="260" y="226" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">R1,R6</text>
<rect x="290" y="180" width="60" height="60" fill="#ffb74d" stroke="#555" /><text x="320" y="216" text-anchor="middle" font-size="14" fill="#222">12</text>
<rect x="350" y="180" width="60" height="60" fill="#e57373" stroke="#555" /><text x="380" y="216" text-anchor="middle" font-size="14" fill="#222">15</text>
<rect x="110" y="240" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="140" y="276" text-anchor="middle" font-size="14" fill="#222">2</text>
<rect x="170" y="240" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="200" y="276" text-anchor="middle" font-size="14" fill="#222">4</text>
<rect x="230" y="240" width="60" height="60" fill="#fff176" stroke="#555" /><text x="260" y="276" text-anchor="middle" font-size="14" fill="#222">6</text>
<rect x="290" y="240" width="60" height="60" fill="#fff176" stroke="#555" /><text x="320" y="264" text-anchor="middle" font-size="14" fill="#222">8</text><text x="320" y="286" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">R3,R4</text>
<rect x="350" y="240" width="60" height="60" fill="#ffb74d" stroke="#555" /><text x="380" y="276" text-anchor="middle" font-size="14" fill="#222">10</text>
<rect x="110" y="300" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="140" y="336" text-anchor="middle" font-size="14" fill="#222">1</text>
<rect x="170" y="300" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="200" y="336" text-anchor="middle" font-size="14" fill="#222">2</text>
<rect x="230" y="300" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="260" y="336" text-anchor="middle" font-size="14" fill="#222">3</text>
<rect x="290" y="300" width="60" height="60" fill="#a5d6a7" stroke="#555" /><text x="320" y="336" text-anchor="middle" font-size="14" fill="#222">4</text>
<rect x="350" y="300" width="60" height="60" fill="#fff176" stroke="#555" /><text x="380" y="324" text-anchor="middle" font-size="14" fill="#222">5</text><text x="380" y="346" text-anchor="middle" font-size="12" font-weight="bold" fill="#222">R5</text>
<text x="100" y="95" text-anchor="end" font-size="13" fill="currentColor">5</text>
<text x="100" y="155" text-anchor="end" font-size="13" fill="currentColor">4</text>
<text x="100" y="215" text-anchor="end" font-size="13" fill="currentColor">3</text>
<text x="100" y="275" text-anchor="end" font-size="13" fill="currentColor">2</text>
<text x="100" y="335" text-anchor="end" font-size="13" fill="currentColor">1</text>
<text x="140" y="380" text-anchor="middle" font-size="13" fill="currentColor">1</text>
<text x="200" y="380" text-anchor="middle" font-size="13" fill="currentColor">2</text>
<text x="260" y="380" text-anchor="middle" font-size="13" fill="currentColor">3</text>
<text x="320" y="380" text-anchor="middle" font-size="13" fill="currentColor">4</text>
<text x="380" y="380" text-anchor="middle" font-size="13" fill="currentColor">5</text>
<text x="260" y="402" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Impact</text>
<text transform="translate(40,210) rotate(-90)" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Probability</text>
<rect x="428" y="80" width="14" height="14" fill="#a5d6a7" stroke="#555" /><text x="448" y="92" font-size="12" fill="currentColor">Low (1–4)</text>
<rect x="428" y="105" width="14" height="14" fill="#fff176" stroke="#555" /><text x="448" y="117" font-size="12" fill="currentColor">Medium (5–9)</text>
<rect x="428" y="130" width="14" height="14" fill="#ffb74d" stroke="#555" /><text x="448" y="142" font-size="12" fill="currentColor">High (10–14)</text>
<rect x="428" y="155" width="14" height="14" fill="#e57373" stroke="#555" /><text x="448" y="167" font-size="12" fill="currentColor">Critical (15–25)</text>
</svg>

#### FMEA Scoring for Hardware and Logic Architecture

Failure Mode and Effects Analysis (FMEA) is used to assess technical failure risk in designs such as redundant CPUs, network topologies, and power supplies. The traditional Risk Priority Number is:

$$RPN = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detectability, each commonly scored from 1 to 10 (a higher $D$ means harder to detect).

**Example**

A single (non-ring) industrial Ethernet link between a PLC and a remote I/O rack could fail through cable damage. With $S = 8$, $O = 3$, and $D = 4$, the result is $RPN = 8 \times 3 \times 4 = 96$. The mitigation would be a ring topology with a redundancy protocol, or a redundant cable path.

The AIAG & VDA FMEA Handbook (2019) replaced RPN with an "Action Priority" scheme because RPN can rank different severity and occurrence combinations misleadingly. Use whichever method your organization or customer mandates.

#### Step 4: Quantitative Analysis

Quantitative analysis puts numerical values on the most significant risks to support reserve sizing and decisions.

**Expected Monetary Value (EMV)**

$$EMV_i = P_i \times I_i$$



$$EMV_{total} = \sum_{i=1}^{n} P_i \cdot I_i$$

Here $P_i$ is the probability and $I_i$ is the monetary impact of risk $i$. For opportunities, the impact is entered as a positive value, so they offset threats.

**Three-point (PERT) estimates for schedule risk**

For a task with optimistic estimate $a$, most-likely estimate $m$, and pessimistic estimate $b$:

$$E = \frac{a + 4m + b}{6}$$



$$\sigma = \frac{b - a}{6}$$

**Example**

A commissioning task has $a = 5$ days, $m = 8$ days, and $b = 17$ days. Then $E = (5 + 32 + 17) / 6 = 9$ days and $\sigma = (17 - 5) / 6 = 2$ days. The expected duration is longer than the most-likely value because the distribution is skewed toward delay.

**Monte Carlo simulation**

Monte Carlo simulation samples each risk many times (event occurs or not, then impact drawn from a distribution) to produce a probability distribution of total cost or duration. It supports confidence-based reserves, such as "reserve enough to be 80% confident."

#### Worked Example: PLC Migration Project

Consider a project to migrate a production line from a legacy PLC platform to a current one, with a baseline budget of $400,000. After the workshop, the team records these risks:

| ID | Risk Statement | Category | P | I | Score | Rating | Owner | Response | Trigger |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| R1 | Because replacement I/O modules have long lead times, delivery may slip, delaying installation | Supply chain | 3 (40%) | 3 ($20,000) | 9 | Medium | Procurement lead | Mitigate: place order at design freeze | Quoted lead time exceeds 12 weeks |
| R2 | Because the I/O list came from outdated drawings, devices may be missing, causing rework at FAT | Technical | 4 (60%) | 3 ($15,000) | 12 | High | Lead controls engineer | Mitigate: field-verified I/O walkdown | More than 5% discrepancies in sampled walkdown |
| R3 | Because cutover is complex, downtime may exceed the approved outage window | Operational | 2 (30%) | 4 ($40,000) | 8 | Medium | Project manager | Mitigate: rehearsal on simulator; documented rollback | Rehearsal exceeds 80% of window |
| R4 | Because only one engineer knows the legacy logic, absence may stall development | Resource | 2 (20%) | 4 ($30,000) | 8 | Medium | Engineering manager | Mitigate: cross-training; source in version control | Absence beyond 5 working days |
| R5 | Because contractors connect laptops and USB media, malware may reach the control network | Cybersecurity | 1 (10%) | 5 ($50,000) | 5 | Medium | OT security lead | Mitigate: scanned media, hardened laptops, zone rules | Failed media scan |
| R6 | Because operations may request late changes, scope may grow | Scope | 3 (50%) | 3 ($25,000) | 9 | Medium | Project manager | Mitigate: formal change control | More than 3 change requests in 2 weeks |

The EMV of each risk is:

| ID | Calculation | EMV |
| --- | --- | --- |
| R1 | 0.40 × $20,000 | $8,000 |
| R2 | 0.60 × $15,000 | $9,000 |
| R3 | 0.30 × $40,000 | $12,000 |
| R4 | 0.20 × $30,000 | $6,000 |
| R5 | 0.10 × $50,000 | $5,000 |
| R6 | 0.50 × $25,000 | $12,500 |
| **Total** |  | **$52,500** |

The total of $52,500 is about 13% of the baseline budget. It represents the statistical average cost of the identified risks, not a guaranteed outcome.

**Monte Carlo cost-risk script**

This script models each risk as a Bernoulli event (occurs with probability $P$) with a triangular impact distribution. The distributions are symmetric, so their means equal the impacts used in the register.

```python
import random
import statistics

random.seed(42)

# (id, probability, low, most_likely, high) -- cost impact in USD
risks = [
    ("R1", 0.40, 12000, 20000, 28000),
    ("R2", 0.60, 10000, 15000, 20000),
    ("R3", 0.30, 25000, 40000, 55000),
    ("R4", 0.20, 20000, 30000, 40000),
    ("R5", 0.10, 30000, 50000, 70000),
    ("R6", 0.50, 15000, 25000, 35000),
]

TRIALS = 20000
totals = []
for _ in range(TRIALS):
    total = 0.0
    for _id, p, low, mode, high in risks:
        if random.random() < p:
            total += random.triangular(low, high, mode)
    totals.append(total)

totals.sort()

def pct(q):
    return totals[int(q * (TRIALS - 1))]

emv = sum(p * (low + mode + high) / 3 for _id, p, low, mode, high in risks)
print(f"Deterministic EMV : {emv:,.0f}")
print(f"Simulated mean    : {statistics.mean(totals):,.0f}")
print(f"P50               : {pct(0.50):,.0f}")
print(f"P80               : {pct(0.80):,.0f}")
print(f"P90               : {pct(0.90):,.0f}")
```

**Output**

```text
Deterministic EMV : 52,500
Simulated mean    : 52,640
P50               : 48,618
P80               : 79,554
P90               : 96,371
```

Simulated values change with the random seed, trial count, and distribution assumptions. The simulated mean converges on the deterministic EMV, while the P80 and P90 values are noticeably higher. A reserve equal to EMV alone therefore carries a meaningful chance of being exhausted. Many organizations size reserves at a chosen confidence level (for example P80) rather than at the average.

#### Step 5: Plan Risk Responses

```mermaid
flowchart TD
    R["Risk scored and prioritized"] --> Q1{"Can the cause be eliminated by changing scope, design or schedule?"}
    Q1 -->|"Yes"| AV["Avoid"]
    Q1 -->|"No"| Q2{"Can a third party bear the impact more efficiently?"}
    Q2 -->|"Yes"| TR["Transfer"]
    Q2 -->|"No"| Q3{"Can probability or impact be reduced cost-effectively?"}
    Q3 -->|"Yes"| MI["Mitigate"]
    Q3 -->|"No"| AC["Accept: active with contingency or passive"]
    AV --> RS["Re-score residual risk and check for secondary risks"]
    TR --> RS
    MI --> RS
    AC --> RS
```

**Threat responses**

| Strategy | Description | PLC Project Example |
| --- | --- | --- |
| Avoid | Remove the cause or change the plan | Use a proven, vendor-supported function block instead of custom code; drop an unnecessary third-party protocol gateway |
| Mitigate | Reduce probability or impact | Virtual commissioning, peer code review, cross-training, early FAT |
| Transfer | Shift the impact (not the ownership of the objective) to another party | Fixed-price subcontract, performance bonds, insurance, vendor-guaranteed delivery dates |
| Accept (passive) | Acknowledge and take no action | Low-score cosmetic HMI issues |
| Accept (active) | Acknowledge and set aside contingency or a fallback plan | Hold a time buffer in the outage window |
| Escalate | Pass to a higher authority when the risk is beyond project scope | Corporate vendor-contract dispute |

**Opportunity responses**

| Strategy | Description | PLC Project Example |
| --- | --- | --- |
| Exploit | Ensure the opportunity happens | Secure an early-delivery slot for hardware |
| Enhance | Increase probability or impact | Invest in a reusable standard library to speed future programming |
| Share | Partner with someone best able to capture it | Joint FAT with the customer to compress acceptance |
| Accept | Take it if it occurs without pursuing it | Possible vendor discount |

**Cost-benefit of a response**

A response should cost less than the risk reduction it delivers:

$$\text{Net benefit} = EMV_{before} - \left(EMV_{after} + C_{response}\right)$$

**Example**

Risk R2 (incomplete I/O list) has $EMV_{before} = \$9{,}000$. A field-verified I/O walkdown costs $3,000 and reduces the probability from 0.60 to 0.20, so $EMV_{after} = 0.20 \times \$15{,}000 = \$3{,}000$.

Net benefit = $9,000 − ($3,000 + $3,000) = **$3,000**, so the response is justified financially. It also improves quality and reduces schedule uncertainty.

After a response, record the **residual risk** (what remains) and any **secondary risk** (new risk the response creates). For instance, expediting hardware by air freight (mitigating a schedule risk) creates a cost risk.

$$R_{residual} = P' \times I'$$

#### Step 6: Implement Responses

Approved responses must be converted into actual work items with owners, budgets, and dates. Add them to the project schedule and cost baseline. Mitigation tasks that live only in the risk register tend not to get done.

#### Step 7: Monitor and Control

Monitoring tracks identified risks, detects new ones, evaluates response effectiveness, and tracks the reserve. Typical activities:

- Scheduled risk reviews (weekly during commissioning, monthly otherwise) and reassessment at each stage gate
- Trigger monitoring (the early-warning conditions defined in the register)
- Reserve tracking: contingency used versus percent complete
- Risk audits to confirm the process is followed
- Closing risks that can no longer occur, and recording lessons learned

**Key risk indicators and metrics**

| Metric | Purpose |
| --- | --- |
| Open risks by rating | Shows overall exposure trend |
| Average age of open High and Critical risks | Detects stalled responses |
| Percent of mitigation actions on schedule | Measures response execution |
| Contingency consumed versus work complete | Detects reserve burn-rate problems |
| Risks realized versus forecast | Calibrates estimating quality |
| Open change requests and defect trend at FAT | Leading indicators of scope and quality risk |

### Risk Activities Across the PLC Project Lifecycle

| Phase | Typical Risks | Key Risk Activities |
| --- | --- | --- |
| Concept and feasibility | Wrong technology; unrealistic budget | Initial risk workshop; vendor and platform assessment; establish risk appetite |
| Specification and front-end design | Ambiguous requirements; missing safety functions | Assumption log; HAZOP or machinery risk assessment; cybersecurity zone and conduit assessment; define acceptance criteria |
| Hardware design | Undersized CPU, I/O, or network; long-lead items | FMEA on architecture; capacity margins; early procurement of long-lead items |
| Software development | Logic errors; key-person dependency; version conflicts | Coding standard; peer review; version control; simulation-based unit tests |
| Factory Acceptance Test (FAT) | Late defects; incomplete test coverage | Traceable test cases to requirements; defect tracking; customer witness |
| Installation | Wiring errors; site access; LOTO errors | Point-to-point checks; permit-to-work; installation inspection plans |
| Commissioning and Site Acceptance Test (SAT) | Cutover overrun; energized-test hazards; I/O mismatch | Rehearsed cutover; rollback plan; staged start-up; loop and I/O checkout |
| Handover and training | Inadequate documentation; untrained operators | As-built update; backup of project and firmware; training sign-off |
| Operation and warranty | Spare shortage; unmanaged changes; unpatched software | Spares strategy; change management; backup and restore testing |

FAT is verification of the control system at the integrator or vendor facility before shipment. SAT is the equivalent verification at the final site.

### PLC-Specific Risk Controls

| Control | Risk Addressed |
| --- | --- |
| Simulation and emulation of the PLC and process | Logic defects found late; cutover duration |
| Virtual commissioning with a process or machine model | Integration defects; schedule compression |
| Standard function-block libraries and coding guidelines | Inconsistent code; maintenance burden |
| Peer code review and static checks | Logic errors; key-person dependency |
| Version control and configuration baselines | Version conflicts; unauthorized change |
| Automated and verified backups | Data loss; recovery time |
| Scan-time and memory headroom budgeting | CPU overload after later scope growth. A commonly cited rule of thumb is to retain 20–30% spare capacity [Inference: this is a heuristic that varies by organization and platform] |
| Parallel run and rollback plan | Cutover failure |
| I/O loop checks and point-to-point tests | Wiring and configuration errors |
| Change-control board | Scope creep |
| Hardened engineering workstations and controlled media | Cybersecurity incidents |
| Spare-parts and obsolescence plan | Long lead times; outage duration |

#### Example: Time-Limited Bypass Control for Non-Safety Interlocks

During commissioning, engineers sometimes need to bypass a process interlock (for example, a low-level permissive) for testing. An uncontrolled bypass is a major operational risk. The following Structured Text function block restricts a bypass to authorized requests and automatically expires it after a maximum duration. It applies to **non-safety** process interlocks only. Safety functions must never be bypassed through standard PLC logic and are governed by the applicable functional safety standards and the safety-rated controller.

```pascal
FUNCTION_BLOCK FB_BypassControl
VAR_INPUT
    bRequest      : BOOL;           // Request to bypass the interlock
    bAuthorized   : BOOL;           // From key switch or access-level check
    tMaxDuration  : TIME := T#8H;   // Maximum permitted bypass time
END_VAR
VAR_OUTPUT
    bBypassActive : BOOL;           // TRUE while bypass is permitted
    bTimeoutAlarm : BOOL;           // Latched when the bypass expires
    diCount       : DINT;           // Number of bypass activations
END_VAR
VAR
    tonDuration   : TON;
    rtActive      : R_TRIG;
END_VAR

// Latch the alarm when the maximum duration has elapsed
IF tonDuration.Q THEN
    bTimeoutAlarm := TRUE;
END_IF;

// Clear the alarm only after the request has been removed
IF NOT bRequest THEN
    bTimeoutAlarm := FALSE;
END_IF;

// Bypass is active only while requested, authorized, and not expired
bBypassActive := bRequest AND bAuthorized AND NOT bTimeoutAlarm;

tonDuration(IN := bBypassActive, PT := tMaxDuration);

// Count activations for audit purposes
rtActive(CLK := bBypassActive);
IF rtActive.Q THEN
    diCount := diCount + 1;
END_IF;
END_FUNCTION_BLOCK
```

Timer, edge-detection, and retention behavior can differ between PLC platforms and runtime versions, so verify the block on the target controller. Bypass events should also be logged by the SCADA or historian system and included in handover documentation.

### Risk Register Structure

A practical register contains at least the following fields:

| Field | Purpose |
| --- | --- |
| ID | Unique reference |
| Date raised | Traceability |
| Risk statement | Cause–event–effect description |
| Category (RBS) | Grouping and trend analysis |
| Probability and impact scores | Qualitative rating |
| Risk score and rating | Prioritization |
| EMV (if quantified) | Reserve calculation |
| Owner | Single accountable person |
| Response strategy and actions | What will be done |
| Action owner and due date | Execution tracking |
| Trigger | Early-warning condition |
| Residual score | Effect of the response |
| Status | Open, mitigating, realized, closed |
| Last review date | Evidence of currency |

Related documents commonly maintained with the register:

- **Risk Management Plan**: methodology, roles, scales, thresholds
- **RAID log**: Risks, Assumptions, Issues, Dependencies
- **Hazard log**: safety hazards and associated safety functions (kept separate from project risks but cross-referenced)
- **Change log and decision log**: links between scope changes and risk reassessment
- **Lessons-learned register**: feed-forward into future projects

### Roles and Responsibilities

| Role | Responsibilities |
| --- | --- |
| Project manager | Owns the process, reserves, and escalation |
| Lead controls engineer | Technical risk identification and mitigation |
| Safety engineer | Hazard identification, safety requirements, validation |
| OT security lead | Cybersecurity risk assessment and controls |
| Procurement lead | Supply chain and contractual risk |
| Risk owner | Monitors one risk, reports changes and triggers |
| Customer or operations representative | Operational acceptance, change requests, outage windows |
| Steering committee | Approves reserves and decides on escalated risks |

### Common Pitfalls

- Producing a register at kick-off and never updating it
- Writing vague risks ("software may have bugs") instead of cause–event–effect statements
- Assigning risks to a group rather than a named owner
- Confusing risks with issues, or with tasks
- Scoring only cost and ignoring schedule, safety, and quality
- Relying on EMV alone and ignoring variability and tail risk
- Not tracking secondary and residual risks
- Treating safety hazards as ordinary project risks, or ignoring them in the register
- Failing to link mitigation actions to the schedule and budget
- Deferring cybersecurity risk to after commissioning

### Practical Checklist

1. Define scales, thresholds, and roles in a Risk Management Plan.
2. Run a cross-discipline risk workshop at kick-off and at each stage gate.
3. Write each risk in cause–event–effect form with an owner and a trigger.
4. Score using agreed scales and plot on the matrix.
5. Quantify the top risks and set a reserve at an agreed confidence level.
6. Choose and fund responses, and add them to the schedule.
7. Verify that safety and security assessments feed requirements.
8. Review the register on a fixed cadence and record reserve usage.
9. Reassess residual risk after each response.
10. Close risks formally and capture lessons learned at handover.

**Conclusion**

Effective risk management in PLC projects combines a disciplined, repeatable process with engineering-specific controls such as simulation, standardized libraries, version control, rehearsed cutovers, and secure commissioning practices. Qualitative scoring provides fast prioritization, while quantitative methods such as EMV and Monte Carlo analysis support defensible reserves. Safety and cybersecurity assessments define essential requirements and must be integrated with, but not replaced by, the project risk register. Treating the register as a living document, with named owners, triggers, and funded responses, is what turns risk analysis into real project protection.

**Related Topics**

- Hazard identification and machinery risk assessment (ISO 12100)
- Functional safety lifecycle and SIL/PL determination
- Cybersecurity risk assessment for industrial control systems (IEC 62443 zones and conduits)
- FMEA and FMECA for control system architecture
- HAZOP and Layer of Protection Analysis (LOPA)
- Factory and Site Acceptance Test planning
- Virtual commissioning and digital twins
- Change management and configuration control
- Cost, schedule, and contingency estimation
- Spares and obsolescence management for automation assets