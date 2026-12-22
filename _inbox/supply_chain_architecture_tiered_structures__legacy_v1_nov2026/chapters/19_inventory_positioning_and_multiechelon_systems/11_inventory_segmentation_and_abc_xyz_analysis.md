## Inventory Segmentation and ABC XYZ Analysis


### Purpose and Scope

**Inventory segmentation** partitions an item population (SKUs or SKU-location pairs) into groups that share characteristics relevant to inventory control, so that each group gets a differentiated policy for service level, review method, safety stock, replenishment lot size, and stocking location. A single uniform policy overinvests in low-value, predictable items and underprotects high-value, volatile ones.

**ABC analysis** ranks items by economic importance, usually annual consumption value. **XYZ analysis** classifies items by demand variability, usually the coefficient of variation. Combining them yields a 3×3 matrix that separates what matters financially from what is hard to predict.

Segmentation matters in multiechelon networks (plant, central distribution center, regional DC, forward stocking location, store) because the segment largely determines *where* in the network an item should be held. It does so by setting how much risk pooling is worth, how much holding cost an echelon can bear, and how fast replenishment must be.

**Key Points**

- ABC answers "how much management attention and capital does this item deserve?"
- XYZ answers "how much buffer, and what forecasting and replenishment method, does this item need?"
- The combined ABC-XYZ matrix is a decision input. It does not prescribe policy by itself and should be overlaid with criticality, lead time, shelf life, and lifecycle stage.
- Classification thresholds are conventions, not laws. They must be calibrated to the data, time bucket, and business context.
- In multiechelon systems, classify at both the network level (item across all locations) and the node level (item at one location). The two can disagree.

---

### Conceptual Foundations

#### Why Uniform Policies Fail

| Uniform policy | Failure mode |
| --- | --- |
| Same service level for all SKUs | Excess safety stock on low-value items and insufficient protection on critical ones |
| Same review frequency | Management time is spread across many low-impact SKUs |
| Same stocking location rule | Slow, erratic items are replicated across echelons, wasting capital |
| Same forecasting method | Intermittent items are forecast with methods designed for smooth demand, producing bias |

#### The Pareto Principle

Inventory value and demand are typically skewed. A small share of SKUs accounts for a large share of consumption value. The 80/20 rule is a heuristic and the real split varies by industry and assortment. ABC analysis operationalizes it by sorting SKUs in descending order of value and cutting the cumulative curve at chosen thresholds.

#### Common Segmentation Dimensions

| Dimension | Metric | Typical classes | Drives |
| --- | --- | --- | --- |
| Value | Annual consumption value, revenue, margin | A, B, C | Attention, capital, service level |
| Variability | Coefficient of variation, forecast error | X, Y, Z | Safety stock, forecasting method |
| Demand pattern | ADI and CV² of demand sizes | Smooth, erratic, intermittent, lumpy | Forecasting and distribution choice |
| Criticality | Impact of stockout (line-down, safety, contractual penalty) | Vital, essential, desirable (VED) | Service-level overrides |
| Velocity | Turnover or movement frequency | Fast, slow, non-moving (FSN) | Slotting, obsolescence control |
| Lead time | Supplier lead time and its variability | Short, long | Safety stock, decoupling point |
| Shelf life | Remaining life, expiry risk | Perishable, durable | Order size, FEFO policy |
| Lifecycle | Introduction, growth, maturity, end of life | New, mature, EOL | Forecast source, phase-out |
| Cube or weight | Volume per unit | Bulky, compact | Storage and transport cost |

---

### ABC Analysis

#### Definition

For SKU $i$ with annual demand $D_i$ (units) and unit cost $c_i$, the annual consumption value is:

$$ACV_i = D_i \times c_i$$

Sort SKUs by $ACV_i$ in descending order. With $N$ SKUs, the cumulative share after the $k$-th ranked SKU is:

$$C_k = \frac{\sum_{j=1}^{k} ACV_j}{\sum_{j=1}^{N} ACV_j}$$

#### Procedure

1. Choose the unit of analysis (SKU, SKU-location, or product family) and the horizon (typically 12 months).
2. Clean the data: remove returns, one-off project orders, and promotional spikes, or flag them. Normalize units of measure.
3. Compute $ACV_i$ using a consistent cost basis (standard cost, moving average, or sales price, depending on the objective).
4. Sort in descending order and compute cumulative shares.
5. Assign classes by threshold. To avoid a boundary bias, assign the class using the cumulative share *before* adding the SKU. A SKU that crosses a threshold then stays in the higher-priority class, and a single dominant SKU (for example 85% of value) is not demoted to B.
6. Review the class sizes and sanity-check against business knowledge.

#### Typical Thresholds

| Class | Share of cumulative value | Share of SKUs (typical rule of thumb) | Management posture |
| --- | --- | --- | --- |
| A | 0–80% (some use 70–80%) | 10–20% | Tight control, frequent review, high service |
| B | 80–95% (some use 80–90%) | 20–30% | Moderate control, periodic review |
| C | 95–100% | 50–70% | Simple rules, minimal review effort |

The SKU-share column is a rule of thumb. Actual proportions depend on the assortment and should be read from the data. [Inference]

#### Variants of the Ranking Metric

| Ranking metric | Use case |
| --- | --- |
| Consumption value (demand × cost) | Cash and inventory-investment control |
| Revenue or sales value | Commercial importance |
| Gross margin contribution | Profit-driven service differentiation |
| Pick frequency (order lines) | Warehouse slotting and labor planning |
| Average inventory value | Working-capital reduction targets |
| Weighted multi-criteria score | See Multi-Criteria and Extended Segmentation |

#### Worked Example

Ten SKUs, 12-month history, standard cost basis.

| Rank | SKU | Annual units | Unit cost | ACV | Share | Cumulative | Cumulative before SKU | Class |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | SKU-101 | 9,000 | $50 | $450,000 | 45.0% | 45.0% | 0.0% | A |
| 2 | SKU-102 | 11,500 | $20 | $230,000 | 23.0% | 68.0% | 45.0% | A |
| 3 | SKU-103 | 14,000 | $10 | $140,000 | 14.0% | 82.0% | 68.0% | A |
| 4 | SKU-104 | 14,000 | $5 | $70,000 | 7.0% | 89.0% | 82.0% | B |
| 5 | SKU-105 | 4,000 | $10 | $40,000 | 4.0% | 93.0% | 89.0% | B |
| 6 | SKU-106 | 5,000 | $5 | $25,000 | 2.5% | 95.5% | 93.0% | B |
| 7 | SKU-107 | 1,800 | $10 | $18,000 | 1.8% | 97.3% | 95.5% | C |
| 8 | SKU-108 | 2,400 | $5 | $12,000 | 1.2% | 98.5% | 97.3% | C |
| 9 | SKU-109 | 1,000 | $8 | $8,000 | 0.8% | 99.3% | 98.5% | C |
| 10 | SKU-110 | 700 | $10 | $7,000 | 0.7% | 100.0% | 99.3% | C |

Total ACV is $1,000,000. Class A holds 3 SKUs (30%) and 82.0% of value. Class B holds 3 SKUs (30%) and 13.5%. Class C holds 4 SKUs (40%) and 4.5%. The sample is small, and real assortments are usually far more skewed.

Volume-based ranking would change the picture. SKU-104 and SKU-103 sell the most units (14,000 each) but rank 4th and 3rd by value. This is why the ranking metric must match the decision.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 420" width="100%" role="img" aria-label="ABC Pareto Curve (svg_diagram)">
<title>ABC Pareto Curve (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">ABC Pareto Curve (svg_diagram)</text>
<rect x="70" y="50" width="156" height="280" fill="#2e7d32" fill-opacity="0.15" />
<rect x="226" y="50" width="156" height="280" fill="#f9a825" fill-opacity="0.15" />
<rect x="382" y="50" width="208" height="280" fill="#c62828" fill-opacity="0.15" />
<line x1="70" y1="106" x2="590" y2="106" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.6" />
<line x1="70" y1="64" x2="590" y2="64" stroke="currentColor" stroke-width="1" stroke-dasharray="4 4" opacity="0.6" />
<text x="76" y="101" font-size="10" fill="currentColor">80% cut</text>
<text x="76" y="59" font-size="10" fill="currentColor">95% cut</text>
<line x1="70" y1="330" x2="590" y2="330" stroke="currentColor" stroke-width="1.5" />
<line x1="70" y1="50" x2="70" y2="330" stroke="currentColor" stroke-width="1.5" />
<text x="62" y="334" font-size="11" text-anchor="end" fill="currentColor">0%</text>
<text x="62" y="278" font-size="11" text-anchor="end" fill="currentColor">20%</text>
<text x="62" y="222" font-size="11" text-anchor="end" fill="currentColor">40%</text>
<text x="62" y="166" font-size="11" text-anchor="end" fill="currentColor">60%</text>
<text x="62" y="110" font-size="11" text-anchor="end" fill="currentColor">80%</text>
<text x="62" y="54" font-size="11" text-anchor="end" fill="currentColor">100%</text>
<text x="70" y="348" font-size="11" text-anchor="middle" fill="currentColor">0%</text>
<text x="174" y="348" font-size="11" text-anchor="middle" fill="currentColor">20%</text>
<text x="278" y="348" font-size="11" text-anchor="middle" fill="currentColor">40%</text>
<text x="382" y="348" font-size="11" text-anchor="middle" fill="currentColor">60%</text>
<text x="486" y="348" font-size="11" text-anchor="middle" fill="currentColor">80%</text>
<text x="590" y="348" font-size="11" text-anchor="middle" fill="currentColor">100%</text>
<text x="330" y="372" font-size="12" text-anchor="middle" fill="currentColor">Cumulative share of SKUs (ranked by annual consumption value)</text>
<text transform="translate(18,190) rotate(-90)" font-size="12" text-anchor="middle" fill="currentColor">Cumulative share of value</text>
<polyline points="70,330 122,204 174,139.6 226,100.4 278,80.8 330,69.6 382,62.6 434,57.6 486,54.2 538,52 590,50" fill="none" stroke="#1565c0" stroke-width="2.5" />
<circle cx="122" cy="204" r="3.5" fill="#1565c0" />
<circle cx="174" cy="139.6" r="3.5" fill="#1565c0" />
<circle cx="226" cy="100.4" r="3.5" fill="#1565c0" />
<circle cx="278" cy="80.8" r="3.5" fill="#1565c0" />
<circle cx="330" cy="69.6" r="3.5" fill="#1565c0" />
<circle cx="382" cy="62.6" r="3.5" fill="#1565c0" />
<circle cx="434" cy="57.6" r="3.5" fill="#1565c0" />
<circle cx="486" cy="54.2" r="3.5" fill="#1565c0" />
<circle cx="538" cy="52" r="3.5" fill="#1565c0" />
<circle cx="590" cy="50" r="3.5" fill="#1565c0" />
<text x="148" y="300" font-size="12" font-weight="bold" text-anchor="middle" fill="currentColor">Class A</text>
<text x="148" y="315" font-size="11" text-anchor="middle" fill="currentColor">82.0% of value</text>
<text x="304" y="300" font-size="12" font-weight="bold" text-anchor="middle" fill="currentColor">Class B</text>
<text x="304" y="315" font-size="11" text-anchor="middle" fill="currentColor">13.5% of value</text>
<text x="486" y="300" font-size="12" font-weight="bold" text-anchor="middle" fill="currentColor">Class C</text>
<text x="486" y="315" font-size="11" text-anchor="middle" fill="currentColor">4.5% of value</text>
<text x="320" y="402" font-size="11" text-anchor="middle" fill="currentColor">Illustrative data: 10 SKUs, thresholds at 80% and 95% cumulative value</text>
</svg>

---

### XYZ Analysis

#### Coefficient of Variation

XYZ classification uses the **coefficient of variation (CV)**, the ratio of the standard deviation of demand to its mean, computed over fixed time buckets (for example monthly):

$$CV_i = \frac{\sigma_i}{\mu_i}, \qquad \mu_i = \frac{1}{n}\sum_{t=1}^{n} d_{it}, \qquad \sigma_i = \sqrt{\frac{1}{n-1}\sum_{t=1}^{n}(d_{it}-\mu_i)^2}$$

Here $d_{it}$ is demand of SKU $i$ in period $t$ and $n$ is the number of periods. The sample standard deviation (divisor $n-1$) is the usual choice for a finite history, but any choice should be applied consistently.

| Class | Typical CV range | Interpretation |
| --- | --- | --- |
| X | $CV \le 0.5$ | Stable, forecastable demand |
| Y | $0.5 < CV \le 1.0$ | Moderate variability, partly forecastable (trend, seasonality) |
| Z | $CV > 1.0$ | Highly erratic or intermittent demand |

The 0.5 and 1.0 cut-offs are widely used conventions and are not derived from theory. Some organizations use tighter cut-offs such as 0.25 and 0.5, or percentile-based cuts. [Inference: calibrate against the organization's own CV distribution and the cost of forecast error.]

#### Design Choices That Change the Result

| Choice | Effect |
| --- | --- |
| **Time bucket** | For independent period demand, the CV of demand aggregated over $k$ periods shrinks by about $1/\sqrt{k}$, so weekly CV exceeds monthly CV. Thresholds must be tied to a specific bucket. |
| **Horizon length** | Short windows are noisy. Long windows blur structural change. 12–24 months of monthly data is common. |
| **Zero-demand periods** | Zeros must be included. Dropping them makes intermittent items look smooth. |
| **Seasonality and trend** | Raw CV penalizes predictable patterns. Using the CV of forecast error, or of deseasonalized demand, measures what actually drives safety stock. |
| **Outliers and promotions** | Either cleanse them or use baseline demand. Otherwise promoted items drift into Z. |
| **New items** | With fewer than about 6–12 periods of history, CV is unreliable. Hold them in a separate "new" class. |

**Forecast-error variant.** Safety stock is driven by uncertainty that remains after forecasting, not by raw volatility. A strongly seasonal but well-forecast item may have a high raw CV and still need little buffer. Many practitioners therefore compute XYZ on a normalized forecast error, such as the standard deviation of forecast error divided by mean demand, or use a WAPE-style measure.

#### Worked CV Example

**Example**

SKU-101, 12 months of demand (units):

| Month | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Demand | 700 | 800 | 750 | 650 | 850 | 750 | 700 | 800 | 750 | 800 | 700 | 750 |

- Total = 9,000, so $\mu = 750$.
- Squared deviations sum to 35,000, so $\sigma = \sqrt{35000/11} \approx 56.4$.
- $CV = 56.4 / 750 \approx 0.075$, so the class is **X**.

SKU-109, 12 months of demand (units):

| Month | 1 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 10 | 11 | 12 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| Demand | 0 | 0 | 400 | 0 | 0 | 0 | 300 | 0 | 0 | 300 | 0 | 0 |

- Total = 1,000, so $\mu \approx 83.3$.
- Sum of squares is 340,000, so the sum of squared deviations is $340000 - 12 \times 83.33^2 \approx 256{,}667$.
- $\sigma = \sqrt{256667/11} \approx 152.8$, so $CV \approx 1.83$ and the class is **Z**.

#### Intermittent Demand: ADI and CV² (Syntetos–Boylan)

CV alone does not separate "many small fluctuations" from "mostly zeros with occasional orders." The Syntetos–Boylan scheme classifies demand patterns with two statistics.

$$ADI = \frac{\text{number of periods}}{\text{number of periods with non-zero demand}}$$



$$CV^2_{size} = \left(\frac{\sigma_{nz}}{\mu_{nz}}\right)^2$$

Here $\mu_{nz}$ and $\sigma_{nz}$ are the mean and standard deviation of the *non-zero* demand sizes. The commonly cited cut-offs are $ADI = 1.32$ and $CV^2 = 0.49$.

|  | $CV^2_{size} < 0.49$ | $CV^2_{size} \ge 0.49$ |
| --- | --- | --- |
| $ADI < 1.32$ | **Smooth**: regular timing, stable sizes | **Erratic**: regular timing, variable sizes |
| $ADI \ge 1.32$ | **Intermittent**: sporadic timing, stable sizes | **Lumpy**: sporadic timing, variable sizes |

For SKU-109: 3 of 12 months are non-zero, so $ADI = 12/3 = 4.0$. The non-zero sizes are 400, 300, 300, with a mean of 333.3 and a sample standard deviation of 57.7, so $CV^2_{size} \approx 0.03$. The pattern is **intermittent**, which suggests an intermittent-demand forecasting method such as Croston's method, the Syntetos–Boylan Approximation (SBA), or the Teunter–Syntetos–Babai (TSB) method, together with a non-normal demand distribution for safety stock.

---

### The ABC-XYZ Matrix

#### Combined Classification of the Example

| SKU | ABC class | Monthly CV | XYZ class | Segment |
| --- | --- | --- | --- | --- |
| SKU-101 | A | 0.08 | X | **AX** |
| SKU-102 | A | 0.35 | X | **AX** |
| SKU-103 | A | 0.72 | Y | **AY** |
| SKU-104 | B | 0.30 | X | **BX** |
| SKU-105 | B | 0.95 | Y | **BY** |
| SKU-106 | B | 1.20 | Z | **BZ** |
| SKU-107 | C | 0.45 | X | **CX** |
| SKU-108 | C | 0.60 | Y | **CY** |
| SKU-109 | C | 1.83 | Z | **CZ** |
| SKU-110 | C | 1.40 | Z | **CZ** |

The AZ cell is empty in this sample. In real portfolios it is often populated by new launches, promoted items, and spare parts for high-value equipment. [Inference]

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="100%" role="img" aria-label="ABC-XYZ Segmentation Matrix (svg_diagram)">
<title>ABC-XYZ Segmentation Matrix (svg_diagram)</title>
<text x="320" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">ABC-XYZ Segmentation Matrix (svg_diagram)</text>
<text x="195" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">X: stable</text>
<text x="365" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Y: variable</text>
<text x="535" y="58" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Z: erratic</text>
<text x="55" y="105" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">A</text>
<text x="55" y="120" text-anchor="middle" font-size="10" fill="currentColor">high value</text>
<text x="55" y="175" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">B</text>
<text x="55" y="190" text-anchor="middle" font-size="10" fill="currentColor">medium value</text>
<text x="55" y="245" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">C</text>
<text x="55" y="260" text-anchor="middle" font-size="10" fill="currentColor">low value</text>
<rect x="110" y="70" width="170" height="70" fill="#2e7d32" fill-opacity="0.30" stroke="currentColor" stroke-opacity="0.4" />
<rect x="280" y="70" width="170" height="70" fill="#9e9d24" fill-opacity="0.30" stroke="currentColor" stroke-opacity="0.4" />
<rect x="450" y="70" width="170" height="70" fill="#ef6c00" fill-opacity="0.30" stroke="currentColor" stroke-opacity="0.4" />
<rect x="110" y="140" width="170" height="70" fill="#2e7d32" fill-opacity="0.20" stroke="currentColor" stroke-opacity="0.4" />
<rect x="280" y="140" width="170" height="70" fill="#9e9d24" fill-opacity="0.20" stroke="currentColor" stroke-opacity="0.4" />
<rect x="450" y="140" width="170" height="70" fill="#ef6c00" fill-opacity="0.20" stroke="currentColor" stroke-opacity="0.4" />
<rect x="110" y="210" width="170" height="70" fill="#2e7d32" fill-opacity="0.10" stroke="currentColor" stroke-opacity="0.4" />
<rect x="280" y="210" width="170" height="70" fill="#9e9d24" fill-opacity="0.10" stroke="currentColor" stroke-opacity="0.4" />
<rect x="450" y="210" width="170" height="70" fill="#c62828" fill-opacity="0.20" stroke="currentColor" stroke-opacity="0.4" />
<text x="195" y="95" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Continuous review</text>
<text x="195" y="112" text-anchor="middle" font-size="11" fill="currentColor">Low SS, forward stock</text>
<text x="195" y="129" text-anchor="middle" font-size="11" fill="currentColor">SKU-101, 102</text>
<text x="365" y="95" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Tight control</text>
<text x="365" y="112" text-anchor="middle" font-size="11" fill="currentColor">Collaborative forecasting</text>
<text x="365" y="129" text-anchor="middle" font-size="11" fill="currentColor">SKU-103</text>
<text x="535" y="95" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Pool and postpone</text>
<text x="535" y="112" text-anchor="middle" font-size="11" fill="currentColor">Central stock, ATO or MTO</text>
<text x="535" y="129" text-anchor="middle" font-size="11" fill="currentColor">none in sample</text>
<text x="195" y="165" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Periodic review, EOQ</text>
<text x="195" y="182" text-anchor="middle" font-size="11" fill="currentColor">Automate replenishment</text>
<text x="195" y="199" text-anchor="middle" font-size="11" fill="currentColor">SKU-104</text>
<text x="365" y="165" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">(s,Q) with safety stock</text>
<text x="365" y="182" text-anchor="middle" font-size="11" fill="currentColor">Standard policy</text>
<text x="365" y="199" text-anchor="middle" font-size="11" fill="currentColor">SKU-105</text>
<text x="535" y="165" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Centralize</text>
<text x="535" y="182" text-anchor="middle" font-size="11" fill="currentColor">Cap service level</text>
<text x="535" y="199" text-anchor="middle" font-size="11" fill="currentColor">SKU-106</text>
<text x="195" y="235" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Min-max, Kanban</text>
<text x="195" y="252" text-anchor="middle" font-size="11" fill="currentColor">Bulk buys, VMI</text>
<text x="195" y="269" text-anchor="middle" font-size="11" fill="currentColor">SKU-107</text>
<text x="365" y="235" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">Min-max with buffer</text>
<text x="365" y="252" text-anchor="middle" font-size="11" fill="currentColor">Low review effort</text>
<text x="365" y="269" text-anchor="middle" font-size="11" fill="currentColor">SKU-108</text>
<text x="535" y="235" text-anchor="middle" font-size="12" font-weight="bold" fill="currentColor">MTO or drop-ship</text>
<text x="535" y="252" text-anchor="middle" font-size="11" fill="currentColor">Rationalize SKUs</text>
<text x="535" y="269" text-anchor="middle" font-size="11" fill="currentColor">SKU-109, 110</text>
<text x="320" y="304" text-anchor="middle" font-size="11" fill="currentColor">Rows: value (ABC). Columns: demand variability (XYZ).</text>
</svg>

#### Segment Policy Archetypes

The following are starting-point archetypes, not universal prescriptions. Service-level figures are illustrative.

| Segment | Profile | Replenishment and review | Illustrative cycle service level | Notes |
| --- | --- | --- | --- | --- |
| **AX** | High value, stable | Continuous review or frequent periodic review, automated; JIT or vendor-managed inventory (VMI) where possible | 97–99% | Low safety stock per unit of service, high turns, strong candidate for forward stocking |
| **AY** | High value, moderate variability | Reorder point with safety stock, tight monitoring; collaborative forecasting with key customers or suppliers | 95–98% | Incorporate known trend and seasonality into the forecast to reduce the residual error |
| **AZ** | High value, erratic | Minimize stock held on speculation; postponement, assemble-to-order or make-to-order, demand sensing; expedite options | Set by cost of stockout vs holding | Highest financial exposure. Pool stock centrally and review demand-shaping options |
| **BX** | Medium value, stable | Periodic review with economic order quantity (EOQ) lots | 95% | Candidate for full automation |
| **BY** | Medium value, moderate variability | (s,Q) or (R,S) with safety stock | 92–95% | Standard policy |
| **BZ** | Medium value, erratic | Centralized stock, cap the service level, use order-driven fulfillment where feasible | 85–92% | Weigh premium freight against buffer holding cost |
| **CX** | Low value, stable | Min-max or two-bin Kanban, large lots, supplier-managed stock | 95%+ (cheap to hold) | Reduce ordering and handling effort |
| **CY** | Low value, moderate variability | Min-max with generous buffer, minimal review | 95%+ | Buffers are cheap relative to the cost of attention |
| **CZ** | Low value, erratic | Make-to-order, drop-ship, or central stocking only; review for delisting | Varies | Long-tail SKUs consume handling and complexity cost out of proportion to value |

**Criticality override.** A low-value item that stops a production line, or a safety-relevant spare, should receive A-level service regardless of its ABC class. VED or a similar criticality flag overrides the ABC-XYZ-derived service target.

---

### Translating Segments into Inventory Parameters

#### Safety Stock and Service Level

For a reorder-point policy, safety stock covers demand and lead-time variability over the replenishment lead time:

$$SS = z \cdot \sigma_{DL}, \qquad \sigma_{DL} = \sqrt{\bar{L}\,\sigma_d^2 + \bar{d}^2\,\sigma_L^2}$$

Here $z$ is the standard normal quantile for the target cycle service level, $\bar{d}$ and $\sigma_d$ are the mean and standard deviation of demand per period, and $\bar{L}$ and $\sigma_L$ are the mean and standard deviation of lead time in the same periods. The formula assumes normally distributed demand per period and independence between demand and lead time. Real behavior varies with the data.

For a periodic-review (R,S) policy with review interval $R$, the order-up-to level is:

$$S = \bar{d}\,(R+L) + z\,\sigma_d\sqrt{R+L}$$

**Example**

Two SKUs with the same mean weekly demand of 100 units, lead time $L = 4$ weeks (deterministic), and a 95% cycle service level ($z \approx 1.645$):

| Item | $CV$ | $\sigma_d$ (weekly) | $\sigma_{DL} = \sigma_d\sqrt{4}$ | $SS = 1.645\,\sigma_{DL}$ |
| --- | --- | --- | --- | --- |
| X-type | 0.2 | 20 | 40 | about 66 units |
| Z-type | 1.2 | 120 | 240 | about 395 units |

Safety stock for the Z-type item is roughly six times that of the X-type item despite identical average demand. At a unit cost of $50, that is about $19,740 vs $3,290 tied up in buffer. The normal approximation is poor at $CV = 1.2$, because it assigns probability to negative demand. For high-CV and intermittent items, distributions such as gamma, negative binomial, or empirical or bootstrapped lead-time demand are more appropriate.

For a cost-based service target, the newsvendor-style critical ratio links the optimal service level to underage and overage cost:

$$CR = \frac{C_u}{C_u + C_o}$$

High-margin items (large $C_u$) justify higher service levels than low-margin items with similar variability. This supports using *margin-weighted* ABC rather than value-only ABC when profit drives service decisions.

#### Lot Sizing

The economic order quantity with annual demand $D$, fixed cost per order $K$, and holding cost per unit-year $h = i \cdot c$ (holding rate $i$, unit cost $c$) is:

$$Q^* = \sqrt{\frac{2DK}{h}}$$

**Example**

Take $K = \$50$ per order and $i = 20\%$.

- SKU-101 (A): $D = 9{,}000$, $c = \$50$, so $h = \$10$ and $Q^* = \sqrt{2 \times 9000 \times 50 / 10} = 300$ units, about 12 days of supply.
- SKU-108 (C): $D = 2{,}400$, $c = \$5$, so $h = \$1$ and $Q^* \approx 490$ units, about 75 days of supply.

Low unit cost means a low holding cost per unit, so C items are optimally ordered in larger, less frequent lots. This is the economic basis for min-max and Kanban rules on C items. Minimum order quantities, packaging multiples, and transport economies often override the pure EOQ.

#### Forecasting Method by Demand Profile

| Pattern | Typical approach |
| --- | --- |
| Smooth (X) | Exponential smoothing, ARIMA-family, or regression models with trend and seasonality |
| Erratic (Y/Z, ADI < 1.32) | Smoothing with robust error estimates; causal models using promotions or price |
| Intermittent or lumpy | Croston, SBA, or TSB; or bootstrapped lead-time demand distributions |
| New items | Analog or proxy items, judgmental or collaborative forecasts |

---

### Segmentation and Multiechelon Positioning

#### Network-Level vs Node-Level Classification

A **multiechelon system** holds inventory at several tiers of the supply chain, for example plant, central DC, regional DCs, and forward stocking locations, with each tier replenishing the tier below.

- **Network-level segmentation** aggregates an item's demand across all locations and answers which items warrant active network design and capital allocation.
- **Node-level segmentation** classifies an item at each stocking location using local demand. A network-level A item can be a local Z or C item at a small regional node.

Positioning decisions use both levels. The network-level class decides whether the item deserves multiple stocking tiers. The node-level class decides whether a particular node should stock it at all.

#### Risk Pooling

**Risk pooling** is the reduction in total safety stock achieved by serving several demand streams from one stock point, because independent fluctuations partially offset each other. For $n$ locations with identical demand standard deviation $\sigma_d$ and pairwise demand correlation $\rho$, the pooled demand standard deviation is:

$$\sigma_{pooled} = \sigma_d\sqrt{n + n(n-1)\rho}$$

The ratio of pooled to decentralized safety stock (with equal lead times) is:

$$\frac{SS_{pooled}}{SS_{decentralized}} = \sqrt{\frac{1 + (n-1)\rho}{n}}$$

With $\rho = 0$ this reduces to $1/\sqrt{n}$. With $\rho = 1$ there is no benefit.

**Example**

Four regional DCs, each facing independent weekly demand for a Z-type item with $\sigma_d = 120$, lead time 4 weeks, $z = 1.645$:

- Decentralized: each DC holds $1.645 \times 120 \times 2 = 394.8$, so the total is about 1,579 units.
- Centralized: $\sigma_{pooled} = 120\sqrt{4} = 240$ per week, so $SS = 1.645 \times 240 \times 2 \approx 790$ units.

Pooling halves the buffer ($1/\sqrt{4} = 0.5$). The benefit grows with variability: a lower CV means a smaller absolute saving. The costs are longer delivery distance to customers, higher outbound transport cost, and possible service-time penalties. These costs are why high-volume, stable items (X) are positioned forward while erratic items (Z) are pooled upstream.

#### Positioning Rules by Segment

| Segment | Typical stocking echelon | Supplier-side arrangement | Rationale |
| --- | --- | --- | --- |
| AX | Forward (regional DC or forward stocking location) plus central cycle stock | Frequent scheduled deliveries, VMI, milk-run | Low safety stock per node and high turns make forward holding cheap relative to the speed gained |
| AY | Regional DC with central backup | Collaborative planning with key suppliers | Moderate variability gives partial pooling benefit |
| AZ | Central DC or plant only; postponement | Flexible capacity reservations, expedite lanes, semi-finished goods held upstream | Pooling benefit is largest and capital exposure is highest |
| BX | Regional DC | Scheduled periodic orders | Stable demand supports routine replenishment |
| BY | Regional or central, depending on delivery promise | Standard purchase orders | Policy driven by service-time requirement |
| BZ | Central | On-demand with premium freight option | Forward stock would be slow-moving and duplicated |
| CX | Regional or local bulk stock, or supplier- or distributor-held stock | Consignment, Kanban, two-bin | Minimizes handling and ordering overhead |
| CY | Central, or distributor-hosted | Blanket purchase orders, catalog ordering | Low capital impact, minimal management effort |
| CZ | Central only, or not stocked (drop-ship, supplier-held) | Supplier or distributor holds stock | Minimizes capital and complexity. Evaluate delisting |

```mermaid
flowchart TD
    S["SKU segment (ABC and XYZ)"] --> K{"Critical or high value?"}
    K -->|"Yes: A, B or critical"| P{"Demand predictable?"}
    K -->|"No: C"| L{"Demand predictable?"}
    P -->|"Yes: X or Y"| P1["Stock at forward echelons, low safety stock, frequent replenishment"]
    P -->|"No: Z"| P2["Centralize stock, apply postponement, assemble or make to order, expedite lanes"]
    L -->|"Yes: X or Y"| P3["Bulk stock at regional or supplier-managed nodes, min-max or Kanban"]
    L -->|"No: Z"| P4["Central only or drop-ship, review for rationalization"]
```

#### Links to Network Design Concepts

- **Decoupling point and postponement.** Segmentation determines where the order penetration point sits. Predictable, high-volume items can be built to forecast and stocked forward. Erratic items are held in semi-finished form upstream and finished on order.
- **Functional vs innovative products (Fisher, 1997).** Stable demand (functional products) favors physically efficient supply chains. Volatile demand (innovative products) favors market-responsive, buffer-and-flexibility designs. XYZ is an item-level operationalization of the same idea.
- **Kraljic purchasing portfolio (1983).** ABC-XYZ classifies items by *demand-side* characteristics. The Kraljic matrix classifies purchased items by profit impact and supply risk (strategic, leverage, bottleneck, non-critical). Combining both gives a demand-and-supply segmentation for tiered supplier structures.
- **Multiechelon safety stock optimization.** Analytical models such as the Clark–Scarf stochastic-service model and the Graves–Willems guaranteed-service model take service targets and lead times as inputs. Segment-specific service levels from ABC-XYZ feed these models.

---

### Multi-Criteria and Extended Segmentation

ABC-XYZ uses two dimensions. Real portfolios often need more.

#### Weighted Scoring

Combine normalized criteria into a composite score:

$$S_i = \sum_{k=1}^{K} w_k \, r_{ik}, \qquad \sum_{k} w_k = 1$$

Here $r_{ik}$ is the score (for example 1–5) of item $i$ on criterion $k$ and $w_k$ is its weight.

**Example**

Criteria and weights: value 0.4, criticality 0.3, lead time 0.2, margin 0.1. For an item scoring 5, 4, 3, 2:

$$S = 0.4(5) + 0.3(4) + 0.2(3) + 0.1(2) = 4.0$$

Items are then ranked or cut into classes on $S$. Weights may be set through workshops or structured methods such as the Analytic Hierarchy Process (AHP).

#### Other Frameworks

| Framework | Basis | Typical use |
| --- | --- | --- |
| VED | Criticality (vital, essential, desirable) | Spare parts, healthcare supplies |
| FSN | Movement frequency (fast, slow, non-moving) | Obsolescence control |
| HML | Unit price (high, medium, low) | Purchasing control |
| SDE | Procurement difficulty | Sourcing strategy |
| Cluster-based | Unsupervised grouping (for example k-means) on several standardized features | Large, heterogeneous assortments |
| Lifecycle-based | Stage (new, growth, maturity, end of life) | Forecast source, phase-out decisions |

**Practical combination.** Use ABC-XYZ as the core, and add criticality and lead-time flags as overrides. A common structure is a base segment (for example AX) plus modifiers such as "critical" or "long-lead."

---

### Implementation

#### Workflow

```mermaid
flowchart TD
    A["Define scope: SKU or SKU-location, horizon, time bucket"] --> B["Clean data: returns, outliers, one-off orders, units of measure"]
    B --> C["Compute annual consumption value"]
    B --> D["Compute demand variability: CV, ADI, CV squared"]
    C --> E["Rank descending and cut by cumulative share: A, B, C"]
    D --> F["Cut by thresholds: X, Y, Z"]
    E --> G["Combine into 3x3 ABC-XYZ matrix"]
    F --> G
    G --> H["Overlay criticality, lead time, shelf life, lifecycle"]
    H --> I["Assign policy: service level, review method, echelon positioning"]
    I --> J["Monitor migration and re-segment on a fixed cadence"]
    J --> B
```

#### Python Reference Implementation

The function below computes ABC, XYZ, and the Syntetos–Boylan demand pattern from a transaction table. Results can vary with the pandas version, data volume, and the handling of missing costs.

```python
import numpy as np
import pandas as pd


def abc_xyz_segmentation(
    sales: pd.DataFrame,
    unit_cost: pd.Series,
    abc_cuts: tuple = (0.80, 0.95),
    xyz_cuts: tuple = (0.5, 1.0),
    adi_cut: float = 1.32,
    cv2_cut: float = 0.49,
) -> pd.DataFrame:
    """
    sales     : columns ['sku', 'date', 'qty'] (one row per transaction or day)
    unit_cost : Series indexed by sku (cost per unit)
    Returns one row per SKU with ABC, XYZ, demand pattern, and combined segment.
    """
    df = sales.copy()
    df["period"] = pd.to_datetime(df["date"]).dt.to_period("M")

    # 1. Monthly demand matrix, zero-filled across the full window
    periods = pd.period_range(df["period"].min(), df["period"].max(), freq="M")
    demand = (
        df.pivot_table(index="sku", columns="period", values="qty",
                       aggfunc="sum", fill_value=0)
          .reindex(columns=periods, fill_value=0)
    )
    n = demand.shape[1]

    # 2. ABC on annualized consumption value
    annual_qty = demand.sum(axis=1) * 12 / n
    acv = (annual_qty * unit_cost.reindex(demand.index)).fillna(0).rename("acv")
    # Missing costs are treated as 0 here; fix them upstream in real use.
    out = acv.to_frame().sort_values("acv", ascending=False)
    out["cum_share"] = out["acv"].cumsum() / out["acv"].sum()
    prev = out["cum_share"].shift(fill_value=0.0)  # share BEFORE this SKU
    out["abc"] = np.select(
        [prev < abc_cuts[0], prev < abc_cuts[1]], ["A", "B"], default="C"
    )

    # 3. XYZ on the coefficient of variation of monthly demand
    mean = demand.mean(axis=1)
    std = demand.std(axis=1, ddof=1)
    out["cv"] = (std / mean.where(mean > 0)).reindex(out.index)
    out["xyz"] = np.select(
        [out["cv"] <= xyz_cuts[0], out["cv"] <= xyz_cuts[1]],
        ["X", "Y"], default="Z",
    )
    out.loc[out["cv"].isna(), "xyz"] = "N"  # no demand in the window

    # 4. Demand pattern: ADI and CV^2 of non-zero demand sizes
    nz = demand > 0
    nz_count = nz.sum(axis=1)
    adi = (n / nz_count.where(nz_count > 0)).reindex(out.index)
    sizes = demand.where(nz)  # NaN where demand is zero
    cv2 = ((sizes.std(axis=1, ddof=1) / sizes.mean(axis=1)) ** 2).reindex(out.index)
    out["adi"], out["cv2_size"] = adi, cv2
    out["pattern"] = np.select(
        [
            (adi < adi_cut) & (cv2 < cv2_cut),
            (adi < adi_cut) & (cv2 >= cv2_cut),
            (adi >= adi_cut) & (cv2 < cv2_cut),
            (adi >= adi_cut) & (cv2 >= cv2_cut),
        ],
        ["smooth", "erratic", "intermittent", "lumpy"],
        default="undetermined",  # for example only one non-zero period
    )

    out["segment"] = out["abc"] + out["xyz"]
    return out


# Usage
# result = abc_xyz_segmentation(sales_df, cost_series)
# print(result.groupby("segment").agg(skus=("acv", "size"), value=("acv", "sum")))
#
# Migration between two runs:
# pd.crosstab(previous["segment"], current["segment"], normalize="index")
```

**Output**

For data matching the worked example, the segment summary has this shape (values taken from the worked tables above):

| segment | skus | value |
| --- | --- | --- |
| AX | 2 | $680,000 |
| AY | 1 | $140,000 |
| BX | 1 | $70,000 |
| BY | 1 | $40,000 |
| BZ | 1 | $25,000 |
| CX | 1 | $18,000 |
| CY | 1 | $12,000 |
| CZ | 2 | $15,000 |

#### SQL Reference (ABC)

Window functions provide the same "cumulative share before this SKU" rule in SQL. Syntax details vary by database engine.

```sql
WITH item_value AS (
    SELECT sku,
           SUM(qty * unit_cost) AS acv
    FROM   sales_last_12m
    GROUP  BY sku
),
ranked AS (
    SELECT sku,
           acv,
           SUM(acv) OVER (
               ORDER BY acv DESC, sku
               ROWS BETWEEN UNBOUNDED PRECEDING AND 1 PRECEDING
           ) / NULLIF(SUM(acv) OVER (), 0) AS prev_cum_share
    FROM   item_value
)
SELECT sku,
       acv,
       CASE WHEN COALESCE(prev_cum_share, 0) < 0.80 THEN 'A'
            WHEN prev_cum_share < 0.95             THEN 'B'
            ELSE 'C'
       END AS abc_class
FROM   ranked;
```

---

### Governance and Operating Cadence

| Topic | Recommended practice |
| --- | --- |
| **Review cadence** | Re-run quarterly or semiannually. Fast-moving assortments may justify monthly runs. |
| **Class stability** | Apply hysteresis, for example require two consecutive periods, or a margin of a few percentage points around thresholds, before reclassifying. Otherwise SKUs "flap" between classes and policies churn. |
| **Migration analysis** | Track a transition matrix of class changes between runs to detect structural shifts. |
| **Seasonal items** | Classify on deseasonalized demand or by season, otherwise they oscillate between classes. |
| **New products** | Hold in a "new" class using analog or forecast-based values until enough history exists. |
| **End of life** | Flag run-down items so they do not receive replenishment based on stale history. |
| **Overrides** | Allow documented manual overrides (criticality, contractual obligations) with owner and expiry date. |
| **Ownership** | Assign each segment's policy parameters to a named planner or category owner. |

**Performance indicators by segment**

- Inventory turns and days of supply
- Fill rate and cycle service level against segment targets
- Forecast bias and error (for example WAPE)
- Obsolete and excess stock percentage
- SKU count and holding cost share
- Expedite frequency and premium freight cost

---

### Limitations and Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Treating segmentation as the policy | Rigid rules ignore context | Treat the matrix as an input to policy design |
| Static thresholds | Classes drift away from reality | Calibrate to the data distribution and revisit regularly |
| Ranking on the wrong metric | Capital focus and commercial focus conflict | Match the metric to the decision (cost, margin, pick frequency) |
| Raw CV on seasonal or promoted demand | Predictable items land in Z | Use forecast-error CV or baseline demand |
| Ignoring zero periods | Intermittent items look smooth | Zero-fill the full window |
| Inconsistent time buckets | Thresholds not comparable across analyses | Fix the bucket and document it with the thresholds |
| Single-level classification | Network A items stocked everywhere regardless of local demand | Classify at network and node level |
| Ignoring criticality | Low-value critical parts understocked | VED or criticality overrides |
| Poor master data | Missing costs, wrong units, duplicated SKUs | Validate costs and units of measure before running |
| Normal-distribution assumption on Z items | Safety stock mis-sized | Use gamma, negative binomial, or empirical distributions |

**Conclusion**

Inventory segmentation turns a large, heterogeneous assortment into a manageable set of policy groups. ABC separates items by financial importance, XYZ by predictability, and the combined matrix links directly to service-level targets, review methods, safety stock sizing, and, in multiechelon networks, stocking location. Used with criticality overrides, node-level classification, risk-pooling analysis, and a disciplined review cadence, segmentation supports inventory placement across network tiers in a way uniform policies cannot.

**Related Topics**

- Safety stock optimization under non-normal and intermittent demand
- Risk pooling and the square-root law in network design
- Guaranteed-service and stochastic-service multiechelon models
- Postponement, decoupling points, and order penetration
- Intermittent demand forecasting (Croston, SBA, TSB)
- Service-level differentiation and cost-based service targets
- Kraljic matrix and supplier segmentation for tiered supply bases
- Spare-parts inventory classification (VED, criticality-based models)
- Vendor-managed inventory, consignment, and Kanban for C items
- SKU rationalization and long-tail assortment management