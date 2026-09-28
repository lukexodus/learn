## Bottleneck versus Capacity Constrained Resource Distinctions

### Definitions

A **bottleneck** is a resource whose available capacity is less than or equal to the demand placed upon it. Formally, for a resource $r$ with available capacity $C_r$ and demand $D_r$ over a given planning horizon:

$$C_r \leq D_r$$

Whenever this condition holds, the resource dictates the throughput of the entire system: no amount of effort elsewhere can produce more output than the bottleneck allows, because every unit of product or service that requires that resource must physically pass through it. In Throughput Accounting terms, the bottleneck's rate of processing (in units per hour, or converted to Throughput Dollar-days if used for scheduling) directly sets the ceiling on system-wide Throughput ($T$).

A **Capacity Constrained Resource (CCR)** is a broader and more fragile category. A CCR is a resource whose utilization is close to capacity (typically defined as utilization exceeding some threshold, often cited informally as 80–90% depending on demand variability) such that, if it is not carefully scheduled, it can become a bottleneck due to fluctuations in product mix, demand, or scheduling inefficiency. Formally:

$$C_r - D_r \geq 0 \quad \text{but} \quad \frac{D_r}{C_r} \to 1$$

The CCR is not currently over capacity, but its margin of safety is thin enough that a change in product mix, a batch-size decision, or a scheduling error can push it into bottleneck status.

### Key Points

- **Bottleneck**: capacity < demand, always. It constrains output regardless of how well it is scheduled.
- **CCR**: capacity ≥ demand under current conditions, but the margin is small enough that mismanagement of sequencing or mix can create an effective bottleneck.
- Every bottleneck is, by definition, a CCR at the moment demand exceeds capacity — but not every CCR is a bottleneck. The CCR category exists precisely to flag resources that require protective scheduling before they cross the threshold into true bottleneck status.
- The distinction matters operationally: a bottleneck requires Drum-Buffer-Rope (DBR) subordination and active exploitation (per the Five Focusing Steps), while a CCR requires *monitoring* and *protective buffer management* to prevent drift into bottleneck territory.
- Non-bottlenecks (resources with substantial excess capacity) require neither of the above; over-optimizing them wastes management attention — this is one of Eliyahu Goldratt's central critiques of traditional cost accounting's emphasis on local efficiencies at every workstation.

### Distinguishing Table

| Attribute | Bottleneck | Capacity Constrained Resource (CCR) | Non-Bottleneck (Idle Resource) |
| --- | --- | --- | --- |
| Capacity vs. demand | $C_r \leq D_r$ | $C_r \gtrsim D_r$ (thin margin) | $C_r \gg D_r$ |
| Effect on system Throughput | Directly caps $T$ | Can cap $T$ if mismanaged | No direct effect if properly subordinated |
| Scheduling treatment | Drum (paces the whole system) | Watched closely; buffered | Scheduled to serve the Drum |
| Sensitivity to product mix changes | Low (already saturated) | High (a mix shift can tip it over) | Low (ample slack absorbs shifts) |
| Management priority (Five Focusing Steps) | Step 1–3 target (Identify, Exploit, Subordinate) | Step 1 candidate — must be checked every planning cycle | Step 4 candidate only after elevation elsewhere |

### The Product-Mix Sensitivity Problem

The reason the CCR category exists as distinct from "bottleneck" is that capacity utilization is not static — it depends on the *product mix* being run through the plant. A resource can show 85% aggregate utilization in a monthly average while still becoming a bottleneck in any given week if the mix shifts toward products that consume disproportionately more of that resource's time.

**Example**: Consider a machining center with 400 available hours per month.

- Product A requires 2 hours/unit; Product B requires 0.5 hours/unit.
- If demand is 150 units of A and 300 units of B: $150(2) + 300(0.5) = 300 + 150 = 450$ hours → this resource is a **bottleneck** ($450 > 400$).
- If demand shifts to 100 units of A and 300 units of B: $100(2) + 300(0.5) = 200 + 150 = 350$ hours → the resource is now a **CCR**, sitting at $350/400 = 87.5\%$ utilization. It is not currently a bottleneck, but a modest increase in Product A orders — which consume 4x the machine time per unit — would tip it back over the line.

This is why Goldratt's Theory of Constraints (TOC) literature warns against treating capacity classification as a one-time labeling exercise. A resource's status must be re-evaluated whenever the sales mix, order backlog, or engineering changes (e.g., a new routing that adds machine time) shift the demand side of the inequality.

### Diagram: Classification Decision Flow (svg_diagram)

```mermaid
flowchart TD
    A["Resource under review (svg_diagram)"] --> B{"Capacity <= Demand<br/>(current mix)?"}
    B -->|Yes| C["Bottleneck<br/>Directly caps system Throughput"]
    B -->|No| D{"Utilization near capacity<br/>(thin safety margin)?"}
    D -->|Yes| E["Capacity Constrained Resource (CCR)<br/>Monitor mix shifts, buffer schedule"]
    D -->|No| F["Non-Bottleneck<br/>Ample slack, subordinate to Drum"]
    C --> G["Apply Five Focusing Steps:<br/>Exploit, Subordinate, Elevate"]
    E --> H["Re-check every planning cycle<br/>or on mix/order changes"]
```

### Operational Implications for Scheduling

- **Bottleneck**: becomes the **Drum** in a Drum-Buffer-Rope system. Its schedule paces release of raw materials into the entire production line. Time lost at the bottleneck (setup, idle time, defects reaching it) is time lost for the whole system and can never be recovered — this underlies the Throughput Accounting principle that an hour saved at a non-bottleneck is a "mirage," while an hour saved at the bottleneck is a real system-wide gain.
- **CCR**: typically protected with a smaller, dedicated time or stock buffer distinct from the main constraint buffer, precisely because its risk of tipping into bottleneck status is mix-dependent rather than guaranteed. Some TOC practitioners refer to proactive CCR buffer management as maintaining a "capacity buffer."
- Misclassifying a CCR as a full bottleneck leads to over-investing in DBR mechanics (excess buffer, exaggerated batch-size discipline) at a resource that does not need it. Misclassifying a true bottleneck as a mere CCR leads to under-protecting it, risking Throughput loss the moment demand ticks upward. [Inference: the precise cost of misclassification is context-dependent on batch sizes, changeover times, and buffer sizing policy, and is not a fixed, universally quantifiable figure across implementations.]

### Related Topics

- Five Focusing Steps (Identify, Exploit, Subordinate, Elevate, Repeat) applied specifically to CCR monitoring
- Drum-Buffer-Rope (DBR) scheduling mechanics and buffer sizing
- Capacity buffer vs. constraint buffer vs. shipping buffer distinctions
- Elevating a constraint: capital investment decisions and their Throughput Accounting justification
- Statistical fluctuation and dependent events (the "match-stick" experiment) as the root cause of why CCRs behave unpredictably under variable demand