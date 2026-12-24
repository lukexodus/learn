## Sub Tier Capability Building

### Overview

**Sub tier capability building** is the structured effort by a buyer (typically an OEM or a Tier 1 supplier) to raise the technical, quality, operational, financial, and compliance competence of suppliers below its direct vendors, such as Tier 2, Tier 3, and deeper. Where audit and approval rights *verify* and *gate* sub tier performance, capability building *improves* it. The aim is a supply base that can meet requirements reliably because it has the skills, systems, and resources to do so, rather than one that is merely monitored.

Terminology refresher used throughout:

- **Tiering:** Tier 1 suppliers sell directly to the OEM, Tier 2 sell to Tier 1, Tier 3 sell to Tier 2, and so on.
- **Privity of contract:** Only parties to a contract can ordinarily enforce it. The OEM has no direct contract with sub tiers, so development activity must be organized through Tier 1 cascades, tripartite agreements, or direct programs.
- **Supplier development:** Buyer-led activities that improve a supplier's capabilities, including training, technical assistance, joint improvement projects, and investment.
- **Flow-down clause:** A provision requiring a supplier to impose equivalent requirements on its own suppliers.

### Why Build Capability Below Tier 1

| Driver | Rationale |
| --- | --- |
| Quality escapes originate deep | Many defects trace to raw material, castings, forgings, special processes, and electronic components sourced at lower tiers |
| Audit alone does not fix root causes | Findings without capability to correct them recur |
| Limited alternative sources | In specialized or capital-intensive processes, replacing a weak sub tier is slow or impossible, so improving it is the practical option |
| Resilience | Capable sub tiers with capacity headroom, backup processes, and skilled staff recover faster from disruption |
| Regulatory and ethical pressure | Due diligence expectations extend to deep tiers, which often have the least mature compliance systems |
| Cost of poor quality | Failures discovered late are far more expensive than failures prevented at the source |
| Innovation access | Deep-tier technology (materials, processes) can enable product advantage when the supplier has the maturity to collaborate |

### Capability Dimensions

| Dimension | Representative Elements |
| --- | --- |
| Technical and process | Process control, special process mastery, tooling, metrology, design for manufacturability |
| Quality management | Quality system maturity, root cause analysis, statistical process control, corrective action effectiveness |
| Operations and delivery | Lean practices, planning, capacity management, inventory, on-time delivery |
| Digital and data | Traceability, ERP and MES use, data sharing, cybersecurity hygiene |
| Financial | Liquidity, cost accounting, investment capacity |
| Compliance and ethics | Labor practices, environmental management, trade compliance, conflict minerals due diligence |
| Management and governance | Leadership, continuity planning, change control discipline, workforce skills |
| Sub-subcontracting control | Ability to manage its own suppliers and flow down requirements |

### Capability Maturity Model

A staged model lets the buyer diagnose where each sub tier site stands and target the right intervention.

| Level | Name | Description | Typical Intervention |
| --- | --- | --- | --- |
| 1 | Ad hoc | Processes undocumented, results depend on individuals, frequent escapes | Basic training, containment, close supervision, or consider alternative source |
| 2 | Basic | Procedures exist, partially followed, reactive problem solving | Quality system setup, standard work, problem-solving training |
| 3 | Defined | Documented and consistently followed processes, defined metrics | Process capability studies, SPC, structured corrective action |
| 4 | Managed | Quantitative control, preventive focus, strong internal audit | Advanced methods, joint improvement projects, risk management |
| 5 | Optimizing | Continuous improvement culture, supplier mentors others | Strategic partnership, co-innovation, role as a development partner to its own suppliers |

A gap measure for each dimension $d$ at site $j$ is:

$$G_{jd} = L^{target}_{jd} - L^{current}_{jd}$$

and an overall weighted gap, using importance weights $w_d$ with $\sum_d w_d = 1$:

$$G_j = \sum_{d} w_d \, G_{jd}$$

Sites with large $G_j$ on critical dimensions are candidates for prioritized development.

### Program Architecture

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 400" width="780" height="400" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="780" height="400" fill="#ffffff" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Sub Tier Capability Building Cycle (svg_diagram)</text>
<rect x="30" y="70" width="150" height="70" rx="6" fill="#e8f0fe" stroke="#333333" />
<text x="105" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">1. Assess</text>
<text x="105" y="118" text-anchor="middle" font-size="11" fill="#111111">Maturity and gap analysis</text>
<rect x="215" y="70" width="150" height="70" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="290" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">2. Prioritize</text>
<text x="290" y="118" text-anchor="middle" font-size="11" fill="#111111">Risk, criticality, potential</text>
<rect x="400" y="70" width="150" height="70" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="475" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">3. Plan</text>
<text x="475" y="118" text-anchor="middle" font-size="11" fill="#111111">Goals, resources, owners</text>
<rect x="585" y="70" width="150" height="70" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="660" y="98" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">4. Deliver</text>
<text x="660" y="118" text-anchor="middle" font-size="11" fill="#111111">Training, coaching, projects</text>
<rect x="585" y="230" width="150" height="70" rx="6" fill="#fde8e8" stroke="#333333" />
<text x="660" y="258" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">5. Measure</text>
<text x="660" y="278" text-anchor="middle" font-size="11" fill="#111111">KPIs and maturity re-score</text>
<rect x="400" y="230" width="150" height="70" rx="6" fill="#e6f4ea" stroke="#333333" />
<text x="475" y="258" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">6. Sustain</text>
<text x="475" y="278" text-anchor="middle" font-size="11" fill="#111111">Standardize, transfer ownership</text>
<rect x="215" y="230" width="150" height="70" rx="6" fill="#fff4d6" stroke="#333333" />
<text x="290" y="258" text-anchor="middle" font-size="13" font-weight="bold" fill="#111111">7. Cascade</text>
<text x="290" y="278" text-anchor="middle" font-size="11" fill="#111111">Extend to the next tier</text>
<line x1="182" y1="105" x2="213" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="367" y1="105" x2="398" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="552" y1="105" x2="583" y2="105" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="660" y1="142" x2="660" y2="228" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="583" y1="265" x2="552" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<line x1="398" y1="265" x2="367" y2="265" stroke="#333333" stroke-width="1.5" marker-end="url(#arr3)" />
<text x="390" y="340" text-anchor="middle" font-size="12" fill="#111111">Results re-enter the assessment step, so the cycle repeats at a higher maturity target</text>
<text x="390" y="360" text-anchor="middle" font-size="12" fill="#111111">Each cascade step transfers the practice to the next tier, building self-sustaining capability</text>
</svg>

### Selecting Sub Tiers for Development

Development resources are finite. Not every weak supplier deserves investment, so selection weighs need against potential.

| Factor | Question |
| --- | --- |
| Strategic criticality | Is the part safety-critical, single-source, or long-lead? |
| Capability gap | How far is current maturity from the target? |
| Willingness | Does management commit resources and accept transparency? |
| Potential | Does the supplier have the technical base, finances, and market position to benefit? |
| Alternatives | How feasible and costly is switching to another source? |
| Relationship value | Does the supplier serve multiple buyers or offer unique technology? |

A prioritization score can combine these as:

$$P_j = \alpha \, C_j + \beta \, G_j + \gamma \, W_j - \delta \, A_j$$

where $C_j$ is criticality, $G_j$ is the capability gap, $W_j$ is willingness and potential, $A_j$ is availability of alternatives (a high value reduces the case for investment), and $\alpha, \beta, \gamma, \delta$ are weights. [Inference: the functional form and weights are illustrative and should be calibrated to the organization's strategy.]

A common decision pattern is:

| Situation | Typical Strategy |
| --- | --- |
| High criticality, large gap, high willingness | Intensive development |
| High criticality, small gap | Maintain and monitor, light-touch support |
| Low criticality, large gap, easy alternatives | Exit or replace over time |
| High criticality, large gap, low willingness | Escalate, require commitment, or begin dual-sourcing |
| Low criticality, small gap | Self-managed, periodic review |

### Delivery Models: Who Builds the Capability

Because the OEM lacks direct contracts below Tier 1, the delivery route matters.

| Model | Description | Advantages | Limitations |
| --- | --- | --- | --- |
| Direct OEM program | OEM engineers work with the sub tier, enabled by a direct or tripartite agreement | Highest control and expertise transfer | Resource-intensive, requires access rights |
| Tier 1-led cascade | Tier 1 develops its own suppliers using OEM-defined methods and targets | Scales through existing relationships | Depends on Tier 1 skill and motivation |
| Train-the-trainer | OEM trains Tier 1 staff, who then train sub tiers | Multiplies reach | Quality dilutes as it passes down |
| Third-party delivery | Consultants or training providers deliver programs | Flexible capacity and specialist knowledge | Cost, variable quality |
| Industry consortium or association | Several buyers fund shared programs for common suppliers | Shares cost, reduces duplicate demands on suppliers | Slower alignment, generic content |
| Public or institutional programs | Government, development agencies, or manufacturing extension services | Subsidized, local presence | Coverage varies by region |
| Supplier-to-supplier mentoring | Mature suppliers coach peers | Credible peer learning | Needs incentives and confidentiality safeguards |
| Digital learning | Online modules, virtual coaching, remote problem-solving support | Low cost, broad reach | Less effective for hands-on skills alone |

**Key Points**

- Most mature programs blend models, using direct involvement for the most critical sites and cascaded or collective delivery for the long tail.
- Whichever route is used, the program should specify the common methods, standards, and measures so that results are comparable across tiers.

### Intervention Toolkit

| Capability Area | Interventions | Example Outcome |
| --- | --- | --- |
| Quality system | Quality management system setup, gap closure to a recognized standard, internal audit training | Moves a site from Level 2 to Level 3 |
| Problem solving | 8D, A3, 5-Why, fishbone, structured root cause training with live cases | Fewer repeat failures |
| Process control | Process FMEA, control plans, statistical process control, measurement system analysis, process capability studies | Stable, capable processes |
| Special processes | Specialist coaching, accreditation preparation, parameter control, test coupon programs | Compliance with special process requirements |
| Lean and delivery | Value stream mapping, standard work, 5S, kanban, setup reduction, production planning | Shorter lead time, better on-time delivery |
| Traceability and data | Lot and serial tracking, barcode or scanning adoption, data format standards | Faster, complete genealogy responses |
| Change control | Training on notification and approval rules, templates, internal change boards | Fewer unnotified changes |
| Compliance and ethics | Labor and environmental management systems, grievance mechanisms, due diligence tooling | Better audit results, fewer violations |
| Cybersecurity | Baseline controls, awareness, secure data exchange practices | Lower information security exposure |
| Financial and commercial | Cost transparency, working capital support, fair payment terms, investment financing | Capacity to invest in improvements |
| Digital and automation | ERP or MES adoption, equipment monitoring, inspection automation | Data-driven control |
| Workforce | Skills matrices, apprenticeship, operator certification | Reduced dependency on individuals |
| Continuity | Business continuity planning, backup tooling, safety stock, alternate processes | Faster recovery |

### Capability Building Roadmap

A sub tier improvement plan usually progresses through phases.

| Phase | Typical Duration | Focus | Exit Criterion |
| --- | --- | --- | --- |
| Stabilize | Weeks to a few months | Containment, basic discipline, stop recurring escapes | Escapes under control, essential procedures followed |
| Standardize | A few months to a year | Documented processes, training, metrics, corrective action system | Consistent adherence, stable key metrics |
| Optimize | One to several years | Capability studies, lean, preventive systems | Quantitative control, sustained results |
| Partner | Ongoing | Joint innovation, mentor role | Supplier cascades practices to its own suppliers |

[Inference: Durations are indicative and depend on the starting maturity, the sector, and the resources applied.]

### Program Lifecycle

```mermaid
flowchart TD
    A["Identify sub tier population and risk"] --> B["Capability assessment and maturity scoring"]
    B --> C["Prioritize sites using criticality, gap, and potential"]
    C --> D{"Development decision"}
    D -->|"Invest"| E["Agree joint improvement plan, targets, and resources"]
    D -->|"Monitor"| F["Light-touch support and periodic review"]
    D -->|"Exit or dual-source"| G["Qualify alternative source"]
    E --> H["Deliver training, coaching, and projects"]
    H --> I["Track KPIs and milestone reviews"]
    I --> J{"Targets met?"}
    J -->|"No"| K["Adjust plan or escalate"]
    K --> H
    J -->|"Yes"| L["Standardize and transfer ownership to supplier"]
    L --> M["Re-score maturity and update risk profile"]
    M --> N["Extend practices to the next tier"]
    N --> A
    F --> A
    G --> A
```

### Contractual and Commercial Enablers

| Enabler | Purpose |
| --- | --- |
| Flow-down of development requirements | Obliges Tier 1 to apply defined methods, training, and targets to its suppliers |
| Quality agreements | Define expected maturity level, improvement milestones, and support |
| Tripartite or direct agreements | Give the OEM enforceable access to sub tier sites for development work |
| Investment and cost-sharing terms | Define who funds tooling, equipment, training, and certification |
| Volume commitments or long-term agreements | Give suppliers the confidence to invest |
| Gain-sharing | Shares savings from joint improvement projects |
| Payment terms and financing | Improve cash flow, enable capital spending (for example, supply chain finance) |
| Intellectual property terms | Clarify ownership of improvements and protect supplier know-how |
| Confidentiality | Protect commercial and technical information shared during development |
| Performance linkage | Ties business allocation to demonstrated improvement |
| Exit and transition rights | Allow orderly transfer if development fails |

Enforceability, cost-sharing structures, and competition-law implications vary by jurisdiction. This is not legal advice, and counsel should review actual terms.

### Investment and Return

Capability programs should be justified economically. A simple return measure is:

$$ROI = \frac{B - C}{C}$$

where $B$ is the quantified benefit (avoided cost of poor quality, reduced line-down, lower inspection cost, reduced expediting, avoided requalification) and $C$ is the total program cost (training, personnel time, tooling, travel, funding support).

For multi-year programs, discounting is appropriate:

$$NPV = \sum_{t=0}^{T} \frac{B_t - C_t}{(1 + r)^t}$$

where $r$ is the discount rate and $B_t$, $C_t$ are the benefits and costs in period $t$.

A cost-of-poor-quality view is also useful:

$$COPQ = C_{internal\ failure} + C_{external\ failure} + C_{appraisal} + C_{prevention}$$

Successful capability building typically shifts spend from failure and appraisal costs toward prevention, which lowers the total over time.

### Worked Example

**Scenario:** An OEM buys a hydraulic manifold assembly from a Tier 1 integrator. The integrator sources machined castings from a Tier 2 foundry-and-machining group, which in turn buys sand-cast blanks from a Tier 3 foundry. Escape data shows repeated porosity defects traced to the Tier 3 foundry.

1. **Assessment:** A maturity assessment of the Tier 3 foundry scores it at Level 2 in process control, Level 2 in quality system, and Level 1 in traceability. The target for this part family is Level 3 in each dimension.
2. **Gap calculation:** With weights of 0.45 for process control, 0.35 for quality system, and 0.20 for traceability, the gaps are 1, 1, and 2. The weighted gap is:

$$G = 0.45(1) + 0.35(1) + 0.20(2) = 0.45 + 0.35 + 0.40 = 1.20$$

3. **Prioritization:** The part is safety-relevant and the foundry is the only approved source for the pattern equipment, so criticality is high and alternatives are limited. Management is willing to engage. The decision is "Invest."
4. **Delivery model:** The OEM has no direct contract with the foundry, so the Tier 1 integrator and the Tier 2 group sign a tripartite development agreement with the OEM. The OEM provides a metallurgy specialist, the Tier 1 integrator provides project management, and the Tier 2 group provides machining feedback.
5. **Interventions:** The program includes gating and risers redesign using simulation, melt and degassing process control, a control plan with statistical process control on key parameters, 8D training for foundry staff, and introduction of lot-level traceability from heat to casting.
6. **Measurement:** Targets are a defined reduction in porosity reject rate, process capability above an agreed index, and a traceability test completed within a set time.
7. **Sustain and cascade:** After targets are met, the foundry's practices are documented, ownership transfers to the foundry's quality manager, and the foundry is coached to apply the same expectations to its own sand and alloy suppliers.
8. **Return:** The program cost includes specialist time, simulation, training, and equipment adjustments. Benefits include reduced scrap, fewer line-down events at the integrator, and lower incoming inspection effort. If benefits of $420,000 per year accrue against a first-year program cost of $150,000, the first-year return is:

$$ROI = \frac{420{,}000 - 150{,}000}{150{,}000} = 1.8$$

[Inference: figures are illustrative, and actual benefits depend on baseline defect costs and sustained results.]

**Output** (illustrative capability scorecard)

```text
Site: Tier 3 Sand Foundry
Starting maturity: Process control 2, Quality system 2, Traceability 1
Target maturity: 3 / 3 / 3
Weighted gap at start: 1.20
Delivery model: Tripartite development program with OEM specialist support
Status after 12 months: Process control 3, Quality system 3, Traceability 2
Next step: Complete traceability upgrade, begin cascade to alloy supplier
```

### Measuring Progress

| KPI | Definition |
| --- | --- |
| Maturity improvement | Change in maturity score by dimension over a period |
| Weighted gap reduction | Change in $G_j$ between assessments |
| Escape and defect trend | Defects per million, rejection rate, or customer complaints from the sub tier |
| Process capability | Capability indices on key characteristics |
| Corrective action effectiveness | Share of corrective actions with no recurrence |
| Delivery performance | On-time in-full rate and lead-time stability |
| Traceability performance | Time to complete a genealogy request and completeness |
| Audit performance | Trend in audit findings per audit, and repeat finding rate |
| Program coverage | Share of high-risk sub tier sites in an active development plan |
| Cascade penetration | Share of Tier 1 and Tier 2 suppliers actively developing their own suppliers |
| Training and certification | Number of staff trained or certified, and skills matrix coverage |
| Return on investment | Quantified benefit relative to program cost |
| Sustainment | Share of improvements still holding after a defined period |

Metrics should emphasize outcomes (reduced escapes, improved capability) rather than activities (courses delivered).

### Linkage with Audit, Approval, and Continuity Programs

| Related Activity | Interaction with Capability Building |
| --- | --- |
| Audit and assurance | Audit findings and maturity scores identify development targets, and development outcomes are verified by follow-up audits |
| Change approval and notification | Development programs teach change control discipline, and approved changes (such as new processes or equipment) are often outputs of improvement projects |
| Risk management | Capability gaps feed supplier risk scores, and capability improvements reduce risk ratings |
| Continuity planning | Building backup processes and inventory policies at sub tiers strengthens resilience |
| Sourcing strategy | Capability data informs whether to develop, dual-source, or exit |

### Challenges and Mitigations

| Challenge | Mitigation |
| --- | --- |
| No direct contract with sub tiers | Use flow-down obligations, tripartite agreements, and Tier 1-led cascades |
| Tier 1 reluctance to reveal or share sub tiers | Confidentiality safeguards, shared benefits, and clear business rationale |
| Supplier resource constraints | Financial support, cost sharing, and scheduling that respects capacity |
| Training that is not applied | On-the-job coaching, project-based learning, and follow-up verification |
| Dependence on key individuals | Documented standard work and skills matrices |
| Conflicting demands from multiple buyers | Collaborate through consortia and align requirements to common standards |
| Language and cultural differences | Local-language materials, local coaches, and culturally aware engagement |
| Perceived punitive intent | Frame development as partnership, separate development from penalty decisions, and acknowledge progress |
| Improvement that fades | Transfer ownership to the supplier, embed in management systems, and re-verify after set intervals |
| Competition-law sensitivity in shared programs | Limit shared information to quality and safety topics, and seek legal review in concentrated markets |
| Unequal benefit distribution | Gain-sharing and transparent investment agreements |

### Common Pitfalls

- **Treating development as an audit:** a fault-finding stance reduces openness and prevents learning.
- **Training without implementation:** classroom courses with no applied project rarely change results.
- **Investing in the wrong sites:** spending on low-criticality or unwilling suppliers wastes resources.
- **Ignoring the supplier's economics:** demanding improvements without volume, price, or payment support makes investment unviable.
- **One-size-fits-all programs:** failing to adapt content to maturity level and process type.
- **No cascade:** improving one tier while its suppliers remain weak moves the risk rather than reducing it.
- **Lack of ownership transfer:** buyer-driven projects collapse when buyer attention moves on.
- **Measuring activity instead of outcomes:** high training counts with no defect reduction.
- **Over-reliance on Tier 1 without oversight:** cascaded programs may exist only on paper without verification.
- **Poor documentation of gains:** without evidence, programs lose funding.
- **Conflicting requirements across buyers:** suppliers become overloaded when each customer demands its own methods.

### Implementation Checklist

1. Define the scope: tiers, part families, and capability dimensions covered.
2. Map the sub tier population and obtain site-level identification.
3. Establish a maturity model and assessment method, and train assessors.
4. Perform baseline assessments and calculate gaps.
5. Prioritize development using criticality, gap, potential, and alternatives.
6. Secure contractual enablers: flow-down, tripartite agreements, cost-sharing terms.
7. Choose delivery models per site (direct, Tier 1-led, third-party, consortium, digital).
8. Build joint improvement plans with measurable targets, owners, and timelines.
9. Deliver interventions with on-the-job coaching and applied projects.
10. Track KPIs and hold regular milestone reviews.
11. Re-score maturity, transfer ownership to the supplier, and verify sustainment.
12. Cascade expectations and methods to the next tier.
13. Quantify returns and report to management.
14. Feed results into audit planning, risk scoring, and sourcing decisions.

**Key Points**

- Capability building complements audit and approval rights by raising the competence of sub tiers rather than only checking and gating them.
- A maturity model and gap analysis allow targeted investment, and prioritization should weigh criticality, gap, willingness, potential, and available alternatives.
- Without direct contracts, delivery runs through Tier 1 cascades, tripartite agreements, third-party providers, consortia, and public programs, often blended by risk tier.
- Commercial enablers such as cost sharing, volume commitments, and fair payment terms often determine whether sub tiers can afford to improve.
- Lasting results depend on ownership transfer, embedded management systems, outcome-based metrics, and cascade to the next tier.
- Economic justification using ROI, NPV, and cost-of-poor-quality analysis helps sustain funding.

**Conclusion**

Sub tier capability building converts visibility and control into durable performance by developing the people, processes, systems, and finances of suppliers the buyer does not directly manage. It succeeds when investment is prioritized by risk and potential, delivered through contractual and cascaded channels, supported by commercial terms that make improvement viable, measured on outcomes, and extended tier by tier until the practices sustain themselves. Standards, program structures, and legal constraints vary by industry and jurisdiction, so program design should be validated with quality, procurement, and legal specialists.

**Related Topics**

- Sub tier audit and assurance programs
- Sub tier approval and change notification rights
- Flow-down clause drafting and verification
- Supplier development and mentoring programs
- Supplier maturity assessment models
- Corrective action and root cause problem solving (8D, A3)
- Supplier risk scoring and continuity planning
- Quality agreements and directed-buy arrangements
- Supply chain finance and supplier investment structures
- Lean and operational excellence for suppliers
- Supplier cybersecurity and compliance capability building