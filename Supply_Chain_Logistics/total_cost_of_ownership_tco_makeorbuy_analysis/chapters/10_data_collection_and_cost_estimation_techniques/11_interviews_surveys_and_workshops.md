## Interviews, Surveys, and Workshops

### Overview

Interviews, surveys, and workshops are the three primary primary-research techniques used to gather cost data, usage assumptions, and qualitative risk factors during a Total Cost of Ownership (TCO) or Make-or-Buy analysis. Where financial systems and vendor quotes provide hard, quantitative inputs, these three methods surface information that is not recorded anywhere: tacit knowledge held by staff, informal workarounds, hidden support burdens, and stakeholder risk tolerance. They are typically used together, in a sequence, rather than as interchangeable alternatives.

### Role in the TCO / Make-or-Buy Process

TCO models depend on cost categories such as acquisition, implementation, operations, support, training, and decommissioning. Many of these categories — particularly labor-hours for support, informal maintenance effort, and change-management cost — are poorly captured in ERP or accounting systems. Interviews, surveys, and workshops close this gap by eliciting estimates directly from the people who do the work.

**Key Points**

- Interviews yield deep, qualitative detail from a small number of subject-matter experts (SMEs).
- Surveys yield broad, quantifiable data across a large population at low marginal cost per respondent.
- Workshops yield consensus-based estimates and surface disagreements between stakeholder groups in real time.
- All three are subject to well-documented cognitive biases (anchoring, optimism bias, social desirability bias) that must be controlled for in the data collection design.

### Interviews

#### Purpose

Structured or semi-structured one-on-one (or small-group) conversations with SMEs — system administrators, help-desk staff, procurement officers, finance business partners — to extract cost figures and qualitative context that do not exist in any system of record.

#### Types

- **Structured interviews**: Fixed question set, asked identically to every respondent. Produces comparable, tabulable data; suited to quantitative cost elicitation (e.g., "How many hours per week do you spend patching this system?").
- **Semi-structured interviews**: A question guide with room for follow-up probing. Suited to exploratory cost discovery, where the analyst does not yet know which cost categories are material.
- **Unstructured interviews**: Open-ended exploratory conversation, typically used early in scoping to identify which cost drivers exist before a structured instrument is designed.

#### Design Considerations

- Interview SMEs across every lifecycle role touched by the asset: acquisition (procurement), deployment (IT/engineering), operations (admins), support (help desk), and exit (compliance/legal for decommissioning).
- Use anchoring-neutral question phrasing. Asking "Is it about 10 hours a week?" primes the respondent toward 10; prefer open numeric elicitation ("How many hours per week, on average?").
- Record a range (low/likely/high) per cost driver rather than a single point estimate — this range becomes the input distribution for later Monte Carlo or three-point (PERT) cost modeling.
- Triangulate: interview at least two independent roles per cost category (e.g., both the admin and their manager) to detect systematic over- or under-reporting.

**Example**

An analyst evaluating a "build" option for an internal ticketing system interviews the current help-desk lead:

| Question | Response (low / likely / high) |
| --- | --- |
| Hours/week spent on manual data entry due to lack of automation | 3 / 5 / 8 |
| Hours/month spent on ad hoc reporting requests | 4 / 6 / 10 |
| Estimated annual cost of after-hours incident response | $2,000 / $3,500 / $6,000 |

These figures feed directly into the "hidden operating cost" line of the TCO model for the status-quo (do-nothing) baseline.

#### Strengths and Limitations

- **Strengths**: High information density; allows probing of "why," not just "how much"; can uncover cost drivers unknown to the analyst in advance.
- **Limitations**: Not statistically representative; time-intensive (typically 45–90 minutes per interview plus synthesis); [Unverified] interviewer skill materially affects data quality, and inexperienced interviewers may inadvertently lead the respondent.

### Surveys

#### Purpose

Structured, self-administered instruments distributed to a larger population to quantify cost drivers, usage patterns, or satisfaction/risk perception at scale, where interviewing every individual is impractical.

#### Design Considerations

- **Question types**: Closed-ended (Likert scales, numeric entry, multiple choice) for statistical aggregation; a small number of open-ended items for qualitative color.
- **Sampling**: Define the population (e.g., "all licensed users of System X") and either survey the full population (census) or draw a statistically valid sample. For cost-per-user metrics, a census is preferable when feasible because self-selection bias in voluntary surveys tends to skew toward extreme users (very satisfied or very frustrated).
- **Instrument piloting**: Pilot the survey on 5–10 people before full distribution to catch ambiguous wording, and to estimate completion time.
- **Response rate management**: [Inference] Low response rates (commonly under 30% for internal corporate surveys) can introduce non-response bias; consider incentives, executive sponsorship of the survey request, and short completion time (under 10 minutes) to improve participation.

#### Common Metrics Collected

- Time-on-task for recurring activities (used to derive labor cost via loaded hourly rate)
- Frequency of workaround usage (proxy for hidden inefficiency cost)
- Number of support tickets raised per respondent per period
- Perceived reliability / downtime frequency
- Willingness-to-pay or price sensitivity (for build vs. buy trade-off framing)

**Example**

A 5-point Likert survey question feeding a Make-or-Buy risk register:

> "How often does the current tool fail to meet your needs, requiring a manual workaround?"
>
> 1 = Never … 5 = Daily

If 40% of 200 respondents select 4 or 5, the analyst can estimate an aggregate workaround burden:

$$C_{workaround} = n \times f \times t \times r$$

Where $n$ is number of affected users, $f$ is workaround frequency (events/year), $t$ is average time per workaround (hours), and $r$ is the fully loaded hourly rate.

#### Strengths and Limitations

- **Strengths**: Scales to large populations at low marginal cost; produces quantifiable, statistically analyzable data; anonymity can reduce social-desirability bias relative to face-to-face interviews.
- **Limitations**: Cannot probe "why" in real time; poorly worded questions cannot be corrected after distribution; [Inference] self-reported time estimates are commonly subject to recall bias and tend toward round numbers (e.g., "about 5 hours") rather than precise figures.

### Workshops

#### Purpose

Facilitated group sessions — often using techniques such as Delphi estimation, planning poker, or structured brainstorming — that bring multiple stakeholder groups together to build consensus cost estimates, surface disagreements, and validate assumptions drawn from prior interviews and surveys.

#### Common Formats

- **Cost-estimation workshops**: Cross-functional groups (finance, IT, procurement, end users) jointly build or validate the TCO cost breakdown structure (CBS).
- **Delphi technique**: Anonymous, iterative rounds of estimation with facilitator-summarized feedback between rounds, used to reduce dominance bias from senior participants.
- **Assumption/risk workshops**: Focused specifically on identifying and scoring risks (e.g., vendor lock-in, integration complexity) that will be applied as contingency loadings in the TCO model.

#### Design Considerations

- Assign a neutral facilitator who is not a stakeholder in the make-or-buy decision, to reduce the risk of the workshop being steered toward a predetermined outcome.
- Use silent/anonymous initial estimation (e.g., written or digital submission) before open discussion, then discuss outliers — this mitigates anchoring and groupthink relative to open "shout it out" estimation.
- Timebox each cost category discussion (e.g., 15–20 minutes) to prevent a small number of participants from dominating the session.
- Document dissenting estimates explicitly rather than forcing false consensus; a wide range of opinion on a cost driver is itself a risk signal for the TCO model.

**Example — Delphi-style Workshop Flow**

```mermaid
flowchart TD
    A[Round 1: Anonymous written estimate per participant] --> B[Facilitator aggregates and anonymizes results]
    B --> C[Results shared with group: median, range, rationale summaries]
    C --> D[Round 2: Participants revise estimates privately]
    D --> E{Convergence within tolerance?}
    E -- No --> B
    E -- Yes --> F[Final consensus estimate recorded in TCO model]
```

#### Strengths and Limitations

- **Strengths**: Builds organizational buy-in for the final TCO figures (important for Make-or-Buy decisions that require executive sign-off); surfaces conflicting assumptions before they become disputed later; effective for eliciting risk contingency percentages.
- **Limitations**: Resource-intensive to schedule (requires simultaneous availability of multiple stakeholders); vulnerable to groupthink and status-based dominance if not carefully facilitated; [Inference] results can be sensitive to facilitator skill and session design.

### Comparing the Three Techniques

| Dimension | Interviews | Surveys | Workshops |
| --- | --- | --- | --- |
| Sample size | Small (5–15 SMEs) | Large (population or statistical sample) | Medium (5–20 stakeholders in a room) |
| Data type | Rich qualitative + point estimates | Quantifiable, structured | Consensus-based estimates |
| Cost per data point | High | Low | Medium |
| Best suited for | Discovering unknown cost drivers | Quantifying known cost drivers at scale | Validating and reconciling estimates across groups |
| Bias risks | Interviewer leading, small-N generalization | Non-response bias, recall bias | Groupthink, anchoring, dominance bias |
| Typical TCO use | Baseline hidden-cost discovery | Labor-hour and frequency inputs | Risk contingency and final sign-off |

### Integration into the TCO Cost Model

A common workflow sequences all three methods:

```mermaid
flowchart LR
    A[Unstructured/semi-structured interviews] --> B[Identify candidate cost drivers]
    B --> C[Structured survey to full population]
    C --> D[Quantify cost drivers at scale]
    D --> E[Cross-functional workshop]
    E --> F[Reconcile, apply risk contingency, finalize TCO inputs]
```

Each stage narrows the estimate: interviews generate hypotheses about what costs exist, surveys measure how large those costs are across the population, and workshops reconcile conflicting figures into a single defensible number with an agreed contingency margin.

### Common Pitfalls

- Treating a single interview or a low-response survey as statistically conclusive rather than directional.
- Failing to capture a low/likely/high range, forcing false precision into the TCO model.
- Running workshops without anonymous pre-estimation, allowing the most senior voice in the room to anchor the group.
- Not triangulating data sources — using survey self-reports as the sole input for a cost category without cross-checking against system logs or interview data where available.
- Omitting the decommissioning/exit lifecycle stage from data collection scope, leading to systematic underestimation of long-term TCO.

**Next Steps / Related Topics**

- Cost Breakdown Structure (CBS) Development
- Three-Point (PERT) and Monte Carlo Cost Estimation
- Vendor Quotes and RFP-Based Cost Data Collection
- Historical/Analogous Cost Estimation
- Risk Register Construction for Make-or-Buy Analysis
- Bias Mitigation Techniques in Cost Elicitation
- Building the Baseline (Status-Quo) Cost Model