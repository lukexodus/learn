## Successful Insourcing Case Study


### Overview

This case study examines a Total Cost of Ownership (TCO) and Make-or-Buy analysis behind a successful **insourcing** decision — bringing a previously externally sourced function in-house, executed proactively and strategically rather than as a reactive response to vendor failure. This case is deliberately paired conceptually with the prior backsourcing failure case: where that case examined reversal after underperformance, this case illustrates insourcing driven by a positive strategic rationale (growing internal scale economics and a desire to build a differentiating capability), demonstrating that "bringing it in-house" is not inherently a failure-recovery pattern but a legitimate proactive Make-or-Buy conclusion in its own right.

### Case Background

**Company profile**: A direct-to-consumer e-commerce company has used a third-party fulfillment and logistics provider (3PL) for order fulfillment since its founding, as volume grew from a few hundred orders/month to approximately 45,000 orders/month over five years.

**Decision trigger**: As order volume scaled, the company observed that its 3PL's per-order fee structure — economical at low volume — was no longer keeping pace with the cost efficiency the company believed achievable through direct control at its current scale. Additionally, the company's growth strategy increasingly depends on fulfillment speed and packaging/unboxing experience as a brand differentiator, capabilities the standardized 3PL service could not fully support.

**Candidate decision**: Insource fulfillment by leasing and operating a dedicated warehouse facility, versus continuing with the 3PL (with possible renegotiation) or switching to an alternative 3PL provider.

### Step 1: Establish Current 3PL Cost Structure at Scale

| Cost Element | Current 3PL (Annual, at 45,000 orders/month = 540,000 orders/year) |
| --- | --- |
| Per-order fulfillment fee ($3.85/order average, volume-tiered) | $2,079,000 |
| Storage fees (per pallet/month) | $285,000 |
| Peak-season surcharges (contractually permitted) | $165,000 |
| Returns processing fees | $195,000 |
| **Total Annual 3PL Cost** | **$2,724,000** |

This cost structure is notably transparent and predictable (a genuine advantage of the 3PL model), but the per-order fee has limited room for further negotiated reduction, since it already reflects the 3PL's own scale economics passed through at a volume tier the company has now reached.

### Step 2: Model the Insourcing Cost Structure

| Cost Element | Insourced (Year 1) | Insourced (Ongoing, Annual) |
| --- | --- | --- |
| Warehouse lease (dedicated facility) | $420,000 | $420,000/year |
| Warehouse management system (WMS) implementation | $285,000 | $65,000/year (licensing/support) |
| Material handling equipment (conveyor, racking, packing stations) | $610,000 (capital) | $45,000/year (maintenance) |
| Warehouse labor (32 FTE at full scale, phased hiring) | $680,000 (partial-year, phased) | $1,340,000/year (full scale) |
| Packaging materials (including premium branded packaging investment) | $140,000 | $310,000/year |
| Shipping carrier contracts (direct-negotiated, replacing 3PL's blended rate) | $95,000 (setup/negotiation) | $1,180,000/year |
| Facility management, utilities, insurance | $110,000 | $185,000/year |
| Transition/parallel-run cost (operating alongside 3PL during ramp-up) | $225,000 | N/A (one-time) |
| **Total Insourced Cost** | **$2,565,000 (Year 1, partial scale)** | **$3,545,000/year (at full scale)** |

**Key observation on shipping cost**: A critical input often mis-modeled in insourcing analyses is the shipping carrier cost. The 3PL's per-order fee typically bundles a blended shipping rate benefiting from the 3PL's own aggregated volume across all its clients; an insourcing company must separately negotiate its own carrier contracts, and depending on its own volume, may or may not achieve equivalent or better rates than the 3PL's blended rate. In this case, the company's own volume (540,000 orders/year) is sufficient to negotiate carrier rates competitive with the 3PL's blended rate, but this is not guaranteed for all companies considering insourcing and should be independently verified through direct carrier rate negotiation before finalizing an insourcing business case. [Inference — carrier rate competitiveness at insourced volume is highly company- and carrier-relationship-specific and must be validated directly rather than assumed]

### Step 3: Five-Year TCO Comparison Incorporating Ramp-Up

Unlike a simple steady-state comparison, this case requires modeling a ramp-up period, since the insourced facility does not operate at full efficiency from day one:

```mermaid
flowchart TD
    A[Insourcing Decision] --> B[Year 1: Parallel Operation - 3PL Plus Insourced Ramp-Up]
    B --> C[Year 2: Full Transition - Insourced Facility at Growing Scale]
    C --> D[Years 3-5: Insourced Facility at Full Operational Efficiency]
    D --> E[Cumulative 5-Year TCO Comparison vs. Continued 3PL]
```

$$TCO_{3PL} = \sum_{t=1}^{5} \frac{C_{3PL,t} \times (1+g)^{t-1}}{(1+r)^t}$$



$$TCO_{Insourced} = C_{Y1,transition} + \sum_{t=1}^{5} \frac{C_{insourced,t}}{(1+r)^t}$$

Where $g$ is the assumed order-volume growth rate applied to the 3PL's per-order cost structure (since 3PL costs scale directly with volume), and the insourced cost structure incorporates the phased ramp-up (partial-scale Year 1, growing toward full scale by Year 2–3, with the underlying facility's largely fixed cost base — lease, equipment, core management — providing better economies of scale as volume grows beyond the current 45,000 orders/month, unlike the 3PL's linear per-order fee).

Using an assumed 15% annual order-volume growth rate and an 8% discount rate, the modeled comparison shows the 3PL's TCO scaling roughly linearly with volume growth, while the insourced facility's TCO grows more slowly after the initial ramp-up period due to its largely fixed cost base — resulting in a projected crossover where insourcing's cumulative cost advantage becomes decisive by approximately Year 3, with the gap widening further in Years 4–5 as volume growth continues. [Inference — illustrative figures constructed for this case study; actual crossover timing is highly sensitive to the assumed volume growth rate, carrier rate competitiveness, and warehouse operational efficiency achieved during ramp-up, all of which require independent validation]

### Step 4: Strategic and Qualitative Factors Supporting Insourcing

Beyond the TCO comparison, several qualitative factors specifically support insourcing as a *proactive* strategic choice rather than merely a cost-driven decision:

- **Brand differentiation through packaging/unboxing experience**: Direct control allows the company to implement a premium, branded unboxing experience identified in customer research as a meaningful driver of repeat purchase and social media engagement — a capability not achievable within the 3PL's standardized process.
- **Fulfillment speed as competitive differentiator**: Direct facility control allows same-day or next-day fulfillment commitments not achievable under the 3PL's standard service-level tiers, supporting a customer-experience differentiation strategy central to the company's growth plan.
- **Data and operational visibility**: Insourcing provides direct, real-time operational data (inventory accuracy, fulfillment cycle time, returns patterns) that the company can use to continuously optimize operations — visibility that was previously mediated and delayed through the 3PL's reporting systems.
- **Scale trajectory alignment**: The company's continued growth trajectory means that whatever insourcing investment is made will be amortized over a growing volume base, improving the investment's payback profile over time — a favorable dynamic specifically because this is a proactive, growth-anticipating decision rather than a reactive one made under distress.

### Step 5: Risk Considerations and Mitigation

| Risk Factor | Mitigation Approach |
| --- | --- |
| Ramp-up execution risk (new warehouse operations underperforming initial projections) | Phased parallel-run period retaining 3PL capacity as fallback during transition |
| Labor market/hiring risk for warehouse workforce | Partnered with a regional workforce agency for initial hiring surge capacity |
| Facility/equipment capital risk if growth trajectory slows | Facility lease structured with renewal flexibility rather than a very long initial term; equipment selected for resale value if scale-down were needed |
| Loss of 3PL's inherent peak-season elasticity (3PL could flex capacity beyond the company's dedicated facility capacity) | Negotiated a reduced-scope backup arrangement with the former 3PL for extreme peak-season overflow only |

This final risk mitigation — retaining a scaled-back relationship with the former 3PL for peak overflow rather than a full clean break — illustrates a common pattern in successful insourcing: full independence is not always optimal, and a hybrid model retaining selective external capacity for edge-case volume can meaningfully reduce insourcing risk without eliminating most of its cost and strategic benefit.

### Outcome

The company proceeds with insourcing via a phased 14-month transition, retaining a reduced-scope peak-overflow arrangement with its former 3PL. Post-transition performance (in this constructed case) shows the packaging/unboxing brand initiative and improved fulfillment speed delivering measurable customer retention improvement, alongside the projected cost advantage materializing roughly in line with the Year 3 crossover projection.

### Key Lessons from This Case

- **Insourcing can be a proactive strategic decision, not only a failure-recovery response**: This case demonstrates insourcing driven by growing scale economics and a genuine capability-differentiation opportunity, distinct from the reactive backsourcing pattern.
- **Fixed-cost insourced structures favor continued growth, while linear-cost outsourced structures do not**: The core quantitative insight driving this decision is that the 3PL's per-order fee scales linearly with volume, while the insourced facility's largely fixed cost base improves its unit economics as volume grows — making the crossover point highly sensitive to the company's own growth trajectory.
- **Carrier rate competitiveness must be independently verified, not assumed**: A common insourcing analysis error is assuming direct carrier negotiation will automatically match or beat a 3PL's blended rate; this must be validated through actual negotiation before finalizing the business case.
- **A hybrid retained-relationship model can reduce insourcing risk**: Full independence from the prior external provider is not always the optimal end-state; selectively retaining external capacity for edge cases (like peak overflow) can meaningfully de-risk the transition.

### Related Topics

- Fixed vs. Variable Cost Structure Analysis in Scale-Dependent Make-or-Buy Decisions
- Brand Differentiation and Customer Experience as Non-Financial Decision Criteria
- Phased Transition and Parallel-Run Risk Mitigation Strategies
- Carrier Rate Negotiation and Direct Shipping Cost Modeling
- Hybrid Sourcing Models and Peak-Capacity Overflow Arrangements
- Outsourcing Failure and Backsourcing Case Study (contrasting reactive vs. proactive insourcing)
- Capital Investment Planning for Scale-Anticipating Facility Decisions