## Executive Recommendation and Capstone Defense


### Overview

An executive recommendation turns a supply chain architecture analysis into a decision a senior leader can approve, fund, or reject. A capstone defense is the live, adversarial test of that recommendation: the evidence, assumptions, and trade-offs are challenged by evaluators who play the role of an executive committee. The two are built together. A recommendation that cannot survive questioning is not ready to submit, and a defense with no clear recommendation has nothing to defend.

This reference covers:

- How to structure the recommendation (pyramid principle, decision memo, audience tailoring).
- How to build and stress-test the quantitative case.
- How to plan implementation and governance.
- How to prepare for, run, and be evaluated in a defense.

Formats, time limits, and rubric weights vary by institution and organization. Treat the specific values below as a representative template, not a universal standard. All monetary figures and probabilities in the worked example are illustrative.

### Foundational Concepts

The recommendation relies on the following concepts. Each is restated so the section stands on its own.

- **Tiered supply chain structure**: A tier-based view of the supplier network. Tier-1 suppliers sell directly to the focal company. Tier-2 suppliers sell to Tier-1, Tier-3 to Tier-2, and so on. Visibility and risk typically degrade with each deeper tier.
- **Total Cost of Ownership (TCO)**: The full lifecycle cost of a sourcing or network decision, not just unit price.

$$TCO = C_{purchase} + C_{logistics} + C_{inventory} + C_{quality} + C_{compliance} + C_{risk}$$

- **Expected Annual Loss (EAL)**: The probability-weighted annual cost of disruptions.

$$EAL = \sum_{i} p_i L_i$$

where $p_i$ is the annual probability of disruption scenario $i$ and $L_i$ is its financial loss.

- **Net Present Value (NPV)**: The discounted value of an investment's net cash flows.

$$NPV = -I_0 + \sum_{t=1}^{T} \frac{B_t - C_t}{(1+r)^t}$$

where $I_0$ is the upfront investment, $B_t$ the benefit in year $t$, $C_t$ the incremental cost in year $t$, and $r$ the discount rate.

- **Time-to-Recover (TTR) and Time-to-Survive (TTS)**: TTR is how long a node takes to return to full function after a disruption. TTS is how long the network can keep meeting demand without that node, for example from inventory or alternate supply. A node is exposed when $TTR > TTS$. A simplified exposure measure is:

$$Exposure_i = \max(0,\ TTR_i - TTS_i) \times DailyLoss_i$$

- **Herfindahl-Hirschman Index (HHI)**: A concentration metric. With supplier share $s_i$ expressed as a fraction:

$$HHI = 10000 \times \sum_i s_i^2$$

A single-source node has $HHI = 10000$. A 60/40 split gives $10000 \times (0.36 + 0.16) = 5200$.

### Anatomy of an Executive Recommendation

#### The Pyramid Principle and SCQA

Executives read top-down. The pyramid principle puts the governing thought (the recommendation and the ask) first, supports it with three or fewer key arguments, and backs each argument with evidence. The SCQA framing (Situation, Complication, Question, Answer) opens the document and sets up why the recommendation matters.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 380" width="640" height="380" role="img">
<title>Recommendation Pyramid Structure (svg_diagram)</title>
<rect x="0" y="0" width="640" height="380" fill="#ffffff" />
<text x="320" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Recommendation Pyramid (svg_diagram)</text>
<rect x="190" y="40" width="260" height="56" rx="6" fill="#dbe4ff" stroke="#3b5bdb" stroke-width="2" />
<text x="320" y="63" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Governing Thought</text>
<text x="320" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Approve Option B (dual-source) + the ask</text>
<line x1="320" y1="96" x2="110" y2="140" stroke="#3b5bdb" stroke-width="2" />
<line x1="320" y1="96" x2="320" y2="140" stroke="#3b5bdb" stroke-width="2" />
<line x1="320" y1="96" x2="530" y2="140" stroke="#3b5bdb" stroke-width="2" />
<rect x="20" y="140" width="180" height="60" rx="6" fill="#e6fcf5" stroke="#0ca678" stroke-width="2" />
<text x="110" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Argument 1</text>
<text x="110" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Financial case holds</text>
<rect x="230" y="140" width="180" height="60" rx="6" fill="#e6fcf5" stroke="#0ca678" stroke-width="2" />
<text x="320" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Argument 2</text>
<text x="320" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Resilience improves</text>
<rect x="440" y="140" width="180" height="60" rx="6" fill="#e6fcf5" stroke="#0ca678" stroke-width="2" />
<text x="530" y="166" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Argument 3</text>
<text x="530" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Execution is feasible</text>
<line x1="110" y1="200" x2="110" y2="250" stroke="#0ca678" stroke-width="2" />
<line x1="320" y1="200" x2="320" y2="250" stroke="#0ca678" stroke-width="2" />
<line x1="530" y1="200" x2="530" y2="250" stroke="#0ca678" stroke-width="2" />
<rect x="20" y="250" width="180" height="84" rx="6" fill="#fff4e6" stroke="#f08c00" stroke-width="2" />
<text x="110" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Evidence</text>
<text x="110" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">NPV, payback,</text>
<text x="110" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">sensitivity analysis</text>
<rect x="230" y="250" width="180" height="84" rx="6" fill="#fff4e6" stroke="#f08c00" stroke-width="2" />
<text x="320" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Evidence</text>
<text x="320" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">EAL, TTS vs TTR,</text>
<text x="320" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">HHI, scenarios</text>
<rect x="440" y="250" width="180" height="84" rx="6" fill="#fff4e6" stroke="#f08c00" stroke-width="2" />
<text x="530" y="276" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#1a1a1a">Evidence</text>
<text x="530" y="296" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Roadmap, stage gates,</text>
<text x="530" y="314" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">owners, risk register</text>
<text x="320" y="364" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#495057">SCQA opens the document; the pyramid carries the argument</text>
</svg>

#### One-Page Decision Memo Template

The decision memo is the core deliverable. It must be understandable without a presenter. Keep the body to one page and move everything else to appendices.

```markdown
### Decision Requested
[One sentence: what approval, funding, or authority is needed, by when.]

### Recommendation
[Bottom line up front: the chosen option and the headline result.]

### Situation and Complication (SCQA)
- Situation: [Stable context: tier structure, volumes, criticality]
- Complication: [What changed or what risk was exposed]
- Question: [The decision the executive must make]

### Options Considered
| Option | Investment | Annual cost | Key result | Verdict |
|---|---|---|---|---|

### Why This Option (max 3 arguments)
1. Financial: [NPV, payback, break-even condition]
2. Resilience: [TTS/TTR gap closed, concentration reduced]
3. Feasibility: [Timeline, capability, supplier readiness]

### Key Risks and Mitigations
[Top 3 risks with owner and trigger]

### Roadmap and Gates
[Phases, decision gates, funding release per gate]

### Assumptions That Would Change the Answer
[Break-even values for the 2-3 most sensitive assumptions]

### Ask
[Exact approvals, budget, owners, next checkpoint date]
```

#### Audience Tailoring

| Audience | Primary concern | Lead with | Avoid |
| --- | --- | --- | --- |
| CFO | Return, cash timing, downside | NPV, payback, break-even assumptions | Unquantified resilience claims |
| COO / Supply Chain VP | Execution, service levels | Roadmap, capacity, lead-time impact | Financial jargon without operational meaning |
| CPO / Procurement | Supplier terms, leverage | Price premium, contract structure, qualification plan | Ignoring negotiating consequences |
| Chief Risk Officer | Exposure, correlated risk | EAL, scenario analysis, residual risk | Averaging away tail events |
| Board / CEO | Strategic exposure, reputation | Decision, stakes, a three-line rationale | Operational detail |

### Building the Quantitative Case

#### Worked Example

**Scenario (illustrative)**: A consumer electronics manufacturer relies on a single Tier-2 semiconductor fab for a critical power-management component. The fab sells to a Tier-1 module assembler, which sells to the focal company. A prior disruption showed that the company has no visibility into the Tier-2 node and no alternate source. Three options are evaluated over a 5-year horizon at a 10% discount rate.

- **Option A**: Status quo (single-source Tier-2).
- **Option B**: Qualify a second Tier-2 fab (target 60/40 split) and hold an 8-week buffer of the component.
- **Option C**: Move to a nearshore Tier-1 assembler and add a Tier-2 visibility program, without a second fab.

| Option | One-time investment | Incremental annual cost | Annual disruption probability | Loss per event | EAL |
| --- | --- | --- | --- | --- | --- |
| A | $0 | $0 | 12% | $60M | $7.2M |
| B | $6.0M | $4.0M | 2% | $20M | $0.4M |
| C | $14.0M | $2.5M | 7% | $40M | $2.8M |

The annual benefit of an option is the EAL reduction versus Option A. The net annual benefit subtracts the incremental annual cost. The 5-year annuity factor at 10% is:

$$AF = \frac{1 - (1.10)^{-5}}{0.10} \approx 3.7908$$

The break-even baseline disruption probability for Option B (the value of $p_A$ at which $NPV = 0$) solves:

$$p_A \times 60 - 0.4 - 4.0 = \frac{6.0}{3.7908} \approx 1.5828 \quad \Rightarrow \quad p_A \approx 0.0997$$

**Example** (Python implementation):

```python
def annuity_factor(r, T):
    return (1 - (1 + r) ** -T) / r

AF = annuity_factor(0.10, 5)
baseline_p, baseline_loss = 0.12, 60.0   # $M
baseline_eal = baseline_p * baseline_loss

options = {
    "B: Dual-source + buffer":          dict(invest=6.0,  annual_cost=4.0, p=0.02, loss=20.0),
    "C: Nearshore Tier-1 + visibility": dict(invest=14.0, annual_cost=2.5, p=0.07, loss=40.0),
}

for name, o in options.items():
    net_annual = (baseline_eal - o["p"] * o["loss"]) - o["annual_cost"]
    npv = -o["invest"] + net_annual * AF
    payback = o["invest"] / net_annual if net_annual > 0 else float("inf")
    print(f"{name}: net annual = {net_annual:.2f}M, NPV = {npv:.2f}M, payback = {payback:.2f} yrs")

b = options["B: Dual-source + buffer"]
p_be = (b["invest"] / AF + b["annual_cost"] + b["p"] * b["loss"]) / baseline_loss
print(f"Break-even baseline disruption probability for B: {p_be:.4f}")

for p in (0.05, 0.08, 0.10, 0.12, 0.15):
    net = (p * baseline_loss - b["p"] * b["loss"]) - b["annual_cost"]
    print(f"p={p:.2f} -> NPV_B = {-b['invest'] + net * AF:.2f}M")
```

**Output** (figures may differ slightly with rounding):

```text
B: Dual-source + buffer: net annual = 2.80M, NPV = 4.61M, payback = 2.14 yrs
C: Nearshore Tier-1 + visibility: net annual = 1.90M, NPV = -6.80M, payback = 7.37 yrs
Break-even baseline disruption probability for B: 0.0997
p=0.05 -> NPV_B = -11.31M
p=0.08 -> NPV_B = -4.48M
p=0.10 -> NPV_B = 0.07M
p=0.12 -> NPV_B = 4.61M
p=0.15 -> NPV_B = 11.44M
```

**Interpretation**: Option B has a positive NPV, but the margin is thin. The recommendation is valid only if the baseline disruption probability is at least about 10%, against an assumed 12%. This is the most important sentence in the defense. It shows the team knows which assumption drives the result. Option C's negative NPV excludes unquantified benefits such as shorter lead times and lower freight costs. These should be listed as upside, not silently added.

#### Multi-Criteria Scoring

Where financial and non-financial factors both matter, use a weighted scoring model. For option $j$, criterion weight $w_i$ (summing to 1), and score $s_{ij}$ on a 1-5 scale:

$$S_j = \sum_i w_i s_{ij}$$

| Criterion | Weight | A | B | C |
| --- | --- | --- | --- | --- |
| Financial return | 0.30 | 3 | 4 | 2 |
| Resilience improvement | 0.30 | 1 | 4 | 3 |
| Implementation feasibility | 0.20 | 5 | 4 | 2 |
| Strategic fit and compliance | 0.20 | 2 | 4 | 4 |
| **Weighted score** | 1.00 | **2.6** | **4.0** | **2.7** |

Weights and scores are judgments. Disclose how they were set and show that the ranking holds under reasonable alternative weights (for example, financial weight raised to 0.50).

#### Resilience Evidence

Support the resilience argument with metrics, not adjectives:

- **Concentration**: HHI at the critical node falls from 10,000 (single source) to 5,200 (60/40 split).
- **Exposure**: An 8-week buffer gives $TTS = 56$ days. If the second fab can ramp within 28 days, $TTR < TTS$ and the simplified exposure for a single-fab failure is zero. Before the change, an assumed 90-day recovery against zero buffer gave a large exposure. These TTR and TTS values are illustrative.
- **Residual risk**: Dual-sourcing does not remove correlated risk. Two fabs in one region, or two fabs that share a Tier-3 material or equipment supplier, can fail together. This residual risk is represented in the nonzero 2% probability for Option B. State it explicitly.

### Roadmap, Governance, and Risk

#### Staged Implementation

Stage-gating caps the downside by releasing the $6.0M in tranches tied to evidence.

| Phase | Timing | Activities | Gate criterion (illustrative) | Funding released |
| --- | --- | --- | --- | --- |
| 0 | Weeks 0-4 | Mobilize team, finalize baseline data, confirm Tier-3 mapping | Steering committee approval | Planning budget |
| 1 | Months 1-3 | Second-source feasibility, sample parts, commercial terms | Samples pass spec; price premium within budget | Tranche 1 (~$1.5M) |
| 2 | Months 4-9 | Formal qualification, contract, capacity reservation | Qualification yield meets threshold | Tranche 2 |
| 3 | Months 10-12 | Volume ramp to 60/40, build 8-week buffer | Ramp on schedule; no quality escapes | Tranche 3 |
| 4 | Ongoing | Monitoring, annual re-baselining of risk | KPI review | Operating budget |

#### KPIs and Revisit Triggers

- Dual-source volume share (target 60/40 by end of Phase 3).
- Days of buffer inventory against the 56-day target.
- Qualification yield and first-pass quality at the second source.
- Tier-2 and Tier-3 visibility coverage for critical components (percentage of spend mapped).
- Price premium versus the $4.0M annual cost allowance.

Revisit the recommendation if the refreshed baseline disruption probability drops below about 10%, if qualification slips by more than two quarters, or if the premium materially exceeds budget. These thresholds are illustrative and should be tied to the model's break-even values.

#### Risk Register (Top Entries)

| Risk | Mitigation | Owner | Trigger |
| --- | --- | --- | --- |
| Second-source qualification fails or slips | Parallel sample lots, early engineering engagement | Supplier Quality | Gate 1 or 2 miss |
| Hidden shared Tier-3 dependency | Map Tier-3 for critical parts, add disclosure clauses | Procurement | Mapping reveals overlap |
| Price premium escalation | Multi-year volume commitments, indexed pricing | Procurement | Premium above budget |
| Buffer inventory obsolescence | Shelf-life and design-change monitoring | Planning | Engineering change notice |
| Capacity contention at second fab | Capacity reservation agreement | Procurement | Allocation notice |

### Capstone Defense

#### Format and Timeline

A representative format (institutions vary):

- Presentation: 10-12 minutes, decision-focused.
- Question and answer: 15-20 minutes, adversarial but fair.
- Deliberation and feedback: private, after the session.

[Inference] Evaluators usually spend most of the scoring effort on the Q&A, because a polished presentation can mask weak analysis while questioning exposes it.

#### Slide Architecture

1. Decision requested and headline result.
2. Situation and complication, with a tier map showing where the risk sits.
3. Recommendation and options compared.
4. Financial case: NPV, payback, break-even.
5. Resilience case: TTS vs TTR, concentration, residual risk.
6. Roadmap with gates and owners.
7. Key risks and what would change the answer.
8. The ask and next checkpoint.

**Backup appendix**: assumption ledger, sensitivity tables, scenario detail, data sources, scoring weights, Tier-3 mapping, contract terms. Appendix slides are for Q&A and should be indexed so any slide is reachable in one step.

#### Preparation Workflow

```mermaid
flowchart TD
    A["Draft decision memo"] --> B["Build assumption ledger"]
    B --> C["Run sensitivity and scenario analysis"]
    C --> D["Red-team review"]
    D --> E{"Material gaps found?"}
    E -- "Yes" --> B
    E -- "No" --> F["Finalize slides and appendix"]
    F --> G["Timed rehearsal with hostile questions"]
    G --> H["Defense"]
    H --> I["Decision and follow-up actions"]
```

The **assumption ledger** is a table listing every assumption, its source, its confidence, its effect on the result, and its break-even value. It is the single most useful defense preparation artifact because most hard questions target an assumption.

#### Q&A Response Protocol

```mermaid
flowchart LR
    Q["Question received"] --> R["Restate and classify"]
    R --> T{"Question type"}
    T -- "Fact" --> F1["Answer with number and source"]
    T -- "Assumption" --> A1["Show ledger entry and sensitivity"]
    T -- "Judgment" --> J1["State reasoning and trade-off"]
    T -- "Unknown" --> U1["State the gap, bound it, commit to follow-up"]
    F1 --> C["Confirm the answer landed"]
    A1 --> C
    J1 --> C
    U1 --> C
```

Core habits:

- Answer first, then support. Do not start with background.
- Separate what is known, what is assumed, and what is unknown.
- Never bluff. A bounded "I do not know, here is how I would find out and what it would change" is stronger than a confident guess.
- Concede valid criticism precisely and state its effect on the recommendation.

#### Anticipated Questions and Model Responses

**1. "Why is your baseline disruption probability 12%?"**

It combines historical incident frequency for this node with external risk data and expert judgment, documented in the assumption ledger. The recommendation holds at any baseline above about 10%. Below that the investment does not pay back on risk reduction alone, so the first stage gate re-validates this number before major spending.

**2. "What if both fabs depend on the same Tier-3 supplier?"**

That is the main residual risk. Tier-3 mapping for the critical parts is in Phase 0. The 2% residual probability already reflects correlated failure. If mapping shows a shared dependency, the plan adds a Tier-3 mitigation or the gate decision is revisited.

**3. "Why not Option C, which also adds visibility?"**

Option C has a negative NPV of about -$6.8M on quantified benefits and leaves the single-fab dependency in place. Its unquantified benefits (lead time, freight) are real but unmeasured. Visibility is already included in Option B's Phase 0, and a nearshore Tier-1 move can be reconsidered later as a separate decision.

**4. "What is the cost of being wrong?"**

If the true baseline probability is 5%, Option B's NPV is about -$11.3M. Stage-gating limits committed spend to roughly $1.5M until the baseline is validated and the second source passes sample qualification. That exposure is the cost of learning.

**5. "What would make you change your recommendation?"**

Any of the triggers in the roadmap: a refreshed baseline below break-even, qualification slipping more than two quarters, a price premium well above budget, or discovery of a shared Tier-3 dependency that cannot be mitigated.

**6. "Why trust your scoring weights?"**

The weights are judgments set with stakeholder input. The ranking was tested under alternative weightings, including a financial weight of 0.50, and Option B still ranks first. [Inference] If your own sensitivity test shows a rank change under reasonable weights, say so and explain it.

**7. "Where does your cost data come from?"**

Name each source (quotes, contract terms, benchmarks) and its confidence. Distinguish quoted data from estimates, and show the sensitivity of the result to the estimated items.

#### Evaluation Rubric (Representative)

| Dimension | Weight | Strong performance looks like |
| --- | --- | --- |
| Problem framing and tier analysis | 15% | Correct tier map, risk located precisely, clear scope |
| Analytical rigor | 25% | Correct TCO/EAL/NPV logic, sensitivity, scenarios |
| Quality of recommendation | 20% | Clear choice, alternatives fairly assessed, trade-offs stated |
| Implementation realism | 15% | Gated roadmap, owners, KPIs, risk mitigation |
| Communication | 10% | Decision-first, concise, audience-aware |
| Defense under questioning | 15% | Honest, precise, distinguishes fact from assumption |

#### Common Pitfalls

- Presenting analysis instead of a decision, with no explicit ask.
- Reporting a single-point NPV with no break-even or sensitivity.
- Treating resilience as qualitative, or counting benefits twice (reduced EAL and lost-sales savings separately).
- Ignoring Tier-3 and correlated risk, so dual-sourcing is overstated as full protection.
- Adding unquantified upside to the headline number instead of listing it separately.
- Defending the recommendation emotionally instead of showing what evidence would change it.
- Hiding weak assumptions in the appendix rather than stating them up front.

### Key Points

- Lead with the decision and the ask, then support with at most three arguments and evidence (pyramid principle).
- The strongest defense position is knowing exactly which assumptions drive the result and where it breaks even.
- Quantify resilience with EAL, TTS vs TTR, and concentration metrics, and state residual and correlated risk openly.
- Stage-gate funding to convert uncertainty into a bounded cost of learning.
- Maintain an assumption ledger and rehearse against a red team before the defense.
- In Q&A, answer first, separate fact from assumption from unknown, and never bluff.

### Conclusion

An executive recommendation is a decision instrument, and a capstone defense proves it can withstand challenge. In the worked example, the dual-source option wins on NPV and on weighted score. Its credibility comes from the team stating the 10% break-even, naming the shared Tier-3 residual risk, and tying funding to gates. Build the recommendation so each claim has a number, a source, and a stated condition under which it fails.

### Related Topics

- Supplier risk quantification and Monte Carlo disruption modeling
- Multi-tier visibility and Tier-n mapping techniques
- Real options analysis for staged supply chain investments
- Business continuity and supplier contract structures (capacity reservation, take-or-pay)
- Scenario planning and stress testing for network design
- Change management and stakeholder alignment for sourcing transitions