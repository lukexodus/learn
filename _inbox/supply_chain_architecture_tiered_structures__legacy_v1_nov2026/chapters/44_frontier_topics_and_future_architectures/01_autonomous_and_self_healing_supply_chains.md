## Autonomous and Self Healing Supply Chains


### Overview and Scope

A **tiered supply chain structure** organizes a network around a *focal firm* (the OEM or brand owner). Upstream are **Tier 1 suppliers** (direct contractual suppliers), **Tier 2 suppliers** (suppliers to Tier 1), and **Tier 3+** (sub-suppliers down to raw materials). Downstream are distributors, retailers, and end customers. **Supply chain architecture** is the structural design of nodes, flows (material, information, financial), systems, data standards, and governance across those tiers.

An **autonomous supply chain** is a network in which a defined class of planning, sourcing, logistics, and execution decisions is sensed, decided, and executed by software with limited or no human intervention, inside explicit policy boundaries. A **self-healing supply chain** is a closed-loop capability that detects a deviation or disruption, diagnoses its cause and downstream impact, selects a corrective action, executes it, verifies the result, and learns from the outcome. Self-healing is a *function* (recover from disruption) and autonomy is a *degree* (how much of the loop runs without a human).

The idea is borrowed from **autonomic computing**, whose reference model is **MAPE-K** (Monitor, Analyze, Plan, Execute over a shared Knowledge base). Self-healing is one of the classic "self-*" properties in that model, alongside self-configuring, self-optimizing, and self-protecting. A supply chain differs from a software system in one important way: corrective actions have physical lead times and costs, and many of the actors sit outside the focal firm's authority.

**Key Points**

- Autonomy compresses *decision latency* (detect, diagnose, decide, act). It cannot compress *physical latency* (production, transit, qualification).
- Autonomy is bounded by an explicit **autonomy envelope** (cost, risk, reversibility, confidence, policy), and exceptions escalate to humans.
- In a multi-tier network, autonomy is strongest inside the focal firm and weakens at each tier. Beyond Tier 1, the system relies on signals, negotiation, and standards rather than direct control.
- The enabling stack is event-driven data, a multi-tier knowledge graph or digital twin, decision intelligence, orchestrated execution, and governance.
- Self-healing automates **operational** decisions well. **Strategic** redesign (network structure, supplier portfolio) remains a human decision.
- Tools, standards, regulations, and vendor claims change quickly. Verify current specifications, and validate performance claims on your own data.

### Why Autonomy Is Emerging, and Where It Stops

| Driver | Explanation |
| --- | --- |
| Disruption frequency and speed | Events propagate across tiers faster than weekly planning cycles can respond |
| Network complexity | Thousands of part-supplier-site relationships exceed what planners can monitor manually |
| Data availability | Event streams, IoT telemetry, EDI/API feeds, and external risk data are increasingly accessible |
| Decision volume | Routine exceptions (late shipments, short ships, rescheduling) are numerous and repetitive |
| Talent constraints | Planners spend significant time on low-value expediting and data reconciliation |
| Maturing decision technology | Optimization solvers, probabilistic forecasting, graph analytics, and agent frameworks are practical to deploy |

| Limit | Explanation |
| --- | --- |
| Physical lead times | A replacement supplier still needs production and transit time |
| Qualification and compliance | New sources may need quality approval, certification, or regulatory clearance |
| Contract-boundary authority | The focal firm cannot command Tier 2+ actions |
| Data gaps | Sub-tier visibility is incomplete, so diagnosis relies on partial information |
| Accountability | Decisions with legal, safety, or financial consequences need a named accountable owner |
| Model risk | Forecasts and classifiers fail under novel conditions that differ from training data |

### Autonomy Levels

**[Inference: no universal standard exists. The scale below is an adaptation of the idea behind driving-automation levels, and analyst and vendor frameworks differ.]**

| Level | Name | System Role | Human Role | Typical Scope |
| --- | --- | --- | --- | --- |
| 0 | Manual | None | Performs all monitoring and decisions | Spreadsheets, email |
| 1 | Monitored | Alerts and dashboards | Diagnoses and acts | Visibility tools |
| 2 | Advised | Diagnoses and recommends actions | Approves and executes | Decision support |
| 3 | Conditional autonomy | Executes pre-approved actions inside guardrails | Approves exceptions, supervises | Routine reorders, rerouting, rescheduling |
| 4 | High autonomy | Handles most operational events end to end, including multi-party negotiation | Supervises by exception, sets policy | Mature domains with strong data |
| 5 | Full autonomy | Self-directing within a mandate | Sets goals only | Largely theoretical for end-to-end networks |

Autonomy level is set **per decision type**, not per company. A firm can run level 4 for purchase-order expediting, level 3 for carrier rerouting, level 2 for supplier substitution, and level 1 for network redesign.

**Decision classes and typical autonomy ceilings**

| Decision Class | Examples | Typical Ceiling Today |
| --- | --- | --- |
| Operational (minutes to days) | Re-sequence orders, reroute shipments, re-allocate inventory, trigger replenishment | Levels 3 to 4 |
| Tactical (weeks) | Re-balance capacity, change safety stock parameters, shift volumes among approved suppliers | Levels 2 to 3 |
| Strategic (months to years) | Qualify new suppliers, redesign network, make-or-buy | Level 1 to 2 |

### Reference Architecture

The architecture is a closed loop (Sense, Understand, Decide, Act, Learn) wrapped in governance and connected to the tiered network.

(svg_diagram) The following diagram shows the closed loop, the governance layer, and how autonomy reach changes across tiers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 450" width="100%" role="img" aria-label="Closed-loop self-healing architecture with governance layer and tiered network">
<title>Self-Healing Closed Loop and Tiered Network (svg_diagram)</title>
<rect x="0" y="0" width="900" height="450" fill="#ffffff" />
<text x="450" y="28" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="17" font-weight="bold" fill="#111827">Self-Healing Closed Loop and Tiered Network (svg_diagram)</text>
<rect x="30" y="52" width="150" height="80" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="105" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">1. Sense</text>
<text x="105" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">events, IoT, EDI/API,</text>
<text x="105" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">external risk feeds</text>
<rect x="205" y="52" width="150" height="80" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="280" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">2. Understand</text>
<text x="280" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">digital twin, tier graph,</text>
<text x="280" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">anomaly detection</text>
<rect x="380" y="52" width="150" height="80" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="455" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">3. Decide</text>
<text x="455" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">optimize, simulate,</text>
<text x="455" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">rank playbooks</text>
<rect x="555" y="52" width="150" height="80" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="630" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">4. Act</text>
<text x="630" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">agents call APIs, EDI,</text>
<text x="630" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">place orders, reroute</text>
<rect x="730" y="52" width="150" height="80" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="805" y="74" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">5. Learn</text>
<text x="805" y="94" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">outcomes, overrides,</text>
<text x="805" y="110" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">model and policy updates</text>
<line x1="180" y1="92" x2="205" y2="92" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="355" y1="92" x2="380" y2="92" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="530" y1="92" x2="555" y2="92" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="705" y1="92" x2="730" y2="92" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<path d="M805,132 V156 H105 V132" fill="none" stroke="#a16207" stroke-width="1.5" marker-end="url(#ah)" />
<text x="455" y="151" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#713f12">feedback: outcomes retune models, thresholds, and playbooks</text>
<rect x="30" y="176" width="850" height="46" rx="8" fill="#fefce8" stroke="#a16207" stroke-width="1.5" />
<text x="455" y="196" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#713f12">Governance and Guardrails</text>
<text x="455" y="212" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#713f12">autonomy envelope, approval rules, audit trail, simulation gate, kill switch</text>
<line x1="455" y1="222" x2="455" y2="258" stroke="#334155" stroke-width="1.5" marker-start="url(#ah)" marker-end="url(#ah)" />
<text x="468" y="244" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">signals up, actions down</text>
<rect x="30" y="260" width="150" height="82" rx="8" fill="#f8fafc" stroke="#64748b" stroke-width="1.5" />
<text x="105" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e293b">Tier 3+</text>
<text x="105" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">raw materials</text>
<text x="105" y="322" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">reach: signals only</text>
<rect x="205" y="260" width="150" height="82" rx="8" fill="#eff6ff" stroke="#3b82f6" stroke-width="1.5" />
<text x="280" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">Tier 2</text>
<text x="280" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">sub-suppliers</text>
<text x="280" y="322" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">reach: via Tier 1</text>
<rect x="380" y="260" width="150" height="82" rx="8" fill="#eff6ff" stroke="#1d4ed8" stroke-width="1.5" />
<text x="455" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#1e3a8a">Tier 1</text>
<text x="455" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">direct suppliers</text>
<text x="455" y="322" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">reach: negotiated</text>
<rect x="555" y="260" width="150" height="82" rx="8" fill="#fefce8" stroke="#a16207" stroke-width="2" />
<text x="630" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#713f12">Focal Firm</text>
<text x="630" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">plants, DCs, planning</text>
<text x="630" y="322" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">reach: direct control</text>
<rect x="730" y="260" width="150" height="82" rx="8" fill="#f0fdf4" stroke="#15803d" stroke-width="1.5" />
<text x="805" y="284" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="13" font-weight="bold" fill="#14532d">Customers</text>
<text x="805" y="304" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">distributors, retail</text>
<text x="805" y="322" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#1f2937">reach: negotiated</text>
<line x1="180" y1="301" x2="205" y2="301" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="355" y1="301" x2="380" y2="301" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="530" y1="301" x2="555" y2="301" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<line x1="705" y1="301" x2="730" y2="301" stroke="#334155" stroke-width="1.5" marker-end="url(#ah)" />
<text x="455" y="362" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">material flow, left to right</text>
<rect x="30" y="378" width="850" height="40" rx="8" fill="#ffffff" stroke="#94a3b8" stroke-dasharray="4 3" />
<text x="455" y="403" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#374151">Autonomy reach falls with each tier away from the focal firm; beyond Tier 1 the loop works through signals, standards, and partner agents</text>
<text x="450" y="440" text-anchor="middle" font-family="Arial, Helvetica, sans-serif" font-size="11" fill="#6b7280">Logical reference model; physical deployment varies by vendor and platform</text>
</svg>

**Mapping to MAPE-K**

| MAPE-K Element | Supply Chain Component | Examples |
| --- | --- | --- |
| Monitor | Sensing layer | Event streams, EDI/API feeds, IoT, carrier tracking, external risk feeds |
| Analyze | Understanding layer | Anomaly detection, impact propagation, root-cause analysis |
| Plan | Decision layer | Optimization, simulation, policy rules, ranked playbooks |
| Execute | Orchestration layer | Workflow engines, API/EDI calls, agent actions |
| Knowledge | Twin and knowledge graph | Network topology, item and supplier master data, policies, historical outcomes |

### Sensing and Data Foundation

Self-healing depends on timely, trusted signals. Latency and quality of signals bound the quality of everything downstream.

| Signal Class | Examples | Typical Sources |
| --- | --- | --- |
| Transactional | Orders, acknowledgements, ASNs, invoices, goods receipts | ERP, EDI/API, supplier portals |
| Operational | Production status, yield, downtime, inventory positions | MES, WMS, plant systems |
| Logistics | Shipment milestones, ETAs, port and border conditions | TMS, carrier APIs, visibility providers |
| Physical | Temperature, shock, location, equipment condition | IoT sensors, telematics |
| Traceability | Product movement and transformation events | Event repositories using GS1 EPCIS |
| External risk | Weather, geopolitical events, sanctions, supplier financial health, cyber incidents | Risk-intelligence providers, news, public registries |
| Partner declarations | Capacity changes, planned outages, force majeure notices | Supplier portals, direct messages |

**Design requirements**

- **Event-driven integration.** Use message brokers or streaming platforms so that state changes are published as events, with a common envelope such as CloudEvents and documented schemas (AsyncAPI for event interfaces, OpenAPI for request/response APIs).
- **Canonical data model.** Map partner formats (EDIFACT, X12, API, file upload) to one internal model so decision logic is written once.
- **Entity resolution.** Resolve suppliers, sites, and parts across identifiers (internal IDs, GS1 identifiers such as GTIN and GLN, legal entity identifiers). Wrong identity resolution is a common cause of misdiagnosis.
- **Data quality monitoring.** Track completeness, timeliness, and accuracy per feed, and give each signal a confidence score that decisions can use.
- **Latency budgets.** Define maximum signal age by decision type (for example, minutes for port closures, a day for supplier financial indicators).
- **Provenance and lineage.** Keep an auditable record of which data informed each decision.

**Decision-relevant signal confidence**

A decision engine should combine multiple weak signals rather than trust a single one. For independent evidence sources with likelihood ratios $LR_k$, the posterior odds of a disruption are:

$$\text{Odds}_{post} = \text{Odds}_{prior} \cdot \prod_{k} LR_k$$

**[Inference: independence between sources rarely holds exactly. Correlated sources, such as several outlets repeating one report, lead to overconfidence.]**

### Digital Twin and Multi-Tier Knowledge Graph

A **digital twin** of the supply chain is a continuously updated model of network structure, state, and behavior that supports what-if simulation. A **knowledge graph** is its structural core, where nodes are entities (suppliers, sites, parts, lanes, plants) and edges are relationships (supplies, ships-to, depends-on, substitutes-for).

| Graph Element | Examples | Key Attributes |
| --- | --- | --- |
| Node: supplier site | Tier 2 foundry | Location, capacity, certifications, health score |
| Node: part or material | Casting P-100 | Criticality, substitutes, lead time, bill-of-material links |
| Node: facility | Assembly plant | Consumption rate, inventory position |
| Edge: supplies | Foundry to Tier 1 machining | Share of volume, lead time, lane |
| Edge: substitute | P-100 to P-100B | Qualification status, performance difference |
| Edge: depends-on | Product to bill-of-material components | Quantity per unit |

**Why a graph helps:** disruption impact is a *path* problem. An event at a Tier 3 smelter affects every part, plant, and customer order reachable by supply edges. Traversal answers "what is exposed, how fast, and how severely."

**Multi-tier visibility gap.** Sub-tier relationships are often unknown or only partly disclosed. The twin should therefore represent *uncertainty*:

- Mark edges as declared, inferred, or unknown, with confidence.
- Use probabilistic inference (for example, from trade, certification, or shipment data) to estimate hidden dependencies, and label those edges as inferred.
- Prioritize disclosure campaigns toward nodes with high criticality and low visibility.

**Simulation uses**

- **What-if analysis** before executing an action (will rerouting create a downstream bottleneck?).
- **Stress testing** of the network against hypothetical outages (disruption "game days").
- **Policy evaluation** to test new autonomy rules against historical or synthetic event sequences before production use.

### Detection and Diagnosis

**Detection methods**

| Method | Detects | Notes |
| --- | --- | --- |
| Threshold rules | Known failure conditions (shipment delayed beyond a limit) | Simple, transparent, brittle |
| Statistical process control (EWMA, CUSUM) | Gradual shifts in lead time, yield, or fill rate | Good for slow drifts |
| Forecast residuals | Demand or supply departing from forecast | Needs a calibrated baseline |
| Machine-learning anomaly detection | Complex multivariate anomalies | Needs monitoring for model drift and false positives |
| Graph-based risk propagation | Indirect exposure from sub-tier events | Needs a good graph |
| Text and event extraction | Disruption news and supplier messages | Treat external text as untrusted input |

**CUSUM for lead-time drift.** For observations $x_t$, a target mean $\mu_0$, and an allowance $k$, the one-sided upper CUSUM statistic is:

$$S_t = \max\left(0,\; S_{t-1} + (x_t - \mu_0 - k)\right)$$

An alarm is raised when $S_t > h$. The parameters $k$ and $h$ trade detection speed against false alarms.

**Example**

```python
def cusum_alarm(xs, target, k, h):
    s = 0.0
    for t, x in enumerate(xs, start=1):
        s = max(0.0, s + (x - target - k))
        flag = " ALARM" if s > h else ""
        print(f"t={t} S={s:.1f}{flag}")
        if flag:
            return t
    return None

# Observed supplier lead times in days; target mean 10 days
cusum_alarm([10, 10, 11, 10, 12, 13, 13, 14], target=10, k=0.5, h=3)
```

**Output**



```
t=1 S=0.0
t=2 S=0.0
t=3 S=0.5
t=4 S=0.0
t=5 S=1.5
t=6 S=4.0 ALARM
```

The alarm fires at the sixth observation, before any single lead time looks extreme in isolation. A static rule such as "alert above 14 days" would not have fired within this series.

**Diagnosis**

Diagnosis answers three questions: *what happened*, *what is exposed*, and *how long until it hurts*.

1. **Classify the event** (supplier outage, logistics delay, quality hold, demand surge, policy change, cyber incident).
2. **Traverse the graph** from the affected node to all dependent parts, plants, and orders.
3. **Quantify exposure** using the resilience measures defined later in this section's math (time to survive, time to recover, revenue at risk).
4. **Estimate duration and uncertainty.** Use supplier declarations, historical analogs, and external data, and carry a range rather than a single number.
5. **Rank by urgency** so the loop acts first where the time to survive is shortest.

### Decision Engine

**Decision methods**

| Method | Strength | Weakness | Typical Use |
| --- | --- | --- | --- |
| Rules and playbooks | Transparent, easy to audit | Brittle, does not generalize | Known recurring exceptions |
| Mathematical optimization (LP, MIP, stochastic) | Optimal under stated model, handles constraints | Needs accurate model and data | Allocation, sourcing, routing |
| Simulation | Tests policies under uncertainty | Computationally heavy | Policy and playbook validation |
| Reinforcement learning | Learns policies in complex environments | Needs a faithful simulator, hard to certify | Dynamic replenishment, dispatch [Inference: production maturity varies by use case] |
| LLM-based agents | Flexible language and tool handling, can read unstructured messages | Hallucination, prompt-injection risk, limited guarantees | Triage, drafting, orchestration under tight tool permissions |
| Hybrid | Combines methods | More integration work | Most practical deployments |

A common pattern is **LLM or rules for interpretation and orchestration, optimization for the numerical decision, and guardrails for execution**. Numerical allocation decisions should come from a solver or a validated model rather than from free-form text generation.

**Optimization formulation for a shortage**

Let $D$ be demand over the disruption horizon, $I_0$ available inventory plus committed inbound, $x_a$ the quantity obtained from recovery action $a$, $q_a$ its deliverable capacity within the horizon, $c_a$ its unit premium, and $u$ the unmet demand penalized at $\pi$ per unit:

$$\min_{x,u} \;\; \sum_{a \in A} c_a x_a + \pi u$$



$$\text{s.t.} \quad u \ge D - I_0 - \sum_{a \in A} x_a, \qquad 0 \le x_a \le q_a, \qquad u \ge 0$$

Timing constraints (lead time of action $a$ must not exceed the time to survive, or a stockout interval is accepted and penalized) are added in a full model. For this single-resource structure the greedy rule "fill from the lowest unit premium first" gives the optimum when $\pi$ exceeds every $c_a$.

**Healing playbooks**

| Disruption | Candidate Actions | Preconditions |
| --- | --- | --- |
| Supplier capacity loss | Re-allocate volume among approved suppliers, expedite remaining orders, buy spot | Qualified alternates, capacity confirmed |
| Late inbound shipment | Re-route, switch mode, re-sequence production, re-allocate stock from other sites | Carrier options, inventory visibility |
| Quality hold | Quarantine lot, trigger replacement order, adjust production schedule | Traceability, replacement stock |
| Demand surge | Re-allocate inventory, reprioritize orders, release safety stock, adjust replenishment parameters | Allocation policy |
| Port or lane closure | Re-route via alternate lanes, change Incoterms or mode within contract | Alternate lane contracts |
| Single-source failure | Activate approved substitute part, engineering change fast-track (human-led) | Substitute qualified |
| Cyber or system outage at a partner | Switch to fallback channel (portal, file upload), freeze automated transactions to that partner | Fallback channel agreed |
| Regulatory or sanctions event | Block affected counterparties, source from compliant alternates | Compliance policy in code |

**Dynamic parameter re-tuning (self-optimizing inventory).** A reorder point under demand and lead-time variability is:

$$ROP = \bar{d}\,\bar{L} + z\,\sigma_{dL}, \qquad \sigma_{dL} = \sqrt{\bar{L}\,\sigma_d^{2} + \bar{d}^{\,2}\,\sigma_L^{2}}$$

where $\bar{d}$ is mean daily demand, $\sigma_d$ its standard deviation, $\bar{L}$ mean lead time in days, $\sigma_L$ its standard deviation, and $z$ the service-level factor.

**Example.** With $\bar{d}=100$, $\sigma_d=20$, $\bar{L}=10$, $\sigma_L=2$, and $z=1.65$ (about 95% cycle service level under normality):

$$\sigma_{dL} = \sqrt{10\cdot 400 + 10000\cdot 4} = \sqrt{44000} \approx 209.8, \qquad ROP \approx 1000 + 1.65 \cdot 209.8 \approx 1346$$

If a CUSUM alarm confirms lead time has shifted to $\bar{L}=14$ with $\sigma_L=3$:

$$\sigma_{dL} = \sqrt{14\cdot 400 + 10000\cdot 9} = \sqrt{95600} \approx 309.2, \qquad ROP \approx 1400 + 1.65\cdot 309.2 \approx 1910$$

The system raises the reorder point by roughly 564 units automatically. A guardrail should cap such automatic parameter changes (for example, a maximum percentage change per cycle with human review above it), because working-capital effects accumulate.

### Self-Healing Patterns

Several patterns from software reliability engineering translate to supply chains.

| Pattern | Software Origin | Supply Chain Equivalent |
| --- | --- | --- |
| Redundancy | Replicated services | Dual or multi-sourcing, qualified alternates |
| Failover | Automatic switch to standby | Pre-agreed activation of backup supplier or lane |
| Circuit breaker | Stop calling a failing dependency | Suspend orders to a failing supplier, route to alternates, and re-test periodically |
| Bulkhead | Isolate failures to a compartment | Regional or product-line isolation so one failure does not spread |
| Graceful degradation | Reduced service instead of outage | Allocate scarce parts to highest-margin or highest-priority products |
| Retry with backoff | Repeat failed calls with delays | Re-issue orders or re-poll partner status at intervals, avoiding duplicate commitments |
| Health checks | Heartbeat monitoring | Supplier health scores, shipment status checks |
| Idempotency | Safe repeated operations | Order change messages that do not create duplicate orders |
| Chaos engineering | Controlled fault injection | Disruption game days and simulated supplier outages in the twin |
| Rollback | Revert a bad deployment | Cancel or reverse a reversible commitment inside its cancellation window |

**Reversibility matters.** An action that can be cancelled at low cost (a capacity reservation with a refundable deposit) can run at higher autonomy than an irreversible one (a long-term volume commitment).

### Execution and Guardrails

**Autonomy envelope.** An action is auto-executed only if it satisfies all defined conditions:

| Dimension | Example Condition |
| --- | --- |
| Policy | Action type is on the approved list, counterparties are qualified, no sanctions or compliance flags |
| Financial | Cost and exposure are below the autonomy budget for this decision type |
| Confidence | Model confidence is at or above a calibrated threshold |
| Reversibility | Action is reversible, or its blast radius is limited |
| Novelty | Event pattern resembles those the system has handled and validated |
| Data quality | Required signals are fresh and complete |
| Safety and quality | No product-safety, regulatory, or quality-system impact |

```mermaid
flowchart TD
    A["Proposed Action"] --> B{"Within policy and qualified counterparties?"}
    B -->|No| H["Escalate to human"]
    B -->|Yes| C{"Confidence at or above threshold?"}
    C -->|No| H
    C -->|Yes| D{"Cost and exposure within autonomy budget?"}
    D -->|No| E["Execute no-regret portion, request approval for the rest"]
    D -->|Yes| F{"Reversible or low blast radius?"}
    F -->|No| H
    F -->|Yes| G["Simulate in twin, execute, log, monitor"]
    G --> I["Verify outcome and roll back if needed"]
    E --> I
    H --> J["Human decision recorded as feedback"]
    J --> I
    I --> K["Update models, thresholds, and playbooks"]
```

**Guardrail controls**

- **Simulation gate.** Test the proposed action in the twin before execution when the blast radius is significant.
- **No-regret actions first.** Execute low-cost, reversible steps (reserve capacity, request quotes) immediately, and defer irreversible ones to approval.
- **Rate limits and circuit breakers on the automation itself.** Cap the number or value of automated orders per period, and halt the agent when behavior departs from expected patterns.
- **Idempotent, signed actions.** Every outbound action carries a unique key so retries do not duplicate commitments.
- **Least-privilege access.** Agents receive only the tools and data scopes needed for their decision class.
- **Kill switch and manual override.** Humans can pause any autonomous loop immediately, with a defined fallback to manual operation.
- **Full audit trail.** Record inputs, model versions, rationale, action, approver (if any), and outcome.
- **Approval workflow with time limits.** If an approval request is not answered within a set interval, escalate rather than silently proceed or silently stall.

### Multi-Agent Coordination Across Tiers

A single central controller does not fit a network of independent firms. A more realistic model is **multiple agents**, each representing a node or function, that coordinate under shared protocols.

| Agent Type | Responsibility | Autonomy Boundary |
| --- | --- | --- |
| Plant agent | Production scheduling, material availability | Inside focal firm |
| Sourcing agent | Supplier selection, order placement, expediting | Policy and budget limits |
| Logistics agent | Mode and route selection, carrier booking | Contracted carriers |
| Inventory agent | Allocation across sites, parameter tuning | Within allocation policy |
| Risk agent | Monitoring, impact assessment | Advisory plus triggering |
| Supplier-side agent | Represents a supplier's capacity and commitments | Supplier's own policy |
| Orchestrator | Sequences multi-step recoveries, escalates | Governed by autonomy envelope |

**Negotiation protocols.** The **Contract Net Protocol** is a classic coordination pattern. A manager agent announces a task (for example, 3,750 units of P-100 within 6 days), capable agents submit bids (price, lead time, capacity), and the manager awards the contract. Other mechanisms include auctions and bilateral negotiation. Supplier-side agents may be vendor-hosted or run by a neutral platform.

**Interoperability.** Emerging agent-communication and tool-access protocols (for example, Model Context Protocol for tool and data access and Agent2Agent for inter-agent messaging) aim to standardize how agents discover capabilities and exchange messages. **[Unverified: specification versions, governance, and adoption status change quickly, so verify current documentation before relying on them.]**

**Cross-tier considerations**

- **Authority.** The focal firm can instruct Tier 1 within contract terms, and reaches Tier 2+ through flow-down clauses and Tier 1 cooperation.
- **Confidentiality.** Suppliers hesitate to share capacities, costs, and sub-tier identities. Mitigations include aggregation, tiered visibility, neutral platforms, and privacy-preserving techniques (federated learning, secure multi-party computation, differential privacy, clean-team rules). Practicality and performance vary by technique and use case, and legal review is needed for data sharing among competitors.
- **Incentive alignment.** Partners adopt agent-based interfaces only if the economics work. Low-maturity suppliers need a low-tech track (portal or file upload) so they are not excluded.
- **Contract automation.** Pre-agreed terms (capacity reservation fees, surge pricing formulas, allocation rules) let agents commit within bounds. Programmable contracts or smart-contract mechanisms may help, but a shared database with access controls is often sufficient **[Inference: depends on trust model and governance]**.

**Herding and amplification risks.** If many buyers' agents react to the same disruption by grabbing the same alternate capacity at the same moment, they can create or worsen scarcity. Reactive replenishment can also amplify demand variability upstream. For an order-up-to policy with a $p$-period moving-average demand forecast and lead time $L$, a known result shows the order variance ratio is bounded below by:

$$\frac{\text{Var}(q)}{\text{Var}(D)} \ge 1 + \frac{2L}{p} + \frac{2L^{2}}{p^{2}}$$

For $L=2$ and $p=5$ the bound is $1 + 0.8 + 0.32 = 2.12$. For $p=10$ it falls to $1 + 0.4 + 0.08 = 1.48$. The result holds under its stated modeling assumptions, so real behavior varies. The practical lesson is to smooth reactions (longer averaging windows, damping, order batching limits, randomized timing, shared demand signals) so a fleet of fast agents does not oscillate.

### Resilience Mathematics

**Time to survive (TTS).** The duration the network can match demand after a node fails, with no recovery action:

$$TTS = \frac{I + B}{d}$$

where $I$ is on-hand inventory, $B$ is inbound supply that will arrive, and $d$ is the demand or consumption rate per day.

**Time to recover (TTR).** The time for the failed node to return to normal operation (an estimate with uncertainty).

**Exposure.** For a node whose recovery exceeds survival, the uncovered period is $\max(0,\, TTR - TTS)$. With a margin-at-risk rate $m$ per day, a simple exposure estimate is:

$$\text{Exposure} = m \cdot \max(0,\, TTR - TTS)$$

**Example (illustrative).** For $TTS = 8$ days, $TTR = 21$ days, and $m = \$60{,}000$ per day, the uncovered period is $13$ days and the exposure is $13 \times \$60{,}000 = \$780{,}000$. Autonomous healing aims to reduce the uncovered period through alternate supply, which lowers the effective exposure at the cost of the recovery premium.

**Probabilistic version.** Treat $TTR$ as a random variable and compute expected exposure:

$$E[\text{Exposure}] = m \cdot E\left[\max(0,\, TTR - TTS)\right]$$

**Decision latency decomposition.** The end-to-end healing time is:

$$T_{heal} = T_{detect} + T_{diagnose} + T_{decide} + T_{act} + T_{effect}$$

Autonomy shrinks the first four terms, which are mostly computation and coordination delays. $T_{effect}$ is the physical lead time of the corrective action and is largely fixed. The condition for avoiding a stockout is $T_{heal} \le TTS$, so autonomy has the most value where $TTS$ is short relative to the human decision cycle.

**Value of speed.** If each day of delay in acting reduces the amount of recovery capacity available by a fraction (because alternates fill up), the cost of a slow decision grows. For a competitive scramble where alternate capacity is allocated first-come, first-served **[Inference: an assumption about market behavior]**, faster detection and decision increase the achievable share of scarce capacity.

### Implementation Example: Shortage Recovery with Guardrails

The sketch below evaluates a shortage, selects qualified recovery options by lowest premium, and applies a cumulative autonomy budget. It is deliberately simplified. It ignores timing details beyond a lead-time-versus-TTS check and assumes the inbound quantity arrives inside the survival window.

**Example**

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Option:
    name: str
    unit_premium: float   # extra cost per unit versus baseline
    lead_days: int
    cap_per_day: int
    qualified: bool

def plan(on_hand, inbound, daily_use, horizon, options, budget):
    tts = (on_hand + inbound) / daily_use
    gap = max(daily_use * horizon - (on_hand + inbound), 0)
    print(f"TTS = {tts:.1f} days; horizon = {horizon} days; gap = {gap} units")
    spent = 0.0
    feasible = [o for o in options if o.qualified and o.lead_days <= tts]
    for o in sorted(feasible, key=lambda o: o.unit_premium):
        if gap <= 0:
            break
        deliverable = o.cap_per_day * max(horizon - o.lead_days, 0)
        qty = min(deliverable, gap)
        cost = qty * o.unit_premium
        spent += cost
        within = spent <= budget
        status = "AUTO    " if within else "APPROVAL"
        note = "" if within else f" > budget {budget:,.2f}"
        print(f"{status} {o.name}: {qty} units @ {o.unit_premium:.2f} "
              f"= {cost:,.2f} (cumulative {spent:,.2f}{note})")
        gap -= qty
    print(f"Residual gap = {gap} units")

options = [
    Option("Alt-Supplier-A",    4.0,  6, 250, True),
    Option("Spot-Broker-B",     9.0,  3, 150, True),
    Option("Region-Supplier-C", 2.5, 10, 400, False),  # not qualified
]

plan(on_hand=2400, inbound=800, daily_use=400, horizon=21,
     options=options, budget=20000)
```

**Output**



```
TTS = 8.0 days; horizon = 21 days; gap = 5200 units
AUTO     Alt-Supplier-A: 3750 units @ 4.00 = 15,000.00 (cumulative 15,000.00)
APPROVAL Spot-Broker-B: 1450 units @ 9.00 = 13,050.00 (cumulative 28,050.00 > budget 20,000.00)
Residual gap = 0
```

Option C is excluded because it is not qualified (and its 10-day lead time exceeds the 8-day time to survive). The first allocation fits inside the autonomy budget and runs automatically. The second would take cumulative spend to $28,050, so it is held for human approval. A production implementation would add per-day inventory simulation, stochastic lead times and capacities, partial-shipment handling, contract minimums, and rollback logic.

### Trust, Security, and Safety

| Risk | Description | Mitigation |
| --- | --- | --- |
| Prompt injection and untrusted text | Supplier emails, portal fields, or web content may contain instructions aimed at an LLM agent | Treat external text as data, never as instructions. Separate interpretation from tool execution, enforce structured outputs, and restrict tool permissions |
| Adversarial or spoofed signals | False disruption signals or fake supplier messages trigger harmful actions | Authenticate sources, cross-validate with independent signals, require higher confidence for high-impact actions |
| Payment and order fraud | Compromised credentials or manipulated bank details | Strong identity, dual control for payment-detail changes, anomaly checks |
| Model drift | Models degrade as conditions change | Monitoring, retraining triggers, champion-challenger evaluation |
| Hallucination | A generative model invents quantities, parts, or terms | Ground in system-of-record data, validate outputs against schemas and constraints |
| Excessive agency | An agent receives broader permissions than needed | Least privilege, scoped credentials, per-action limits |
| Cascading automation errors | A faulty rule or model triggers many wrong actions quickly | Rate limits, circuit breakers on automation, staged rollout |
| Data leakage | Confidential supplier or customer information shared too widely | Data classification, access controls, aggregation, contractual limits |
| Software supply chain risk | Compromised components in the automation stack | SBOMs, dependency scanning, vendor assessment |
| Opacity | Decisions cannot be explained to partners or auditors | Decision logs, rationale capture, explainable models where feasible |

### Governance and Accountability

- **Named accountability.** Every autonomous decision class has a human owner accountable for outcomes and for the autonomy envelope.
- **Autonomy change control.** Raising a decision class's autonomy level goes through a documented review with simulation evidence and a staged rollout (shadow mode, then limited scope, then wider scope).
- **Shadow mode.** The system makes recommendations that are compared to human decisions without executing, building evidence before any autonomy is granted.
- **Human override tracking.** Overrides are captured with reasons and used to improve models and rules.
- **Regulatory awareness.** Regulation of automated decision-making and AI systems, along with supply chain due-diligence and data-protection rules, varies by jurisdiction and is evolving. Verify current obligations and timelines for each region, and involve legal and compliance early.
- **Workforce roles.** Planners shift from executing exceptions toward policy design, exception handling, supplier relationships, and model oversight, and this shift needs training and change management.
- **Partner transparency.** Tell suppliers when automated agents interact with them, and agree on escalation paths to named people.

### Metrics

| Category | Metric | Definition | Direction |
| --- | --- | --- | --- |
| Speed | Mean time to detect | Event occurrence to alert | Down |
| Speed | Mean time to decide and act | Alert to executed or approved action | Down |
| Autonomy | Touchless resolution rate | Exceptions resolved without human touch divided by all exceptions | Up, within safe bounds |
| Autonomy | Override rate | Share of autonomous recommendations changed by humans | Watch for both extremes |
| Quality | Decision quality | Outcome of autonomous decisions compared to a baseline or human decisions | Up |
| Quality | False-positive and false-negative alert rates | Incorrect alarms and missed events | Down |
| Resilience | TTS coverage | Share of critical parts with TTS above their estimated TTR | Up |
| Resilience | Recovery cost ratio | Recovery premium divided by avoided exposure | Down, while still protecting service |
| Service | Service level during disruption | Fill rate or on-time delivery during events | Up |
| Cost | Expedite and premium freight spend | Spend attributable to disruptions | Down |
| Visibility | Critical-node visibility | Share of critical sub-tier nodes mapped with verified identity | Up |
| Safety | Guardrail breach and rollback count | Actions blocked, escalated, or reversed | Monitor trend |
| Stability | Order variance amplification | Ratio of order variance to demand variance | Down |

Metrics are learning signals. If they are tied directly to individual incentives, they can be gamed.

### Maturity Roadmap [Inference: composite model, not a formal standard]

| Stage | Name | Characteristics | Typical Next Step |
| --- | --- | --- | --- |
| 1 | Visible | Event data and dashboards, manual response | Standardize data model, add alerting |
| 2 | Predictive | Detection and impact analysis, recommended actions | Build playbooks and shadow-mode decisions |
| 3 | Assisted automation | Pre-approved actions execute within guardrails for routine events | Expand scope, add simulation gate |
| 4 | Coordinated autonomy | Multi-agent coordination with key partners, dynamic parameter tuning | Extend to sub-tier signals and negotiated actions |
| 5 | Adaptive network | Policy and models evolve from measured outcomes, network-level resilience optimization | Continuous improvement of policy and incentives |

### Worked Example

**Scenario (hypothetical).** An automotive OEM relies on casting P-100, made by a Tier 2 foundry, machined by a Tier 1 supplier, and delivered to the OEM's assembly plant. The plant consumes 400 units per day and holds 2,400 on hand plus 800 inbound due in 3 days. The Tier 2 foundry halts production after a plant incident, and the estimated outage is 21 days. Margin at risk is assumed at $60,000 per day. All figures are illustrative.

```mermaid
sequenceDiagram
    participant T2 as Tier 2 Foundry
    participant T1 as Tier 1 Supplier
    participant SN as Sensing Layer
    participant TW as Twin and Decision Engine
    participant AG as Sourcing Agent
    participant HP as Human Planner
    participant ALT as Alternate Suppliers
    T2-->>T1: Outage notice, production halted
    T1-->>SN: Event: capacity loss and shipment delay
    SN->>TW: Normalized disruption event
    TW->>TW: Traverse graph, compute TTS and gap
    TW->>AG: Ranked playbook: reserve alternate capacity
    AG->>ALT: Capacity request within autonomy budget
    ALT-->>AG: Confirm quantity and lead time
    AG->>HP: Request approval for spot purchase above budget
    HP-->>AG: Approve
    AG->>ALT: Place spot order
    AG->>TW: Log outcome for learning
```

**Steps**

1. **Sense.** The Tier 1 supplier posts an outage and capacity-loss notice through its integration channel. The sensing layer normalizes it into a canonical event and cross-checks it against an external incident feed for the foundry's location.
2. **Understand.** The graph traversal finds that P-100 is the exposed critical part at this plant (other exposed parts have time to survive well above the outage estimate, so no action is triggered for them). TTS is $(2400 + 800)/400 = 8$ days. With a 21-day outage horizon, demand is 8,400 units and the gap is $8400 - 3200 = 5200$ units. The uncovered period is $21 - 8 = 13$ days, which implies exposure of about $780,000 if nothing is done.
3. **Decide.** The engine filters to qualified options whose lead time is within the TTS. It excludes Region-Supplier-C (not qualified, and lead time 10 days exceeds TTS) and ranks the remaining options by premium. The plan is 3,750 units from Alt-Supplier-A at $4.00 per unit and 1,450 units from Spot-Broker-B at $9.00 per unit, for a total premium of $28,050.
4. **Act under guardrails.** The Alt-Supplier-A reservation ($15,000) is inside the $20,000 autonomy budget and is reversible within a cancellation window, so the sourcing agent executes it. The spot purchase would push cumulative spend to $28,050, so it goes to a human planner with the rationale, the TTS computation, and the alternatives.
5. **Approve and execute.** The planner approves within the same shift. The agent places the spot order.
6. **Verify.** Shipment confirmations are monitored against the plan. Alt-Supplier-A's first delivery is due on day 6 and the spot order's on day 3, both before the day-8 stockout point, so the plan has margin.
7. **Learn.** The system records actual lead times, premiums, and the approval decision. Alt-Supplier-A's reliability score is updated. The Architecture and Risk teams are alerted that this part is effectively single-sourced at Tier 2, which prompts a human-led supplier development decision for the strategic horizon.

**Outcome summary (illustrative).** The recovery premium of $28,050 is about 3.6\% of the $780,000 estimated exposure. The key time-sensitive step (capacity reservation) ran without waiting for a human. The decision that exceeded the budget stayed with a person.

**Conclusion of the example.** Autonomy reduced detection-to-action time for the reversible step and preserved human control over the higher-cost commitment. The loop also produced a strategic insight (sub-tier single-source exposure) that only a human can resolve through supplier development or redesign.

### Risks and Anti-patterns

| Risk or Anti-pattern | Early Indicator | Mitigation |
| --- | --- | --- |
| Automating a broken process | Frequent overrides, unstable outcomes | Fix process and data first, then automate |
| Poor data quality drives bad actions | Rising false alarms and rollbacks | Data quality gates, confidence scoring, shadow mode |
| Over-broad autonomy | High-impact irreversible actions run unattended | Autonomy envelope by decision class, reversibility checks |
| Herding and oscillation | Order variance amplifies, competing agents chase the same capacity | Damping, randomized timing, shared signals, rate limits |
| Single-vendor lock-in for the decision layer | Proprietary models and formats | Open standards, exportable decision logs, abstraction at interfaces |
| LLM agents with excessive tool access | Agent can place orders or change data without limits | Least privilege, structured actions, approval for high-impact tools |
| Ignoring sub-tier visibility | Healing covers only Tier 1 | Sub-tier mapping, flow-down clauses, neutral standards |
| Opaque decisions | Partners and auditors cannot understand actions | Decision logs, rationale capture, partner communication |
| Alert and automation fatigue | Humans ignore escalations | Prioritization, escalation tuning, consolidated notifications |
| No fallback to manual | Outage of the automation platform stops operations | Documented manual mode, regular drills |
| Neglecting partner economics | Suppliers resist agent-based interfaces | Incentives, low-tech tracks, shared benefits |
| Skipping validation | Policies go live without simulation | Twin-based testing, staged rollout, disruption game days |
| Strategy delegated to automation | Structural issues repeatedly patched by tactical fixes | Route recurring patterns to human strategic review |

### Practitioner Checklist

- [ ] Decision classes inventoried with a target autonomy level for each
- [ ] Event-driven data foundation with a canonical model and entity resolution
- [ ] Signal quality, freshness, and confidence tracked per feed
- [ ] Multi-tier graph or digital twin with declared and inferred edges marked
- [ ] Detection methods chosen per signal class (rules, CUSUM, ML, graph propagation)
- [ ] TTS and TTR estimates maintained for critical parts and nodes
- [ ] Playbooks defined with preconditions, costs, and reversibility
- [ ] Optimization or validated models used for numerical decisions
- [ ] Autonomy envelope (policy, cost, confidence, reversibility, novelty) defined and coded
- [ ] Simulation gate, rate limits, kill switch, and rollback implemented
- [ ] Agent permissions scoped to least privilege, external text treated as untrusted
- [ ] Partner interfaces include low-tech fallback tracks and agreed escalation contacts
- [ ] Shadow mode completed before raising autonomy for each decision class
- [ ] Audit trail captures inputs, model version, rationale, action, and outcome
- [ ] Metrics baselined for speed, autonomy, quality, resilience, and stability
- [ ] Regulatory and data-sharing review completed for each jurisdiction and partner group
- [ ] Disruption game days scheduled and results fed back into playbooks

**Conclusion**

Autonomous and self-healing supply chains apply a closed sense, understand, decide, act, and learn loop to the operational layer of a tiered network, using the structure of autonomic computing and the guardrail ideas of reliability engineering. The approach works best where signals are timely, actions are reversible, and decisions repeat often. It is limited by physical lead times, incomplete sub-tier visibility, and the contract boundaries beyond which the focal firm cannot command action. Successful designs combine an event-driven data foundation, a multi-tier knowledge graph, validated optimization and detection methods, tightly scoped agents, and an explicit autonomy envelope with auditability and human override. They raise autonomy per decision class only after shadow-mode evidence, and they damp reactions so that many fast agents do not destabilize the network. Technologies, standards, regulations, and vendor claims in this area change rapidly, so verify current specifications, validate heuristics and models on local data, and review the governance model regularly.

**Related Topics**

- Digital twins and what-if simulation for supply networks
- Multi-agent systems and negotiation protocols
- Agent interoperability protocols and tool-access standards
- Decision intelligence and stochastic optimization
- Anomaly detection and statistical process control
- Supply chain risk modeling (time to survive, time to recover, risk exposure)
- Bullwhip effect and replenishment stability
- Privacy-preserving data sharing (federated learning, secure multi-party computation)
- AI governance, model risk management, and accountability for automated decisions
- Resilience engineering and chaos testing for supply networks
- Autonomic computing and the MAPE-K reference model
- Knowledge graphs for multi-tier supplier mapping