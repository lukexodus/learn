## Forecast Value Added Analysis


### Definition and Purpose

Forecast Value Added (FVA) analysis is a performance measurement framework used to evaluate whether each step in a demand forecasting process — including statistical models, judgmental overrides, consensus meetings, and management adjustments — actually improves forecast accuracy relative to a simpler benchmark, or whether it makes the forecast worse (or has no meaningful effect at all). FVA was developed and popularized primarily by Michael Gilliland as a response to widespread but empirically unverified assumptions that additional forecasting effort, process steps, and human judgment automatically produce better forecasts.

### Core Concept: The Naive Forecast Benchmark

**Key Points**

- The foundation of FVA is comparing every forecasting process step against a simple, low-effort **naive forecast** — most commonly the "no-change" or "random walk" model, where the forecast for the next period simply equals the actual demand of the current period.

$$F_{t+1}^{naive} = D_t$$

- Other naive benchmarks are sometimes used depending on the demand pattern, such as a naive seasonal forecast (this period's forecast equals the same period from the prior seasonal cycle) for seasonal items.
- The naive forecast serves as a "worst reasonable case" or minimum-effort baseline: if a company's expensive statistical software, forecasting analyst hours, and consensus demand review meetings cannot outperform simply repeating last period's actual demand, none of that added process complexity is delivering value.

### FVA Calculation

**Key Points**

FVA is calculated by comparing the error metric (commonly MAPE, WMAPE, or MAD — see Forecast Accuracy Metrics) of a given process step's forecast against the error metric of the naive benchmark, for the same historical periods:

$$FVA = Error_{naive} - Error_{process\ step}$$

- A **positive FVA** means the process step reduced forecast error relative to the naive benchmark — it is adding value.
- A **negative FVA** means the process step actually increased forecast error relative to naive — the step is making forecasts worse, despite presumably consuming time, cost, and organizational effort.
- An **FVA near zero** means the step has no meaningful effect on accuracy — it may still be retained for other reasons (e.g., organizational buy-in, communication), but it is not improving statistical accuracy.

### Multi-Step FVA Analysis

**Key Points**

FVA is typically applied not just to a single model but across the entire sequential forecasting process, comparing each successive step against both the naive benchmark and the step immediately preceding it. A typical sequence in a corporate demand planning process:

1. Naive forecast (baseline)
2. Statistical forecast (e.g., exponential smoothing or ARIMA model output)
3. Demand planner's judgmental override of the statistical forecast
4. Consensus forecast (after sales/marketing input in a Sales & Operations Planning meeting)
5. Final executive-approved forecast (after management review/adjustment)

**Example**

| Process Step | MAPE | FVA vs. Naive | FVA vs. Prior Step |
| --- | --- | --- | --- |
| 1. Naive Forecast | 22.0% | — (baseline) | — |
| 2. Statistical Forecast | 15.5% | +6.5 pts | +6.5 pts |
| 3. Planner Override | 16.8% | +5.2 pts | -1.3 pts |
| 4. Consensus (S&OP) Forecast | 14.9% | +7.1 pts | +1.9 pts |
| 5. Executive-Adjusted Forecast | 17.2% | +4.8 pts | -2.3 pts |

**Interpretation of this illustrative table**: The statistical model step (Step 2) clearly adds value over naive. However, the planner's manual override (Step 3) actually *degrades* accuracy relative to the statistical output it modified — a negative FVA against the prior step — even though its FVA against naive remains positive. The consensus process (Step 4) recovers and improves further. The final executive adjustment (Step 5) again degrades accuracy relative to the consensus forecast that preceded it. [Inference] This table is a constructed illustrative example demonstrating the analytical pattern FVA is designed to reveal; actual FVA results are entirely organization- and dataset-specific and must be computed from real historical forecast-versus-actual data.

### Why Judgmental Overrides Often Show Negative FVA

**Key Points**

A substantial body of practitioner and academic findings (frequently cited in FVA literature) indicates that judgmental overrides of statistical forecasts frequently fail to improve, and often worsen, forecast accuracy, for several documented behavioral and process reasons:

- **Optimism bias**: Sales and marketing stakeholders participating in consensus forecasting often have incentive structures (quota-setting, inventory availability assumptions) that bias adjustments upward regardless of actual demand signals.
- **Overreaction to recent/anecdotal information**: A single large customer conversation or a recent news item can trigger a manual adjustment that overweights a small, non-representative data point relative to the broader statistical signal.
- **Lack of accountability/feedback loop**: In many organizations, no one is held accountable for the accuracy of their manual override relative to the forecast it replaced, so systematically poor judgmental adjustments persist undetected without an FVA-style analysis to surface them.
- **Adding noise rather than signal**: Especially for mature, stable-demand items, statistical models can already capture the relevant pattern; manual adjustment in these cases often just reintroduces random variation the model had smoothed out.

[Inference] The general finding that many judgmental overrides underperform is a commonly cited conclusion across published FVA case studies and practitioner reporting; the magnitude and consistency of this effect varies by organization, item type, and specific override practice, and should be verified against an organization's own FVA analysis rather than assumed universally.

### FVA and Process Simplification

**Key Points**

- A central practical outcome of ongoing FVA analysis, when negative-FVA steps are consistently identified, is a case for **eliminating** or **restructuring** those process steps — potentially removing certain layers of manual review, reducing the frequency or scope of consensus meetings for stable/low-value-added items, or restricting judgmental overrides to only those product categories or situations where FVA analysis demonstrates a genuine, repeatable improvement.
- This runs counter to a common organizational instinct that "more forecasting process and more people involved must produce a better number" — FVA provides an empirical, rather than assumed, basis for evaluating that instinct.
- FVA can also be used to justify the *opposite* conclusion where warranted: if a specific planner or specific product category consistently shows strong positive FVA from judgmental input (e.g., a planner with unique customer intelligence for a specific high-profile account), FVA analysis provides the evidence to preserve and even expand that particular practice while trimming others.

### Comparison: FVA vs. Standard Forecast Accuracy Metrics

| Aspect | Standard Accuracy Metrics (MAD, MAPE, WMAPE) | Forecast Value Added (FVA) |
| --- | --- | --- |
| What it measures | Absolute/relative size of forecast error | Whether a specific process step improves or degrades accuracy |
| Benchmark used | None inherently (absolute measure) | Naive forecast (and/or prior process step) |
| Primary use | "How accurate is this forecast?" | "Is this specific step/person/process worth doing?" |
| Actionable output | Accuracy trend monitoring, tracking signals | Process redesign, elimination of non-value-adding steps |
| Scope | Single forecast series | Entire multi-step forecasting process/organization |

### Illustrative Diagram: FVA Process Evaluation Flow (svg_diagram)

```mermaid
flowchart TD
    A[Naive Forecast - Baseline] --> B[Statistical Forecast]
    B -->|Compare Error| B1{FVA vs Naive positive?}
    B --> C[Planner Judgmental Override]
    C -->|Compare Error| C1{FVA vs Statistical positive?}
    C --> D[Consensus / S&OP Forecast]
    D -->|Compare Error| D1{FVA vs Prior Step positive?}
    D --> E[Executive-Adjusted Final Forecast]
    E -->|Compare Error| E1{FVA vs Consensus positive?}
    B1 -->|No| F[Reconsider statistical model choice]
    C1 -->|No| G[Restrict or eliminate override practice]
    D1 -->|No| H[Streamline consensus process]
    E1 -->|No| I[Question value of executive adjustment step]
```

### Implementation Considerations

**Key Points**

- FVA analysis requires an organization to retain and track forecasts at **each distinct stage** of its planning process (not just the final number used for planning), which many organizations do not do by default and must implement as a deliberate data capture practice.
- A sufficient historical sample size across multiple periods and items is needed before FVA results are statistically meaningful; conclusions drawn from a single period or a small number of SKUs risk being noise rather than a genuine process signal.
- FVA is best treated as an ongoing, continuous monitoring practice rather than a one-time study, since the value added (or subtracted) by a given process step can change over time as demand patterns, personnel, and market conditions evolve.
- Organizational and cultural resistance is a commonly noted practical barrier: FVA analysis can reveal that specific individuals', departments', or long-standing committee processes' judgmental contributions are, on average, harmful to accuracy — a politically sensitive finding that requires careful, evidence-based, non-punitive framing to act upon constructively.

### Limitations of FVA

- FVA measures statistical accuracy improvement only; it does not directly capture other potential values a process step might provide, such as cross-functional communication, organizational alignment, risk visibility, or early warning of emerging market shifts that a purely statistical benchmark cannot detect.
- Results are highly context- and dataset-specific; a negative FVA finding for judgmental overrides in one company or product category does not generalize as an absolute rule that judgment is never valuable in demand planning.
- Requires sustained data discipline (retaining forecasts at each process stage) that represents a nontrivial implementation and governance investment for organizations not already structured to capture this level of process detail.

**Related Topics**

- Forecast Accuracy Metrics: MAD, MAPE, WMAPE, Bias, and Tracking Signal
- Sales and Operations Planning (S&OP)
- Statistical vs. Judgmental Forecasting
- Consensus Demand Planning Process Design
- Exponential Smoothing: Simple, Holt, and Holt-Winters
- Performance Measurement in Demand Planning Organizations
- Continuous Improvement in Forecasting Processes