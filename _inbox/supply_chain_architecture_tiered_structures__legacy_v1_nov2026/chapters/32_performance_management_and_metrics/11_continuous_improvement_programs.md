## Continuous Improvement Programs


### Overview and Scope

A continuous improvement (CI) program is a standing, organisation-wide system for finding, prioritising, implementing and sustaining improvements in processes, products and services. In a tiered supply chain the program extends beyond a single plant. It covers the focal firm, Tier-1 suppliers, sub-tier suppliers (Tier-2 to Tier-N), logistics providers and customer interfaces, so that performance gains compound across the network instead of being shifted between tiers.

CI programs sit inside the performance management system. Metrics reveal gaps, the program closes them, and the metrics confirm the gains have been sustained.

**Key Points**

- CI is a management system (governance, capability, cadence, metrics), not a collection of tools or one-off projects.
- Improvement types differ: incremental (kaizen), project-based (DMAIC, A3), breakthrough (kaikaku, redesign) and innovation. A mature program runs all of them.
- In tiered structures, variability, defects and delays propagate and amplify upstream, so improvement must be coordinated across tiers.
- Gains must be measured against a validated baseline, standardised, and replicated, or they decay.
- Lean efficiency has to be balanced against resilience; removing all buffers can improve cost metrics while increasing disruption risk.

### Foundational Concepts

#### Philosophies and Their Lineage

| Philosophy | Core idea | Primary orientation |
| --- | --- | --- |
| Toyota Production System / Lean | Eliminate waste, create flow, pull by demand, respect for people | Flow and waste |
| Six Sigma | Reduce variation and defects using data and statistics | Variation and quality |
| Theory of Constraints (TOC) | System output is governed by its constraint; improve the constraint first | System throughput |
| Total Quality Management (TQM) | Organisation-wide, customer-focused quality management | Culture and quality |
| Kaizen | Small, continual, employee-driven improvements | People and daily practice |
| Hoshin Kanri (policy deployment) | Align improvement priorities from strategy to the shop floor | Strategy alignment |
| Total Productive Maintenance (TPM) | Maximise equipment effectiveness through operator-led maintenance | Asset reliability |

Lean Six Sigma combines flow-oriented waste removal with variation reduction. Programs commonly blend all of the above.

#### Variation

Shewhart distinguished **common-cause variation**, inherent in a stable process, from **special-cause variation**, caused by identifiable events. Reacting to common-cause noise as though it were a special cause (tampering) increases variation, and ignoring special causes lets problems persist. Control charts are the main tool to separate the two.

#### The PDCA and SDCA Cycles

- **PDCA (Plan-Do-Check-Act):** Plan an improvement hypothesis, Do a small-scale trial, Check results against the prediction, Act by standardising or revising.
- **SDCA (Standardise-Do-Check-Act):** maintains an achieved standard and corrects deviations. Improvement alternates between SDCA (hold the gain) and PDCA (raise the standard).
- **A3 thinking:** a one-page structured problem-solving report (background, current condition, target, root cause, countermeasures, implementation plan, follow-up) that makes reasoning visible and reviewable.

#### The Eight Wastes in Supply Chain Context

| Waste | Supply chain example |
| --- | --- |
| Transportation | Redundant moves between warehouses; routing through unnecessary nodes |
| Inventory | Safety stock inflated by supplier variability; excess WIP between tiers |
| Motion | Inefficient pick paths; searching for parts or documents |
| Waiting | Trucks waiting at docks; approvals queueing; late supplier confirmations |
| Overproduction | Building ahead of demand because of batch rules or forecast distortion |
| Over-processing | Redundant inspections; duplicate data entry across tiers |
| Defects | Rework, returns, expedited replacements, warranty claims |
| Unused talent | Operators and supplier staff not engaged in problem-solving |

### Core Improvement Methodologies

#### Methodology Comparison

| Method | Typical use | Key tools | Typical duration |
| --- | --- | --- | --- |
| Kaizen event | Rapid local improvement of a defined process | 5S, standard work, visual management | 3–5 days |
| A3 problem solving | Structured resolution of moderately complex problems | Fishbone, 5 Whys, PDCA | Weeks |
| DMAIC | Existing process with unknown or complex causes | MSA, Pareto, hypothesis tests, regression, DOE, SPC | 3–6 months |
| DMADV / DFSS | New process or product design | QFD, FMEA, simulation | 6–12 months |
| Value stream mapping (VSM) | End-to-end flow and lead-time reduction | Current/future-state maps | Weeks |
| TOC focusing steps | Throughput-limited systems | Drum-buffer-rope, buffer management | Ongoing |
| 8D / corrective action | Containment and prevention of customer-visible defects | D0–D8 steps, root-cause verification | Days to weeks |
| APQP / PPAP | New part launch and supplier approval | Control plans, PFMEA, capability studies | Per programme |
| SMED | Setup and changeover reduction | Internal/external element separation | Weeks |
| TPM | Equipment reliability and availability | OEE, autonomous maintenance | Ongoing |

#### Lean Toolkit

- **5S:** Sort, Set in order, Shine, Standardise, Sustain.
- **Standard work:** a documented, current best-known method, which is the baseline for improvement.
- **Value stream mapping:** maps material and information flow, distinguishing value-added from non-value-added time.
- **Pull systems and kanban:** replenishment signals that limit work in process.
- **Heijunka (levelling):** smooths volume and mix to reduce variability.
- **Jidoka:** stopping when abnormalities occur so that defects do not pass downstream.
- **Poka-yoke:** error-proofing that makes mistakes impossible or immediately detectable.
- **SMED:** reduces changeover time, enabling smaller lots and more flexible supply.

**Process cycle efficiency (PCE)** shows how much lead time adds value:

$$PCE = \frac{\text{Value-added time}}{\text{Total lead time}}$$

Many unimproved flows have PCE in the single digits to low tens of percent, which indicates the scale of waiting and queueing waste.

**Kanban sizing** for a part with demand $D$ per day, replenishment lead time $T$ days, container quantity $C$ and safety factor $\alpha$:

$$k = \left\lceil \frac{D(1 + \alpha)\,T}{C} \right\rceil$$

#### Six Sigma and DMAIC

```mermaid
flowchart LR
    D["Define: charter, scope, VOC, CTQ"] --> M["Measure: baseline, MSA, data plan"]
    M --> A["Analyze: root cause, hypothesis tests"]
    A --> I["Improve: solutions, pilot, FMEA"]
    I --> C["Control: SPC, control plan, handover"]
    C -.-> D
```

| Phase | Purpose | Typical outputs |
| --- | --- | --- |
| Define | Frame the problem, customer requirements and scope | Project charter, SIPOC, CTQ tree, problem and goal statements |
| Measure | Establish a reliable baseline | Operational definitions, measurement system analysis (gage R&R), baseline capability |
| Analyze | Identify and verify root causes | Pareto chart, fishbone, process map, hypothesis tests, regression |
| Improve | Develop, test and implement solutions | Pilot results, FMEA, solution selection matrix, implementation plan |
| Control | Sustain the gain | Control plan, control charts, standard work, response plan, handover to process owner |

**Core Six Sigma formulas**

$$DPMO = \frac{D}{U \times O} \times 10^{6}$$

where $D$ is the number of defects, $U$ the units and $O$ the opportunities per unit.

$$RTY = \prod_{i=1}^{n} Y_i$$

where $Y_i$ is the first-pass yield of step $i$. Rolled throughput yield exposes hidden rework that a final-inspection yield conceals.

$$C_p = \frac{USL - LSL}{6\sigma} \qquad C_{pk} = \min\left(\frac{USL - \mu}{3\sigma},\ \frac{\mu - LSL}{3\sigma}\right)$$

$C_p$ measures potential capability if the process is centred; $C_{pk}$ also penalises off-centre processes. Under the common 1.5-sigma long-term shift convention, a six-sigma process corresponds to 3.4 defects per million opportunities. Many customers specify minimum $C_{pk}$ values for critical characteristics.

#### Theory of Constraints

The five focusing steps are:

1. **Identify** the system constraint.
2. **Exploit** it, so it never starves or wastes capacity.
3. **Subordinate** other resources to the constraint.
4. **Elevate** the constraint (add capacity) if it is still limiting.
5. **Repeat**, because the constraint moves.

Throughput accounting uses throughput $T$ (money generated through sales minus truly variable costs), inventory $I$ and operating expense $OE$:

$$NP = T - OE \qquad ROI = \frac{T - OE}{I}$$

Drum-buffer-rope scheduling paces release of work to the constraint's rate and protects it with time buffers.

#### Flow and Variability Relationships

**Little's Law** relates work in process, throughput and cycle time in a stable system:

$$WIP = TH \times CT$$

Reducing WIP at constant throughput therefore reduces cycle time. The **VUT (Kingman) approximation** for queue time at a single station shows how variability and utilisation drive waiting:

$$CT_q \approx \left(\frac{c_a^{2} + c_e^{2}}{2}\right)\left(\frac{u}{1-u}\right)t_e$$

where $c_a$ and $c_e$ are coefficients of variation of arrivals and process times, $u$ is utilisation and $t_e$ is mean process time. Queue time rises sharply as utilisation approaches 100%, which is why running every resource at full utilisation lengthens lead times.

**Takt time** matches production pace to demand:

$$T_{takt} = \frac{T_{available}}{D_{customer}}$$

**The bullwhip effect** is the amplification of order variability moving upstream. For an order-up-to policy with moving-average forecasting over $p$ periods and replenishment lead time $L$, a lower bound on the variance ratio of orders $q$ to demand $D$ is:

$$\frac{\mathrm{Var}(q)}{\mathrm{Var}(D)} \geq 1 + \frac{2L}{p} + \frac{2L^{2}}{p^{2}}$$

Longer lead times and less smoothed forecasting amplify variance upstream, which is the quantitative case for shared demand signals and lead time reduction across tiers.

### Performance Metrics and Measurement

#### Metric Hierarchy

CI metrics work in layers:

1. **Strategic outcomes:** cost, quality, delivery, inventory and cash, responsiveness, safety, sustainability.
2. **Process metrics:** the drivers of those outcomes at the value stream or process level.
3. **Improvement-system metrics:** health of the CI program itself.

The SCOR model's performance attributes (reliability, responsiveness, agility, cost and asset management efficiency) are a widely used structure for supply chain metrics; newer editions of SCOR extend the structure, so confirm the edition in use.

#### Metric Reference

| Metric | Definition | Direction |
| --- | --- | --- |
| On-time in-full (OTIF) | Share of order lines delivered on time and in full | Higher |
| Perfect order index | Product of on-time, in-full, damage-free and accurate-documentation rates | Higher |
| Fill rate | Share of demand met from stock | Higher |
| First-pass yield | Units passing without rework or scrap | Higher |
| Supplier PPM | Defective parts per million received | Lower |
| OEE | Availability × Performance × Quality | Higher |
| Lead time | Order-to-delivery or door-to-door time | Lower |
| Inventory turns / days on hand | Cost of goods sold ÷ average inventory, or its inverse in days | Higher / lower |
| Cash-to-cash cycle time | DIO + DSO − DPO | Lower |
| Forecast bias and error | Systematic over- or under-forecasting, and absolute error | Closer to zero |
| Cost of poor quality (COPQ) | Internal and external failure plus appraisal costs | Lower |
| Supplier lead time variability | Standard deviation of supplier lead time | Lower |
| Emissions intensity | Emissions per unit of product or shipment | Lower |
| CI participation and implementation rate | Share of staff submitting ideas; share of ideas implemented | Higher |

$$POI = OT \times IF \times DF \times AD \qquad C2C = DIO + DSO - DPO$$



$$OEE = Availability \times Performance \times Quality$$



$$MAPE = \frac{100}{n}\sum_{t=1}^{n}\frac{\lvert A_t - F_t \rvert}{\lvert A_t \rvert}$$

#### Leading and Lagging Indicators

Lagging indicators (OTIF, PPM, cost) confirm results. Leading indicators (supplier forecast adherence, changeover time, number of open corrective actions, schedule adherence, audit findings closed on time) predict them. Programs need both, because lagging metrics alone arrive too late to steer.

#### Statistical Process Control

Control charts distinguish special-cause signals from routine variation:

$$\text{X-bar chart: } \bar{\bar{x}} \pm A_2\bar{R} \qquad \text{p-chart: } \bar{p} \pm 3\sqrt{\frac{\bar{p}(1-\bar{p})}{n}}$$

Typical out-of-control signals include a point outside the limits, a run of consecutive points on one side of the centre line and a sustained trend. Control limits are computed from process data and are not the same as specification limits.

#### Measurement System Analysis

Improvement claims depend on trustworthy data. Before analysis, test the measurement system for repeatability, reproducibility, bias, linearity and stability (gage R&R). For supply chain event data (receipt timestamps, delivery confirmations), the equivalent step is to verify definitions, time zones, system-of-record rules and data latency.

#### Metric Design Principles

- Use unambiguous operational definitions shared across tiers (for example, whether "on time" means promised date, requested date or the delivery window).
- Pair metrics to prevent gaming (OTIF with inventory; cost with quality; speed with accuracy), because a metric that becomes a target can lose its meaning (Goodhart's Law).
- Normalise for volume and mix when comparing suppliers or sites.
- Review thresholds periodically so that targets reflect current capability and customer needs.

### Program Architecture and Governance

#### Levels of the Program

| Level | Scope | Mechanism |
| --- | --- | --- |
| Enterprise | Strategic priorities and annual objectives | Hoshin Kanri, OKRs or balanced scorecard |
| Network | Cross-tier and cross-site value streams | Value stream reviews, supplier development, S&OP |
| Site or process | Specific process improvements | Belt projects, A3s, kaizen events |
| Team and individual | Daily improvement | Daily management, huddles, suggestion systems |

#### Roles

- **Executive sponsor and steering committee:** set direction, allocate resources, remove barriers, review results.
- **CI office or centre of excellence:** methodology, training, project pipeline, benefit tracking, knowledge repository.
- **Belt system:** White and Yellow Belts (awareness, participation), Green Belts (part-time project leaders), Black Belts (full-time project leaders), Master Black Belts (mentors, deployment leaders).
- **Process owners:** accountable for sustaining the improved standard.
- **Supplier development engineers:** apply CI methods in supplier facilities.
- **Finance partner:** validates baselines and savings.

#### Project Pipeline

```mermaid
flowchart TD
    IDEA["Idea intake: gemba walks, scorecards, audits, customer complaints"] --> SCREEN{"Impact and effort screening"}
    SCREEN -->|"Quick win"| KE["Kaizen event or just-do-it"]
    SCREEN -->|"Complex problem"| PROJ["Belt project: DMAIC or A3"]
    SCREEN -->|"Strategic gap"| HOSHIN["Hoshin breakthrough initiative"]
    KE --> VAL["Validate benefit with finance"]
    PROJ --> VAL
    HOSHIN --> VAL
    VAL --> STD["Standardise: standard work, control plan"]
    STD --> REP["Replicate across sites and tiers"]
    REP --> IDEA
```

**Project selection** commonly uses a weighted score across benefit, strategic alignment, ease of implementation and speed, plus a capacity check on available belts and process-owner time. Active projects per belt should be limited so that work completes.

#### Operating Cadence

- **Daily:** tiered huddles with visual management boards that display safety, quality, delivery and cost, and escalate problems.
- **Weekly:** project reviews, countermeasure follow-up.
- **Monthly:** KPI review, supplier performance review, benefit tracking.
- **Quarterly:** steering committee, pipeline reprioritisation, capability reviews.
- **Annually:** strategy deployment, target setting, maturity assessment.

### Continuous Improvement Across Supply Chain Tiers

#### Why Tiered Structures Need a Specific Approach

- **Limited visibility:** the focal firm typically has contracts and data with Tier-1 only, while many quality and delivery failures originate in Tier-2 or beyond.
- **Variability amplification:** demand and order variability grow upstream, so sub-tier suppliers face the greatest volatility with the least information.
- **Local optimisation:** a Tier-1 price reduction achieved by pushing inventory or tighter lead times to Tier-2 can raise total system cost.
- **Capability asymmetry:** sub-tier suppliers are often smaller and have less access to CI skills and capital.
- **Legal boundaries:** improvement across companies depends on contracts, trust, data sharing and compliance with competition and intellectual property rules.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 350" width="100%" role="img" aria-label="Multi-tier continuous improvement cascade (svg_diagram)">
<title>Multi-Tier Continuous Improvement Cascade (svg_diagram)</title>
<rect x="0" y="0" width="760" height="350" fill="#ffffff" stroke="#cbd5e1" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#0f172a">Multi-Tier Continuous Improvement Cascade (svg_diagram)</text>
<text x="294" y="60" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1d4ed8">Flow-down: KPI definitions, targets, standards, training and joint projects</text>
<path d="M 531,108 L 531,72 L 75,72 L 75,108" fill="none" stroke="#1d4ed8" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#g2)" />
<rect x="10" y="110" width="130" height="100" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="75" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Tier-3</text>
<text x="75" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Raw material and</text>
<text x="75" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">basic processing</text>
<text x="75" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">5S, basic SPC</text>
<rect x="162" y="110" width="130" height="100" rx="8" fill="#fef3c7" stroke="#b45309" stroke-width="1.5" />
<text x="227" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Tier-2</text>
<text x="227" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Components and</text>
<text x="227" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">sub-assemblies</text>
<text x="227" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">SMED, kanban, 8D</text>
<rect x="314" y="110" width="130" height="100" rx="8" fill="#dcfce7" stroke="#15803d" stroke-width="1.5" />
<text x="379" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Tier-1</text>
<text x="379" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Systems and modules</text>
<text x="379" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">supplied to focal firm</text>
<text x="379" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">DMAIC, APQP, OEE</text>
<rect x="466" y="110" width="130" height="100" rx="8" fill="#dbeafe" stroke="#1d4ed8" stroke-width="2" />
<text x="531" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Focal Firm</text>
<text x="531" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Assembly, planning,</text>
<text x="531" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">supplier development</text>
<text x="531" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">Hoshin, S&amp;OP, VSM</text>
<rect x="618" y="110" width="130" height="100" rx="8" fill="#fce7f3" stroke="#be185d" stroke-width="1.5" />
<text x="683" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#0f172a">Customers</text>
<text x="683" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">Distribution and</text>
<text x="683" y="173" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#0f172a">end users</text>
<text x="683" y="193" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">Voice of customer</text>
<line x1="140" y1="160" x2="162" y2="160" stroke="#334155" stroke-width="2" marker-end="url(#g1)" />
<line x1="292" y1="160" x2="314" y2="160" stroke="#334155" stroke-width="2" marker-end="url(#g1)" />
<line x1="444" y1="160" x2="466" y2="160" stroke="#334155" stroke-width="2" marker-end="url(#g1)" />
<line x1="596" y1="160" x2="618" y2="160" stroke="#334155" stroke-width="2" marker-end="url(#g1)" />
<path d="M 75,212 L 75,250 L 531,250 L 531,212" fill="none" stroke="#15803d" stroke-width="2" stroke-dasharray="6 4" marker-end="url(#g3)" />
<text x="303" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#15803d">Flow-up: performance data, problem escalation and savings proposals</text>
<rect x="10" y="290" width="738" height="44" rx="8" fill="#f1f5f9" stroke="#475569" stroke-width="1.5" />
<text x="379" y="310" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0f172a">PDCA or DMAIC at every tier · A3 problem solving · shared scorecard definitions · visual management</text>
<text x="379" y="326" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" font-style="italic" fill="#0f172a">Solid arrows show material flow; dashed arrows show information and improvement flows</text>
</svg>

#### Supplier Segmentation and Development Strategy

A common approach segments suppliers by strategic importance and performance gap (a Kraljic-style analysis combined with scorecard results) and selects an intervention accordingly.

```mermaid
flowchart TD
    S["Supplier assessed on scorecard and strategic importance"] --> Q1{"Strategically important?"}
    Q1 -->|"Yes"| Q2{"Performance gap against target?"}
    Q1 -->|"No"| R1["Monitor, standard terms, competitive sourcing"]
    Q2 -->|"Large gap, willing partner"| D1["Direct development: joint kaizen, on-site engineers, training"]
    Q2 -->|"Small gap"| D2["Indirect development: scorecard feedback, incentives, conferences"]
    Q2 -->|"Large gap, unwilling or unable"| D3["Corrective plan, dual sourcing, or exit"]
    D1 --> M["Measure, standardise, replicate to sub-tier"]
    D2 --> M
```

#### Supplier Development Practices

- **Scorecards:** quality, delivery, cost, responsiveness, innovation and sustainability, with agreed definitions and review cadence.
- **Corrective action process:** structured containment, root cause and prevention (8D or equivalent), with verification of effectiveness.
- **Joint kaizen and training:** focal-firm engineers working in supplier facilities on specific value streams. Industry examples include automotive supplier support organisations and supplier associations that spread practices across members.
- **Target costing and value engineering:** collaboration on design and specification to reduce total cost, with defined gainshare.
- **Quality system flow-down:** requirements such as APQP/PPAP, IATF 16949 (automotive), AS9100 (aerospace) and ISO 13485 (medical devices) cascaded to sub-tier suppliers, with the focal firm verifying that suppliers manage their own suppliers.
- **Sub-tier mapping:** BOM-level mapping of Tier-2 and Tier-3 sources for critical parts, with a defined trigger (single source, high risk, high spend) for direct engagement.
- **Collaborative planning:** shared forecasts, vendor-managed inventory, collaborative planning, forecasting and replenishment (CPFR) and sales-and-operations planning that reduce bullwhip effects.
- **Contractual mechanisms:** continuous improvement or annual productivity clauses, gainshare, open-book costing where appropriate, long-term agreements that justify supplier investment, and clear intellectual property terms.

**Gainshare example.** A joint project reduces annual total cost by $600,000. With a 50/50 sharing agreement, each party receives $300,000 per year for an agreed period. Without sharing, suppliers have little incentive to disclose improvement opportunities.

#### Network-Level Improvement Levers

- **Lead time reduction** (reduces bullwhip and safety stock).
- **Multi-echelon inventory optimisation** to position stock where it best protects service.
- **Postponement** of differentiation to later stages to reduce forecast risk.
- **Lean logistics:** milk runs, cross-docking, pooled transport, consolidated shipments and returnable packaging.
- **Order and information synchronisation:** common data standards and electronic exchange.
- **Network redesign:** node, lane and mode changes, justified by total landed cost, service and risk.
- **Supplier decarbonisation and sustainability programs:** treated as improvement projects with baselines and targets, subject to applicable due diligence and reporting regulations that vary by jurisdiction.

### Standards and Frameworks

| Framework | Role in CI |
| --- | --- |
| ISO 9001 | Quality management system requirements, including a continual improvement requirement |
| IATF 16949, AS9100, ISO 13485 | Sector-specific quality systems with supplier management and problem-solving requirements |
| ISO 14001, ISO 45001, ISO 50001 | Environmental, occupational health and safety, and energy management systems built on the same plan-do-check-act logic |
| Malcolm Baldrige / EFQM models | Organisational excellence assessment frameworks |
| SCOR | Process and metric reference model for supply chain performance |

#### ISO 9001:2026

ISO 9001:2026 is the sixth edition of the standard and was published on 16 September 2026. Global ACI has issued transition requirements for accreditation bodies and accredited certification bodies. Organisations holding ISO 9001:2015 certificates have until 30 September 2029 to complete the transition. Confirm dates and audit arrangements with the relevant certification body. [ISO 9001:2026 · Clause-by-clause +2](https://ascfoodsafety.com/?p=42239)

For CI programs the relevant points are:

- The process approach, Plan-Do-Check-Act cycle and risk-based thinking remain central to the revised standard. [lrqa](https://www.lrqa.com/en-sg/latest-news/iso-9001-revision-update-publication-date-confirmed/)
- Quality culture is now an explicit leadership responsibility, with ethical behaviour also recognised as relevant to quality management. This reinforces the leadership and cultural elements of CI. [iso-9001-checklist](https://www.iso-9001-checklist.co.uk/iso-9001-2026-revision.htm)
- The revision draws a sharper line between risks and opportunities, where previously opportunities were often treated as an afterthought attached to risk entries. A CI program's opportunity register and improvement pipeline can serve as objective evidence of opportunity management. [effivity](https://www.effivity.com/blog/iso-9001-2026-changes)

The standard sets requirements for the management system and does not prescribe specific improvement methods, so the program's tools and metrics remain the organisation's choice.

### Digital Enablement

- **Process mining:** reconstructs actual order-to-cash or procure-to-pay flows from system event logs, exposing rework loops, bottlenecks and deviations from the standard process.
- **Control towers and shared dashboards:** near-real-time visibility of orders, shipments and inventory across tiers.
- **IoT and machine data:** automated OEE, quality and condition monitoring that replaces manual data collection.
- **Predictive analytics and machine learning:** demand sensing, anomaly detection in process data, predictive maintenance and supplier risk scoring. Benefits depend on data quality and need validation against baselines before they are claimed as savings [Inference].
- **Digital twins and simulation:** test network and process changes (buffer sizes, sourcing options, schedules) before implementation.
- **Workflow and case-management systems:** track corrective actions, projects and benefit validation.
- **Electronic data interchange and APIs:** exchange schedules, forecasts, quality data and advance shipping notices with suppliers.

Digital tools amplify a sound process and do not replace one. Automating a poorly defined process or an inconsistent metric definition spreads the problem faster. Data-sharing agreements, cybersecurity requirements and clear data ownership need to be established with suppliers before integration.

### Culture, Capability and Change Management

- **Leadership behaviours:** visible sponsorship, regular gemba walks (going to where work is done), and asking process questions instead of assigning blame.
- **Respect for people:** improvement is done with the people who do the work, who are best placed to identify waste.
- **Psychological safety:** problems must be surfaced early. Programs that punish bad news receive filtered data.
- **Suggestion and idea systems:** simple submission, fast response and visible recognition. Track participation rate, implementation rate and time to respond.
- **Capability building:** structured training by role, with applied projects, coaching and certification tied to completed results rather than classroom hours alone.
- **Change management:** stakeholder analysis, communication, training and reinforcement (for example using ADKAR or similar models), because resistance and reversion are common failure modes.
- **Incentives:** align recognition and compensation with outcomes and with cross-functional behaviour, so that one function's gain is not another's loss.
- **Sustainment:** standard work, audits (layered process audits), and a named owner for each improved process.

### Financial Evaluation and Benefit Tracking

#### Types of Benefit

| Type | Definition | Treatment |
| --- | --- | --- |
| Hard savings | Reduction in budgeted or actual spend | Validated by finance against baseline |
| Cost avoidance | Prevented future cost increase | Reported separately, with documented assumptions |
| Revenue enhancement | Additional sales from better service or capacity | Requires clear attribution |
| Working capital release | One-time cash from lower inventory or receivables | One-time cash, plus ongoing carrying cost saving |
| Risk reduction | Lower probability or impact of disruption | Valued through expected loss reduction where possible |

#### Evaluation Formulas

$$NPV = -C_0 + \sum_{t=1}^{n}\frac{S_t}{(1+r)^t} \qquad \text{Payback} = \frac{C_0}{S_{annual}}$$

where $C_0$ is the initial investment, $S_t$ is net savings in year $t$ and $r$ is the discount rate.

**Inventory example.** Reducing inventory by $1,000,000 releases $1,000,000 of cash once. At a 20% annual carrying cost (capital, storage, insurance, obsolescence), it also avoids $200,000 per year of holding cost.

#### Benefit Tracking Controls

- Agree the baseline and measurement method at project start.
- Distinguish one-time from run-rate benefits.
- Avoid double counting when several projects touch the same cost line.
- Reconcile claimed savings to the ledger or budget, and review them after 6 and 12 months.
- Track savings leakage, where gains are lost through reversion, volume or mix changes, or price drift.

### Worked Example: A Tiered Delivery-Reliability Project

#### Scenario

A focal firm receives machined housings from a Tier-1 supplier, which relies on a Tier-2 foundry for castings. OTIF performance is 82% against a 95% target. The project uses DMAIC with a joint focal firm, Tier-1 and Tier-2 team.

| Phase | Activities and outcome |
| --- | --- |
| Define | Charter, scope (one product family), CTQ: line delivered on promised date and in full. Goal: 95% OTIF within six months |
| Measure | Agree OTIF definition across all parties. Check timestamp accuracy. Baseline: 82% OTIF (18% of lines late) |
| Analyze | Pareto of 140 late lines over 12 weeks (see the table below). Stratify by part and shift. Verify casting delays by comparing foundry ship dates with receipt dates |
| Improve | Tier-2 pull signal and finished-goods buffer for high-runners. SMED on the Tier-1 machining changeover. Frozen schedule window with shared forecast. Dock appointment system |
| Control | Weekly OTIF control chart, escalation triggers, updated standard work, control plan owned by the Tier-1 supply chain manager, quarterly review with the focal firm |

#### Pareto of Late-Delivery Causes

| Cause | Late lines | Share | Cumulative |
| --- | --- | --- | --- |
| Tier-2 casting delays | 49 | 35.0% | 35.0% |
| Changeover overruns | 35 | 25.0% | 60.0% |
| Forecast changes in frozen window | 21 | 15.0% | 75.0% |
| Carrier and dock delays | 17 | 12.1% | 87.1% |
| Documentation errors | 11 | 7.9% | 95.0% |
| Other | 7 | 5.0% | 100.0% |

The first three causes account for 75% of late lines, so the improvement actions focus there. Two of the three involve interfaces between tiers (Tier-2 casting delivery and forecast changes), which supports a joint approach.

#### Supporting Calculations

The Tier-2 foundry also machines a shaft with a specification of 25.00 ± 0.05 mm. A capability study before and after a centring and tool-wear control improvement is computed below, together with the other calculations used in this example.

**Example**

```python
import math

def norm_cdf(z):
    return 0.5 * (1 + math.erf(z / math.sqrt(2)))

def capability(mean, std, lsl, usl):
    cp = (usl - lsl) / (6 * std)
    cpu = (usl - mean) / (3 * std)
    cpl = (mean - lsl) / (3 * std)
    cpk = min(cpu, cpl)
    ppm = (norm_cdf((lsl - mean) / std) + (1 - norm_cdf((usl - mean) / std))) * 1e6
    sigma_level = 3 * cpk + 1.5   # long-term shifted convention
    return cp, cpk, ppm, sigma_level

LSL, USL = 24.95, 25.05
for label, mean, std in [("Before", 25.012, 0.014), ("After", 25.001, 0.009)]:
    cp, cpk, ppm, s = capability(mean, std, LSL, USL)
    print(f"{label:<7} Cp={cp:.2f}  Cpk={cpk:.2f}  expected PPM={ppm:,.3f}  sigma level (1.5 shift)={s:.2f}")

print()
causes = [("Tier-2 casting delays", 49), ("Changeover overruns", 35),
          ("Forecast changes in frozen window", 21), ("Carrier and dock delays", 17),
          ("Documentation errors", 11), ("Other", 7)]
total = sum(n for _, n in causes)
cum = 0
for name, n in causes:
    cum += n
    print(f"{name:<36}{n:>4}  {n/total:6.1%}  cumulative {cum/total:6.1%}")

print()
D, alpha, T, C = 200, 0.10, 1.5, 25
k = D * (1 + alpha) * T / C
print(f"Kanban cards raw={k:.1f} -> {math.ceil(k)}")

print()
avail, perf, qual = 0.88, 0.92, 0.985
print(f"OEE = {avail*perf*qual:.1%}")

print()
lt, pt = 21.0, 2.1
print(f"Process cycle efficiency = {pt/lt:.0%}")

print()
savings = 600_000; share = 0.5
print(f"Supplier share = {savings*share:,.0f}; buyer share = {savings*(1-share):,.0f}")

print()
inv_reduction = 1_000_000; carry = 0.20
print(f"Annual carrying cost avoided = {inv_reduction*carry:,.0f}; one-time cash release = {inv_reduction:,.0f}")
```

**Output**

```text
Before  Cp=1.19  Cpk=0.90  expected PPM=3,325.686  sigma level (1.5 shift)=4.21
After   Cp=1.85  Cpk=1.81  expected PPM=0.033  sigma level (1.5 shift)=6.94

Tier-2 casting delays                 49   35.0%  cumulative  35.0%
Changeover overruns                   35   25.0%  cumulative  60.0%
Forecast changes in frozen window     21   15.0%  cumulative  75.0%
Carrier and dock delays               17   12.1%  cumulative  87.1%
Documentation errors                  11    7.9%  cumulative  95.0%
Other                                  7    5.0%  cumulative 100.0%

Kanban cards raw=13.2 -> 14

OEE = 79.7%

Process cycle efficiency = 10%

Supplier share = 300,000; buyer share = 300,000

Annual carrying cost avoided = 200,000; one-time cash release = 1,000,000
```

**Interpretation**

- The shaft process moved from $C_{pk}$ 0.90 (not capable for most critical characteristics, with an expected defect rate around 3,300 PPM) to 1.81. The shift from the off-centre mean (25.012 mm) to near target and the lower standard deviation both contributed. The sigma level above 6 is a result of the formula convention and means the process is well inside the specification; real-world results depend on the process remaining stable and normally distributed, and these figures assume a normal distribution.
- The kanban calculation (13.2, rounded up to 14 cards) shows how a Tier-2 pull signal can be sized from demand, lead time and container size.
- The OEE of 79.7% is the product of three loss categories, which shows where equipment losses occur.
- A PCE of 10% (2.1 days of value-added work in a 21-day lead time) shows that most of the lead time is waiting, which is where the improvement actions focus.
- The gainshare and inventory figures illustrate benefit allocation and cash versus ongoing savings. All figures are illustrative.

### Maturity Model and Roadmap

| Level | Description | Typical characteristics |
| --- | --- | --- |
| 1. Ad hoc | Improvement is reactive and depends on individuals | Firefighting, inconsistent metrics, little supplier engagement |
| 2. Reactive | Some tools used locally | Corrective actions after failures, basic scorecards, isolated kaizen |
| 3. Standardised | Common methods, roles and metrics | Defined project process, belts, standard work, supplier development plans |
| 4. Managed | Improvement linked to strategy and measured | Hoshin deployment, benefit validation, cross-tier projects, data-driven reviews |
| 5. Optimised | Improvement is part of daily culture across the network | High participation, predictive metrics, shared improvement with sub-tier, continuous benchmarking |

**Illustrative roadmap**

- **First 90 days:** assess current state; define metric dictionary; select two or three value streams or suppliers; train an initial belt group; set up governance and benefit tracking; deliver visible quick wins.
- **Months 3–12:** run the project pipeline; start supplier development with priority suppliers; establish daily management and tiered reviews; standardise templates (charter, A3, control plan).
- **Months 12–36:** extend to sub-tier suppliers for critical parts; integrate CI with strategy deployment and S&OP; deploy digital visibility tools; assess maturity annually and replicate proven solutions.

### Pitfalls and Risk Trade-offs

- **Tool-centric programs:** training people on methods without governance, pipeline and sustainment produces certificates rather than results.
- **Local optimisation:** gains in one tier that increase cost or risk in another. Evaluate improvements on total system cost and service.
- **Metric gaming:** targets without balancing measures drive behaviours such as shipping incomplete orders to hit on-time rates, or building inventory to improve fill rates.
- **Poor baselines and savings claims:** untested assumptions and double counting destroy credibility with finance.
- **Failure to sustain:** without standard work, audits and ownership, performance reverts. Many programs lose most of their effect without active control, so the Control phase and process-owner accountability deserve the same attention as the Improve phase.
- **Overloading capacity:** too many concurrent projects or belts with no time allocated.
- **Supplier squeeze:** demanding price reductions without helping suppliers improve, or without sharing gains, can damage supplier financial health, quality and willingness to cooperate. Monitor supplier financial indicators.
- **Lean versus resilience:** reducing buffers, dual sources and capacity can cut cost while increasing exposure to disruptions. Treat buffers as decisions with explicit risk and cost trade-offs, protected where variability or disruption risk is high (for example strategic buffers at constraints or for long-lead, single-source parts).
- **Data and legal risks:** sharing cost, forecast or technical data across tiers needs clear agreements on confidentiality, intellectual property and competition law compliance.
- **Behaviour varies by context:** the tools, targets and benefit estimates described here depend on industry, product complexity, supplier base and data quality, and results will vary.

**Conclusion**

Continuous improvement programs turn performance metrics into sustained results by combining a governance structure, a project and event pipeline, trusted measurement, capable people and a supportive culture. In tiered supply chains the program has to extend beyond Tier-1: shared metric definitions, joint problem solving, supplier development, collaborative planning and contract terms that share gains allow improvements to reach the sub-tier sources where many problems originate. Success depends on validated baselines, standardisation and replication, balanced metrics that avoid local optimisation, and an explicit trade-off between efficiency and resilience.

**Related Topics**

- Supplier performance scorecards and supplier relationship management
- Statistical process control and process capability analysis in depth
- Value stream mapping for multi-tier flows
- Kraljic portfolio analysis and supplier segmentation
- Supplier development programs and gainsharing contract design
- Bullwhip effect, demand sensing and collaborative planning (S&OP, CPFR)
- Multi-echelon inventory optimisation and buffer design
- SCOR performance attributes and metric benchmarking
- Quality management systems: ISO 9001:2026 transition, IATF 16949 and AS9100
- Process mining and digital twins for supply chain improvement
- Resilience engineering and the lean versus resilient trade-off
- Change management and quality culture
- Benefit tracking, savings validation and CI financial governance