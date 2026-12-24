## Currency and Exchange Rate Effects

### Overview

Currency and exchange rate effects arise whenever a Make-or-Buy or TCO analysis involves cash flows denominated in more than one currency — a common situation when comparing a domestic in-house ("Make") option against an offshore or foreign vendor ("Buy") option, or when a domestic Make option itself relies on imported components, licenses, or offshore labor. Failing to properly model currency risk and translation mechanics can materially distort the true comparative cost of alternatives.

**Key Points**

- Cross-currency comparisons require converting all cash flows to a single reporting currency using consistent, defensible exchange rate assumptions before discounting.
- Exchange rate volatility introduces a distinct risk dimension that domestic-only comparisons do not face, and this risk should be explicitly modeled or at minimum disclosed as a sensitivity factor.
- The choice between hedged and unhedged cash flow treatment materially affects both the expected cost and the risk profile of a foreign-currency-denominated option.

### Forward Rate Estimation via Interest Rate Parity

When explicit forward contracts or hedges are not in place, expected future exchange rates can be estimated using **Covered Interest Rate Parity (CIRP)**, which links the forward exchange rate to the interest rate differential between two currencies:

$$F = S \times \frac{(1 + r_{domestic})^t}{(1 + r_{foreign})^t}$$

Where:

- $F$ = forward exchange rate (domestic currency per unit of foreign currency)
- $S$ = current spot exchange rate
- $r_{domestic}$ = domestic risk-free (or relevant) interest rate
- $r_{foreign}$ = foreign risk-free (or relevant) interest rate
- $t$ = time to the future cash flow

**Key Points**

- Interest rate parity reflects that currencies with higher interest rates tend to be expected to depreciate relative to lower-interest-rate currencies, in a no-arbitrage equilibrium.
- This formula provides a market-implied, defensible forward rate estimate for cash flow conversion when no actual forward contract exists — it is a modeling convention, not a guarantee of the actual future spot rate. [Inference — actual realized exchange rates frequently deviate from interest-rate-parity-implied forwards due to risk premiums, capital flow dynamics, and market frictions not captured by the simple parity relationship.]

### Worked Example — Cross-Currency Buy Option Conversion

A domestic firm (reporting in USD) is evaluating a Buy option: an offshore vendor contract priced at €300,000/year for 3 years.

Assume:

- Current spot rate $S$ = 1.08 USD/EUR
- USD interest rate $r_{domestic}$ = 5%
- EUR interest rate $r_{foreign}$ = 3%

**Step 1 — Estimate forward rates via interest rate parity:**

$$F_1 = 1.08 \times \frac{1.05}{1.03} = 1.08 \times 1.0194 = 1.1010\ USD/EUR$$



$$F_2 = 1.08 \times \left(\frac{1.05}{1.03}\right)^2 = 1.08 \times 1.0392 = 1.1223\ USD/EUR$$



$$F_3 = 1.08 \times \left(\frac{1.05}{1.03}\right)^3 = 1.08 \times 1.0594 = 1.1442\ USD/EUR$$

**Step 2 — Convert EUR contract cash flows to USD:**

| Year | EUR Cost | Forward Rate | USD Cost |
| --- | --- | --- | --- |
| 1 | €300,000 | 1.1010 | $330,300 |
| 2 | €300,000 | 1.1223 | $336,690 |
| 3 | €300,000 | 1.1442 | $343,260 |

**Step 3 — Discount USD-denominated cash flows at the USD (domestic) discount rate**, e.g., $r = 8\%$:

$$PV = \frac{330{,}300}{1.08} + \frac{336{,}690}{1.08^2} + \frac{343{,}260}{1.08^3} = 305{,}833 + 288{,}658 + 272{,}490 = \$866{,}981$$

**Output**

The forward-rate-adjusted present value of the offshore vendor contract is approximately **$866,981**, reflecting the interest rate parity's implication that the EUR is expected to appreciate against the USD given EUR's lower interest rate — this materially increases the USD cost of the contract compared to a naive conversion using only today's spot rate ($300,000 \times 3$ years $\times 1.08 = \$972,000$ undiscounted, or a discounted-at-spot figure that would understate the true expected USD cost).

**Key Points**

- Converting at the current spot rate throughout the projection period, without adjusting for interest rate parity or explicit hedging, implicitly assumes the exchange rate will not change — an assumption that is rarely realistic over multi-year horizons and should be flagged if used as a simplification.
- Once converted to a single currency using appropriate forward/expected rates, the standard NPV, EAC, and other TCO tools apply normally.

### Hedged vs. Unhedged Treatment

```mermaid
flowchart TD
    A[Foreign-currency cash flow
identified in Make or Buy option] --> B{Is currency exposure
hedged?}
    B -- Yes, forward/futures contract --> C[Use contracted forward rate
for conversion - eliminates
exchange rate uncertainty]
    B -- Yes, natural hedge --> D[Offset with matching foreign-
currency revenue or cost elsewhere
in the business]
    B -- No, unhedged --> E[Estimate forward rate via
interest rate parity or
forecast, then sensitize]
    E --> F[Run scenario analysis:
strong/base/weak currency cases]
    C --> G[Proceed with standard
NPV/EAC comparison]
    D --> G
    F --> G
```

**Key Points**

- A **hedged** position (via forward contracts, currency swaps, or options) locks in a known exchange rate, converting currency risk into a fixed, budgetable cost — appropriate when currency risk tolerance is low or contract terms are large relative to firm size.
- A **natural hedge** occurs when the firm has offsetting foreign-currency cash flows elsewhere in its operations (e.g., foreign-currency revenue that offsets a foreign-currency vendor cost), reducing net currency exposure without requiring a financial hedging instrument.
- An **unhedged** position leaves the firm exposed to exchange rate movements, requiring either a best-estimate forward rate assumption (with sensitivity disclosure) or explicit scenario modeling across a range of plausible future exchange rates.

### Translation vs. Transaction Risk

| Risk Type | Description | Relevance to Make-or-Buy |
| --- | --- | --- |
| Transaction risk | Risk that the exchange rate moves between contract signing and cash settlement of a specific payment | Directly affects the actual USD (or reporting currency) cost of each foreign-currency payment under a Buy contract |
| Translation risk | Risk arising from consolidating foreign-currency-denominated assets/liabilities or subsidiary financials into the reporting currency for accounting purposes | More relevant to overall corporate financial reporting than to a specific Make-or-Buy cash flow comparison, but relevant if the Make option involves a foreign subsidiary |
| Economic risk | Longer-term risk that exchange rate shifts affect competitive position, sourcing costs, or the broader economics of "Make" (e.g., offshore-sourced components) vs. "Buy" | Relevant when a Make option's cost structure has embedded currency exposure (e.g., imported raw materials, offshore contractors) |

**Key Points**

- Most Make-or-Buy currency analysis is primarily concerned with **transaction risk** — the actual cash cost of each payment as the exchange rate evolves — rather than accounting translation risk.
- A domestic "Make" option that relies on imported components or offshore-sourced labor is not automatically currency-risk-free simply because the option is labeled "Make" — its underlying cost structure must be examined for embedded foreign-currency exposure.

### Sensitivity and Scenario Analysis for Currency Risk

Because exchange rate forecasts carry meaningful uncertainty even when grounded in interest rate parity, best practice requires testing the Make-or-Buy decision's robustness across a range of exchange rate scenarios rather than relying on a single point forecast.

**Key Points**

- A simple three-scenario approach (e.g., spot rate held flat, interest-rate-parity-implied forward, and a stress scenario reflecting historical volatility bands) provides decision-makers with a defensible range rather than false precision from a single number.
- If the currency-driven cost swing under stress scenarios is large enough to reverse the Make-or-Buy ranking, this should be explicitly flagged as a key decision risk, potentially warranting a hedging recommendation as part of the analysis output.

### Common Pitfalls

- **Converting all future foreign-currency cash flows at today's spot rate** without adjustment, implicitly and unrealistically assuming no exchange rate movement over the analysis horizon.
- **Ignoring embedded currency exposure in a "domestic" Make option** that relies on imported inputs or offshore-sourced labor/components.
- **Failing to distinguish hedged and unhedged exposure**, presenting an unhedged forecast with the same certainty as a contractually locked-in hedged rate.
- **Applying the domestic discount rate to foreign-currency cash flows before conversion**, rather than first converting to the reporting currency and then applying the domestic rate consistently.
- **Not sensitizing the Make-or-Buy decision to exchange rate scenarios**, when currency movements could plausibly be large enough to alter the recommended option.

### Conclusion

Currency and exchange rate effects introduce a distinct layer of complexity and risk into Make-or-Buy analysis whenever cross-border cash flows are involved, requiring careful conversion to a single reporting currency using defensible forward-rate or hedged-rate assumptions before standard NPV/EAC techniques can be applied. Both the "Buy" option's foreign vendor exposure and any embedded foreign-currency dependencies within an apparently domestic "Make" option should be explicitly identified, converted consistently, and stress-tested against a plausible range of exchange rate scenarios before finalizing a recommendation.

**Related Topics**

- Discount Rate Selection for Cash Flows of Differing Risk
- Net Present Value (NPV) as Primary Decision Criterion
- Interest Rate Parity and Forward Rate Estimation
- Hedging Strategies: Forwards, Futures, and Options
- Sensitivity Analysis and Scenario Planning
- Offshore Outsourcing Risk Factors in Make-or-Buy Decisions
- Real vs Nominal Cash Flows