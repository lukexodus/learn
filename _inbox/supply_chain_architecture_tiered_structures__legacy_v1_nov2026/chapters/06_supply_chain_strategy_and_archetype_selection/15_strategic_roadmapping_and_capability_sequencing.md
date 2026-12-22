## Strategic Roadmapping and Capability Sequencing


### Scope and Definitions

**Strategic roadmapping** is the structured process of translating a supply chain strategy (a chosen archetype, service promise, and cost position) into a time-phased plan of initiatives, investments, and organizational changes. **Capability sequencing** is the ordering of those initiatives so that each builds on prerequisites already in place, so that scarce funding, talent, and management attention are spent where they unlock the most value earliest.

Key terms used throughout:

- **Supply chain archetype:** a coherent configuration of network structure, sourcing model, inventory posture, planning approach, and service model. Common archetypes include efficient (cost-led, stable demand), responsive (speed- and flexibility-led), agile (responsive plus supply-side flexibility), resilient (redundancy-led), and hybrid or segmented configurations in which different product-market segments follow different archetypes.
- **Capability:** the organizational ability to repeatedly perform an activity to a defined standard. A capability combines people, process, technology, data, governance, and (in tiered networks) partner relationships. Examples: multi-tier visibility, statistical demand forecasting, dual-source qualification, S&OP governance.
- **Initiative:** a bounded project or program that builds, upgrades, or deploys a capability.
- **Roadmap:** the time-phased, dependency-aware plan of initiatives, with owners, budgets, milestones, and measurable outcomes.
- **Target state versus current state:** the **gap** between the capability level the chosen archetype requires and the level the organization has today drives the roadmap.

**Key Points**

- A roadmap is a *sequencing and trade-off* artifact. Its value lies in explaining what is done first, what is deferred, and why.
- Sequencing is constrained by **dependencies** (data before analytics, process before automation), **absorptive capacity** (change load the organization can handle), and **funding cadence**.
- Strategy-to-roadmap traceability matters: every initiative should map to a strategic objective, and every objective to measurable outcomes.
- Roadmaps are living documents. They should be re-baselined on a fixed cadence and when assumptions change materially.

---

### Where Roadmapping Fits in the Strategy Lifecycle

```mermaid
flowchart LR
    A["Strategic intent and market segmentation"] --> B["Archetype selection per segment"]
    B --> C["Target-state capability requirements"]
    C --> D["Current-state capability assessment"]
    D --> E["Gap analysis"]
    E --> F["Initiative portfolio"]
    F --> G["Dependency mapping and sequencing"]
    G --> H["Roadmap: waves, milestones, funding"]
    H --> I["Execution and governance"]
    I --> J["Benefit tracking and re-baselining"]
    J --> E
```

Upstream, segmentation and archetype choice define *what good looks like*. Downstream, the roadmap defines *how and in what order the organization gets there*. The feedback loop from benefit tracking into gap analysis keeps the plan aligned with reality.

---

### Inputs to a Roadmap

| Input | Content | Typical Source |
| --- | --- | --- |
| Strategic objectives | Service levels, cost targets, growth, sustainability, resilience goals | Corporate and supply chain strategy |
| Segment-archetype map | Which products, channels, or customers follow which archetype | Segmentation analysis |
| Capability model | Taxonomy of capabilities with maturity definitions | Maturity framework (internal or industry) |
| Current-state assessment | Scored capability levels, evidence, pain points | Interviews, process mining, data audits, benchmarks |
| Constraints | Budget envelope, headcount, regulatory limits, contractual lock-ins, IT landscape | Finance, IT, legal, procurement |
| Risks and external drivers | Demand shifts, regulatory change, supplier landscape, technology availability | Risk register, market intelligence |
| Prior initiatives | Flight and backlog programs, sunk investments, lessons learned | Portfolio management office |

---

### Capability Model and Maturity Assessment

#### Capability Domains

A capability model for supply chain strategy typically spans these domains:

| Domain | Example Capabilities |
| --- | --- |
| Strategy and governance | Segmentation, S&OP/IBP governance, performance management, decision rights |
| Planning | Demand sensing, statistical forecasting, supply planning, inventory optimization, scenario planning |
| Sourcing and supplier management | Category strategy, multi-tier mapping, supplier development, dual-source qualification, supplier risk monitoring |
| Manufacturing and operations | Flexible capacity, postponement, lean and quality systems, maintenance reliability |
| Logistics and fulfillment | Network design, transportation management, warehouse automation, order orchestration |
| Data and technology | Master data management, integration layer, control tower, analytics and machine-learning platforms |
| People and organization | Skills, operating model, change management, incentive alignment |
| Sustainability and compliance | Emissions measurement, traceability, trade compliance, due diligence |

#### Maturity Scale

A five-level scale is a widely used convention (exact labels vary by framework):

| Level | Name | Characteristics |
| --- | --- | --- |
| 1 | Ad hoc | Undocumented, person-dependent, reactive |
| 2 | Repeatable | Basic processes exist within functions, inconsistent across the enterprise |
| 3 | Defined | Standard end-to-end processes, common data, clear ownership |
| 4 | Managed | Quantitatively measured and controlled, proactive exception management |
| 5 | Optimized | Continuous improvement, predictive and prescriptive, adaptive to change |

Not every capability needs Level 5. The **target level depends on the archetype**: a responsive archetype may need Level 4 in demand sensing and order orchestration but only Level 3 in network cost optimization, while an efficient archetype may invert that.

#### Gap Computation

For capability $c$ with current level $L_c$ and archetype-required level $T_c$, the **gap** is

$$\Delta_c = \max\left(0,\; T_c - L_c\right)$$

A weighted **strategic gap score** that prioritizes capabilities by importance $w_c$ (for example, derived from the contribution to strategic objectives) is

$$G_c = w_c \cdot \Delta_c$$

Weights $w_c$ are judgment-based and should be calibrated with stakeholders. The resulting ranking is an input to prioritization, not a verdict.

---

### Initiative Portfolio Construction

#### Initiative Definition Template

Each initiative should be documented with:

- **Objective and linked capability** (what capability level it moves, from and to)
- **Scope and boundaries** (segments, regions, tiers, systems)
- **Prerequisites** (other initiatives, data, contracts, skills)
- **Cost** (capital, operating, one-time, run-rate)
- **Benefit hypothesis** (metric, baseline, target, mechanism, timing)
- **Risk** (delivery, adoption, dependency, external)
- **Owner and sponsor**
- **Duration and effort profile**

#### Benefit Categories

| Category | Example Metrics |
| --- | --- |
| Cost | Total landed cost, inventory carrying cost, expedite spend |
| Service | Perfect order rate, on-time-in-full, order cycle time |
| Working capital | Days of inventory, cash-to-cash cycle |
| Resilience | Time-to-survive versus time-to-recover gap, single-source share |
| Growth and agility | Time to launch a product, time to reconfigure the network |
| Sustainability and compliance | Emissions intensity, traceable spend share |

Benefit estimates are uncertain and often optimistic. [Inference] Applying a haircut or probability weighting to benefits, and tracking realized benefits against forecast, improves roadmap credibility over time.

---

### Dependency Analysis

Dependencies determine which sequences are feasible. Common dependency types:

| Dependency Type | Description | Example |
| --- | --- | --- |
| Hard (technical) | B cannot start or function without A | Demand forecast automation requires clean, integrated historical sales data |
| Soft (value) | B works without A but delivers much less value | Inventory optimization delivers more if lead-time data is accurate |
| Resource | A and B compete for the same scarce team or budget | Two ERP-dependent programs sharing one integration team |
| Governance | B requires decision rights or policy established by A | Multi-tier risk scoring requires an agreed risk appetite statement |
| External | B depends on partner, regulator, or market timing | Supplier qualification depends on a customer approval cycle |

#### Dependency Graph and Critical Path

Model initiatives as nodes and dependencies as directed edges. For an acyclic graph, the earliest start of initiative $i$ with predecessor set $P(i)$ and durations $d_j$ is

$$ES_i = \max_{j \in P(i)} \left(ES_j + d_j\right)$$

with $ES_i = 0$ for initiatives with no predecessors. The roadmap's **critical path** is the longest-duration chain through the graph. Delay on this path delays the whole program, so it deserves the most management attention and buffer.

```mermaid
flowchart TD
    A["Master data cleanup"] --> C["Integrated data platform"]
    B["S&OP governance redesign"] --> D["Integrated business planning"]
    C --> E["Statistical forecasting and demand sensing"]
    C --> F["Multi-tier supplier mapping"]
    E --> D
    F --> G["Supplier risk monitoring"]
    D --> H["Inventory optimization"]
    G --> I["Dual-source qualification program"]
    H --> J["Network and segment-based flexibility redesign"]
    I --> J
```

In this illustrative graph, data foundations (A, C) and governance (B) sit on the early path because nearly every downstream capability depends on them.

---

### Prioritization Methods

| Method | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Value versus effort matrix | Plot benefit against cost or complexity; favor high-value, low-effort | Simple, communicable | Ignores dependencies; effort estimates are rough |
| Weighted scoring model | Score initiatives against weighted criteria (strategic fit, benefit, risk, readiness) | Transparent, customizable | Weights are subjective; false precision |
| Net present value and return on investment | Discounted cash flow of costs and benefits | Financially rigorous | Hard to monetize resilience and optionality |
| WSJF (weighted shortest job first) | Rank by cost of delay divided by duration | Favors fast, high-delay-cost items | Requires credible cost-of-delay estimates |
| MoSCoW | Classify as must, should, could, won't | Quick scoping under constraints | Coarse; no ordering within classes |
| Real-options thinking | Treat early initiatives as options that create the right to scale or pivot | Values flexibility under uncertainty | Harder to quantify |
| Optimization model (portfolio selection) | Mathematical selection under budget and dependency constraints | Handles constraints systematically | Needs reliable input estimates |

#### Cost-of-Delay Ranking (WSJF-Style)

$$\text{Priority}_i = \frac{CoD_i}{d_i}$$

where $CoD_i$ is the cost of delay per unit time (value lost for each period the initiative is postponed) and $d_i$ is the duration. The ratio ranks initiatives that deliver more value per unit of schedule consumed. It assumes independence between initiatives, so apply it after resolving hard dependencies.

#### Portfolio Selection as an Optimization Problem

Let $x_i \in \{0,1\}$ indicate whether initiative $i$ is selected, $v_i$ its risk-adjusted value, $c_i$ its cost, and $B$ the budget. A basic formulation is

$$\max \sum_i v_i x_i \quad \text{s.t.} \quad \sum_i c_i x_i \le B,\quad x_j \ge x_i \ \ \forall\, (j \to i) \text{ with } j \in P(i)$$

The second constraint enforces that a selected initiative's prerequisites are also selected. Extensions add per-period budgets, resource caps, and risk limits. Use it as decision support alongside qualitative judgment.

---

### Capability Sequencing Principles

1. **Foundations first.** Data quality, master data, process standardization, and governance precede advanced analytics and automation. Automating a poorly defined process or feeding a model low-quality data scales the defect.
2. **Sequence by dependency, then by value.** Resolve hard prerequisites, then order the remaining work by cost of delay or value-to-effort.
3. **Deliver early, visible wins that fund and build credibility.** Select quick wins that are aligned with the strategy, not merely easy.
4. **Respect absorptive capacity.** Limit concurrent change in any single function, site, or supplier cohort. Overloaded organizations adopt less and revert.
5. **Pilot, then scale.** Test in a representative segment, region, or supplier group; capture lessons; then replicate. Scaling an unproven pattern multiplies its flaws.
6. **Keep options open.** Prefer modular, reversible investments early when uncertainty is high. Defer irreversible commitments (large capital, long contracts) until evidence supports them.
7. **Align with the archetype's critical capabilities.** The archetype determines which capabilities are on the "must-have early" list.
8. **Coordinate with partners.** In tiered networks, capabilities such as multi-tier visibility or joint planning depend on supplier readiness, so include supplier onboarding and incentive alignment as explicit roadmap items.
9. **Plan for the run state.** Each initiative should include ownership, funding, and metrics for sustaining the capability after the project ends.

---

### Archetype-Driven Sequencing Patterns

The patterns below are illustrative starting points. Actual sequencing depends on current state, constraints, and industry.

| Archetype | Typically Critical Capabilities | Illustrative Early Priorities | Illustrative Later Priorities |
| --- | --- | --- | --- |
| Efficient (cost-led) | Network cost optimization, procurement leverage, lean operations, inventory efficiency | Spend consolidation, process standardization, baseline S&OP | Advanced network optimization, automation, inventory optimization |
| Responsive | Demand sensing, short lead times, flexible capacity, order orchestration | Data integration, demand visibility, S&OP maturity | Postponement, flexible manufacturing, dynamic fulfillment |
| Agile | Responsive capabilities plus supplier flexibility and rapid reconfiguration | Supplier collaboration platform, shared visibility | Dynamic sourcing, modular supplier ecosystems |
| Resilient | Multi-tier visibility, redundancy, buffers at chokepoints, scenario planning | Multi-tier mapping, critical-node identification, risk monitoring | Dual-source qualification, regionalization, stress-testing and digital twins |
| Segmented hybrid | All of the above, per segment, plus segmentation governance | Segmentation logic, shared data foundation | Segment-specific operating models, differentiated service policies |

---

### Roadmap Structure and Horizons

#### Time Horizons

| Horizon | Typical Span | Focus | Commitment Level |
| --- | --- | --- | --- |
| Horizon 1 (Foundation and quick wins) | 0 to 12 months | Governance, data foundations, high-return fixes, pilots | Firm: detailed plans, committed budgets |
| Horizon 2 (Build and scale) | 12 to 36 months | Platform rollouts, network and sourcing changes, capability scaling | Planned: defined scope, flexible timing |
| Horizon 3 (Transform and optimize) | 36 months and beyond | Structural redesign, advanced automation, ecosystem integration | Directional: themes and options |

The levels of precision decline with horizon length. [Inference] Overspecifying distant horizons wastes effort because assumptions change, while underspecifying near-term work causes drift.

#### Wave-Based Roadmap Structure

A common format arranges initiatives into **waves**, each with an entry condition (prerequisites satisfied) and an exit condition (capability level achieved and metric thresholds met).

| Wave | Theme | Example Initiatives | Exit Criteria (illustrative) |
| --- | --- | --- | --- |
| Wave 0 | Mobilize | Governance, PMO, baseline metrics, capability assessment | Charter approved, baselines agreed, owners named |
| Wave 1 | Foundation | Master data cleanup, S&OP redesign, critical-node mapping | Data quality above target threshold, S&OP running monthly with decision logs |
| Wave 2 | Core capability build | Forecasting platform, supplier collaboration, risk monitoring pilots | Pilot KPIs met in representative segment |
| Wave 3 | Scale and integrate | Roll-out across segments and regions, dual-sourcing for critical parts | Coverage target reached, benefit tracking in finance reporting |
| Wave 4 | Optimize and transform | Network redesign, advanced analytics, continuous planning | Sustained KPI improvement, run-state ownership in place |

#### Illustration of a Capability Sequencing Roadmap

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 400" width="800" height="400" font-family="Arial, Helvetica, sans-serif" font-size="12">
<title>Capability Sequencing Roadmap by Wave (svg_diagram)</title>
<rect x="0" y="0" width="800" height="400" fill="#ffffff" stroke="#999999" />
<text x="400" y="24" text-anchor="middle" font-size="15" font-weight="bold" fill="#222222">Capability Sequencing Roadmap by Wave (svg_diagram)</text>
<text x="140" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Wave 1: Foundation</text>
<text x="330" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Wave 2: Build</text>
<text x="520" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Wave 3: Scale</text>
<text x="710" y="52" text-anchor="middle" font-weight="bold" fill="#222222">Wave 4: Optimize</text>
<line x1="45" y1="60" x2="780" y2="60" stroke="#999999" />
<text x="10" y="100" font-weight="bold" fill="#222222" transform="rotate(-90 10 100)" text-anchor="middle">Data</text>
<text x="10" y="180" font-weight="bold" fill="#222222" transform="rotate(-90 10 180)" text-anchor="middle">Planning</text>
<text x="10" y="260" font-weight="bold" fill="#222222" transform="rotate(-90 10 260)" text-anchor="middle">Sourcing</text>
<text x="10" y="340" font-weight="bold" fill="#222222" transform="rotate(-90 10 340)" text-anchor="middle">Network</text>
<rect x="50" y="76" width="170" height="40" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="135" y="100" text-anchor="middle" fill="#111111">Master data cleanup</text>
<rect x="240" y="76" width="170" height="40" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="325" y="100" text-anchor="middle" fill="#111111">Integrated data platform</text>
<rect x="430" y="76" width="170" height="40" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="515" y="100" text-anchor="middle" fill="#111111">Control tower roll-out</text>
<rect x="620" y="76" width="160" height="40" rx="6" fill="#d6eaf8" stroke="#2874a6" />
<text x="700" y="100" text-anchor="middle" fill="#111111">Predictive analytics</text>
<rect x="50" y="156" width="170" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" />
<text x="135" y="180" text-anchor="middle" fill="#111111">S&amp;OP redesign</text>
<rect x="240" y="156" width="170" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" />
<text x="325" y="180" text-anchor="middle" fill="#111111">Forecasting pilot</text>
<rect x="430" y="156" width="170" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" />
<text x="515" y="180" text-anchor="middle" fill="#111111">Forecasting scale-up</text>
<rect x="620" y="156" width="160" height="40" rx="6" fill="#d5f5e3" stroke="#1e8449" />
<text x="700" y="180" text-anchor="middle" fill="#111111">Continuous planning</text>
<rect x="50" y="236" width="170" height="40" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="135" y="260" text-anchor="middle" fill="#111111">Critical-node mapping</text>
<rect x="240" y="236" width="170" height="40" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="325" y="260" text-anchor="middle" fill="#111111">Supplier risk monitoring</text>
<rect x="430" y="236" width="170" height="40" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="515" y="260" text-anchor="middle" fill="#111111">Dual-source qualification</text>
<rect x="620" y="236" width="160" height="40" rx="6" fill="#fdebd0" stroke="#b9770e" />
<text x="700" y="260" text-anchor="middle" fill="#111111">Dynamic sourcing</text>
<rect x="240" y="316" width="170" height="40" rx="6" fill="#e8daef" stroke="#6c3483" />
<text x="325" y="340" text-anchor="middle" fill="#111111">Network baseline model</text>
<rect x="430" y="316" width="170" height="40" rx="6" fill="#e8daef" stroke="#6c3483" />
<text x="515" y="340" text-anchor="middle" fill="#111111">Segment-based design</text>
<rect x="620" y="316" width="160" height="40" rx="6" fill="#e8daef" stroke="#6c3483" />
<text x="700" y="340" text-anchor="middle" fill="#111111">Network reconfiguration</text>
<line x1="220" y1="96" x2="238" y2="96" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="410" y1="96" x2="428" y2="96" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="600" y1="96" x2="618" y2="96" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="220" y1="176" x2="238" y2="176" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="410" y1="176" x2="428" y2="176" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="600" y1="176" x2="618" y2="176" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="220" y1="256" x2="238" y2="256" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="410" y1="256" x2="428" y2="256" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="600" y1="256" x2="618" y2="256" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="410" y1="336" x2="428" y2="336" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="600" y1="336" x2="618" y2="336" stroke="#555555" stroke-width="1.5" marker-end="url(#arrDep)" />
<line x1="325" y1="116" x2="325" y2="154" stroke="#555555" stroke-width="1.5" stroke-dasharray="4,3" marker-end="url(#arrDep)" />
<text x="400" y="384" text-anchor="middle" fill="#222222">Solid arrows: sequence within a stream. Dashed arrow: cross-stream dependency (data platform enables forecasting).</text>
</svg>

---

### Resource and Capacity Constraints

#### Change Load

Change load is the cumulative demand that concurrent initiatives place on a given team, site, or supplier group. A simple heatmap approach tabulates the number or intensity of initiatives touching each unit per quarter, then flags periods that exceed an agreed threshold.

| Unit | Q1 | Q2 | Q3 | Q4 | Load Flag |
| --- | --- | --- | --- | --- | --- |
| Planning team | 2 | 3 | 4 | 2 | Q3 overloaded (above threshold of 3) |
| Procurement | 1 | 2 | 2 | 3 | Within threshold |
| IT integration | 3 | 4 | 4 | 3 | Q2 and Q3 overloaded |

Thresholds are organization-specific and should be derived from past delivery experience. Resolve overloads by re-sequencing, adding capacity, or descoping.

#### Budget Phasing

Investment curves typically front-load foundation costs while benefits lag. A cumulative net cash flow view helps the sponsor see the **payback** and **peak cumulative investment**. For per-period cost $C_t$ and benefit $B_t$ with discount rate $r$:

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1+r)^t}$$

Foundation initiatives often show negative standalone returns and positive enabling value, so evaluate them as part of the capability bundle they unlock, not in isolation.

#### Worked Example: Sequencing Two Initiatives Under a Budget Cap

Illustrative figures: a firm has a budget of $6 million in year one and two candidate initiatives.

| Initiative | Cost (year 1) | Annual Benefit at Steady State | Prerequisite |
| --- | --- | --- | --- |
| A: Integrated data platform | $3.0 million | $0.5 million directly | None |
| B: Demand sensing and forecasting | $2.5 million | $4.0 million | A |
| C: Standalone inventory optimization (without good data) | $2.0 million | $1.0 million (limited by data quality) | None |

Options within the $6 million cap:

- **A then B:** $5.5 million year-one spend; B delivers its full $4.0 million only after A is in place, giving about $4.5 million per year steady-state benefit combined.
- **C alone, plus partial work:** lower early cost, but benefit is capped by data quality at about $1.0 million per year, and A is still required later.

Choosing A then B yields the higher steady-state benefit within the cap, even though A alone has modest direct returns. The sequence is driven by the dependency, not by A's standalone ROI. Actual timing details (benefit ramp, overlap of A and B build) would require a time-phased model.

---

### Governance and Operating Mechanisms

| Mechanism | Purpose | Typical Cadence |
| --- | --- | --- |
| Executive steering committee | Strategic direction, funding decisions, escalation | Quarterly |
| Transformation or program management office | Integrated plan, dependency tracking, reporting | Continuous, with monthly reporting |
| Stage gates | Go/no-go decisions tied to exit criteria | At wave or initiative milestones |
| Benefit realization review | Compare actual versus forecast benefits with finance validation | Quarterly |
| Roadmap re-baselining | Update priorities for new information | Semiannual or on material change |
| Design authority | Architectural and standards consistency across initiatives | Monthly or as needed |
| Supplier and partner council | Align roadmap with key partners | Semiannual |

#### Decision Rights

Define who can approve scope changes, reallocate budget, re-sequence initiatives, and stop initiatives. A RACI (responsible, accountable, consulted, informed) matrix per major decision type prevents ambiguity.

---

### KPIs and Roadmap Health Metrics

| Metric Type | Example | Purpose |
| --- | --- | --- |
| Outcome KPI | Perfect order rate, inventory days, cost-to-serve | Strategic result |
| Capability KPI | Maturity score change, forecast accuracy, mapped-tier coverage | Capability build progress |
| Delivery KPI | Milestone on-time rate, budget variance | Execution health |
| Adoption KPI | Active users, process compliance, share of decisions made in the new process | Whether capability is actually used |
| Benefit KPI | Realized versus forecast benefit | Value tracking |
| Roadmap health | Share of initiatives with named owners and approved prerequisites, change-load flags | Plan integrity |

Link outcome KPIs to initiative benefit hypotheses so that benefit tracking is auditable.

---

### Risk Management for Roadmaps

| Risk | Description | Mitigation |
| --- | --- | --- |
| Dependency slippage | Late prerequisite delays downstream initiatives | Critical-path buffers; early integration testing; fallback sequencing |
| Benefit shortfall | Realized benefits below forecast | Risk-adjusted benefit estimates; staged funding released against evidence |
| Change fatigue | Too many concurrent changes | Change-load heatmap; wave limits |
| Technology lock-in | Platform choice constrains future options | Modular architecture; open interfaces; exit clauses |
| Sponsor turnover | Loss of executive support | Broad sponsorship; embed in planning and budgeting cycles |
| Scope creep | Initiatives grow beyond baselines | Stage gates; formal change control |
| Partner non-participation | Suppliers or customers do not adopt joint capabilities | Incentives, simplified onboarding, phased rollouts, contractual commitments |
| External shocks | Market, regulatory, or geopolitical changes invalidate assumptions | Scenario planning; trigger-based re-baselining |

---

### Practical Example: Roadmap for a Resilience-Oriented Archetype Shift

Illustrative scenario: a manufacturer moves a critical product family from an efficient archetype toward a resilient one, because single-source exposure at sub-tier suppliers has proven costly.

**Example**

| Step | Action | Capability Built | Sequencing Rationale |
| --- | --- | --- | --- |
| 1 | Define resilience objective: for example, time-to-survive at least equal to time-to-recover for the top critical parts | Strategy and governance | Sets a measurable target and decision criteria |
| 2 | Map BOM and identify critical parts and sites | Multi-tier visibility (foundation) | Everything else depends on knowing where the risk is |
| 3 | Score criticality and identify chokepoints | Risk analytics | Focuses investment on a small number of nodes |
| 4 | Place buffers at the top chokepoints | Inventory positioning | Fast, reversible protection while slower fixes proceed |
| 5 | Add contractual terms: allocation priority, sub-tier disclosure | Contract design | Needed before deeper supplier collaboration |
| 6 | Qualify alternate sources for the top critical parts | Dual-source capability | Slow lead time, so it starts early but completes later |
| 7 | Implement risk monitoring and control tower | Detection and response | Builds on mapped data; supports ongoing governance |
| 8 | Stress-test and run crisis drills | Preparedness | Validates the whole system and finds hidden gaps |
| 9 | Evaluate structural moves (regionalization, design for supply) | Network and product architecture | Large, irreversible choices made last with evidence from earlier steps |

The sequence puts visibility and targeted buffers ahead of expensive structural changes, and starts long-lead qualification activities early so they complete when needed. Real programs differ by industry, qualification regimes, and contract terms.

---

### Common Pitfalls

- **Roadmap as a project list.** Without strategic linkage and dependency logic, it becomes an unprioritized backlog.
- **Technology-first sequencing.** Buying platforms before fixing processes and data leads to expensive, underused tools.
- **Ignoring the long-lead items.** Capabilities with long qualification or build time (supplier qualification, network moves) need to start early even if they finish late.
- **Uniform target levels.** Pursuing maximum maturity in every capability wastes resources. Targets should come from the archetype's needs.
- **Overpacked early waves.** Trying to do everything at once exceeds absorptive capacity and delays benefits.
- **No exit criteria.** Waves end by calendar rather than outcome, so capability gaps carry forward unnoticed.
- **Benefits without owners.** Unowned benefits are not realized. Assign line managers and have finance validate them.
- **Static plans.** Failure to re-baseline when assumptions change leaves teams executing an obsolete plan.
- **Neglecting the partner dimension.** Roadmaps confined to internal functions overlook supplier and customer capability readiness.
- **Ignoring run-state costs.** Sustaining a capability (licenses, staffing, data stewardship) must be budgeted after delivery.

---

**Conclusion**

Strategic roadmapping turns a supply chain archetype decision into an executable, ordered plan. Its quality depends on four elements: an honest capability gap assessment tied to the chosen archetype, a dependency-aware initiative portfolio, sequencing rules that put foundations, long-lead items, and pilots in the right places, and governance that tracks benefits and re-baselines as conditions change. Well-sequenced roadmaps deliver value early, respect organizational and partner capacity, and keep options open until evidence justifies larger commitments.

**Related Topics**

- Supply Chain Segmentation and Archetype Selection Criteria
- Supply Chain Maturity Models and Capability Assessment
- Integrated Business Planning and S&OP Governance
- Multi-Tier Supply Chain Mapping and Visibility
- Portfolio Optimization and Investment Prioritization
- Change Management and Absorptive Capacity
- Digital Supply Chain Platforms and Control Towers
- Network Design and Reconfiguration Planning
- Benefit Realization and Value Tracking
- Scenario Planning and Strategic Real Options
- Supplier Development and Collaboration Programs
- Transformation Program Management and Stage-Gate Governance