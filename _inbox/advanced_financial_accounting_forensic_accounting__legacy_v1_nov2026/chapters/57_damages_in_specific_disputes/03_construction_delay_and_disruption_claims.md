## Construction Delay and Disruption Claims


### Scope and Purpose

Construction delay and disruption disputes arise when a project finishes later than planned, or when work is performed less efficiently than planned, and the parties disagree on who is responsible and what it cost. A forensic accountant works alongside a forensic scheduler and counsel. The accountant's role is to:

1. Validate the cost and payroll data that underlie the claim.
2. Quantify time-related and productivity-related costs after entitlement is assigned.
3. Test for double counting, unsupported markups, and unreasonable assumptions.
4. Quantify owner-side damages (liquidated or actual).
5. Support settlement valuation, revenue recognition, and loss-contingency conclusions.

Claims have two distinct layers:

| Layer | Question | Primary Discipline |
| --- | --- | --- |
| Entitlement (liability) | Did an event delay completion or reduce productivity, and who bears the risk under the contract? | Forensic scheduling, contract interpretation, counsel |
| Quantum (damages) | What did the delay or disruption cost, and is the amount recoverable? | Forensic accounting, cost estimating |

**Key Points**

- Time and money are separate remedies. A contractor may be entitled to a time extension (relief from liquidated damages) without being entitled to compensation.
- Only delay to the **critical path** (the longest path controlling project completion) normally supports delay damages. A late non-critical activity that consumes available float typically does not.
- Quantum is only as reliable as the job cost records. Unsegregated cost coding and reconstructed after-the-fact records are the most common weaknesses.
- Cost methods are hierarchical. Project-specific actual-cost evidence is preferred over industry studies, and total cost approaches are disfavored.
- Contract terms (notice requirements, no-damages-for-delay clauses, consequential damages waivers, float ownership, concurrency rules) can change the outcome more than the arithmetic does. Confirm them with counsel before modeling.
- Legal rules vary by jurisdiction, forum, and contract form. Verify all legal parameters as of the engagement date.

---

### Core Concepts and Definitions

| Term | Meaning |
| --- | --- |
| Delay | Extension of an activity's or the project's completion date beyond plan |
| Critical delay | Delay to activities on the critical path that extends the project completion date |
| Disruption | Loss of productivity or efficiency caused by interference, without necessarily changing the completion date |
| Acceleration | Effort to complete earlier than the adjusted completion date, either directed or constructive |
| Excusable delay | Delay caused by an event for which the contract grants relief (owner-caused, force majeure, unusually severe weather) |
| Non-excusable delay | Delay that is the contractor's risk |
| Compensable delay | Excusable delay that also entitles the contractor to money, usually owner-caused delay |
| Non-compensable delay | Excusable delay giving time only |
| Total float | Time an activity can slip without delaying project completion |
| Free float | Time an activity can slip without delaying any successor |
| Concurrent delay | Independent delay events of different risk allocation that overlap in time and each independently delay completion |
| Pacing delay | A contractor deliberately slows its own non-critical work to match another party's critical delay |
| Fragnet | A small network of activities representing a delay event, inserted into a schedule for analysis |
| Data date | The date through which a schedule update reflects actual progress |
| Baseline schedule | The approved as-planned schedule against which progress is measured |
| As-built schedule | The record of actual start and finish dates, logic, and durations |

#### Delay Entitlement Outcomes

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 410" width="720" height="410" role="img" aria-labelledby="svgTitle2 svgDesc2">
<title id="svgTitle2">Delay Entitlement Outcomes (svg_diagram)</title>
<desc id="svgDesc2">Four categories of delay with typical time and money outcomes.</desc>
<rect x="0" y="0" width="720" height="410" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Delay Entitlement Outcomes (svg_diagram)</text>
<rect x="30" y="50" width="320" height="150" fill="#f3d6d6" stroke="#1a1a1a" />
<text x="190" y="76" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Non-excusable (contractor risk)</text>
<text x="190" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">No time extension</text>
<text x="190" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">No compensation</text>
<text x="190" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Exposure to liquidated or actual damages</text>
<text x="190" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Example: late subcontractor mobilization</text>
<rect x="370" y="50" width="320" height="150" fill="#fbe8c3" stroke="#1a1a1a" />
<text x="530" y="76" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Excusable, non-compensable</text>
<text x="530" y="105" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Time extension granted</text>
<text x="530" y="128" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">No additional money</text>
<text x="530" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Relief from liquidated damages</text>
<text x="530" y="180" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Example: unusually severe weather</text>
<rect x="30" y="215" width="320" height="150" fill="#d5e8d4" stroke="#1a1a1a" />
<text x="190" y="241" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Excusable, compensable (owner risk)</text>
<text x="190" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Time extension granted</text>
<text x="190" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Additional cost recoverable</text>
<text x="190" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Subject to notice and clause limits</text>
<text x="190" y="345" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Example: owner design change, late access</text>
<rect x="370" y="215" width="320" height="150" fill="#dae8fc" stroke="#1a1a1a" />
<text x="530" y="241" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">Concurrent delay</text>
<text x="530" y="270" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Time typically granted</text>
<text x="530" y="293" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Money denied or apportioned</text>
<text x="530" y="316" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="12" fill="#1a1a1a">Rule varies by jurisdiction and contract</text>
<text x="530" y="345" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Example: owner and contractor delays overlap</text>
<text x="360" y="395" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#444444">Typical outcomes only. Contract terms and governing law control.</text>
</svg>

---

### Contractual and Legal Framework

#### Common Contract Forms

| Form Family | Representative Provisions |
| --- | --- |
| AIA A201 (General Conditions) | Delay and extension-of-time provisions (Section 8.3), claims procedures (Article 15), mutual waiver of consequential damages |
| ConsensusDocs | Similar structure with different default risk allocation |
| FIDIC (Red Book family) | Extension-of-time (Sub-Clause 8.5) and claims (Sub-Clause 20.2) with strict notice periods |
| NEC (NEC4) | Compensation event mechanism with forecast-based assessment |
| JCT (UK) | Relevant Events (time) and Relevant Matters (loss and expense) |
| Federal (FAR) | Changes, Differing Site Conditions, Suspension of Work, and Government Delay of Work clauses, with claims under the Contract Disputes Act |

[Unverified: confirm current edition numbers and clause numbering for the form actually used.]

#### Notice and Claim Procedures

Many contracts require written notice within a stated period (commonly 7 to 28 days) as a condition precedent to time or money relief. Enforcement varies. Some courts and tribunals strictly enforce time bars, while others excuse late notice where the other party had actual knowledge and suffered no prejudice. A forensic accountant should record whether and when notices were given, because it affects which costs are recoverable.

#### No-Damages-for-Delay Clauses

These clauses bar monetary recovery for delay, leaving only a time extension. Courts commonly recognize exceptions, for example:

- Delay not contemplated by the parties
- Fraud or bad faith
- Active interference or willful conduct
- Abandonment

*Corinno Civetta Construction Corp. v. City of New York* (N.Y. 1986) is a frequently cited statement of these exceptions. Enforceability varies by state.

#### Waiver of Consequential Damages

Mutual waivers commonly cover lost profits, lost rents, loss of use, financing, and reputation. They can eliminate large owner-side and contractor-side categories (for example, unabsorbed overhead may be argued to be consequential or direct depending on jurisdiction). Many contracts carve out liquidated damages from the waiver. Review the executed terms.

#### Liquidated Damages (LDs)

A liquidated damages clause fixes a daily amount for late completion. It is generally enforceable if it was a reasonable forecast of anticipated loss at contracting and the actual loss was difficult to estimate. A clause that operates as a penalty is unenforceable (Restatement (Second) of Contracts §356). Under the prevention doctrine, an owner that caused delay may lose the right to assess LDs for the period, or may be unable to assess them unless an extension of time is properly granted.

#### Float Ownership

| Approach | Effect |
| --- | --- |
| Project-owned float | Float belongs to the project, and the first party to use it benefits |
| Owner-owned float | Owner may use float for its own purposes |
| Contractor-owned float | Contractor controls float on its own paths |

The contract may allocate float expressly. Without such a provision, courts and tribunals differ. The float rule affects whether an owner-caused delay to a non-critical activity is compensable.

#### Concurrent Delay Rules

- **Federal US practice**: Where both parties contribute to the delay and the contractor cannot clearly apportion responsibility, neither party typically recovers delay damages, although a time extension may be available (*Essex Electro Engineers v. Danzig*, Fed. Cir. 2000). The contractor must also show the delay affected overall completion, not only a single task (*Sauer Inc. v. Danzig*, Fed. Cir. 2000).
- **UK practice**: *Henry Boot Construction v. Malmaison Hotel* (1999) is commonly cited for granting a time extension for concurrent delay. The Society of Construction Law (SCL) Delay and Disruption Protocol recommends time but not money for true concurrency. *North Midland Building v. Cyden Homes* (2018) held that contract wording can alter the default result.
- Other jurisdictions apportion damages by responsibility.

[Unverified: the governing rule in any specific jurisdiction should be confirmed by counsel.]

#### Federal Procurement Overlay

- Claims are governed by the Contract Disputes Act (41 U.S.C. §§7101–7109). Claims above $100,000 require certification (§7103(b)).
- Interest on a certified claim generally runs from the contracting officer's receipt of the claim (§7109).
- Suspension of Work (FAR 52.242-14) permits an equitable adjustment for unreasonable delay but excludes profit.
- Cost allowability follows FAR Part 31, including 31.105 (construction) and 31.205-20 (interest and financial costs are generally unallowable).
- Costs of prosecuting claims against the government are generally unallowable (FAR 31.205-47), while costs of preparing requests for equitable adjustment may be allowable contract administration costs [Unverified: confirm contract-specific rules].
- Inflated or unsupported claims create exposure under CDA anti-fraud provisions (41 U.S.C. §7103(c)(2)) and the False Claims Act (31 U.S.C. §§3729–3733).

#### Related Doctrines

| Doctrine | Principle |
| --- | --- |
| *Spearin* doctrine (*United States v. Spearin*, 1918) | An owner impliedly warrants the adequacy of the plans and specifications it furnishes |
| Differing site conditions | Contract clauses allocate risk of materially different subsurface or latent conditions |
| *Severin* doctrine (*Severin v. United States*, 1943) | A prime contractor may pass through a subcontractor's claim if the prime remains liable to the subcontractor |
| Mitigation | The claiming party must take reasonable steps to limit losses |
| Constructive change | Owner conduct that effectively requires extra work without a formal change order |

---

### Schedule Analysis Fundamentals

#### Critical Path Method Equations

For finish-to-start relationships without lags:

$$EF_i = ES_i + D_i, \qquad ES_j = \max_{i \in Pred(j)} EF_i$$



$$LS_i = LF_i - D_i, \qquad LF_i = \min_{j \in Succ(i)} LS_j$$



$$TF_i = LS_i - ES_i = LF_i - EF_i$$



$$FF_i = \min_{j \in Succ(i)} ES_j - EF_i$$

Activities with $TF_i \le 0$ lie on the critical path. For a delay $\delta$ to a single activity $i$ with no other changes:

$$\Delta_{project} = \max(0, \delta - TF_i)$$

#### Example 1: Float Consumption

**Facts**: A five-activity network with durations in days:

| Activity | Predecessor | Duration | ES | EF | LS | LF | Total Float |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | none | 10 | 0 | 10 | 0 | 10 | 0 |
| B | A | 15 | 10 | 25 | 10 | 25 | 0 |
| C | A | 12 | 10 | 22 | 13 | 25 | 3 |
| D | B, C | 20 | 25 | 45 | 25 | 45 | 0 |
| E | D | 8 | 45 | 53 | 45 | 53 | 0 |

The critical path is A → B → D → E with a duration of 53 days. Activity C has 3 days of float.

An owner-caused event delays Activity C by 5 days:

- Float consumed: 3 days
- Project delay: $\max(0, 5 - 3) = 2$ days
- New completion: 55 days

The event is therefore a 5-day delay to an activity but only a 2-day critical delay. This is why entitlement analyses distinguish activity delay from project delay.

---

### Forensic Schedule Analysis Methods

The AACE International Recommended Practice 29R-03 (Forensic Schedule Analysis) classifies methods by observation versus modeling, static versus dynamic logic, and additive versus subtractive modeling. The SCL Protocol describes comparable methods and gives guidance on selection. [Unverified: confirm current revision dates of AACE RP 29R-03, AACE RP 52R-06 (Prospective Time Impact Analysis), and the SCL Protocol (2nd ed., 2017).]

| Method | Approach | Strengths | Weaknesses |
| --- | --- | --- | --- |
| As-planned versus as-built (gross comparison) | Compare baseline dates and durations to actual dates | Simple, transparent | Does not test logic or criticality, so cannot prove causation |
| Impacted as-planned | Insert delay fragnets into the baseline | Simple, prospective in nature | Ignores actual progress and logic changes, often disfavored for retrospective claims |
| Collapsed as-built (but-for) | Remove owner-caused events from the as-built network and measure the earlier completion | Uses actual events | Requires reliable as-built logic, which is often reconstructed and subjective |
| Time impact analysis (TIA) | Insert a fragnet into the contemporaneous update immediately before the event | Reflects conditions when the event occurred | Needs reliable updates, and forecasts may be disputed |
| Windows (contemporaneous period) analysis | Divide the project into windows between schedule updates and analyze critical path shifts and completion forecast changes in each | Widely accepted, reflects contemporaneous status and logic changes | Labor intensive and depends on update quality |

Acceptance of each method varies by forum and jurisdiction. Selection factors include the quality of contemporaneous records, availability of native schedule files, project size and complexity, the scope of delay events, and the time and cost proportionate to the dispute.

```mermaid
flowchart TD
    A["Purpose of analysis"] --> B{"Prospective or retrospective?"}
    B -- "Prospective" --> C["Time impact analysis on current update"]
    B -- "Retrospective" --> D{"Reliable contemporaneous updates?"}
    D -- "Yes" --> E["Windows analysis"]
    D -- "No" --> F{"Reliable as-built data?"}
    F -- "Yes" --> G["Collapsed as-built or recreated updates"]
    F -- "No" --> H["Gross comparison with stated limitations"]
    E --> I["Cross-check with second method where practical"]
    G --> I
    H --> I
```

#### Example 2: Windows Analysis Summary

**Facts**: A $12,000,000 hospital pavilion contract has a 540-day duration. Three windows are analyzed between schedule updates:

| Window | Days | Forecast Completion at Start | Forecast Completion at End | Change | Cause |
| --- | --- | --- | --- | --- | --- |
| 1 | 0–180 | 540 | 540 | 0 | No critical delay |
| 2 | 181–360 | 540 | 575 | +35 | Owner design change (critical), with contractor late rebar procurement concurrent for 10 of the 35 days |
| 3 | 361–540 | 575 | 615 | +40 | Owner differing site condition (+25) and contractor MEP sequencing (+15) |

**Results**:

- Total project delay: $615 - 540 = 75$ days
- Owner-caused critical delay: $35 + 25 = 60$ days
- Contractor-caused delay: 15 days
- Concurrency inside Window 2: 10 days
- Excusable time extension: 60 days, including 10 concurrent days
- Compensable days (owner delay, not concurrent): $60 - 10 = 50$ days
- Excusable non-compensable (concurrent): 10 days

This example applies the common rule of time-without-money for concurrency. Under an apportionment regime, the 10 concurrent days might be split. The model should show both outcomes when the rule is unsettled.

#### Prospective TIA Mechanics

1. Select the schedule update immediately before the event.
2. Verify the update's data date, logic, and progress.
3. Build a fragnet with realistic durations and logic ties.
4. Insert the fragnet and recalculate.
5. Measure the change in forecast completion.
6. Document assumptions, and distinguish approved from disputed fragnet durations.

---

### Concurrent Delay, Pacing, and Float

#### Analyzing Concurrency

1. Identify each delay event, its start and end, and its risk allocation.
2. Determine whether each independently drove, or would have driven, the critical path during the same period (true concurrency) or whether one event preceded the other (sequential delays).
3. Test whether one delay was only apparent because logic was changed or float was misallocated.
4. Apply the governing rule (time only, apportionment, or no recovery).

#### Pacing

A contractor that slows non-critical work in response to an owner critical delay may be acting legitimately. Pacing is typically credible only if contemporaneously documented and if the contractor retained the ability to resume full pace. Undocumented pacing explanations raised after the fact receive little weight.

#### Common Analytical Errors

- Treating late non-critical work as critical
- Ignoring logic changes between updates
- Measuring delay from the planned start date of an activity instead of the effect on completion
- Double counting overlapping delay periods
- Assigning sole responsibility to one party without considering concurrent contractor events

---

### Quantifying Delay Damages (Contractor Side)

#### Cost Categories

| Category | Description | Typical Support |
| --- | --- | --- |
| Extended field (site) overhead | Time-related site costs: supervision, trailers, utilities, small tools, vehicles, insurance, security | Job cost ledger, payroll, vendor invoices, daily reports |
| Unabsorbed / extended home office overhead (HOOH) | Share of company overhead for the period the contract was extended | Company financial statements, billings, formulas below |
| Idle equipment | Cost of owned or rented equipment kept on site without productive use | Equipment logs, rental invoices, ownership rate schedules |
| Escalation | Higher wage, material, or subcontract prices for work performed later than planned | Wage agreements, price indices, supplier quotes |
| Labor and material inefficiency | Lost productivity during delay and re-sequencing | See Disruption section |
| Acceleration | Overtime, extra shifts, expedited deliveries | Payroll, overtime records, freight invoices |
| Financing / interest | Cost of capital on delayed receipts | Statutory or contractual interest basis |
| Lost profit / opportunity | Profit on other projects not obtained because of tied-up capacity | Bonding capacity, bid history, pipeline records |
| Subcontractor delay costs | Subcontractor's own delay costs, passed through | Subcontractor records, liquidating agreements |
| Claim preparation costs | Costs of preparing the claim | Recoverability varies |

#### Extended Field Overhead

$$EFO = \left(\sum_{k} R_k \times Q_k\right) \times D_c$$

where $R_k$ is the daily cost of time-related resource $k$, $Q_k$ the quantity, and $D_c$ the number of compensable delay days.

Rates should be derived from actual cost records of the delay period, compared with the baseline estimate to confirm that the costs were actually incurred and were time-related rather than fixed or quantity-driven.

#### Example 3: Extended Field Overhead

**Facts**: The compensable delay is 50 days (from Example 2). Daily time-related site costs:

| Item | Daily Cost |
| --- | --- |
| Project manager | $1,850 |
| Superintendent | $1,400 |
| Site office and trailers | $220 |
| Temporary utilities | $180 |
| Small tools and vehicles | $310 |
| **Total** | **$3,960** |

**Calculation**: $\$3,960 \times 50 = \$198,000$

An additional contractual markup for overhead and profit may or may not be recoverable, depending on the clause. Where HOOH is separately claimed, a percentage markup on delay costs risks double recovery of overhead.

#### Home Office Overhead Formulas

**Eichleay formula** (originating in *Eichleay Corp.*, ASBCA, 1960):

$$A = \frac{CB}{TB} \times HOOH_{period}$$



$$B = \frac{A}{DP}, \qquad C = B \times DD$$

where $CB$ is contract billings, $TB$ is total company billings for the contract period, $HOOH_{period}$ is total home office overhead for that period, $DP$ is days of contract performance, and $DD$ is days of compensable delay.

Under federal case law, recovery typically requires that the contractor was put on standby and was unable to take on other work during the delay (*Wickham Contracting Co. v. Fischer*, Fed. Cir. 1994, and later decisions) [Unverified: confirm current Federal Circuit requirements].

**Hudson formula** (UK origin, uses the bid-stage overhead and profit percentage):

$$HOOH_{Hudson} = \frac{h}{100} \times \frac{c}{cp} \times pd$$

**Emden formula** (same structure, using the actual overhead and profit percentage drawn from the contractor's accounts):

where $h$ is the overhead and profit percentage, $c$ the contract sum, $cp$ the contract period, and $pd$ the period of delay (with consistent time units).

#### Example 4: Home Office Overhead

**Facts**: Contract billings $12,000,000. Total company billings during the contract period $80,000,000. Total company HOOH for the period $6,400,000. Performance period 540 days. Compensable delay 50 days.

**Eichleay calculation**:

- Allocable HOOH: $\frac{12,000,000}{80,000,000} \times 6,400,000 = \$960,000$
- Daily HOOH: $\frac{960,000}{540} \approx \$1,777.78$
- Claim: $\$1,777.78 \times 50 \approx \$88,888.89$

**Hudson/Emden illustration** with $h = 9\%$:

$$0.09 \times \frac{12,000,000}{540} \times 50 = 0.09 \times 22,222.22 \times 50 = \$100,000$$

The two approaches produce different figures from the same facts. A forensic accountant should state the formula, its inputs, its limitations (for example, that formulas assume overhead is fixed and that the delayed project would otherwise have generated billings that absorbed overhead), and any evidence that overhead was or was not actually unabsorbed.

#### Idle Equipment

Idle owned equipment is commonly priced at a reduced ownership-only rate, often 50% of a published ownership rate (for example, a Blue Book schedule), with operating costs excluded [Unverified: confirm the governing rate rule in the contract or FAR 31.105(d)].

**Example 5: Idle Crane**: Ownership rate $1,200 per day, standby rate 50\% = $600 per day, idle for 20 days:

$$\$600 \times 20 = \$12,000$$

#### Escalation

$$Esc = \sum_{m} V_m \times \left(\frac{I_{m,actual}}{I_{m,planned}} - 1\right)$$

where $V_m$ is the value of work category $m$ priced at planned levels and performed late, and $I$ is the relevant wage or price index.

**Example 6**: $2,400,000 of remaining work performed after the delay, with an index ratio of 1.042:

$$2,400,000 \times 0.042 = \$100,800$$

The model should confirm that the contract had no escalation clause already compensating the increase, that costs were actually incurred (not merely forecast), and that the index is appropriate for the specific trades.

#### Financing and Interest

Contractor financing cost is usually recovered, if at all, as statutory, contractual, or prejudgment interest rather than as a separate damages line. Federal contractors generally recover CDA interest on certified claims and not borrowing costs (FAR 31.205-20). Rules for prejudgment interest on private contracts vary by state.

#### Lost Profit and Capacity

Lost profit from unobtained work requires proof that capacity was truly constrained, that specific opportunities were lost, and that profit on them was reasonably certain. Courts frequently reject such claims as speculative, and the associated expert opinions are vulnerable to FRE 702 challenges.

#### Markup

- Confirm whether the contract allows markup on delay costs and at what rate.
- Under the federal Suspension of Work clause, profit is excluded.
- Do not apply a percentage markup on top of an Eichleay-type overhead allocation.

---

### Disruption and Loss of Productivity

Disruption claims allege that the contractor spent more labor or equipment hours than planned because of events such as late or changed drawings, out-of-sequence access, trade stacking, overcrowding, congestion, rework, extended overtime, and weather following delay. Disruption may exist with or without a critical delay.

#### Method Hierarchy

AACE RP 25R-03 (Estimating Lost Labor Productivity in Construction Claims) organizes methods roughly by reliability [Unverified: confirm current revision]:

| Tier | Method | Description |
| --- | --- | --- |
| 1 | Project-specific studies | Measured mile, baseline productivity, earned value analysis, work sampling, activity-level comparisons |
| 2 | Project comparison | Productivity on a similar project by the same contractor |
| 3 | Industry studies | Published factors (for example, MCAA, NECA, Business Roundtable overtime studies, Leonard study) |
| 4 | Cost-based | Modified total cost and total cost, discussed below |

Industry-study factors are widely criticized as generalized and are accepted by some forums only to corroborate project-specific evidence [Unverified: acceptance varies by forum].

#### Measured Mile

$$H_{expected} = \frac{H_{unimp}}{Q_{unimp}} \times Q_{imp}$$



$$LostHours = H_{imp} - H_{expected}, \qquad LossPct = \frac{LostHours}{H_{expected}}$$

where $H$ is actual labor hours, $Q$ is installed quantity, "unimp" refers to an unimpacted comparison period, and "imp" refers to the impacted period. The measured mile was accepted in decisions such as *Clark Concrete Contractors v. GSA* (GSBCA, 1999).

**Selection criteria for the comparison period**:

- Same type of work, crew composition, and tools
- Similar conditions (season, elevation, access)
- Unimpacted by the claimed disruption events
- Long enough to be representative and free of learning-curve start-up effects
- Not affected by contractor-caused inefficiencies

#### Example 7: Measured Mile

**Facts**: Conduit installation. The unimpacted period installed 2,000 LF in 400 labor hours. The impacted period installed 6,000 LF in 1,620 hours. Burdened labor rate $68 per hour.

**Calculation**:

- Baseline productivity: $400/2,000 = 0.20$ hours per LF
- Expected hours for impacted quantity: $0.20 \times 6,000 = 1,200$ hours
- Lost hours: $1,620 - 1,200 = 420$ hours
- Loss percentage: $420/1,200 = 35\%$
- Cost: $420 \times \$68 = \$28,560$

#### Earned Value / Budget-Based Approach

$$LostHours = H_{actual} - H_{bid} - H_{changes} - H_{contractor}$$

#### Example 8: Budget-Based Loss

**Facts**: Bid 10,000 hours. Actual 13,200 hours. Approved change orders already compensated 600 hours. Contractor-attributable inefficiencies (workmanship rework, bid shortfall) 1,000 hours. Rate $72 per hour.

**Calculation**:

- Lost hours attributable to owner: $13,200 - 10,000 - 600 - 1,000 = 1,600$
- Cost: $1,600 \times \$72 = \$115,200$

This approach depends on the reasonableness of the bid and on a defensible apportionment of contractor-caused inefficiency.

#### Overtime and Fatigue

Extended overtime can reduce productivity. Published overtime productivity tables are often used but criticized, and are best corroborated with project data [Unverified: reliability varies by dataset]. Overtime effects overlap with acceleration costs, so the model must prevent double counting.

#### Cumulative Impact and Ripple Effect

Claims that many small changes collectively disrupted the work are viewed skeptically unless the contractor ties specific events to measurable productivity loss and the contract does not contain a release of cumulative impact claims.

---

### Acceleration

#### Constructive Acceleration Elements

Typically the contractor must show:

1. An excusable delay entitling it to a time extension
2. Timely notice and a request for the extension
3. Denial or failure to grant the extension
4. An owner demand to complete by the original date (explicit or implied)
5. Actual additional cost incurred in response

#### Quantification

Acceleration costs include premium pay, added shifts or crews, expedited material delivery, additional supervision, and productivity loss from out-of-sequence or crowded work. Compensation is limited to costs reasonably incurred to recover the lost time, and should be measured against what would have been incurred without acceleration.

#### Example 9: Overtime Premium

**Facts**: 20 workers work 10 overtime hours per week for 8 weeks. Base rate $45 per hour with time-and-a-half overtime, and straight time already included in the base budget.

**Calculation**:

- Overtime hours: $20 \times 10 \times 8 = 1,600$
- Premium per hour: $0.5 \times \$45 = \$22.50$
- Acceleration premium cost: $1,600 \times \$22.50 = \$36,000$

---

### Total Cost and Modified Total Cost

The total cost method claims the difference between actual cost and the contract bid. Courts regard it as a last resort. Modified total cost adjusts for contractor responsibility and unreasonable bid assumptions. The traditional four-part test requires showing:

1. It is impracticable to prove actual losses directly
2. The bid was reasonable
3. Actual costs were reasonable
4. The contractor was not responsible for the added costs

(See *Servidone Construction Corp. v. United States*, Fed. Cir. 1991, and *Propellex Corp. v. Brownlee*, Fed. Cir. 2003.)

#### Example 10: Modified Total Cost

**Facts**: Actual cost $5,850,000. Adjusted bid-based budget $5,200,000.

| Step | Amount |
| --- | --- |
| Gross overrun | $650,000 |
| Less: bid deficiency (underestimated quantities) | ($90,000) |
| Less: contractor-caused inefficiency | ($180,000) |
| Less: amounts already compensated through change orders | ($120,000) |
| **Modified total cost claim (before markup)** | **$260,000** |

The remaining amount still requires proof that the residual overrun is owner-attributable. A forensic accountant should identify all adjustments and show sensitivity to the contested ones.

---

### Owner-Side Damages

#### Liquidated Damages

An owner may assess LDs for each day of non-excusable delay after the adjusted completion date. Analysis steps:

1. Determine the adjusted completion date after all excusable time extensions.
2. Count days of delay beyond that date.
3. Multiply by the contractual daily rate.
4. Evaluate any enforceability challenge (penalty, prevention, waiver, notice).

#### Actual Delay Damages

Where no LD clause exists, or where the contract permits actual damages, typical components include:

- Lost rent or revenue from delayed occupancy
- Holdover or temporary facility costs
- Extended owner staff, architect, engineer, and construction manager fees
- Additional financing interest and insurance
- Cost of replacement capacity or additional move-in cost

Mutual consequential damages waivers may bar some categories. Confirm whether liquidated or direct delay damages are carved out.

#### Example 11: LD Correction

**Facts**: The owner withheld LDs for 75 days at $2,500 per day. The windows analysis (Example 2) shows 60 days are excusable and 15 are contractor-caused.

- LDs withheld: $75 \times \$2,500 = \$187,500$
- LDs properly assessable: $15 \times \$2,500 = \$37,500$
- LDs to be returned: $\$187,500 - \$37,500 = \$150,000$

---

### Subcontractor and Pass-Through Claims

- A prime contractor may sponsor subcontractor claims against the owner, subject to the *Severin* doctrine and contract terms.
- Liquidating agreements fix the prime's liability to the subcontractor according to the outcome of the owner claim.
- Review whether the subcontractor's costs have been audited, are separately supportable, and avoid duplication with prime contractor costs.
- Subcontractor delay costs may exceed the subcontractor's own contract value if ripple effects are claimed, so verify causation for each trade.

---

### Data Sources and Forensic Data Integrity

#### Primary Sources

| Source | Use | Typical Limitations |
| --- | --- | --- |
| Native schedule files (Primavera XER, Microsoft Project, Asta) | Logic, durations, actual dates, calendars, baseline and updates | Retroactive edits, missing versions, calendar changes |
| Daily reports, field logs, photos, drone imagery | Contemporaneous progress and site conditions | Selective or incomplete |
| Job cost ledger and general ledger | Cost by cost code and period | Miscoding, lump-sum entries |
| Payroll registers, certified payroll, timesheets | Labor hours and burdens | Allocation across jobs |
| Equipment logs and rental invoices | Idle and active equipment time | Operator-entered data |
| Purchase orders, invoices, change order logs, RFI and submittal logs | Material, subcontract, and change history | Missing documents |
| Correspondence, meeting minutes, notices | Notice compliance, causation, knowledge | Authorship and metadata questions |
| Baseline estimate and bid files | Budgeted quantities, productivity, overhead | May be revised after award |

#### Schedule Data Integrity Tests

1. Compare each schedule version to the prior version for logic, duration, calendar, and constraint changes.
2. Check actual dates for backdating or later revision.
3. Test for out-of-sequence progress and the scheduling option used (retained logic versus progress override), which can change calculated dates.
4. Run a schedule quality assessment, such as the DCMA 14-Point Assessment (logic, leads, lags, relationship types, hard constraints, high float, negative float, high duration, invalid dates, resources, missed tasks, critical path test, critical path length index, baseline execution index).
5. Confirm that the as-built schedule is consistent with daily reports and cost records.

#### Cost Data Integrity Tests

1. Reconcile the job cost ledger to the general ledger and to work-in-progress schedules.
2. Reconcile labor hours to payroll registers and verify burden rates (taxes, insurance, benefits).
3. Test cost coding for segregation of base-contract cost, change-order cost, and delay cost.
4. Confirm that claimed costs were incurred (invoices paid, not merely accrued).
5. Check for costs claimed in more than one category (for example, supervision in both field overhead and productivity loss).
6. Compare claimed rates to actual rates and to contractual rate schedules.

---

### Python Illustration: Core Calculations

The following code is illustrative. Production models need full logic types (start-to-start, finish-to-finish, lags), calendars, constraints, and audit trails. Results may differ from commercial scheduling software for networks with those features.

```python
def cpm(acts):
    order = list(acts)  # assumes topological order
    es, ef = {}, {}
    for a in order:
        es[a] = max((ef[p] for p in acts[a]["pred"]), default=0)
        ef[a] = es[a] + acts[a]["dur"]
    finish = max(ef.values())
    succ = {a: [] for a in order}
    for a in order:
        for p in acts[a]["pred"]:
            succ[p].append(a)
    ls, lf = {}, {}
    for a in reversed(order):
        lf[a] = min((ls[s] for s in succ[a]), default=finish)
        ls[a] = lf[a] - acts[a]["dur"]
    tf = {a: ls[a] - es[a] for a in order}
    return es, ef, ls, lf, tf, finish

def eichleay(contract_billings, total_billings, total_hooh, perf_days, delay_days):
    allocable = contract_billings / total_billings * total_hooh
    daily = allocable / perf_days
    return round(allocable, 2), round(daily, 2), round(daily * delay_days, 2)

def measured_mile(h_unimp, q_unimp, h_imp, q_imp):
    baseline = h_unimp / q_unimp
    expected = baseline * q_imp
    lost = h_imp - expected
    return round(baseline, 4), round(expected, 2), round(lost, 2), round(lost / expected, 4)

acts = {
    "A": {"dur": 10, "pred": []},
    "B": {"dur": 15, "pred": ["A"]},
    "C": {"dur": 12, "pred": ["A"]},
    "D": {"dur": 20, "pred": ["B", "C"]},
    "E": {"dur": 8,  "pred": ["D"]},
}
_, _, _, _, tf, finish = cpm(acts)
print(finish, tf)

acts["C"]["dur"] += 5          # 5-day delay to the non-critical activity C
print(cpm(acts)[5])

print(eichleay(12_000_000, 80_000_000, 6_400_000, 540, 50))
print(measured_mile(400, 2000, 1620, 6000))
```

**Output** (expected):



```
53 {'A': 0, 'B': 0, 'C': 3, 'D': 0, 'E': 0}
55
(960000.0, 1777.78, 88888.89)
(0.2, 1200.0, 420.0, 0.35)
```

---

### Engagement Workflow

```mermaid
flowchart TD
    A["Retention and scope with counsel"] --> B["Collect contract, notices, change orders, correspondence"]
    B --> C["Collect native schedules and job cost data"]
    C --> D["Validate schedule logic and reconcile cost to ledger"]
    D --> E["Establish baseline and as-built"]
    E --> F["Select schedule analysis method"]
    F --> G["Identify critical delay events and responsibility"]
    G --> H{"Concurrency present?"}
    H -- "Yes" --> I["Apply governing apportionment rule"]
    H -- "No" --> J["Assign time and cost responsibility"]
    I --> J
    J --> K["Quantify delay, disruption, acceleration costs"]
    K --> L["Test for double counting and unsupported markups"]
    L --> M["Sensitivity analysis and expert report"]
```

---

### Consolidated Claim Build-Up

#### Example 12: Pavilion Project Claim Summary

The amounts below combine the individual calculations for the hospital pavilion project. Each category must be supported independently and tested for overlap.

| Component | Basis | Amount |
| --- | --- | --- |
| Extended field overhead | 50 compensable days × $3,960 | $198,000.00 |
| Idle equipment | 20 days × $600 | $12,000.00 |
| Escalation | $2,400,000 × 4.2\% | $100,800.00 |
| Acceleration premium | 1,600 OT hours × $22.50 | $36,000.00 |
| Lost productivity (measured mile) | 420 hours × $68 | $28,560.00 |
| **Subtotal: direct delay and disruption costs** |  | **$375,360.00** |
| Unabsorbed home office overhead (Eichleay) | 50 days × $1,777.78 | $88,888.89 |
| **Total delay and disruption costs** |  | **$464,248.89** |
| Return of improperly withheld LDs | 60 days × $2,500 | $150,000.00 |
| **Gross entitlement before interest** |  | **$614,248.89** |
| Illustrative simple interest (4.5%, 1 year) |  | $27,641.20 |
| **Illustrative total with interest** |  | **$641,890.09** |

The remaining $37,500 of LDs (15 contractor-caused days) stays withheld, so it is not deducted again.

**Overlap tests the analyst should apply**:

- If acceleration actually recovered time, extended field overhead for the same days may be overstated.
- Overtime premium and measured mile productivity loss may both capture overtime inefficiency.
- Escalation on work already included in an escalation clause may be duplicative.
- Eichleay home office overhead cannot also be recovered through a percentage markup.
- Interest should not accrue on amounts not yet incurred or on the withheld-LD refund beyond its actual withholding date.

---

### Defense-Side and Owner-Side Analyses

A forensic accountant reviewing a contractor's claim commonly evaluates:

1. **Entitlement foundations**: notice compliance, contractual risk allocation, no-damages-for-delay clauses, releases and waivers in change orders or payment applications.
2. **Schedule methodology**: reliability of the baseline, logic changes, criticality, float use, and whether the method fits the data.
3. **Concurrency and contractor-caused delay** that offset owner responsibility.
4. **Cost reasonableness**: actual versus estimated rates, indirect cost allocation, unrelated time-related cost, and costs that would have been incurred anyway.
5. **Productivity methods**: validity of the unimpacted comparison period, reasonableness of the bid, and attribution of contractor inefficiency.
6. **Double recovery** across categories and between the prime and its subcontractors.
7. **Mitigation**: whether the contractor took reasonable steps to limit losses.
8. **Markup and interest** rates against contractual and statutory limits.
9. **Owner-side exposure**: LD enforceability, actual damages support, and potential counterclaims.

#### Common Methodological Errors to Test For

- Treating all late activities as critical
- Measuring delay against an unrealistic or never-approved baseline
- Using bid-stage productivity as proof of what was achievable without proof the bid was reasonable
- Applying industry-study factors without project-specific corroboration
- Using whole-project overhead rates when only part of the project was delayed
- Ignoring change orders that already compensated for delay or disruption
- Including costs that predate the delay event
- Claiming the same supervision cost in multiple categories

---

### Accounting and Reporting Implications

#### Contractor Revenue Recognition (ASC 606 / IFRS 15)

| Issue | Treatment Summary |
| --- | --- |
| Unapproved change orders and claims | Evaluate whether a contract modification exists and is enforceable (ASC 606-10-25-10 to 25-13). If the price is not approved, estimate variable consideration subject to the constraint, recognizing revenue only to the extent a significant reversal is not probable (ASC 606-10-32-11). |
| Liquidated damages | Treated as variable consideration that reduces the transaction price when assessed or expected |
| Cost-to-cost measure of progress | Delay and disruption costs raise estimated total cost and can reduce percentage of completion and margin |
| Loss provisions | A contract expected to generate a loss requires a provision for the entire anticipated loss (ASC 605-35-25-45 remains applicable after ASC 606 adoption) |
| IFRS equivalents | IFRS 15 variable consideration and constraint; IAS 37 onerous contracts |

Overly optimistic claim recognition is a recurring financial reporting risk. Forensic review compares recognized claim revenue to the contemporaneous evidence of enforceability.

#### Owner-Side and Counterparty Exposure (ASC 450-20 / IAS 37)

| Likelihood | Estimable | Treatment |
| --- | --- | --- |
| Probable | Yes | Accrue best estimate (or low end of range if no amount is better) |
| Probable | No | Disclose |
| Reasonably possible | Yes or no | Disclose nature and range, or state that no estimate can be made |
| Remote | Any | Generally no disclosure |

Under ASC 450-30, gain contingencies, including a contractor's pending claim against an owner, are generally not recognized until realized, except as permitted by ASC 606 variable consideration for contract revenue. Under IFRS, IAS 37 requires recognition of a provision when an outflow is probable (more likely than not).

---

### Fraud, Claim Inflation, and Red Flags

| Indicator | Possible Implication |
| --- | --- |
| Claim amount near the total cost overrun | Disguised total cost claim |
| Unusually round or identical daily rates across categories | Estimated rather than actual costs |
| Schedule updates with retroactively changed logic or actual dates | Manipulation of critical path or causation |
| Baseline schedule revised after the delay occurred | Reconstructed baseline |
| Costs coded to change orders that also appear in base-contract cost reports | Double billing |
| Labor hours claimed greater than payroll records | Overstated hours |
| Supervision claimed full-time on multiple projects | Cost allocation abuse |
| Unbalanced or front-loaded bid | Understated early costs, inflated overrun |
| Subcontractor claims lacking subcontractor records | Pass-through inflation |
| Claim preparation costs buried in delay categories | Disallowed cost shifting |
| Sudden notices after substantial completion | Claims constructed after the fact |
| Home office overhead claimed without evidence of standby | Formula applied without foundation |

Intentional misstatement can create liability under contract, anti-fraud provisions of federal procurement statutes, and state fraud laws.

---

### Expert Report and Testimony Considerations

#### Report Components

1. Assignment, scope, and materials relied upon
2. Qualifications and compensation
3. Summary of opinions
4. Data sources and validation procedures
5. Methodology, with each assumption flagged as provided by counsel, derived from data, or an expert judgment
6. Results with sensitivity analysis (for example, with and without the contested concurrency allocation, with alternate overhead formulas, with and without contested productivity periods)
7. Limitations and reservation to update
8. Exhibits and summaries compliant with FRE 1006

#### Admissibility Pressure Points (FRE 702 / Daubert)

Federal Rule of Evidence 702 was amended in 2023 to emphasize that the proponent must show it is more likely than not that the testimony meets the reliability requirements. Common challenges include:

- Is the schedule method testable, accepted, and properly applied to reliable data?
- Is the comparison period for a measured mile truly unimpacted and comparable?
- Is the damages model consistent with the liability theory?
- Are factual assumptions supported by evidence rather than merely supplied by counsel?
- Can the work be reproduced from the produced data?
- Does the opinion rely on speculative lost opportunity or an unfounded total cost approach?

#### Dispute Forums

Claims are resolved in litigation, arbitration (for example, under construction industry arbitration rules), dispute review boards, and, for federal contracts, the Armed Services Board of Contract Appeals, the Civilian Board of Contract Appeals, or the Court of Federal Claims. Procedures, discovery scope, and evidentiary standards differ by forum.

**Conclusion**

Construction delay and disruption damages require three things to be aligned: a defensible entitlement analysis (critical path, risk allocation, concurrency), a quantum model built on reconciled project cost records with the highest-quality available productivity evidence, and a clear view of contract and legal limits (notice, waivers, no-damages-for-delay clauses, markup and overhead rules). Presenting alternative outcomes where law or fact is unsettled, and explicitly testing for double counting, makes the analysis credible. Jurisdiction-specific rules change, so each engagement should verify current law and contract terms with counsel.

**Related Topics**

- Forensic Schedule Analysis and Critical Path Methodology
- Concurrent Delay and Apportionment Doctrines
- Loss of Productivity Measurement and the Measured Mile
- Eichleay, Hudson, and Emden Overhead Formulas
- Constructive Acceleration Claims
- Total Cost and Modified Total Cost Methods
- Liquidated Damages and Owner Delay Damages
- Differing Site Conditions and Changes Clause Claims
- Subcontractor Pass-Through and Liquidating Agreements
- Federal Government Contract Claims and Cost Principles (FAR Part 31)
- Revenue Recognition for Construction Contracts and Claims
- Construction Fraud and Claim Inflation Detection
- Daubert and FRE 702 Standards for Damages Experts