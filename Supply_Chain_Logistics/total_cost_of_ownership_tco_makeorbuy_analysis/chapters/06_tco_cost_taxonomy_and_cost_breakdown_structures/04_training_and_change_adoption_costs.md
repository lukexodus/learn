## Training and Change Adoption Costs


### Overview

**Training and change adoption costs** are the costs of preparing people, processes, and organizational structures to use a new asset, system, product, or service effectively. They include the direct cost of building and delivering training, the time trainees spend away from productive work, the cost of communication and stakeholder engagement, process and role redesign, adoption support, and the productivity loss that accompanies any transition. In a lifecycle-oriented Cost Breakdown Structure (CBS), they appear primarily in the Implementation/Transition branch (for example, codes `3.12` Training and `3.13` Change Management) and recur in smaller form in the Operation branch (onboarding, refreshers, continuous learning).

These costs matter in TCO and Make-or-Buy analysis for five reasons:

1. **They are frequently omitted or understated.** Vendor quotes often include a limited number of training days, while the trainee's time, internal trainer effort, curriculum tailoring, and adoption support are absent from budgets. The **opportunity cost of trainee time** is usually the largest component and is rarely recorded in any ledger.
2. **They differ structurally between alternatives.** A make alternative built around existing tools and skills may require little training, whereas a buy alternative that introduces new workflows, a new interface, or a new vendor relationship may require substantial reskilling. A managed-service alternative may reduce training for operations staff but introduces new skills in vendor management and service governance.
3. **They determine whether projected benefits are realized.** Adoption is the link between a technically successful implementation and realized value. Under-investment can produce low usage, workarounds, and error rates that increase downstream operating, support, and quality costs. The cost of training is deterministic; its effect on benefits is uncertain and should be modeled through scenarios.
4. **They recur throughout the lifecycle.** Staff turnover, role changes, product upgrades, and process changes create continuing training needs. Treating training as a one-time implementation cost understates lifecycle cost.
5. **They carry hidden labor, productivity, and capability effects.** Learning curves, temporary productivity dips, error rates, supervisor time, and knowledge loss on outsourcing are real costs that seldom appear as line items.

**Key Points**

- Total training cost = **direct costs** (design, delivery, materials, tools) + **indirect costs** (trainee time, trainer time, supervisor time, facilities) + **productivity effects** (learning curve losses) + **adoption support costs** (change management, coaching, hypercare).
- **Trainee opportunity cost** commonly exceeds the visible external training fee, and it scales with headcount and hours.
- Costs must be split into **one-time (initial rollout)** and **recurring (sustainment)** components, and time-phased.
- Costs must be estimated symmetrically for **every alternative**, including "make" and "status quo".
- **Adoption risk** links cost to benefit and should be represented through low, base, and high adoption scenarios.
- Accounting treatment of training and change costs differs by framework and jurisdiction. Under many frameworks, training is expensed rather than capitalized, but verify with finance.

---

### Scope and Boundary Definition

#### Terminology

| Term | Definition | Typical Context |
| --- | --- | --- |
| **Training** | Structured activities that transfer knowledge and skills for using or operating the solution | All domains |
| **Knowledge transfer** | Transfer of design, operational, and maintenance knowledge from vendor or project team to the receiving organization | Equipment, systems, outsourced services |
| **Change management** | The structured approach to preparing, equipping, and supporting individuals and groups to adopt a change | Organizational transitions |
| **Change adoption** | The degree to which affected people actually use the new solution as intended | Benefit realization |
| **Onboarding** | Training for new hires or new users after initial rollout | Operation phase |
| **Reskilling / upskilling** | Building new or deeper capabilities to meet changing job requirements | Workforce planning |
| **Train-the-trainer** | Training a small group of internal trainers who then train the wider population | Large user populations |
| **Learning curve** | The rate at which performance improves with experience | Productivity modeling |
| **Adoption curve** | The pattern over time of the proportion of intended users actively using the solution | Benefit modeling |
| **Hypercare / floor support** | Elevated support in the period following go-live | Stabilization |
| **Super-user / change agent / champion** | Local expert who supports peers | Adoption support |

#### Boundaries

| Boundary | Guidance |
| --- | --- |
| **Training versus Implementation labor** | Training of end users and operators belongs here. Training of the project team on the tools they need to implement (for example, integrator certification) belongs to project management or the relevant implementation element. |
| **Initial training versus recurring training** | Initial rollout training is a transition cost. New-hire onboarding, annual refreshers, and post-upgrade retraining are operation costs and should be recorded in the Operation branch with their own drivers. |
| **Training versus vendor package** | Vendor-included training days are still costs to the buyer (in the price) and must be separated from the license or equipment price for like-for-like comparison. |
| **Change management versus project management** | Communication, stakeholder engagement, and adoption support are change management. Scheduling, budgeting, and risk tracking are project management. |
| **Adoption support versus maintenance/support** | Time-limited hypercare and coaching after go-live are transition costs. Steady-state help desk and support are operation costs. |
| **Cash cost versus opportunity cost** | Trainee time and productivity dips are typically opportunity costs (no cash outlay beyond existing payroll). They must be tagged and reported separately from cash costs. |
| **Capital versus expense** | Many accounting frameworks require training and change management costs to be expensed as incurred, even when the underlying asset is capitalized. Confirm with finance. |

```mermaid
flowchart TD
    A[Change Identified] --> B[Stakeholder & Impact Analysis]
    B --> C[Training Needs Analysis]
    C --> D[Curriculum & Material Design]
    D --> E[Trainer Preparation / Train-the-Trainer]
    E --> F[Delivery: Classroom, Virtual, On-the-Job, E-Learning]
    F --> G[Assessment & Certification]
    G --> H{Competency Achieved?}
    H -- No --> I[Remedial Training / Coaching]
    I --> G
    H -- Yes --> J[Go-Live & Hypercare]
    J --> K[Adoption Monitoring & Reinforcement]
    K --> L[Sustainment: Onboarding, Refreshers, Updates]
    L --> C
```

---

### Cost Element Taxonomy

The following reference taxonomy uses the CBS structure and can be adapted to the numbering scheme in use. Elements marked **(Recurring)** also appear in the Operation branch.

#### Training Cost Elements

| CBS Code | Element | Description | Cost Nature | Common Driver |
| --- | --- | --- | --- | --- |
| 3.12.1 | Training needs analysis | Role-based analysis of skills gaps, audience segmentation, learning objectives | Labor | Number of roles, sites |
| 3.12.2 | Curriculum and content development | Course design, manuals, e-learning modules, simulations, job aids, quick reference guides | Labor, tooling, external fees | Content hours, modules, languages |
| 3.12.3 | Training environment and tooling | Sandbox or training instances, simulators, demo equipment, learning management system | Licenses, infrastructure | Number of concurrent learners, environments |
| 3.12.4 | Trainer preparation (train-the-trainer) | Certification and preparation of internal trainers or super-users | Labor, fees | Number of trainers |
| 3.12.5 | Delivery costs | Instructor fees, facilities, travel, equipment hire, platform fees | External and internal | Sessions, delivery format |
| 3.12.6 | Trainee time (opportunity cost) | Wages and lost output of employees while attending training | Opportunity cost | Trainees x hours x loaded rate |
| 3.12.7 | Supervisor and coordination time | Scheduling, backfill management, attendance tracking, coaching follow-up | Internal labor | Number of groups, sessions |
| 3.12.8 | Backfill and temporary cover | Overtime, temporary staff, or contractors covering for trainees | Cash | Trainee hours, coverage policy |
| 3.12.9 | Assessment and certification | Tests, practical assessments, certification fees, licensing of operators | Fees, labor | Trainees, certification scope |
| 3.12.10 | Documentation and knowledge base | Standard operating procedures, runbooks, wiki, video libraries | Labor, tooling | Documentation scope |
| 3.12.11 | Vendor knowledge transfer | Shadowing, structured handover from vendor to internal team, embedded expertise | Vendor fees, internal labor | Duration, number of experts |
| 3.12.12 | Localization and accessibility | Translation, cultural adaptation, accessible formats | Fees | Languages, formats |
| 3.12.13 | Recurring training (Recurring) | New-hire onboarding, refreshers, retraining after upgrades | Labor, fees | Turnover rate, release cadence |

#### Change Adoption Cost Elements

| CBS Code | Element | Description | Cost Nature | Common Driver |
| --- | --- | --- | --- | --- |
| 3.13.1 | Change impact assessment | Analysis of how roles, processes, and structures change | Labor | Number of impacted groups |
| 3.13.2 | Stakeholder engagement and communication | Communication plan, town halls, newsletters, sponsor briefings, feedback channels | Labor, media | Audience size, duration |
| 3.13.3 | Process and role redesign | Redesign of workflows, procedures, job descriptions, responsibility matrices | Labor | Number of processes, roles |
| 3.13.4 | Organizational restructuring effects | Reorganization, severance, redeployment, recruitment for new roles | Cash, labor | Headcount change |
| 3.13.5 | Change network and champions | Selection, support, and time allowance for super-users and champions | Labor, opportunity cost | Number of champions, time allocation |
| 3.13.6 | Adoption coaching and floor support | Coaches and floor walkers assisting users at go-live | Labor | Users supported, duration |
| 3.13.7 | Resistance management | Targeted interventions for resistant groups, escalation, incentives | Labor | Resistance level |
| 3.13.8 | Incentives and recognition | Adoption bonuses, recognition programs | Cash | Population, program design |
| 3.13.9 | Adoption measurement and reinforcement | Usage analytics, surveys, pulse checks, reinforcement campaigns | Labor, tooling | Metrics, frequency |
| 3.13.10 | Productivity dip and learning curve loss | Temporary output reduction as users learn the new solution | Opportunity cost | Dip depth, duration, affected population |
| 3.13.11 | Error and rework during learning | Higher error rates, rework, quality escapes in the early period | Cash and opportunity cost | Error rate, unit cost of error |
| 3.13.12 | Extended support burden | Additional help desk and peer support demand in early period | Labor | Ticket volume |

---

### Detailed Discussion of Major Cost Elements

#### Trainee Time: The Dominant Hidden Cost

The most significant and most frequently omitted training cost is the time of the people being trained.

$$C_{trainee} = N_{trainees} \times H_{train} \times R_{loaded}$$

where $N_{trainees}$ is the number of people trained, $H_{train}$ is hours of training per person, and $R_{loaded}$ is the fully loaded hourly cost (salary, benefits, taxes, and applicable overhead). Whether this counts as a **relevant cost** depends on the decision frame:

| Situation | Treatment |
| --- | --- |
| Staff are paid regardless and no backfill is needed, and output lost is genuinely negligible | Opportunity cost is low, but should still be recorded as a tagged, non-cash item |
| Staff output has measurable value (production, billable hours, service levels) | Include lost contribution margin as an opportunity cost |
| Backfill or overtime is required | Include the incremental cash cost of cover |
| Training occurs outside working hours | Include overtime pay or time-off-in-lieu costs |

For a frame that focuses on financial cash flows, only backfill and incremental payments are included. For an economic TCO frame, trainee time at loaded cost is included. Both views should be available by tagging.

**Lost output variant** (when the value of an hour of work exceeds its cost):

$$C_{trainee,econ} = N_{trainees} \times H_{train} \times V_{h}$$

where $V_h$ is the value contribution per productive hour. Using $V_h$ rather than $R_{loaded}$ is appropriate when output is capacity-constrained and each hour lost cannot be recovered.

#### Curriculum and Content Development

Content development cost depends on format, fidelity, and reuse.

$$C_{dev} = \sum_{f} \left( L_f \times E_f \times R_{dev} \right)$$

where $L_f$ is the number of finished learning hours in format $f$, $E_f$ is the development effort ratio (development hours per finished learning hour), and $R_{dev}$ is the developer's hourly rate. Effort ratios vary greatly by format. [Inference] Practitioners commonly report that instructor-led material requires far fewer development hours per delivered hour than interactive e-learning or simulation, and that highly interactive content is the most expensive. Exact ratios differ by source, complexity, and team maturity, so they should be calibrated from organizational history rather than adopted from generic figures.

| Format | Development Cost | Delivery Cost per Learner | Scalability | Best For |
| --- | --- | --- | --- | --- |
| Instructor-led (classroom) | Moderate | High (instructor, facility, travel) | Low | Complex, hands-on, high-stakes skills |
| Virtual instructor-led | Moderate | Moderate | Medium | Distributed teams, moderate complexity |
| Self-paced e-learning | High | Very low | Very high | Large populations, stable content |
| Simulation / digital twin | Very high | Low to moderate | High | Safety-critical or expensive-to-fail tasks |
| On-the-job / coaching | Low | High (expert time) | Low | Tacit skills, small groups |
| Job aids / quick reference | Low | Very low | High | Support and reinforcement |
| Blended | Moderate to high | Moderate | Medium to high | Most enterprise rollouts |

**Break-even analysis for format choice:** a higher-development, lower-delivery format becomes cost-efficient above a certain audience size.

$$N^{*} = \frac{C_{dev,B} - C_{dev,A}}{c_{del,A} - c_{del,B}}$$

where format A is the low-development, high-delivery-cost option and format B is the high-development, low-delivery-cost option, and $c_{del}$ is the per-learner delivery cost. Above $N^{*}$ learners, format B has lower total cost, ignoring learning effectiveness differences.

#### Delivery Costs

Delivery cost depends on the number of sessions and per-session cost.

$$C_{delivery} = N_{sessions} \times \left( C_{instructor} + C_{facility} + C_{travel} + C_{materials} \right)$$

with the number of sessions determined by class size:

$$N_{sessions} = \left\lceil \frac{N_{trainees}}{S_{class}} \right\rceil$$

where $S_{class}$ is the class size and $\lceil \cdot \rceil$ is the ceiling function. Because of the ceiling, cost is a **step function** of trainee count. Shift patterns, geographic dispersion, and language needs often force smaller or duplicate sessions than the theoretical minimum, and the model should reflect this.

#### Train-the-Trainer and Super-User Model

For large user populations, a train-the-trainer approach shifts delivery from external instructors to internal trainers, reducing per-learner cost at the price of trainer preparation, dilution risk, and dependence on trainer quality.

$$C_{TtT} = C_{prep} + N_{trainers} \times H_{prep} \times R_{trainer} + N_{sessions} \times C_{internal,session}$$

The model should compare the train-the-trainer cost profile with direct vendor delivery, including quality risk (inconsistent messaging, trainer turnover).

#### Vendor Knowledge Transfer

For buy and outsourced alternatives, knowledge transfer from the vendor is a critical and often underpriced element. It includes shadowing, documentation review, joint operation periods, and structured handover of runbooks and tacit knowledge. Elements include:

- Vendor expert time (often billed separately after included days are used)
- Internal staff time in shadowing and receiving handover
- Overlap periods where two teams operate
- Documentation and runbook production
- Retention of key internal staff during the transition

For **make alternatives**, the analogue is the internal handover from the development team to operations, which is often neglected because both teams are "internal" and no invoice is raised.

For **outsourcing alternatives**, there is also **knowledge loss cost**: capabilities that leave the organization and would be costly to rebuild. This is difficult to quantify and is best represented as a tagged qualitative risk item plus a scenario (for example, a rebuild cost estimate if the service is later reinsourced).

#### Productivity Dip and Learning Curve Loss

Even well-trained users are less productive in the first period after go-live. The productivity dip is a direct economic cost of change.

A simple model represents relative productivity $P(t)$ relative to baseline productivity of 1.0 (for example, exponential recovery):

$$P(t) = 1 - d \times e^{-kt}$$

where $d$ is the initial productivity dip (for example, a fraction of baseline lost at go-live), $k$ is the recovery rate, and $t$ is time since go-live. The cumulative productivity loss over horizon $T$ for a population is:

$$L = N_{users} \times V_{period} \times \int_{0}^{T} d\, e^{-kt}\, dt = N_{users} \times V_{period} \times \frac{d}{k}\left(1 - e^{-kT}\right)$$

where $V_{period}$ is the value of baseline output per user per unit time. The depth $d$ and recovery rate $k$ depend on solution complexity, training quality, user experience, and support quality, and must be calibrated from pilots or comparable projects. [Speculation] Any general claim about typical dip depth or recovery duration is unlikely to hold across contexts, so use pilot data or organizational history where available.

**Learning curve alternative (Wright's law form):** for repetitive tasks, time per unit falls by a fixed percentage each time cumulative output doubles.

$$T_n = T_1 \times n^{b}, \qquad b = \frac{\ln(\text{learning rate})}{\ln 2}$$

where $T_n$ is the time for the $n$-th unit, $T_1$ is the time for the first unit, and the learning rate is a fraction (for example, 0.85 indicates 15 percent reduction per doubling). This is suited for manufacturing and repeated procedural tasks, and the excess time relative to the steady-state time is the learning-curve cost.

#### Errors, Rework, and Quality Escapes

During the learning period, error rates rise. The cost is:

$$C_{err} = N_{transactions} \times \left( e_{new} - e_{base} \right) \times c_{err}$$

where $e_{new}$ is the elevated error rate during learning, $e_{base}$ is the steady-state error rate, and $c_{err}$ is the average cost of correcting an error (including customer impact where relevant). In safety-critical settings, insufficient training can lead to incidents with severe, non-linear costs, which should be modeled through risk analysis and not through linear error rates alone.

#### Change Management Costs

Change management activities scale with the **magnitude of change** and the **number of impacted people**, not only with headcount.

$$C_{CM} = \sum_{g} N_g \times m_g \times c_{unit}$$

where $N_g$ is the number of people in impacted group $g$, $m_g$ is a change-magnitude multiplier for that group (higher for groups whose daily work changes fundamentally), and $c_{unit}$ is a baseline per-person cost of change support. Magnitude multipliers should be defined in the CBS dictionary using a rating scale (for example, low, medium, high) and calibrated from experience.

| Change Magnitude | Characteristics | Cost Implication |
| --- | --- | --- |
| Low | Minor interface or procedural change, no role change | Communication and short training |
| Medium | New workflows, some role adjustments | Structured training, coaching, super-users |
| High | Fundamental role change, new skills, redeployment or reduction | Extensive support, restructuring costs, resistance management |

**Organizational restructuring effects** (severance, redeployment, recruitment) are legitimate cost elements when the alternative changes headcount or skills. They are especially relevant in **outsourcing decisions**, where transfer of staff to the provider, severance, and retention payments can be material. Legal and employment-law requirements differ by jurisdiction, so treat these as estimates requiring specialist verification.

#### Adoption Risk and Benefit Linkage

Adoption determines how much of the projected benefit is realized. A simple linkage:

$$B_{realized,t} = B_{potential,t} \times A_t$$

where $A_t \in [0,1]$ is the adoption rate at time $t$. Adoption typically follows an S-shaped curve (for example, logistic):

$$A_t = \frac{A_{max}}{1 + e^{-s(t - t_0)}}$$

where $A_{max}$ is the maximum sustained adoption (may be below 1 if some usage never happens), $s$ is the steepness, and $t_0$ is the midpoint time. Higher investment in training and change management generally increases $A_{max}$ and steepens the curve, but with diminishing returns, and the relationship should be modeled via scenarios rather than assumed formulaically.

| Scenario | Adoption Assumption | Training and Change Investment | Comment |
| --- | --- | --- | --- |
| Low adoption | Slow ramp, plateau below full use | Minimal | Higher operating cost from workarounds, lower benefits |
| Base adoption | Planned ramp, near-full plateau | Planned | Reference case |
| High adoption | Fast ramp, full use | Enhanced | Higher up-front cost, earlier benefits |

Cost of low adoption includes benefit shortfall, parallel legacy operation, shadow systems, and increased support demand. These are real TCO effects even if they do not appear in the training budget.

---

### Recurring and Lifecycle Training Costs

Initial rollout is not the end of training cost. Recurring elements include:

| Recurring Element | Driver | Model |
| --- | --- | --- |
| New-hire onboarding | Turnover rate, hiring growth | $N_{new} = N_{users} \times \tau + \Delta N_{growth}$ |
| Refresher and compliance training | Regulatory or policy requirement, frequency | Annual cost per learner x population |
| Post-upgrade and release training | Release cadence, change magnitude per release | Cost per release x releases per period |
| Role transitions | Internal mobility rate | Fraction of users per period retrained |
| Knowledge base maintenance | Content volatility | Fixed annual effort |
| Trainer and super-user retention | Turnover among trainers | Replacement and recertification cost |

Annual onboarding cost for a population with turnover rate $\tau$:

$$C_{onboard,year} = \left( N_{users} \times \tau + \Delta N_{growth} \right) \times \left( H_{onb} \times R_{loaded} + c_{materials} \right)$$

**Cloud and subscription solutions** raise a specific issue: frequent vendor-driven releases create continuous retraining and communication needs that were less common with infrequent major upgrades. The TCO model should include a per-release adoption effort, even if each release is small.

**Sustainment horizon:** discounted present value of recurring training over the analysis horizon:

$$PV_{train,rec} = \sum_{t=1}^{T} \frac{C_{onboard,t} + C_{refresh,t} + C_{release,t}}{(1+r)^t}$$



---

### Estimating Approaches

| Method | Description | Best Used When | Limitations |
| --- | --- | --- | --- |
| Bottom-up (role-based) | Learners per role x hours per role x rates, plus development and delivery | Roles and curriculum defined | Requires needs analysis |
| Parametric | Cost per trainee, cost per training hour, cost per user (for example, training cost per seat) | Repeated rollouts | Requires calibration data |
| Analogous | Scale from past comparable rollouts | Early stage | Depends on comparability |
| Vendor quotation | Fixed price for included training | Late stage | Excludes internal time |
| Percentage-of-project | Training and change as a proportion of implementation or total program cost | Very early, low-detail | Weakly justified, needs calibration |
| Three-point estimate | Optimistic, most likely, pessimistic for uncertain elements | High uncertainty | Requires expert input |
| Pilot-based | Measure learning time and dip in a pilot group and extrapolate | Large rollouts | Pilot may not be representative |

**Percentage-of-project heuristics:** some practitioners allocate a proportion of program cost to training and change management. [Speculation] Any single quoted percentage is unlikely to generalize across solutions, industries, and organizational maturity levels, and it can hide the specific drivers that differ between alternatives. Where used, derive ratios from your own completed programs and treat them as a sanity check rather than the primary estimate.

**Three-point estimate:**

$$E = \frac{O + 4M + P}{6}, \qquad \sigma \approx \frac{P - O}{6}$$



---

### Time-Phasing and Present Value

Training and change costs are concentrated in the period immediately before and after go-live, with a tail of reinforcement and recurring costs.

| Period | Typical Activities |
| --- | --- |
| Pre go-live (months before) | Needs analysis, content development, environment setup, communication start, train-the-trainer |
| Go-live window | Main delivery wave, floor support, cutover coaching |
| Post go-live (first months) | Hypercare, coaching, productivity dip, reinforcement |
| Steady state | Onboarding, refreshers, release training, knowledge base updates |

Present value of total training and change cost:

$$PV = \sum_{t=0}^{T} \frac{C^{one}_t + C^{rec}_t + C^{opp}_t}{(1+r)^t}$$

where $C^{one}_t$ is one-time cash cost, $C^{rec}_t$ is recurring cash cost, and $C^{opp}_t$ is opportunity cost, reported separately so the cash-only and economic views can both be produced.

---

### Worked Example: New Maintenance Management Platform (Buy) versus Extending an Internal Tool (Make)

**Scenario:** A utility company compares buying a commercial asset-maintenance management platform with extending its existing internal tool. The analysis covers **training and change adoption costs only** over a 5-year horizon. All figures are **illustrative assumptions** in currency units (CU) for demonstration and are not benchmarks. Discount rate is 8 percent.

**Population and rates:**

| Parameter | Value |
| --- | --- |
| Users affected | 400 (300 technicians, 60 planners, 40 supervisors) |
| Loaded hourly rate: technician | 45 CU |
| Loaded hourly rate: planner | 60 CU |
| Loaded hourly rate: supervisor | 70 CU |
| Annual staff turnover | 10 percent |
| Class size | 20 |

#### Buy Alternative (New Commercial Platform)

Assumptions: new interface and workflows, moderate change magnitude for technicians, high for planners.

**Initial rollout (Year 0)**

| Element | Basis | Cost (CU) |
| --- | --- | --- |
| Needs analysis | 30 person-days at 500 CU/day | 15,000 |
| Curriculum development (blended: e-learning plus classroom) | 40 finished hours at an assumed average of 60 development hours per finished hour is not used here; a lump sum estimate is used | 90,000 |
| Training environment and LMS licenses | Sandbox instance, LMS seats | 25,000 |
| Train-the-trainer (10 super-users, 3 days each) | Vendor fees plus time | 22,000 |
| Delivery (20 sessions: 400 / 20) | Facilities, materials, trainer time, 2,500 CU per session | 50,000 |
| Trainee time: technicians | 300 x 12 h x 45 CU | 162,000 |
| Trainee time: planners | 60 x 24 h x 60 CU | 86,400 |
| Trainee time: supervisors | 40 x 16 h x 70 CU | 44,800 |
| Backfill and overtime (assumed 25 percent of trainee time cost needs cash cover) | 0.25 x (162,000 + 86,400 + 44,800) | 73,300 |
| Assessment and certification | Assessments, planner certification | 18,000 |
| Documentation and knowledge base | SOPs, quick reference guides | 30,000 |
| Change impact assessment and communication | Plan, town halls, sponsor briefings | 45,000 |
| Process and role redesign | 6 processes | 60,000 |
| Champion network time allowance (30 champions x 4 h/week x 12 weeks x 55 CU) | Opportunity cost | 79,200 |
| Floor support and coaching (go-live, 6 weeks) | Coaches, extended help desk | 70,000 |
| **Subtotal one-time cash and labor before productivity effects** |  | see below |

Trainee time totals: $162{,}000 + 86{,}400 + 44{,}800 = 293{,}200$ CU (opportunity cost). Backfill cash: $0.25 \times 293{,}200 = 73{,}300$ CU.

Direct one-time costs (excluding trainee time and champion opportunity cost): $15{,}000 + 90{,}000 + 25{,}000 + 22{,}000 + 50{,}000 + 73{,}300 + 18{,}000 + 30{,}000 + 45{,}000 + 60{,}000 + 70{,}000 = 498{,}300$ CU.

Opportunity costs (trainee time and champion time): $293{,}200 + 79{,}200 = 372{,}400$ CU.

**Productivity dip:** assume an initial dip $d = 0.15$ for technicians and $d = 0.25$ for planners, recovery rate $k = 0.5$ per month, over 12 months, and baseline monthly value per user of $V = 7{,}200$ CU for technicians (approximately 160 hours x 45 CU) and $V = 9{,}600$ CU for planners (160 h x 60 CU).

Cumulative loss per user over $T = 12$ months:

$$\frac{d}{k}\left(1 - e^{-kT}\right) \times V$$

Since $e^{-6} \approx 0.0025$, $(1 - e^{-6}) \approx 0.9975$.

- Technicians: $\frac{0.15}{0.5} \times 0.9975 \times 7{,}200 = 0.3 \times 0.9975 \times 7{,}200 \approx 2{,}154.6$ CU per user, times 300 users gives approximately 646,380 CU.
- Planners: $\frac{0.25}{0.5} \times 0.9975 \times 9{,}600 = 0.5 \times 0.9975 \times 9{,}600 \approx 4{,}788$ CU per user, times 60 users gives approximately 287,280 CU.

Total productivity dip (opportunity cost): approximately 933,660 CU.

**Recurring costs (Years 1 to 5)**

| Element | Basis | Annual Cost (CU) |
| --- | --- | --- |
| Onboarding new hires (10 percent turnover = 40 users) | 40 x 16 h x 50 CU average + 300 CU materials each | 44,000 |
| Refresher and release training (2 releases per year) | 400 users x 2 h x 50 CU x 2 releases | 80,000 |
| Knowledge base maintenance | Fixed annual effort | 15,000 |
| Trainer and super-user upkeep | Recertification, time | 8,000 |
| **Annual recurring (Buy)** |  | **147,000** |

Present value of recurring cost over 5 years at 8 percent: the annuity factor is $\frac{1 - 1.08^{-5}}{0.08} \approx 3.9927$, so $PV_{rec} \approx 147{,}000 \times 3.9927 \approx 586{,}927$ CU.

**Buy summary**

| Category | Amount (CU) |
| --- | --- |
| One-time direct costs (cash) | 498,300 |
| One-time opportunity costs (trainee and champion time) | 372,400 |
| Productivity dip (opportunity cost) | 933,660 |
| PV of recurring costs (5 years) | 586,927 |
| **Total (economic view)** | **2,391,287** |
| Total (cash view: direct + PV recurring, excluding opportunity items) | 1,085,227 |

#### Make Alternative (Extending Internal Tool)

Assumptions: familiar interface, incremental changes for technicians, moderate for planners, less formal training design, but higher reliance on internal expertise and weaker documentation, and slower adoption of new functions.

**Initial rollout (Year 0)**

| Element | Basis | Cost (CU) |
| --- | --- | --- |
| Needs analysis | 15 person-days at 500 CU/day | 7,500 |
| Curriculum development | Lighter, mostly job aids and short modules | 40,000 |
| Training environment | Reuse existing test environment | 8,000 |
| Train-the-trainer (10 super-users, 1 day each) | Internal | 7,000 |
| Delivery (20 sessions at 1,200 CU per session) | Internal trainers, materials | 24,000 |
| Trainee time: technicians | 300 x 4 h x 45 CU | 54,000 |
| Trainee time: planners | 60 x 10 h x 60 CU | 36,000 |
| Trainee time: supervisors | 40 x 6 h x 70 CU | 16,800 |
| Backfill and overtime (25 percent of trainee time) | 0.25 x 106,800 | 26,700 |
| Assessment and certification | Basic | 6,000 |
| Documentation and knowledge base | Internal development team must produce it | 35,000 |
| Change impact assessment and communication | Lighter | 20,000 |
| Process and role redesign | 3 processes | 30,000 |
| Champion network time allowance | 15 champions x 4 h/week x 6 weeks x 55 CU | 19,800 |
| Floor support and coaching (3 weeks) | Internal developers and coaches | 30,000 |

Direct one-time costs (excluding trainee time and champion opportunity cost): $7{,}500 + 40{,}000 + 8{,}000 + 7{,}000 + 24{,}000 + 26{,}700 + 6{,}000 + 35{,}000 + 20{,}000 + 30{,}000 + 30{,}000 = 234{,}200$ CU.

Opportunity costs: trainee time $54{,}000 + 36{,}000 + 16{,}800 = 106{,}800$ CU, plus champion time $19{,}800$ CU, totaling $126{,}600$ CU.

**Productivity dip:** assume $d = 0.05$ for technicians and $d = 0.10$ for planners, $k = 0.5$, 12 months.

- Technicians: $\frac{0.05}{0.5} \times 0.9975 \times 7{,}200 = 0.1 \times 0.9975 \times 7{,}200 \approx 718.2$ CU per user, times 300 gives approximately 215,460 CU.
- Planners: $\frac{0.10}{0.5} \times 0.9975 \times 9{,}600 = 0.2 \times 0.9975 \times 9{,}600 \approx 1{,}915.2$ CU per user, times 60 gives approximately 114,912 CU.

Total productivity dip: approximately 330,372 CU.

**Recurring costs (Years 1 to 5)**

| Element | Basis | Annual Cost (CU) |
| --- | --- | --- |
| Onboarding new hires | 40 x 8 h x 50 CU + 100 CU materials each | 20,000 |
| Refresher and change training (internal releases, 3 per year, small) | 400 users x 1 h x 50 CU x 3 | 60,000 |
| Knowledge base maintenance (internal, harder due to weaker documentation) | Fixed annual effort | 20,000 |
| Trainer and super-user upkeep | Time | 4,000 |
| **Annual recurring (Make)** |  | **104,000** |

Present value: $104{,}000 \times 3.9927 \approx 415{,}241$ CU.

**Make summary**

| Category | Amount (CU) |
| --- | --- |
| One-time direct costs (cash) | 234,200 |
| One-time opportunity costs (trainee and champion time) | 126,600 |
| Productivity dip (opportunity cost) | 330,372 |
| PV of recurring costs (5 years) | 415,241 |
| **Total (economic view)** | **1,106,413** |
| Total (cash view: direct + PV recurring) | 649,441 |

#### Comparison and Interpretation

| Metric | Buy (CU) | Make (CU) | Difference (Buy minus Make) |
| --- | --- | --- | --- |
| One-time direct cash | 498,300 | 234,200 | 264,100 |
| One-time opportunity | 372,400 | 126,600 | 245,800 |
| Productivity dip | 933,660 | 330,372 | 603,288 |
| PV recurring | 586,927 | 415,241 | 171,686 |
| **Total (economic)** | **2,391,287** | **1,106,413** | **1,284,874** |
| Total (cash only) | 1,085,227 | 649,441 | 435,786 |

Observations from the illustration:

1. The **productivity dip** is the largest single component in both alternatives and is absent from most budgets. In the buy case it exceeds the entire direct cash outlay.
2. The **cash view understates** the difference between alternatives because much of the change burden is opportunity cost.
3. The illustrative result shows a large training and adoption cost penalty for the buy option. This must **not** be used as a sourcing decision by itself, since the buy option may offer functionality, lower maintenance cost, or benefits (for example, better planning capability) that outweigh this penalty, and the make option carries its own risks (limited functionality, ongoing development burden, technical debt).
4. The dip parameters ($d$ and $k$) are the most uncertain and influential inputs and should be subject to sensitivity analysis.

#### Sensitivity Illustration

Varying the buy-case technician dip $d$ from 0.10 to 0.20 (with all else constant) changes the technician loss from about 430,920 CU to 861,840 CU (since loss scales linearly with $d$: $\frac{d}{0.5} \times 0.9975 \times 7{,}200 \times 300$), a change of about 430,920 CU, which is comparable to the entire one-time direct cash cost of the make alternative's training program. This demonstrates why the dip parameter warrants pilot measurement.

---

### Implementation Example: Training and Adoption Cost Model in Python

The following sketch computes trainee time, delivery cost with step-function sessions, productivity dip, recurring onboarding, and present value for two alternatives. Values are illustrative and mirror only a subset of the worked example.

```python
import math
import pandas as pd

def sessions(n_trainees, class_size):
    return math.ceil(n_trainees / class_size)

def trainee_cost(groups):
    # groups: list of (n, hours, rate)
    return sum(n * h * r for n, h, r in groups)

def dip_loss(n_users, monthly_value, d, k, months):
    # cumulative loss for exponential recovery: V * (d/k) * (1 - exp(-k*T)) per user
    per_user = monthly_value * (d / k) * (1 - math.exp(-k * months))
    return n_users * per_user

def pv_annuity(annual, rate, years):
    return sum(annual / (1 + rate) ** t for t in range(1, years + 1))

RATE = 0.08
YEARS = 5

alts = {
    "Buy": {
        "delivery": sessions(400, 20) * 2500,
        "trainee": trainee_cost([(300, 12, 45), (60, 24, 60), (40, 16, 70)]),
        "dip": dip_loss(300, 7200, 0.15, 0.5, 12) + dip_loss(60, 9600, 0.25, 0.5, 12),
        "recurring_annual": 147000,
    },
    "Make": {
        "delivery": sessions(400, 20) * 1200,
        "trainee": trainee_cost([(300, 4, 45), (60, 10, 60), (40, 6, 70)]),
        "dip": dip_loss(300, 7200, 0.05, 0.5, 12) + dip_loss(60, 9600, 0.10, 0.5, 12),
        "recurring_annual": 104000,
    },
}

rows = []
for name, a in alts.items():
    rows.append({
        "alt": name,
        "delivery": a["delivery"],
        "trainee_opportunity": a["trainee"],
        "productivity_dip": round(a["dip"]),
        "pv_recurring": round(pv_annuity(a["recurring_annual"], RATE, YEARS)),
    })

df = pd.DataFrame(rows).set_index("alt")
df["subtotal_shown"] = df.sum(axis=1)
print(df)
```

**Output**



```
      delivery  trainee_opportunity  productivity_dip  pv_recurring  subtotal_shown
alt
Buy      50000               293200            933660        586927         1863787
Make     24000               106800            330372        415241          876413
```

The output covers only the elements computed in the sketch (delivery, trainee opportunity cost, productivity dip, and PV of recurring cost) and therefore differs from the full worked example totals, which also include development, environments, redesign, communication, coaching, and other elements. Small rounding differences may occur relative to hand calculations.

**Design points**

- Session count uses a ceiling function so delivery cost behaves as a step function.
- Trainee opportunity cost and productivity dip are computed separately from cash cost, so cash and economic views can both be reported.
- Dip parameters ($d$, $k$) are explicit inputs that can be swept in a sensitivity analysis.
- Recurring cost is discounted with a simple annuity function, and could be replaced by a period-by-period schedule if turnover or release cadence varies.

---

### Risk, Uncertainty, and Sensitivity

| Risk | Effect on Cost or Value | Mitigation |
| --- | --- | --- |
| Underestimated training scope (roles, sites, languages) | Cost overrun, incomplete coverage | Role-based needs analysis, audience segmentation |
| Insufficient training quality | Higher errors, support load, low adoption | Assessment gates, pilot, feedback loops |
| Deep or prolonged productivity dip | Large hidden cost, benefit delay | Pilot measurement, phased rollout, simpler UX, floor support |
| User resistance | Workarounds, shadow systems, low adoption | Stakeholder engagement, sponsor visibility, incentives |
| High turnover | Higher recurring onboarding cost, knowledge loss | Retention measures, modular content, documentation |
| Trainer or super-user attrition | Quality degradation in train-the-trainer models | Backup trainers, recertification |
| Vendor-driven release cadence | Continuous retraining burden | Release management, change impact triage, contractual notice periods |
| Scheduling conflicts and peak workload | Attendance shortfalls, rework, overtime | Flexible delivery, backfill planning |
| Knowledge loss on outsourcing | Loss of capability, re-insourcing cost | Retention of critical roles, documentation, exit planning |
| Regulatory or certification requirements | Mandatory retraining, penalties | Compliance calendar, certified providers |
| Safety-critical error | Severe, non-linear consequences | Simulation training, competency verification, safety case |

**Sensitivity analysis** should target: number of affected users, hours per user, loaded rates, dip depth ($d$), recovery rate ($k$), turnover rate ($\tau$), release cadence, adoption plateau ($A_{max}$), and delivery format mix. **Monte Carlo simulation** over three-point estimates for dip depth, recovery rate, and hours per user produces a distribution of total cost and supports selecting a contingency at a chosen confidence percentile.

**Expected value of an identified adoption risk:**

$$EV = p \times I$$

where $p$ is the probability and $I$ is the cost impact (for example, additional coaching, extended parallel run, or benefit shortfall). Contingency for identified adoption risks is the sum of these expected values.

---

### Alternative-Specific Considerations for Make-or-Buy

| Aspect | Make (Insource) | Buy (Package / Product) | Outsource / Managed Service |
| --- | --- | --- | --- |
| Training content | Built in-house, often minimal | Vendor standard content plus tailoring | Training shifts from operators to service interface users |
| Skill profile change | Incremental | Moderate to high | Shift toward vendor management and governance skills |
| Trainee population | Often existing internal users | All affected users | Smaller operational population, more business users |
| Documentation | Often weak, produced internally | Vendor documentation available | Provider documentation, buyer access varies |
| Knowledge transfer | Internal handover from developers | Vendor to buyer | Buyer to provider (inbound) and provider to buyer at exit |
| Productivity dip | Typically lower | Typically higher | Depends on service transition quality |
| Recurring training | Driven by internal releases | Driven by vendor release cadence | Driven by service changes and staff transfers |
| Restructuring effects | Depends on scope | Possible role shifts | Often significant (transfer, severance, retention) |
| Capability risk | Retained | Partially retained | Potential capability loss, cost to rebuild |
| Adoption risk | Moderate | Higher (unfamiliar product) | Governance and service adoption risk |

**Relevant-cost principle:** only training and adoption costs that **differ between alternatives** influence the decision. If a certain training need arises regardless of the alternative (for example, mandatory safety refresher), it can be excluded from the differential but retained in the CBS for total TCO. Sunk training investments already made (for example, a certification previously paid for) are excluded from the forward-looking comparison unless they affect reuse in one alternative.

$$\Delta C_{train} = C_{train,buy} - C_{train,make}$$

**Reusability of existing skills:** a key differentiator is the extent to which existing skills transfer to the new solution. Where an alternative builds on skills the workforce already has, training cost and productivity dip decrease, whereas an alternative that requires new skill families increases both. The model should include a "skill overlap" tag for each role.

---

### Data Sources and Governance

**Data sources**

- Human resources data (headcount by role, turnover, loaded labor rates, skills inventories)
- Learning management system records (completion, hours, costs per course)
- Vendor proposals and rate cards (included training days, additional day rates)
- Project timesheets and resource plans (trainer and champion time)
- Pilot results (learning time, dip depth, error rates, ticket volumes)
- Helpdesk and support data (ticket volumes before and after rollout)
- Usage analytics and adoption surveys (adoption curves)
- Post-implementation reviews and lessons learned from earlier rollouts
- Finance records (training expense accounts, backfill and overtime costs)

**Governance practices**

1. **Define the population and roles precisely** with counts, loaded rates, and training hours per role, so trainee time is auditable.
2. **Separate cash from opportunity costs** using tags and report both.
3. **Split vendor bundles** so included training is priced and comparable across offers.
4. **Record recurring training as a distinct branch** with turnover and release-cadence drivers.
5. **Define adoption metrics upfront** (usage, proficiency, error rate, ticket volume) and measure them after go-live to calibrate future estimates.
6. **Treat the productivity dip as an explicit, parameterized element**, with pilot-based calibration where possible.
7. **Reconcile actuals** to CBS elements post-rollout and feed variances back into parametric assumptions.
8. **Link adoption assumptions to the benefit model** so cost and benefit scenarios are consistent (for example, low-adoption cost scenario paired with low-adoption benefit scenario).

---

### Common Anti-Patterns

| Anti-Pattern | Consequence | Remedy |
| --- | --- | --- |
| Using vendor-included training days as total training cost | Omits internal effort and trainee time | Add internal elements and opportunity cost |
| Ignoring trainee time | Understates cost, biases toward high-training alternatives being "cheap" | Include at loaded rate, tag as opportunity cost |
| Treating training as one-time only | Understates lifecycle cost | Model onboarding, refreshers, and release training |
| Ignoring productivity dip | Hidden cost larger than direct budget | Parameterize and calibrate via pilot |
| Uniform training across all roles | Wasted spend or coverage gaps | Role-based needs analysis |
| Assuming full adoption | Overstated benefits, understated support cost | Adoption scenarios and S-curve modeling |
| Percentage-of-project shortcuts without calibration | Weak, non-comparable estimates | Driver-based estimation with calibrated ratios as sanity check |
| Confusing change management with communication only | Under-investment in adoption | Include process redesign, coaching, reinforcement, measurement |
| Ignoring knowledge loss in outsourcing | Understated exit and re-insourcing cost | Tag as risk, estimate rebuild scenario |
| Different boundaries per alternative | Structural bias | Common CBS dictionary and boundaries |
| Applying identical productivity dip to all alternatives | Masks real differences in familiarity | Alternative-specific dip parameters |

---

### Relationship to Adjacent CBS Branches

| Adjacent Branch | Interaction with Training and Change Adoption |
| --- | --- |
| Pre-Acquisition and Acquisition | Contract terms define included training, documentation, and knowledge transfer obligations |
| Implementation and Integration | Training environments, cutover timing, and documentation depend on implementation deliverables |
| Operation | Onboarding, refreshers, and support demand recur, and low adoption raises operating cost through workarounds |
| Maintenance and Support | Well-trained users generate fewer avoidable tickets, and documentation quality affects support effort |
| Quality, Risk, and Failure | Insufficient training increases errors, incidents, and downtime |
| Retirement and Exit | Knowledge retention, documentation, and skills determine feasibility and cost of switching or reinsourcing |
| Benefits and Value | Adoption rate scales realized benefits, and delayed adoption shifts benefits later in time |

---

### Conclusion

Training and change adoption costs convert a delivered solution into realized value, and they include both visible costs (curriculum, delivery, coaching, communication) and large hidden ones (trainee time, productivity dip, error and rework, supervisor and champion effort, recurring onboarding and release training). Rigorous treatment requires role-based driver estimation, explicit separation of cash and opportunity costs, calibration of dip and adoption parameters from pilots or organizational history, symmetric costing of all alternatives including make and status quo, and time-phased modeling that includes recurring lifecycle training. Because adoption links cost to benefits, the model should pair cost scenarios with corresponding benefit scenarios rather than assuming full adoption. In the illustrative example, the productivity dip alone exceeded the entire cash training budget for the buy alternative, demonstrating why omitting it can materially bias a sourcing decision. Actual cost behavior, accounting treatment, labor and employment considerations, and appropriate parameter values vary by industry, jurisdiction, technology, and organizational context, and should be verified for each case.

**Next Steps**

- Build a standard training and change branch template with dictionary definitions, tags for cash versus opportunity cost, and one-time versus recurring flags.
- Conduct a role-based needs analysis and skill-overlap assessment for each alternative under evaluation.
- Run a pilot or reference-project review to calibrate productivity dip depth, recovery rate, and adoption curve parameters.
- Extend the model with sensitivity and Monte Carlo analysis on dip parameters, turnover, and adoption plateau, and link outputs to the benefit model.

**Related Topics**

- Operation, Run, and Support Costs
- Implementation, Integration, and Commissioning Costs
- Retirement, Exit, and Switching Costs
- Hidden and Indirect Costs in TCO
- Learning Curve Theory and Productivity Modeling
- Adoption Curves and Benefit Realization Modeling
- Change Management Frameworks and Cost Estimation
- Knowledge Management and Capability Retention Risk
- Human Capital Cost Estimation and Loaded Labor Rates
- Sensitivity Analysis and Monte Carlo Simulation in TCO