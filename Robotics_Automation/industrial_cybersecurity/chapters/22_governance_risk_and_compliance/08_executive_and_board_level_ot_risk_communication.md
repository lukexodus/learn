## Executive and Board Level OT Risk Communication


### Overview

Executive and board level OT risk communication is the discipline of translating technical operational technology (OT) and industrial control system (ICS) cyber risk into decision-relevant information for senior leadership and directors. Boards and executives are accountable for strategy, risk appetite, capital allocation, and oversight, but they typically lack the engineering background to interpret asset inventories, protocol details, or vulnerability counts. Effective communication connects OT cyber risk to what leadership already governs: safety, production continuity, regulatory standing, financial performance, reputation, and strategic objectives.

**Key Points**

- The purpose of board communication is to enable decisions (approve funding, set risk appetite, direct priorities, challenge management), not to demonstrate technical depth.
- OT risk should be framed in terms of consequences to people, environment, production, customers, and compliance. Technical detail is supporting evidence, not the headline.
- Directors have oversight duties, not operational duties. Communication should support informed oversight and appropriate challenge, while management retains accountability for execution.
- Several regimes explicitly expect leadership involvement in cyber risk oversight (for example, management-body accountability under NIS2 and governance disclosure under SEC rules). [Unverified] Confirm current obligations with counsel for each jurisdiction.

### Why OT Risk Is Hard to Communicate

| Challenge | Description | Communication Response |
| --- | --- | --- |
| Technical opacity | Terms such as PLC, DCS, Purdue level, and zones and conduits are unfamiliar | Use plain language and analogies, and define unavoidable terms once |
| Safety and availability priority | Leaders may assume IT-style responses (patch immediately) apply | Explain constraints such as outage windows and safety validation |
| Low incident visibility | Absence of reported incidents may reflect limited detection | State visibility limits explicitly, and avoid presenting silence as safety |
| Long asset lifecycles | Equipment may operate for decades with limited update paths | Present lifecycle risk and multi-year replacement or mitigation plans |
| Physical consequences | Cyber events can cause harm beyond data loss | Anchor scenarios in safety, environmental, and operational outcomes |
| Fragmented ownership | OT risk spans engineering, operations, IT, and security | Present a single accountable owner and a unified view |
| Uncertainty | Frequencies and impacts are difficult to estimate precisely | Use ranges, scenarios, and stated confidence rather than false precision |

### Audience Needs

| Audience | Primary Concerns | Preferred Content | Typical Cadence |
| --- | --- | --- | --- |
| Board of directors or supervisory board | Oversight, fiduciary duty, strategic and legal exposure | Risk posture, trends, residual risk versus appetite, key decisions needed | Quarterly or semi-annually, plus event-driven updates |
| Audit and risk committee | Assurance, control effectiveness, compliance | Metrics, audit results, exceptions, independent assessments | Quarterly |
| Chief executive and executive committee | Business continuity, investment, accountability | Scenario impact, program progress, resource requests | Monthly or quarterly |
| Chief financial officer | Financial exposure, insurance, capital allocation | Loss ranges, insured versus retained risk, cost-benefit | Quarterly and at budget cycles |
| Chief operating officer and plant leadership | Production, safety, workforce | Operational impact, maintenance windows, site scorecards | Monthly |
| General counsel and compliance | Regulatory duties, disclosure, liability | Obligations register, incident readiness, exception status | Quarterly |
| Chief information security officer and OT security lead | Program execution | Detailed dashboards, drill-down | Ongoing |

**Key Points**

- Tailor depth and format to each audience, but keep numbers and narrative consistent across audiences.
- Directors commonly value concise material, so a one-page summary with an appendix for detail is more effective than a long technical deck.

### Core Communication Principles

1. **Lead with the decision or message**: State the conclusion, the ask, and the consequence of inaction at the start.
2. **Speak in business and safety terms**: Convert technical findings into operational, financial, safety, and regulatory impact.
3. **Show trend and context**: A number without a baseline, target, or trend is hard to interpret.
4. **Quantify with honesty**: Use ranges and confidence levels. Distinguish measured data from estimates.
5. **Be balanced**: Present progress and residual risk. Overly alarming or overly reassuring messaging both damage credibility.
6. **Keep it consistent**: Use stable definitions and metrics so trends remain meaningful over time.
7. **Be actionable**: Every risk item should link to an owner, an option set, a cost, and a timeline.
8. **Avoid jargon and fear**: Use plain language. Reference real incidents as lessons rather than for dramatic effect.

### Structuring the Message

A widely used structure is a concise narrative with four parts:

| Part | Content | Example |
| --- | --- | --- |
| Situation | Where the organization stands relative to appetite | "Residual OT cyber risk at three of eight plants exceeds our stated appetite." |
| Impact | Consequences in business and safety terms | "A prolonged outage at these plants could halt roughly 40 percent of output for one to three weeks." |
| Options | Choices with cost, benefit, and tradeoff | "Option A: segment and monitor now. Option B: phased replacement over three years." |
| Recommendation and ask | What leadership is asked to decide | "Approve funding for Option A, with Option B evaluated at next budget cycle." |

The figures above are illustrative.

### Translating Technical Findings into Business Language

| Technical Finding | Executive Translation |
| --- | --- |
| Flat network between IT and OT | A compromise of the office network could reach production systems, so a routine IT incident could become a plant shutdown |
| End-of-life operating systems on control workstations | The vendor no longer provides fixes, so we rely on isolation and monitoring, and the exposure grows each year |
| Unmanaged vendor remote access | Third parties can connect without our oversight, and we cannot always confirm who accessed what |
| No tested restore of controller configurations | If systems were corrupted, recovery time is uncertain and could extend an outage |
| Limited OT monitoring coverage | We may not detect an intrusion quickly, so absence of alerts does not prove absence of threats |
| Shared operator accounts | Actions on critical systems cannot always be attributed to a person, which weakens investigation and accountability |
| Unpatched PLC firmware | Known weaknesses exist, and compensating controls are needed until an outage window allows updates |

### Risk Quantification for Leadership

#### Expected Loss and Ranges

A scenario-based expected annual loss can be expressed as:

$$EAL = \sum_{i=1}^{n} f_i \cdot L_i$$

where $f_i$ is the estimated annual frequency of scenario $i$ and $L_i$ is its estimated loss. Because both inputs are uncertain, present ranges (for example, low, expected, and high cases) rather than single values.

For a simple return-on-security-investment view, the risk reduction achieved by a control set can be compared with its cost:

$$ROSI = \frac{(EAL_{before} - EAL_{after}) - C_{control}}{C_{control}}$$

where $C_{control}$ is the annualized cost of the control set.

**Example**

Scenario: ransomware spreading into a production network.

| Case | Annual Frequency | Loss | Expected Annual Loss |
| --- | --- | --- | --- |
| Low | 0.02 | $2 million | $40,000 |
| Expected | 0.05 | $6 million | $300,000 |
| High | 0.10 | $15 million | $1,500,000 |

Suppose segmentation and monitoring cost $250,000 per year and reduce the expected-case frequency to 0.02:

$$EAL_{after} = 0.02 \times 6{,}000{,}000 = 120{,}000$$



$$ROSI = \frac{(300{,}000 - 120{,}000) - 250{,}000}{250{,}000} = -0.28$$

On the expected case alone the investment does not pay back financially, but under the high case the reduction is much larger, and the analysis omits safety, regulatory, and reputational factors that are hard to monetize. Leaders should see this sensitivity rather than a single verdict. All figures are illustrative.

**Key Points**

- [Speculation] Precise-looking frequencies for OT cyber events often rest on thin data, so present them as informed estimates and state assumptions.
- Include non-financial impacts (safety, environmental, regulatory, reputational) alongside monetary figures.
- Quantitative models support discussion, and they should not be presented as predictions.

### Metrics and Dashboards for Executives

| Category | Executive-Level Indicator | Why It Matters |
| --- | --- | --- |
| Exposure | Number of critical processes with unmitigated high-risk exposure | Shows where consequences concentrate |
| Coverage | Percent of critical zones with OT monitoring and inventory coverage | Indicates visibility and detection ability |
| Resilience | Percent of critical systems with tested restore within target recovery time | Links to outage duration |
| Access | Percent of remote access through controlled, multi-factor paths | Reflects a common attack route |
| Hygiene | Trend in end-of-life assets and mitigation currency | Shows accumulating or reducing debt |
| Response | Time to detect and time to contain (median, with sample size) | Indicates response capability |
| Governance | Overdue audit findings and exceptions | Shows accountability and follow-through |
| Compliance | Status against applicable standards and regulators | Indicates legal exposure |
| Financial | Insured versus retained loss for key scenarios | Clarifies residual financial exposure |
| Outcome | Security-related downtime and incidents by severity | Lagging view of impact |

**Key Points**

- Limit board views to roughly five to ten indicators, with drill-down available on request.
- Show target lines, thresholds, and direction of travel, and use consistent color conventions.
- Note data limitations openly, for example estimated denominators or partial coverage.

### Risk Appetite and Tolerance Statements

Boards set risk appetite, and management operates within tolerances. For OT, appetite statements are most useful when linked to operational and safety outcomes.

| Element | Example Wording (Illustrative) |
| --- | --- |
| Appetite | "We have very low appetite for cyber events that endanger safety or the environment." |
| Tolerance (availability) | "Unplanned cyber-related outage of any critical process should not exceed 48 hours." |
| Tolerance (recovery) | "Critical control system recovery capability should meet defined recovery time objectives, verified annually." |
| Tolerance (governance) | "High-severity findings must be remediated or formally risk-accepted within defined periods." |

Communication should show current position against these statements and flag breaches with proposed responses.

### Communication Flow

```mermaid
flowchart TD
    A[Technical data: assessments, monitoring, audits, incidents] --> B[OT security and engineering analysis]
    B --> C[Translate to business impact and scenarios]
    C --> D[Compare with risk appetite and tolerances]
    D --> E[Executive committee review]
    E --> F[Board or committee pack: summary plus decisions requested]
    F --> G[Board discussion and challenge]
    G --> H{Decision or direction}
    H -- Approve --> I[Fund and assign owners]
    H -- Request more information --> B
    H -- Accept residual risk --> J[Document risk acceptance and review date]
    I --> K[Track progress and report back]
    J --> K
    K --> A
```

### The Board Pack

#### Recommended Contents

| Section | Purpose |
| --- | --- |
| One-page summary | Headline posture, key changes, decisions requested |
| Risk heatmap or scenario view | Top OT risk scenarios with impact ranges and status |
| Appetite comparison | Current position versus appetite and tolerances |
| Key indicators | Small set of trended metrics |
| Program progress | Milestones, budget status, delivery risks |
| Incident and near-miss summary | Notable events, response performance, lessons |
| Regulatory and compliance status | Obligations, audit results, upcoming changes |
| Insurance position | Coverage, exclusions, retained exposure |
| Third-party risk | Critical suppliers and integrator exposure |
| Decisions and asks | Explicit resolutions or directions required |
| Appendix | Technical detail for reference |

#### One-Page Summary Template

```plaintext
OT Cyber Risk Summary - [Quarter]

Overall posture:      [Within / Approaching / Exceeding] risk appetite
Change since last:    [Improved / Stable / Deteriorated] - one-sentence reason
Top risks:            1) [Scenario, impact range, trend]
                      2) [Scenario, impact range, trend]
                      3) [Scenario, impact range, trend]
Progress:             [Key milestones delivered / delayed]
Notable events:       [Incidents or near misses, response outcome]
Compliance:           [Status and upcoming obligations]
Insurance:            [Coverage status, key gaps]
Decisions requested:  [Specific approvals or directions]
Confidence level:     [High / Medium / Low] with data limitations noted
```

### Presenting Risk Scenarios

Scenario narratives convey consequence more effectively than lists of vulnerabilities.

**Example**

Scenario: loss of control system availability at a critical production site.

| Element | Description |
| --- | --- |
| Trigger | Malware spreads from the corporate network through a shared remote access path |
| Business impact | Production halted for one to three weeks, with contract penalties and lost sales |
| Safety and environment | Plant moves to a safe state, and no injury is expected under design safeguards, though recovery involves manual operation risk |
| Regulatory | Sector regulator and securities disclosure obligations likely triggered |
| Current controls | Segmentation partially in place, monitoring in two of five zones, backups untested |
| Residual risk | Above appetite for this site |
| Options | Complete segmentation and monitoring (cost and timeline), test restores, and revise vendor access |
| Decision | Approve funding and timeline |

Values and descriptions are illustrative.

**Key Points**

- Use credible scenarios drawn from the organization's own processes and consistent with public incident patterns.
- Avoid presenting worst-case scenarios alone, and show a plausible range.
- Distinguish safety-system protection (which is designed to bring processes to a safe state) from the security of the control network, so leaders understand both.

### Handling Questions and Challenge

Directors are expected to ask probing questions. Preparation improves the quality of the dialogue.

| Typical Question | Guidance for Response |
| --- | --- |
| "Are we secure?" | Explain that security is a matter of managed risk, and give posture relative to appetite rather than a yes or no |
| "Could this happen to us?" | Describe credible scenarios, existing controls, and residual exposure |
| "How do we compare with peers?" | Use benchmark data with caveats about comparability, and avoid overclaiming |
| "What is the worst case?" | Present a bounded worst-case with assumptions, plus the plausible range |
| "What would we do in an incident?" | Summarize the response plan, roles, exercise results, and decision authority |
| "What are we not seeing?" | Acknowledge monitoring and visibility gaps and the plan to address them |
| "Is insurance enough?" | Show insured versus retained exposure and notable exclusions |
| "What does compliance tell us?" | Explain that compliance shows requirement conformance at a point in time, not resilience |
| "Where is the money going, and what does it buy?" | Link spend to risk reduction, milestones, and indicators |

### Board Education and Engagement

- **Onboarding briefings**: A short primer on OT, its differences from IT, and the organization's critical processes.
- **Site visits**: Tours of control rooms and plants make abstract risk tangible.
- **Tabletop exercises with executives**: Practice disclosure decisions, shutdown authority, regulatory notification, and communications under time pressure.
- **Independent perspectives**: Periodic external assessments or advisory input provide assurance beyond management's own reporting.
- **Regular cadence**: Scheduled updates and clear escalation triggers for events between meetings.

**Key Points**

- Board familiarity with the organization's specific OT footprint improves oversight quality. [Inference] Directors who have visited operational sites tend to ask more targeted questions, though this varies by individual.
- Exercises expose decision-making gaps that documents alone do not reveal.

### Event-Driven Communication

| Trigger | Communication |
| --- | --- |
| Significant incident or near miss | Prompt notification to designated executives, followed by structured updates through the incident lifecycle |
| Material change in threat landscape | Short briefing with implications and any adjustments to plans |
| New regulation or major standard change | Summary of obligations and readiness gaps |
| Major audit finding or exception | Escalation of high-severity findings with remediation plan |
| Significant change in operations (acquisition, new site, major system change) | Assessment of risk implications |
| Breach of a risk tolerance | Explicit escalation with proposed response |

Escalation criteria and communication paths should be pre-agreed and tested, so that timing pressure does not override judgment. Incident communications must align with regulatory and disclosure obligations, and should be reviewed by legal counsel.

### Visual Communication

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 260" role="img" aria-label="Risk versus appetite by site">
<title>OT Risk Position Against Appetite by Site (svg_diagram)</title>
<rect width="700" height="260" fill="#ffffff" />
<text x="350" y="24" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">OT Risk Position Against Appetite by Site (svg_diagram)</text>
<line x1="120" y1="50" x2="120" y2="210" stroke="#1a1a1a" stroke-width="2" />
<line x1="120" y1="210" x2="670" y2="210" stroke="#1a1a1a" stroke-width="2" />
<line x1="120" y1="110" x2="670" y2="110" stroke="#dc2626" stroke-width="2" stroke-dasharray="6 4" />
<g font-family="sans-serif" font-size="11" fill="#1a1a1a">
<text x="112" y="214" text-anchor="end">Low</text>
<text x="112" y="58" text-anchor="end">High</text>
<text x="668" y="104" text-anchor="end" fill="#dc2626">Risk appetite threshold</text>
</g>
<g font-family="sans-serif" font-size="12" fill="#1a1a1a" text-anchor="middle">
<rect x="160" y="150" width="60" height="60" fill="#86efac" />
<text x="190" y="230">Plant A</text>
<rect x="260" y="130" width="60" height="80" fill="#86efac" />
<text x="290" y="230">Plant B</text>
<rect x="360" y="80" width="60" height="130" fill="#fca5a5" />
<text x="390" y="230">Plant C</text>
<rect x="460" y="100" width="60" height="110" fill="#fde68a" />
<text x="490" y="230">Plant D</text>
<rect x="560" y="60" width="60" height="150" fill="#fca5a5" />
<text x="590" y="230">Plant E</text>
</g>
<text x="395" y="252" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#444444">Illustrative residual risk by site. Green within appetite, yellow near threshold, red above.</text>
</svg>

**Key Points**

- Visuals should clarify, not decorate. Heatmaps, trend lines, and threshold charts are widely understood by directors.
- Avoid overloaded diagrams such as full network architectures in the main pack. Place them in an appendix.
- Ensure visuals carry a legend, date, and data source.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Excess technical detail | Disengagement, poor decisions | Lead with business impact and keep detail in appendices |
| Fear-based messaging | Short-term attention, long-term credibility loss | Balanced, evidence-based framing |
| Reassuring without evidence | False confidence, later surprise | Show data limitations and residual risk |
| Vanity metrics | Misleading picture | Choose indicators tied to risk and decisions |
| Inconsistent numbers across audiences | Loss of trust | Single source of truth for metrics |
| No clear ask | Discussion without outcome | Include explicit decisions requested |
| Ignoring safety and operations perspective | Unrealistic recommendations | Involve operations and safety leaders in preparing material |
| Treating compliance as security | Blind spots | Present both compliance status and risk posture |
| Hiding bad news | Delayed decisions, greater harm | Escalate early with options |
| One-off reporting | Poor oversight continuity | Regular cadence with trend continuity |
| Overpromising outcomes | Unmet expectations | State assumptions, uncertainty, and dependencies |

### Implementation Roadmap

1. **Identify stakeholders and needs** for the board, committees, and executives.
2. **Define risk appetite and tolerances** with the board, linked to safety, availability, and compliance outcomes.
3. **Select a compact indicator set** with stable definitions and data owners.
4. **Develop scenarios** from critical processes, with impact ranges and stated assumptions.
5. **Create templates**: one-page summary, dashboard, and scenario sheet.
6. **Establish cadence and escalation triggers**, including event-driven reporting.
7. **Prepare presenters**, pairing the security lead with operations or engineering representatives.
8. **Run executive tabletop exercises** to test decisions and communications.
9. **Collect feedback** from directors and refine the format.
10. **Review annually** and after major incidents, regulatory changes, or strategic shifts.

### Conclusion

Effective executive and board level OT risk communication converts technical complexity into decision-ready information anchored in safety, continuity, financial, and regulatory consequences. It relies on plain language, scenarios, honest quantification with stated uncertainty, a compact and stable set of indicators, explicit comparison with risk appetite, and clear decisions requested. Regular cadence, prepared responses to challenge, executive exercises, and consistent escalation paths build the trust and shared understanding that oversight requires. Because OT cyber risk is uncertain and evolving, the goal is informed, ongoing governance rather than a claim of certainty or a single point-in-time assurance.

**Related Topics**

- Defining and quantifying OT cyber risk appetite and tolerance
- Cyber risk quantification methods and scenario modeling
- Key risk indicators and dashboards for OT programs
- Executive tabletop exercises for OT incidents
- Board oversight duties and regulatory expectations for cyber governance
- Cyber incident disclosure and regulatory reporting obligations
- Cyber insurance considerations for OT risk
- Maturity models and OT security metrics
- Business case development and cost-benefit analysis for OT security investment
- Third-party and supply chain risk reporting to leadership