## Forecast Accuracy Metrics: MAD, MAPE, WMAPE, Bias, and Tracking Signal


### Definition and Purpose

Forecast accuracy metrics are quantitative measures used to evaluate how closely a forecasting method's predictions match actual observed demand, enabling planners to compare competing forecasting methods, tune model parameters (e.g., smoothing constants), detect systematic forecast bias, and trigger corrective action when a forecast model degrades over time. No single metric captures every relevant dimension of forecast performance, so these are typically used in combination — measures of error *magnitude* (MAD, MAPE, WMAPE) alongside measures of error *direction* (Bias) and measures of *sustained deviation over time* (Tracking Signal).

### Forecast Error: The Foundation

**Key Points**

All accuracy metrics are derived from the basic forecast error for a given period:

$$e_t = D_t - F_t$$

Where:

- $e_t$ = forecast error in period $t$
- $D_t$ = actual demand in period $t$
- $F_t$ = forecasted demand for period $t$

A positive $e_t$ indicates the forecast underestimated actual demand; a negative $e_t$ indicates overestimation. Because positive and negative errors can cancel out when summed directly, most magnitude-based metrics use the absolute value or square of the error.

### Mean Absolute Deviation (MAD)

**Key Points**

- Measures the average absolute size of forecast errors, in the same units as the demand itself (e.g., units, cases).
- Does not distinguish between over- and under-forecasting — only magnitude matters.
- Widely used because of its simplicity and direct interpretability ("on average, the forecast is off by X units").

$$MAD = \frac{\sum_{t=1}^{n} |D_t - F_t|}{n}$$

**Example**

| Period | Actual ($D_t$) | Forecast ($F_t$) | Error ($e_t$) | |Error| |
| --- | --- | --- | --- | --- |
| 1 | 100 | 95 | 5 | 5 |
| 2 | 110 | 105 | 5 | 5 |
| 3 | 90 | 100 | -10 | 10 |
| 4 | 120 | 110 | 10 | 10 |

$$MAD = \frac{5+5+10+10}{4} = \frac{30}{4} = 7.5$$

**Relationship to standard deviation**: For normally distributed forecast errors, MAD relates approximately to the standard deviation of errors ($\sigma$) as:

$$\sigma \approx 1.25 \times MAD$$

This approximation is commonly used in safety stock formulas when only MAD is tracked rather than a full standard deviation, since MAD is computationally simpler to maintain as a running average.

### Mean Absolute Percentage Error (MAPE)

**Key Points**

- Expresses average forecast error as a percentage of actual demand, enabling comparison of forecast accuracy across items with very different volume scales (a MAD of 10 units means something very different for a low-volume item versus a high-volume item; MAPE normalizes this).

$$MAPE = \frac{1}{n}\sum_{t=1}^{n} \left|\frac{D_t - F_t}{D_t}\right| \times 100\%$$

**Example** (using the same data as above):

| Period | |Error| | Actual | |Error|/Actual |
| --- | --- | --- | --- |
| 1 | 5 | 100 | 5.0% |
| 2 | 5 | 110 | 4.5% |
| 3 | 10 | 90 | 11.1% |
| 4 | 10 | 120 | 8.3% |

$$MAPE = \frac{5.0 + 4.5 + 11.1 + 8.3}{4} = \frac{28.9}{4} \approx 7.2\%$$

**Key limitation**: MAPE is undefined (division by zero) when actual demand $D_t = 0$, and becomes disproportionately distorted for low-volume periods — a small absolute error on a low-volume period produces a very large percentage error, skewing the average. This makes MAPE unreliable and often explicitly discouraged for intermittent or lumpy demand items where zero-demand periods are common.

### Weighted MAPE (WMAPE)

**Key Points**

- Addresses MAPE's low-volume distortion problem by weighting each period's percentage error contribution by its actual demand volume, rather than treating every period equally regardless of scale. Equivalently, WMAPE can be computed as the ratio of total absolute error to total actual demand across all periods.

$$WMAPE = \frac{\sum_{t=1}^{n}|D_t - F_t|}{\sum_{t=1}^{n} D_t} \times 100\%$$

**Example** (same data):

$$WMAPE = \frac{5+5+10+10}{100+110+90+120} \times 100\% = \frac{30}{420} \times 100\% \approx 7.14\%$$

- WMAPE is well-defined even when individual periods have zero demand (as long as the total demand across the measured periods is non-zero), making it substantially more robust than simple MAPE for aggregating accuracy across a portfolio of SKUs with mixed volume levels, including intermittent items.
- Because it is volume-weighted, WMAPE better reflects the accuracy that matters most from a business-impact perspective (errors on high-volume items count more, which usually aligns with their greater impact on inventory and service level).

### Comparison Table: MAD vs. MAPE vs. WMAPE

| Metric | Units | Handles Zero Demand | Cross-Item Comparability | Sensitivity to Low-Volume Distortion |
| --- | --- | --- | --- | --- |
| MAD | Same as demand (absolute) | Yes | No (scale-dependent) | Low |
| MAPE | Percentage | No (undefined at zero) | Yes | High (distorted by low-volume periods) |
| WMAPE | Percentage | Yes (if total demand > 0) | Yes | Low (volume-weighted) |

### Forecast Bias (Mean Error / Mean Percentage Error)

**Key Points**

- Unlike MAD/MAPE/WMAPE, which measure error *magnitude* regardless of direction, Bias measures the *direction* of systematic error — whether a forecasting method consistently over- or under-forecasts.
- Computed as the simple (signed, not absolute) average of forecast errors over time.

$$Bias = \frac{\sum_{t=1}^{n}(D_t - F_t)}{n}$$

- A Bias near zero indicates errors are roughly balanced between over- and under-forecasting (even if MAD/MAPE show substantial *magnitude* of error).
- A persistently positive Bias indicates chronic under-forecasting (forecast too low); a persistently negative Bias indicates chronic over-forecasting (forecast too high).
- Bias and MAD/MAPE together provide a fuller picture: a method can have low bias but high MAD (errors are unbiased but large and noisy), or high bias but the same MAD (errors are consistently skewed in one direction), and these two failure modes require different corrective responses — recalibrating the forecast level versus reducing forecast volatility/model fit.

**Example**: Using the same four periods, signed errors were $+5, +5, -10, +10$:

$$Bias = \frac{5+5-10+10}{4} = \frac{10}{4} = 2.5$$

A small positive bias, indicating a slight tendency to under-forecast, despite a MAD of 7.5 showing individual periods can be off by a fair amount in either direction.

### Tracking Signal

**Key Points**

- The Tracking Signal is a control mechanism used to detect when accumulated bias has become significant enough to warrant investigation or corrective action, functioning similarly in spirit to a control chart in statistical process control.
- Computed as the ratio of the running sum of forecast errors (Running Sum of Forecast Errors, RSFE) to the current MAD:

$$TS_t = \frac{RSFE_t}{MAD_t} = \frac{\sum_{t=1}^{n}(D_t - F_t)}{MAD_t}$$

- A commonly cited control limit range is $\pm 4$: if the tracking signal moves outside approximately $\pm 4$ (some texts and practitioners use $\pm 3.75$ or other nearby values), it is treated as a signal that the forecast has become systematically biased and requires review — analogous to a process going "out of control." [Inference] The specific numeric control limit (commonly cited as ±4) is a widely used practitioner heuristic rather than a rigorously derived universal statistical threshold, and organizations may set tighter or looser limits based on their own service-level risk tolerance.
- The tracking signal is recalculated each period as new actual demand becomes available, and MAD itself is typically maintained as a smoothed running average (rather than a fixed-window MAD) to allow the tracking signal to remain sensitive to recent conditions:

$$MAD_t = \alpha|D_t - F_t| + (1-\alpha)MAD_{t-1}$$

**Example (conceptual progression)**: If a forecast has been consistently under-forecasting for six consecutive periods, the RSFE accumulates a large positive value even if each individual period's absolute error (feeding into MAD) is modest, causing the tracking signal to breach the upper control limit and flag the item for review — a bias failure that a single-period MAD or MAPE snapshot would not necessarily reveal on its own.

### Illustrative Diagram: Tracking Signal Control Chart Concept (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 350">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Tracking Signal Control Chart (svg_diagram)</text>
<line x1="70" y1="300" x2="650" y2="300" stroke="#333" stroke-width="2" />
<line x1="70" y1="300" x2="70" y2="50" stroke="#333" stroke-width="2" />
<text x="360" y="330" text-anchor="middle" font-size="13" fill="#333">Period</text>
<text x="30" y="175" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 30,175)">Tracking Signal</text>

<line x1="70" y1="175" x2="650" y2="175" stroke="#888" stroke-width="1" stroke-dasharray="4,3" />
<text x="655" y="179" font-size="11" fill="#666">0</text>

<line x1="70" y1="80" x2="650" y2="80" stroke="#cc4444" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="655" y="84" font-size="11" fill="#cc4444">+4 (UCL)</text>

<line x1="70" y1="270" x2="650" y2="270" stroke="#cc4444" stroke-width="1.5" stroke-dasharray="6,3" />
<text x="655" y="274" font-size="11" fill="#cc4444">-4 (LCL)</text>


<polyline points="100,180 160,170 220,155 280,140 340,120 400,95 460,70 520,55" fill="none" stroke="`#2266aa`" stroke-width="2.5" />

<circle cx="460" cy="70" r="5" fill="`#cc4444`" />

<text x="460" y="55" text-anchor="middle" font-size="11" fill="`#cc4444`">Breach - review triggered</text>

<circle cx="100" cy="180" r="4" fill="#2266aa" />
<circle cx="160" cy="170" r="4" fill="#2266aa" />
<circle cx="220" cy="155" r="4" fill="#2266aa" />
<circle cx="280" cy="140" r="4" fill="#2266aa" />
<circle cx="340" cy="120" r="4" fill="#2266aa" />
<circle cx="400" cy="95" r="4" fill="#2266aa" />
</svg>

### Practical Application: Choosing the Right Metric

| Situation | Recommended Metric(s) |
| --- | --- |
| Comparing accuracy across items of different volume scale | WMAPE or MAPE (with caution near zero-demand periods) |
| Single-item, easily-interpreted magnitude of error | MAD |
| Intermittent/lumpy demand items with frequent zero periods | WMAPE (MAPE explicitly discouraged) |
| Detecting systematic over/under-forecasting | Bias (Mean Error) |
| Ongoing automated monitoring for forecast model degradation | Tracking Signal (paired with MAD) |
| Aggregating accuracy across an entire product portfolio for management reporting | WMAPE |

### Limitations and Considerations

- All these metrics are backward-looking (computed on historical forecast-vs-actual pairs) and do not themselves guarantee future accuracy; they support tuning and monitoring, not future-proofing.
- MAD and MAPE/WMAPE alone can mask directional bias — a method can show acceptable MAD while still being systematically miscalibrated, which is why Bias and Tracking Signal are typically monitored as a complementary pair rather than in isolation.
- Metric selection should reflect the demand pattern under evaluation: applying plain MAPE indiscriminately across a full item portfolio that includes intermittent/lumpy SKUs will produce misleading aggregate accuracy figures, given MAPE's known low-volume distortion.
- Control limits for tracking signals (e.g., ±4) represent a policy choice trading off sensitivity (catching real bias quickly) against false-alarm rate (frequent unnecessary reviews of items that are just experiencing normal random variation); tighter limits increase both.

**Related Topics**

- Moving Averages and Weighted Moving Averages
- Exponential Smoothing: Simple, Holt, and Holt-Winters
- Intermittent and Lumpy Demand Forecasting: Croston and Variants
- Safety Stock Calculation and Service Level Targets
- Statistical Process Control and Control Charts
- Forecast Consumption and Demand Planning Reviews
- ABC/XYZ Inventory Classification