## Human Machine Collaboration in Supply Chain Decisions


### Prerequisites

Each concept below is used later, so it is defined first.

#### Supply Chain Decision Types

| Level | Horizon | Examples | Typical decision frequency |
| --- | --- | --- | --- |
| **Strategic** | Years | Network design, supplier tier structure, make-or-buy, site location | Rare |
| **Tactical** | Weeks to months | Demand and supply planning, sourcing allocation, inventory policy | Periodic |
| **Operational** | Hours to days | Replenishment, order rescheduling, expediting, exception handling | Continuous and high-volume |

A **tiered structure** organizes suppliers by distance from the focal company (the OEM, or original equipment manufacturer). **Tier 1** suppliers sell to the OEM, **Tier 2** suppliers sell to Tier 1, and **Tier 3** and beyond sit further upstream.

#### The Four Stages of a Decision

A widely used model (Parasuraman, Sheridan, and Wickens, 2000) splits any decision into four stages, each of which can be performed by a human, a machine, or both:

1. **Information acquisition:** collecting data and signals.
2. **Information analysis:** forecasting, diagnosing, predicting.
3. **Decision selection:** choosing among options.
4. **Action implementation:** executing the choice (placing the order, rescheduling the shipment).

Collaboration design starts by deciding, stage by stage, who does what.

#### Loop Vocabulary

| Term | Meaning |
| --- | --- |
| **Human-in-the-loop (HITL)** | The machine proposes or prepares an action, and a human must approve before it executes |
| **Human-on-the-loop (HOTL)** | The machine acts on its own within limits; a human monitors, can intervene, and handles escalations |
| **Human-out-of-the-loop** | The machine acts without routine human involvement; humans set objectives and audit afterward |
| **Bounded autonomy** | Machine action within explicit rules, permissions, and escalation thresholds |
| **Agentic AI** | Software that pursues a goal by planning steps and calling tools or systems, with some degree of independent action |
| **Override** | A human changing or rejecting a machine recommendation |
| **Forecast value added (FVA)** | The change in forecast error caused by a step in the process, such as a human adjustment |
| **Calibration** | Stated confidence matching reality: among cases the system rates as 10% likely to be wrong, about 10% should be wrong |

#### Human Factors Terms

| Term | Meaning |
| --- | --- |
| **Automation bias** | Over-relying on machine output, including accepting wrong recommendations |
| **Algorithm aversion** | Distrusting machine output after seeing it err, even when it still outperforms humans on average (Dietvorst, Simmons, and Massey, 2015) |
| **Alert fatigue** | Ignoring warnings because too many are low value |
| **Deskilling** | Loss of human expertise when routine work is automated (related to Bainbridge's 1983 "ironies of automation": humans are left with the hardest cases but lose the practice that builds judgment) |

#### Complementary Strengths

| Typically stronger in machines | Typically stronger in humans |
| --- | --- |
| Processing large volumes of data at consistent speed | Context that is not in any database (a supplier's financial stress, a regulatory rumor) |
| Optimizing across many variables and constraints | Handling novel situations outside historical patterns |
| Round-the-clock monitoring | Negotiation, relationship management, trust |
| Applying the same rule every time | Ethical judgment and accountability |

[Inference] This division is a heuristic and not a fixed law. The balance shifts as models improve and varies by task, so it should be tested with data rather than assumed.

**Checkpoint 1.** An agent proposes splitting a purchase order across two suppliers, and a planner must click "approve" before it executes. Another agent reschedules shipments within a ±5-day limit, and a planner reviews a weekly dashboard. Which is HITL and which is HOTL? *Answer:* the first is HITL because approval precedes action. The second is HOTL because the agent acts and the human monitors afterward.

---

### Why Tiered Networks Make Collaboration Harder

Collaboration inside a single firm is already difficult. Across tiers, three additional problems appear:

1. **Partial visibility.** Each firm sees its own data and its direct partners'. Deeper tiers are often unmapped, so both human and machine decisions rest on incomplete information.
2. **Misaligned incentives.** Each tier optimizes its own cost and service. Orders passed upstream tend to amplify demand variability, a pattern called the **bullwhip effect**:

$$\text{Bullwhip ratio} = \frac{\text{Var(orders placed upstream)}}{\text{Var(end-customer demand)}}$$

A ratio above 1 means variability grows as orders move up the chain. Human behavior (padding orders during shortages, reacting to noise) contributes, and shared demand signals and automated replenishment can reduce it.

3. **Uneven digital capability.** A large OEM may run advanced planning systems while a Tier 3 supplier works with spreadsheets and email. Collaboration design must work with that range.

**Key Points**

- Each firm keeps its own decision rights, so cross-tier collaboration needs agreed data-sharing, interfaces, and escalation paths rather than one central decision-maker.
- [Inference] Multi-agent designs, in which software agents represent each tier's planning function and exchange signals, fit this structure, but each firm's humans remain accountable for decisions inside that firm's boundary.

---

### The Collaboration Spectrum

| Level | Name | Machine does | Human does | Supply chain example | Main risk |
| --- | --- | --- | --- | --- | --- |
| **L0** | Manual | Nothing | Everything | Planner builds orders from spreadsheets | Slow, inconsistent |
| **L1** | Decision support | Visibility, alerts, dashboards | Analyzes and decides | Control tower flags a late shipment | Information overload |
| **L2** | Recommendation | Proposes options with rationale | Chooses | System suggests alternate suppliers | Anchoring on the first suggestion |
| **L3** | Approval-gated (HITL) | Selects and prepares the action | Approves, edits, or rejects | Agent drafts a PO split; planner approves | Rubber-stamping (automation bias) |
| **L4** | Bounded autonomy (HOTL) | Acts within thresholds, escalates the rest | Monitors, handles exceptions, tunes limits | Agent reschedules POs within value and date limits | Silent drift outside monitored limits |
| **L5** | Monitored autonomy | Runs a closed domain end to end | Sets objectives and audits | Fully automated replenishment for low-risk items | Deskilling, wide blast radius when wrong |

Industry sources describe the adoption path in similar terms:

- A TCS white paper describes a maturity curve running from visibility and alerts, through AI-augmented decisions with human-in-the-loop oversight, to orchestrated autonomy where multiple agents work together. [tcs](https://www.tcs.com/what-we-do/industries/high-tech/white-paper/autonomous-supply-chain-building-resilience-with-agentic-ai)
- An SAP article expects the path to be incremental, starting with augmenting human decisions and then automating routine and semi-structured ones as governance, trust, and data maturity improve. [sap](https://news.sap.com/2026/06/autonomous-supply-chain-why-agentic-ai-is-rewriting-the-operating-model/)
- A Supply Chain Management Review article argues that what scales is bounded autonomy, meaning action within explicit rules, permissions, and escalation thresholds, rather than autonomy without supervision. [scmr](https://www.scmr.com/article/how-agentic-ai-changes-supply-chain-operations)
- [Unverified] Gartner is reported to forecast that spending on supply chain software with agentic AI capabilities will grow from under $2 billion in 2025 to $53 billion by 2030, and that 60% of enterprises using such software will adopt agentic features by 2030, up from 5% in 2025. Analyst forecasts of this kind are projections and should be treated as such. [mhlnews](https://www.mhlnews.com/technology-automation/news/55369439/agentic-ai-supply-chain-software-to-hit-53-billion-by-2030)

#### Matching Autonomy to the Decision

Two properties of a decision largely determine a sensible starting autonomy level: how **frequent and structured** it is, and how **costly a wrong decision** is.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 520" width="900" role="img">
<title>Autonomy Level by Decision Profile (svg_diagram)</title>
<rect width="900" height="520" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Autonomy Level by Decision Profile (svg_diagram)</text>
<rect x="120" y="60" width="360" height="190" fill="#eafaf1" stroke="#bbbbbb" />
<rect x="480" y="60" width="360" height="190" fill="#fdebd0" stroke="#bbbbbb" />
<rect x="120" y="250" width="360" height="190" fill="#eaf2f8" stroke="#bbbbbb" />
<rect x="480" y="250" width="360" height="190" fill="#f9ebea" stroke="#bbbbbb" />
<text x="300" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Automate with monitoring</text>
<text x="300" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Autonomy L4 to L5 (human on the loop)</text>
<text x="300" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">e.g. routine replenishment,</text>
<text x="300" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">bounded PO reschedules</text>
<text x="660" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Threshold-gated autonomy</text>
<text x="660" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Autonomy L3 to L4 (approve above limits)</text>
<text x="660" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">e.g. large PO changes,</text>
<text x="660" y="198" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">allocation during shortages</text>
<text x="300" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Decision support</text>
<text x="300" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Autonomy L1 to L2 (human decides)</text>
<text x="300" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">e.g. one-off expedites,</text>
<text x="300" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">ad hoc customer requests</text>
<text x="660" y="320" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#222222">Human-led, machine-analyzed</text>
<text x="660" y="344" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">Autonomy L1 to L2 (scenario support)</text>
<text x="660" y="372" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">e.g. network redesign,</text>
<text x="660" y="388" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#222222">strategic supplier exit</text>
<line x1="120" y1="440" x2="850" y2="440" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<line x1="120" y1="440" x2="120" y2="52" stroke="#333333" stroke-width="2" marker-end="url(#ah)" />
<text x="480" y="470" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Consequence of a wrong decision (low to high)</text>
<text transform="translate(62,250) rotate(-90)" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#222222">Frequency and structure (rare, ambiguous to frequent, structured)</text>
<text x="450" y="500" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Placement is a starting heuristic. Reversibility, regulation, and measured model reliability can move a decision between regions.</text>
</svg>

---

### Evidence on Human and Machine Performance

#### Human Adjustment of Statistical Forecasts

A long line of research examines how planners adjust system-generated demand forecasts:

- Fildes and colleagues (2009) analyzed more than 60,000 forecasts and outcomes from four supply chain companies and found that adjustments improved accuracy on average in three of the four. [econbiz](https://www.econbiz.de/Record/effective-forecasting-and-judgmental-adjustments-an-empirical-evaluation-and-strategies-for-improvement-in-supply-chain-planning/10009428621)
- Within that data, larger adjustments tended to bring larger average improvements, while smaller adjustments often damaged accuracy. Upward adjustments were less likely to help than downward ones and were more often made in the wrong direction, which suggests a general optimism bias. [bath](https://researchportal.bath.ac.uk/en/publications/effective-forecasting-and-judgmental-adjustments-an-empirical-eva/)
- A 2025 follow-up pooled about 147,000 forecasts from six studies and found that adjustments improved both bias and accuracy for only just over half of SKUs. Positive adjustments were again more likely to worsen results, large negative adjustments usually helped, evidence that planners used information unavailable to the algorithm was weak, and a debiasing procedure applied to adjusted forecasts improved performance. [lancs](https://eprints.lancs.ac.uk/id/eprint/226702)

**Key Points**

- Human judgment adds value mainly when it carries information the model lacks, and the data suggest this is less common than planners assume.
- Adjustments are not uniformly good or bad. Their value depends on size, direction, and the information behind them, so the process should measure and steer them (see the FVA analysis below).

#### Trust and Adoption

- [Unverified] A chemicals company cited in an SAP article reportedly found that scaling AI depended more on whether users could understand and trust outputs than on technical performance, which led to stronger human-in-the-loop governance and progressive autonomy thresholds. This is a vendor-published account and has not been independently checked. [sap](https://news.sap.com/2026/06/autonomous-supply-chain-why-agentic-ai-is-rewriting-the-operating-model/)
- The same Supply Chain Management Review piece recommends treating overrides as feedback rather than failure in a human-on-the-loop model. [scmr](https://www.scmr.com/article/how-agentic-ai-changes-supply-chain-operations)

---

### Collaboration Design Patterns

| Pattern | How it works | Best for | Watch out for |
| --- | --- | --- | --- |
| **Advisor** | Machine recommends, human decides | New or ambiguous decisions | Anchoring on the recommendation |
| **Gatekeeper (HITL)** | Machine prepares action, human approves | Higher-consequence, reversible actions | Rubber-stamping and approval queues |
| **Supervisor (HOTL)** | Machine acts within limits, human monitors | High-volume operational decisions | Limits set too loosely or never revisited |
| **Challenger** | Machine critiques a human plan (or the reverse) and both explain differences | Planning reviews, S&OP (sales and operations planning) | Disagreement without a resolution rule |
| **Combiner** | Weighted blend of model and human forecasts | Forecasting | Weights not updated from evidence |
| **Delegation by policy** | Human sets objectives and constraints, machine optimizes within them | Allocation, routing, scheduling | Mis-specified objectives produce unintended behavior |
| **Shadow mode** | Machine runs in parallel without acting, and outcomes are compared to human decisions | Before granting any autonomy | Needs enough volume to judge fairly |
| **Escalation ladder** | Cases move to higher human authority based on value, risk, or confidence | Mixed-risk workflows | Escalating too much defeats the purpose |

---

### Exception Handling Workflow

```mermaid
flowchart TD
    A["Signal: late shipment, quality alert, demand spike"] --> B["Agent classifies exception and estimates confidence"]
    B --> C{"Within policy limits and confidence above threshold?"}
    C -- Yes --> D["Agent acts and writes a decision record"]
    C -- No --> E["Escalate to human with options, trade-offs, and evidence"]
    E --> F["Human approves, edits, or rejects"]
    D --> G["Monitor outcome and sample for audit"]
    F --> G
    G --> H["Capture overrides and outcomes as feedback"]
    H --> I["Update models, thresholds, and policies"]
    I --> B
```

---

### Quantitative Toolkit

#### 1. Forecast Value Added

For a forecast with absolute error $|F - A|$ against actual demand $A$:

$$FVA = |F_{baseline} - A| - |F_{adjusted} - A|$$

A positive $FVA$ means the adjustment reduced error. Aggregating FVA by adjustment sign and size shows where human input helps.

**Worked Example.** The data below are synthetic and illustrative, constructed to mirror the published patterns, and are not empirical. Eight SKU forecasts, where "large" means the adjustment is at least 10% of the system forecast:

```python
rows = [  # (system forecast, adjusted forecast, actual)
    (100, 90, 92), (200, 210, 195), (150, 152, 149), (80, 60, 64),
    (120, 130, 128), (300, 285, 301), (50, 55, 48), (90, 70, 72),
]

def fva(sys_f, adj_f, act):
    return abs(sys_f - act) - abs(adj_f - act)

def is_large(sys_f, adj_f, thresh=0.10):
    return abs(adj_f - sys_f) / sys_f >= thresh

def mean(xs):
    return sum(xs) / len(xs) if xs else float("nan")

groups = {"negative": [], "positive": [], "large": [], "small": []}
for s, a, y in rows:
    v = fva(s, a, y)
    groups["negative" if a < s else "positive"].append(v)
    groups["large" if is_large(s, a) else "small"].append(v)

for g, vals in groups.items():
    print(f"mean FVA, {g:<8}: {mean(vals):6.2f}  (n={len(vals)})")

mae_sys = mean([abs(s - y) for s, a, y in rows])
mae_adj = mean([abs(a - y) for s, a, y in rows])
# policy: accept only large adjustments, otherwise keep the system forecast
mae_gate = mean([abs((a if is_large(s, a) else s) - y) for s, a, y in rows])
print(f"MAE system={mae_sys:.3f}  adjusted={mae_adj:.3f}  gated={mae_gate:.3f}")
```

**Output** (approximate)



```
mean FVA, negative:   4.75  (n=4)
mean FVA, positive:  -2.75  (n=4)
mean FVA, large   :   7.25  (n=4)
mean FVA, small   :  -5.25  (n=4)
MAE system=7.375  adjusted=6.375  gated=3.750
```

**Interpretation**

- Downward adjustments and large adjustments added value in this dataset, while upward and small ones removed it.
- A gating rule that blocks small adjustments (and asks for a reason code on large ones) lowers error further.
- With only eight rows, and a threshold chosen after seeing the data, this result is overfitted. Real use needs out-of-sample validation across many SKUs and cycles.

**Checkpoint 2.** A system forecast has an absolute error of 12 units, and the planner's adjusted forecast has an absolute error of 9. What is the FVA? *Answer:* $12 - 9 = +3$, so the adjustment improved accuracy.

#### 2. Combining Human and Model Forecasts

For two unbiased forecasts with error standard deviations $\sigma_h$ (human) and $\sigma_m$ (model) and error correlation $\rho$, the minimum-variance weight on the human forecast is (Bates and Granger, 1969):

$$w_h^* = \frac{\sigma_m^2 - \rho\,\sigma_h\sigma_m}{\sigma_h^2 + \sigma_m^2 - 2\rho\,\sigma_h\sigma_m}$$

and the combined error variance is:

$$\sigma_c^2 = \frac{\sigma_h^2\sigma_m^2\,(1-\rho^2)}{\sigma_h^2 + \sigma_m^2 - 2\rho\,\sigma_h\sigma_m}$$

```python
sig_h, sig_m, rho = 15.0, 10.0, 0.3
den = sig_h**2 + sig_m**2 - 2 * rho * sig_h * sig_m
w_h = (sig_m**2 - rho * sig_h * sig_m) / den
var_c = (sig_h**2 * sig_m**2 * (1 - rho**2)) / den
print(f"human weight = {w_h:.3f}, combined std = {var_c ** 0.5:.2f}")
```

**Output**



```
human weight = 0.234, combined std = 9.33
```

The blend (error standard deviation 9.33) beats the better individual forecast (10), even though the human forecast is noisier. The formula assumes unbiased errors and stable statistics estimated from past out-of-sample data, and both should be checked.

**Checkpoint 3.** If $\sigma_h = \sigma_m = 10$ and $\rho = 0$, what are the weight and combined standard deviation? *Answer:* the weight is 0.5, and the variance is $0.25 \times 100 + 0.25 \times 100 = 50$, so the standard deviation is about 7.07.

#### 3. When Should the Machine Escalate?

A machine action should be sent to a human when the expected loss from acting without review exceeds the cost of reviewing:

$$p_{err}\,L \;>\; c_r + \tau\,\ell_d$$

where $p_{err}$ is the calibrated probability the action is wrong, $L$ is the loss if wrong (net of how reversible the action is), $c_r$ is the human review cost, $\tau$ is the review delay in hours, and $\ell_d$ is the cost of delay per hour.

```python
cases = {
    "E1 reschedule low-value PO":    dict(p=0.05, loss=200,    review=15, hours=4, delay_cost=5),
    "E2 split volume to alt source": dict(p=0.10, loss=3000,   review=40, hours=4, delay_cost=25),
    "E3 expedite critical part":     dict(p=0.15, loss=20000,  review=60, hours=2, delay_cost=500),
    "E4 urgent low-risk rebalance":  dict(p=0.02, loss=5000,   review=50, hours=6, delay_cost=800),
}
for name, c in cases.items():
    risk = c["p"] * c["loss"]
    review_cost = c["review"] + c["hours"] * c["delay_cost"]
    decision = "ESCALATE to human" if risk > review_cost else "AUTONOMOUS (log + monitor)"
    print(f"{name:<32} risk={risk:7.0f}  review={review_cost:7.0f}  -> {decision}")
```

**Output** (approximate)



```
E1 reschedule low-value PO       risk=     10  review=     35  -> AUTONOMOUS (log + monitor)
E2 split volume to alt source    risk=    300  review=    140  -> ESCALATE to human
E3 expedite critical part        risk=   3000  review=   1060  -> ESCALATE to human
E4 urgent low-risk rebalance     risk=    100  review=   4850  -> AUTONOMOUS (log + monitor)
```

**Interpretation**

- E1 is cheap to get wrong, so review costs more than the expected loss.
- E2 and E3 carry enough expected loss to justify human review.
- E4 shows that urgency can favor autonomy. A short delay is costly there, and the chance of error is low.
- The rule is only as good as $p_{err}$. A poorly calibrated model makes the rule unsafe, so calibration must be tested (for example with reliability plots or the Brier score).
- Some decisions require human accountability regardless of the economics (legal, safety, sanctions, or irreversible commitments), and such hard constraints override this calculation.

**Checkpoint 4.** For $p_{err} = 0.08$, $L = \$1{,}500$, $c_r = \$30$, $\tau = 3$ hours, $\ell_d = \$20$ per hour, escalate or act autonomously? *Answer:* expected loss is $0.08 \times 1500 = 120$, and review cost is $30 + 3 \times 20 = 90$. Since $120 > 90$, escalate.

---

### Collaboration Across Tiers

#### Decision Rights Matrix

| Decision | Machine role | Human role | Accountable owner | Cross-tier signal shared |
| --- | --- | --- | --- | --- |
| Replenishment orders (Tier 1 to OEM) | Compute and place within limits | Set policy, review exceptions | Tier 1 planning lead | Consumption and forecast |
| Alternate-source activation (Tier 2) | Detect trigger, propose alternates | Approve and negotiate | Sourcing manager | Capacity and lead-time risk |
| Allocation during shortage | Optimize under rules | Decide priority rules and exceptions | Supply chain executive | Allocation outcomes |
| Raw-material hedging (Tier 3) | Scenario analysis | Decide position | Procurement and finance | Material exposure |
| Network redesign | Simulate and optimize | Frame scenarios, choose | Executive leadership | Strategic intent |

#### Practices for Multi-Tier Collaboration

- **Share signals before decisions.** Exchange demand and inventory signals through agreed interfaces (APIs, EDI) so each tier's models and planners use the same view.
- **Keep decision rights local.** Agents may propose and exchange information across firms, but each firm's own humans approve commitments inside that firm's boundary.
- **Design for low-tech partners.** Offer lightweight portals, human-assisted data capture, and tolerance for delayed or incomplete data from smaller suppliers.
- **Agree on escalation rules in contracts.** Define who is notified, how quickly, and with what evidence when an agent detects a disruption affecting another tier.
- **Protect confidential data.** Share what is needed (for example, capacity ranges) and not full cost structures. Governance should be set per data class.

---

### System Architecture for Collaborative Decisions

| Layer | Purpose |
| --- | --- |
| **Data and ontology** | Shared model of items, locations, suppliers, tiers, contracts, and constraints. One practitioner source calls this operational truth model core infrastructure, without which autonomy will not scale. |
| **Digital twin and simulation** | Test options and consequences before committing |
| **Models** | Forecasting, optimization, and generative or agentic components |
| **Policy engine** | Encodes autonomy levels, limits, permissions, and escalation rules |
| **Orchestration and tool access** | Controls which systems an agent can read or change, using least privilege |
| **Explanation and interface** | Shows recommendations, evidence, uncertainty, and alternatives |
| **Decision record and audit log** | Stores inputs, model version, recommendation, action, approver, and outcome |
| **Feedback loop** | Captures overrides and outcomes to retrain models and tune policies |
| **Monitoring** | Tracks drift, calibration, error rates, and incidents [scmr](https://www.scmr.com/article/how-agentic-ai-changes-supply-chain-operations) |

**Example: a decision policy expressed as configuration** (illustrative, not a specific product's format):

```yaml
decision_policy:
  id: po_reschedule_v3
  scope:
    tiers: [1]
    item_classes: [A, B]
  autonomy_level: L4
  limits:
    max_po_value_usd: 25000
    max_reschedule_days: 7
    max_supplier_share_shift: 0.10
  escalate_if:
    - model_confidence < 0.80
    - supplier.watchlist == true
    - part.single_source == true
  override:
    require_reason_code: true
  log_fields: [inputs, model_version, recommendation, action, approver, outcome]
  review_cadence_days: 30
```

---

### Considerations for LLM and Agentic Systems

- [Inference] Language-model-based assistants can produce fluent but unsupported statements (often called hallucinations), based on patterns widely observed in practice. Mitigation includes grounding answers in records retrieved from systems of record, requiring citations to those records, and validating proposed actions against hard constraints before execution.
- [Inference] Agents that read emails, supplier documents, or web content can be manipulated by instructions embedded in that content (prompt injection), based on observed attack patterns. Content from outside the organization should be treated as untrusted data, and agent permissions should be limited so that a manipulated agent cannot cause large harm.
- [Inference] Agent behavior can vary between runs and across model versions, so evaluation sets, version pinning, regression tests, and shadow-mode comparison are needed before changing autonomy.
- Use structured outputs and explicit tool schemas so that actions can be checked automatically.
- Keep irreversible or high-value actions behind human approval regardless of model confidence.

---

### Human Factors and Mitigations

| Risk | Symptom | Mitigation |
| --- | --- | --- |
| **Automation bias** | Approvals with no real review; wrong recommendations accepted | Show uncertainty and evidence; add friction for high-risk approvals; audit samples of approvals |
| **Algorithm aversion** | Planners override good recommendations after a visible error | Present track records and error rates; explain failures; track override FVA |
| **Optimism in overrides** | Systematic upward adjustments (see the evidence above) | Debiasing procedures; require reason codes for positive adjustments |
| **Alert fatigue** | Warnings ignored | Alert budgets; rank by value; retire low-value alerts |
| **Deskilling** | Staff cannot handle manual fallback | Periodic manual drills; rotate staff through exception work |
| **Unclear accountability** | No one owns outcomes of automated actions | Named accountable owner per policy; decision records |

The goal is **calibrated trust**, in which reliance matches actual reliability, and not maximum trust.

---

### Adoption Roadmap

| Stage | Description | Evidence needed to advance |
| --- | --- | --- |
| **1. Shadow** | Machine runs silently alongside humans | Enough volume; error and bias measured against actuals |
| **2. Advise** | Machine recommends, human decides | Recommendations beat or match baseline; users can explain outputs |
| **3. Approve (HITL)** | Machine prepares actions, human approves | Approval rates and override FVA reviewed; low rubber-stamping |
| **4. Bounded autonomy (HOTL)** | Machine acts within limits | Calibration verified; incident rate below agreed threshold; rollback tested |
| **5. Monitored autonomy** | Machine runs a closed domain | Sustained performance; audits clean; limits reviewed periodically |

Each decision class progresses independently, and a class can move back a stage if monitoring shows degradation.

---

### Governance and Metrics

| Metric | Meaning |
| --- | --- |
| **Forecast value added** (overall and by adjustment sign and size) | Whether human input helps |
| **Override rate and override value** | How often and how usefully humans change recommendations |
| **Touchless rate** | Share of decisions executed without human action |
| **Escalation precision** | Share of escalations where the human changed the outcome |
| **Calibration error** | Gap between stated and observed error rates |
| **Exception cycle time** | Time from signal to resolution |
| **Service and cost outcomes** (for example, on-time in-full, cost-to-serve) | Business results |
| **Incident count and severity** | Harm from automated actions |
| **Audit completeness** | Share of decisions with full decision records |
| **User trust and workload surveys** | Human-side health of the system |

---

### Common Pitfalls

1. **Treating autonomy as all-or-nothing.** Different decision classes warrant different levels.
2. **Rubber-stamp approval.** A HITL step with no real review adds delay without safety.
3. **Measuring only machine accuracy.** Joint human-and-machine outcomes and FVA matter.
4. **Uncalibrated confidence.** Escalation thresholds built on unreliable confidence scores fail silently.
5. **Neglecting the data layer.** Without a consistent shared model of items, suppliers, and constraints, autonomous actions scale errors.
6. **Mapping only Tier 1.** Agents acting on partial tier visibility can optimize locally and worsen network-level exposure.
7. **Giving agents broad permissions.** Least-privilege access limits the damage from errors or manipulation.
8. **No feedback loop.** If overrides and outcomes are not captured, the system cannot improve.
9. **Ignoring workforce effects.** Skill erosion and role changes need planning and training.
10. **Skipping out-of-sample validation.** Rules tuned on small samples (as in the toy FVA example) often fail on new data.

---

### Conclusion

Human-machine collaboration in supply chain decisions is a design problem: for each decision class, choose which of the four decision stages the machine performs, which the human performs, and what limits and escalation rules connect them. The evidence on forecast adjustment shows that human input helps in specific, measurable circumstances (large, information-driven, downward adjustments) and hurts in others (small or optimistic upward changes), so processes should measure value added and steer behavior accordingly. Quantitative tools such as minimum-variance blending and expected-loss escalation rules turn the design into testable thresholds, provided the underlying probabilities are calibrated. Across tiers, collaboration also requires shared signals, local decision rights, and governance that fits partners of very different digital maturity. Autonomy should be granted incrementally, decision class by decision class, with evidence at each stage.

---

### Related Topics

- Demand forecasting and forecast value added analysis
- Sales and operations planning (S&OP) process design
- Supply chain control towers and event-driven planning
- Multi-agent systems and negotiation protocols for supply networks
- Digital twins and supply chain simulation
- Explainable AI and decision auditing
- Bullwhip effect and information sharing
- Responsible AI governance and model risk management