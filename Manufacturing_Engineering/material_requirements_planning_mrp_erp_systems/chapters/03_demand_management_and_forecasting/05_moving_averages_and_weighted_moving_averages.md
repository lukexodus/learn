## Moving Averages and Weighted Moving Averages

### Definition and Purpose

Moving averages are time-series forecasting techniques used in demand management to smooth out random fluctuations (noise) in historical demand data and estimate future demand, typically for items with relatively stable, non-trending, non-seasonal demand patterns. They form part of the class of "naive" or "intrinsic" quantitative forecasting methods, contrasted with extrinsic (causal) methods like regression against economic indicators.

### Simple Moving Average (SMA)

**Key Points**

- Calculates the arithmetic mean of demand over the most recent $n$ periods.
- Each period in the averaging window is given equal weight.
- As each new period's actual demand becomes available, the oldest period is dropped and the newest is added — hence "moving."

The formula for an $n$-period simple moving average forecast for period $t+1$:

$$F_{t+1} = \frac{D_t + D_{t-1} + D_{t-2} + \cdots + D_{t-n+1}}{n}$$

Where:

- $F_{t+1}$ = forecast for the next period
- $D_t$ = actual demand in period $t$
- $n$ = number of periods included in the average

**Example**

Given monthly demand data:

| Month | 1 | 2 | 3 | 4 | 5 | 6 |
| --- | --- | --- | --- | --- | --- | --- |
| Actual Demand | 120 | 135 | 128 | 142 | 130 | ? |

A 3-month simple moving average forecast for Month 6 uses Months 3, 4, and 5:

$$F_6 = \frac{128 + 142 + 130}{3} = \frac{400}{3} = 133.3$$

### Effect of Window Size ($n$) on SMA Behavior

**Key Points**

- **Smaller $n$** (e.g., $n=2$ or $n=3$): More responsive to recent changes in demand; tracks trends and turning points faster but is more sensitive to noise/randomness.
- **Larger $n$** (e.g., $n=6$ or $n=12$): Smoother output, dampens random variation more effectively, but lags behind genuine shifts in demand level or trend.
- Selection of $n$ is a bias-variance tradeoff: it should reflect the underlying demand pattern's volatility and any known cyclical length (e.g., using $n=12$ for monthly data with annual seasonality tends to average out the seasonal signal entirely rather than capture it, which is itself a limitation discussed below).

### Weighted Moving Average (WMA)

**Key Points**

- Assigns unequal weights to each period in the averaging window, typically giving more weight to more recent periods, reflecting the assumption that recent demand is more representative of near-future demand than older demand.
- Weights are chosen by the planner/analyst and must sum to 1 (or 100%).
- Reduces to the simple moving average when all weights are equal ($w_i = 1/n$ for all $i$).

The formula for an $n$-period weighted moving average:

$$F_{t+1} = w_1 D_t + w_2 D_{t-1} + w_3 D_{t-2} + \cdots + w_n D_{t-n+1}$$

subject to:

$$\sum_{i=1}^{n} w_i = 1$$

**Example**

Using the same demand data, with weights favoring recency: $w_1 = 0.5$ (most recent), $w_2 = 0.3$, $w_3 = 0.2$ (oldest):

$$F_6 = 0.5(130) + 0.3(142) + 0.2(128) = 65 + 42.6 + 25.6 = 133.2$$

Note that despite a different weighting scheme, the WMA result here is close to the SMA result because the underlying demand values do not have a strong directional trend within this window; the divergence between SMA and WMA becomes more pronounced with a clear upward or downward trend in the data, since WMA reacts faster to the recent values.

### Comparison Table: SMA vs. WMA

| Attribute | Simple Moving Average | Weighted Moving Average |
| --- | --- | --- |
| Weight distribution | Equal across all periods | Higher weight on recent periods (typically) |
| Responsiveness to recent change | Moderate (depends on $n$) | Higher (if weighted toward recency) |
| Complexity | Very low | Low-to-moderate (requires weight selection) |
| Parameter tuning required | Window size $n$ | Window size $n$ and weight set $\{w_i\}$ |
| Handles trend | Poorly (lags trend) | Slightly better than SMA, still lags |
| Handles seasonality | No | No |
| Computational cost | Minimal | Minimal |

### Limitations Common to Both Methods

**Key Points**

- **Lag behind trends**: Both methods are inherently backward-looking averages, so they systematically under-forecast during sustained upward trends and over-forecast during sustained downward trends.
- **No seasonality handling**: Neither method decomposes or accounts for seasonal index effects; applying either to strongly seasonal demand without deseasonalizing first produces systematically biased forecasts.
- **Equal treatment of all "included" data regardless of recency (SMA specifically)**: Older data within the window carries the same influence as the most recent period, which can be counter-intuitive for rapidly changing demand environments.
- **Sensitivity to outliers**: A single anomalous demand spike (e.g., a one-time bulk order) remains fully weighted in the average until it exits the window, distorting forecasts for $n$ periods.
- **No statistical confidence interval by default**: Unlike some regression-based methods, plain moving averages do not natively produce a forecast error distribution; error must be tracked separately (e.g., via Mean Absolute Deviation, MAD, or Mean Squared Error, MSE).
- **Arbitrary weight/window selection**: There is no algorithmic derivation of the "correct" $n$ or weight set from the data itself — both require judgment, historical back-testing, or trial-and-error tuning.

### Relationship to Exponential Smoothing

Weighted moving averages are conceptually the precursor to exponential smoothing, which can be viewed as a weighted moving average with infinitely many terms and exponentially decaying weights, requiring only a single smoothing constant $\alpha$ rather than a full set of manually assigned weights. This relationship is often introduced immediately following WMA in demand forecasting curricula because it addresses the "arbitrary weight selection" limitation directly.

### Illustrative Diagram: Moving Average Window Progression (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 320">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#222">Moving Average Window Progression (svg_diagram)</text>

<line x1="60" y1="270" x2="650" y2="270" stroke="#333" stroke-width="2" />
<line x1="60" y1="270" x2="60" y2="60" stroke="#333" stroke-width="2" />
<text x="355" y="300" text-anchor="middle" font-size="13" fill="#333">Time Period</text>
<text x="25" y="165" text-anchor="middle" font-size="13" fill="#333" transform="rotate(-90 25,165)">Demand</text>

<circle cx="120" cy="180" r="5" fill="#2266aa" />
<circle cx="200" cy="140" r="5" fill="#2266aa" />
<circle cx="280" cy="160" r="5" fill="#2266aa" />
<circle cx="360" cy="110" r="5" fill="#2266aa" />
<circle cx="440" cy="150" r="5" fill="#2266aa" />
<circle cx="520" cy="130" r="5" fill="#cc4444" />
<line x1="120" y1="180" x2="200" y2="140" stroke="#2266aa" stroke-width="2" />
<line x1="200" y1="140" x2="280" y2="160" stroke="#2266aa" stroke-width="2" />
<line x1="280" y1="160" x2="360" y2="110" stroke="#2266aa" stroke-width="2" />
<line x1="360" y1="110" x2="440" y2="150" stroke="#2266aa" stroke-width="2" />
<line x1="440" y1="150" x2="520" y2="130" stroke="#cc4444" stroke-width="2" stroke-dasharray="5,4" />

<rect x="260" y="90" x2="460" width="200" height="180" fill="none" stroke="#dd8800" stroke-width="2" stroke-dasharray="6,3" />
<text x="360" y="80" text-anchor="middle" font-size="12" fill="#dd8800">3-Period Window (n=3)</text>


<text x="120" y="200" text-anchor="middle" font-size="11" fill="#333">M1</text>

<text x="200" y="200" text-anchor="middle" font-size="11" fill="#333">M2</text>

<text x="280" y="200" text-anchor="middle" font-size="11" fill="#333">M3</text>

<text x="360" y="200" text-anchor="middle" font-size="11" fill="#333">M4</text>

<text x="440" y="200" text-anchor="middle" font-size="11" fill="#333">M5</text>

<text x="520" y="200" text-anchor="middle" font-size="11" fill="`#cc4444`">Forecast M6</text>

<text x="360" y="240" text-anchor="middle" font-size="11" fill="#333">Window slides forward each period</text>

<text x="360" y="256" text-anchor="middle" font-size="11" fill="#333">dropping oldest, adding newest</text>

</svg>

### Forecast Error Tracking

Because neither method produces a native confidence interval, ongoing accuracy is typically monitored via:

$$MAD = \frac{\sum_{t=1}^{n} |D_t - F_t|}{n}$$



$$MSE = \frac{\sum_{t=1}^{n} (D_t - F_t)^2}{n}$$

MAD and MSE are computed on a rolling basis and compared across candidate window sizes ($n$) or weight sets to empirically select the best-performing configuration for a given item — a common practical exercise in demand planning courses.

**Related Topics**

- Exponential Smoothing (Single, Double/Holt's, Triple/Winters')
- Seasonal Index Calculation and Deseasonalization
- Forecast Error Metrics (MAD, MSE, MAPE, Bias/Tracking Signal)
- Trend-Adjusted Forecasting Methods
- Demand Forecasting Hierarchy (Item, Family, Aggregate Levels)
- Causal/Regression-Based Forecasting Models
- Forecast Consumption and Order Promising in MPS