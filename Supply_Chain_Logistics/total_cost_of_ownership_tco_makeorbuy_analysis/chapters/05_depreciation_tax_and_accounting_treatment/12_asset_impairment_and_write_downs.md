## Asset Impairment and Write Downs

### Overview

Asset impairment occurs when a capital asset's carrying (book) value on the balance sheet exceeds its recoverable value, requiring a write-down to reflect the diminished economic benefit the asset is expected to provide. For Make-or-Buy analysis, impairment risk represents an asymmetric downside specific to the Make (capital asset) option — a Buy option structured as a service arrangement carries no equivalent balance sheet asset subject to impairment testing, making impairment risk an important qualitative and quantitative consideration when evaluating a capital-intensive Make investment.

**Key Points**

- Impairment is triggered when an asset's carrying value exceeds its recoverable amount, typically assessed via a comparison against future cash flows the asset is expected to generate or its fair value.
- Impairment testing and write-downs are a financial reporting mechanism, but the underlying economic reality they reflect — an asset generating less value than originally expected — has genuine implications for the after-the-fact accuracy of the original Make-or-Buy NPV analysis.
- Because a Buy option (structured as a pure service arrangement) typically has no capitalized asset subject to impairment, this risk is asymmetric between Make and Buy alternatives and should be considered when assessing the relative risk profile of a capital-intensive Make investment (see Discount Rate Selection for how risk asymmetry should inform discount rate choice).

### Impairment Indicators (Triggering Events)

Common indicators that an impairment review is warranted include:

1. **Significant decline in the asset's market value** beyond what would be expected from normal use and passage of time.
2. **Adverse changes in the technological, market, economic, or legal environment** affecting the business the asset supports.
3. **Obsolescence or physical damage** to the asset.
4. **Internal evidence of worse-than-expected economic performance**, such as the asset generating lower cash flows than originally forecast.
5. **A decision to discontinue or significantly restructure the operation** the asset supports (directly relevant to a Make investment whose underlying business case has weakened or been superseded).

**Key Points**

- Indicator 5 is particularly relevant to Make-or-Buy analysis: if a firm's original Make decision is later revisited and a switch to Buy (or discontinuation) is contemplated, the abandoned or underutilized Make asset may itself trigger an impairment review and write-down — a direct, quantifiable financial consequence of an unsuccessful or superseded Make decision.
- Impairment indicators should be reviewed at least annually (or more frequently if a triggering event is identified), consistent with the requirements of the applicable accounting framework governing the reporting entity.

### Impairment Testing: General Methodology

While specific mechanics vary by accounting framework (e.g., U.S. GAAP vs. IFRS), the general impairment testing process typically involves:

$$Carrying\ Value > Recoverable\ Amount \Rightarrow Impairment\ Loss = Carrying\ Value - Recoverable\ Amount$$

Where recoverable amount is generally determined as the higher of:

- **Fair value less costs to sell**, or
- **Value in use** — the present value of future cash flows expected from continued use of the asset

```mermaid
flowchart TD
    A[Impairment indicator
identified] --> B[Estimate recoverable amount:
higher of fair value less
costs to sell, or value in use]
    B --> C[Compare recoverable amount
to asset's current
carrying book value]
    C --> D{Carrying value exceeds
recoverable amount?}
    D -- No --> E[No impairment;
no write-down required]
    D -- Yes --> F[Recognize impairment loss =
carrying value minus
recoverable amount]
    F --> G[Write down asset to
recoverable amount on
balance sheet]
    G --> H[Recognize impairment loss
in income statement]
```

**Key Points**

- "Value in use" calculations require discounting the asset's expected future cash flows — this is conceptually similar to the NPV techniques covered in Net Present Value, applied specifically to assess whether the originally capitalized asset value remains supportable by expected future economics.
- Under U.S. GAAP, long-lived asset impairment testing for held-and-used assets is traditionally a two-step process (a recoverability test comparing carrying value to undiscounted future cash flows, followed by measurement of the loss using fair value, if the recoverability test fails), differing procedurally from IFRS's more direct comparison against the higher of fair value less costs to sell or value in use. [Unverified — specific impairment testing methodology, including any recent standard updates, should be confirmed against the current applicable accounting framework (U.S. GAAP ASC 360, IFRS IAS 36, or other relevant jurisdiction-specific standard).]

### Impairment's Relationship to the Original Make-or-Buy Analysis

Impairment represents, in effect, a **retrospective correction** to the original capitalized asset value when actual outcomes diverge unfavorably from the original Make investment's projected economics.

**Key Points**

- A large impairment on a Make investment's assets is a strong signal that the original NPV/TCO forecast underlying the Make decision was overly optimistic — either the projected cash flows, the useful life assumption, or the terminal/salvage value estimate proved inaccurate — and can serve as valuable feedback for calibrating future Make-or-Buy forecasting rigor.
- Because impairment is inherently backward-looking (a recognition that value has already been lost), it should not be confused with a *forward-looking* input to a Make-or-Buy decision — the correct forward-looking treatment of downside risk is through sensitivity analysis, scenario planning, and appropriately risk-adjusted discount rates applied *before* the investment is made (see Discount Rate Selection and Weighted Average Cost of Capital and Hurdle Rates).

### Worked Example — Impairment Following an Underperforming Make Investment

**Original Make investment:** $1,000,000 equipment, straight-line depreciated over 10 years ($100,000/year), originally justified based on projected annual cost savings of $180,000/year.

**Three years later:** Due to an unforeseen shift in the underlying business need (e.g., reduced volume, a superior competing technology emerging, or the anticipated cost savings failing to materialize), the asset's expected future cash flows have been revised downward to $70,000/year for the remaining 7 years, with no material change to its physical condition.

**Step 1 — Current carrying value** (after 3 years of $100,000/year depreciation):

$$Carrying\ Value = 1{,}000{,}000 - (3 \times 100{,}000) = \$700{,}000$$

**Step 2 — Value in use** (present value of revised future cash flows, undiscounted recoverability test simplified for illustration, discount rate 8%):

$$Value\ in\ Use = \sum_{t=1}^{7} \frac{70{,}000}{(1.08)^t} = 70{,}000 \times 5.2064 = \$364{,}448$$

**Step 3 — Impairment loss:**

$$Impairment\ Loss = 700{,}000 - 364{,}448 = \$335{,}552$$

**Output**

The asset must be written down by approximately **$335,552**, reducing its carrying value from $700,000 to $364,448, and this loss is recognized in the income statement in the period the impairment is identified.

**Key Points**

- This example illustrates how a Make investment that appeared reasonable at the outset can require a substantial subsequent write-down if actual or revised expected cash flows fall meaningfully short of original projections — a risk that has no direct analog for a Buy option with no capitalized asset.
- This impairment risk is a legitimate factor supporting a higher risk-adjusted discount rate or explicit downside scenario weighting for capital-intensive Make investments with significant forecast uncertainty, consistent with the risk-differentiated discount rate approach discussed in Discount Rate Selection.

### Impairment Risk as a Make-or-Buy Decision Factor

| Consideration | Make (Capital Asset) | Buy (Service Arrangement) |
| --- | --- | --- |
| Exposure to impairment risk | Yes — capitalized asset subject to periodic testing | Generally none (no capitalized asset, assuming a traditional non-lease service arrangement) |
| Downside if underlying business case weakens | Potential write-down, income statement charge | Simply reduce or exit the service contract, subject to contract terms |
| Exit flexibility | Often lower — sunk capital cost, potential disposal costs, possible impairment recognition | Often higher — service contracts frequently include shorter terms or renewal/termination provisions |
| Effect of technology obsolescence | Direct impairment risk if asset becomes technologically obsolete before end of useful life | Vendor bears technology refresh risk (potentially reflected in ongoing pricing) |

**Key Points**

- This asymmetry in downside exposure and exit flexibility is a legitimate qualitative factor supporting the use of a risk-adjusted (rather than risk-free or firm-average) discount rate for Make options in industries or technology categories with meaningful obsolescence or demand-volatility risk.
- Conversely, Buy options may embed compensation for the vendor bearing this same risk (reflected in higher recurring pricing), meaning the qualitative flexibility advantage of Buy is not necessarily "free" — it may already be priced into the vendor's fee structure.

### Common Pitfalls

- **Treating impairment risk as irrelevant to the original Make-or-Buy decision** because it is a "future accounting event," when it reflects a genuine economic risk (the possibility that actual outcomes will fall short of projections) that should inform ex-ante risk assessment and discount rate selection.
- **Confusing impairment (a backward-looking recognition of value already lost) with forward-looking risk adjustment** (which should be handled via discount rate selection, sensitivity analysis, and scenario planning before the investment decision, not through impairment accounting after the fact).
- **Ignoring the asymmetric exposure to impairment risk** between capital-intensive Make options and service-based Buy options when assessing relative decision risk.
- **Assuming impairment testing methodology is identical across accounting frameworks**, when U.S. GAAP and IFRS (and other jurisdiction-specific frameworks) differ in specific testing mechanics and thresholds.
- **Failing to use realized impairments as calibration feedback** for improving the rigor of future Make-or-Buy forecasting assumptions.

### Conclusion

Asset impairment represents a distinctive downside risk specific to capital-intensive Make options, reflecting the accounting consequence of an asset's actual or revised expected economics falling short of the value originally capitalized on the balance sheet. While impairment itself is a backward-looking financial reporting mechanism rather than a direct input to the original Make-or-Buy NPV calculation, the underlying risk it represents — that a Make investment's projected cash flows may not materialize as forecast — is a legitimate consideration supporting appropriately risk-adjusted discount rates, sensitivity analysis, and realistic downside scenario planning at the time the original Make-or-Buy decision is made.

**Related Topics**

- Discount Rate Selection for Cash Flows of Differing Risk
- Net Present Value (NPV) as Primary Decision Criterion
- Analysis Horizon and Terminal Value
- Salvage Value and Residual Value
- Sensitivity Analysis and Scenario Planning
- Effects on Balance Sheet, EBITDA, and Financial Ratios
- Weighted Average Cost of Capital and Hurdle Rates