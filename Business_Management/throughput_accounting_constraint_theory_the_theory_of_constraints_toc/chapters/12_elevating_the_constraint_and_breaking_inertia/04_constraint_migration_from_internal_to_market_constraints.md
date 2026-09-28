## Constraint Migration From Internal to Market Constraints

### Conceptual Foundation

Constraint migration refers to the phenomenon where, after successfully elevating an internal capacity constraint through the Five Focusing Steps, the system's binding constraint shifts location — most commonly from an internal resource (a machine, a work center, a skilled labor pool) to the external market itself, where insufficient customer demand becomes the factor limiting throughput growth rather than any internal production limitation. This migration represents a fundamental shift in the type of managerial problem an organization faces: internal constraints are addressed through operational and scheduling discipline (exploitation, subordination, elevation), while market constraints require a different set of tools centered on demand generation, sales strategy, and value proposition.

Recognizing this migration promptly is the practical application of the fifth, often implicit, step in the Five Focusing Steps cycle: **if a constraint has moved, do not let inertia become the new constraint** — meaning policies, scheduling priorities, and management attention calibrated to the old internal constraint must be revisited once that resource is no longer the true bottleneck.

### How Migration Occurs

```mermaid
flowchart TD
    A["Internal Constraint
Identified
(e.g., Machine X)"] --> B["Exploit: Maximize
Machine X's Output"]
    B --> C["Subordinate: Align All
Other Resources to Machine X's Pace"]
    C --> D["Elevate: Add Capacity
via Overtime, Shifts,
Outsourcing, or Investment"]
    D --> E{"Elevated Capacity
Exceeds Market Demand?"}
    E -->|No, still below demand| F["Machine X Remains
the Constraint
(continue exploitation/elevation)"]
    E -->|Yes, capacity now
exceeds demand| G["Constraint Migrates
to the Market"]
    G --> H["New Focus: Demand
Generation, Sales Strategy,
Value Proposition"]
    F -.->|Return to Step 1
if elevation changes
resource ranking| I["Re-check: Is Machine X
Still the Tightest
Internal Resource?"]
```

**Key Points**

- Migration to a market constraint is, in a specific sense, a successful outcome of the elevation process — it means internal capacity is no longer the limiting factor on growth, which is the objective elevation was pursuing.
- [Inference] Migration can also occur gradually rather than as a discrete event, particularly when elevation happens in large discrete increments (e.g., a single capital investment); an organization may pass through a brief window where internal capacity closely matches market demand before elevation pushes capacity meaningfully ahead of it.
- Migration is not always outward to the market — the constraint can also migrate to a *different* internal resource if elevation efforts were resource-specific and another internal resource becomes the new tightest constraint before demand is fully satisfied; distinguishing between internal re-migration and migration to the market is itself part of the re-identification process required after any elevation.

### Diagnosing a Market Constraint

**Key Points**

- The clearest diagnostic signal is that internal resources — including the former constraint — now have available capacity that goes unused because there is insufficient customer demand or orders to consume it, rather than because of scheduling inefficiency or upstream starvation.
- [Inference] A useful practical check commonly discussed in TOC literature is to examine whether the organization could, in principle, immediately sell and deliver significantly more output if additional orders arrived — if the answer is yes across the board internally, the constraint has most likely migrated to the market; if certain internal resources still could not keep pace with a demand increase, an internal constraint likely remains.
- Financial symptoms often accompany this diagnosis: rising finished-goods inventory, falling capacity utilization rates across multiple resources, and sales/marketing feedback indicating lost bids, price pressure, or insufficient lead volume — these are consistent with, though not definitive proof of, a market constraint.

### Managing a Market Constraint

Once the constraint has migrated to the market, the Five Focusing Steps are reapplied, but the tools of exploitation, subordination, and elevation take a different form because "the market" cannot be scheduled or buffered in the same way an internal resource can.

$$T_{system} \le Demand_{market} \text{ (when market is the constraint)}$$



$$T_{system} \le Capacity_{internal} \text{ (when an internal resource is the constraint)}$$

**Key Points**

- **Exploiting a market constraint** typically means maximizing throughput per unit of available sales/marketing effort and capacity — prioritizing the highest-throughput-per-sales-dollar opportunities, refining pricing strategy, and ensuring existing demand is captured with minimal loss (fewer missed leads, faster quote turnaround, reduced order-to-delivery friction that might otherwise cost sales).
- **Subordinating to a market constraint** means aligning production, scheduling, and internal policies to support sales and marketing effectiveness — for example, prioritizing shorter lead times or higher on-time delivery reliability as a competitive differentiator, since internal capacity is no longer the limiting factor and can be used to strengthen market-facing performance.
- **Elevating a market constraint** means increasing market demand itself — new product development, new market or channel entry, more aggressive marketing and sales investment, price adjustments to capture price-sensitive demand segments, or offering additional value (faster delivery, improved quality, additional services) that internal excess capacity can now support without additional operating expense.
- [Inference] Because market constraints are generally less controllable and slower to influence than internal operational levers, organizations often find managing a market constraint substantially more strategically demanding than managing an internal one, requiring closer integration between operations, sales, and marketing functions than internal-constraint management typically does.

### Example: Migration Following Capital Investment

**Example**

A manufacturer's constraint machine, after exploitation and overtime, still fell short of demand by an amount expected to persist for several years. A capital investment doubled the machine's effective capacity. Post-investment, internal analysis shows every resource in the production system — including the formerly constrained machine — now has substantial idle capacity relative to order volume, while the sales team reports the order pipeline has not grown proportionally.

$$Capacity_{post\text{-}investment} = 2 \times Capacity_{pre\text{-}investment} > Demand_{current}$$

The constraint has migrated to the market. Applying the Five Focusing Steps to this new constraint, the organization might: exploit the market constraint by ensuring sales quotas and incentive structures prioritize the highest-margin product lines; subordinate operations by offering guaranteed shorter lead times (now feasible with excess capacity) as a market differentiator; and elevate the market constraint by launching a targeted marketing campaign or entering an adjacent market segment that the newly available capacity can now serve.

### Common Pitfalls

- **Continuing to manage the old internal constraint with the same intensity after migration**: Maintaining tight buffer management, overtime authorization, and priority scheduling around a resource that is no longer the true bottleneck wastes management attention and can obscure the real (market) constraint that now requires focus — a direct example of inertia becoming the new constraint.
- **Failing to distinguish market migration from mismanaged subordination**: Underutilized internal capacity can sometimes result from poor subordination or scheduling policy rather than genuine insufficient market demand; treating every symptom of internal idle capacity as proof of market migration without verifying the root cause can lead to premature or misdirected sales/marketing investment.
- **Applying internal operational tools (buffer management, DBR scheduling) directly to the market without translation**: The market cannot be scheduled or buffered in the same literal sense as a machine; attempting to force internal-constraint management techniques onto demand generation without adapting them to sales and marketing context tends to be ineffective.
- **Treating market constraint migration as permanent**: Market conditions, competitive dynamics, and demand levels change; an organization that successfully elevates its market constraint (grows demand) may find the constraint migrates back to an internal resource once new demand approaches or exceeds the elevated internal capacity, requiring the Five Focusing Steps to be reapplied again.
- **Elevating the market constraint without first exploiting it**: Investing heavily in demand generation (elevation) before ensuring existing sales processes, pricing, and lead conversion are optimized (exploitation) risks the same inefficiency the Five Focusing Steps sequence is designed to avoid at the internal-constraint level.

**Next Steps**

- The Five Focusing Steps: Identify, Exploit, Subordinate, Elevate, and Prevent Inertia
- Capital investment as an elevation strategy and its role in triggering migration
- Elevation options including overtime, shifts, and outsourcing
- Cost benefit analysis of elevation using Throughput Accounting
- Throughput Accounting applied to sales and marketing decision-making
- Policy inertia and organizational resistance to re-identifying the constraint