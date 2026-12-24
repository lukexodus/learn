## Stakeholder Management and Communications


### Overview

A **stakeholder** is any individual, group, or organization that can affect a digital transformation program or is affected by it. **Stakeholder management** is the discipline of identifying those parties, understanding their interests, influence, and attitudes, and deliberately shaping the relationship so the program gets the support, decisions, resources, and adoption it needs. **Communications management** is the planned flow of information to and from stakeholders: what is said, by whom, to whom, through which channel, how often, and with what feedback loop.

The two are linked but distinct:

| Aspect | Stakeholder Management | Communications Management |
| --- | --- | --- |
| Core question | Who matters, what do they need, and how must the relationship change? | What information must move, in which direction, and in what form? |
| Primary artifacts | Stakeholder register, influence map, engagement plan | Communication plan, message architecture, feedback log |
| Orientation | Relationships, power, attitudes, commitments | Content, channels, timing, comprehension |
| Success signal | Shifts in support, participation, and decisions | Understanding, trust, and behavior change |

In the context of **digital maturity and sustainability**, this discipline carries four specific responsibilities:

- **Maturity progression:** capabilities in data, process, technology, and culture only advance when the people who must change behavior understand, accept, and use them.
- **Value realization:** benefits materialize through adoption, so engagement and communication are direct inputs to benefits delivery, not support activities.
- **Sustainability legitimacy:** environmental goals (energy, emissions, e-waste, decommissioning) need visible sponsorship, honest reporting, and stakeholder input, or they are perceived as slogans.
- **Durability:** stakeholders who understand and own a capability keep funding and operating it after the program ends.

**Key Points**

- Stakeholder management is continuous. The register, map, and plan change as the program, the organization, and the people change.
- Influence and interest matter, but attitude, impact, and change load matter just as much for transformation programs.
- Communication is a two-way system. Listening channels and feedback loops carry as much weight as announcements.
- A message is only successful if it changes understanding or behavior. Volume of communication is not a measure of effectiveness.
- Communication about sustainability must be accurate, bounded, and verifiable, to avoid greenwashing and loss of trust.

---

### Stakeholder Management Process

```mermaid
flowchart TD
    A["Identify Stakeholders"] --> B["Analyze: Influence, Interest, Impact, Attitude"]
    B --> C["Prioritize and Segment"]
    C --> D["Plan Engagement and Communications"]
    D --> E["Execute: Inform, Consult, Involve, Collaborate"]
    E --> F["Measure: Sentiment, Adoption, Participation"]
    F --> G{"Gap between current and desired engagement?"}
    G -->|Yes| H["Adjust Approach"]
    H --> D
    G -->|No| I["Sustain and Embed"]
    I --> A
```

| Step | Key Activities | Primary Outputs |
| --- | --- | --- |
| Identify | Workshops, org charts, process maps, process owners, vendor and regulator lists | Stakeholder register |
| Analyze | Score influence, interest, impact, attitude, and dependencies | Stakeholder analysis, influence map |
| Prioritize | Segment into groups with different strategies | Segmentation and engagement priorities |
| Plan | Define target engagement level, messages, channels, owners | Engagement plan, communication plan |
| Execute | Briefings, workshops, demos, co-design, training, surveys | Engagement records, feedback log |
| Measure | Pulse surveys, adoption data, forum participation, issue trends | Engagement dashboard |
| Adjust | Re-plan for stakeholders who shift or are poorly served | Updated plan |
| Sustain | Hand relationships to business owners | Handover record |

---

### Identifying Stakeholders

Use several lenses so no group is missed. Hidden stakeholders (such as the staff who maintain a legacy process informally) often determine whether a transformation works.

| Category | Examples in a Public-Sector Digital Program |
| --- | --- |
| Governing and funding | Elected officials, council or board, executive sponsor, finance, oversight bodies |
| Business and process owners | Department heads, records officers, permit and licensing teams |
| End users (internal) | Clerks, administrators, inspectors, field staff |
| End users (external) | Citizens, businesses, community groups, advocacy organizations |
| Enabling functions | IT, security, data protection, procurement, legal, HR, facilities |
| Delivery partners | Vendors, integrators, consultants, other agencies |
| Regulators and auditors | Data protection authorities, audit offices, records authorities |
| Representative bodies | Unions or staff associations, professional associations |
| Sustainability and community | Environmental officers, local community, sustainability reporting teams |
| Affected indirectly | Neighboring agencies, downstream data consumers, suppliers of legacy services |

Techniques for discovery:

- Walk the end-to-end process and list every role that touches it, formally or informally.
- Trace data flows, and list every team that creates, reads, corrects, or depends on the data.
- Ask each identified stakeholder, "Who else will be affected, and who will care?"
- Review past programs for stakeholders who surprised the team late.
- Re-run identification at each roadmap wave, because impacted groups change as scope expands.

---

### Stakeholder Analysis

#### Core Attributes

| Attribute | Question | Scale Example |
| --- | --- | --- |
| Influence (power) | Can they make, block, or shape decisions and resources? | 1-5 |
| Interest | How much do they care about the outcome? | 1-5 |
| Impact | How much does the change alter their work, status, or workload? | 1-5 |
| Current attitude | Where do they stand now? | -2 (resistant) to +2 (champion) |
| Desired attitude | Where must they be for the program to succeed? | -2 to +2 |
| Dependency | What do we need from them, and by when? | Free text and date |
| Change capacity | How much additional change can they absorb? | 1-5 |

Combine them for prioritization. One simple priority score weights influence, impact, and the gap between desired and current attitude:

$$P_s = w_I\, I_s + w_M\, M_s + w_G\, \left( D_s - A_s \right), \qquad w_I + w_M + w_G = 1$$

$I_s$ is influence, $M_s$ is impact, $A_s$ is current attitude, and $D_s$ is desired attitude, each scaled to comparable ranges before combining. Large positive attitude gaps among influential or highly affected stakeholders indicate where engagement effort should concentrate. [Inference] The weights are a judgment call, so agree them with the sponsor and document them.

#### Power-Interest Grid

The grid segments stakeholders into four strategies.

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 440" width="780" height="440" role="img" aria-label="Power-interest grid for stakeholder segmentation">
<title>Power-Interest Grid (svg_diagram)</title>
<rect x="0" y="0" width="780" height="440" fill="#ffffff" />
<text x="390" y="24" text-anchor="middle" font-family="sans-serif" font-size="16" font-weight="bold" fill="#111827">Power-Interest Grid (svg_diagram)</text>
<rect x="90" y="45" width="300" height="160" fill="#fef9c3" stroke="#a16207" />
<rect x="390" y="45" width="300" height="160" fill="#dcfce7" stroke="#15803d" />
<rect x="90" y="205" width="300" height="160" fill="#e5e7eb" stroke="#6b7280" />
<rect x="390" y="205" width="300" height="160" fill="#dbeafe" stroke="#1d4ed8" />

<text x="100" y="65" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#713f12`">Keep satisfied</text>

<text x="100" y="82" font-family="sans-serif" font-size="11" fill="`#111827`">High power, lower interest</text>

<text x="400" y="65" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#14532d`">Manage closely</text>

<text x="400" y="82" font-family="sans-serif" font-size="11" fill="`#111827`">High power, high interest</text>

<text x="100" y="225" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#374151`">Monitor</text>

<text x="100" y="242" font-family="sans-serif" font-size="11" fill="`#111827`">Low power, lower interest</text>

<text x="400" y="225" font-family="sans-serif" font-size="13" font-weight="bold" fill="`#1e3a8a`">Keep informed</text>

<text x="400" y="242" font-family="sans-serif" font-size="11" fill="`#111827`">Low power, high interest</text>

<circle cx="170" cy="130" r="6" fill="#a16207" />
<text x="182" y="134" font-family="sans-serif" font-size="11" fill="#111827">Audit office</text>
<circle cx="300" cy="105" r="6" fill="#a16207" />
<text x="312" y="109" font-family="sans-serif" font-size="11" fill="#111827">Finance</text>
<circle cx="520" cy="110" r="6" fill="#15803d" />
<text x="532" y="114" font-family="sans-serif" font-size="11" fill="#111827">Executive sponsor</text>
<circle cx="610" cy="150" r="6" fill="#15803d" />
<text x="622" y="154" font-family="sans-serif" font-size="11" fill="#111827">Records head</text>
<circle cx="520" cy="290" r="6" fill="#1d4ed8" />
<text x="532" y="294" font-family="sans-serif" font-size="11" fill="#111827">Front-line staff</text>
<circle cx="620" cy="320" r="6" fill="#1d4ed8" />
<text x="632" y="324" font-family="sans-serif" font-size="11" fill="#111827">Citizen groups</text>
<circle cx="200" cy="300" r="6" fill="#6b7280" />
<text x="212" y="304" font-family="sans-serif" font-size="11" fill="#111827">Neighboring agencies</text>
<line x1="90" y1="365" x2="700" y2="365" stroke="#374151" stroke-width="2" />
<line x1="90" y1="365" x2="90" y2="40" stroke="#374151" stroke-width="2" />
<text x="390" y="390" text-anchor="middle" font-family="sans-serif" font-size="12" fill="#111827">Interest in the program (low to high)</text>
<text x="26" y="205" font-family="sans-serif" font-size="12" fill="#111827" transform="rotate(-90 26 205)">Power over the program (low to high)</text>

<text x="390" y="420" text-anchor="middle" font-family="sans-serif" font-size="11" fill="`#374151`">Positions are illustrative. Reassess each wave, since stakeholders move between quadrants as scope and context change.</text>

</svg>

The grid is a starting point and has known limits. It treats power as static and ignores attitude and impact. Front-line staff often sit in a "keep informed" quadrant by power but decide the program's outcome through daily adoption behavior, so supplement the grid with impact and attitude analysis.

#### Salience Model

The salience model classifies stakeholders by three attributes: **power** (ability to impose will), **legitimacy** (appropriateness of their claim), and **urgency** (time-sensitivity and criticality). Stakeholders holding all three are *definitive*. Those with two attributes are *dominant*, *dangerous*, or *dependent*, and those with one are *latent* (dormant, discretionary, or demanding). Use the model to reveal stakeholders whose claims are urgent and legitimate but who lack power, such as citizens affected by a service change.

#### Attitude and Commitment Mapping

Map each stakeholder's current and required position on a commitment curve:

| Level | Description | Typical Behavior |
| --- | --- | --- |
| Unaware | Does not know about the change | No action |
| Aware | Knows but does not understand | Questions, rumors |
| Understanding | Understands implications | Neutral, weighing options |
| Supportive | Accepts and will go along | Compliance |
| Committed | Actively helps | Advocacy, champion behavior |

The **engagement gap** is the distance between current and required level. Close gaps in order of priority, and do not spend effort raising people above the level the program needs.

#### Stakeholder Register

```yaml
stakeholder_register:
  version: 1.4.0
  as_of: 2027-03-31
  stakeholders:
    - id: S-001
      name: Records division staff
      category: end_users_internal
      owner: change-lead
      influence: 2
      interest: 4
      impact: 5
      current_attitude: -1
      desired_attitude: 1
      change_capacity: 2
      concerns:
        - job_security
        - workload_during_transition
        - skills
      needs:
        - role_based_training
        - clear_retirement_of_paper_process
      engagement_level: involve
      channels: [team_briefing, champion_network, floor_walks]
      next_touchpoint: 2027-04-12
      risks: [low_adoption, silent_resistance]
    - id: S-002
      name: Council finance committee
      category: governing_and_funding
      owner: executive-sponsor
      influence: 5
      interest: 3
      impact: 2
      current_attitude: 0
      desired_attitude: 1
      concerns: [run_costs, benefit_credibility]
      needs: [benefit_evidence, tranche_reports]
      engagement_level: consult
      channels: [quarterly_briefing, one_page_report]
      next_touchpoint: 2027-04-20
```

Recommended automated checks on the register:

- Every stakeholder has a named owner on the program team.
- Every stakeholder with desired attitude greater than current attitude has a planned touchpoint and an engagement approach.
- No stakeholder with influence at or above 4 is without a scheduled touchpoint in the next period.
- Concerns recorded in the register link to a response (message, design change, or mitigation).
- Register data is protected as personal and sensitive information, with access limited to those who need it.

---

### Engagement Strategy

#### Levels of Engagement

The IAP2 spectrum of public participation describes five levels, from least to most influence given to the stakeholder:

| Level | Promise to Stakeholder | Typical Techniques |
| --- | --- | --- |
| Inform | "We will keep you informed." | Bulletins, intranet, briefings, FAQs |
| Consult | "We will listen and tell you how input affected the decision." | Surveys, interviews, public comment, focus groups |
| Involve | "We will work with you so your concerns are reflected in options." | Workshops, design sessions, working groups |
| Collaborate | "We will incorporate your advice into decisions as far as possible." | Co-design teams, advisory committees, joint planning |
| Empower | "We will implement what you decide." | Delegated decisions, participatory budgeting |

Choose the level deliberately and state it honestly. Promising collaboration and delivering information-only messages destroys trust faster than being clear about the level from the beginning.

#### Matching Strategy to Stakeholder Type

| Stakeholder Type | Typical Concern | Strategy |
| --- | --- | --- |
| Sponsors and executives | Strategic outcomes, risk, cost | Frequent short briefings, decision-ready summaries, visible sponsorship asks |
| Middle managers | Workload, targets, accountability, loss of control | Early involvement, clear role in the change, tools to lead their teams |
| Front-line staff | Job security, skills, daily workload | Role-based training, champions, safe feedback, honest answers on impact |
| Technical teams | Architecture, technical debt, supportability | Design authority participation, clear standards, realistic timelines |
| Finance and procurement | Budget credibility, compliance | Transparent estimates, benefit evidence, early procurement dialogue |
| Regulators and auditors | Compliance, evidence | Early consultation, documented controls, scheduled reviews |
| Citizens and communities | Access, privacy, fairness, service continuity | Accessible channels, plain language, consultation, inclusive design |
| Vendors | Scope, payment, continuity | Governed partnership, clear escalation, shared goals |
| Unions and representatives | Terms, conditions, consultation duties | Formal consultation early, transparent change impact analysis |
| Skeptics and resistors | Legitimate concerns or lost status | Listen first, treat concerns as data, involve in testing |

#### Understanding Resistance

Resistance is information. It often signals unaddressed concerns, poor communication, legitimate design flaws, or excessive change load.

| Source of Resistance | Typical Signal | Response |
| --- | --- | --- |
| Lack of understanding | Rumors, repeated questions | Clear, repeated explanation of why, what, and when |
| Loss of status or control | Disengagement, delay tactics | Give meaningful roles, involve in design |
| Fear of job loss or deskilling | Anxiety, informal opposition | Honest statements on impact, reskilling paths |
| Skill and confidence gaps | Workarounds, avoidance | Training, practice time, peer support |
| Change fatigue | Cynicism, low attendance | Reduce load, sequence change, show completed benefits |
| Legitimate technical or process objections | Specific, evidence-based criticism | Investigate, fix, and report back |
| Misaligned incentives | Rational non-compliance | Adjust targets, recognition, and procedures |

Frameworks such as ADKAR (Awareness, Desire, Knowledge, Ability, Reinforcement) and Kotter's eight-step model give structured vocabularies for change. Their specifics vary by edition and source, so apply them as diagnostic aids and not as rigid sequences.

#### Change Load and Capacity

Stakeholders can only absorb so much change. For unit $u$ in period $t$ with change intensity $a_{i,u,t}$ from initiative $i$ and capacity $K_u$:

$$L_{u,t} = \sum_i a_{i,u,t}, \qquad L_{u,t} \le K_u$$

Use this load view to schedule communications and training as well as releases. A unit already at capacity may need fewer messages, more support, or a delayed rollout, because additional communication adds to the load.

---

### Communications Planning

#### Communication Objectives

State what each communication must achieve, in terms of understanding or behavior, not just distribution:

| Objective | Example |
| --- | --- |
| Awareness | 95% of affected staff know the go-live date and the reason for the change |
| Understanding | Staff can describe how their own tasks will change |
| Acceptance | Pulse survey shows at least 70% agreement that the change is necessary |
| Action | Staff complete training and use the new process by the stated date |
| Reinforcement | Positive stories and measured gains are shared after go-live |
| Feedback | Concerns reach the program team within an agreed response time |

#### Message Architecture

Build a small, consistent **message house** and adapt it per audience. All communications should trace back to it.

| Element | Content | Example |
| --- | --- | --- |
| Core narrative | Why change is needed and what future it creates | "Faster, more transparent public service with lower paper and energy use" |
| Pillars (3-4) | Main supporting themes | Service, simplicity, sustainability, support |
| Proof points | Evidence for each pillar | Pilot cycle time, measured paper reduction |
| Audience translations | What it means for each group | "For records staff: fewer manual routing steps, with training before go-live" |
| Calls to action | What each audience should do next | Attend training, register questions, use the new route |
| Honesty statements | Known unknowns and limits | "We do not yet know the final support hours, and will confirm by date X" |

Principles for good messages:

1. **Lead with why**, then what changes, when, and what support exists.
2. **Be specific about personal impact.** People read for "what happens to me."
3. **Be honest about uncertainty,** and say when more information will arrive.
4. **Use plain language** and avoid jargon, especially with citizens and non-technical staff.
5. **Repeat across channels.** Single exposure rarely changes behavior.
6. **Make the next step obvious.**
7. **Close the loop** by reporting what was heard and what changed as a result.

#### Channel Selection

| Channel | Strengths | Weaknesses | Best For |
| --- | --- | --- | --- |
| Face-to-face and team briefings | Trust, two-way dialogue | Time-consuming, inconsistent delivery | Sensitive or high-impact change |
| Leadership town halls | Visible sponsorship | One-way if poorly designed | Vision, milestones |
| Email and bulletins | Reach, record | Overload, low read rates | Notices, summaries |
| Intranet and knowledge base | Self-service, searchable | Passive | Reference, FAQs |
| Workshops and demos | Hands-on understanding | Limited capacity | Design input, training |
| Champion networks | Peer credibility, local feedback | Needs support and recognition | Adoption, rumor control |
| Surveys and pulse checks | Scalable measurement | Survey fatigue | Sentiment tracking |
| Dashboards | Transparency | May not be read | Performance reporting |
| Public portal and notices | Accessibility, accountability | Requires maintenance | Citizens, external audiences |
| Printed and in-person options | Inclusion where access is limited | Cost, environmental impact | Audiences with limited digital access |

Match channel richness to message complexity and sensitivity. Difficult or personal news travels best through leaders and managers face to face, while routine logistics suit lightweight channels.

#### Communication Plan

| Field | Description |
| --- | --- |
| Audience | Stakeholder group |
| Objective | Understanding, acceptance, or action target |
| Key message | From the message house |
| Channel | Primary and backup |
| Sender | Credible messenger (sponsor, line manager, peer, expert) |
| Timing | Date or trigger |
| Frequency | One-off or recurring |
| Feedback mechanism | Question route, survey, forum |
| Owner | Accountable person |
| Success measure | Metric and threshold |

```yaml
communication_plan:
  program: digital-transformation-program
  version: 2.0.0
  principles: [lead_with_why, be_specific_on_impact, close_the_loop]
  items:
    - id: C-014
      audience: records-division-staff
      objective: understanding
      message: "What changes in your daily routing tasks, and the support available"
      channel: team_briefing
      backup_channel: intranet_faq
      sender: records-division-head
      timing: 4_weeks_before_go_live
      repeat: weekly_until_go_live
      feedback: question_box_and_champion_network
      owner: change-lead
      success_measure:
        metric: comprehension_check_pass_rate
        threshold: ">= 0.80"
    - id: C-021
      audience: finance-committee
      objective: confidence_in_benefits
      message: "Benefit forecast, break-even adoption, and run-cost coverage"
      channel: one_page_report_and_briefing
      sender: executive-sponsor
      timing: quarterly
      feedback: committee_questions_logged_and_answered_within_10_days
      owner: transformation-office
      success_measure:
        metric: open_questions_closed_on_time
        threshold: ">= 0.90"
```

#### Choosing the Messenger

Credibility depends on the messenger as much as the content.

| Message Type | Best Messenger |
| --- | --- |
| Why the change matters, strategic direction | Executive sponsor |
| What changes in my team and tasks | Direct line manager |
| How to use it, practical tips | Peers, champions, trainers |
| Technical assurance, security, privacy | Subject matter experts |
| Bad news and difficult trade-offs | Senior leaders, in person |
| Evidence of results | Benefits owner, with data |

Line managers are the most trusted source of change information for most employees, so equip them with briefing packs, talking points, and answers to likely questions, and give them time to deliver them.

---

### Communications Across the Program Lifecycle

| Phase | Communication Focus | Typical Content |
| --- | --- | --- |
| Mobilize | Case for change and governance | Vision, scope, sponsor commitment, how to get involved |
| Design | Consultation and co-design | Options, trade-offs, how input shaped decisions |
| Pilot | Expectation setting and feedback | Purpose, limits, how to report issues, results |
| Scale and rollout | Readiness and adoption | Dates, training, support, rollback assurances, hypercare contacts |
| Go-live | Clarity and support | What to do now, where help is, known issues |
| Stabilize | Reinforcement | Early results, fixes made, recognition |
| Sustain | Embedding | Benefits, new norms, continuing improvement |
| Close or transition | Handover | New ownership, where to go for help, lessons |

**Readiness communication** before each wave should cover who is affected, what changes, what to do before go-live, where to get help, and what happens if something goes wrong. For critical cutovers, define the **incident communication** path in advance: who informs whom, within what time, and through which channel.

| Incident Severity | Audience | Initial Notice Target | Channel |
| --- | --- | --- | --- |
| Severity 1 (service down) | All affected users, sponsor, service owner | Within an agreed short interval (for example 15-30 minutes) | Multiple, including non-dependent backup channel |
| Severity 2 (major degradation) | Affected users, service owner | Within an agreed interval | Primary channel |
| Severity 3 (minor) | Support desk and affected users | Next business day | Ticket updates, bulletin |

Timings are illustrative and should be set from service levels and risk. Use a backup channel that does not depend on the system that failed.

---

### Communicating Sustainability and Benefits

Sustainability and benefits claims face more scrutiny than ordinary program updates, and errors damage trust in the whole program.

#### Principles for Credible Claims

| Principle | Practice |
| --- | --- |
| Measured, not asserted | Report from baselines and metering, in physical units, with the method |
| Bounded | State the system boundary (what is included and excluded) |
| Sourced | Name emission-factor sources and the year of data |
| Honest about uncertainty | Show ranges or confidence where measurements are estimates |
| Net of trade-offs | Include embodied emissions of new hardware and rebound effects |
| Consistent | Use the same definitions and units over time |
| Verifiable | Allow independent review or audit |
| Balanced | Report shortfalls and delayed benefits, along with successes |

For a footprint claim, state the calculation transparently:

$$\Delta E_{\text{CO2e}} = \left(Q_{\text{baseline}} - Q_{\text{current}}\right) \times EF$$

$Q$ is the activity quantity (such as kilowatt-hours or reams of paper) and $EF$ is the emission factor. For software services, the Software Carbon Intensity specification offers a per-unit rate:

$$SCI = \frac{(E \times I) + M}{R}$$

$E$ is energy consumed, $I$ is grid carbon intensity, $M$ is embodied emissions, and $R$ is the functional unit.

#### Greenwashing Risk Review

Before publishing a sustainability claim, check:

- Is the claim specific and backed by measured data?
- Is the baseline and time period stated?
- Are the boundaries and exclusions disclosed?
- Are embodied emissions, e-waste, and rebound effects addressed or acknowledged?
- Would an independent reviewer reach the same conclusion from the same data?
- Is there any implied claim ("green", "eco-friendly") not supported by the evidence?

Where the organization has formal disclosure obligations, align program claims with the scopes and definitions used there. Requirements vary by jurisdiction, so confirm with the relevant specialists.

#### Reporting Benefits to Stakeholders

Tailor benefits reporting to what each audience cares about:

| Audience | Emphasis |
| --- | --- |
| Governing body and finance | Realization versus plan, break-even position, run-cost coverage |
| Managers | Service performance, capacity freed, how freed capacity is redeployed |
| Staff | Tasks simplified, time saved, training results |
| Citizens | Faster service, access, transparency, privacy protections |
| Sustainability reviewers | Physical metrics, methods, boundaries |

Share early, small, measured wins promptly, because they build credibility, but label them as early evidence and do not extrapolate beyond what the data supports.

---

### Specific Stakeholder Contexts

#### Citizens and External Communities

- **Accessibility and inclusion:** provide non-digital or assisted options where digital access, language, disability, or literacy are barriers. Digital-by-default without alternatives excludes people.
- **Plain language and multiple languages:** match the language needs of the community.
- **Privacy and trust:** explain what data is collected, why, how long it is kept, and who can see it, in simple terms.
- **Consultation records:** publish what was heard and what changed in response.
- **Continuity:** announce service changes with enough notice, and keep legacy channels available during transition where needed.

#### Employees and Representative Bodies

- Check legal and agreement-based consultation obligations before announcing changes that affect roles, conditions, or locations. Rules vary by jurisdiction.
- Be honest about impact on roles, and publish retraining or redeployment support early.
- Involve representatives in impact assessment and training design.
- Avoid communicating decisions to the media or wider audiences before affected staff are informed.

#### Vendors and Partners

- Share a common plan and a single escalation path.
- Hold joint communication on incidents and releases, with consistent messages.
- Include communications duties and response times in contracts.

#### Executives and Governing Bodies

- Provide decision-ready briefings: the decision needed, options, recommendation, risks, and consequences of delay.
- Be early with bad news, with a proposed response. Surprises erode confidence faster than problems.
- Brief sponsors before major forums so they are not surprised in public.

#### Regulators and Auditors

- Engage early, document control design and decisions, and provide evidence packs aligned to their requirements.
- Maintain a single, version-controlled evidence repository.

---

### Feedback, Listening, and Measurement

#### Two-Way Channels

| Mechanism | Purpose |
| --- | --- |
| Pulse surveys | Track sentiment and understanding over time |
| Champion network reports | Local intelligence on concerns and rumors |
| Question and answer log | Capture, answer, and publish common questions |
| Floor walks and drop-in sessions | Informal listening |
| Support ticket analysis | Detect confusion and usability problems |
| Advisory panels | Structured input from representative groups |
| Anonymous channels | Safe reporting of sensitive concerns |
| Feedback on feedback | Report back what changed because of input |

Respond to feedback within a stated time, and publish what was done. People stop giving feedback when nothing visibly changes.

#### Metrics

| Category | Metric | Type |
| --- | --- | --- |
| Reach | Share of target audience reached by each key message | Leading |
| Understanding | Comprehension check pass rate, ability to explain personal impact | Leading |
| Sentiment | Net sentiment or agreement score on pulse surveys | Leading |
| Participation | Attendance at training, workshops, and consultations | Leading |
| Responsiveness | Median time to answer a question or concern | Leading |
| Adoption | Active users as a share of target population, legacy route retirement | Leading |
| Outcome | Benefits realized versus plan | Lagging |
| Trust | Stakeholder confidence in program leadership | Lagging |
| Efficiency | Communication effort per outcome achieved | Lagging |

#### Computing Engagement Gaps and Sentiment Trends

Quantifying the gap and trend turns engagement from opinion into evidence.

```python
from statistics import mean

stakeholders = [
    # id, name, influence(1-5), impact(1-5), current(-2..2), desired(-2..2)
    ("S1", "Records staff",       2, 5, -1, 1),
    ("S2", "Finance committee",   5, 2,  0, 1),
    ("S3", "Permits supervisors", 3, 4,  0, 2),
    ("S4", "Citizen advisory",    2, 3,  1, 1),
    ("S5", "IT operations",       4, 3,  1, 1),
]

W_INFLUENCE, W_IMPACT, W_GAP = 0.4, 0.3, 0.3
MAX_GAP = 4  # range of the attitude scale (-2..2)

def priority(inf, imp, cur, des):
    gap = max(des - cur, 0)
    return (W_INFLUENCE * inf / 5 + W_IMPACT * imp / 5 + W_GAP * gap / MAX_GAP)

ranked = sorted(stakeholders, key=lambda s: priority(s[2], s[3], s[4], s[5]), reverse=True)
for sid, name, inf, imp, cur, des in ranked:
    print(f"{sid} {name:<20} gap={des - cur:+d} priority={priority(inf, imp, cur, des):.2f}")

# Pulse-survey agreement trend (share agreeing, per wave)
agree = [0.52, 0.61, 0.66, 0.64]
deltas = [round(b - a, 2) for a, b in zip(agree, agree[1:])]
print("Agreement deltas:", deltas, "| mean change:", round(mean(deltas), 3))
```

**Output**

```text
S1 Records staff        gap=+2 priority=0.62
S3 Permits supervisors  gap=+2 priority=0.62
S2 Finance committee    gap=+1 priority=0.59
S5 IT operations        gap=+0 priority=0.50
S4 Citizen advisory     gap=+0 priority=0.40
Agreement deltas: [0.09, 0.05, -0.02] | mean change: 0.04
```

Records staff and permits supervisors tie for top priority because high impact and a two-step attitude gap outweigh lower influence. IT operations sits at its desired attitude but is influential, so it should be maintained and not neglected. The negative final delta in the survey trend, with the average still positive, is a signal worth investigating (for example, a new issue or a change-fatigue effect) before the next wave, since the mean can mask a recent downturn. Weights and scales are assumptions, so treat the ranking as a conversation aid and not an authoritative result.

#### Statistical Care with Surveys

For a survey proportion $\hat{p}$ from $n$ respondents, the approximate 95% margin of error is:

$$ME \approx 1.96 \sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

For $\hat{p} = 0.64$ and $n = 100$, $ME \approx 0.094$, so the true value plausibly lies between about 55% and 73%. A change from 0.66 to 0.64 in a sample of that size is well inside the noise. [Inference] Small units may have too few respondents for reliable proportions, so report counts and combine periods or groups where needed, while protecting anonymity.

---

### Governance of Stakeholder Engagement

| Element | Practice |
| --- | --- |
| Ownership | The Transformation Office maintains the register and plan, while accountable business owners own relationships with their own stakeholders |
| Forum link | The Benefits and Change Council reviews engagement metrics and change load, and the Program Board resolves conflicts |
| Escalation | Issues with senior stakeholders go to the sponsor, with a defined response time |
| Approvals | Messages with legal, financial, or sustainability claims receive review before release |
| Cadence | Weekly team-level touchpoints, monthly engagement review, quarterly register refresh |
| Records | Decisions about engagement and key commitments are logged, so promises are tracked |
| Privacy | Stakeholder analysis data, especially attitude ratings of named individuals, is sensitive and access controlled |

| Activity | Sponsor | Transformation Director | TO | Change Lead | Business Owner | Sustainability Lead |
| --- | --- | --- | --- | --- | --- | --- |
| Approve engagement strategy | A | R | C | R | C | C |
| Maintain stakeholder register | I | A | R | R | C | C |
| Deliver executive and board communications | A/R | R | R | C | C | C |
| Deliver team-level communications | I | C | C | R | A | I |
| Run feedback channels | I | C | C | A/R | C | I |
| Approve sustainability claims | I | C | C | C | C | A/R |
| Report engagement metrics | I | A | R | R | C | C |

---

### Crisis and Difficult Communications

Programs encounter delays, outages, cost overruns, data incidents, and leadership changes. Plan for them before they occur.

| Principle | Practice |
| --- | --- |
| Speed with accuracy | Acknowledge quickly, state what is known and unknown, give the next update time |
| Own the narrative | Communicate from the program, and do not let rumors fill the gap |
| Lead with impact on people | What it means for them and what they should do |
| Single voice | One authorized spokesperson and consistent facts across channels |
| Regular updates | Keep to promised update times even if there is nothing new |
| Follow-up | Share cause, correction, and prevention afterwards |
| Legal and privacy review | For data incidents, follow notification obligations and timelines in the applicable law |

**Prepare templates** for outage, delay, data incident, and rollback notices, with pre-approved wording and a named approver, so that response time is minutes and not days.

---

### Common Failure Modes

| Failure Mode | Symptom | Mitigation |
| --- | --- | --- |
| Announcement-only communication | Messages go out, but nothing changes | Add feedback loops, comprehension checks, and behavior metrics |
| Late engagement | Surprise and resistance near go-live | Engage early and tie engagement to each roadmap wave |
| Stakeholder list never updated | New impacted groups discovered late | Refresh the register each wave |
| Treating all stakeholders equally | Wasted effort and missed priority groups | Segment by influence, impact, and attitude gap |
| Ignoring middle managers | Teams receive mixed messages | Equip and involve managers as primary messengers |
| Jargon and tool-focused messages | Low comprehension | Plain language, task-based explanations |
| Over-communication | Message fatigue, ignored updates | Manage change load, consolidate, and target |
| Promising more than delivered | Cynicism and distrust | State the engagement level honestly and report outcomes |
| Hidden bad news | Late discovery and credibility loss | Early, specific disclosure with a plan |
| Digital exclusion | Citizens or staff cannot participate | Assisted and non-digital options, accessibility testing |
| Greenwashing | Unsupported or unbounded environmental claims | Measured, sourced, bounded claims with independent review |
| Sponsor absence | Mixed signals about priority | Defined sponsor actions and visible participation |
| Resistance treated as obstruction | Valid concerns ignored | Log, investigate, and respond to concerns as design inputs |
| No sustained ownership | Relationships lapse after the program ends | Hand over relationships and channels to business owners |
| Sensitive data mishandled | Stakeholder profiles leak or are misused | Access control and data minimization in the register |

---

**Key Points**

- Identify stakeholders broadly, analyze them by influence, impact, attitude, and capacity, and refresh the analysis at each roadmap wave.
- Prioritize effort where influence or impact is high and the gap between current and required engagement is large.
- Choose the engagement level deliberately and honestly, from inform to empower.
- Build communications from a message architecture, use credible messengers (especially line managers), match channels to message complexity, and always include feedback loops.
- Manage change load, because stakeholders and units have finite capacity to absorb change.
- Measure understanding, sentiment, participation, and adoption, and treat resistance as information.
- Communicate sustainability and benefits with measured, sourced, bounded, and independently verifiable evidence.
- Plan difficult and crisis communications in advance, and hand over stakeholder relationships to business owners before the program closes.

**Conclusion**

Stakeholder management and communications convert a technically sound roadmap into organizational change that sticks. By identifying who matters, understanding what they need, matching engagement to their influence and impact, and communicating honestly through credible messengers and two-way channels, a program earns the decisions, resources, and adoption that benefits depend on. When sustainability and benefits claims are measured, bounded, and verifiable, and when relationships are handed to accountable business owners, the trust built during the program persists after the transformation team has gone. The scales, weights, thresholds, and timings in this reference are illustrative and should be calibrated to the organization's culture, legal obligations, risk profile, and the specific needs of its stakeholders.

**Related Topics**

- Organizational change management models (ADKAR, Kotter)
- Change impact assessment and change capacity planning
- Business case development and benefits realization management
- Transformation office and program governance
- User adoption measurement and digital adoption analytics
- Accessibility, digital inclusion, and inclusive service design
- Public participation and consultation frameworks (IAP2)
- Risk communication and crisis communication planning
- Sustainability reporting, greenwashing risk, and GHG Protocol accounting
- Training design and train-the-trainer models
- Vendor and partner management