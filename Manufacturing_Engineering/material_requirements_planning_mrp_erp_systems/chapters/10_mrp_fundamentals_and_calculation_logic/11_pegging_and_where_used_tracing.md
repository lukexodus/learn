## Pegging and Where Used Tracing

### Definition

Pegging and where-used tracing are complementary traceability mechanisms that link a requirement at any point in the MRP calculation back to its source, or forward to its consumers. **Pegging** answers "why is this requirement here?" — tracing a specific gross requirement, planned order, or shortage back to the originating parent demand, up to and including the top-level sales order or forecast that ultimately caused it. **Where-used tracing** answers a related but distinct question — "everywhere this item is used" — identifying every parent structure and BOM position an item appears in, independent of any specific order or time period. Together they give planners the ability to move both up and down the demand chain from any point in the plan.

### Pegging

#### Definition

Pegging links a component's gross requirement in a specific period directly to the specific parent planned order (or scheduled receipt, or independent demand entry) that generated it — allowing a planner, upon seeing a shortage or exception message at any BOM level, to trace precisely which upstream order(s) are at risk.

$$\text{Peg}(c, t) \rightarrow \{(p_1, t_1), (p_2, t_2), \ldots\}$$

where a component $c$'s gross requirement in period $t$ is mapped to the set of parent planned order releases $(p_i, t_i)$ that contributed to it via BOM explosion.

#### Single-Level Pegging vs. Full Pegging

| Type | Scope | Use Case |
| --- | --- | --- |
| Single-Level Pegging | Links a requirement only to its immediate parent(s), one BOM level up | Quick "what's driving this" check |
| Full (End-Item) Pegging | Traces recursively all the way up to the top-level MPS entry or sales order | Complete shortage impact analysis, customer commitment risk assessment |

Single-level pegging is computationally lighter and sufficient for many day-to-day planning questions, but **full pegging** is what allows a planner to answer the business-critical question: "if this raw material is short, which specific customer orders will be late?"

#### Pegging Chain Example

```mermaid
flowchart BT
    A["Raw Material RM-88: Gross Req 500 Wk 2"] --> B["Sub-Assembly SA-40: Planned Release 250 Wk 2"]
    B --> C["Finished Good FG-12: Planned Release 125 Wk 5"]
    C --> D["MPS Entry: FG-12 Qty 125 Due Wk 8"]
    D --> E["Sales Order SO-9001: Customer ABC Corp, Due Wk 8"]
```

Reading this chain bottom-to-top (as generated) or top-to-bottom (as a planner would trace a shortage): a shortage discovered at RM-88 pegs directly back through SA-40 and FG-12 to the specific MPS entry and, ultimately, the specific sales order and customer whose delivery is at risk if RM-88 cannot be resolved in time.

#### Pegging and Shortage Impact Analysis

When a net requirement cannot be covered (a genuine material shortage identified during netting, not just a routine planned order), pegging is the mechanism that converts an abstract component-level shortage into an actionable, business-relevant statement: "Customer ABC Corp's order SO-9001, due Week 8, is at risk because RM-88 is short 200 units in Week 2." Without pegging, a planner would see only that RM-88 has a net requirement exceeding available supply, with no direct visibility into which specific downstream commitments are jeopardized.

### Where-Used Tracing

#### Definition

Where-used tracing (also called "where-used inquiry" or "used-on" reporting) identifies **every BOM position, across every parent item, in which a given component appears** — independent of any specific order, planned quantity, or time period. It is a structural/master-data query against the BOM relationships themselves, not a transactional trace through a specific MRP run's calculated demand.

$$\text{WhereUsed}(c) = \{ (p, \text{level}, \text{qty-per}) : c \text{ is a component of } p \}$$

#### Single-Level vs. Multi-Level Where-Used

| Type | Scope | Use Case |
| --- | --- | --- |
| Single-Level Where-Used | Immediate parent(s) only, one level up | Quick check of direct usage |
| Multi-Level (Full) Where-Used | Every parent, at every level, up to and including all top-level end items | Engineering change impact analysis, obsolescence assessment |

#### Where-Used Query Example

```mermaid
flowchart TD
    A["Query: Where is Fastener-X10 Used?"] --> B["Sub-Assembly SA-15 (qty-per: 4)"]
    A --> C["Sub-Assembly SA-22 (qty-per: 2)"]
    B --> D["Finished Good FG-01 (via SA-15)"]
    B --> E["Finished Good FG-03 (via SA-15)"]
    C --> F["Finished Good FG-07 (via SA-22)"]
```

This structural query answers "if I change or discontinue Fastener-X10, what products are affected?" — a question distinct from pegging, which instead answers "which specific open orders, right now, are affected by a shortage of this item."

### Pegging vs. Where-Used: Key Distinction

| Dimension | Pegging | Where-Used Tracing |
| --- | --- | --- |
| Basis | Transactional — tied to actual planned orders/requirements in a specific MRP run | Structural — tied to BOM master data relationships |
| Time-bound? | Yes — specific to periods and calculated quantities | No — reflects all structural relationships regardless of current demand |
| Primary use | Shortage impact analysis, order-risk tracing | Engineering change impact, obsolescence, cost roll-up scoping |
| Typical trigger | An exception message or shortage discovered during MRP | An engineering change request or component discontinuation |

### SVG Diagram: Pegging (Vertical/Transactional) vs. Where-Used (Structural) (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 300" font-family="Helvetica, Arial, sans-serif">
<text x="340" y="22" text-anchor="middle" font-size="15" font-weight="bold">Pegging vs. Where-Used Scope (svg_diagram)</text>

<text x="170" y="50" text-anchor="middle" font-size="12" font-weight="bold">Pegging (transactional)</text>

<rect x="110" y="70" width="120" height="35" fill="`#a8c5e8`" stroke="`#2e5c9e`" />

<text x="170" y="92" text-anchor="middle" font-size="10">SO-9001 (Wk 8)</text>

<line x1="170" y1="105" x2="170" y2="130" stroke="#333" marker-end="url(#arr8)" />

<rect x="110" y="130" width="120" height="35" fill="`#d6ecd6`" stroke="`#2e7d4f`" />

<text x="170" y="152" text-anchor="middle" font-size="10">FG-12 (Wk 5)</text>

<line x1="170" y1="165" x2="170" y2="190" stroke="#333" marker-end="url(#arr8)" />

<rect x="110" y="190" width="120" height="35" fill="`#f5c6c6`" stroke="`#c0392b`" />

<text x="170" y="212" text-anchor="middle" font-size="10">RM-88 (Wk 2, short)</text>

<text x="510" y="50" text-anchor="middle" font-size="12" font-weight="bold">Where-Used (structural)</text>

<rect x="450" y="220" width="120" height="35" fill="`#f5c6c6`" stroke="`#c0392b`" />

<text x="510" y="242" text-anchor="middle" font-size="10">Fastener-X10</text>

<line x1="480" y1="220" x2="440" y2="160" stroke="#333" marker-end="url(#arr8)" />

<line x1="540" y1="220" x2="580" y2="160" stroke="#333" marker-end="url(#arr8)" />

<rect x="380" y="125" width="120" height="35" fill="`#d6ecd6`" stroke="`#2e7d4f`" />

<text x="440" y="147" text-anchor="middle" font-size="10">SA-15</text>

<rect x="540" y="125" width="120" height="35" fill="`#d6ecd6`" stroke="`#2e7d4f`" />

<text x="600" y="147" text-anchor="middle" font-size="10">SA-22</text>

<line x1="440" y1="125" x2="410" y2="80" stroke="#333" marker-end="url(#arr8)" />

<line x1="440" y1="125" x2="470" y2="80" stroke="#333" marker-end="url(#arr8)" />

<rect x="380" y="50" width="90" height="30" fill="`#a8c5e8`" stroke="`#2e5c9e`" />

<text x="425" y="70" text-anchor="middle" font-size="9">FG-01</text>

<rect x="480" y="50" width="90" height="30" fill="`#a8c5e8`" stroke="`#2e5c9e`" />

<text x="525" y="70" text-anchor="middle" font-size="9">FG-03</text>

</svg>

### Practical Applications

#### Shortage Prioritization

When multiple items are simultaneously short, full pegging allows a planner to prioritize resolution efforts by **customer commitment value or urgency**, rather than working shortages in arbitrary order — expediting the raw material that pegs to the highest-priority, nearest-due customer order first.

#### Engineering Change Impact Assessment

Before implementing an engineering change (a component substitution, revision, or obsolescence), where-used tracing identifies **every product affected**, allowing engineering and planning to assess total change scope, required inventory disposition, and customer notification needs before committing to the change's effectivity date.

#### Order Cancellation Cascade

Pegging also supports the reverse operation: if a top-level sales order or MPS entry is cancelled, full pegging identifies every dependent planned order across every BOM level that was generated solely to support that now-cancelled demand — allowing those orders to be cleanly cancelled or reduced rather than left as orphaned, unnecessary planned supply.

### Key Points

- **Pegging** is transactional and time-bound — it traces a specific calculated requirement back to the specific parent orders that generated it within a given MRP run.
- **Where-used tracing** is structural and time-independent — it identifies every BOM relationship an item participates in, regardless of current demand or planning period.
- **Single-level** pegging/where-used answers immediate "one level up" questions quickly; **full/multi-level** tracing answers the complete "all the way to the top or bottom" question needed for genuine impact analysis.
- Pegging is the mechanism that converts an abstract component shortage into an **actionable, customer-order-specific risk statement**.
- Where-used tracing is the standard first step before any **engineering change** is implemented, ensuring full scope of impact is understood before effectivity dates are set.

### Common Pitfalls

- Relying on single-level pegging alone when a genuine shortage requires full, end-to-end tracing to understand true customer commitment risk.
- Confusing where-used tracing (structural, all possible usage) with pegging (transactional, only currently planned/calculated demand) — using one when the other is actually needed for the question at hand.
- Failing to re-run where-used analysis after a BOM restructuring, relying on stale usage information when assessing a new engineering change's impact.
- Not leveraging pegging when cancelling top-level demand, leaving orphaned planned orders throughout lower BOM levels that were never actually needed.
- Assuming pegging automatically accounts for **effectivity-driven** BOM variation — a component's pegged relationship to a parent may differ depending on which BOM revision was effective for a given order.

### Related Topics

- BOM Explosion and Requirements Netting
- Low-Level Codes and Processing Sequence
- Exception Messages and Action Message Management
- Effectivity Control by Date, Serial Number, and Lot
- Engineering Change Order (ECO) Management
- Allocation, Reservation, and Availability Checking
- Master Production Scheduling and Order Cancellation Handling
- Planned Order Receipts and Planned Order Releases