## Risk Management in Engineering Projects


Risk management in engineering projects is the systematic process of identifying, analyzing, prioritizing, treating, and monitoring uncertainties that could affect the technical, schedule, cost, safety, or compliance objectives of a project. In Systems Architecture & Design for robotics and automation, risk management is a continuous discipline embedded in the systems engineering lifecycle. It links technical decisions (architecture choices, technology selection, verification strategy) to programmatic outcomes. The principal reference frameworks are ISO 31000 (general risk management), ISO/IEC/IEEE 16085 (systems and software engineering risk management), ISO/IEC/IEEE 15288 (system life cycle processes), the INCOSE Systems Engineering Handbook, NASA's Risk-Informed Decision Making (RIDM) and Continuous Risk Management (CRM), the PMBOK Guide, and, for safety-critical robotics, ISO 12100, ISO 10218, ISO/TS 15066, and ISO 13849.

### Core Concepts and Definitions

**Key Points**

- **Risk**: The effect of uncertainty on objectives (ISO 31000). Practically, a risk is a combination of the *likelihood* of an event and the *consequence* if it occurs.
- **Issue**: A risk that has already materialized (likelihood = 1). Issues are managed through problem resolution, not risk analysis.
- **Hazard**: A potential source of harm. In safety engineering, risk is assessed as a function of hazard severity, exposure, and avoidability.
- **Threat vs. Opportunity**: Risk may be negative (threat) or positive (opportunity). Most engineering programs focus on threats but should track opportunities such as adopting a maturing technology early.
- **Risk appetite and tolerance**: The amount and type of risk an organization is willing to pursue or retain; these define acceptance thresholds.
- **Residual risk**: The risk remaining after treatment. **Secondary risk** is new risk introduced by a treatment action.
- **Risk owner**: The single accountable individual responsible for a risk's monitoring and treatment.

The classic quantitative expression of risk exposure is:

$$RE = P \times C$$

where $P$ is the probability of occurrence and $C$ is the consequence (cost, schedule slip, or a normalized severity score). For safety-critical functions, a multi-factor formulation is common:

$$R = S \times O \times D$$

where $S$ is severity, $O$ is occurrence, and $D$ is detectability, the basis of the Risk Priority Number (RPN) used in FMEA.

### Risk Management Process

The process is iterative and applies at every lifecycle stage. The stages below follow ISO 31000 and ISO/IEC/IEEE 16085.

```mermaid
flowchart TD
    A[Establish Context<br/>Objectives, Scope, Criteria] --> B[Risk Identification]
    B --> C[Risk Analysis<br/>Likelihood and Consequence]
    C --> D[Risk Evaluation<br/>Compare to Criteria]
    D --> E{Acceptable?}
    E -- No --> F[Risk Treatment<br/>Avoid, Mitigate, Transfer, Accept]
    F --> G[Implement and Verify Treatment]
    G --> H[Monitor and Review]
    E -- Yes --> H
    H --> B
    I[Communication and Consultation] -.-> A
    I -.-> B
    I -.-> C
    I -.-> F
    I -.-> H
```

1. **Establish context**: Define objectives, scope, stakeholders, constraints, risk categories, rating scales, and acceptance criteria before analysis begins.
2. **Identify**: Discover risks systematically (see techniques below). Record each as a clear risk statement.
3. **Analyze**: Estimate likelihood and consequence, qualitatively or quantitatively, and identify proximity (when the risk could occur) and correlation with other risks.
4. **Evaluate**: Compare analyzed risk against criteria to prioritize and decide which risks require treatment.
5. **Treat**: Select and implement responses; verify that they work.
6. **Monitor and review**: Track risk status, triggers, treatment progress, and emergent risks at regular cadence and at major milestones.
7. **Communicate and consult**: Maintain two-way communication with stakeholders throughout.

### Risk Identification Techniques

| Technique | Description | Best Suited For |
| --- | --- | --- |
| Brainstorming / workshops | Facilitated sessions with cross-disciplinary participants | Early concept and architecture phases |
| Checklists and taxonomies | Structured lists (e.g., SEI Taxonomy-Based Risk Identification) | Ensuring coverage, new teams |
| Lessons-learned review | Analysis of past projects and incident databases | Repeating known failure patterns |
| Technology Readiness assessment | Evaluating maturity of critical technology elements | Novel technology integration |
| Interface analysis | Reviewing interface definitions and interface control documents | Integration and multi-vendor risks |
| FMEA / FMECA | Bottom-up analysis of failure modes, effects, and criticality | Hardware, electronics, actuators |
| FTA (Fault Tree Analysis) | Top-down deductive analysis of a defined undesired event | Safety-critical top events |
| HAZOP / STPA | Guideword-based deviation study; systems-theoretic control-structure analysis | Complex software-intensive and human-in-the-loop systems |
| SWOT / assumptions analysis | Examining internal/external factors and stated assumptions | Programmatic and strategic risks |
| Expert interviews / Delphi | Structured elicitation from experts | Sparse data domains |

**Risk statement format.** A well-formed risk statement separates cause, event, and effect:

> *Given* [condition or cause], *there is a risk that* [uncertain event], *which would result in* [consequence to objective].

Example: *Given* that the grasp-planning model has been validated only on curated lab data, *there is a risk that* recognition accuracy degrades under warehouse lighting variation, *which would result in* pick failure rates above the 2% contractual limit and a delay to site acceptance.

### Risk Analysis Methods

#### Qualitative Analysis

Qualitative methods rate likelihood and consequence on ordinal scales (commonly 1–5) and combine them in a risk matrix.

| Likelihood Level | Descriptor | Indicative Probability |
| --- | --- | --- |
| 1 | Rare | < 5% |
| 2 | Unlikely | 5–20% |
| 3 | Possible | 20–50% |
| 4 | Likely | 50–80% |
| 5 | Almost certain | > 80% |

| Consequence Level | Technical | Schedule | Cost |
| --- | --- | --- | --- |
| 1 | Negligible | < 1 week | < 1% |
| 2 | Minor degradation | 1–4 weeks | 1–5% |
| 3 | Moderate; workaround exists | 1–3 months | 5–10% |
| 4 | Major; requirement not met | 3–6 months | 10–20% |
| 5 | Critical; mission or safety failure | > 6 months | > 20% |

The probability bands and thresholds above are illustrative; each program must calibrate scales to its own objectives and tolerance.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 520 400" width="520" height="400" font-family="sans-serif" font-size="12">
<title>5x5 Risk Matrix (svg_diagram)</title>
<text x="270" y="22" text-anchor="middle" font-size="15" font-weight="bold">5x5 Risk Matrix (svg_diagram)</text>

<rect x="80" y="40" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="115" y="72" text-anchor="middle">5</text>
<rect x="150" y="40" width="70" height="55" fill="#fb923c" stroke="#374151" /><text x="185" y="72" text-anchor="middle">10</text>
<rect x="220" y="40" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="255" y="72" text-anchor="middle">15</text>
<rect x="290" y="40" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="325" y="72" text-anchor="middle">20</text>
<rect x="360" y="40" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="395" y="72" text-anchor="middle">25</text>

<rect x="80" y="95" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="115" y="127" text-anchor="middle">4</text>
<rect x="150" y="95" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="185" y="127" text-anchor="middle">8</text>
<rect x="220" y="95" width="70" height="55" fill="#fb923c" stroke="#374151" /><text x="255" y="127" text-anchor="middle">12</text>
<rect x="290" y="95" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="325" y="127" text-anchor="middle">16</text>
<rect x="360" y="95" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="395" y="127" text-anchor="middle">20</text>

<rect x="80" y="150" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="115" y="182" text-anchor="middle">3</text>
<rect x="150" y="150" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="185" y="182" text-anchor="middle">6</text>
<rect x="220" y="150" width="70" height="55" fill="#fb923c" stroke="#374151" /><text x="255" y="182" text-anchor="middle">9</text>
<rect x="290" y="150" width="70" height="55" fill="#fb923c" stroke="#374151" /><text x="325" y="182" text-anchor="middle">12</text>
<rect x="360" y="150" width="70" height="55" fill="#ef4444" stroke="#374151" /><text x="395" y="182" text-anchor="middle">15</text>

<rect x="80" y="205" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="115" y="237" text-anchor="middle">2</text>
<rect x="150" y="205" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="185" y="237" text-anchor="middle">4</text>
<rect x="220" y="205" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="255" y="237" text-anchor="middle">6</text>
<rect x="290" y="205" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="325" y="237" text-anchor="middle">8</text>
<rect x="360" y="205" width="70" height="55" fill="#fb923c" stroke="#374151" /><text x="395" y="237" text-anchor="middle">10</text>

<rect x="80" y="260" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="115" y="292" text-anchor="middle">1</text>
<rect x="150" y="260" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="185" y="292" text-anchor="middle">2</text>
<rect x="220" y="260" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="255" y="292" text-anchor="middle">3</text>
<rect x="290" y="260" width="70" height="55" fill="#86efac" stroke="#374151" /><text x="325" y="292" text-anchor="middle">4</text>
<rect x="360" y="260" width="70" height="55" fill="#facc15" stroke="#374151" /><text x="395" y="292" text-anchor="middle">5</text>

<text x="115" y="335" text-anchor="middle">1</text>
<text x="185" y="335" text-anchor="middle">2</text>
<text x="255" y="335" text-anchor="middle">3</text>
<text x="325" y="335" text-anchor="middle">4</text>
<text x="395" y="335" text-anchor="middle">5</text>
<text x="255" y="360" text-anchor="middle" font-weight="bold">Consequence</text>
<text x="65" y="72" text-anchor="end">5</text>
<text x="65" y="127" text-anchor="end">4</text>
<text x="65" y="182" text-anchor="end">3</text>
<text x="65" y="237" text-anchor="end">2</text>
<text x="65" y="292" text-anchor="end">1</text>
<text x="20" y="180" text-anchor="middle" font-weight="bold" transform="rotate(-90 20 180)">Likelihood</text>

<rect x="80" y="372" width="14" height="14" fill="#86efac" stroke="#374151" /><text x="100" y="384">Low</text>
<rect x="150" y="372" width="14" height="14" fill="#facc15" stroke="#374151" /><text x="170" y="384">Moderate</text>
<rect x="240" y="372" width="14" height="14" fill="#fb923c" stroke="#374151" /><text x="260" y="384">High</text>
<rect x="310" y="372" width="14" height="14" fill="#ef4444" stroke="#374151" /><text x="330" y="384">Critical</text>
</svg>

**Key Points**

- Matrix color bands (score thresholds) are a program decision and should be defined in the risk management plan.
- Ordinal scales are not additive. Multiplying ordinal ranks gives a ranking aid, not a true quantity; identical scores can represent very different exposures.
- Matrices compress information and can misrank risks. Use them for triage and complement them with quantitative analysis for high-consequence items.

#### Quantitative Analysis

- **Expected Monetary Value (EMV)**: $EMV = \sum_i P_i \times C_i$ across identified risks, used to size contingency reserves.
- **Monte Carlo simulation**: Sample uncertain inputs (task durations, unit costs, failure rates) from probability distributions to produce distributions of total cost or schedule, from which confidence levels (e.g., P50, P80) are read.
- **Decision trees**: Model sequential decisions and chance events, choosing paths that maximize expected value or minimize expected loss.
- **Sensitivity analysis / tornado charts**: Rank inputs by their influence on an output metric.
- **Reliability metrics**: For a component with a constant failure rate $\lambda$, reliability over time $t$ is $R(t) = e^{-\lambda t}$, and mean time between failures is $MTBF = 1/\lambda$. Series systems multiply component reliabilities: $R_{sys} = \prod_{i=1}^{n} R_i$; a parallel (redundant) pair gives $R_{sys} = 1 - (1-R_1)(1-R_2)$.

### Risk Treatment Strategies

| Strategy | Description | Robotics/Automation Example |
| --- | --- | --- |
| **Avoid** | Remove the cause by changing scope, design, or plan | Drop a dexterous-manipulation requirement and use a proven suction gripper |
| **Mitigate (reduce)** | Lower likelihood and/or consequence | Add a second perception sensor modality; run early prototype trials in a relevant environment |
| **Transfer (share)** | Shift impact to a third party | Contractual warranties, insurance, fixed-price subcontracts, or certified off-the-shelf safety controllers |
| **Accept** | Consciously retain the risk, with or without contingency | Accept minor cosmetic wear on end effectors; hold schedule reserve for it |
| **Exploit / Enhance** (opportunities) | Increase likelihood or benefit of positive risk | Fund an early trial of a maturing vision model to gain performance headroom |
| **Contingency / Fallback** | Predefine a backup plan triggered by an indicator | Maintain a rule-based grasp planner as fallback if the learned planner misses accuracy thresholds |

**Safety-critical hierarchy of controls.** For hazards to people, robotics safety standards (e.g., ISO 12100) prescribe a priority order:

1. **Inherently safe design** (eliminate the hazard, limit forces and speeds by design)
2. **Safeguarding and protective measures** (fixed guards, light curtains, safety-rated monitored stop, speed and separation monitoring, power and force limiting)
3. **Information for use** (warnings, training, procedures, personal protective equipment)

Lower items on the hierarchy must not substitute for feasible items above them.

### Risk Register

The risk register is the central control artifact. Each entry should be complete, owned, and dated.

| Field | Content |
| --- | --- |
| ID | Unique identifier (e.g., R-042) |
| Title / Statement | Cause-event-effect statement |
| Category | Technical, schedule, cost, safety, supply chain, regulatory, organizational |
| Owner | Single accountable person |
| Likelihood / Consequence | Current ratings (inherent) |
| Score / Rating | Computed exposure |
| Proximity | When the risk could occur (lifecycle phase or date) |
| Treatment plan | Actions, responsible party, due date |
| Trigger / Indicator | Observable signal that the risk is increasing |
| Residual rating | Expected rating after treatment |
| Status | Open, mitigating, monitoring, closed, materialized |
| History | Dated change log of ratings and decisions |

### Example: Risk Register and Prioritization in a Robotic Cell Program

**Example**

A program is developing an automated palletizing cell with a collaborative robot arm, a vision-guided depalletizing function, and a supervisory controller. The following Python sketch computes exposure, ranks risks, and estimates a schedule contingency using Monte Carlo simulation.

```python
import random
from dataclasses import dataclass

@dataclass
class Risk:
    rid: str
    statement: str
    likelihood: int      # 1-5
    consequence: int     # 1-5
    owner: str
    prob: float          # probability of occurrence (0-1)
    delay_weeks_min: float
    delay_weeks_mode: float
    delay_weeks_max: float

    @property
    def score(self):
        return self.likelihood * self.consequence

risks = [
    Risk("R-01", "Vision model accuracy degrades under site lighting",
         4, 4, "Perception Lead", 0.50, 2, 4, 8),
    Risk("R-02", "Safety-rated controller delivery delayed by supplier",
         3, 4, "Procurement", 0.30, 3, 6, 12),
    Risk("R-03", "Cobot payload insufficient for heaviest SKU",
         2, 5, "Mechanical Lead", 0.15, 4, 8, 16),
    Risk("R-04", "Fleet software integration defects found late",
         3, 3, "Software Lead", 0.40, 1, 3, 6),
]

# Rank by qualitative score
for r in sorted(risks, key=lambda x: -x.score):
    print(f"{r.rid} score={r.score:2d}  {r.statement}")

# Monte Carlo schedule-contingency estimate
def simulate(risks, trials=20000, seed=7):
    rng = random.Random(seed)
    totals = []
    for _ in range(trials):
        total = 0.0
        for r in risks:
            if rng.random() < r.prob:
                total += rng.triangular(r.delay_weeks_min,
                                        r.delay_weeks_max,
                                        r.delay_weeks_mode)
        totals.append(total)
    totals.sort()
    p50 = totals[int(0.50 * trials)]
    p80 = totals[int(0.80 * trials)]
    return p50, p80

p50, p80 = simulate(risks)
print(f"Schedule contingency: P50={p50:.1f} wks, P80={p80:.1f} wks")
```

**Output**



```
R-01 score=16  Vision model accuracy degrades under site lighting
R-02 score=12  Safety-rated controller delivery delayed by supplier
R-03 score=10  Cobot payload insufficient for heaviest SKU
R-04 score= 9  Fleet software integration defects found late
Schedule contingency: P50=... wks, P80=... wks
```

The final line's numerical values depend on the random seed, sampling implementation, and Python version; they are not fixed. [Unverified] Exact output will vary between environments. The ranking lines are deterministic given the inputs. A team would typically hold schedule reserve at a confidence level (e.g., P80) chosen by governance policy, and assign treatment actions first to R-01 (for example, relevant-environment testing under variable lighting and a rule-based fallback planner).

### Integration with the Systems Engineering Lifecycle

Risk management is coupled with other systems engineering processes.

- **Requirements engineering**: Ambiguous, volatile, or unverifiable requirements are risk sources. Risk analysis can drive requirement clarification, derived safety requirements, and margins.
- **Architecture and trade studies**: Risk is a formal trade criterion. Architectural decisions (redundancy, modularity, use of commercial off-the-shelf components) are often risk treatments in themselves.
- **Technology maturity**: Technology Readiness Levels indicate where unproven critical technologies concentrate technical risk; each critical element below the target level should map to a risk entry and a maturation plan.
- **Verification and validation**: Test planning prioritizes verification of high-risk functions earlier ("fail early, fail cheap"). Verification results feed back to update likelihood ratings.
- **Configuration and change management**: Every approved change is assessed for new or altered risk.
- **Decision gates**: Reviews (SRR, PDR, CDR, TRR, operational readiness) require a current risk posture; entry and exit criteria commonly cap the number of unmitigated high risks. Thresholds are program-specific.
- **Project management**: Risk feeds cost and schedule reserves, and integrated master schedule risk analysis.

```mermaid
flowchart LR
    REQ[Requirements Engineering] <--> RISK[Risk Management]
    ARCH[Architecture and Trade Studies] <--> RISK
    TRL[Technology Maturity Assessment] --> RISK
    VV[Verification and Validation] <--> RISK
    CM[Configuration and Change Management] --> RISK
    RISK --> GATE[Decision Gates and Reviews]
    RISK --> PM[Cost and Schedule Reserves]
```

### Risk Categories in Robotics and Automation Projects

| Category | Typical Risks |
| --- | --- |
| Technical / performance | Immature algorithms, sensor limitations, actuator wear, real-time timing violations, sim-to-real gaps |
| Integration | Interface mismatches, protocol incompatibilities (fieldbus, ROS middleware versions), emergent system behavior |
| Safety and human factors | Contact hazards, unexpected motion, operator misuse, inadequate safeguarding, functional safety software faults |
| Cybersecurity | Compromised controllers or fleet servers, insecure remote access, supply-chain tampering (see IEC 62443 for industrial automation security) |
| Data and AI/ML | Distribution shift, biased or insufficient training data, model drift, lack of explainability for certification |
| Supply chain | Long-lead components, single-source suppliers, obsolescence, semiconductor shortages |
| Schedule and cost | Estimation optimism, dependency slips, scope creep |
| Regulatory and certification | Changing standards, notified-body delays, region-specific conformity requirements |
| Organizational | Key-person dependency, skill gaps, unclear ownership, stakeholder misalignment |
| Operational / environmental | Dust, temperature, vibration, network outages, layout changes at the customer site |

### Safety-Focused Risk Analysis Methods

- **FMEA / FMECA**: Enumerates failure modes per component, their local and system effects, causes, and detection controls; FMECA adds criticality ranking. Actions target high severity regardless of RPN alone, since RPN can understate severe but rare failures.
- **Fault Tree Analysis**: Decomposes a top event (e.g., "robot moves while person in cell") into logical combinations of basic events using AND/OR gates; supports computation of top-event probability from basic event rates. For independent basic events, an AND gate gives $P = \prod P_i$ and an OR gate gives $P = 1 - \prod (1 - P_i)$.
- **HAZOP**: Applies guidewords (no, more, less, reverse, late, early) to system functions or flows to discover deviations.
- **STPA (System-Theoretic Process Analysis)**: Models the system as control loops and identifies unsafe control actions and causal scenarios; well suited to software-intensive and autonomous systems where failures arise from unsafe interactions rather than component breakage.
- **Performance Level (PL) and Safety Integrity Level (SIL) determination**: ISO 13849 (PL a–e) and IEC 62061 / IEC 61508 (SIL 1–3 or 1–4) assign required integrity to safety functions based on severity, exposure frequency, and possibility of avoidance.
- **Risk assessment and reduction cycle (ISO 12100)**: Determine limits of the machine, identify hazards, estimate and evaluate risk, reduce risk, then re-evaluate, iterating until residual risk is acceptable.

### Monitoring, Metrics, and Reporting

**Key Points**

- **Risk burn-down**: Track total and per-category exposure over time; a healthy program shows exposure decreasing as treatments close and verification evidence accrues, with new risks still being identified.
- **Leading indicators**: Trigger metrics such as test pass rates for the vision function, supplier lead-time changes, open requirement changes, and unresolved integration defects.
- **Treatment effectiveness**: Compare planned versus actual residual ratings after actions complete.
- **Top-N reporting**: Report the top 5–10 risks to leadership with trend arrows, owners, and decisions required.
- **Risk-informed decision records**: Document decisions to accept, defer, or escalate, including the rationale and the authority approving them.
- **Escalation thresholds**: Define which ratings must be escalated to program, executive, or customer level.

### Common Pitfalls and Best Practices

**Common pitfalls**

- **Register as compliance artifact**: A register created for a review and never updated gives false assurance.
- **Vague risk statements**: Entries like "software may be late" lack cause, event, and effect, making them untreatable.
- **Mislabeling issues as risks** (or the reverse), leading to wrong management processes.
- **No owner or unrealistic treatment plans**: Actions without dates, resources, and verification criteria.
- **Optimism bias and anchoring**: Systematic underestimation of likelihood and consequence, especially for novel technology.
- **Ignoring correlations**: Risks that share a common cause (e.g., one supplier) can materialize together and invalidate independent-risk assumptions.
- **Over-reliance on matrices and RPN**: Ordinal multiplication can mask severe low-probability events.
- **Late safety analysis**: Deferring hazard analysis until after the design freezes constrains treatment to expensive, lower-order controls.
- **Treating mitigation as free**: Treatments consume budget and schedule and can create secondary risks.

**Best practices**

- Define scales, tolerances, and escalation rules in a **Risk Management Plan** before identification starts.
- Perform risk identification early and repeat at each lifecycle phase and after significant changes.
- Use multiple identification techniques to cover technical, programmatic, and safety perspectives.
- Prefer treatments that remove or reduce the hazard at the source (design changes) over procedural controls.
- Tie every high risk to a concrete verification activity and a decision date.
- Maintain independent review for safety-critical risk acceptance.
- Conduct post-project reviews and feed lessons learned into templates, checklists, and taxonomies.
- Where standards apply, retain traceability among hazards, safety requirements, design features, and verification evidence; specific compliance obligations vary by jurisdiction and application, so confirm applicable standards and regulations with qualified specialists.

**Conclusion**

Risk management converts uncertainty into managed, prioritized, and owned decisions across the systems engineering lifecycle. Effective practice combines a disciplined process (context, identify, analyze, evaluate, treat, monitor), well-formed risk statements, calibrated scales, quantitative methods where the stakes justify them, and domain-specific safety analysis for robotic systems that operate near people. When risk is used as a first-class input to requirements, architecture, verification planning, and gate decisions, teams can direct scarce effort to the highest-exposure items and make transparent choices about what to avoid, reduce, transfer, or accept.

**Related Topics**

- Technology Readiness Levels and Technology Maturation Plans
- Failure Modes and Effects Analysis (FMEA/FMECA) in detail
- Fault Tree Analysis and reliability block diagrams
- STPA and hazard analysis for autonomous systems
- Functional safety standards (ISO 13849, IEC 61508, IEC 62061)
- Machinery and robot safety standards (ISO 12100, ISO 10218, ISO/TS 15066)
- Cybersecurity risk management for industrial automation (IEC 62443)
- Quantitative schedule and cost risk analysis (Monte Carlo, JCL analysis)
- Risk-informed decision making and trade study methods
- Verification and validation planning driven by risk
- Supply chain risk and obsolescence management
- Safety cases and assurance argumentation