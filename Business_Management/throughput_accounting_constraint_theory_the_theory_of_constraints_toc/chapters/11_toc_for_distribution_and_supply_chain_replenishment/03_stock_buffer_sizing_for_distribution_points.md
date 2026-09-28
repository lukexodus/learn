## Stock Buffer Sizing for Distribution Points

### Purpose and Scope

Stock buffer sizing for distribution points is the application of TOC buffer-sizing logic — established generally for production order buffers under dynamic buffer sizing — to inventory held at nodes in a distribution network (regional distribution centers, warehouses, retail locations) under pull-based replenishment. Unlike a production time buffer, which protects a due date against processing-time variability, a distribution stock buffer protects **availability** against demand and replenishment-lead-time variability: it must hold enough stock to cover expected consumption during the time it takes to replenish, plus a margin for variability in both consumption and replenishment lead time.

### The Core Sizing Formula

The foundational stock buffer size for a single SKU at a single distribution point combines average demand during the replenishment lead time with a variability-driven safety margin:

$$B = \bar{D} \times LT + z \times \sigma_{DLT}$$

where:

- $\bar{D}$ = average demand per unit time (e.g., units/day)
- $LT$ = replenishment lead time (time from triggering a replenishment order to stock arriving)
- $z$ = service-level multiplier (e.g., 1.645 for ~95%, 2.33 for ~99%, under a normal-demand assumption)
- $\sigma_{DLT}$ = standard deviation of demand *during the lead time*, which combines both demand variability and lead-time variability

### Computing Demand-During-Lead-Time Variability

When both demand and lead time vary independently, $\sigma_{DLT}$ must account for both sources rather than treating lead time as fixed:

$$\sigma_{DLT} = \sqrt{LT \times \sigma_D^2 + \bar{D}^2 \times \sigma_{LT}^2}$$

where $\sigma_D$ is the standard deviation of demand per period and $\sigma_{LT}$ is the standard deviation of the replenishment lead time itself. This combined formula matters because lead-time variability (supplier delays, transportation disruption, production scheduling slips upstream) can contribute as much or more risk than demand variability alone, and a buffer sized only against demand variance while ignoring lead-time variance will be systematically undersized whenever the upstream replenishment process itself is inconsistent.

### Worked Example

A distribution point has:

- Average daily demand $\bar{D} = 40$ units/day
- Demand standard deviation $\sigma_D = 8$ units/day
- Average replenishment lead time $LT = 6$ days
- Lead time standard deviation $\sigma_{LT} = 1.5$ days
- Target service level: 95% ($z = 1.645$)

**Step 1 — Base stock (average demand during lead time):**

$$\bar{D} \times LT = 40 \times 6 = 240 \text{ units}$$

**Step 2 — Combined demand-during-lead-time variability:**

$$\sigma_{DLT} = \sqrt{6 \times 8^2 + 40^2 \times 1.5^2} = \sqrt{6 \times 64 + 1600 \times 2.25} = \sqrt{384 + 3600} = \sqrt{3984} \approx 63.1$$

**Step 3 — Safety margin:**

$$z \times \sigma_{DLT} = 1.645 \times 63.1 \approx 103.8 \text{ units}$$

**Step 4 — Total buffer:**

$$B = 240 + 103.8 \approx 343.8 \Rightarrow 344 \text{ units}$$

Note the substantial contribution from lead-time variability ($40^2 \times 1.5^2 = 3600$) relative to demand variability alone ($6 \times 64 = 384$) — in this example, lead-time inconsistency accounts for roughly 90% of the variance term, meaning improving supplier/replenishment reliability would reduce required buffer size far more effectively than attempting to further stabilize demand.

### TOC-Specific Refinement: Buffer as a Zone System, Not a Single Trigger Point

Standard reorder-point inventory models treat $B$ as a single trigger threshold. TOC Replenishment instead divides the calculated buffer into the same three-zone structure used in production buffer management (green/yellow/red), applied here to on-hand stock level rather than time-elapsed:

$$\text{Green (top third)}: \quad \frac{2B}{3} < \text{Stock Level} \leq B$$



$$\text{Yellow (middle third)}: \quad \frac{B}{3} < \text{Stock Level} \leq \frac{2B}{3}$$



$$\text{Red (bottom third)}: \quad 0 \leq \text{Stock Level} \leq \frac{B}{3}$$

Replenishment is triggered continuously as consumption occurs (pull-based, not periodic), and the zone the current stock level falls into drives priority: a SKU whose stock has fallen into red at this location is replenished with higher urgency than one still in green, mirroring the buffer penetration alerting logic used in production scheduling but applied to physical stock-on-hand rather than elapsed time against a due date.

### Diagram: Stock Buffer Zone Structure at a Distribution Point

```mermaid
flowchart TD
    A[Calculate buffer size B:<br/>average demand during lead time<br/>plus z times sigma_DLT] --> B[Divide B into three equal zones]
    B --> C[Green: top third of B<br/>0 to 33% consumed]
    B --> D[Yellow: middle third of B<br/>33 to 67% consumed]
    B --> E[Red: bottom third of B<br/>67 to 100% consumed]
    C --> F[Track daily stock-on-hand<br/>against zone thresholds]
    D --> F
    E --> F
    F --> G{Current zone?}
    G -->|Green| H[Normal replenishment priority]
    G -->|Yellow| I[Elevated monitoring]
    G -->|Red| J[Expedited replenishment priority]
```

### Dynamic Recalibration Applied to Distribution Buffers

The same trim-and-recover logic used for production order buffers applies directly to distribution stock buffers: tracking the zone distribution at the point of each replenishment cycle (or at fixed review intervals) reveals whether the buffer is correctly sized.

- **Persistent time spent in green, replenishment consistently arriving well before stock approaches red** → buffer is likely oversized; trim incrementally (commonly 10–15% per adjustment) and re-observe
- **Frequent stockouts or persistent dwell in red** → buffer is likely undersized; increase incrementally and re-observe
- **Stable oscillation centered around yellow, replenishment reliably arriving before red is reached** → buffer is well calibrated

$$B_{new} = B_{old} \times (1 \pm r_{trim})$$

This mirrors the recalibration cadence guidance from dynamic buffer sizing generally: sufficient sample size (multiple full replenishment cycles) should be observed before adjusting, to avoid reacting to short-term noise rather than genuine drift in demand or lead-time variability.

### Interaction With Buffer Aggregation Across the Network

Where a distribution point sits downstream of a centralized pooled buffer (per aggregating variability across the supply chain), its own local buffer size should reflect only the variability *not already absorbed* by the upstream centralized buffer — over-sizing local distribution-point buffers on top of an already well-sized central buffer reintroduces the excess-inventory cost that centralization was intended to eliminate. In a well-designed multi-echelon TOC Replenishment network, local distribution-point buffers are generally sized smaller and are more responsive (shorter effective lead time, since they draw from a nearby, already-stocked central buffer rather than from a distant factory), while the central buffer carries the larger pooled-variability protection.

### Common Sizing Pitfalls

- **Treating lead time as a fixed constant** when it is genuinely variable, systematically undersizing buffers by ignoring the $\sigma_{LT}$ term entirely — a frequent error when lead-time data is drawn from a single "standard" quoted transit time rather than observed historical variability
- **Sizing every SKU at a location identically** regardless of that SKU's individual demand and lead-time variability, producing chronic overstock on stable, low-variance items and chronic stockout risk on volatile, high-variance items simultaneously
- **Failing to distinguish new-product or promotional-period variability from steady-state variability**, applying a buffer size calibrated during stable demand to a period of genuinely different variability characteristics without adjustment
- **Not accounting for correlation between demand and lead-time variability** — e.g., high-demand periods sometimes coinciding with supplier capacity strain and therefore longer lead times — which the independent-variance formula above does not capture and would require a more advanced joint-distribution approach to size precisely

### Related Topics

- Pull Based Replenishment versus Forecast Based Push
- Aggregating Variability Across the Supply Chain
- Dynamic Buffer Sizing Over Time
- Buffer Zones Red Yellow and Green
- Buffer Penetration Alerts and Expediting Decisions