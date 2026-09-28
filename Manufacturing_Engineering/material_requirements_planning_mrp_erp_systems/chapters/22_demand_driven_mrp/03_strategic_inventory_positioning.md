## Strategic Inventory Positioning

### Overview

Strategic Inventory Positioning is the foundational first component of the Demand Driven MRP (DDMRP) methodology, addressing the question of **where** in a multi-level Bill of Materials and supply chain structure decoupling points (buffers) should be placed to most effectively absorb variability while minimizing total inventory investment and lead-time exposure. Rather than buffering every item uniformly or relying on MRP's default full-BOM dependent-demand propagation (in which forecast error and lot-sizing lumpiness cascade through every level, as examined in the Bullwhip Effect topic), Strategic Inventory Positioning applies a structured set of factors to deliberately select a limited number of strategic points where decoupling buffers will be established, allowing the segments between those points to operate independently of upstream/downstream variability.

### Key Points

- A **decoupling point** is a position in the BOM or supply chain where a strategically sized buffer breaks the direct, cumulative dependency between upstream supply variability and downstream demand variability — the same underlying "push-pull boundary" concept discussed in Hybrid Push-Pull Systems, formalized here with a specific, criteria-driven selection methodology.
- DDMRP identifies **six factors** for evaluating where to position strategic decoupling points: Customer Tolerance Time, Market Potential Lead Time, Sales Order Visibility, External Variability, Inventory Leverage/Flexibility, and Critical Operation Protection.
- The single most important driver in most implementations is the relationship between **Customer Tolerance Time** (how long a customer will wait) and the **Cumulative Lead Time** required to build/procure the item from scratch — when tolerance time is shorter than cumulative lead time, a decoupling point *must* exist somewhere upstream of the point of sale to bridge that gap.
- Positioning decoupling points **too far downstream** (e.g., only at finished goods) creates excessive finished-goods inventory exposure to product-variant proliferation; positioning them **too far upstream** (e.g., only at raw material) fails to protect against internal manufacturing lead-time and process variability.
- Strategic Inventory Positioning is explicitly the *first* of DDMRP's five components (Strategic Inventory Positioning, Buffer Profiles and Levels, Dynamic Adjustments, Demand Driven Planning, and Visible and Collaborative Execution) — the decoupling points selected here become the specific locations where subsequent DDMRP buffer-sizing and replenishment logic (covered in later chapter items) is applied.

### The Six Positioning Factors

```mermaid
flowchart TD
    ROOT["Where to place<br/>decoupling points? (svg_diagram)"] --> F1["1. Customer Tolerance Time<br/>(CTT)"]
    ROOT --> F2["2. Market Potential<br/>Lead Time"]
    ROOT --> F3["3. Sales Order<br/>Visibility Horizon"]
    ROOT --> F4["4. External<br/>Variability"]
    ROOT --> F5["5. Inventory Leverage<br/>and Flexibility"]
    ROOT --> F6["6. Critical Operation<br/>Protection"]
```

**1. Customer Tolerance Time (CTT)**

The length of time a customer is willing to wait between placing an order and receiving delivery. This is compared against the item's **Cumulative Lead Time (CLT)** — the sum of the longest sequential lead-time path through the entire BOM/routing structure, from raw material to finished, shippable product.

$$\text{If } CTT < CLT \implies \text{a decoupling point must exist upstream of the customer order point}$$

If a customer expects delivery in 3 days but the cumulative lead time to build the product from raw material is 45 days, some form of pre-positioned inventory (a decoupling buffer) *must* exist somewhere in the BOM structure to bridge the 42-day gap — the only design question is *where*, not *whether*.

**2. Market Potential Lead Time**

The lead time the organization could offer customers as a *competitive advantage* if strategically positioned buffers allowed faster delivery than the current cumulative lead time would otherwise permit — decoupling points are sometimes positioned specifically to enable a shorter market-facing lead time than competitors, turning inventory positioning into a deliberate commercial strategy rather than a purely operational one.

**3. Sales Order Visibility Horizon**

How far in advance genuine, firm customer orders (as opposed to forecast) are typically known. Where order visibility extends far enough to cover the cumulative lead time of an upstream segment, that segment can potentially be planned closer to true (order-driven) demand rather than requiring a decoupling buffer — visibility effectively substitutes for buffering in that segment.

**4. External Variability**

Segments of the BOM/supply chain exposed to high external variability (unreliable supplier lead times, volatile commodity availability, single-source supply risk) are stronger candidates for a protective decoupling point positioned immediately downstream of that variability source, preventing it from propagating further into the system.

**5. Inventory Leverage and Flexibility (Component Commonality)**

Positioning a decoupling point at a **shared/common component** used across multiple finished-good variants allows a single buffer to serve as the flexible source for many downstream configurations — often called positioning at the point of maximum commonality or the "T" in a product structure — reducing total inventory investment relative to buffering every finished-good variant independently.

**6. Critical Operation Protection**

Where a specific operation or resource is a genuine capacity constraint or is otherwise operationally critical (echoing Theory of Constraints logic), a decoupling point positioned to protect that operation from starvation-driven variability preserves its availability and throughput, similar in spirit to a DBR constraint buffer.

### The Commonality/Flexibility Principle: Positioning at the "T"

```mermaid
flowchart TD
    RM[Raw Materials] --> SUB["Common Subassembly<br/>(Decoupling Point:<br/>'T' point of the BOM structure)"]
    SUB --> V1[Finished Variant 1]
    SUB --> V2[Finished Variant 2]
    SUB --> V3[Finished Variant 3]
    SUB --> V4[Finished Variant 4]
```

When a product structure resembles a "T" — narrow variety upstream (common components/subassemblies), wide variety downstream (many finished-good configurations) — positioning the decoupling buffer at the common subassembly point provides the greatest inventory leverage: a single buffer of the common item supports rapid configuration into any of the many downstream variants, avoiding the need to independently forecast and buffer every finished-good SKU. This mirrors the postponement/delayed-differentiation principle found in supply chain design more broadly, and is directly analogous to the decoupling-point placement discussed under Hybrid Push-Pull Systems.

### Positioning Trade-offs Along the BOM/Supply Chain

| Decoupling Point Location | Advantages | Disadvantages |
| --- | --- | --- |
| Raw material (far upstream) | Minimal finished-goods inventory risk; maximum configuration flexibility | Long internal lead time still exposed to customer; does not protect against internal process variability |
| Common subassembly (mid-structure, at the "T") | High inventory leverage across variants; balances flexibility and lead-time reduction | Requires accurate identification of the true commonality point; subassembly-level demand variability must still be managed |
| Finished goods (far downstream) | Shortest customer-facing lead time; simplest replenishment logic | Highest inventory carrying cost when variant count is high; exposed to full demand-forecast risk per SKU |
| At a critical/constrained operation | Protects a genuine bottleneck from starvation | Does not by itself address customer lead-time gaps elsewhere in the structure |

In practice, an organization typically ends up with **several decoupling points** distributed across the BOM/supply-chain structure — not just one — with segments between them behaving as semi-independent, buffer-protected zones.

### Relationship to MRP and to Hybrid Push-Pull Systems

Strategic Inventory Positioning formalizes and systematizes the same underlying "decoupling point"/"order penetration point" concept introduced in Hybrid Push-Pull Systems, but with an explicit, criteria-driven (six-factor) selection methodology rather than an ad hoc push-pull boundary choice. Once positioned, the segments upstream of the outermost decoupling point can, in principle, still be planned using conventional MRP logic (particularly where long lead times and complex multi-tier sourcing genuinely warrant forecast-driven planning), while the segments at and downstream of decoupling points transition to DDMRP's demand-driven buffer replenishment logic (covered in subsequent chapter items: Buffer Profiles and Levels, Dynamic Adjustments, and Demand Driven Planning).

### Worked Example

An appliance manufacturer produces 22 finished-good SKUs (varying by color, control-panel configuration, and voltage) built from 4 common motor-and-chassis subassemblies. Applying the six factors:

- **CTT vs. CLT**: Customers expect 5-day delivery; cumulative lead time from raw steel/motor components through final assembly is 60 days → a decoupling point is clearly required upstream of the customer order point.
- **Sales Order Visibility**: Firm customer orders are typically known only about 3 days in advance — far shorter than the 60-day CLT, reinforcing the need for pre-positioned buffer inventory rather than pure order-driven planning throughout.
- **External Variability**: The motor component is single-sourced from an overseas supplier with historically variable 30–45 day lead times — a strong candidate for a protective decoupling point immediately after motor receipt/inspection.
- **Inventory Leverage**: The 4 common motor-and-chassis subassemblies feed all 22 finished-good variants — a classic "T" structure, making the subassembly level a high-leverage decoupling point candidate.
- **Critical Operation**: Final assembly/testing has ample capacity and is not a genuine constraint, so no additional decoupling point is required specifically for constraint protection at that stage.

**Resulting decoupling point placement**: (1) a buffer immediately after motor receipt/inspection (protecting against the volatile overseas supplier), and (2) a buffer at the common motor-and-chassis subassembly level (capturing inventory leverage across all 22 variants). Raw steel and other stable, short-lead-time components remain conventionally MRP-planned upstream of these buffers; final color/configuration assembly downstream of the subassembly buffer operates as a short, make-to-order-like segment against the 5-day customer tolerance time.

### Common Pitfalls

- Defaulting to finished-goods-only decoupling (buffering every SKU independently) in a high-variant environment, missing the inventory-leverage benefit available at a genuine upstream commonality point.
- Positioning a decoupling point without first calculating Cumulative Lead Time (CLT) against genuine Customer Tolerance Time (CTT), resulting in a buffer placement that does not actually close the real lead-time gap the customer experiences.
- Treating positioning as a one-time exercise rather than revisiting it as product mix, supplier lead times, or customer expectations evolve — the optimal set of decoupling points is not permanent.
- Ignoring External Variability when selecting positions, leaving a volatile, unreliable supply source unprotected by a buffer positioned immediately downstream of it.
- Conflating Strategic Inventory Positioning (the *where*) with Buffer Profiles and Levels (the *how much*) — positioning determines location; sizing (a separate DDMRP component) determines the buffer's actual zone quantities.

### Related Topics

- Buffer Profiles and Levels (DDMRP buffer sizing methodology)
- Dynamic Adjustments in Demand Driven MRP
- Hybrid Push-Pull Systems and MRP Integration (decoupling point/order penetration point concept)
- Bullwhip Effect and Variability Propagation
- Cumulative Lead Time calculation and BOM structure analysis
- Postponement and delayed differentiation strategy in supply chain design