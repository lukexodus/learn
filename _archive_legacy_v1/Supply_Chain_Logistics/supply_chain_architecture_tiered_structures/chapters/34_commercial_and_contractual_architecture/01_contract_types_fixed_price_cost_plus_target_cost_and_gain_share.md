## Contract Types: Fixed Price, Cost Plus, Target Cost, and Gain Share


### Overview

Contract type determines how commercial risk — the risk that actual cost, schedule, or performance diverges from what was planned — is allocated between a buyer and a supplier across a tiered supply chain. No single contract type is universally superior; each represents a different point on a risk-allocation spectrum, and the appropriate choice depends on how well the scope of work can be defined in advance, how much cost uncertainty exists, and how much incentive alignment the buyer wants to engineer into the relationship. In a multi-tier structure, contract type selection at one tier boundary directly shapes that tier's incentive to control cost, manage risk, and share information upstream or downstream.

### Fixed Price Contracts

**Structure**

The supplier agrees to deliver defined scope for a predetermined, unchanging price regardless of the supplier's actual cost to perform the work. All cost risk — if actual cost exceeds the agreed price, the supplier absorbs the difference — transfers to the supplier; all cost benefit — if actual cost comes in under the agreed price, the supplier retains the surplus — also accrues to the supplier.

**Risk Allocation**

- Buyer risk: minimal cost risk, but exposure to supplier under-performance if the supplier cuts corners to protect margin under a price they can no longer profitably meet.
- Supplier risk: full cost risk; strong incentive toward efficiency and cost control, but also incentive toward scope disputes if requirements were ambiguous at the time of pricing.

**When Appropriate**

Fixed price contracts work best when scope is well-defined, requirements are stable, and the supplier has strong cost visibility (mature product, known process, low technical uncertainty) — conditions common for mature, non-novel components sourced at lower tiers.

**Common Variants**

- **Firm Fixed Price (FFP)**: no price adjustment mechanism at all.
- **Fixed Price with Economic Price Adjustment (FP-EPA)**: price adjusts against a defined index (commodity price index, labor cost index) to protect the supplier against uncontrollable input cost volatility without converting the whole contract to cost-reimbursement.
- **Fixed Price Incentive (FPI)**: combines a fixed target price with a cost-sharing formula around that target, functioning as a hybrid with target-cost mechanics (see below) but retaining a fixed price ceiling.

### Cost Plus Contracts

**Structure**

The buyer reimburses the supplier's actual allowable costs, plus an additional fee representing profit. The fee structure varies by variant:

- **Cost Plus Fixed Fee (CPFF)**: fee is a fixed dollar amount agreed in advance, unaffected by actual cost — removes the incentive to inflate cost for fee purposes, but also removes any incentive to control cost efficiently since the fee is unaffected either way.
- **Cost Plus Incentive Fee (CPIF)**: fee varies based on performance against defined cost, schedule, or technical targets — this reintroduces a cost-control incentive missing from CPFF.
- **Cost Plus Award Fee (CPAF)**: fee includes a discretionary component awarded by the buyer based on subjective performance evaluation against criteria not always reducible to objective formula.

**Risk Allocation**

Nearly all cost risk transfers to the buyer; the supplier is largely insulated from cost overrun risk (particularly under CPFF), which is precisely why cost-plus structures require correspondingly strong buyer oversight of actual costs incurred.

**When Appropriate**

Cost-plus contracts are used when scope cannot be well-defined in advance — research and development, novel technology with genuine technical uncertainty, or situations where required flexibility to change scope during performance makes a fixed price impractical to negotiate fairly. [Inference] Cost-plus structures are comparatively rare in mature multi-tier production supply chains except at the earliest development/prototype stage of a program, because once a design stabilizes, buyers typically transition to fixed-price or target-cost structures specifically to restore a cost-control incentive at the supplier.

### Target Cost Contracts

**Structure**

Buyer and supplier jointly agree on a **target cost** (the expected cost to perform the work) and a **target fee/profit**, yielding a **target price**. Actual final cost is then compared against the target cost, and the difference is shared between buyer and supplier according to a pre-agreed **sharing ratio** (commonly expressed as a ratio such as 70/30 or 80/20, buyer/supplier share of the variance).

$$\text{Final Price} = \text{Target Cost} + \text{Target Fee} + \text{Share Ratio} \times (\text{Target Cost} - \text{Actual Cost})$$

If actual cost is below target (an underrun), the supplier earns additional profit proportional to its share of the savings; if actual cost exceeds target (an overrun), the supplier absorbs a proportional share of the excess, reducing its fee. Some target-cost structures include a **ceiling price**, beyond which the contract converts effectively to fixed price, capping the buyer's maximum cost exposure.

**Risk Allocation**

A deliberate middle ground: both parties share in cost variance rather than one party bearing it entirely, and — critically — both parties are incentivized to actively collaborate on cost reduction, because both benefit financially from an underrun, unlike fixed price (where only the supplier benefits from underrun) or cost-plus (where the buyer bears the entire consequence of an overrun with limited supplier incentive to prevent it).

**When Appropriate**

Target cost structures suit situations with moderate technical uncertainty where genuine collaborative cost management adds value — complex assemblies transitioning from development to production, or long-duration programs where both parties have meaningful ability to influence cost through joint engineering decisions.

```mermaid
flowchart LR
    A["Target Cost negotiated jointly"] --> B{"Actual cost vs. target"}
    B -->|"Underrun
(actual < target)"| C["Savings shared per ratio
(e.g., 70% buyer / 30% supplier)"]
    B -->|"Overrun
(actual > target)"| D["Excess shared per ratio
supplier fee reduced proportionally"]
    B -->|"Overrun beyond ceiling price"| E["Ceiling caps buyer exposure;
behaves as fixed price beyond this point"]
```

### Gain Share (Gainsharing) Arrangements

**Structure**

Gain share is less a distinct contract type than an incentive mechanism frequently layered onto any of the above structures (most commonly target cost or fixed price with a rebate mechanism). Both parties agree on a performance baseline (cost, cycle time, yield, or a specific efficiency metric), and improvements beyond that baseline are shared according to an agreed formula — conceptually similar to target-cost sharing but often applied to ongoing production efficiency gains rather than a one-time cost target at contract formation, and frequently extending beyond cost alone to metrics like quality yield improvement or lead-time reduction.

**Distinguishing Feature from Target Cost**

Target cost sharing is typically evaluated once (or at defined milestones) against a fixed target set at contract signing. Gainsharing is frequently structured as an ongoing, recurring mechanism — a rolling baseline reassessed periodically, rewarding continuous improvement over the life of a multi-year production contract rather than a single cost-variance settlement.

**When Appropriate**

Gainsharing works best in long-term, stable production relationships where the buyer wants to sustain the supplier's motivation to keep improving efficiency well after the initial cost target has been met, preventing the common failure mode where a supplier optimizes hard to hit an initial target and then has no further incentive to improve.

### Comparison Across Multi-Tier Application

| Contract Type | Buyer Cost Risk | Supplier Cost Risk | Collaborative Incentive | Typical Tier Application |
| --- | --- | --- | --- | --- |
| Fixed Price | Low | High | Low (supplier optimizes alone) | Mature, well-defined components at any tier |
| Cost Plus | High | Low | Low (little supplier cost-control incentive under CPFF) | Development/prototype stage, novel technology |
| Target Cost | Shared | Shared | High (both parties benefit from underrun) | Complex assemblies, development-to-production transition |
| Gainsharing | Shared, ongoing | Shared, ongoing | High, sustained over contract life | Long-term production relationships, continuous improvement programs |

**Key Points**

- Contract type at one tier boundary does not need to match the contract type the buyer itself operates under with its own customer; a Tier 1 supplier might hold a fixed-price contract with the OEM while sourcing a specific novel subcomponent from Tier 2 under a target-cost structure, if that subcomponent carries genuine cost uncertainty the Tier 1 does not want to absorb entirely.
- The administrative burden differs sharply by type: fixed price requires minimal ongoing cost auditing since price is fixed regardless of actual cost, while cost-plus and target-cost structures require the buyer to maintain the capability to audit the supplier's actual cost data, which itself becomes a source of contractual dispute if cost transparency and allowable-cost definitions were not precisely specified upfront.
- Contract type interacts directly with supplier motivation around cost transparency: fixed-price suppliers have no obligation or particular incentive to share cost breakdowns with the buyer, while cost-plus and target-cost structures generally require detailed **open-book costing**, giving the buyer visibility into the supplier's cost structure that a fixed-price relationship would never provide.

### Common Failure Modes

- **Fixed price applied to genuinely uncertain scope**: forcing a supplier into a fixed price for work with real technical uncertainty typically produces either an inflated price (the supplier prices in a large risk contingency) or later scope disputes/claims as the supplier seeks relief from a price that becomes unprofitable.
- **Cost-plus with inadequate cost auditing capability**: a CPFF or CPAF arrangement where the buyer lacks the resources or contractual audit rights to verify claimed costs, removing the primary check on cost escalation that the structure depends on.
- **Target cost with a poorly negotiated sharing ratio**: a ratio so favorable to one party that it recreates the misaligned incentive the structure was meant to avoid — an extreme buyer-favorable ratio gives the supplier little real incentive to pursue an underrun.
- **Gainsharing baseline never revisited**: a static baseline that becomes trivially easy to beat as the underlying process naturally improves over time, paying out gains that reflect no genuine supplier effort.

### Related Topics

- Open-book costing and should-cost modeling
- Supply agreement structuring: indemnification, warranty, and liability clauses
- Total Cost of Ownership (TCO) analysis across tiers
- Long-term agreements (LTAs) and volume-based pricing structures
- Claims and equitable adjustment processes under fixed-price disputes
- Supplier relationship management and continuous improvement programs