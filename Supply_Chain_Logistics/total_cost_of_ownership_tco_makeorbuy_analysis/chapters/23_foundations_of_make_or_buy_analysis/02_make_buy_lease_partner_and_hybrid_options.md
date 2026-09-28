## Make, Buy, Lease, Partner, and Hybrid Options


### Definition and Scope

Make, Buy, Lease, Partner, and Hybrid Options constitutes the expanded decision set available to organizations evaluating how to obtain a capability, asset, or capacity, extending beyond the simple binary of internal production versus external purchase. While make-or-buy analysis establishes the foundational question of organizational boundary, real-world sourcing decisions typically involve evaluating a wider array of structural arrangements — each carrying distinct implications for capital commitment, control, flexibility, and risk allocation. This expanded framework recognizes that "make" and "buy" represent only the two endpoints of a broader spectrum, and that intermediate arrangements (leasing, partnering, and various hybrid structures) frequently represent the economically and strategically optimal choice.

### The Five Core Options

**1. Make (Full Internal Production/Capability)**

The organization owns and operates the asset, process, or capability entirely in-house, bearing full capital investment, operating cost, and control.

- **Advantages**: maximum control over quality, IP protection, and production scheduling; captures full economic benefit of the capability without sharing margin with a third party; builds internal expertise and institutional knowledge
- **Disadvantages**: requires full capital commitment and bears all demand-volatility risk; management attention diverted toward non-core activities if the capability is not a genuine differentiator; limited flexibility to scale down without idle capacity cost

**2. Buy (Market Purchase/Outsourcing)**

The organization procures the finished good or service from an external supplier through a standard commercial transaction, bearing no direct capital investment in the underlying production asset.

- **Advantages**: no capital investment required; supplier bears production risk, equipment obsolescence, and typically quality/warranty risk; access to supplier's specialized expertise and potential economies of scale across their full customer base
- **Disadvantages**: less control over quality, scheduling, and continuity; potential IP exposure if the supplier also serves competitors; dependency on supplier's own financial health and operational reliability

**3. Lease (Asset Use Without Ownership)**

The organization obtains use of an asset (equipment, facility, vehicle fleet, or increasingly software/technology infrastructure) for a defined period in exchange for periodic payments, without taking on full ownership.

- **Advantages**: lower upfront capital requirement than outright purchase; often includes maintenance and technology-refresh provisions; provides a financing structure that converts capital expenditure into predictable operating expenditure
- **Disadvantages**: total payments over a long lease term can exceed outright purchase cost; less flexibility to modify or customize a leased asset; potential end-of-term obligations (return conditions, residual value guarantees)
- Leasing sits conceptually between Make and Buy: the organization retains operational control similar to "make" (it operates the asset itself) while avoiding the capital ownership and disposal risk associated with full internal production

**4. Partner (Joint Ventures, Alliances, and Co-Development)**

The organization enters a collaborative arrangement — a joint venture, strategic alliance, licensing agreement, or co-development partnership — sharing investment, risk, and typically resulting benefit with another organization.

- **Advantages**: shares capital investment and risk across partners; combines complementary capabilities (e.g., one partner's technology with another's market access or manufacturing scale) that neither could efficiently develop alone; can provide faster market entry than internal development
- **Disadvantages**: requires shared control and governance, which can slow decision-making and create conflict over strategic direction; shared economic benefit dilutes the return relative to full internal capture; exit from a partnership is typically more complex than terminating a standard supplier contract

**5. Hybrid Arrangements**

Combinations or variations that blend elements of the above, tailored to the specific risk, control, and capital considerations of a given situation. Common hybrid structures include:

- **Dual-sourcing with internal backup capacity**: primary reliance on external suppliers with a smaller internal production line retained for supply-continuity insurance and to preserve negotiating leverage
- **Build-Operate-Transfer (BOT)**: a partner or contractor builds and initially operates a facility, with ownership transferring to the organization after a defined period — common in infrastructure and emerging-market manufacturing capacity decisions
- **Vendor-managed inventory / consignment arrangements**: a hybrid of "buy" that shifts inventory ownership and carrying-cost risk to the supplier until the point of actual consumption
- **Co-located supplier operations**: an external supplier operates dedicated capacity physically located within or adjacent to the buyer's own facility, combining the control benefits of proximity with the capital-avoidance benefit of external ownership

### Decision Spectrum Visualization

```mermaid
flowchart LR
    A["MAKE<br/>Full ownership,<br/>full control,<br/>full capital risk"] --> B["LEASE<br/>Operational control,<br/>no ownership,<br/>predictable payments"]
    B --> C["PARTNER<br/>Shared investment,<br/>shared control,<br/>shared risk/benefit"]
    C --> D["HYBRID<br/>Tailored blend,<br/>e.g. dual-source +<br/>internal backup"]
    D --> E["BUY<br/>No capital investment,<br/>minimal control,<br/>market-based flexibility"]
```

### Comparative Evaluation Framework

| Dimension | Make | Lease | Partner | Buy |
| --- | --- | --- | --- | --- |
| Capital investment | High (full) | Moderate (spread over lease term) | Shared with partner | None (embedded in unit price) |
| Operational control | Full | High (operate, don't own) | Shared/negotiated | Low (supplier controls process) |
| Flexibility to scale down | Low (fixed capacity, idle cost risk) | Moderate (lease term commitment) | Low-moderate (partnership commitment) | High (adjust order volume) |
| IP/knowledge exposure risk | Low (internal only) | Low-moderate (depends on lessor access) | Moderate-high (shared with partner) | Moderate-high (shared with supplier) |
| Speed to capability/market | Slow (build from scratch) | Moderate (asset available faster than building) | Fast (combines existing partner capabilities) | Fast (immediate market access) |
| Risk of technology/asset obsolescence | Borne fully by organization | Often mitigated by lease refresh terms | Shared with partner | Borne by supplier |

### Quantitative Comparison Approach

Each option can be evaluated on a Total Cost of Ownership basis, though the specific cost components differ structurally by option:

$$TCO_{make} = C_{capital} + \sum_{t=1}^{n} \frac{OpEx_t + Maintenance_t}{(1+r)^t} - \frac{Salvage_n}{(1+r)^n}$$



$$TCO_{lease} = \sum_{t=1}^{n} \frac{Lease\ Payment_t}{(1+r)^t} + C_{end\text{-}of\text{-}term\ obligations}$$



$$TCO_{partner} = C_{organization's\ share\ of\ investment} + \sum_{t=1}^{n} \frac{OpEx_{share,t}}{(1+r)^t} - Benefit_{shared\ return}$$



$$TCO_{buy} = \sum_{t=1}^{n} \frac{Unit\ Price_t \times Volume_t + Transaction/Quality\ Cost_t}{(1+r)^t}$$

Comparing across these four formulations on a consistent discounted, risk-adjusted basis — rather than comparing headline unit costs or payment amounts alone — is the core quantitative discipline underlying option selection, directly extending the TCO methodology applied elsewhere in make-or-buy analysis.

### Worked Example: Manufacturing Capacity Expansion Options

A company needs 40,000 additional units/year of production capacity for a specialized machined component, currently constrained by existing internal capacity.

| Option | Structure | 5-Year TCO (illustrative) | Key Risk/Benefit |
| --- | --- | --- | --- |
| Make | Build new production line, $2.8M capital + $0.95M/year OpEx | $2.8M + (5 × 0.95M) = $7.55M | Full control; risk if demand does not sustain full utilization |
| Lease | Lease equivalent equipment, $680,000/year all-inclusive | 5 × 0.68M = $3.4M | Lower capital risk; total exceeds outright purchase if retained beyond lease term |
| Partner | Joint venture with existing manufacturer, 50% capital share ($1.4M) + shared OpEx ($0.55M/year to organization) | $1.4M + (5 × 0.55M) = $4.15M | Shares risk; requires shared governance and partner alignment |
| Buy | Contract manufacturer at $62/unit, 40,000 units/year | 5 × (62 × 40,000) = $12.4M | No capital risk; highest cumulative cost at this volume/price point |

[Inference] In this illustrative scenario the Lease and Partner options show materially lower 5-year TCO than either pure Make or pure Buy, which commonly occurs when demand volume is uncertain or capital is constrained — but the ranking is highly sensitive to the specific volume assumption, unit price achievable under Buy, and the lease/partnership terms negotiated, and would shift meaningfully under different assumptions (e.g., Buy often becomes more competitive at lower volumes, while Make becomes more competitive at higher, more certain long-term volumes where per-unit fixed-cost absorption improves).

### Decision Selection Flow

```mermaid
flowchart TD
    A[Define capability/capacity<br/>need and time horizon] --> B{Is this a genuine<br/>core competency?}
    B -- Yes --> C{Sufficient capital<br/>and demand certainty<br/>to justify full Make?}
    B -- No --> D{Is short-term/flexible<br/>access to the asset<br/>sufficient?}
    C -- Yes --> E[Make]
    C -- No --> F{Could a partner<br/>share investment and<br/>bring complementary capability?}
    F -- Yes --> G[Partner]
    F -- No --> H[Consider Lease as<br/>capital-light Make alternative]
    D -- Yes --> H
    D -- No --> I{Is the need standard/<br/>commodity in nature?}
    I -- Yes --> J[Buy]
    I -- No --> K[Evaluate Hybrid:<br/>dual-source, BOT,<br/>or co-located supplier]
    H --> L{Total TCO and<br/>flexibility favor<br/>Lease over Buy/Make?}
    L -- Yes --> M[Lease]
    L -- No --> J
```

### Strategic Considerations Beyond Pure Cost

**Reversibility and Exit Cost**

Options differ significantly in how easily they can be unwound if circumstances change: Buy arrangements typically offer the fastest, lowest-cost exit (simply stop ordering, subject to contract terms); Make and Partner arrangements carry the highest exit cost (asset disposal, partnership dissolution, potential penalty clauses), making the reversibility of each option an explicit decision factor independent of its steady-state cost comparison.

**Governance Complexity**

Partner arrangements introduce governance requirements (shared decision rights, dispute resolution mechanisms, IP ownership allocation) not present in Make, Lease, or Buy options, which are unilaterally controlled by the organization or governed by standard commercial contract terms respectively — this governance overhead is a real, if difficult to quantify, cost that should be weighed alongside the financial TCO comparison.

**Technology and Market Evolution Risk**

Lease arrangements, particularly for rapidly evolving technology, can provide valuable protection against obsolescence risk if the lease includes refresh provisions, whereas Make decisions concentrate that obsolescence risk entirely within the organization.

### Relationship to Broader Make-or-Buy and TCO Framework

- **Total Cost of Ownership** methodology provides the common quantitative language for comparing across all options on a consistent basis, despite their structurally different payment and risk profiles
- **Supplier Collaboration** techniques apply most directly to Buy and Partner arrangements, where an ongoing external relationship exists to optimize
- **Capacity planning and capital investment decisions** interact closely with the Make vs. Lease comparison specifically, since both involve committing to a defined capacity level against uncertain future demand
- **Supply risk management** considerations, covered in the broader make-or-buy foundation, apply differently across each option — Partner and co-located hybrid arrangements can specifically be selected to mitigate single-source Buy risk while avoiding full Make capital commitment

### Common Pitfalls in Evaluating the Expanded Option Set

- Defaulting to a binary Make-vs-Buy framing without formally considering Lease, Partner, or Hybrid options that may better fit the specific capital, control, and flexibility requirements of the situation
- Comparing options using inconsistent time horizons or discount rates, distorting the relative TCO ranking (e.g., comparing a 3-year lease term against a 10-year Make capital asset life without normalizing)
- Underestimating the governance and coordination cost of Partner arrangements, treating them as cost-equivalent to a simple Buy relationship
- Failing to account for end-of-term obligations in Lease comparisons (residual value guarantees, return condition penalties), understating true Lease TCO
- Treating the selected option as permanent rather than revisiting it as demand certainty, capital availability, or strategic priorities evolve over the planning horizon
- Ignoring reversibility/exit cost differences between options when circumstances are genuinely uncertain, favoring a lower-flexibility option that later proves costly to unwind

### **Related Topics**

- Definition and Scope of Make or Buy Decisions
- Total Cost of Ownership Methodology and Full Cost Comparison
- Quantitative Make-or-Buy Breakeven Analysis
- Joint Ventures and Strategic Alliance Structures in Sourcing
- Capacity Planning and Capital Investment Decisions
- Lease vs. Buy Financial Analysis for Capital Equipment
- Supply Risk Management and Single-Source Dependency
- Build-Operate-Transfer Models in Infrastructure and Manufacturing