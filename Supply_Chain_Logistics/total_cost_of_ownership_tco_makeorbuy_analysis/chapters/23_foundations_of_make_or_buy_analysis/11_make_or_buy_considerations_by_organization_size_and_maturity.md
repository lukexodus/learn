## Make or Buy Considerations by Organization Size and Maturity


### Overview

The make-or-buy decision is not a fixed formula applied uniformly across all firms; the optimal weighting of decision criteria shifts systematically as an organization moves along two axes: **size** (headcount, revenue, balance sheet strength) and **maturity** (process formalization, governance sophistication, strategic clarity). A framework calibrated for a 15-person startup will produce misleading guidance if applied unmodified to a 5,000-employee enterprise, and vice versa. This section develops a contingency model for adjusting Total Cost of Ownership (TCO) and make-or-buy methodology to organizational context.

### Why Organizational Context Changes the Analysis

Three structural factors vary with size/maturity and directly alter TCO inputs:

- **Capital availability and cost of capital**: Early-stage organizations often face a higher effective cost of capital (equity dilution, restrictive debt covenants) than mature firms with investment-grade credit access. This raises the discount rate used in Net Present Value (NPV) comparisons of build vs. buy cash flows.
- **Overhead absorption**: A mature organization with existing shared services (IT operations, security, compliance) absorbs incremental "build" overhead at a lower marginal cost than a small organization that would need to stand up those functions from scratch.
- **Strategic risk tolerance**: Larger, more mature organizations typically have more diversified revenue streams and can tolerate a failed internal build with less existential risk; smaller organizations often cannot absorb a failed multi-quarter engineering investment.

### Segmentation Framework

**Key Points**

| Dimension | Startup / Early-Stage | Scale-up / Growth | Enterprise / Mature |
| --- | --- | --- | --- |
| Typical headcount | <50 | 50–1,000 | 1,000+ |
| Process formalization | Ad hoc, founder-driven | Emerging, some documented SOPs | Formal governance, PMO, ARB |
| Capital constraint | High (runway-limited) | Moderate | Low (relative to project size) |
| Core competency clarity | Often undefined or evolving | Defined but contestable | Well-defined, often codified in strategy docs |
| Vendor negotiating leverage | Low | Moderate | High (volume discounts, custom SLAs) |
| Switching cost tolerance | Low (need speed) | Moderate | Higher (can absorb migration projects) |
| Governance overhead per decision | Minimal | Growing | Substantial (procurement, legal, security review) |

### Startups and Early-Stage Organizations

**Dominant Considerations**

- **Runway preservation over long-run TCO**: A startup's effective planning horizon is often 12–24 months (until the next funding round or profitability milestone). A "buy" option with a lower net present cost over 5 years may still be preferred over a cheaper-in-year-3 "build" option because the near-term cash outflow determines survival.
- **Opportunity cost of engineering time is extreme**: Every engineer-month spent building non-differentiating infrastructure (e.g., an internal CRM, a payroll system) is an engineer-month not spent on the product that justifies the company's existence. The opportunity cost component of TCO dominates direct cost comparisons.
- **Absence of amortization base**: Fixed costs of building (initial licensing for dev tools, infrastructure setup, one-time integration cost) cannot be spread across a large user base or transaction volume, making the fixed-cost portion of build TCO disproportionately expensive per unit of value delivered.
- **Optionality preference**: Startups favor "buy" decisions that preserve pivot flexibility. Signing a long-term build commitment (in code, in team structure) reduces the ability to change direction, which is a hidden cost not always captured in a static TCO model.

**Typical Decision Rule**

$$\text{Buy if: } \frac{\text{Time-to-value}_{\text{buy}}}{\text{Time-to-value}_{\text{build}}} < 0.3 \text{ AND core-competency}_{\text{score}} < \text{threshold}$$

In practice this collapses to: *buy anything that is not the product itself*, unless a build is trivially fast (days, not weeks) using existing team skills.

**Practical Example**

A 12-person seed-stage SaaS company evaluating whether to build an internal analytics/BI layer versus subscribing to a third-party product:

- Build cost estimate: 2 engineers × 3 months = 6 engineer-months ≈ $90,000 in fully loaded cost, delaying the core product roadmap by a full quarter.
- Buy cost: $1,500/month subscription = $18,000/year.
- Even though the 5-year TCO of "build" might nominally break even against 5 years of subscription fees, the startup buys, because the 3-month roadmap delay risks missing a funding milestone — a risk with no clean dollar figure but an existential magnitude. `[Inference]` The precise breakeven point is illustrative; actual figures depend on team seniority mix and true opportunity cost of the delayed feature.

### Scale-ups and Growth-Stage Organizations

**Dominant Considerations**

- **Emerging core-competency clarity**: The organization has usually identified 2–4 areas of genuine differentiation and is starting to formalize a "build here, buy elsewhere" policy, but this policy is often contested internally (engineering wants to build; finance wants to buy).
- **Integration debt begins to matter**: Scale-ups have accumulated a portfolio of point solutions from the startup phase. A make-or-buy decision now must account for integration cost with existing systems, not just the standalone cost of the new component.
- **Vendor lock-in risk becomes visible**: Unlike a startup signing a first-year contract, a scale-up renewing or expanding a vendor relationship must weight switching costs more heavily, since data volume and process dependency have grown.
- **First formal procurement processes appear**: RFPs, competitive vendor bake-offs, and basic security review begin to add a governance cost line item to the buy-side TCO that did not exist at the startup stage.

**Typical Failure Mode**

`[Inference]` A common pattern observed in scale-up post-mortems is "premature build": a team with growing engineering headcount and improving morale decides to build a system (e.g., a custom feature-flagging service) primarily because it now *can*, not because a rigorous TCO analysis favors it. The unstated driver is often engineering retention/satisfaction rather than economic optimality — a legitimate but separate consideration that should be made explicit rather than hidden inside cost estimates.

**Adjustment to TCO Model**

Add an explicit **Integration Complexity Multiplier** ($IM$) to the buy-side TCO to reflect the scale-up's growing systems footprint:

$$TCO_{\text{buy, adjusted}} = TCO_{\text{buy, direct}} \times (1 + IM)$$

where $IM$ typically ranges 0.1–0.4 depending on the number of existing systems requiring integration (API middleware, data pipeline touchpoints, SSO/identity integration).

### Enterprise and Mature Organizations

**Dominant Considerations**

- **Formal governance overhead is a first-class cost**: Enterprise procurement, security review (SOC 2/ISO 27001 audits of vendors), legal contract negotiation, and architecture review boards (ARBs) add measurable cycle time and headcount cost to every buy decision. This is frequently underestimated in naive TCO models that only compare license fees to engineering salaries.
- **Sunk investment in existing platforms**: Mature organizations often have significant sunk investment in internal platforms (data lakes, internal developer platforms, proprietary middleware). A build decision can leverage this sunk investment, lowering marginal build TCO relative to a greenfield comparison; conversely, a buy decision may require costly bridging integration to legacy systems.
- **Strategic control and IP considerations dominate for core systems**: For systems touching regulated data, proprietary algorithms, or genuine competitive differentiation, enterprises frequently accept a *higher* TCO for "build" in exchange for full control over the roadmap, data residency, and IP ownership — a rational deviation from pure lowest-TCO optimization.
- **Vendor concentration risk and negotiating leverage cut both ways**: Enterprises can negotiate favorable custom SLAs and volume pricing (lowering buy-side TCO), but overreliance on a small number of strategic vendors introduces concentration risk that should be reflected as a qualitative risk-adjustment overlay on the quantitative TCO.
- **Multi-year amortization changes the calculus**: With planning horizons of 5–10 years and stable capital budgets, high fixed build costs amortize favorably, which can flip the buy/build breakeven point compared to a startup evaluating the identical technology.

**Typical Decision Rule**

Enterprises typically formalize decision matrices weighting multiple factors beyond raw TCO:

$$\text{Score} = w_1 \cdot \text{TCO}_{\text{norm}} + w_2 \cdot \text{StrategicControl} + w_3 \cdot \text{RiskProfile} + w_4 \cdot \text{TimeToMarket}$$

with weights ($w_1..w_4$) set by governance policy rather than by the individual project team, ensuring consistency across the portfolio of make-or-buy decisions.

**Practical Example**

A mature financial services firm evaluating whether to build an internal fraud-detection model versus licensing a vendor platform:

- Vendor buy-side TCO appears lower on a 3-year horizon ($2.4M licensing + integration vs. $3.1M in-house build).
- However, regulatory requirements mandate full model explainability and auditability of decision logic — a control the firm judges easier to guarantee with an in-house build.
- The firm accepts the higher nominal TCO of "build" because the RiskProfile and StrategicControl weighted terms outweigh the raw cost differential. `[Inference]` The specific weighting is policy-dependent and varies significantly by regulatory jurisdiction and internal risk appetite.

### Cross-Cutting Adjustment Factors

**Key Points**

Regardless of segment, three adjustment factors should be layered onto the base TCO model when organizational maturity changes:

1. **Governance Cost Curve**: Governance overhead per decision rises roughly monotonically with maturity but plateaus once procurement and ARB processes are standardized. Model this as a step function rather than linear, since the largest jump occurs when an organization first introduces formal procurement (often at 100–300 employees).
2. **Core Competency Redefinition Frequency**: Startups redefine "what is core" frequently (sometimes quarterly, tied to pivots); enterprises redefine it rarely (annually or during major strategic reviews, e.g., M&A). A make-or-buy policy should specify a review cadence appropriate to this frequency, since a "build" decision correctly made under one core-competency definition can become incorrect under a redefinition.
3. **Talent Market Position**: Ability to hire and retain engineers with the specific skill set required for a build option varies by organizational brand and compensation competitiveness, independent of raw size. `[Speculation]` Some practitioners argue this factor is increasingly decoupled from company size due to remote work normalizing access to specialized talent pools, though this remains debated.

### Decision Flow by Organizational Stage

```mermaid
flowchart TD
    A[Identify Candidate System/Capability] --> B{Organization Stage?}
    B -->|Startup| C[Weight: Speed, Runway, Opportunity Cost]
    B -->|Scale-up| D[Weight: Integration Complexity, Emerging Core Competency]
    B -->|Enterprise| E[Weight: Governance, Strategic Control, Amortization Horizon]
    C --> F{Time-to-value gap large?}
    F -->|Yes| G[Buy]
    F -->|No| H[Evaluate further]
    D --> I{Fits defined core competency?}
    I -->|Yes| J[Lean Build, adjust for Integration Multiplier]
    I -->|No| K[Buy, negotiate integration terms]
    E --> L{Strategic Control or Regulatory Need High?}
    L -->|Yes| M[Build, accept TCO premium]
    L -->|No| N[Buy, leverage negotiating scale]
    G --> O[Document Decision Rationale]
    H --> O
    J --> O
    K --> O
    M --> O
    N --> O
```

### Illustrative Diagram: TCO Weighting Shift Across Maturity

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<text x="350" y="25" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Relative Weight of Decision Factors by Maturity (svg_diagram)</text>
<line x1="60" y1="360" x2="640" y2="360" stroke="#333" stroke-width="2" />
<line x1="60" y1="360" x2="60" y2="50" stroke="#333" stroke-width="2" />
<text x="350" y="400" font-size="13" text-anchor="middle" fill="#333">Organizational Maturity →</text>
<text x="25" y="200" font-size="13" text-anchor="middle" fill="#333" transform="rotate(-90 25 200)">Relative Weight</text>

<text x="130" y="380" font-size="12" text-anchor="middle" fill="#333">Startup</text>

<text x="350" y="380" font-size="12" text-anchor="middle" fill="#333">Scale-up</text>

<text x="570" y="380" font-size="12" text-anchor="middle" fill="#333">Enterprise</text>

<polyline points="60,140 130,120 350,220 570,300 640,320" fill="none" stroke="#d62728" stroke-width="3" />
<text x="645" y="325" font-size="11" fill="#d62728">Opportunity Cost</text>
<polyline points="60,340 130,330 350,260 570,150 640,110" fill="none" stroke="#1f77b4" stroke-width="3" />
<text x="645" y="108" font-size="11" fill="#1f77b4">Governance Overhead</text>
<polyline points="60,300 130,290 350,180 570,140 640,130" fill="none" stroke="#2ca02c" stroke-width="3" />
<text x="645" y="132" font-size="11" fill="#2ca02c">Strategic Control</text>
<polyline points="60,80 130,90 350,150 570,220 640,250" fill="none" stroke="#ff7f0e" stroke-width="3" />
<text x="645" y="253" font-size="11" fill="#ff7f0e">Speed / Time-to-Value</text>
</svg>

### Common Pitfalls Across All Stages

- **Applying a static TCO template unchanged as the organization grows**: A model built for a 20-person team's decisions becomes systematically biased once the organization reaches 500 people, typically under-weighting governance cost and over-weighting raw engineering salary cost.
- **Ignoring the discount rate implications of capital cost differences**: Using a uniform discount rate (e.g., 10%) for both a cash-constrained startup and a mature firm with access to cheap capital produces distorted NPV comparisons; the startup's effective hurdle rate is often materially higher.
- **Treating "core competency" as static**: Especially relevant for scale-ups; a capability correctly classified as non-core at the seed stage may become core after a strategic pivot, requiring re-evaluation of prior buy decisions (a phenomenon sometimes called "buy-then-build reversal"). `[Unverified]` The frequency of such reversals in practice has not been rigorously benchmarked across industries and is based on practitioner reports rather than systematic study.

**Next Steps**

- TCO Model Components: Direct Costs, Indirect Costs, and Opportunity Costs
- Vendor Lock-In and Switching Cost Quantification
- Governance Frameworks for Recurring Make-or-Buy Decisions (Architecture Review Boards)
- Core Competency Identification Frameworks (e.g., VRIO analysis applied to build/buy)
- Discount Rate Selection for Build vs. Buy NPV Comparisons
- Post-Decision Review Cadences and Buy-Then-Build Reversal Triggers