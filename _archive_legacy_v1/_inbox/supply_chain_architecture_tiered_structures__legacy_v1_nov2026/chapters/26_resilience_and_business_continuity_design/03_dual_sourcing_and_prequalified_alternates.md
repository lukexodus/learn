## Dual Sourcing and Prequalified Alternates


### Introduction and Scope

**Dual sourcing** is the practice of qualifying and actively using two suppliers (or two production sites) for the same item, so that the loss of either one does not stop supply. **Prequalified alternates** are suppliers or sites that have completed the technical, quality, regulatory, and commercial approval steps *before* a disruption occurs, so they can be activated quickly when needed. Dual sourcing is the active form of the strategy, since both sources ship volume continuously. A prequalified alternate is often the standby form, since the alternate ships small, periodic, or zero volume while remaining ready.

Both are **structural redundancy levers**. They differ from the other pre-positioned levers in the following way:

- **Strategic inventory** buys time and is consumed.
- **Capacity reservation** buys a contractual claim on flow rate.
- **Dual sourcing and prequalified alternates** buy an *independent path* with approved status, which removes the qualification delay that normally dominates recovery time.

A **tiered supply structure** organizes suppliers by contractual distance from the focal firm (OEM or brand owner): Tier-1 suppliers sell directly to the focal firm, Tier-2 suppliers sell to Tier-1, and so on to raw materials. Dual sourcing at Tier-1 does not guarantee independence below it. Two Tier-1 suppliers that buy the same input from the same Tier-2 plant are a single source in practice. The strategy must therefore be evaluated across tiers, at the bill-of-materials level.

### Foundational Concepts

#### Sourcing Strategy Spectrum

| Strategy | Description | Resilience | Commercial leverage |
| --- | --- | --- | --- |
| Sole source (by design) | One supplier chosen deliberately | Lowest | Highest volume leverage, highest dependence |
| Single source (by circumstance) | One qualified supplier because alternates were never developed | Lowest | Weak negotiating position |
| Dual source, split award | Two suppliers share volume (for example 70/30 or 50/50) | High | Moderate, with competitive tension |
| Dual source, primary and secondary | One supplier holds most volume, a second holds a smaller share | High | Strong primary leverage, secondary kept warm |
| Multi-source pool | Three or more qualified suppliers with variable allocation | Highest | Lowest per-supplier volume |
| Prequalified standby | Alternate approved but at zero or token volume | Medium to high, depending on readiness | Highest volume leverage retained |
| Parallel development | Alternate is in qualification but not approved | Low until approved | Same as sole source until complete |

#### What "Qualified" Means

A supplier is **qualified** for an item when it has passed all gates required to ship that item into the buyer's product. Gates differ by industry, but commonly include:

| Gate | Examples |
| --- | --- |
| Technical | Drawing or specification conformance, process capability, test results, first-article inspection |
| Quality system | Quality-management certification, process audits, control plans |
| Regulatory | Site approval, filings, change notifications, customer or authority approval (very significant in regulated products) |
| Commercial | Price, terms, capacity commitment, intellectual-property and tooling arrangements |
| Logistics | Packaging, lead time, incoterms, customs readiness |
| Information | Master data setup, electronic data interchange, labeling and traceability |
| Risk and compliance | Financial screening, sanctions screening, social and environmental compliance, cyber posture |

A supplier that has passed every gate once, but has not produced the item in a long time, may hold an *expired or degraded* qualification. Qualification status is not permanent.

#### Qualification Lead Time as the Core Variable

The central quantity in this topic is the **time-to-qualify**, $\tau_q$: the time needed to move an alternate from unapproved to shipping. It enters the resilience analysis directly through the effective time-to-survive.

Let inventory cover be $C = I/\bar d$ days. Let the alternate supply a share $r$ of demand after a ramp time $\tau$ (modeled as a step). Before $\tau$, inventory is drawn at the full rate. After $\tau$, it is drawn at $(1-r)$ of demand:

$$TTS_{eff} = \begin{cases} C & C \le \tau \\ \tau + \dfrac{C - \tau}{1 - r} & C > \tau,\; r < 1 \end{cases}$$

For an *unqualified* alternate, $\tau = \tau_q$, which is often months and exceeds any practical inventory cover, so the alternate contributes nothing to survival. For a *prequalified* alternate, $\tau$ is only the ramp time (order placement, material procurement, production scheduling, shipping), typically days to weeks. The entire value of prequalification is the reduction of $\tau$ from $\tau_q$ to the ramp time [Inference: actual values depend on industry and item].

**Example: Value of Prequalification**

Daily demand is 500 units, inventory cover is $C = 30$ days, and the alternate would cover $r = 0.6$ of demand. The primary's expected time-to-recover is 90 days.

| Case | Ramp $\tau$ | $TTS_{eff}$ | Gap vs. 90 days |
| --- | --- | --- | --- |
| No alternate | n/a | 30 days | 60 days |
| Alternate not yet qualified ($\tau_q = 120$ days) | 120 | 30 days (alternate arrives after stock-out) | 60 days |
| Prequalified alternate, ramp 14 days | 14 | $14 + (30-14)/0.4 = 54$ days | 36 days |
| Prequalified alternate, ramp 7 days | 7 | $7 + (30-7)/0.4 = 64.5$ days | 25.5 days |

The unqualified alternate is worth nothing in a 90-day outage because it arrives after the buffer is gone. Cutting ramp from 14 to 7 days adds 10.5 days of survival.

### When to Dual Source: Selection Criteria

Dual sourcing carries real costs, so it is applied selectively.

#### Candidate Screening

| Factor | Favors dual sourcing | Favors single sourcing |
| --- | --- | --- |
| Criticality | Production stops without the item | Item is easily substituted or non-critical |
| Supply risk | Supplier or region has high disruption likelihood | Supplier is stable and diversified |
| Time-to-qualify an alternate | Long, so alternates must be prepared early | Short, so alternates can be found on demand |
| Switching cost | Tooling, regulatory filing, or IP lock-in | Standard catalog part |
| Volume | High enough that split volumes remain economic | Volume too low to interest two suppliers |
| Scale economies | Weak or moderate | Strong; split volume raises unit cost sharply |
| Learning effects | Mature process | Steep learning curve where split volume slows improvement |
| Specification | Standardized or multi-source specification | Proprietary supplier-specific design |

A practical screen is the **criticality-by-supply-risk matrix**. Items that are both high-criticality and high-risk are candidates for active dual sourcing or at least a warm prequalified alternate. Items that are high-criticality but low-risk are candidates for a cold or warm standby. Low-criticality items rarely justify the cost.

#### Economic Framework

The decision balances standing cost against avoided loss.

**Standing costs of dual sourcing:**

| Cost element | Description |
| --- | --- |
| Qualification cost | Engineering, testing, audits, regulatory filings (one-time per alternate) |
| Maintenance of qualification | Periodic production runs, re-audits, re-validation |
| Price premium | Loss of volume discount; often a premium at the secondary supplier |
| Tooling duplication | Second tool set, or cost to transfer tooling |
| Management overhead | Two relationships, two quality systems, two sets of master data |
| Quality variation | Differences between suppliers that must be controlled |
| Inventory | Possible additional safety stock because of two lead times |

**Avoided loss:** the reduction in expected and tail loss from a disruption.

Define annual standing cost $K$, disruption frequency $\lambda$ per year, and daily margin at risk $m_d$. Without an alternate, an outage of duration $T$ causes loss of about $m_d \cdot \max(0, T - C)$. With a prequalified alternate covering share $r$ after ramp $\tau$, loss becomes about $m_d \cdot \max(0, T - TTS_{eff})\cdot(1-r)$ for the post-ramp period, plus any pre-ramp shortfall (zero when $C \ge \tau$).

A simplified net annual benefit is:

$$NB = \lambda\,\Big(E[L_{no\ alt}] - E[L_{alt}]\Big) - K$$

**Example: Payoff of a Warm Alternate**

- Daily margin at risk: $20,000
- Outage frequency $\lambda = 0.1$ per year
- Outage duration $T$ fixed at 90 days for illustration
- Inventory cover $C = 30$ days, so no-alternate loss $= 20{,}000 \times (90 - 30) = \$1{,}200{,}000$
- With a prequalified alternate at $r = 0.6$ and ramp $\tau = 14$ days: $TTS_{eff} = 54$ days, so the stock-out period is $90 - 54 = 36$ days, at 40% of demand unserved after the ramp (since supply covers 60%). Residual loss $\approx 20{,}000 \times 36 \times 0.4 = \$288{,}000$ (approximation: the unserved share after the alternate starts is $1 - r$)
- Avoided loss per event: $1{,}200{,}000 - 288{,}000 = \$912{,}000$
- Expected annual avoided loss: $0.1 \times 912{,}000 = \$91{,}200$

If the standing cost of keeping the alternate warm is $60,000 per year, net benefit is about $31,200 per year on expected value. If it is $120,000, expected value is negative, and the case rests on tail risk, contractual penalties, or customer loss. The inputs are illustrative [Inference], and the decision should account for tail measures such as CVaR rather than the mean alone.

### Allocation Design

#### Split Ratio Choices

| Split | Typical rationale | Watch-outs |
| --- | --- | --- |
| 50/50 | Equal capability; maximum redundancy | Highest loss of scale; slowest learning at each |
| 70/30 | Primary retains leverage; secondary is meaningful | Secondary may have too little volume to stay engaged |
| 80/20 | Cost-focused; secondary kept active | Secondary may not scale rapidly; capacity may be small |
| 90/10 or less | Token volume to keep qualification alive | Secondary may deprioritize the buyer; capacity may be unproven |
| 100/0 (standby) | Maximum scale with primary | Alternate readiness decays; capacity never exercised |

A key point is that the **secondary's demonstrated capacity** limits the real resilience. A 90/10 split with a supplier whose maximum surge capacity is 20% of demand yields at most 20% coverage in a crisis, regardless of contract language.

#### Scaling Capability Constraint

The share an alternate can deliver in a crisis is limited by:

$$r_{max} = \min\left(\frac{K_{alt}^{spare}}{\bar d},\ \frac{K_{material}}{\bar d},\ \frac{K_{logistics}}{\bar d}\right)$$

where $K_{alt}^{spare}$ is the alternate's surge production capacity, $K_{material}$ is the input material it can secure, and $K_{logistics}$ is the transport capacity available. Qualified status does not create capacity, so surge capacity must be verified separately (see the capacity-verification practices below).

#### Dynamic Allocation Rules

| Rule | Description | Use |
| --- | --- | --- |
| Fixed split | Percentages set annually | Simple; stable |
| Performance-based | Shift share based on scorecards | Creates competitive tension |
| Cost-based | Allocate to lowest total cost within limits | Cost focus; risk of drifting to single source |
| Risk-triggered | Shift volume when risk indicators rise | Needs reliable early-warning signals |
| Minimum-share floor | Guarantee each source at least $x\%$ | Preserves qualification and engagement |
| Capacity-proportional | Allocate in proportion to verified capacity | Aligns with surge capability |

The minimum-share floor is commonly used to prevent the cost-based rule from collapsing a dual-source design into a single source.

### Prequalified Alternates

#### Readiness Levels

| Level | Description | Typical activation time | Standing cost |
| --- | --- | --- | --- |
| Active | Ships continuous meaningful volume | None | Highest (volume premium) |
| Hot standby | Ships token volume regularly; fully tooled and staffed | Days | High |
| Warm standby | Qualified, produces periodically (for example one run per quarter) | Weeks | Medium |
| Cold standby | Qualified on paper or lapsed; no recent production | Weeks to months | Low |
| Identified | Screened and known but not qualified | Months or longer | Very low |
| Dormant tooling | Tooling stored or duplicated; no active site | Weeks to months | Low to medium |

Activation times vary by industry. A stamped bracket may be switched in days, while an aircraft engine casting or a pharmaceutical active ingredient can take many months or years because of certification and regulatory approval [Inference].

#### Qualification Decay

Qualification degrades without use. Reasons include process drift, staff turnover, equipment changes, expired certifications, and regulatory expiry of site status. A simple model treats the probability that an alternate is *ready* at a given time since its last production run $u$ as declining:

$$P_{ready}(u) = e^{-u/\theta}$$

where $\theta$ is a decay time constant for that item and supplier. This is an illustrative model, not an empirically validated standard [Inference], but it motivates a *maximum interval* between production runs.

**Example: Choosing a Run Interval**

Suppose $\theta = 12$ months and the policy requires $P_{ready} \ge 0.85$. Then:

$$u_{max} = -\theta \ln(0.85) = 12 \times 0.1625 \approx 1.95 \text{ months}$$

A refresh run roughly every two months would be required under these assumptions. In reality, the interval should be set from observed ramp-up problems in drills and from the regulatory or customer requirements for that item.

#### Keeping Alternates Alive

| Practice | Purpose |
| --- | --- |
| Periodic production runs | Maintain process capability and staff skills |
| Token volume awards | Keep the alternate engaged and the commercial relationship active |
| Scheduled re-audits | Confirm quality system and equipment condition |
| Drawing and specification sync | Ensure the alternate builds to the current revision |
| Tooling inspection | Confirm tooling condition and location |
| Certification tracking | Prevent regulatory or standards lapses |
| Joint continuity exercises | Test communication and ramp-up |
| Material pre-positioning | Hold qualified raw material or components at or near the alternate |
| Master data readiness | Keep item, vendor, and logistics data configured so ordering is a routine action |

### Qualification Process

#### Stages

| Stage | Activities | Typical output |
| --- | --- | --- |
| 1. Identify | Market scan, supplier database, referrals, industry directories | Longlist |
| 2. Screen | Financial, capability, risk, and compliance screening | Shortlist |
| 3. Assess | Questionnaire, onsite audit, capacity review, sub-tier review | Assessment report and gap list |
| 4. Technical qualification | Samples, first-article inspection, process capability, testing | Technical approval |
| 5. Regulatory and customer approval | Filings, notifications, customer sign-off where required | Approval records |
| 6. Commercial setup | Contract, price, flexibility terms, tooling terms | Signed agreement |
| 7. Pilot and ramp | Pilot lots, initial production runs, yield stabilization | Production approval |
| 8. Maintain | Periodic runs, monitoring, re-audit | Ongoing qualified status |

#### Accelerating Qualification

| Technique | Mechanism |
| --- | --- |
| Design standardization | Open or multi-source specifications reduce supplier-specific engineering |
| Parallel rather than sequential steps | Run commercial, technical, and regulatory tracks concurrently |
| Pre-approved supplier lists | Maintain a list of suppliers that already meet quality-system and compliance gates |
| Shared test plans | Use standard test protocols so results transfer across suppliers |
| Tooling transfer rights | Contractual right to move tooling to an alternate |
| Regulatory strategy | Where permitted, file alternate sites or sources in advance so approval is already in place (rules differ by jurisdiction and product) |
| Documented process knowledge | Technical data packages reduce knowledge-transfer time |
| Dual-qualified designs | Engineer the product to accept parts from two sources from the start |

#### Qualification Planning as Critical Path

```mermaid
gantt
    title Illustrative Qualification Timeline for an Alternate Source
    dateFormat  YYYY-MM-DD
    axisFormat  %b
    section Screening
    Identify and screen suppliers      :a1, 2027-01-04, 30d
    Onsite assessment                  :a2, after a1, 21d
    section Technical
    Samples and first article          :b1, after a2, 45d
    Process capability and testing     :b2, after b1, 45d
    section Approval
    Regulatory and customer approval   :c1, after a2, 120d
    section Commercial
    Contract and tooling terms         :d1, after a2, 45d
    section Ramp
    Pilot lots and yield stabilization :e1, after b2, 60d
    Production approval                :milestone, e2, after e1, 0d
```

The durations are illustrative. In practice, the regulatory track often defines the critical path, which is why parallel execution and early filing matter.

### Independence: Making Dual Sourcing Real

#### Hidden Dependencies

Two sources are *independent* only if they do not share the failure causes that matter. Common sources of hidden coupling:

| Coupling type | Example |
| --- | --- |
| Shared sub-tier supplier | Both Tier-1 suppliers buy a key sub-component from the same Tier-2 plant |
| Shared geography | Both sites sit in the same seismic zone, flood plain, or typhoon track |
| Shared infrastructure | Same power grid, port, or water source |
| Shared ownership | The two suppliers are subsidiaries of one parent with centralized decision-making |
| Shared financial dependency | Both rely on the same lender or on the buyer for most of their revenue |
| Shared logistics | Same carrier, route, or transshipment hub |
| Shared process or tooling vendor | Both depend on the same equipment or software vendor |
| Shared labor market | Both draw from one regional labor pool affected by strikes or shortages |
| Shared policy exposure | Both subject to the same tariff, export-control, or sanctions regime |

#### Common-Cause Modeling

For two sources with individual failure probability $p$, let a common-cause fraction $\beta$ be the proportion of failures that affect both at once. The joint failure probability is approximately:

$$P_{both} \approx \beta\,p + \big[(1-\beta)\,p\big]^2$$

**Example: Effect of Common Cause**

With $p = 0.05$ per year:

- $\beta = 0$: $P_{both} = 0.0025$
- $\beta = 0.2$: $P_{both} = 0.01 + (0.04)^2 = 0.0116$
- $\beta = 0.4$: $P_{both} = 0.02 + (0.03)^2 = 0.0209$

At $\beta = 0.4$ the joint failure probability is about 8.4 times the independent case. This model is borrowed from reliability engineering, and the parameter values are illustrative [Inference].

#### Effective Number of Independent Sources

Concentration at a sub-tier can be measured with the Herfindahl-Hirschman Index of the *ultimate* sources $s_i$ across all paths:

$$HHI = \sum_i s_i^2, \qquad N_{eff} = \frac{1}{HHI}$$

**Example: Hidden Sub-Tier Coupling**

A buyer splits volume 50/50 between Supplier A and Supplier B. Both buy a critical sub-component from Tier-2 Plant X. Counting only Tier-1, $N_{eff} = 2$. Counting the ultimate source of the sub-component, Plant X supplies 100% of the sub-component, so $HHI = 1$ and $N_{eff} = 1$ for that input. The dual sourcing protects against Tier-1 failure but not against loss of Plant X.

(svg_diagram) Illustration of real versus apparent dual sourcing:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 340" width="760" height="340" role="img" font-family="sans-serif" font-size="12">
<title>Apparent vs. Real Dual Sourcing (svg_diagram)</title>
<text x="380" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="currentColor">Apparent vs. Real Dual Sourcing (svg_diagram)</text>
<text x="180" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Apparent dual source</text>
<text x="580" y="52" text-anchor="middle" font-weight="bold" fill="currentColor">Real dual source</text>
<rect x="150" y="70" width="60" height="34" rx="5" fill="#d9534f" fill-opacity="0.25" stroke="currentColor" />
<text x="180" y="92" text-anchor="middle" fill="currentColor">T2 X</text>
<rect x="60" y="150" width="70" height="34" rx="5" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="95" y="172" text-anchor="middle" fill="currentColor">T1 A</text>
<rect x="230" y="150" width="70" height="34" rx="5" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="265" y="172" text-anchor="middle" fill="currentColor">T1 B</text>
<rect x="130" y="250" width="100" height="34" rx="5" fill="#f0ad4e" fill-opacity="0.25" stroke="currentColor" />
<text x="180" y="272" text-anchor="middle" fill="currentColor">OEM</text>
<line x1="165" y1="104" x2="105" y2="148" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="195" y1="104" x2="255" y2="148" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="100" y1="184" x2="155" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="260" y1="184" x2="205" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<text x="180" y="320" text-anchor="middle" fill="currentColor">Shared Tier-2 plant: one failure stops both</text>
<rect x="470" y="70" width="60" height="34" rx="5" fill="#5cb85c" fill-opacity="0.25" stroke="currentColor" />
<text x="500" y="92" text-anchor="middle" fill="currentColor">T2 X</text>
<rect x="630" y="70" width="60" height="34" rx="5" fill="#5cb85c" fill-opacity="0.25" stroke="currentColor" />
<text x="660" y="92" text-anchor="middle" fill="currentColor">T2 Y</text>
<rect x="460" y="150" width="70" height="34" rx="5" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="495" y="172" text-anchor="middle" fill="currentColor">T1 A</text>
<rect x="630" y="150" width="70" height="34" rx="5" fill="#4a90d9" fill-opacity="0.2" stroke="currentColor" />
<text x="665" y="172" text-anchor="middle" fill="currentColor">T1 B</text>
<rect x="530" y="250" width="100" height="34" rx="5" fill="#f0ad4e" fill-opacity="0.25" stroke="currentColor" />
<text x="580" y="272" text-anchor="middle" fill="currentColor">OEM</text>
<line x1="498" y1="104" x2="496" y2="148" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="662" y1="104" x2="664" y2="148" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="500" y1="184" x2="555" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<line x1="660" y1="184" x2="605" y2="248" stroke="currentColor" stroke-width="2" marker-end="url(#a3)" />
<text x="580" y="320" text-anchor="middle" fill="currentColor">Independent paths down to Tier-2</text>
</svg>

#### Extending Independence Downstream

| Mechanism | Description |
| --- | --- |
| Flow-down clauses | Require each Tier-1 to maintain independent sources for named critical sub-components |
| Directed buy | Focal firm contracts the sub-tier supplier directly and consigns the item to Tier-1 |
| Sub-tier disclosure | Require site-level disclosure of critical Tier-2 and Tier-3 sources |
| Approved sub-tier lists | Specify the sub-tier suppliers each Tier-1 may use, with diversity requirements |
| Joint dual-qualification | Both Tier-1 suppliers qualify two independent Tier-2 sources |
| Sub-tier buffer ownership | Focal firm funds buffers held at a sub-tier site or neutral warehouse |

### Contract and Commercial Design

#### Contract Terms Checklist

| Term | Purpose |
| --- | --- |
| Minimum volume or token award | Keeps the alternate engaged and qualification current |
| Surge capacity commitment | Defines maximum additional volume and notice period |
| Reservation fee (if any) | Pays for held capacity; see capacity reservation practices |
| Price and index mechanism | Preserves incentives; avoids punitive pricing at the alternate |
| Flex bands | Allows volume shifts between suppliers within defined limits |
| Exclusivity carve-outs | Permits the secondary relationship despite exclusivity clauses |
| Tooling ownership and release | Allows transfer of buyer-owned tooling to an alternate |
| Intellectual property and data rights | Allows technical data to be shared with the alternate |
| Qualification maintenance obligations | Requires periodic runs, audits, and change notification |
| Change notification | Requires advance notice of process, site, or sub-tier changes |
| Allocation priority | Defines priority during shortages |
| Notification and communication | Incident notification windows and escalation contacts |
| Termination and transition | Transition assistance and last-time-buy rights |

This is a design checklist and not legal advice. Enforceability and standard terms vary by jurisdiction. Coordination among competing suppliers, or information sharing among them, may raise competition-law questions that require legal review.

#### Managing the Secondary Supplier Relationship

A secondary supplier with a small share has little reason to prioritize the buyer during a shortage, when other customers are also calling. Approaches that improve the odds of attention:

- Award a *meaningful* share, not a token share, for critical items.
- Provide forecasts and long-range plans so the alternate can plan capacity.
- Offer fair pricing during normal operations so the alternate is not a loss-making customer.
- Include allocation-priority terms where feasible.
- Maintain executive-level relationships.
- Consider co-investment in capacity or tooling.

### Design-Side Enablers

Engineering decisions determine how easy dual sourcing is.

| Enabler | Effect |
| --- | --- |
| Standard or open specifications | Multiple suppliers can build to the same specification without proprietary knowledge |
| Interface standardization | Parts from different suppliers are interchangeable |
| Modular architecture | A module can be sourced differently without redesigning the whole product |
| Tolerance and material flexibility | Approved material and process alternatives widen the supplier pool |
| Form-fit-function interchangeability rules | Defined acceptance criteria for substitute parts |
| Platform commonality | One alternate supports many products, which raises volume and justifies qualification |
| Engineering-change readiness | Streamlined change process shortens alternate approval |

Where a part is genuinely supplier-specific (proprietary process or unique tooling), the practical options are tooling duplication, long-term agreements with capacity reservation, redesign, or strategic inventory, because a second source may be impractical.

### Decision Framework

#### Selection Flow

```mermaid
flowchart TD
    A["Critical item identified"] --> B{"Production stops if supply is lost?"}
    B -- "No" --> C["Standard sourcing; monitor"]
    B -- "Yes" --> D{"Time-to-qualify an alternate longer than Time-to-Survive?"}
    D -- "No" --> E["Identify alternates; qualify on demand; keep screening current"]
    D -- "Yes" --> F{"Specification open or multi-sourceable?"}
    F -- "Yes" --> G{"Volume large enough to split?"}
    F -- "No" --> H["Duplicate tooling, long-term agreement, redesign, or strategic stock"]
    G -- "Yes" --> I["Active dual source with minimum-share floor"]
    G -- "No" --> J["Prequalified warm or hot standby with token volume"]
    I --> K{"Sources independent down to critical sub-tiers?"}
    J --> K
    K -- "No" --> L["Flow-down clauses, directed buy, or diverse sub-tier sources"]
    K -- "Yes" --> M["Verify surge capacity and ramp time through a drill"]
    L --> M
    M --> N["Maintain qualification: periodic runs, audits, monitoring"]
    H --> N
    E --> N
```

#### Activation Workflow

```mermaid
sequenceDiagram
    participant MON as Risk Monitoring
    participant PLN as Planning
    participant GOV as Crisis Governance
    participant SRC as Sourcing
    participant ALT as Alternate Supplier
    participant QA as Quality
    MON->>PLN: Disruption signal at primary source
    PLN->>GOV: Exposure, cover days, shortfall forecast
    GOV->>SRC: Authorize volume shift to alternate
    SRC->>ALT: Issue orders under pre-agreed flex terms
    ALT-->>PLN: Confirm capacity and ramp schedule
    ALT->>QA: First lots with enhanced inspection
    QA-->>PLN: Release status and quality findings
    PLN->>GOV: Updated coverage and recovery forecast
    GOV->>SRC: Expand, hold, or revert allocation
```

### Verification: Proving the Alternate Works

A prequalified alternate that has never been exercised is a hypothesis. Verification practices:

| Practice | What it measures |
| --- | --- |
| Surge drill | Request a defined increase in volume and measure ramp time and quality |
| Switch drill | Shift a portion of production to the alternate for a limited period |
| Capacity audit | Compare nameplate, demonstrated, and qualified capacity |
| Material check | Confirm the alternate can secure raw material and components at surge volume |
| Sub-tier attestation | Confirm sub-tier inventory and independence |
| Master data and ordering test | Place a test order end-to-end to confirm systems readiness |
| Regulatory readiness review | Confirm approvals and certifications are current |
| Quality comparison | Compare first-pass yield and defect rates against the primary |

#### Key Drill Metrics

| Metric | Definition |
| --- | --- |
| Demonstrated ramp time | Days from order trigger to first conforming shipment |
| Demonstrated surge share | Maximum share of demand delivered during the drill |
| First-pass yield gap | Alternate yield minus primary yield |
| Qualification currency | Share of alternates with current qualification status |
| Demonstrated vs. stated ratio | Measured ramp time divided by supplier-stated ramp time |

### Worked Example: Simulating Value and Readiness

The script below uses Monte Carlo simulation to compare sourcing designs for a critical item: (1) single source, (2) dual source with an unverified alternate that has a probability of not being ready, and (3) dual source with a verified alternate. It models outage durations, inventory depletion, alternate ramp, a readiness probability that decays with time since the last production run, and a common-cause failure that takes out both sources. All parameters are illustrative.

**Example**

```python
import numpy as np

# ---- Illustrative parameters; replace with real data ----
N_YEARS = 100_000
DEMAND = 500.0            # units/day
MARGIN = 40.0             # lost margin per unit short (USD)
INV_COVER_DAYS = 30.0     # inventory cover (days)
EVENTS_PER_YEAR = 0.10    # Poisson rate of full-loss events at the primary
DUR_MEDIAN = 60.0         # median outage duration (days)
DUR_SIGMA = 0.7           # lognormal shape parameter
BETA = 0.15               # chance an event also disables the alternate (common cause)
ALT_SHARE = 0.6           # share of demand the alternate can supply once active
RAMP_DAYS = 14.0          # ramp time of a ready alternate
UNREADY_RAMP = 120.0      # ramp if the alternate has lapsed (re-qualification)
THETA_MONTHS = 12.0       # readiness decay constant
STANDING_COST = {"single": 0.0, "dual_unverified": 80_000.0, "dual_verified": 110_000.0}
MONTHS_SINCE_RUN = {"dual_unverified": 10.0, "dual_verified": 2.0}


def p_ready(months):
    return float(np.exp(-months / THETA_MONTHS))


def event_loss_units(T, ramp, share, alt_down):
    """Units lost in one outage of length T days with inventory cover and an alternate.
    Inventory is drawn at full rate until the ramp; afterwards at (1 - share) of demand."""
    cover = INV_COVER_DAYS
    if share <= 0 or alt_down:
        short_days = np.maximum(0.0, T - cover)
        return short_days * DEMAND
    # Phase 1: before ramp, full draw
    pre = np.minimum(T, ramp)
    inv_after_pre = cover - pre
    # Pre-ramp shortfall if inventory runs out before ramp completes
    pre_short = np.maximum(0.0, -inv_after_pre) * DEMAND
    inv_left = np.maximum(0.0, inv_after_pre)
    # Phase 2: after ramp, draw at (1 - share) of demand
    post_days = np.maximum(0.0, T - ramp)
    draw_rate = (1.0 - share)  # in demand-days per day
    days_inv_lasts = np.where(draw_rate > 0, inv_left / draw_rate, np.inf)
    post_short_days = np.maximum(0.0, post_days - days_inv_lasts)
    post_short = post_short_days * draw_rate * DEMAND
    return pre_short + post_short


def simulate(design, seed=21):
    rng = np.random.default_rng(seed)  # common random numbers across designs
    n_events = rng.poisson(EVENTS_PER_YEAR, N_YEARS)
    total = int(n_events.sum())
    T = rng.lognormal(np.log(DUR_MEDIAN), DUR_SIGMA, total)
    u_common = rng.random(total)
    u_ready = rng.random(total)

    common_cause = u_common < BETA
    if design == "single":
        units = event_loss_units(T, 0.0, 0.0, True)
    else:
        ready = u_ready < p_ready(MONTHS_SINCE_RUN[design])
        ramp = np.where(ready, RAMP_DAYS, UNREADY_RAMP)
        # Common cause disables the alternate entirely
        units = np.where(
            common_cause,
            event_loss_units(T, 0.0, 0.0, True),
            event_loss_units(T, ramp, ALT_SHARE, False),
        )

    year_idx = np.repeat(np.arange(N_YEARS), n_events)
    annual_loss = np.bincount(year_idx, weights=units * MARGIN, minlength=N_YEARS)
    k = int(np.ceil(0.95 * N_YEARS))
    cvar95 = float(np.sort(annual_loss)[k:].mean())
    total_cost = annual_loss.mean() + STANDING_COST[design]
    return total_cost, float(annual_loss.mean()), cvar95


if __name__ == "__main__":
    print(f"{'design':<18}{'total_cost':>14}{'exp_loss':>14}{'cvar95_loss':>14}")
    for d in ("single", "dual_unverified", "dual_verified"):
        t, l, c = simulate(d)
        print(f"{d:<18}{t:>14,.0f}{l:>14,.0f}{c:>14,.0f}")
    print("\nReadiness probability by months since last run (theta = 12):")
    for m in (1, 2, 6, 10, 18):
        print(f"  {m:>2} months -> {p_ready(m):.2f}")
```

**Output**

The script prints one row per sourcing design with expected total annual cost (expected loss plus standing cost), expected annual loss, and the 95% CVaR of annual loss. It also prints a readiness-probability table by months since the last production run. With the readiness model $e^{-u/12}$, the table shows roughly 0.92 at one month, 0.85 at two months, 0.61 at six months, 0.43 at ten months, and 0.22 at eighteen months.

The typical pattern is that the unverified dual-source design shows meaningful improvement over single sourcing in expected loss, but a large share of the benefit is lost in the tail, because a lapsed alternate (ramp of 120 days) and the common-cause fraction both leave the buyer exposed in the worst years. The verified design costs more to maintain but shows lower CVaR, which illustrates why drills and periodic runs matter most for tail protection. Whether the extra standing cost is justified depends on the parameters and on risk appetite. The model assumes full-loss events, a single alternate, immediate replenishment of the alternate's share once ramped, lost sales rather than backorders, and a stylized readiness decay, so real behavior will vary.

### Sector Patterns

| Sector | Typical dual-sourcing pattern | Principal constraint |
| --- | --- | --- |
| Automotive | Dual or multi-source for high-volume components; directed buy for sub-tier critical parts | Tooling ownership; sub-tier overlap; long validation for safety parts |
| Electronics and semiconductors | Second-source parts and multi-foundry designs where feasible | Long qualification and process-specific designs; capacity scarcity during shortages |
| Pharmaceuticals and medical devices | Dual-filed manufacturing sites and alternate active-ingredient sources | Regulatory approval of each site and source; long lead times |
| Aerospace and defense | Second-source castings, forgings, and specialty processes under qualification programs | Special-process approvals; customer and authority sign-off; small volumes |
| Consumer goods and retail | Multi-source contract manufacturing across regions | Brand quality consistency; seasonal capacity peaks |
| Food and agriculture | Multi-origin ingredient sourcing; approved alternate ingredients | Seasonality; food-safety approvals; allergen and labeling controls |
| Energy and industrial equipment | Alternate vendors for critical spares and consumables | Equipment-specific interfaces; long manufacturing lead times |

Descriptions are general patterns. Specific company practices and regulatory rules vary and change, so current requirements should be verified from primary sources.

### Governance, Metrics, and Risks

#### Key Performance Indicators

| KPI | Definition |
| --- | --- |
| Single-source exposure | Share of critical items (or spend or revenue) with only one qualified source |
| Qualified-alternate coverage | Share of critical items with at least one current, independent, qualified alternate |
| Effective number of sources | $1/HHI$ at the ultimate-source level, by critical item |
| Qualification currency | Share of alternates with production run, audit, and certifications within policy limits |
| Demonstrated ramp time | Measured days from trigger to first conforming shipment |
| Demonstrated surge share | Share of demand the alternate delivered in drills |
| Demonstrated vs. stated ratio | Measured ramp time ÷ supplier-stated ramp time |
| Mean time-to-qualify | Average time to complete qualification for new alternates |
| Common-cause exposure | Share of dual-source pairs sharing hazard, grid, ownership, or sub-tier source |
| Cost of redundancy | Premium, qualification, and maintenance cost ÷ cost of goods sold |
| Share-floor compliance | Share of dual-source items maintaining the minimum allocation to the secondary |

#### Failure Modes and Mitigations

| Failure mode | Cause | Mitigation |
| --- | --- | --- |
| False dual sourcing | Sources share a sub-tier plant, region, or owner | Multi-tier mapping; flow-down; directed buy |
| Paper alternate | Qualified once but never run; capacity unproven | Periodic runs; surge drills; capacity audits |
| Qualification lapse | Expired certification or regulatory status | Currency tracking with alerts; renewal owners |
| Share drift to single source | Cost-based allocation favors one supplier | Minimum-share floors; governance review |
| Insufficient surge capacity | Alternate lacks spare capacity or materials | Capacity reservation; material pre-positioning; capacity-proportional awards |
| Secondary deprioritizes the buyer | Small share; limited commercial importance | Meaningful volume; allocation priority terms; relationship investment |
| Quality divergence | Different processes yield different parts | Common acceptance criteria; harmonized control plans; enhanced first-lot inspection |
| Specification drift | Alternate builds to an old revision | Controlled document distribution; change-notification obligations |
| Loss of scale economics | Volume fragmented across suppliers | Concentrate volume per item; leverage platform commonality |
| Management overload | Too many dual-sourced items | Prioritize by criticality and risk; automate qualification-currency tracking |
| Contractual lock-in | Exclusivity terms block the second source | Carve-outs negotiated up front |
| IP and data exposure | Technical data shared with multiple suppliers | Confidentiality terms; controlled data packages |
| Fragmented learning | Process improvements stay at one supplier | Joint improvement programs; shared best practices |

#### Governance Practices

- Maintain a register of critical items with sourcing status, alternate status, last production run, and next verification date.
- Set policy thresholds that trigger dual-sourcing or alternate-qualification projects (for example, single-source plus a time-to-qualify above time-to-survive).
- Define decision rights for allocation changes, activation, and reversion.
- Fund qualification maintenance structurally, so cost-reduction programs do not silently cancel token awards, periodic runs, or audits.
- Include sourcing-resilience metrics in supplier business reviews.
- Re-evaluate after every real disruption and every major sourcing or network change.

### Implementation Roadmap

1. **Identify candidates.** Rank items by criticality, single-source status, and time-to-qualify versus time-to-survive.
2. **Map independence.** Trace the candidate items to sub-tiers and identify shared dependencies.
3. **Select the strategy per item.** Choose among active dual source, warm or hot standby, cold standby, tooling duplication, redesign, or strategic stock, using the selection flow.
4. **Quantify the case.** Compare standing costs against avoided expected and tail loss, using ranges for uncertain inputs.
5. **Identify and screen alternates.** Build a longlist and shortlist using capability, geographic and hazard independence, financial health, and compliance screening.
6. **Run qualification in parallel tracks.** Start regulatory and customer approvals early, since they often set the critical path.
7. **Contract for readiness.** Add minimum awards, surge terms, flex bands, tooling and data rights, change notification, and allocation priority.
8. **Pilot and ramp.** Award pilot volume and stabilize yield before relying on the alternate.
9. **Verify.** Run surge and switch drills, measure demonstrated ramp and surge share, and reconcile with stated figures.
10. **Maintain and review.** Track qualification currency, refresh runs, monitor risk indicators, and revisit allocation and strategy on a fixed cadence and after disruptions.

**Key Points**

- Dual sourcing and prequalified alternates convert an independent supply path into an *approved* path, which removes qualification delay from the recovery time.
- The decisive quantity is time-to-qualify compared with time-to-survive. An unqualified alternate that arrives after inventory is exhausted provides no protection.
- Effective time-to-survive depends on inventory cover, alternate ramp time, and the share of demand the alternate can supply. Qualified status does not create capacity, so surge capacity must be verified separately.
- Independence matters more than count. Shared sub-tier plants, geography, infrastructure, ownership, and policy exposure create common-cause failures that cancel the benefit.
- Readiness decays without use. Periodic production runs, token awards, audits, and drills keep alternates alive.
- Minimum-share floors prevent cost-based allocation from collapsing a dual-source design back into a single source.
- Design choices such as open specifications, modular architecture, and platform commonality make dual sourcing cheaper and faster to establish.
- Evaluate the economics with both expected and tail measures, because the avoided losses are rare and large.

**Conclusion**

Dual sourcing and prequalified alternates make resilience a contractual, technical, and operational property of the supply base. They work when the alternate is genuinely independent across tiers, approved for the specific item, verified to deliver the claimed share of demand within the claimed ramp time, and kept current through periodic production, audits, and drills. They fail when they exist only on paper, share hidden dependencies with the primary, or lack the surge capacity and material access needed in a crisis. The most effective programs prioritize items by criticality and qualification lead time, choose the lightest structure that closes the resilience gap, build design-side flexibility, and link every alternate to measurable readiness indicators and funded maintenance.

**Related Topics**

- Multi-tier supply chain visibility and mapping
- Supplier concentration and sourcing portfolio design
- Strategic inventory and capacity reservation
- Geographic diversification and regionalization
- Resilient topology design and reconfigurability
- Supplier resilience assessment
- Resilience metrics and stress testing
- Supplier qualification and onboarding processes
- Tooling ownership, design for interchangeability, and modular architecture
- Contract design for supplier flexibility and force majeure