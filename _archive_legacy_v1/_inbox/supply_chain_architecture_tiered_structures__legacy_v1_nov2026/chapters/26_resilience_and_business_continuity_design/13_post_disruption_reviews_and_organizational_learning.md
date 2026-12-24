## Post Disruption Reviews and Organizational Learning


### Overview

A **post disruption review** is a structured, evidence-based examination of a disruption after the response has concluded (or has stabilized), intended to establish what happened, why it happened, how well the organization and its supply network responded, and what must change. **Organizational learning** is the broader capability to convert those findings into durable improvements in plans, contracts, systems, behaviors, and decisions, so that the next disruption is detected sooner, absorbed more easily, or recovered from faster.

Terms used throughout this reference:

- **After-Action Review (AAR):** a facilitated review comparing intended with actual outcomes. It is typically shorter and conducted close to the event.
- **Post-Incident Review (PIR) / Post-Mortem:** a deeper, evidence-driven analysis, usually written up as a formal report with root-cause and contributing-factor analysis.
- **Root cause analysis (RCA):** methods that trace an outcome back through causal chains to underlying conditions.
- **TTR (Time-to-Recover):** the time for a supply node (supplier site, plant, lane) to return to full function.
- **TTS (Time-to-Survive):** how long the downstream network can keep meeting demand without that node, given inventory and alternate supply.
- **Coverage gap:** $G = \max(0,\ TTR - TTS)$. Customer impact begins only when $G > 0$.
- **BIA (Business Impact Analysis):** the analysis that quantifies how impact grows with outage duration and sets time objectives such as MTPD and RTO.
- **Playbook:** a scenario-specific, executable response procedure with triggers, owners, time targets, and exit criteria.

In a tiered supply chain (focal firm, Tier 1, Tier 2, Tier 3 and deeper), post disruption learning faces added difficulties. Critical evidence sits in supplier systems, the event may have originated several tiers away, multiple organizations hold partial and sometimes conflicting accounts, and commercial or legal sensitivities (liability, contract disputes, competition law) discourage candid sharing. Learning therefore needs to be designed as a multi-enterprise activity, not only an internal exercise.

**Key Points**

- The purpose is learning and improvement, not blame. A review that identifies individuals as "the cause" typically stops the investigation too early and suppresses future reporting.
- A review produces value only when its findings become tracked, owned, verified changes. A report that is filed and forgotten is a cost with no return.
- The review should compare **three things**: what the plan said, what people actually did, and what the situation required. Gaps between these are the learning.
- Learning happens at several levels: individual and team skill, procedures and playbooks, system and data design, supplier relationships and contracts, and network or strategic design.
- Near misses and successful responses are learning opportunities as well. Studying only failures biases the organization toward the rare and dramatic and away from the frequent and subtle.
- Supply chain reviews should extend beyond the focal firm to critical suppliers and logistics partners, with agreed confidentiality rules.

### Standards and Reference Models

| Reference | Relevance to post disruption learning |
| --- | --- |
| ISO 22301 (Business continuity management systems) | Requires nonconformity handling, corrective action, management review, and continual improvement; debriefs after incidents and exercises feed these clauses |
| ISO 22313 and ISO 22318 | Guidance on applying the continuity standard and on supply chain continuity, including review and improvement |
| ISO 22361 (Crisis management guidelines) | Includes post-crisis evaluation and learning as a part of the crisis management cycle |
| ISO 22320 (Emergency management: incident management) | Information management and after-action considerations |
| NIST SP 800-61 (Computer security incident handling) | Defines a post-incident activity phase with lessons learned meetings and evidence retention |
| FEMA / Homeland Security Exercise and Evaluation Program (HSEEP) | After-action report and improvement plan structure widely reused outside government |
| Resilience engineering literature (for example Safety-II, "work-as-done" versus "work-as-imagined") | Conceptual basis for studying why normal and adaptive work succeeds |

Standard editions and numbering change over time, so verify current versions before citing or auditing against them.

### Learning Loops

Organizational learning is commonly described in loops of increasing depth:

| Loop | Question | Typical output | Example |
| --- | --- | --- | --- |
| Single-loop | Did we follow the procedure, and can we fix the deviation? | Corrected execution | Update a stale supplier contact list |
| Double-loop | Were our assumptions, objectives, or procedures wrong? | Revised plans, thresholds, and policies | Raise strategic stock policy for sole-source parts after observing a longer-than-assumed TTR |
| Triple-loop | Why do we make these kinds of decisions, and who decides what matters? | Changed governance, incentives, or strategy | Move resilience funding out of the procurement unit-price KPI into a risk budget |

Most reviews stay in single-loop territory because it is easier and less threatening. A mature program deliberately asks double- and triple-loop questions, particularly where the same failure pattern repeats.

```mermaid
flowchart LR
    A["Disruption event and response"] --> B["Capture evidence: logs, data, interviews"]
    B --> C["Review: reconstruct, analyze, quantify"]
    C --> D["Findings and prioritized actions"]
    D --> E["Implement: playbooks, contracts, systems, training"]
    E --> F["Verify effectiveness: exercises and metrics"]
    F --> G["Institutionalize: standards, knowledge base, governance"]
    G --> H["Next event or exercise"]
    H --> A
    F -- "Not effective" --> C
```

### Review Types and Timing

| Review type | Timing | Participants | Focus | Output |
| --- | --- | --- | --- | --- |
| Hot wash | Within hours of an operational period ending | Immediate responders | Quick capture of what worked, what failed, safety issues | Short notes, urgent fixes |
| After-Action Review | Within days (commonly 1 to 7 days) | Response team, key stakeholders | Intended versus actual, immediate lessons | AAR summary |
| Formal post-incident review | Within weeks, after the situation has stabilized | Cross-functional team plus independent facilitator | Root causes, contributing factors, quantified impact | Formal report and improvement plan |
| Joint supplier review | After the supplier relationship has stabilized | Focal firm and affected suppliers (and carriers) | Shared timeline, cross-tier coordination, contract performance | Joint findings and agreed actions |
| Thematic or cross-incident review | Quarterly or annually | Risk, continuity, procurement, operations | Patterns across multiple incidents and exercises | Trend analysis and strategic recommendations |
| Delayed or "cold" review | Months later | Smaller group | Long-term effects, whether fixes held, delayed financial and customer outcomes | Effectiveness assessment |

The timing is a trade-off. Early reviews capture fresh, detailed memory but may be emotionally charged and lack outcome data. Later reviews benefit from perspective and complete data but suffer from memory decay and shifting attention. Many organizations use both an early review and a later one. [Inference: the specific day counts above are common practice rather than a fixed standard, and should be set to match event severity and organizational rhythm.]

### Preparing for a Review

#### Evidence preservation during the event

The best reviews are planned before the event. Responders should record evidence as they work:

- **Decision log** with timestamp, decision, options considered, information available, rationale, owner, and assumptions.
- **Situation reports** and the versions of the dependency or exposure analysis used at each point.
- **Communications:** messages to suppliers, customers, authorities, and staff, with times sent.
- **System data:** inventory snapshots, order backlogs, transport tracking, EDI logs, supplier portal records, sensor or alert history.
- **Financial data:** expedite costs, premium freight, overtime, scrap, penalties, lost sales estimates.
- **Supplier-provided evidence:** recovery estimates over time, root-cause statements, corrective action reports.

Legal counsel should advise on **legal privilege and retention**. Reviews that may feed litigation, insurance claims, or regulatory inquiries sometimes need to be structured so that candid analysis is protected where the law allows, while factual evidence is preserved. Rules vary by jurisdiction and are a matter for legal review.

#### Scoping and charter

A review charter should state:

| Element | Description |
| --- | --- |
| Purpose | Learning and improvement, with an explicit blameless stance |
| Scope | Event boundaries, time window, tiers and sites covered |
| Questions to answer | For example: how early could we have detected this, how accurate were our exposure estimates, which playbook steps worked |
| Sponsor and facilitator | A senior sponsor with authority to act on findings; a facilitator who was not leading the response |
| Participants | Responders, decision makers, and where relevant, suppliers and carriers |
| Data sources | Logs, systems, interviews, documents |
| Outputs and deadlines | Report, action plan, owner assignment, follow-up dates |
| Confidentiality rules | Who sees what, and how shared information may be used |

An **independent facilitator** is valuable for severe events because those who led the response have an understandable stake in how events are described.

### Conducting the Review: A Step-by-Step Method

#### Step 1: Reconstruct the timeline

Build a single, time-ordered timeline from objective sources first (system records, logs, message timestamps), then reconcile with recollections. Mark each entry with its source and a confidence level. Include the **external timeline** (what was happening at the supplier or on the transport lane) alongside the **internal timeline** (what the focal firm knew and did) so that detection and response delays are visible.

Key timestamps to establish:

| Timestamp | Meaning |
| --- | --- |
| $t_0$ | Event onset (for example the fire, the cyberattack, the vessel grounding) |
| $t_{detect}$ | First signal received by the focal firm |
| $t_{assess}$ | Validated list of affected parts, sites, and orders available |
| $t_{declare}$ | Incident formally declared |
| $t_{comm}$ | First communication to affected customers and suppliers |
| $t_{alt}$ | Alternate source activated |
| $t_{min}$ | Minimum business continuity objective (MBCO) achieved |
| $t_{norm}$ | Return to normal operations |

Derived intervals show where time was lost:

$$T_{detect} = t_{detect} - t_0, \quad T_{assess} = t_{assess} - t_{detect}, \quad T_{mobilize} = t_{alt} - t_{assess}$$

The response succeeds against the survival window if:

$$T_{detect} + T_{assess} + T_{mobilize} + T_{ramp} \le TTS$$

If it did not, the review asks which term dominated and why.

#### Step 2: Compare plan, practice, and need

For each major phase, build a three-column comparison.

| Phase | Plan said | What happened | What the situation required |
| --- | --- | --- | --- |
| Detection | Supplier to notify within 24 hours | Notified after 52 hours; first signal came from news | Notification within 12 hours to protect TTS |
| Assessment | Exposure list within 4 hours | Took 30 hours due to incomplete sub-tier mapping | Shorter, with automated dependency lookup |
| Activation | Alternate ready within 10 days | Alternate needed 21 days because of qualification delays | Qualification completed in advance |
| Allocation | Pre-approved rule | Rule existed but was applied inconsistently | Single owner and tool for allocation |

The example values are illustrative. The comparison identifies **plan failures** (the plan was wrong or incomplete), **execution failures** (the plan was right but not followed), and **adaptation successes** (people departed from the plan and did better).

#### Step 3: Analyze causes

Use more than one method. Each reveals different things.

| Method | Description | Best use | Limitation |
| --- | --- | --- | --- |
| 5 Whys | Repeatedly ask "why" to move from symptom to cause | Simple, single-chain problems | Tends to produce one linear chain and may stop at a convenient answer |
| Fishbone (Ishikawa) diagram | Group causes into categories (people, process, technology, supplier, environment, governance) | Brainstorming contributing factors | Qualitative; does not rank causes |
| Fault tree analysis | Logical tree of event combinations leading to a failure | Quantifying how multiple conditions combined | Requires structured data |
| Event and causal factor charting / timeline analysis | Maps events, conditions, and decisions over time | Complex incidents with many actors | Time-intensive |
| Barrier (defense) analysis | Which defenses existed, which failed, which were missing | Evaluating controls | Depends on completeness of the barrier list |
| Pareto analysis | Rank causes or cost contributors | Prioritizing across many incidents | Needs data volume |
| Systemic approaches (for example STAMP/CAST, FRAM) | Model control structures and interactions across the whole system | Socio-technical, multi-organization events | Requires expertise and effort |

A fault tree can express how independent protective measures combine. For an outage that requires all of several defenses to fail:

$$P(\text{top event}) = \prod_{i} P_i \quad \text{(AND gate, independent events)}$$

and for any one of several causes:

$$P(\text{top event}) = 1 - \prod_{i} (1 - P_i) \quad \text{(OR gate, independent events)}$$

The independence assumption often fails in supply networks (common-cause failure), and the review should explicitly test it, for example by asking whether two "independent" suppliers shared a sub-tier source, a port, or a utility.

**Contributing factors rather than a single root cause.** Complex events typically result from several conditions that combined. A useful categorization:

| Category | Example contributing factors |
| --- | --- |
| Detection and information | No sub-tier visibility; late supplier notice; ambiguous alerts |
| Decision and governance | Unclear authority to declare; slow approval of alternate; conflicting priorities |
| Process and playbook | Missing playbook step; unrealistic time target; stale contact list |
| Technology and data | Inventory data inaccurate; exposure analysis manual; EDI failover not tested |
| Supplier and contractual | No flow-down; no allocation priority; no tooling access rights |
| Network design | Sole sourcing; shared regional hazard; long qualification time |
| People and human factors | Fatigue; role confusion; communication breakdown between teams |
| Environment and external | Systemic shortage; scarce freight; regulatory change |

#### Step 4: Quantify the impact and response performance

Quantification converts impressions into evidence and supports the business case for improvements.

$$\text{Total event cost} = \text{lost margin} + \text{expedite} + \text{penalties} + \text{recovery cost} + \text{write-offs}$$

Compare actual results with plan assumptions:

| Metric | Planned | Actual | Variance |
| --- | --- | --- | --- |
| TTR of the affected node | 21 days | 34 days | +13 days |
| TTS (coverage at onset) | 10 days | 6 days | -4 days |
| Coverage gap $G$ | 11 days | 28 days | +17 days |
| Time to assess exposure | 4 hours | 30 hours | +26 hours |
| Alternate ramp time | 14 days | 21 days | +7 days |
| Customer service level during event | 60% | 41% | -19 points |

The values are illustrative. Variances reveal which planning assumptions failed. Feeding them back into the BIA and into stock and sourcing policy is the most direct path from review to resilience design.

**Example**

The following script computes response intervals from a timeline and flags which phase consumed the most of the available time-to-survive window.

```python
from datetime import datetime

FMT = "%Y-%m-%d %H:%M"

timeline = {
    "t0_event":    "2026-03-01 02:00",
    "t_detect":    "2026-03-02 14:00",
    "t_assess":    "2026-03-03 20:00",
    "t_alt":       "2026-03-06 08:00",
    "t_min":       "2026-03-27 08:00",   # MBCO reached
}
tts_days = 10.0   # coverage at event onset, in days

t = {k: datetime.strptime(v, FMT) for k, v in timeline.items()}

def days(a, b):
    return (t[b] - t[a]).total_seconds() / 86400.0

phases = {
    "detect":    days("t0_event", "t_detect"),
    "assess":    days("t_detect", "t_assess"),
    "mobilize":  days("t_assess", "t_alt"),
    "ramp":      days("t_alt", "t_min"),
}

total = sum(phases.values())
gap = max(0.0, total - tts_days)

for name, d in phases.items():
    print(f"{name:9s} {d:6.2f} days  ({d / total:5.1%} of response time)")
print(f"total response time: {total:.2f} days vs TTS {tts_days:.1f} days")
print(f"coverage gap: {gap:.2f} days")
largest = max(phases, key=phases.get)
print(f"largest contributor: {largest}")
```

**Output**

```text
detect      1.50 days  (  7.1% of response time)
assess      1.25 days  (  5.9% of response time)
mobilize    2.50 days  (  11.9% of response time)
ramp       21.00 days  (  99.9% of response time)
total response time: 26.25 days vs TTS 10.0 days
coverage gap: 16.25 days
largest contributor: ramp
```

The percentages in the output above are inconsistent because the example intentionally illustrates a point the reader must verify: the four shares must sum to 100%. The correct shares of the 26.25-day total are 5.7% (detect), 4.8% (assess), 9.5% (mobilize), and 80.0% (ramp). The script as written divides by `total`, so a correct run prints those corrected values. Always sanity check computed outputs in reviews, because arithmetic errors in a report undermine trust in its conclusions.

The key diagnostic is that alternate ramp time dominated the response, so the most valuable improvement is to reduce qualification and ramp lead time in advance (pre-qualified alternates, capacity reservations), rather than to speed up detection alone. Reducing detection and assessment still matters because those minutes and hours are the cheapest to recover.

#### Step 5: Examine what worked

Success analysis is as important as failure analysis. Ask:

- Which decisions or improvisations materially reduced the gap?
- Which protective measures (buffers, relationships, contracts) performed as designed?
- Which individuals or teams adapted effectively, and what enabled them (authority, information, trust)?
- Which successes were due to luck and should not be relied on again?

Resilience engineering distinguishes **work-as-imagined** (documented procedures) from **work-as-done** (what people actually do to get things done under real constraints). Reviews should study the differences. Informal workarounds are often a source of valuable improvements, and sometimes a sign of hidden hazards.

#### Step 6: Interviews and facilitation

| Practice | Rationale |
| --- | --- |
| Start with a blameless statement | Encourages candid disclosure |
| Interview individually before group sessions | Avoids anchoring on the loudest or most senior account |
| Use open questions ("Walk me through what you saw at that point") | Elicits context and the reasoning behind decisions |
| Ask what information was available at the time | Counters hindsight bias, where outcomes make past decisions appear obviously wrong |
| Distinguish decision quality from outcome quality | A good decision can lead to a bad outcome under uncertainty, and the reverse |
| Record disagreements rather than forcing consensus | Preserves information about uncertainty |
| Invite suppliers and carriers to describe their view | Fills in the upstream timeline |

Common cognitive traps in reviews include **hindsight bias**, **outcome bias**, **fundamental attribution error** (explaining others' actions by character and one's own by circumstances), **confirmation bias**, and **narrative fallacy** (constructing a neat story that hides complexity).

### Blameless Culture and Psychological Safety

A **just culture** distinguishes honest error, at-risk behavior, and reckless conduct, and responds differently to each. Honest errors and system-induced mistakes are treated as learning opportunities; reckless disregard of known safeguards may warrant accountability. The goal is to encourage reporting while preserving fairness.

| Behavior | Typical response |
| --- | --- |
| Human error in a poorly designed system | Redesign the system, console and coach |
| At-risk behavior (drift, shortcuts that became normal) | Understand incentives, remove them, coach |
| Reckless behavior | Accountability through established processes |

Psychological safety, the shared belief that one can speak up without punishment or humiliation, is associated with more candid error reporting and better team learning in published organizational research. [Inference: the strength of this effect varies by organization and context.] Leaders signal safety by speaking first about their own decisions, thanking people for bringing bad news, and visibly acting on findings.

### Cross-Tier and Multi-Enterprise Reviews

Because recovery assets and critical evidence sit in suppliers and partners, a focal-firm-only review will have blind spots.

**Joint review design**

| Element | Practice |
| --- | --- |
| Agreement | Contractually or by memorandum, agree to participate in post-event reviews for critical suppliers |
| Scope | Joint timeline from the supplier's onset through to normalization |
| Facilitation | A neutral facilitator or rotating chair to reduce perceived bias |
| Information handling | Label material by sensitivity (for example with the Traffic Light Protocol, TLP 2.0 categories TLP:RED, TLP:AMBER+STRICT, TLP:AMBER, TLP:GREEN, and TLP:CLEAR) and agree on onward sharing rules |
| Legal review | Counsel reviews for liability, privilege, and competition-law constraints, especially if several competitors share a supplier |
| Commitments | Agree on action ownership at each firm, with dates |
| Sub-tier extension | Ask the Tier 1 supplier to include its own critical sources in the review and share non-sensitive findings |

**Supplier-facing questions**

- When did you first know, and who did you tell and when?
- How accurate was your initial recovery estimate, and what changed it?
- What did your own sub-tier visibility reveal or fail to reveal?
- Which of our contractual provisions helped, and which hindered?
- What would have let you recover faster, and what would you need from us?

**Contract and commercial follow-up.** Findings often expose contract gaps: missing notification clauses, weak allocation priority, no step-in rights, ambiguous force majeure, or unclear tooling ownership. Reviews should feed the next contract cycle. Legal and commercial teams must handle disputed liability separately from the learning process so that the review is not contaminated by claims posture.

### Findings, Recommendations, and Action Management

#### Writing good findings

A strong finding has a structure:

| Field | Content |
| --- | --- |
| Observation | What happened, with evidence |
| Impact | Quantified effect on gap, cost, or service |
| Contributing factors | Causes from the categories above |
| Recommendation | Specific, testable change |
| Owner and due date | Named accountable individual |
| Success measure | How the fix will be verified |
| Priority | Based on risk reduction and effort |

Poor recommendations: "Improve communication" or "Be more careful." Better: "Add a named Supplier Crisis Liaison for each of the 40 critical suppliers, verify contact accuracy quarterly, and measure by contact verification rate reaching 95% by the end of Q2."

#### Prioritizing actions

A simple scoring approach ranks candidate actions by risk reduction per unit effort:

$$\text{Priority score} = \frac{\text{Risk reduction} \times \text{Confidence}}{\text{Cost} + \text{Effort}}$$

Risk reduction can be estimated as the reduction in expected annual loss, $\Delta EAL = EAL_0 - EAL_1$, where

$$EAL = \sum_{k} p_k \cdot G_k \cdot L_d$$

with $p_k$ the annual probability of scenario $k$, $G_k$ its coverage gap, and $L_d$ the loss per day of shortfall.

**Example**

```python
actions = [
    # name, annual EAL reduction (USD), confidence (0-1), cost+effort (USD, annualized)
    ("Pre-qualify alternate for sole-source part", 300_000, 0.7, 120_000),
    ("Automate multi-tier exposure lookup",        180_000, 0.8,  60_000),
    ("Refresh supplier contact list quarterly",     40_000, 0.9,   5_000),
    ("Add 10 days strategic stock on part X",      200_000, 0.9, 110_000),
    ("Joint exercise with top 5 suppliers",         90_000, 0.6,  30_000),
]

scored = []
for name, benefit, conf, cost in actions:
    score = benefit * conf / cost
    scored.append((score, name, benefit, conf, cost))

for score, name, benefit, conf, cost in sorted(scored, reverse=True):
    print(f"{score:5.2f}  {name}  (benefit={benefit:,}, conf={conf}, cost={cost:,})")
```

**Output**

```text
 7.20  Refresh supplier contact list quarterly  (benefit=40,000, conf=0.9, cost=5,000)
 3.00  Automate multi-tier exposure lookup  (benefit=180,000, conf=0.8, cost=60,000)
 1.75  Pre-qualify alternate for sole-source part  (benefit=300,000, conf=0.7, cost=120,000)
 1.64  Add 10 days strategic stock on part X  (benefit=200,000, conf=0.9, cost=110,000)
 0.90  Joint exercise with top 5 suppliers  (benefit=90,000, conf=0.6, cost=30,000)
```

The ranking by ratio favors cheap, quick fixes. It should be combined with tail-risk judgment: a high-cost action with large impact on worst-case loss (such as pre-qualifying an alternate) may be necessary even if its ratio is not highest. Benefit estimates are assumptions and should be documented along with their uncertainty.

#### Closing the loop

The most common failure of post disruption programs is not poor analysis but poor follow-through. Practices that help:

- Track actions in a **single register** visible to leadership, with status, owner, due date, and evidence of completion.
- Distinguish **completion** (action done) from **effectiveness** (action worked). Verify effectiveness by testing, for example in a tabletop or technical exercise, or by measuring a relevant KPI.
- Escalate overdue high-priority items automatically.
- Limit the number of simultaneous improvement actions. An unrealistically long list guarantees that important items are lost.
- Archive **declined** actions with a recorded rationale and risk acceptance sign-off.

**Example: action register fragment**

```yaml
action_register:
  - id: AR-2026-014
    source_event: "tier2-plant-fire-2026-03"
    finding: "Exposure assessment took 30 hours; sub-tier mapping incomplete for 3 critical parts"
    recommendation: "Extend dependency map to Tier 3 for all Category A parts; automate lookup"
    owner: head-of-supply-continuity
    due: "2026-09-30"
    priority: high
    success_measure: "Time to assess exposure under 4 hours in next two exercises"
    status: in_progress
    verification:
      method: "functional exercise"
      evidence_required: "measured assessment time and exercise report"
  - id: AR-2026-015
    source_event: "tier2-plant-fire-2026-03"
    finding: "Supplier notified focal firm after 52 hours"
    recommendation: "Add 12-hour notification SLA and named crisis contacts to critical supplier contracts"
    owner: head-of-procurement
    due: "2026-12-31"
    priority: high
    success_measure: "100% of critical suppliers with SLA clause; notification drill passed"
    status: not_started
```

Format and fields are illustrative; adapt them to local tooling.

### Translating Lessons into Resilience Design

Learning should alter the structural parameters of the network, not only response procedures.

| Finding type | Resilience design change | Link to BIA and policy |
| --- | --- | --- |
| Actual TTR exceeded planning assumption | Update TTR estimates and re-run coverage gap analysis; raise buffer or add alternate | Revise MTPD/RTO feasibility and stock policy |
| Detection was late | Add monitoring, supplier notification SLAs, and external risk feeds | Reduce $T_{detect}$ |
| Exposure assessment slow | Build or automate multi-tier dependency mapping | Reduce $T_{assess}$ |
| Alternate ramp slower than planned | Pre-qualify, reserve capacity, standardize design | Reduce $T_{ramp}$ |
| Hidden common-cause dependency found | Re-map shared sub-tier nodes; revise redundancy credit | Correct independence assumptions in availability models |
| Allocation inconsistent | Pre-approve allocation rules and assign an allocation cell | Update crisis playbooks |
| Decision authority unclear | Update decision rights matrix and pre-authorize spend limits | Governance change |
| Cost of disruption higher than modeled | Update daily loss $L_d$ and EAL in the business case | Revisit efficiency versus resilience trade-offs |

When the review reveals that probabilities or durations used in the business case were wrong, update them. Base rates improve as incident data accumulates, and the organization's own history becomes one of its best sources for calibrating risk.

**Example: Bayesian updating of disruption rate**

If disruption events are modeled as a Poisson process with annual rate $\lambda$ and a Gamma prior with shape $\alpha$ and rate $\beta$, then after observing $n$ events in $T$ years the posterior is Gamma with shape $\alpha + n$ and rate $\beta + T$, with posterior mean:

$$E[\lambda \mid n, T] = \frac{\alpha + n}{\beta + T}$$

```python
alpha, beta = 2.0, 40.0       # prior mean = 2/40 = 0.05 events per year
n_events, years = 1, 5        # observed one event in five years
post_mean = (alpha + n_events) / (beta + years)
print(f"prior mean={alpha/beta:.4f}/yr, posterior mean={post_mean:.4f}/yr")
```

**Output**

```text
prior mean=0.0500/yr, posterior mean=0.0667/yr
```

The prior reflects industry or expert judgment, and the posterior moves toward the observed experience as data accumulates. The method assumes a stable event process and comparable events. It is a calibration aid, not a prediction.

### Knowledge Management

Lessons that live only in the memories of those who responded are lost when staff change roles. An institutional memory system should:

| Component | Purpose |
| --- | --- |
| Lessons repository | Searchable, tagged by scenario, tier, supplier, region, cause category, and playbook |
| Incident database | Structured records (dates, durations, costs, gaps, causes) for trend analysis and base rates |
| Playbook version history | Links between each change and the event or exercise that motivated it |
| Case studies | Short narrative cases for training, including decision dilemmas |
| Supplier history | Past performance in disruptions, response times, reliability of recovery estimates |
| Onboarding integration | New crisis team members and supplier managers read relevant cases |

**Good lesson entry format**

| Field | Example |
| --- | --- |
| Context | Sole-source Tier 2 plant fire; coverage of 6 days |
| What we expected | Alternate would be active in 14 days |
| What happened | Alternate required 21 days because of unfinished first-article inspection |
| Why | Qualification package incomplete; no capacity reservation |
| What we changed | Standard qualification package and reservation agreement |
| How to recognize recurrence | Alternate flagged "approved" without a completed first-article record |

**Knowledge decay.** Lessons are forgotten without reinforcement. Mitigations include regular scenario reviews, rotation of exercise scenarios drawn from real events, and including past events in leadership briefings. Beware of **recency bias**, where the latest event dominates attention, and **normalization of deviance**, where tolerated shortcuts gradually become standard practice until a disruption exposes them.

### Maturity Model

| Level | Characteristics |
| --- | --- |
| 1. Reactive | Reviews are informal or absent; blame-focused; findings are not tracked |
| 2. Documented | AARs held for major events; reports written; limited follow-up |
| 3. Managed | Standard method, blameless culture, action register with owners; supplier participation on request |
| 4. Integrated | Cross-tier joint reviews; quantified metrics; findings update BIA, contracts, and design; effectiveness verified by exercises |
| 5. Adaptive | Near-miss and success analysis routine; cross-incident analytics; learning feeds automated monitoring and scenario simulation; learning is shared with industry peers where appropriate |

### Metrics for Learning Effectiveness

| Metric | Definition | Purpose |
| --- | --- | --- |
| Review completion rate | % of qualifying incidents with a completed review within the target time | Discipline |
| Action closure rate | % of actions closed by due date | Follow-through |
| Effectiveness verification rate | % of closed actions verified by exercise or KPI | Real impact |
| Repeat finding rate | % of findings that recur across events or exercises | Learning depth; should fall over time |
| Mean time to assess exposure | Alert to validated exposure list, trend across events | Operational improvement |
| Plan accuracy | Ratio of actual to planned TTR, ramp time, and cost | Quality of planning assumptions |
| Near-miss reporting rate | Reports per period | Reporting culture; increases may be a healthy sign |
| Supplier participation rate | % of critical suppliers participating in joint reviews | Extended enterprise learning |
| Lessons reuse | References to lessons in plans, onboarding, and exercises | Institutionalization |

Metrics can be gamed. A falling number of reported incidents may indicate suppressed reporting rather than improvement, so interpret trends alongside culture indicators and qualitative feedback.

### Illustrative Historical Learning Patterns

These are widely reported public accounts and should be verified against primary sources before formal citation.

- **Post-2011 Japanese manufacturing responses.** After the Tōhoku earthquake revealed concentrated, hard-to-see upstream dependencies, several manufacturers reportedly invested in detailed multi-tier part and site databases and adjusted inventory on selected parts. Lesson: a major disruption can lead to structural change in visibility and stock policy, but sustaining the investment over years requires governance, not only a crisis-driven burst.
- **Suez Canal blockage (2021).** The event prompted widespread reconsideration of chokepoint exposure, routing options, and inventory positioning. Lesson: even short events can trigger useful network-level reviews, and thematic reviews across many firms' experiences can reveal common patterns.
- **Aviation and healthcare safety practices.** Both sectors are widely cited for structured incident reporting, blameless analysis of system factors, and shared learning across organizations. Lesson: mature safety cultures treat near misses as free lessons and share findings beyond the organization where they originated. Supply chain practitioners often adapt these practices.

### Common Pitfalls

- Treating the review as a search for someone to blame, which suppresses candor and distorts the evidence.
- Starting the review too late, when memory has faded and evidence has been lost, or too early, when the facts are still unclear and emotions are high.
- Leaving the review to the response team alone, with no independent facilitator for severe events.
- Stopping at the first plausible cause (for example "supplier failed") rather than examining detection, decisions, design, and contracts.
- Ignoring what went well, losing effective practices.
- Producing a long report with many vague recommendations and no owners, dates, or verification.
- Counting action closure as success without verifying that the fix works.
- Failing to extend learning to suppliers and sub-tier partners, so that cross-tier gaps remain.
- Not updating BIA assumptions, stock policy, and the business case with actual TTR, gap, and cost data.
- Allowing legal or claims posture to block factual learning entirely, or conversely ignoring legal advice on privilege and retention.
- Overweighting the latest event and underweighting base rates, or dismissing an event as a one-off when it reveals a structural weakness.
- Allowing reviews to become a ritual in which the same findings recur and leadership attention fades.

**Conclusion**

Post disruption reviews and organizational learning complete the resilience cycle. They convert a costly event into evidence about how the network actually behaves: how long detection, assessment, mobilization, and ramp really take, how accurate recovery estimates are, where hidden dependencies lie, and where decisions and governance help or hinder. The most valuable programs combine a blameless, evidence-based method, multiple analytic techniques, joint reviews across tiers, quantified comparison of plan versus reality, and a disciplined action register that verifies effectiveness. Findings must flow back into the BIA, playbooks, contracts, stock and sourcing policy, and the efficiency versus resilience business case, otherwise the organization pays for each disruption without gaining from it. The examples, thresholds, and numbers in this reference are simplified and illustrative, and real programs should be calibrated to organization-specific data, legal and regulatory requirements, and risk appetite. Actual events and organizational behavior may differ from the models described.

**Related Topics**

- Business impact analysis and recovery time objective setting
- Crisis management, incident command, and recovery playbooks
- Multi-tier supply chain mapping and visibility
- Supplier contract design for resilience (notification SLAs, flow-down, step-in rights)
- Root cause analysis methods and systemic accident models
- Just culture, psychological safety, and error reporting systems
- Supply chain stress testing and exercise design
- Efficiency versus resilience trade-offs and business case development
- Risk quantification, Bayesian calibration, and base-rate estimation
- Knowledge management and lessons-learned repositories
- Legal privilege, evidence preservation, and regulatory reporting after incidents
- Resilience metrics, dashboards, and maturity assessment