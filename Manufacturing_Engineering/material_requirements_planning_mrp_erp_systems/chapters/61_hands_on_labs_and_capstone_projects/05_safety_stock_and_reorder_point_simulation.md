## Safety Stock and Reorder Point Simulation


### Purpose and Scope

This lab exercise builds a simulation model to quantify how safety stock and reorder point policies perform under demand and lead-time uncertainty — moving beyond the deterministic, single-scenario netting used in prior MRP labs into a probabilistic evaluation. Where standard MRP netting logic treats safety stock as a fixed input parameter, this lab derives that parameter from statistical assumptions about demand variability and lead-time variability, then simulates multiple demand realizations to observe achieved service levels against target service levels.

### Prerequisite Concepts (Brief Refresher)

**Safety stock** is a buffer quantity held in addition to calculated net requirements, intended to absorb variability in demand or supply so that a stockout does not occur before the next planned receipt arrives. The **reorder point (ROP)** is the inventory level at which a new replenishment order is triggered; it is the classical continuous-review analog to MRP's time-phased netting logic, most commonly applied to independent-demand items (finished goods, service parts) rather than dependent-demand components already governed by MRP explosion.

### Core Formulas

**Reorder Point** (deterministic demand, deterministic lead time):

$$ROP = \bar{d} \times LT$$

where $\bar{d}$ = average demand per period and $LT$ = lead time in periods.

**Reorder Point with Safety Stock** (the standard practical formula):

$$ROP = (\bar{d} \times LT) + SS$$

**Safety Stock under demand variability only** (lead time treated as fixed):

$$SS = Z \times \sigma_d \times \sqrt{LT}$$

where $Z$ = the service-level factor (standard normal z-score corresponding to the target cycle service level) and $\sigma_d$ = standard deviation of period demand.

**Safety Stock under combined demand and lead-time variability** (the more realistic case):

$$SS = Z \times \sqrt{(LT \times \sigma_d^2) + (\bar{d}^2 \times \sigma_{LT}^2)}$$

where $\sigma_{LT}$ = standard deviation of lead time.

**Key Points**

- The $Z$ value is not itself a probability — it is the number of standard deviations above the mean that corresponds to a desired cycle service level under a normal distribution assumption. Common reference values: $Z = 1.65$ for 95% service level, $Z = 2.33$ for 99%, $Z = 1.28$ for 90%.
- [Inference] The combined-variability formula assumes demand and lead time are statistically independent and each individually normally distributed; real demand histories are frequently skewed or intermittent (many zero-demand periods punctuated by spikes), in which case this formula systematically understates the safety stock actually needed to hit the target service level — this is a well-established limitation in inventory theory rather than an implementation-specific quirk.

### Lab Setup: Demand and Lead-Time Data

**Historical demand sample** (12 periods, units per period):

| Period | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Demand | 42 | 38 | 55 | 30 | 47 | 60 | 25 | 41 | 50 | 35 | 48 | 44 |

From this sample: $\bar{d} = 43.0$ units/period, $\sigma_d \approx 9.6$ units/period.

**Lead time sample** (5 historical replenishment cycles, in periods): 3, 4, 3, 5, 3 → $LT_{avg} = 3.6$, $\sigma_{LT} \approx 0.8$.

### Step-by-Step: Calculating Safety Stock and ROP

**1. Choose a target cycle service level** — e.g., 95% ($Z = 1.65$).

**2. Calculate safety stock using the combined-variability formula:**

$$SS = 1.65 \times \sqrt{(3.6 \times 9.6^2) + (43.0^2 \times 0.8^2)}$$



$$SS = 1.65 \times \sqrt{(3.6 \times 92.16) + (1849 \times 0.64)}$$



$$SS = 1.65 \times \sqrt{331.8 + 1183.4} = 1.65 \times \sqrt{1515.2} \approx 1.65 \times 38.9 \approx 64.2 \approx 64 \text{ units}$$

**3. Calculate the Reorder Point:**

$$ROP = (43.0 \times 3.6) + 64 = 154.8 + 64 \approx 219 \text{ units}$$

**4. Compare against a demand-variability-only calculation** (ignoring lead-time variance) to isolate its contribution:

$$SS_{demand-only} = 1.65 \times 9.6 \times \sqrt{3.6} \approx 1.65 \times 9.6 \times 1.897 \approx 30.0 \text{ units}$$

This comparison — 64 units combined vs. 30 units demand-only — demonstrates that lead-time variability alone contributed roughly half of the total safety stock requirement in this scenario, a common and often underappreciated result that the lab is designed to surface directly.

### Step-by-Step: Running the Simulation

**5. Build a period-by-period simulation** (spreadsheet or scripted) that, for each of many trials (e.g., 100–1,000 iterations):

- Draws a random period demand from a distribution matching the historical sample's mean and standard deviation (commonly normal, or empirical resampling from the 12 historical values for a lower-effort lab variant).
- Draws a random lead time similarly from the lead-time sample's distribution.
- Applies the ROP policy: when projected on-hand falls to or below ROP, trigger a replenishment order of a fixed quantity (or the lot-sizing rule's quantity), due to arrive after the drawn lead time.
- Tracks whether on-hand inventory ever goes negative (a stockout) during each simulated replenishment cycle.

**6. Aggregate results across all trials:**

| Metric | Formula |
| --- | --- |
| Achieved Cycle Service Level | (Trials without stockout) ÷ (Total trials) |
| Average On-Hand Inventory | Mean of period-ending on-hand across all trials |
| Fill Rate | (Total demand satisfied from stock) ÷ (Total demand) — a stricter, quantity-based measure than cycle service level |

**7. Compare achieved service level to the 95% target.** A well-calibrated simulation run should show the achieved cycle service level close to 95%; systematic deviation signals either a normality-assumption violation in the underlying demand data or an error in the simulation's replenishment-trigger logic.

### Simulation Logic Diagram

```mermaid
flowchart TD
    Start["Period Begins (svg_diagram)"] --> Draw["Draw Random Demand and Lead Time"]
    Draw --> Deduct["Deduct Demand from On-Hand"]
    Deduct --> Check{"On-Hand <= ROP?"}
    Check -->|"Yes, and no open order"| Order["Trigger Replenishment Order"]
    Check -->|"No"| NextPeriod["Advance to Next Period"]
    Order --> Pipeline["Order Due After Drawn Lead Time"]
    Pipeline --> Receive["Receive Order When Lead Time Elapses"]
    Receive --> NextPeriod
    NextPeriod --> StockoutCheck{"On-Hand < 0?"}
    StockoutCheck -->|"Yes"| LogStockout["Log Stockout Event"]
    StockoutCheck -->|"No"| Draw
    LogStockout --> Draw
```

### Sensitivity Analysis Extension

**8. Re-run the simulation across a range of target service levels** (e.g., 90%, 95%, 99%) and plot resulting safety stock and average on-hand inventory. This produces the classic diminishing-returns curve of inventory theory: incremental service-level gains near 99%+ require disproportionately large increases in safety stock, since the $Z$ value grows faster than linearly as the target service level approaches 100%.

| Target Service Level | Z | Safety Stock (approx.) |
| --- | --- | --- |
| 90% | 1.28 | 50 units |
| 95% | 1.65 | 64 units |
| 99% | 2.33 | 91 units |
| 99.9% | 3.09 | 121 units |

**Key Points**

- This table, generated directly from the lab's own formula and data, is the clearest illustration of why service-level targets above roughly 98–99% are typically reserved for only the most critical items (e.g., life-safety spare parts) rather than applied uniformly — the marginal inventory carrying cost rises steeply for marginal service-level gain.

### Common Lab Errors and Diagnostics

**Key Points**

- **Using $\sigma_d$ without the $\sqrt{LT}$ scaling term**: a frequent formula error that understates safety stock whenever lead time exceeds one period, since demand uncertainty compounds across the lead-time window.
- **Confusing cycle service level with fill rate**: cycle service level measures the probability of *any* stockout occurring during a replenishment cycle; fill rate measures the *proportion of units* satisfied from stock. A 95% cycle service level does not imply a 95% fill rate — fill rate is typically higher for the same safety stock, and conflating the two is a common conceptual error this lab is designed to correct.
- **Applying independent-demand ROP logic to dependent-demand MRP items**: reorder-point policies assume continuous, independent demand; applying ROP to a component whose demand is actually derived from a parent's Planned Order Release (dependent demand, discrete and lumpy) produces excess safety stock, since MRP's time-phased netting already accounts for known future demand explicitly rather than needing a statistical buffer against uncertainty.
- [Inference] Simulation results using a small historical sample (12 periods, as in this lab) will carry meaningful sampling error in the estimated $\sigma_d$ itself; a rigorous treatment would report a confidence interval around the safety stock estimate rather than a single point value, though most introductory labs use the point estimate for tractability and defer confidence-interval treatment to a more advanced statistics-focused exercise.

### Related Topics

**Related Topics**

- Independent vs. Dependent Demand: When Reorder Point Applies vs. MRP
- Service Level vs. Fill Rate vs. Ready Rate: Choosing the Right Inventory Metric
- (s, S) and (R, s, S) Continuous and Periodic Review Policies
- Demand Forecasting Error and Its Propagation into Safety Stock
- Multi-Echelon Safety Stock Placement
- Capstone: Designing an Inventory Policy Framework Across an ABC/XYZ Item Segmentation