## Wear Parts Inventory and Spare Parts Strategy


### Introduction and Scope

A **wear part** is a component that is expected to degrade through normal operation and to be replaced repeatedly during the life of the host equipment. In End-Effectors & Tooling, wear parts include vacuum cups and pads, gripper finger pads and inserts, spot-weld tips and caps, dispensing nozzles and needles, screwdriving bits and magnets, abrasive discs and belts, seals and O-rings, filters and silencers, tool-changer locking elements, and flexing cables and hoses.

A **spare parts strategy** is the set of policies that determines *which* parts to hold, *how many*, *where*, *for how long*, *from whom they are sourced*, and *how they are issued, tracked, and replenished*. The goal is to achieve a required level of tool availability at the lowest total cost, while limiting the risk of both stock-outs (downtime, scrap) and excess inventory (capital tied up, obsolescence, shelf-life expiry).

End-effector spares have characteristics that make the strategy distinctive:

- **High consumption, low unit cost.** Cups, tips, and nozzles are consumed at a steady rate and are usually inexpensive, but a missing one can stop a line.
- **Shelf-life sensitivity.** Elastomers, adhesives, lubricants, and abrasives age in storage.
- **Variant proliferation.** Many tool designs, cup geometries, and pad materials multiply stock-keeping units (SKUs) unless standardized.
- **Quality coupling.** The spare must match the qualified part exactly, since a substitute can change grip force, seal quality, or weld nugget size.
- **Mixed demand patterns.** Consumables show regular demand, while structural or drive components show rare, lumpy demand.
- **Complete-tool spares.** Entire verified end-effectors are often held as pool spares, not just components.

This reference covers:

- Classification of spares and criticality analysis
- Demand forecasting from usage, failure data, and wear models
- Inventory models: reorder point, min/max, economic order quantity, and service-level targets
- Methods for intermittent (lumpy) demand
- Spare-part pooling and tool-pool sizing
- Shelf life, storage, and handling
- Sourcing, supplier management, and obsolescence
- Kitting, issue control, and CMMS integration
- Performance metrics and continuous improvement
- A reference Python implementation

**Key Points**

- Spare parts decisions should follow from *failure mode, consequence, lead time, and consumption pattern*, not from habit or a single blanket stocking rule.
- Differentiate **consumables** (steady, forecastable demand) from **insurance spares** (rare, high-impact demand); the inventory model differs for each.
- Tie consumption forecasts to *usage* (cycles, welds, screws, dispensed volume), because wear is driven by usage rather than by calendar time.
- Treat the spare as a qualified part. Controlled part numbers, receiving inspection, and traceability protect product quality.
- Total cost includes purchasing, holding, ordering, stock-out, and obsolescence, so minimizing any single one can raise the total.

---

### Classification of End-Effector Spares

A structured classification is the foundation for setting stocking rules.

| Class | Description | Examples | Demand Pattern | Typical Stocking Approach |
| --- | --- | --- | --- | --- |
| Consumables | Replaced frequently by design | Vacuum cups, finger pads, bits, nozzles, weld tips, filters, O-rings | Steady, high volume | Min/max or reorder-point with safety stock; vendor-managed inventory where practical |
| Wear kits | Bundled service sets | Seal kits, bearing kits, tool-changer service kits | Predictable, tied to PM | Stock by installed base and PM schedule |
| Repairable components | Can be restored and returned to service | Grippers, spindles, valves, ejectors, tool-changer masters | Intermittent | Rotable pool with repair loop |
| Insurance (critical) spares | High consequence, long lead time, rare failure | Servo gripper drive, custom fingers, proprietary sensors | Rare, lumpy | Hold minimal quantity (often one) justified by risk |
| Complete tool spares | Fully assembled, verified end-effectors | Spare gripper, welding gun cap assembly | Driven by rotation and failures | Tool-pool sized to rotation plus failure buffer |
| Commodity items | Standard, readily available | Fasteners, common fittings, standard tubing | Low value, widely available | Low-effort replenishment (two-bin) |
| Custom/engineered parts | Made to order for a specific tool | Machined jaws, custom suction plates | Rare, long lead time | Hold insurance stock or maintain drawings for rapid manufacture |

**Related classifications used for prioritization:**

- **ABC analysis** ranks items by annual consumption value. Class A items (a small share of SKUs accounting for most of the spend) receive tight control; class C items receive simple rules.
- **XYZ analysis** ranks items by demand variability (X stable, Y moderate, Z erratic), which guides forecasting method.
- **VED analysis** ranks items by criticality (Vital, Essential, Desirable), which governs the service level target.
- **FSN analysis** ranks items by movement (Fast, Slow, Non-moving), which flags obsolescence candidates.

Combining ABC with XYZ or VED produces a matrix that assigns a policy to each cell.

|  | **X (stable)** | **Y (moderate)** | **Z (erratic)** |
| --- | --- | --- | --- |
| **A (high value)** | Tight reorder point, frequent review | Forecast with safety stock, monitor | Hold minimal stock; order to demand; consider vendor consignment |
| **B (medium value)** | Min/max, periodic review | Min/max with higher safety stock | Case-by-case, risk-based |
| **C (low value)** | Two-bin or automatic replenishment | Two-bin with buffer | Bulk-buy once; accept some excess |

---

### Criticality Analysis

Criticality determines how much service level a spare deserves. A practical scoring approach rates each spare on several dimensions.

| Factor | Question | Scale (Illustrative) |
| --- | --- | --- |
| Consequence of stock-out | How severe is the downtime, scrap, or safety effect if the part is unavailable? | 1 (negligible) to 5 (line stoppage or safety impact) |
| Failure likelihood | How often is replacement required? | 1 (rare) to 5 (frequent) |
| Lead time | How long does replenishment take? | 1 (same day) to 5 (months) |
| Substitutability | Can a qualified alternative be used? | 1 (easy) to 5 (none) |
| Cost of holding | Unit value and storage burden | 1 (cheap) to 5 (expensive) |

A composite score, such as a weighted sum of consequence, lead time, and substitutability less a holding penalty, ranks items for service-level assignment. [Inference: the weights are engineering judgment and should be calibrated through review of historical stock-outs and downtime cost.]

A risk-based view of an individual spare multiplies the probability of needing it during lead time by the consequence of not having it:

$$\text{Risk}_{\text{stock-out}} \approx P(\text{demand during } L \ge \text{stock}) \times C_{\text{stock-out}}$$

The stocking decision is justified when the expected stock-out cost avoided exceeds the holding cost of the part.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 400" width="680" height="400" role="img" aria-labelledby="sp1">
<title id="sp1">Spare Part Criticality and Stocking Matrix (svg_diagram)</title>
<rect x="0" y="0" width="680" height="400" fill="#ffffff" />
<text x="340" y="24" font-family="Arial, sans-serif" font-size="15" font-weight="bold" text-anchor="middle" fill="#222222">Spare Part Criticality and Stocking Matrix (svg_diagram)</text>
<line x1="90" y1="50" x2="90" y2="330" stroke="#333333" stroke-width="1.5" />
<line x1="90" y1="330" x2="640" y2="330" stroke="#333333" stroke-width="1.5" />
<line x1="365" y1="50" x2="365" y2="330" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<line x1="90" y1="190" x2="640" y2="190" stroke="#999999" stroke-width="1" stroke-dasharray="5,4" />
<rect x="92" y="52" width="271" height="136" fill="#fff3e0" />
<rect x="367" y="52" width="271" height="136" fill="#ffebee" />
<rect x="92" y="192" width="271" height="136" fill="#e8f5e9" />
<rect x="367" y="192" width="271" height="136" fill="#e3f2fd" />
<text x="227" y="82" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#e65100">Hold insurance spare</text>
<text x="227" y="102" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">High consequence, rare demand</text>
<text x="227" y="120" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">e.g., custom gripper drive, proprietary sensor</text>
<text x="502" y="82" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#b71c1c">Stock with high service level</text>
<text x="502" y="102" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">High consequence, frequent demand</text>
<text x="502" y="120" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">e.g., weld tips, vacuum cups on a bottleneck line</text>
<text x="227" y="222" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#1b5e20">Order on demand</text>
<text x="227" y="242" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Low consequence, rare demand</text>
<text x="227" y="260" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">e.g., spare brackets, uncommon fittings</text>
<text x="502" y="222" font-family="Arial, sans-serif" font-size="13" font-weight="bold" text-anchor="middle" fill="#0d47a1">Two-bin or min/max</text>
<text x="502" y="242" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Low consequence, frequent demand</text>
<text x="502" y="260" font-family="Arial, sans-serif" font-size="11" text-anchor="middle" fill="#555555">e.g., filters, O-rings, standard fittings</text>
<text x="365" y="360" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333">Demand frequency (rare to frequent)</text>
<text x="30" y="190" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#333333" transform="rotate(-90 30 190)">Consequence of stock-out (low to high)</text>
</svg>

---

### Demand Forecasting for Wear Parts

#### Usage-Based Demand

Because wear is driven by usage, consumption forecasts should be derived from production plans and tool life, not from historical purchases alone.

$$D_{\text{period}} = \frac{N_{\text{cycles,period}} \times n_{\text{parts per tool}}}{L_{\text{part}}}$$

where $N_{\text{cycles,period}}$ is the number of cycles (or welds, screws, or dispensed units) in the period, $n_{\text{parts per tool}}$ is the count of the wear part installed per tool (e.g., six cups per gripper), and $L_{\text{part}}$ is the replacement life in cycles.

**Example.** A cell runs 1,800,000 cycles per month. Each gripper has 8 vacuum cups with a replacement life of 400,000 cycles, and 3 grippers are in service:

$$D = \frac{1{,}800{,}000 \times 8 \times 3 / 3}{400{,}000}$$

Interpreting this carefully: if the 1,800,000 cycles are the total picks and each pick uses one gripper with 8 cups, each cup experiences 1,800,000 / 3 = 600,000 cycles per month when the load is shared across the three grippers equally. Cups consumed per month:

$$D = \frac{600{,}000 \times 8 \times 3}{400{,}000} = 36 \text{ cups per month}$$

The key point is to define clearly whether the cycle count is per tool or per cell, since the demand formula multiplies the per-part cycle exposure by the number of installed parts.

#### Accounting for Replacement Variability

Actual life varies. Using a Weibull life model, the fraction of parts that fail before a planned replacement age influences unplanned demand. Two demand streams result:

- **Planned demand** from scheduled replacement (predictable, derived from the PM plan)
- **Unplanned demand** from early failures, damage, and crashes (random, derived from history)

A simple combined estimate is:

$$D_{\text{total}} = D_{\text{planned}} + D_{\text{unplanned}}$$

Separate tracking of the two streams prevents scheduled replacements from masking a rising failure rate.

#### Time-Series Forecasting

For items with enough history, standard methods apply:

| Method | Best For | Notes |
| --- | --- | --- |
| Moving average | Stable demand | Simple, lags trends |
| Simple exponential smoothing | Stable level with noise | $\hat{D}_{t+1} = \alpha D_t + (1-\alpha)\hat{D}_t$ |
| Holt (trend) and Holt-Winters (seasonal) | Trending or seasonal demand | Requires adequate history |
| Regression on drivers | Demand tied to production volume | Use cycles, welds, or shipments as the regressor |
| Croston's method and variants | Intermittent demand | See below |

When the forecast error matters for safety stock, track the standard deviation of the forecast error, not just of demand, since the safety stock protects against *forecast error* over the lead time.

#### Intermittent (Lumpy) Demand

Many insurance spares show long runs of zero demand punctuated by occasional orders. Conventional methods overreact to each non-zero demand. **Croston's method** smooths the demand size and the inter-demand interval separately:

$$\hat{z}_{t} = \alpha\, z_t + (1-\alpha)\hat{z}_{t-1}, \qquad \hat{p}_{t} = \alpha\, p_t + (1-\alpha)\hat{p}_{t-1}$$



$$\hat{D} = \frac{\hat{z}}{\hat{p}}$$

where $z_t$ is the size of the demand when it occurs and $p_t$ is the interval since the previous demand. Updates occur only in periods with non-zero demand. Croston's estimator is known to be slightly biased upward. The Syntetos-Boylan Approximation (SBA) applies a correction factor $(1 - \alpha/2)$ to reduce this bias.

Intermittent items are classified by two statistics:

- **Average demand interval (ADI):** mean number of periods between demands
- **Squared coefficient of variation (CV²):** variability of the demand size

A commonly cited scheme (Syntetos-Boylan-Croston) uses thresholds of roughly ADI = 1.32 and CV² = 0.49 to distinguish *smooth, erratic, intermittent,* and *lumpy* demand and to select a forecasting method. [Inference: the cut-off values are widely cited guidelines and should be confirmed against the plant's data.]

For very rare items, a reliability approach can replace forecasting: estimate the failure rate $\lambda$ per installed unit from fleet data and use a Poisson model for demand during the lead time (see *Probabilistic Stocking for Rare Items*).

---

### Core Inventory Models

#### Reorder Point with Safety Stock

For continuous-review policies, an order is placed when inventory position falls to the reorder point:

$$ROP = \mu_L + SS$$

where $\mu_L$ is mean demand during lead time and $SS$ is the safety stock. For daily demand with mean $d$ and standard deviation $\sigma_d$, and lead time with mean $L$ and standard deviation $\sigma_L$ (days):

$$\mu_L = d\,L, \qquad \sigma_{DL} = \sqrt{L\,\sigma_d^2 + d^2\sigma_L^2}$$



$$SS = z\,\sigma_{DL}$$

The safety factor $z$ is the standard-normal quantile for the cycle service level (probability of no stock-out per replenishment cycle):

| Cycle service level | $z$ |
| --- | --- |
| 90% | 1.28 |
| 95% | 1.65 |
| 97.5% | 1.96 |
| 99% | 2.33 |
| 99.9% | 3.09 |

The formula assumes approximately normal demand during lead time with independent periods. This assumption is poor for low-volume, lumpy items, where discrete distributions are better (see below).

#### Economic Order Quantity

The Economic Order Quantity balances ordering cost against holding cost:

$$Q^{*} = \sqrt{\frac{2\,D\,S}{H}}$$

where $D$ is annual demand, $S$ is the fixed cost per order, and $H$ is the annual holding cost per unit ($H = h \times c$, with $h$ the holding-cost rate and $c$ the unit cost). The classical EOQ assumes constant demand, a fixed lead time, and no quantity discounts. In practice, adjust $Q^{*}$ for pack sizes, minimum order quantities, price breaks, shelf life, and storage limits.

**Example.** Annual demand for weld caps is 24,000 units, ordering cost is $40, unit cost is $0.85, and the holding rate is 22% per year:

$$H = 0.22 \times 0.85 = 0.187, \qquad Q^{*} = \sqrt{\frac{2 \times 24{,}000 \times 40}{0.187}} = \sqrt{10{,}267{,}380} \approx 3{,}204 \text{ units}$$

An order of about 3,200 units, rounded to the supplier pack size, minimizes the combined ordering and holding cost under the stated assumptions.

#### Min/Max and Two-Bin Systems

For low-value consumables, administrative simplicity matters more than optimization.

- **Min/max:** reorder up to *max* when stock falls to *min*. Set $\text{min} = ROP$ and $\text{max} = ROP + Q$.
- **Two-bin (kanban):** two containers hold the item; when the first empties, the second is used and a replenishment signal is triggered. Bin size equals the reorder point demand during lead time plus safety stock. The method is robust, visual, and needs no counting for class C items.

#### Periodic Review (Order-Up-To)

When suppliers deliver on a fixed schedule or when consolidating orders, the order-up-to level covers demand over the review period plus lead time:

$$S_{\text{up}} = d\,(R + L) + z\,\sigma_d\sqrt{R + L}$$

where $R$ is the review period. Orders are placed at each review to bring inventory position back to $S_{\text{up}}$.

#### Probabilistic Stocking for Rare Items

For insurance spares with low failure rates, demand during the lead time is often modeled as Poisson. With $n$ installed units, failure rate $\lambda$ per unit per year, and lead time $L$ in years, the expected demand during lead time is:

$$\mu = n\,\lambda\,L$$

The probability of at most $s$ demands during the lead time is:

$$P(X \le s) = \sum_{k=0}^{s} \frac{e^{-\mu}\mu^{k}}{k!}$$

Choose the smallest $s$ such that $P(X \le s) \ge$ the target service level.

**Example.** A fleet of 20 servo grippers has $\lambda = 0.05$ failures per unit per year and a supplier lead time of 12 weeks ($L = 0.23$ year):

$$\mu = 20 \times 0.05 \times 0.23 = 0.23$$



$$P(X \le 0) = e^{-0.23} = 0.795, \qquad P(X \le 1) = 0.795\,(1 + 0.23) = 0.978$$

To meet a 95% service level, one spare covers the lead-time demand ($0.978 \ge 0.95$); a service level of 99% would require two spares ($P(X \le 2) \approx 0.998$). The adequacy of the Poisson assumption depends on failures being independent and on constant failure rate, so it applies less well to wear-out components where failures cluster at end of life.

#### Choosing a Model

```mermaid
flowchart TD
    A["Spare part SKU"] --> B{"Criticality and consequence of stock-out"}
    B -->|Low| C{"Unit value and demand frequency"}
    B -->|High| D{"Demand pattern"}
    C -->|Low value, frequent| E["Two-bin or min/max replenishment"]
    C -->|Low value, rare| F["Order on demand or bulk-buy once"]
    D -->|Frequent, forecastable| G["Reorder point with safety stock at high service level"]
    D -->|Rare, lumpy| H{"Failure data available?"}
    H -->|Yes| I["Poisson or reliability-based stocking level"]
    H -->|No| J["Hold one insurance spare and review annually"]
    G --> K{"Wear-out component with Weibull beta greater than 1?"}
    K -->|Yes| L["Drive demand from PM schedule and cycle counters"]
    K -->|No| M["Drive demand from historical consumption"]
```

---

### Total Cost Perspective

The total annual cost of managing a spare is the sum of several components:

$$TC = C_{\text{purchase}} + C_{\text{order}} + C_{\text{hold}} + C_{\text{stock-out}} + C_{\text{obsolescence}}$$

| Component | Contents |
| --- | --- |
| Purchase | Unit price times quantity; volume discounts |
| Ordering | Requisition, approval, receiving, inspection, freight |
| Holding | Capital cost, storage space, handling, insurance, shrinkage; often estimated as a percentage of inventory value per year |
| Stock-out | Downtime, scrap, expediting fees, overtime, quality risk |
| Obsolescence/expiry | Write-off of parts that age out or become unusable after a tool redesign |

The holding-cost rate used in models typically combines cost of capital, storage, insurance, and obsolescence risk. Estimates vary widely by organization, so the rate should come from the finance function rather than from a generic default.

**Stock-out cost for line-critical consumables.** The cost of a stock-out is often much larger than the cost of the part. If a missing nozzle stops a line producing $X per hour, the stock-out cost is $X$ times the hours lost plus expediting fees, which justifies a high service level on inexpensive but critical items. A frequent mistake is to apply the same service level to all items rather than aligning it with the consequence.

---

### Tool-Pool and Rotable Spares Sizing

A **rotable pool** holds complete, verified spare end-effectors so that a tool needing service is swapped out and repaired offline, keeping the line running. Size the pool using the number of tools in service, the fraction under repair at any time, and the target availability of a spare.

If $N$ tools are in service, each tool returns for service at rate $\lambda$ (events per year, including scheduled PM and failures), and each service takes mean turnaround $T_r$ (years), then the expected number of tools in the repair loop at any time is:

$$\mu = N\,\lambda\,T_r$$

This is the mean of a Poisson demand on the spare pool (Palm's theorem for an ample-server repair system). The number of spares $s$ needed to achieve a target availability of spares is the smallest $s$ such that:

$$P(X \le s) = \sum_{k=0}^{s}\frac{e^{-\mu}\mu^k}{k!} \ge \text{target}$$

**Example.** A plant has 40 grippers in service. Each tool is serviced 6 times per year on average (PM and corrective), and offline turnaround averages 3 days ($T_r = 3/365 = 0.00822$ year):

$$\mu = 40 \times 6 \times 0.00822 = 1.97$$

Cumulative Poisson probabilities for $\mu = 1.97$:

| $s$ | $P(X \le s)$ |
| --- | --- |
| 2 | 0.68 |
| 3 | 0.86 |
| 4 | 0.95 |
| 5 | 0.98 |

A pool of 4 spare grippers gives about a 95% probability that a spare is available when a tool needs service. Palm's result assumes independent service events and a repair system that does not queue; if the repair shop has limited capacity, queueing increases the effective turnaround and the pool must grow. Tool pooling across similar tool types (via common interfaces and modular fingers) can lower the total pool size, since the demand variability averages out.

**Tool-pool management practices:**

- Each pool tool carries a **verified status tag** (date of last verification, performance data, cycle count).
- Rotate tools so that use is balanced, avoiding a single hard-worked tool.
- Keep a **first-article check** step when a pool tool enters service.
- Track each tool by ID so its maintenance history follows it between stations.

---

### Shelf Life, Storage, and Handling

Many end-effector spares degrade in storage, so aging must be controlled as part of the inventory strategy.

| Spare Type | Aging Mechanism | Storage Guidance (General) |
| --- | --- | --- |
| Elastomer cups, seals, O-rings | Hardening, cracking, set, ozone and UV attack | Cool, dark, dry; away from ozone sources and direct light; store without deformation |
| Silicone and polyurethane pads | Plasticizer migration, discoloration, adhesion to packaging | Original packaging; avoid contact with incompatible materials |
| Lubricants and greases | Oil separation, oxidation | Sealed, within shelf life, specified temperature range |
| Adhesive-backed pads and abrasives | Adhesive degradation, moisture absorption | Controlled temperature and humidity, FIFO |
| Weld tips and caps | Surface oxidation, damage to faces | Dry storage in protective packaging |
| Precision components (bits, nozzles, needles) | Damage from contact, corrosion | Protective cases; corrosion-inhibiting packaging |
| Electronics and sensors | Electrostatic discharge, humidity | ESD-safe packaging, controlled humidity |
| Filters | Contamination, moisture | Sealed packaging |

Practical rules:

- **FIFO or FEFO** (first-expired, first-out) issuing, with manufacture or expiry date recorded at receiving.
- **Label shelf-life limits** and quarantine items beyond them, since older elastomers may appear acceptable but have reduced performance. The limit depends on the material and the manufacturer's guidance.
- **Limit buy quantities** for aging items to the consumption within the shelf-life window, which sets an upper bound on EOQ and maximum stock.
- **Control the environment** where practical: temperature, humidity, light, and cleanliness. Where tolerances are specified by the supplier, follow them.
- **Segregate by variant** with clear bin labeling to prevent mix-ups between visually similar parts such as cups of different hardness or geometry.

---

### Sourcing, Supplier Management, and Obsolescence

#### Sourcing Choices

| Source | Advantages | Risks |
| --- | --- | --- |
| Original manufacturer (OEM) | Guaranteed fit and performance; warranty and support | Higher price; possible long lead time |
| Qualified alternative supplier | Lower price; shorter lead time | Requires qualification; potential variation in material or geometry |
| In-house or local manufacture | Fast turnaround for custom parts | Requires drawings, process control, and verification |
| Vendor-managed inventory (VMI) or consignment | Lower holding cost; supplier replenishes against usage | Needs data sharing and clear ownership terms |
| Distributor stock | Wide availability for standard parts | Less control of traceability |

**Qualification of alternates.** A substitute cup, pad, or seal should be validated for the characteristics that matter: material hardness, compound, geometry, grip retention, vacuum performance, and chemical compatibility. A change should be treated as a controlled change with documented approval, because substitution alters process behavior. Parts for regulated applications may require customer approval of the change.

#### Supplier Performance

Track on-time delivery, lead-time variability, quality (incoming defect rate), responsiveness, and price stability. Lead-time *variability* matters as much as the mean, because safety stock scales with $\sigma_{DL}$. Agreed service levels, blanket purchase orders with scheduled releases, and escalation contacts reduce risk for critical items.

#### Obsolescence Management

Tool designs, product models, and supplier catalogs change over time.

- **Monitor end-of-life notices** from manufacturers for grippers, sensors, and controllers.
- **Perform a last-time buy** analysis when a part is discontinued, estimating the remaining installed-base demand through the planned end of production.
- **Maintain drawings and specifications** for custom parts so that they can be remade.
- **Identify form-fit-function replacements** early and qualify them before the original runs out.
- **Review slow- and non-moving stock** periodically (FSN analysis) and decide whether to retain, return, redeploy, or write off.

The last-time buy quantity can be estimated as:

$$Q_{\text{LTB}} = \sum_{t=1}^{T} \hat{D}_t \;+\; SS$$

where $\hat{D}_t$ is forecast demand in each remaining period up to end of support. A buffer is justified because under-buying cannot be corrected after the part is no longer available, while over-buying has a bounded cost.

---

### Kitting, Issue Control, and Traceability

**Kitting.** Pre-assembled kits for each PM package bundle the parts, consumables, labels, and a work instruction. Benefits include fewer omissions, faster execution, and a clean link between work order and consumption. Kit contents should be derived from the PM task list, and kit definitions should be revised when the tool design changes.

**Issue control.** Control who may withdraw parts and require a work order or tool ID reference at issue. Without it, consumption data lose their link to equipment and the usage-based forecasts degrade. Options range from controlled stores with transaction records to vending cabinets with automatic recording for high-use consumables.

**Traceability.** For quality-sensitive applications, record the lot or batch number and receiving date of installed wear parts against the tool ID and installation date. If a defect traces to a bad lot of cups or nozzles, lot-level traceability enables targeted containment rather than a broad recall of all tools.

**Receiving inspection.** Verify part number, quantity, condition, and critical dimensions or hardness against the specification, with sampling scaled to risk and supplier history. Quarantine nonconforming parts and log supplier corrective actions.

**Returns and refurbishment.** Where components are repairable (grippers, ejectors, valves), define the repair loop: where the core goes, turnaround time target, cost threshold above which the item is scrapped, and verification before returning to stock.

---

### Data Model and CMMS Integration

A computerized maintenance management system (CMMS) or ERP inventory module connects spares to equipment and maintenance activity.

| Entity | Key Fields |
| --- | --- |
| Item master | Part number, description, class (consumable, repairable, insurance), unit of measure, unit cost, shelf life, alternates |
| Bill of materials (BOM) per tool | Tool ID, installed wear parts and quantities, part numbers |
| Stock record | On-hand, location, bin, lot/batch, expiry date, quarantine status |
| Inventory parameters | Min, max, ROP, safety stock, EOQ, target service level, review period |
| Supplier record | Lead-time mean and variability, MOQ, price breaks, performance history |
| Transaction | Receipt, issue (with work order and tool ID), return, adjustment, scrap |
| Usage history | Consumption by period, by tool, by cause (planned versus unplanned) |

Integration practices:

- **Link the tool BOM to the PM plan** so that a generated work order automatically reserves the required parts or kit.
- **Feed usage counters** (cycles, welds, screws) from controllers into the system so that predicted consumption drives replenishment ahead of actual issues.
- **Use reorder alerts** based on stock position (on-hand plus on-order minus committed).
- **Reconcile** physical counts with system records through cycle counting, weighted toward class A and critical items.
- **Record failure codes** at issue so that unplanned consumption can be separated from planned and traced to root causes.

---

### Performance Metrics

| Metric | Definition | Use |
| --- | --- | --- |
| Fill rate | Demand filled from stock ÷ total demand | Service performance (by line or by item) |
| Stock-out frequency | Number of stock-out events per period | Risk visibility |
| Inventory turnover | Annual issues value ÷ average inventory value | Efficiency of capital use |
| Days of supply | On-hand quantity ÷ average daily consumption | Coverage |
| Obsolete/expired stock value | Value of stock beyond shelf life or unusable | Aging control |
| Inventory accuracy | Count matching system ÷ items counted | Data integrity |
| Emergency purchase rate | Expedited orders ÷ total orders | Planning quality |
| Spare-related downtime | Downtime hours caused by missing parts | Business impact |
| Carrying cost | Annual holding cost of spares | Cost control |
| Kit completeness | Kits issued complete ÷ total kits | Kitting effectiveness |
| Supplier on-time delivery | Orders received by promised date ÷ total orders | Supplier reliability |

Use balanced metrics, since fill rate can be inflated by excessive stock while turnover can be inflated by dangerously low stock. A combination of service (fill rate, stock-out downtime) and efficiency (turnover, carrying cost) reveals whether the strategy is sound.

**Example.** A plant holds an average of $180,000 in end-effector spares and issues $540,000 per year:

$$\text{Turnover} = \frac{540{,}000}{180{,}000} = 3.0, \qquad \text{Days of supply} = \frac{365}{3.0} \approx 122 \text{ days}$$

A figure of 122 days of supply may be appropriate for insurance spares but excessive for fast-moving consumables, which is why metrics should be broken down by class.

---

### Reference Implementation in Python

The code below implements reorder-point and safety-stock calculation, EOQ, Poisson-based stocking, rotable pool sizing, Croston/SBA forecasting, ABC classification, and a last-time-buy estimate. Validate the results against trusted tools and plant data before using them to set production stock levels.

**Example**

```python
import numpy as np
import pandas as pd
from scipy import stats


def safety_stock(z, mean_d, sd_d, mean_L, sd_L=0.0):
    """Safety stock with demand and lead-time variability (days)."""
    sigma_dl = np.sqrt(mean_L * sd_d ** 2 + (mean_d ** 2) * sd_L ** 2)
    return z * sigma_dl


def reorder_point(mean_d, sd_d, mean_L, sd_L=0.0, service=0.95):
    z = stats.norm.ppf(service)
    ss = safety_stock(z, mean_d, sd_d, mean_L, sd_L)
    return mean_d * mean_L + ss, ss


def eoq(annual_demand, order_cost, unit_cost, hold_rate):
    H = hold_rate * unit_cost
    return np.sqrt(2.0 * annual_demand * order_cost / H)


def poisson_stock_level(mu, service=0.95):
    """Smallest s with P(X <= s) >= service for Poisson(mu) lead-time demand."""
    s = 0
    while stats.poisson.cdf(s, mu) < service:
        s += 1
    return s


def rotable_pool_size(n_tools, events_per_year, turnaround_days, target=0.95):
    mu = n_tools * events_per_year * (turnaround_days / 365.0)
    return poisson_stock_level(mu, target), mu


def croston(demand, alpha=0.1, sba=True):
    """Croston/SBA forecast of per-period demand for intermittent series."""
    d = np.asarray(demand, dtype=float)
    z = p = None
    q = 1                                   # periods since last demand
    for x in d:
        if x > 0:
            if z is None:
                z, p = x, q
            else:
                z = alpha * x + (1 - alpha) * z
                p = alpha * q + (1 - alpha) * p
            q = 1
        else:
            q += 1
    if z is None:
        return 0.0
    f = z / p
    return f * (1 - alpha / 2) if sba else f


def abc_classify(df, value_col="annual_value", a=0.80, b=0.95):
    out = df.sort_values(value_col, ascending=False).copy()
    out["cum_share"] = out[value_col].cumsum() / out[value_col].sum()
    out["abc"] = np.where(out["cum_share"] <= a, "A",
                  np.where(out["cum_share"] <= b, "B", "C"))
    return out


def usage_based_demand(cycles_per_period, parts_per_tool, tools, life_cycles):
    """Parts consumed per period when each tool sees `cycles_per_period` cycles."""
    return cycles_per_period * parts_per_tool * tools / life_cycles


def last_time_buy(forecast_by_period, safety=0):
    return float(np.sum(forecast_by_period) + safety)


# ---- Usage ----
rop, ss = reorder_point(mean_d=3, sd_d=1.2, mean_L=14, sd_L=3, service=0.97)
print(f"ROP={rop:.1f}  SS={ss:.1f}")

print("EOQ weld caps:", round(eoq(24_000, 40, 0.85, 0.22)))

s_rare = poisson_stock_level(mu=20 * 0.05 * (12 / 52), service=0.95)
print("Servo gripper spares (95%):", s_rare)

pool, mu = rotable_pool_size(40, 6, 3, target=0.95)
print(f"Tool pool size={pool}  (mean in repair={mu:.2f})")

hist = [0, 0, 4, 0, 0, 0, 5, 0, 0, 3, 0, 0, 0, 0, 6]
print("SBA forecast per period:", round(croston(hist, 0.1), 3))

items = pd.DataFrame({
    "sku": ["cup-40", "tip-A", "nozzle-1", "pad-x", "seal-k", "bit-t20", "filt-5u"],
    "annual_value": [9200, 7600, 3100, 1500, 900, 600, 250],
})
print(abc_classify(items)[["sku", "annual_value", "abc"]])

print("Cups/month:", usage_based_demand(600_000, 8, 3, 400_000))
```

**Output**

The script prints a reorder point and safety stock for a consumable at a 97% service level, the EOQ for weld caps, the number of insurance servo-gripper spares needed at a 95% service level, the rotable tool-pool size and mean number of tools in repair, an SBA forecast for a lumpy demand series, an ABC classification table, and the monthly cup demand from the usage formula. The values follow from the formulas above (for example, the cup demand is 36 per month and the Poisson stock level is one unit). Results depend on the inputs supplied, and the Croston output depends on the smoothing constant chosen.

---

### Implementation Roadmap

```mermaid
flowchart TD
    A["Inventory all wear parts per tool via BOM"] --> B["Classify: consumable, repairable, insurance, custom"]
    B --> C["Score criticality: consequence, lead time, substitutability"]
    C --> D["Derive demand from usage counters and PM plans"]
    D --> E["Select inventory model per class and set service levels"]
    E --> F["Set parameters: min, max, ROP, safety stock, EOQ"]
    F --> G["Define sourcing, alternates, and supplier agreements"]
    G --> H["Set storage, shelf-life, FIFO/FEFO, and labeling rules"]
    H --> I["Build kits and link to CMMS work orders"]
    I --> J["Go live: issue control, counters, reorder alerts"]
    J --> K["Monitor KPIs: fill rate, stock-outs, turnover, aging"]
    K --> L{"Targets met?"}
    L -->|No| M["Adjust parameters, forecasts, or sourcing"]
    M --> F
    L -->|Yes| N["Periodic review: obsolescence, design changes, new tools"]
    N --> D
```

**Phased approach:**

1. **Baseline.** Compile the item master and tool BOMs; capture 12 or more months of consumption where available; identify current stock-outs and excess.
2. **Prioritize.** Apply ABC/VED analysis; start with the few SKUs that dominate downtime risk or spend.
3. **Parameterize.** Set service levels, calculate ROP and safety stock, and define rotable pools.
4. **Control.** Implement issue control, labeling, counters, and cycle counting.
5. **Optimize.** Review results quarterly, then adjust forecasts, standardize variants, and renegotiate supply terms.

---

### Standardization and Design for Maintainability

The most effective way to reduce spares burden is often upstream, in tool design.

- **Standardize interfaces and wear items** across tool families (a common cup diameter and thread, shared finger mounting patterns, common fittings), so one SKU serves many tools.
- **Use modular, quick-change wear parts** (snap-in cups, replaceable pad cartridges, plug-in sensors) to cut repair time and error.
- **Reduce variant count** by selecting a limited set of cup hardnesses and pad materials validated across products.
- **Design for correct assembly** with keyed or asymmetric features that prevent installing the wrong part or orientation.
- **Specify wear allowances and replaceable inserts** at high-wear contact points rather than making the whole finger a consumable.
- **Plan spares at design time** by including a recommended spares list and expected life in tool documentation, which ensures the initial stock is right at commissioning.

Standardization also simplifies qualification, because validating a part once supports many applications.

---

### Common Pitfalls

- **Forecasting from purchases rather than usage.** Purchase history reflects ordering behavior, not wear. Derive demand from counters and PM plans.
- **One service level for all items.** Align the service level with consequence; critical consumables need more than commodity items.
- **Applying normal-distribution safety stock to lumpy items.** Use Poisson or reliability-based methods for rare demand.
- **Ignoring lead-time variability.** A supplier with erratic delivery needs more safety stock than the mean lead time suggests.
- **Neglecting shelf life.** Large buys of aging elastomers or adhesives can end in write-offs or degraded parts.
- **Unqualified substitutions.** A "equivalent" part that changes hardness or geometry may alter grip or seal behavior and quality.
- **Uncontrolled issue and no tool linkage.** Without tool ID and work order references, consumption data lose meaning.
- **Counting items without checking quality.** Receiving inspection prevents defective spares from entering production.
- **Holding too many variants.** Variant proliferation inflates inventory and error risk; standardize where possible.
- **Overlooking repair loops.** Rotable pools fail if repair turnaround is long or uncontrolled.
- **Neglecting obsolescence.** Tool redesigns and discontinued parts strand stock; review slow-moving items regularly.
- **Treating the strategy as static.** Production volume, product mix, and tool design change, so parameters need periodic review.

---

### Standards and References

Confirm current editions and applicability for the industry and customer.

- ISO 55000 series (asset management)
- ISO 14224 (collection and exchange of reliability and maintenance data for equipment)
- EN 13306 (maintenance terminology)
- IEC 60300-3-11 and SAE JA1011/JA1012 (Reliability-Centered Maintenance), which feed spare requirements from failure analysis
- ISO 9001 and IATF 16949 (quality management, including control of purchased parts and traceability)
- Manufacturer recommended spare parts lists and service manuals for the specific grippers, vacuum components, welding equipment, spindles, and tool changers
- Silver, E.A., Pyke, D.F., and Peterson, R., *Inventory Management and Production Planning and Scheduling*
- Sherbrooke, C.C., *Optimal Inventory Modeling of Systems: Multi-Echelon Techniques* (Palm's theorem and repairable item pooling)
- Syntetos, A.A. and Boylan, J.E., work on intermittent demand forecasting and classification

---

**Key Points**

- Classify spares by consumption pattern and consequence, then apply the matching model: min/max or two-bin for low-value consumables, reorder-point with safety stock for critical forecastable items, Poisson or reliability-based stocking for rare insurance spares, and rotable pools for complete tools.
- Drive consumption forecasts from usage counters and PM plans, separating planned from unplanned demand.
- Size safety stock using demand and lead-time variability, and verify that distribution assumptions fit the item.
- Control shelf life, storage, variant proliferation, and substitution so that every spare installed is a qualified, in-date part.
- Integrate the tool BOM, PM plan, and inventory records in a CMMS to link consumption to equipment and to automate replenishment.
- Review KPIs, supplier performance, and obsolescence on a regular cycle, and design tools for standardization and maintainability to reduce the spares burden at its source.

**Conclusion**

A sound wear parts and spare parts strategy turns the unavoidable consumption of cups, pads, tips, nozzles, bits, and seals into a controlled, forecastable flow. By classifying parts by consequence and demand pattern, tying forecasts to actual usage, choosing inventory models that fit each class, and managing shelf life, sourcing, and traceability, a plant can sustain high end-effector availability without excessive inventory. The formulas, service levels, and example values shown here are illustrative, and parameters should be validated against the plant's consumption history, supplier performance, and the specific tools and processes in use.

**Related Topics**

- Preventive maintenance scheduling and cycle-based replacement triggers
- Weibull analysis and life-data modeling for wear components
- Condition-based and predictive maintenance for end-effectors
- Tool-pool management and rotable repair loops
- CMMS and ERP integration with PLC and robot controller counters
- Supplier qualification and change control for alternate parts
- Total cost of ownership and lifecycle costing for tooling
- Obsolescence management and last-time-buy planning
- Design for maintainability and standardization of end-effector interfaces
- Vendor-managed inventory and consignment stock agreements