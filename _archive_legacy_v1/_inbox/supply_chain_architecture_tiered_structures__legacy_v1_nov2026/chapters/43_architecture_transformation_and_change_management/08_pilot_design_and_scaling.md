## Pilot Design and Scaling


### Overview

A **pilot** is a deliberately limited, time-boxed deployment of a new supply chain capability, structure, or process in a real operating environment, designed to produce evidence for a scale-or-stop decision. **Scaling** is the controlled expansion of a proven pilot from its limited scope to the full target scope (more suppliers, tiers, products, sites, regions, or users) while keeping performance, cost, and risk within agreed bounds.

Pilots serve several purposes at once:

- **Reduce uncertainty** about technical feasibility, supplier willingness, data quality, cost, and benefit before committing the full budget.
- **Test assumptions** in the business case under real conditions rather than in a model.
- **Build capability and sponsorship** by creating early wins, reference users, and documented playbooks.
- **Limit blast radius** so that failures are small, recoverable, and instructive.

In tiered supply chains, pilots are harder than in a single enterprise:

- The focal company contracts directly only with Tier-1 suppliers, so Tier-2 and below participate through influence, incentives, and flow-down, and their behavior may differ from the pilot's participants.
- Pilot participants are often **self-selected, willing, and capable** suppliers, so results can overstate what the long tail will do (selection bias).
- Network effects mean that value may only appear at sufficient coverage, so a small pilot can understate benefit while overstating ease.
- Several legal entities must agree on data sharing, liability, and measurement before the pilot starts.

### Foundational Concepts (Refreshers)

**Tiered supply chain structure.** A focal company (Tier-0, the OEM or brand owner) buys from Tier-1 suppliers, who buy from Tier-2 suppliers, and so on to raw materials. The focal company usually holds contracts only with Tier-1.

**Transition architecture.** A stable, deployable intermediate state between the baseline (as-is) and target (to-be) architecture. A successful pilot often becomes the first transition architecture or the evidence base for it.

**Stage gate.** A formal decision point where evidence is reviewed and the program is authorized to continue, adjust, or stop.

**Business case and benefit profile.** The business case quantifies costs and benefits. A benefit profile describes how a benefit is expected to appear over time (lag, ramp, steady state). Pilot results should recalibrate both.

**Counterfactual.** The performance that would have occurred without the intervention. Benefit equals observed performance minus the counterfactual, not simply before-versus-after.

**Kraljic segmentation.** A portfolio model that classifies purchased items as strategic, leverage, bottleneck, or non-critical according to supply risk and profit impact, used to choose where to pilot and how intensively to engage.

**Technology readiness level (TRL).** A nine-level scale (originating at NASA) describing technology maturity from basic principle (TRL 1) to proven in operations (TRL 9). Pilots typically move a capability from roughly TRL 6 to TRL 8 or 9.

### Pilot Types

| Type | Purpose | Typical Duration | Typical Question |
| --- | --- | --- | --- |
| Proof of concept (PoC) | Show technical feasibility in a controlled setting | Weeks | Can it work at all? |
| Prototype / sandbox trial | Test design with synthetic or historical data | Weeks | Does the design meet requirements? |
| Operational pilot | Run in live operations with real suppliers and volume | Months | Does it work in practice, with real users? |
| Commercial pilot | Test pricing, terms, and incentive models | Months | Will suppliers adopt on these terms? |
| Shadow mode / parallel run | Run new process alongside old without acting on its output | Weeks to months | Does it match or beat the current process? |
| Dark launch | Deploy capability but expose to limited users or traffic | Weeks | Is it stable under real load? |
| Beta cohort | Early adopters across a wider set | Months | What breaks when more variety is introduced? |
| Champion-challenger | Run alternative approaches simultaneously and compare | Months | Which design performs better? |

**Key Points**

- A **proof of concept** answers feasibility. An **operational pilot** answers whether it works in the messy conditions of live tiered networks. Treating a proof of concept as evidence of scalability is a common error.
- **Shadow mode** is valuable for planning, forecasting, risk scoring, and visibility capabilities because it carries no operational risk.

### Pilot Design Lifecycle

```mermaid
flowchart TD
    A[Define pilot hypothesis and decision] --> B[Select scope and participants]
    B --> C[Define success criteria and metrics]
    C --> D[Design measurement and counterfactual]
    D --> E[Set governance, funding, and exit criteria]
    E --> F[Prepare - contracts, data, onboarding, training]
    F --> G[Execute pilot]
    G --> H[Monitor leading indicators and risks]
    H --> I{Gate review}
    I -->|Scale| J[Scale planning and waves]
    I -->|Adjust| K[Redesign and re-pilot]
    K --> F
    I -->|Stop| L[Close and capture lessons]
    J --> M[Scaled rollout with stage gates]
    M --> N[Transition to business as usual]
    L --> O[Update playbook and estimates]
    N --> O
```

#### Step 1: Define the Hypothesis and the Decision

A pilot exists to inform a specific decision. State both explicitly before design begins.

| Element | Example |
| --- | --- |
| Hypothesis | "Tier-1 suppliers can provide sub-tier disclosure data of at least 90% completeness within 60 days of onboarding, at a supplier effort under 20 hours." |
| Decision supported | "Release funding for network-wide Tier-2 mapping across 150 critical suppliers." |
| Uncertainties to resolve | Supplier adoption, data quality, effort per supplier, integration effort |
| Out of scope | Tier-3 mapping, non-critical categories |

A pilot without a decision attached becomes a perpetual experiment. Write the decision, the decision-maker, and the date in the charter.

#### Step 2: Select Scope and Participants

**Scope dimensions.** Choose the slice of the network that is small enough to control and rich enough to be informative.

| Dimension | Options |
| --- | --- |
| Product | One product family, program, or BOM branch |
| Geography | One region, plant, or lane set |
| Tier depth | Tier-1 only, or Tier-1 plus selected Tier-2 |
| Supplier cohort | Strategic, mid-tier, long-tail mix |
| Process | One process step (for example, order confirmation) or end-to-end |
| User group | One planner team or buying category |
| Time | Seasonal window or stable period |

**Representativeness.** A pilot cohort should include the variety that will exist at scale. Use a **stratified sample** across the dimensions that drive outcome variance (supplier size, digital maturity, region, criticality, ERP type, language, regulatory exposure).

- Include at least some **difficult** cases (low digital maturity, remote region, small supplier). Pilots limited to the easiest participants produce results that fail at scale.
- Avoid pure self-selection. Combine volunteers with deliberately chosen non-volunteers where feasible.
- Select a **comparison group** (matched control) when measuring performance impact.

**Participation criteria.** Typical criteria: business criticality of the slice, executive sponsor on both sides, availability of baseline data, supplier willingness, contract flexibility, manageable regulatory complexity, and absence of overlapping change initiatives that would confound measurement.

#### Step 3: Define Success Criteria and Metrics

Define **quantitative thresholds** before the pilot starts, not after seeing results.

| Metric Category | Example Metrics | Example Threshold |
| --- | --- | --- |
| Adoption | Supplier onboarding rate, response rate to disclosure requests | At least 80% of invited suppliers live in 90 days |
| Data quality | Completeness, accuracy, timeliness, match confidence | At least 90% completeness, at least 95% match accuracy on sampled records |
| Capability | Spend-weighted Tier-2 coverage, mean time to detect disruption | Coverage from 40% to at least 70% of pilot spend; detection time reduced by half |
| Outcome | OTIF, expedite spend, defect rate | OTIF improvement of at least 2 points versus control |
| Effort and cost | Hours per supplier, cost per onboarded node, support tickets | Under 20 supplier hours; under defined cost per node |
| Experience | Supplier and user satisfaction | Pulse score above defined threshold |
| Technical | Uptime, latency, error rate, integration failure rate | Defined service levels |
| Risk and compliance | Security findings, data-sharing incidents | Zero critical findings |

**Pre-registered decision rules.** Define in advance what result triggers each outcome.

| Outcome | Example Rule |
| --- | --- |
| Scale | All "must-have" criteria met and no critical risk open |
| Adjust and re-pilot | Some must-have criteria missed but root causes identified and fixable |
| Stop | Core hypothesis falsified, or cost per unit of outcome exceeds a viability limit |

Distinguish **must-have** (gating) criteria from **nice-to-have** (informative) criteria to avoid post-hoc cherry-picking.

#### Step 4: Design Measurement and the Counterfactual

Without a credible comparison, pilot benefits are often attributed incorrectly. Common designs:

| Design | Description | Strength | Limitation |
| --- | --- | --- | --- |
| Before-after | Compare pilot group to its own baseline | Simple | Confounded by seasonality, market changes |
| Matched control group | Compare pilot to similar non-pilot units over the same period | Controls external factors | Requires comparable units; spillover risk |
| Difference-in-differences | Compare change in pilot group to change in control group | Removes common trends | Assumes parallel trends [Inference: should be checked with pre-period data] |
| Randomized assignment | Randomly assign units to pilot or control | Strongest causal inference | Often impractical for supplier relationships |
| Phased (stepped-wedge) rollout | Units start at staggered dates; early units act as treatment while later units are control | Fits roadmap logic; all units eventually treated | Needs careful timing analysis |
| Shadow mode comparison | New method runs in parallel; outputs compared to current method | No operational risk | Does not measure behavioral change |

**Difference-in-differences estimate.** With mean outcome $\bar{Y}$ for the pilot (treated) group $T$ and control group $C$ before and after the pilot:

$$\hat{\delta}_{DiD} = \left(\bar{Y}_{T,after} - \bar{Y}_{T,before}\right) - \left(\bar{Y}_{C,after} - \bar{Y}_{C,before}\right)$$

**Spillover and contamination.** In shared networks, a pilot may affect control units (for example, a shared Tier-2 supplier improves performance for both groups). Document interference paths and, where possible, choose control units that do not share critical sub-tier nodes with pilot units.

**Baseline discipline.** Measure baselines before launch using the same definitions, systems, and calendar windows as the pilot measurement. Freeze metric definitions.

#### Step 5: Statistical Considerations

Pilots in supply chains often have small samples, so results carry uncertainty. Design the analysis with that in mind.

**Sample size for a proportion** (for example, adoption rate). To estimate a proportion $p$ within margin of error $E$ at confidence level with z-value $z$:

$$n = \frac{z^2\,p(1-p)}{E^2}$$

With a finite population of size $N$, apply the correction:

$$n_{adj} = \frac{n}{1 + \frac{n-1}{N}}$$

**Example:** For 95% confidence ($z = 1.96$), $p = 0.5$ (the conservative value), and $E = 0.10$, $n = \frac{1.96^2 \times 0.25}{0.01} \approx 96.04$, so about 97 suppliers. For a population of $N = 150$, $n_{adj} \approx 96.04 / (1 + 95.04/150) \approx 58.8$, so about 59 suppliers.

**Confidence interval for an observed proportion** (normal approximation), with $\hat{p}$ the observed rate and $n$ the number of suppliers:

$$\hat{p} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n}}$$

The normal approximation is unreliable for small $n$ or rates near 0 or 1. The **Wilson score interval** behaves better in those cases:

$$\frac{\hat{p} + \frac{z^2}{2n} \pm z\sqrt{\frac{\hat{p}(1-\hat{p})}{n} + \frac{z^2}{4n^2}}}{1 + \frac{z^2}{n}}$$

**Sample size for comparing means** (two groups, equal size, equal standard deviation $\sigma$, minimum detectable difference $\Delta$, significance level $\alpha$, power $1-\beta$):

$$n_{group} = \frac{2\,(z_{1-\alpha/2} + z_{1-\beta})^2\,\sigma^2}{\Delta^2}$$

**Key Points**

- Report **ranges**, not single point estimates, especially when the pilot cohort is small.
- Many supply chain pilots cannot reach conventional statistical significance. State this honestly and combine quantitative evidence with qualitative evidence (supplier interviews, root-cause reviews).
- **Practical significance** (is the effect large enough to matter economically?) should be judged alongside statistical significance.

#### Step 6: Governance, Funding, and Exit Criteria

| Element | Practice |
| --- | --- |
| Charter | One-page document: hypothesis, scope, success criteria, timeline, budget, owners |
| Sponsor | Executive accountable for the scale decision |
| Pilot lead | Single accountable manager |
| Supplier representatives | Named contact at each participating supplier |
| Steering cadence | Short, frequent check-ins during pilot; formal gate at the end |
| Budget | Capped, with explicit contingency; separate pilot funding from scale funding |
| Stop criteria | Conditions that trigger early termination (for example, critical security breach, supplier harm, cost overrun above limit) |
| Time-box | Fixed duration with a defined end date, so the pilot does not drift into permanent operation |
| Change control | Limit mid-pilot changes to protect measurement integrity |
| Decision record | Document the outcome and rationale |

#### Step 7: Preparation

| Workstream | Activities |
| --- | --- |
| Legal and commercial | Pilot agreements covering data sharing, confidentiality, IP, liability, incentives, and exit; competition-law review of information exchange |
| Data | Baseline capture, master data readiness, integration setup, data quality rules |
| Technology | Environment setup, security review, access provisioning, monitoring |
| Supplier enablement | Onboarding materials, training, helpdesk, tiered onboarding paths |
| Process | Pilot procedures, exception handling, escalation path |
| People | Roles, training, communication plan |
| Risk | Pilot risk register, rollback plan, contingency |

Legal and competition-law considerations, including information sharing between suppliers, should be reviewed by qualified counsel. This content is not legal advice.

#### Step 8: Execution and Monitoring

- Track **leading indicators** (adoption, data quality, support load) weekly, and **outcome indicators** at the cadence the benefit profile allows.
- Maintain a **pilot log** of issues, workarounds, and manual interventions. Every manual workaround is a scaling risk because it may not be sustainable.
- Capture **effort data** (supplier hours, internal hours) and **unit costs** for use in scale-up cost modeling.
- Run short **retrospectives** at fixed intervals to capture lessons while fresh.
- Resist **scope creep** and **pilot inflation** (adding features that make the pilot unrepresentative of the scaled solution).

### Pilot Design Specification Template

| Item | Content |
| --- | --- |
| Pilot name and ID | Tier-2 Visibility Pilot, PIL-2027-003 |
| Sponsor and lead | Chief Procurement Officer; Head of Supplier Risk |
| Hypothesis | Stated as a testable claim with thresholds |
| Decision supported | Scale funding release for defined scope |
| Scope | Product family, tiers, suppliers, regions, duration |
| Participant selection | Stratification variables, volunteers versus selected |
| Control or comparison | Method and control units |
| Success criteria | Must-have and nice-to-have metrics with thresholds |
| Decision rules | Scale, adjust, or stop conditions |
| Baseline | Metrics, measurement dates, data sources |
| Budget and resources | Capped amount, staffing |
| Timeline | Start, checkpoints, end, gate date |
| Risks and stop criteria | Pilot-specific risk register |
| Legal and data terms | Agreements in place |
| Exit and transition | What happens at end: scale, pause, or shut down |

### Pilot Risks and Biases

| Risk or Bias | Description | Mitigation |
| --- | --- | --- |
| Selection bias | Willing, capable participants overstate scalability | Stratified selection, include difficult cases, include non-volunteers |
| Hawthorne effect | Participants perform better because they are observed | Use control groups, measure sustained performance after attention fades |
| Hero effort | Pilot team and vendors invest unsustainable effort | Record effort, size scale team from actual effort, test with business-as-usual staffing |
| Pilot purgatory | Pilot runs repeatedly without a decision | Time-box, pre-registered decision rules, sponsor accountability |
| Confirmation bias | Team interprets ambiguous results favorably | Pre-registered criteria, independent review of results |
| Scope inflation | Added features make pilot unrepresentative | Change control, frozen scope |
| Novelty effect | Early enthusiasm fades after launch | Measure over multiple periods, include a stabilization window |
| Seasonality and external shocks | Market conditions confound results | Control group, normalization, adequate duration |
| Contamination | Control units affected by treated units through shared nodes | Choose non-overlapping control units |
| Manual workaround dependence | Pilot runs on spreadsheets and heroics | Log workarounds, require automation plan before scale |
| Vendor-assisted pilot | Vendor staffs pilot heavily; customer cannot reproduce | Require customer-run phases |
| Small-sample overconfidence | Narrow intervals are assumed from few observations | Report intervals, run sensitivity analysis |
| Ignoring failure cases | Dropouts are excluded from analysis | Report attrition and reasons (intention-to-treat view) |

### From Pilot to Scale

#### Scale Readiness Assessment

A positive pilot result is necessary but not sufficient for scaling. Assess readiness across dimensions.

| Dimension | Readiness Questions |
| --- | --- |
| Value | Do pilot results, adjusted for bias, support the business case at scale? |
| Technical | Does the architecture handle full volume, variety of suppliers, security, and integration patterns? |
| Process | Are procedures documented, exception handling defined, and manual workarounds removed or automated? |
| Data | Is master data ready for the full population? Are quality controls automated? |
| Supplier | Is there a tiered onboarding path for each supplier segment? Are incentives funded? |
| Organization | Are roles, staffing, training, and support in place for scale? |
| Governance | Are decision rights, change control, and KPIs ready? |
| Commercial | Are contracts, flow-down clauses, and pricing ready for rollout? |
| Financial | Is scale funding approved and phased? |
| Risk | Are scale-specific risks (capacity, concentration, change fatigue) assessed? |

#### What Changes at Scale

| Aspect | Pilot | Scale |
| --- | --- | --- |
| Participants | Selected, willing, supported | Heterogeneous, including reluctant and low-maturity |
| Support | Dedicated team, high-touch | Shared service, standardized, low-touch for the long tail |
| Process | Manual workarounds tolerated | Automation and controls required |
| Data | Cleaned by hand | Automated quality pipelines and stewardship |
| Governance | Informal, small group | Formal cadence, decision rights, change control |
| Failure mode | Local, easily fixed | Systemic, expensive to reverse |
| Cost per unit | Often high (setup dominates) | Should fall with learning and reuse; may also rise for hard cases |
| Interaction effects | Few | Many (shared sub-tier nodes, simultaneous waves, system load) |

#### Scaling Patterns

| Pattern | Description | Best For | Main Risk |
| --- | --- | --- | --- |
| Wave / cohort rollout | Expand in planned groups ordered by criticality or readiness | Large supplier bases, network-wide capabilities | Wave dependencies, onboarding fatigue |
| Geographic rollout | Region by region | Regionally distinct regulation or logistics | Region-specific rework |
| Product-family rollout | Family by family | Product-specific BOMs and approvals | Shared supplier overload |
| Tier-depth rollout | Tier-1 first, then Tier-2, then deeper | Visibility and compliance capabilities | Lower tiers lag behind |
| Criticality-first rollout | Highest-risk nodes first | Resilience and compliance | Hardest cases first can slow early wins |
| Readiness-first rollout | Easiest, most capable first | Building momentum | Defers hard cases, hides long-tail difficulty |
| Self-service scaling | Standardized onboarding for the long tail with minimal touch | Low-criticality suppliers | Quality of data and engagement |
| Big bang | All at once | Small populations, tightly coupled processes | High risk, high supplier burden |
| Strangler / incremental | Route flows through a coexistence layer and retire legacy piece by piece | Digital platform migration | Long coexistence, duplicated maintenance |

**Key Points**

- A mixed strategy is common: **criticality-first** for risk reduction on the highest-exposure nodes, combined with **readiness-first** for quick momentum and **self-service** for the long tail.
- Each wave should be a **stable, deployable plateau** that delivers value and can be paused without leaving the network in a broken state.

#### Scaling Lifecycle

```mermaid
flowchart LR
    A[Pilot] --> B{Gate - scale readiness}
    B -->|Ready| C[Wave 1 - strategic suppliers]
    B -->|Not ready| A2[Close gaps and re-pilot]
    A2 --> A
    C --> D{Wave exit criteria met?}
    D -->|Yes| E[Wave 2 - important suppliers]
    D -->|No| C2[Remediate]
    C2 --> C
    E --> F{Wave exit criteria met?}
    F -->|Yes| G[Wave 3 - long tail via self-service]
    F -->|No| E2[Remediate]
    E2 --> E
    G --> H[Decommission legacy and transition to run state]
```

#### Scaling Economics

**Learning curve.** Per-unit effort often falls as cumulative experience grows. Wright's learning curve model gives the cost of the $n$-th unit as:

$$C_n = C_1\, n^{b}, \qquad b = \frac{\ln(LR)}{\ln 2}$$

where $C_1$ is the first-unit cost and $LR$ is the learning rate (for example, $LR = 0.85$ means cost falls 15% with each doubling of cumulative output). Cumulative cost for $N$ units is approximately $\sum_{n=1}^{N} C_1 n^{b}$.

[Inference: learning rates for supplier onboarding vary widely, and the model is better suited to repeatable activities (standard onboarding) than to bespoke engagements (strategic supplier integration).]

**Segmented cost model.** Because cost per supplier differs by segment, estimate scale cost by segment $s$ with count $N_s$, setup cost $F_s$, and unit cost $u_s$:

$$C_{scale} = \sum_s \left(F_s + N_s\, u_s\right) + C_{platform} + C_{program}$$

**Adoption-dependent benefit.** Benefits typically depend on coverage. If full-adoption annual benefit is $B_{full}$ and spend-weighted coverage in year $t$ is $V_t$:

$$B_t = B_{full}\, f(V_t)$$

where $f$ may be linear or convex when value concentrates at high coverage. State the choice of $f$ as an assumption.

**Scale NPV** with discount rate $r$:

$$NPV_{scale} = \sum_{t=0}^{T}\frac{B_t - C_t}{(1+r)^t}$$

**Option value of piloting.** A pilot has value if it lets the organization avoid a full commitment when the outcome is unfavorable. In simple terms, the expected value of piloting is positive when:

$$p_{fail}\cdot L_{avoided} > C_{pilot} + \text{Cost of delay}$$

where $p_{fail}$ is the probability that the full program would fail without pilot evidence, $L_{avoided}$ is the loss avoided by stopping early, and $C_{pilot}$ is pilot cost. This inequality is a decision heuristic, not a precise valuation [Inference: probability and loss estimates are uncertain, and the cost of delay (lost benefit during the pilot) should be explicit].

#### Extrapolating Pilot Results to Scale

Pilot results should not be multiplied naively. Adjust for:

1. **Selection adjustment.** Re-weight pilot results by the population mix. If the pilot over-represented digitally mature suppliers, weight results by actual segment proportions.
2. **Segment-level rates.** Estimate adoption and effort per segment from pilot data, then combine using the full-population segment counts.
3. **Effort normalization.** Replace pilot-team hero effort with the staffing model expected at scale.
4. **Cost inflation for hard cases.** Apply a multiplier or higher unit cost to the long tail if the pilot did not include it.
5. **Interaction effects.** Account for shared nodes, simultaneous waves, system load, and change fatigue.

**Post-stratification re-weighting.** For segments $s$ with pilot outcome rate $\hat{p}_s$ and population share $w_s$:

$$\hat{p}_{scale} = \sum_s w_s\,\hat{p}_s$$

**Per-segment extrapolation uncertainty.** A segment with few pilot observations should carry a wide interval. If a segment has too few observations to estimate, state the assumption explicitly and treat it as a risk.

### Worked Example: Re-weighting Pilot Adoption to the Full Population

**Example**

A manufacturer pilots Tier-2 disclosure onboarding with 60 Tier-1 suppliers. The pilot over-represented strategic suppliers. The full population is 400 suppliers. All figures are illustrative.

| Segment | Pilot suppliers | Pilot adopted | Population count |
| --- | --- | --- | --- |
| Strategic | 25 | 23 | 40 |
| Important | 25 | 18 | 120 |
| Long tail | 10 | 4 | 240 |

The script computes the naive pilot adoption rate, the population-weighted rate, and Wilson 95% intervals per segment. It also propagates segment uncertainty to the scaled estimate using a Monte Carlo simulation with Beta posteriors (uniform prior).

```python
import math
import random

Z = 1.96
random.seed(42)

segments = {
    "Strategic": {"n": 25, "x": 23, "pop": 40},
    "Important": {"n": 25, "x": 18, "pop": 120},
    "Long tail": {"n": 10, "x": 4,  "pop": 240},
}
POP_TOTAL = sum(s["pop"] for s in segments.values())


def wilson(x, n, z=Z):
    p = x / n
    denom = 1 + z**2 / n
    center = (p + z**2 / (2 * n)) / denom
    half = z * math.sqrt(p * (1 - p) / n + z**2 / (4 * n**2)) / denom
    return center - half, center + half


n_pilot = sum(s["n"] for s in segments.values())
x_pilot = sum(s["x"] for s in segments.values())
print(f"Naive pilot adoption: {x_pilot}/{n_pilot} = {x_pilot / n_pilot:.1%}")

print("Segment | rate | Wilson 95% interval")
weighted = 0.0
for name, s in segments.items():
    p = s["x"] / s["n"]
    lo, hi = wilson(s["x"], s["n"])
    weighted += (s["pop"] / POP_TOTAL) * p
    print(f"{name:<9} | {p:5.1%} | [{lo:5.1%}, {hi:5.1%}]")
print(f"Population-weighted adoption: {weighted:.1%}")
print(f"Expected adopting suppliers: {weighted * POP_TOTAL:.0f} of {POP_TOTAL}")

# Monte Carlo: Beta(x+1, n-x+1) posterior per segment (uniform prior)
draws = []
for _ in range(20000):
    total = 0.0
    for s in segments.values():
        p = random.betavariate(s["x"] + 1, s["n"] - s["x"] + 1)
        total += (s["pop"] / POP_TOTAL) * p
    draws.append(total)
draws.sort()
lo, med, hi = draws[int(0.025 * len(draws))], draws[len(draws) // 2], draws[int(0.975 * len(draws))]
print(f"Scaled adoption (Monte Carlo): median {med:.1%}, 95% interval [{lo:.1%}, {hi:.1%}]")
```

**Output**

```text
Naive pilot adoption: 45/60 = 75.0%
Segment | rate | Wilson 95% interval
Strategic |  92.0% | [75.0%, 97.8%]
Important |  72.0% | [52.4%, 85.7%]
Long tail |  40.0% | [16.8%, 68.7%]
Population-weighted adoption: 51.0%
Expected adopting suppliers: 204 of 400
Scaled adoption (Monte Carlo): median 51.4%, 95% interval [44.0%, 58.4%]
```

The Monte Carlo interval depends on the random seed and Python version, so values may differ slightly across environments. Wilson interval values are rounded.

**Interpretation**

- The naive pilot rate (75%) overstates scalable adoption because the pilot over-weighted strategic suppliers, who are only 10% of the population. The population-weighted rate is about 51%.
- The long tail, 60% of the population, had only 10 pilot observations and shows the widest uncertainty, with a Wilson interval from about 17% to 69%. Scale planning should treat this segment as the dominant risk and consider a second pilot focused on the long tail, a lower-effort onboarding channel, or incentives.
- The scaled adoption interval (about 44% to 58%) should feed the break-even analysis in the business case. If the business case requires 70% coverage to break even, the pilot evidence does not support scaling as designed.
- All numbers are illustrative, and assumptions (independence across suppliers, uniform prior, stable rates at scale) should be tested.

### Worked Example: Scale Cost with Learning Effects

**Example**

Onboarding a supplier in the "important" segment costs $9,000 for the first supplier in the pilot, with an 85% learning rate. The scale plan covers 120 suppliers in that segment.

```python
import math

C1 = 9_000.0
LR = 0.85
N = 120
b = math.log(LR) / math.log(2)

costs = [C1 * n**b for n in range(1, N + 1)]
total = sum(costs)
print(f"Learning exponent b = {b:.4f}")
print(f"Cost of supplier 10:  {costs[9]:,.0f}")
print(f"Cost of supplier 60:  {costs[59]:,.0f}")
print(f"Cost of supplier 120: {costs[119]:,.0f}")
print(f"Total for {N}: {total:,.0f}  (average {total / N:,.0f})")
print(f"Total without learning: {C1 * N:,.0f}")

# Floor: learning cannot reduce cost below a fixed fraction (standardization limit)
FLOOR = 0.40 * C1
floored = sum(max(c, FLOOR) for c in costs)
print(f"Total with 40% cost floor: {floored:,.0f}  (average {floored / N:,.0f})")
```

**Output**

```text
Learning exponent b = -0.2345
Cost of supplier 10:  5,242
Cost of supplier 60:  3,444
Cost of supplier 120: 2,933
Total for 120: 457,583  (average 3,813)
Total without learning: 1,080,000
Total with 40% cost floor: 457,583  (average 3,813)
```

Values are rounded and may vary slightly by platform.

**Interpretation**

- A smooth learning curve lowers average onboarding cost from $9,000 to about $3,800, a 58% reduction versus a no-learning assumption. This is an optimistic planning curve.
- The 40% floor ($3,600) does bind for later suppliers in principle, but the example's floor only affects units after about the 49th supplier, and its effect is small enough to round away here. A more conservative floor, or a learning rate nearer 0.95, produces a materially higher total.
- Learning curves apply to repeatable standard onboarding. Bespoke integrations with strategic suppliers do not follow them. Present the scale cost as a range under multiple learning-rate scenarios (for example, 0.85, 0.90, 0.95) rather than a single number.

### Illustration: Pilot-to-Scale Funnel with Widening Scope

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 380" width="100%" role="img" aria-label="Pilot expanding into waves with gates between stages">
<title>Pilot to Scale Progression with Gates (svg_diagram)</title>
<rect width="800" height="380" fill="#ffffff" />
<text x="400" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Pilot to Scale Progression with Gates (svg_diagram)</text>
<rect x="30" y="150" width="120" height="60" rx="8" fill="#fff4d6" stroke="#d98e04" stroke-width="2" />
<text x="90" y="176" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Pilot</text>
<text x="90" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">60 suppliers</text>
<rect x="215" y="130" width="130" height="100" rx="8" fill="#e8eefb" stroke="#2f5bb7" stroke-width="2" />
<text x="280" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Wave 1</text>
<text x="280" y="180" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Strategic</text>
<text x="280" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">High-touch</text>
<rect x="410" y="110" width="140" height="140" rx="8" fill="#e8eefb" stroke="#2f5bb7" stroke-width="2" />
<text x="480" y="148" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Wave 2</text>
<text x="480" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Important</text>
<text x="480" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Standard onboarding</text>
<rect x="615" y="90" width="160" height="180" rx="8" fill="#e3f4e6" stroke="#2e8b57" stroke-width="2" />
<text x="695" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Wave 3</text>
<text x="695" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Long tail</text>
<text x="695" y="174" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Self-service channel</text>
<text x="695" y="192" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Legacy decommissioned</text>
<line x1="152" y1="180" x2="213" y2="180" stroke="#555555" stroke-width="2" marker-end="url(#psArr)" />
<line x1="347" y1="180" x2="408" y2="180" stroke="#555555" stroke-width="2" marker-end="url(#psArr)" />
<line x1="552" y1="180" x2="613" y2="180" stroke="#555555" stroke-width="2" marker-end="url(#psArr)" />
<polygon points="182,290 198,306 182,322 166,306" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<polygon points="379,290 395,306 379,322 363,306" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<polygon points="583,290 599,306 583,322 567,306" fill="#fdecea" stroke="#c0392b" stroke-width="2" />
<line x1="182" y1="290" x2="182" y2="182" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="379" y1="290" x2="379" y2="182" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<line x1="583" y1="290" x2="583" y2="182" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,4" />
<text x="182" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Gate: scale readiness</text>
<text x="379" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Gate: wave 1 exit</text>
<text x="583" y="342" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1a1a1a">Gate: wave 2 exit</text>
<text x="400" y="62" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Scope widens and support intensity per supplier falls at each wave.</text>
</svg>

### Pilot Design for Common Supply Chain Architecture Capabilities

| Capability | Pilot Scope Example | Key Pilot Metrics | Scaling Considerations |
| --- | --- | --- | --- |
| Multi-tier visibility / sub-tier mapping | One product family, 50 to 100 Tier-1 suppliers, mapped to Tier-2 | Disclosure response rate, completeness, match accuracy, effort per supplier | Tiered onboarding paths, sub-tier data privacy, data refresh cadence |
| Supplier risk monitoring | Monitor pilot suppliers in shadow mode, compare alerts with known events | Alert precision and recall, lead time to detect, false-positive load | Alert triage capacity, integration with response playbooks |
| EDI-to-API / event integration | 5 to 10 suppliers with varied capability | Message success rate, latency, error rate, onboarding hours | Coexistence layer, support for low-maturity suppliers |
| Dual-sourcing / supplier transition | One critical part, gated share ramp | Qualification time, quality, OTIF, switching cost | Capacity at incoming supplier and its sub-tier, ripple effects |
| Regionalization / nearshoring | One product line moved to a new region | Landed cost, lead time, quality, tariff effect | Supplier ecosystem depth in the region, workforce, infrastructure |
| Control tower / planning | One region or product family, shadow mode first | Forecast accuracy, exception detection time, planner adoption | Data coverage, process ownership, alert governance |
| Digital traceability | One regulated product line, lot-level tracking | Traceability completeness, time to trace, data capture burden | Identifier standards across tiers, capture cost at lower tiers |
| Supplier collaboration platform | One category, strategic suppliers | Adoption, response time, transaction share on platform | Network effects, supplier fatigue across multiple buyers' platforms |

### Scale Gate Criteria

| Gate | Evidence Required | Typical Decisions |
| --- | --- | --- |
| Pilot approval | Charter, hypothesis, criteria, baseline, funding cap | Launch pilot |
| Mid-pilot review | Leading indicators, issues, cost-to-date | Continue, adjust, or stop early |
| Scale readiness gate | Pilot results (bias-adjusted), readiness assessment, scale business case | Scale, adjust and re-pilot, or stop |
| Wave exit gate | Wave KPIs, adoption and quality, benefit checkpoint | Start next wave, remediate, or pause |
| Run-state transition | Support model, ownership, decommissioning complete | Handover to business as usual |
| Post-implementation review | Realized versus planned benefit and cost, lessons | Close, extend tracking |

**Pre-agreed stop and adjust criteria** (for example, "if onboarding conversion falls below 50% of plan after two waves, re-scope to critical suppliers only") prevent sunk-cost escalation.

### Decision Rights and Roles

R = Responsible, A = Accountable, C = Consulted, I = Informed.

| Activity | Executive Sponsor | Pilot Lead | Design Authority | Benefit Owner | Supplier Council | Finance | Legal |
| --- | --- | --- | --- | --- | --- | --- | --- |
| Approve pilot charter | A | R | C | C | I | C | C |
| Select participants | C | A/R | C | C | C | I | I |
| Set success criteria and decision rules | A | R | C | C | I | C | I |
| Validate results | C | R | C | A | I | C | I |
| Scale decision | A | R | C | C | C | C | C |
| Scale funding release | A | C | I | C | I | R | I |
| Define scale architecture and standards | I | C | A/R | I | C | I | I |
| Data-sharing agreements | I | C | C | I | I | I | A/R |

### Metrics for Pilot and Scaling Health

| Category | Metrics |
| --- | --- |
| Pilot execution | Schedule adherence, budget variance, issue closure time |
| Adoption funnel | Invited, registered, connected, data-quality pass, live; stage conversion |
| Data quality | Completeness, accuracy, timeliness, duplicate rate |
| Effort | Supplier hours per onboarding, internal hours, support tickets per supplier |
| Cost | Cost per onboarded supplier, cost per mapped node, cost versus plan |
| Outcome | OTIF, expedite spend, downtime, detection time, defect rate |
| Benefit | Benefit realization rate, adoption lag, payback versus plan |
| Scale health | Wave on-time rate, rework rate, legacy interface count, share of spend on target channel |
| Governance | Gate pass rate, decision cycle time, change request volume |

**Onboarding funnel conversion.** With $N_k$ suppliers reaching stage $k$:

$$\rho_k = \frac{N_k}{N_{k-1}}, \qquad \rho_{overall} = \prod_k \rho_k = \frac{N_{final}}{N_0}$$

**Benefit realization rate** at checkpoint $t$, with realized cumulative benefit $B^{real}_t$ and planned cumulative benefit $B^{plan}_t$:

$$BRR_t = \frac{B^{real}_t}{B^{plan}_t}$$

**Adoption lag** is the delay between the planned and actual date at which a coverage threshold is reached.

### Common Pitfalls

| Pitfall | Consequence | Remedy |
| --- | --- | --- |
| Pilot without a decision | Perpetual experimentation | Define the decision, decision-maker, and date in the charter |
| Success criteria set after results | Cherry-picking and bias | Pre-register thresholds and decision rules |
| Unrepresentative participants | Overstated scalability | Stratified sample, include difficult cases |
| No control or counterfactual | Misattributed benefit | Matched control, phased rollout, or difference-in-differences |
| Hero effort hidden | Scale team under-sized | Record effort, require customer-run phases |
| Manual workarounds carried into scale | Unsustainable operations | Log workarounds, require automation plan before scale gate |
| Naive extrapolation | Overstated business case | Re-weight by segment, adjust for effort and interaction effects |
| Ignoring long-tail suppliers | Stalled late waves | Dedicated long-tail pilot and self-service channel |
| Pilot purgatory | Wasted time and fatigue | Time-box, funding caps, sponsor accountability |
| Scaling too fast | Rework, supplier fatigue, systemic failure | Wave gates with exit criteria |
| No stop criteria | Sunk-cost escalation | Pre-agree stop and adjust rules |
| Inadequate legal groundwork | Data-sharing disputes, competition-law risk | Pilot agreements and counsel review before launch |
| Treating the pilot environment as production | Security and scalability gaps | Architecture and security review against full-scale requirements |
| No decommissioning plan | Parallel running persists | Explicit retirement items in scale roadmap |
| Not capturing lessons | Repeated mistakes | Retrospectives and updated playbooks |

### Best Practices

- Start from the decision: write the hypothesis, the decision it supports, the decision-maker, and the gate date before designing anything.
- Pre-register success criteria, decision rules, and stop conditions, and separate must-have from nice-to-have measures.
- Select a stratified, representative cohort that includes difficult cases and, where possible, non-volunteers.
- Establish a baseline and a credible counterfactual (matched control, phased rollout, or difference-in-differences).
- Report ranges and intervals, and combine quantitative results with qualitative evidence.
- Record all effort and manual workarounds, and size scale resources from sustained, not heroic, effort.
- Test at least one phase with the customer's own staff rather than vendor-run support.
- Time-box the pilot and cap its funding, and separate pilot funding from scale funding.
- Assess scale readiness across value, technical, process, data, supplier, organizational, commercial, and risk dimensions.
- Adjust pilot results for selection bias and interaction effects before using them in the scale business case.
- Scale in waves, with each wave a stable plateau and a formal exit gate.
- Offer tiered onboarding paths so that the long tail has a low-burden channel.
- Plan decommissioning of legacy channels as an explicit part of scale.
- Review legal, data-sharing, and competition-law aspects with qualified counsel before launch.
- Capture lessons and update estimating models and playbooks after each pilot and wave.

**Key Points**

- A pilot is an evidence-gathering instrument tied to a specific scale-or-stop decision, not a small version of the final rollout.
- Representative participant selection, pre-registered criteria, and a credible counterfactual determine whether pilot evidence can be trusted.
- Tiered structures amplify pilot bias because willing, capable suppliers differ from the long tail, and because network effects and shared sub-tier nodes create interactions that small pilots do not reveal.
- Scaling requires more than a positive pilot: the architecture, processes, data, supplier channels, organization, and funding must all be ready.
- Pilot results need re-weighting, effort normalization, and uncertainty ranges before they feed the scale business case.
- Wave-based rollout with exit gates, stop criteria, and explicit decommissioning controls risk and cost.

**Conclusion**

Effective pilot design and scaling converts uncertainty into evidence and evidence into controlled expansion. A well-designed pilot states a testable hypothesis, uses a representative cohort, defines thresholds and decision rules in advance, and measures against a credible counterfactual. Scaling then treats the pilot as one input to a readiness assessment rather than as proof, adjusts results for selection bias and effort, and proceeds in gated waves that match support intensity to each supplier segment. In tiered supply chains, where adoption beyond Tier-1 depends on influence rather than authority, honest handling of the long tail and of shared sub-tier interactions is what separates pilots that scale from pilots that stall.

**Related Topics**

- Gap Analysis and Roadmapping
- Business Case and Benefits Tracking
- Transformation Program Governance
- Supplier Transition and Network Migration
- Mergers, Acquisitions and Divestiture Integration
- Transition architecture and plateau planning
- Experimental design and causal inference for operations (difference-in-differences, stepped-wedge designs)
- Technology readiness levels and capability maturity assessment
- Supplier segmentation and tiered onboarding strategy
- Change management and supplier adoption programs
- Monte Carlo simulation and sensitivity analysis for investment decisions
- Learning curve modeling and cost estimation
- Shadow mode and parallel-run validation patterns
- Digital twin and simulation-based pre-pilot testing