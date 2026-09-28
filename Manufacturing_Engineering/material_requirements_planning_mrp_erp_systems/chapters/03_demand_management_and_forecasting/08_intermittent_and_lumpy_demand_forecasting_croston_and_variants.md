## Intermittent and Lumpy Demand Forecasting: Croston and Variants


### Definition and Context

Intermittent demand refers to demand patterns characterized by a large proportion of zero-demand periods interspersed with occasional non-zero demand occurrences. Lumpy demand is a further-degraded subtype of intermittent demand where, in addition to sparse occurrence, the non-zero demand quantities themselves are highly variable in size. These patterns are common for spare parts, service parts, slow-moving SKUs, and low-volume make-to-order components — contexts where standard time-series methods (moving averages, exponential smoothing) systematically fail because they are designed around the assumption of a continuous, non-zero demand stream in every period.

### Classification of Demand Patterns

**Key Points**

Demand patterns are typically classified along two dimensions: the variability of demand *size* (when it occurs) and the variability of demand *inter-arrival intervals* (how often it occurs). A widely referenced classification scheme (Syntetos-Boylan approach) uses two statistics:

- **Average Inter-demand Interval (ADI)**: the average number of periods between successive non-zero demand occurrences.
- **Squared Coefficient of Variation (CV²)** of demand sizes (when non-zero): $CV^2 = (\sigma/\mu)^2$, measuring the relative variability of the non-zero demand quantities.

| Pattern | ADI | CV² | Characteristics |
| --- | --- | --- | --- |
| Smooth | Low (< 1.32) | Low (< 0.49) | Standard time-series methods perform well |
| Erratic | Low (< 1.32) | High (≥ 0.49) | Frequent demand, but highly variable quantities |
| Intermittent | High (≥ 1.32) | Low (< 0.49) | Infrequent demand, but consistent quantities when it occurs |
| Lumpy | High (≥ 1.32) | High (≥ 0.49) | Infrequent AND highly variable quantities — hardest to forecast |

[Inference] The specific threshold values (1.32 for ADI, 0.49 for CV²) are drawn from the commonly cited Syntetos-Boylan classification framework in academic and practitioner literature; some sources apply this classification with minor variations, so these should be treated as widely-used reference values rather than universal fixed constants.

### Why Standard Methods Fail on Intermittent Demand

**Key Points**

- **Moving averages and exponential smoothing** treat zero-demand periods as legitimate low-demand observations, systematically pulling the forecast toward zero and understating the demand magnitude when it does occur.
- This produces a forecast that is chronically biased low relative to actual demand during non-zero periods, while simultaneously never actually reaching zero — a forecast that is "wrong" in both directions depending on which period is examined.
- The result in inventory terms: stockouts during genuine demand occurrences, combined with excess inventory carried during the many zero-demand periods in between.

### Croston's Method

**Key Points**

- Developed by J.D. Croston (1972) specifically to address the shortcomings of standard exponential smoothing applied to intermittent demand.
- Core innovation: separates the demand data stream into two distinct series and forecasts each independently using simple exponential smoothing (SES):
  1. The **non-zero demand size** series (only the periods where demand actually occurred)
  2. The **inter-demand interval** series (the number of periods between successive non-zero demand occurrences)
- The final demand rate forecast is derived by dividing the smoothed demand size by the smoothed interval.

**Algorithm structure:**

Let $q$ = size of the most recent non-zero demand, $p$ = number of periods since the previous non-zero demand, and $\alpha$ = smoothing constant.

Update the demand size estimate only when a non-zero demand occurs:

$$\hat{Z}_t = \alpha q_t + (1-\alpha)\hat{Z}_{t-1}$$

Update the interval estimate only when a non-zero demand occurs:

$$\hat{X}_t = \alpha p_t + (1-\alpha)\hat{X}_{t-1}$$

Forecast the average demand rate per period:

$$F_t = \frac{\hat{Z}_t}{\hat{X}_t}$$

**Example**

Suppose non-zero demand occurrences and their inter-arrival intervals are tracked as follows, with $\alpha = 0.2$:

| Occurrence | Periods Since Last Demand ($p$) | Demand Size ($q$) |
| --- | --- | --- |
| 1 | — (initialize) | 20 |
| 2 | 4 | 15 |
| 3 | 3 | 25 |

Starting with initial estimates $\hat{Z}_0 = 20$, $\hat{X}_0 = 4$ (arbitrary initialization from early data), after occurrence 2 ($p=4$, $q=15$):

$$\hat{Z} = 0.2(15) + 0.8(20) = 3 + 16 = 19$$



$$\hat{X} = 0.2(4) + 0.8(4) = 0.8 + 3.2 = 4.0$$



$$F = \frac{19}{4.0} = 4.75 \text{ units per period}$$

After occurrence 3 ($p=3$, $q=25$):

$$\hat{Z} = 0.2(25) + 0.8(19) = 5 + 15.2 = 20.2$$



$$\hat{X} = 0.2(3) + 0.8(4.0) = 0.6 + 3.2 = 3.8$$



$$F = \frac{20.2}{3.8} = 5.32 \text{ units per period}$$

This forecast (units per period, averaged across the intermittent pattern) is then typically converted into a "per-occurrence" or lead-time-bucket demand estimate for MRP/inventory planning purposes, since a flat per-period rate does not tell the planner when the next order will actually arrive.

### Known Bias in Croston's Method and the Syntetos-Boylan Approximation (SBA)

**Key Points**

- Croston's original method has been shown analytically to produce a **structural positive bias** in the demand rate estimate — it tends to slightly overestimate average demand, because the ratio of two independently smoothed exponential estimates ($\hat{Z}_t / \hat{X}_t$) is not itself an unbiased estimator, even though each smoothed component individually is.
- The **Syntetos-Boylan Approximation (SBA)** is the most widely adopted correction, multiplying Croston's forecast by a bias-correction factor:

$$F_t^{SBA} = \left(1 - \frac{\alpha}{2}\right)\frac{\hat{Z}_t}{\hat{X}_t}$$

- This adjustment reduces (though does not eliminate under all conditions) the positive bias identified in the original method, and SBA has become close to a de facto standard replacement for plain Croston's method in modern spare-parts and demand-planning software.

### Other Notable Variants

**Key Points**

- **Teunter-Syntetos-Babai (TSB) Method**: Addresses a further weakness of Croston's method — that because the interval estimate is only updated when demand occurs, Croston-based forecasts do not decay/adjust during long stretches of zero demand (i.e., a part that has effectively become obsolete continues to show a stale non-zero forecast indefinitely). TSB instead tracks and updates a smoothed **probability of demand occurrence** every period (including zero-demand periods), which allows the forecast to naturally decline toward zero if demand occurrence becomes progressively rarer.
- **Willemain's Bootstrap Method**: A non-parametric simulation-based approach that resamples historical demand-size and interval observations to build an empirical distribution of demand over a lead time, rather than relying on a single point-forecast formula — useful when the shape of the demand distribution (not just its average) matters for safety stock calculation.
- **Bootstrapping and Poisson/Negative Binomial demand models**: For very low-volume, count-based demand (e.g., 0, 1, or 2 units per period), some practitioners apply discrete probability distributions (Poisson for equidispersed count data, Negative Binomial for overdispersed data) directly to model the probability of each demand quantity, rather than a continuous point forecast.

### Comparison Table: Croston, SBA, and TSB

| Method | Addresses | Key Limitation Addressed | Remaining Weakness |
| --- | --- | --- | --- |
| Croston's Original | Basic intermittent demand | Standard smoothing methods biased toward zero | Structural positive bias in the rate estimate |
| Syntetos-Boylan Approximation (SBA) | Same as Croston | Croston's positive bias | Does not address obsolescence/decay detection |
| Teunter-Syntetos-Babai (TSB) | Same as Croston/SBA | Forecast staleness during demand obsolescence | Slightly more complex parameterization |
| Willemain's Bootstrap | Full distribution, not just point estimate | Point forecasts insufficient for accurate safety stock under high variability | Computationally heavier; less transparent to planners |

### Practical Implications for MRP and Inventory Planning

**Key Points**

- Applying Croston-family methods changes the output from a simple period-by-period quantity forecast to a **demand rate plus implied occurrence pattern**, which must be translated into safety stock and reorder point logic differently than standard forecasts — commonly via order-based or periodic review policies rather than simple period-by-period MRP netting.
- Because classical safety stock formulas typically assume a roughly normal demand distribution, and lumpy/intermittent demand is frequently far from normal (heavily right-skewed, with a discrete probability mass at zero), standard safety stock calculations can be significantly inaccurate for these items unless adapted (e.g., via bootstrap-derived empirical distributions or compound Poisson-based approaches).
- Item classification (smooth/erratic/intermittent/lumpy, per the ADI/CV² framework above) is often used as a gating step in ERP/MRP forecasting modules to automatically route each SKU to the appropriate forecasting method rather than applying one method uniformly across the entire item master — a practice sometimes called "forecast method segmentation."

### Illustrative Diagram: Croston's Method Decomposition (svg_diagram)

```mermaid
flowchart TD
    A[Raw Demand Series - includes zero periods] --> B{Non-zero demand occurred?}
    B -->|No| C[Skip - no update to estimates]
    B -->|Yes| D[Update Demand Size Estimate via SES]
    B -->|Yes| E[Update Inter-Demand Interval Estimate via SES]
    D --> F[Smoothed Demand Size Z-hat]
    E --> G[Smoothed Interval X-hat]
    F --> H[Forecast Rate = Z-hat divided by X-hat]
    G --> H
    H --> I[Optional SBA Bias Correction]
    I --> J[Demand Rate Forecast for Inventory Policy]
```

### Limitations Common Across the Method Family

- All Croston-family methods still rely on smoothing constants ($\alpha$) that must be chosen or optimized, carrying the same bias-variance tuning tradeoff discussed for standard exponential smoothing.
- None of these methods incorporate causal/explanatory variables (e.g., known future service events driving spare parts demand) without additional causal modeling layered on top.
- Small sample sizes (a common reality for genuinely lumpy, low-volume parts) limit the statistical reliability of any smoothing-based parameter estimate, regardless of method sophistication.
- Method selection and parameterization for intermittent demand remains an active area of applied forecasting research, and no single variant is universally superior across all lumpy/intermittent demand contexts; performance is typically evaluated empirically per dataset using specialized error metrics for intermittent demand (e.g., Mean Absolute Scaled Error, MASE, rather than standard MAPE, which is undefined or misleading when actual demand is zero).

**Related Topics**

- Exponential Smoothing: Simple, Holt, and Holt-Winters
- Forecast Error Metrics for Intermittent Demand (MASE vs. MAPE)
- Safety Stock Calculation Under Non-Normal Demand Distributions
- ABC/XYZ Inventory Classification
- Spare Parts and Service Parts Inventory Management
- Periodic Review vs. Continuous Review Inventory Policies
- Item Classification and Forecast Method Segmentation in ERP Systems