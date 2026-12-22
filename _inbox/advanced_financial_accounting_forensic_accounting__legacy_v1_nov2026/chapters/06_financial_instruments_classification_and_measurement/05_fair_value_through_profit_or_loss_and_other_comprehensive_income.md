## Fair Value through Profit or Loss and Other Comprehensive Income


### Purpose and Scope

Under IFRS 9 *Financial Instruments*, every financial asset is measured at one of three bases: **amortised cost (AC)**, **fair value through other comprehensive income (FVOCI)**, or **fair value through profit or loss (FVTPL)**. This topic covers the two fair-value categories: what puts an instrument into each, how gains, losses, income and impairment are split between profit or loss (P&L) and other comprehensive income (OCI), how reclassification works, and how the classification can be abused.

The material is organised as follows:

- IFRS 9 mechanics, with a US GAAP comparison (ASC 320, ASC 321, ASC 326, ASC 825, ASC 820).
- Worked journal entries with reconciling figures.
- A forensic accounting perspective covering earnings-management levers, red flags, analytical tests and audit procedures.

Behavior described here may vary by reporting framework, jurisdiction, effective date of amendments and entity-specific facts. Verify against the standard version applicable to the reporting period.

**Key Points**

- IFRS 9 classification of debt assets depends on two tests: the **business model test** and the **contractual cash flow (SPPI) test**.
- FVTPL is the residual category. Anything not eligible for AC or FVOCI falls into it.
- FVOCI has two distinct sub-models with opposite recycling behavior: **debt** (recycled to P&L on derecognition) and **elected equity** (never recycled).
- Impairment (expected credit loss) applies to AC and FVOCI debt assets. It does **not** apply to FVTPL assets or FVOCI equity.
- Classification choices change where volatility appears, not the underlying economics. That makes them a recurring target for earnings management.

### Conceptual Foundations

The following concepts underpin everything in this topic.

| Concept | Concise definition |
| --- | --- |
| Fair value (IFRS 13 / ASC 820) | The price that would be received to sell an asset or paid to transfer a liability in an orderly transaction between market participants at the measurement date (an exit price). |
| Amortised cost | The amount at initial recognition, minus principal repayments, plus or minus cumulative amortisation (using the effective interest method) of any difference between initial amount and maturity amount, adjusted for any loss allowance. |
| Effective interest rate (EIR) | The rate that exactly discounts estimated future cash receipts over the expected life of the instrument to its gross carrying amount. |
| SPPI | "Solely payments of principal and interest on the principal amount outstanding." It is the contractual cash flow characteristics test. |
| Expected credit loss (ECL) | A probability-weighted estimate of credit losses, discounted at the EIR. |
| OCI | Items of income and expense that IFRS requires or permits to be recognised outside P&L. Some are later reclassified to P&L ("recycled") and some are not. |
| Reclassification adjustment | An amount moved from OCI to P&L in the current period that was recognised in OCI in the current or an earlier period. |

### Standards Landscape

| Dimension | IFRS 9 | US GAAP |
| --- | --- | --- |
| Debt asset classification basis | Business model plus SPPI contractual test | Management intent and ability: trading, available-for-sale (AFS), held-to-maturity (HTM) (ASC 320) |
| Equity investments (outside equity method and consolidation) | FVTPL by default; irrevocable FVOCI election for non-trading equity | Fair value through net income (FV-NI) (ASC 321); no FVOCI election. A measurement alternative (cost less impairment, adjusted for observable price changes) applies where fair value is not readily determinable |
| Debt at FV with OCI | FVOCI (hold to collect and sell) | AFS |
| Credit losses on FV-OCI/AFS debt | ECL model (stages) with the allowance in OCI | Allowance for credit losses on AFS (ASC 326-30), limited so that carrying amount does not fall below fair value |
| Recycling of OCI on sale | Yes for debt; no for elected equity | Yes for AFS debt |
| Fair value option | FVTPL designation to eliminate or reduce an accounting mismatch (IFRS 9 ¶4.1.5, 4.2.2) | Broader instrument-by-instrument election (ASC 825-10) |
| Own-credit changes on FVO liabilities | OCI (unless this creates or enlarges an accounting mismatch) | OCI (instrument-specific credit risk) |
| Fair value measurement | IFRS 13 | ASC 820 (substantively converged) |

Regulatory milestones:

- IFRS 9 has been effective since 1 January 2018.
- ASU 2016-01 (equity securities and FVO changes) and ASU 2016-13 (CECL) phased in under US GAAP from 2018 and 2020 onward.
- Amendments to IFRS 9 and IFRS 7 on the classification and measurement of financial instruments (issued 2024) take effect for annual periods beginning on or after 1 January 2026. They clarify SPPI assessment for features such as ESG-linked terms and non-recourse arrangements, and they add disclosures for equity instruments at FVOCI.
- IFRS 18 (effective for periods beginning on or after 1 January 2027) restructures the statement of profit or loss. It does not change what is measured at FVTPL or FVOCI, but it affects where FVTPL gains and losses are presented. Verify the transition provisions.

### Classification Decision Framework

#### Debt Instruments (Financial Assets)

Classification follows two sequential tests.

**Step 1: Business model test.** The business model reflects how groups of assets are managed to achieve a business objective. It is determined at a portfolio level, not instrument by instrument, and is a matter of fact observed through evidence:

| Business model | Objective | Resulting category (if SPPI passed) |
| --- | --- | --- |
| Hold to collect | Collect contractual cash flows | Amortised cost |
| Hold to collect and sell | Both collecting cash flows and selling are integral | FVOCI |
| Other (trading, fair value management, maximising cash flows through sales) | Realise fair value changes | FVTPL |

Evidence considered includes:

- How performance is reported to key management.
- The risks affecting the model and how they are managed.
- How managers are compensated.
- The frequency, volume and timing of past sales and the reasons for them.

Sales do not automatically contradict a hold-to-collect model. Sales that are infrequent or insignificant in value, sales close to maturity, and sales triggered by increased credit risk are generally consistent with it. IFRS 9 gives no numeric threshold for "infrequent" or "insignificant", so entities and auditors rely on judgment. Any quantitative heuristics used in practice are [Inference] and are not part of the standard.

**Step 2: SPPI test.** Contractual cash flows must be solely payments of principal and interest on the principal amount outstanding.

- *Principal* is the fair value at initial recognition (and changes with repayments).
- *Interest* compensates for the time value of money, credit risk, other basic lending risks (for example liquidity), costs, and a profit margin.

| Feature | Typical SPPI outcome |
| --- | --- |
| Plain vanilla fixed or floating rate loan | Passes |
| Prepayment at par plus accrued interest and reasonable compensation for early termination | Generally passes |
| Interest linked to an equity index or commodity price | Fails |
| Leverage (cash flows that are a multiple of an interest rate) | Fails |
| Conversion option into equity (holder's side) | Fails, so the whole asset is FVTPL |
| Non-recourse loans (cash flows limited to specified assets) | Requires look-through analysis of the underlying assets |
| Contractually linked instruments (tranches in securitisations) | Requires look-through and credit-quality analysis of the tranche and underlying pool |
| Time value of money element modified (for example reset frequency mismatched to the tenor) | Requires a benchmark cash flow comparison |
| Contingent features (for example ESG-linked coupon step) | Passes only if the change is not more than de minimis relative to basic lending risks (assess against the latest amendments) |

Hybrid contracts with a **financial asset host** are classified in their entirety; embedded derivatives are not separated. For financial liabilities and non-financial hosts, embedded derivatives are bifurcated if closely related criteria are not met.

```mermaid
flowchart TD
    A["Financial asset"] --> B{"Instrument type?"}
    B -- "Derivative or held for trading" --> FVTPL["FVTPL"]
    B -- "Equity not held for trading" --> C{"FVOCI election at initial recognition?"}
    C -- "Yes - irrevocable" --> EQ["FVOCI equity - no recycling"]
    C -- "No" --> FVTPL
    B -- "Debt instrument" --> D{"SPPI test passed?"}
    D -- "No" --> FVTPL
    D -- "Yes" --> E{"Business model?"}
    E -- "Hold to collect" --> AC["Amortised cost"]
    E -- "Hold to collect and sell" --> FVOCI["FVOCI debt - recycling"]
    E -- "Other or trading" --> FVTPL
    AC --> F{"Fair value option to remove accounting mismatch?"}
    FVOCI --> F
    F -- "Yes - irrevocable" --> FVTPL
    F -- "No" --> G["Classification final"]
```

#### Equity Instruments

Equity investments (other than subsidiaries, associates and joint ventures) fail SPPI by definition, so they are measured at FVTPL by default. For an equity instrument that is **not held for trading** and not contingent consideration in a business combination, the entity may make an **irrevocable election at initial recognition** to present subsequent fair value changes in OCI (IFRS 9 ¶5.7.5). The election is made instrument by instrument.

#### Derivatives

All derivatives are measured at FVTPL unless designated in an effective hedging relationship, where hedge accounting changes where gains and losses are presented. Hedge accounting is outside the scope here.

#### Financial Liabilities

Most financial liabilities are at amortised cost. FVTPL applies to:

- liabilities held for trading (including derivative liabilities and short positions);
- contingent consideration of an acquirer in a business combination;
- liabilities designated under the fair value option.

For liabilities designated at FVTPL, the portion of the fair value change attributable to the entity's **own credit risk** is presented in OCI, with the remainder in P&L. If presenting own-credit changes in OCI creates or enlarges an accounting mismatch in P&L, the entire change goes to P&L (IFRS 9 ¶5.7.7–5.7.8). The OCI amounts are never recycled to P&L, though the cumulative amount may be transferred within equity.

### Fair Value through Profit or Loss in Detail

#### Categories of FVTPL Assets

1. **Mandatory FVTPL:** held for trading; debt failing SPPI; debt held in an "other" business model; equity not elected for FVOCI; derivatives; contingent consideration receivable.
2. **Designated FVTPL (fair value option):** an asset that would otherwise be AC or FVOCI can be irrevocably designated at initial recognition if doing so eliminates or significantly reduces an accounting mismatch (a measurement or recognition inconsistency between related assets and liabilities).

#### Measurement and Presentation

- **Initial measurement:** fair value; **transaction costs are expensed immediately** in P&L.
- **Subsequent measurement:** fair value, with all changes in P&L.
- **Interest and dividends:** recognised in P&L under the applicable principle (for example the effective interest method for debt, or the dividend recognition criteria for equity). Some entities include these within the FVTPL line, and the choice of presentation should be applied consistently and disclosed.
- **Impairment:** none. A loss in fair value is already in P&L.
- **Day-one gain or loss:** recognised only if fair value is evidenced by a Level 1 quoted price or a valuation technique using only observable market data. Otherwise, the difference is deferred and recognised only to the extent it arises from a change in a factor market participants would consider (IFRS 9 ¶B5.1.2A).

### Fair Value through Other Comprehensive Income in Detail

#### FVOCI Debt Instruments

An asset is FVOCI if it passes SPPI and is held within a hold-to-collect-and-sell model. The accounting uses a "dual measurement" approach: the P&L result mirrors amortised cost, while the balance sheet carries fair value.

| Component | Treatment |
| --- | --- |
| Interest income | P&L, using the effective interest method on gross carrying amount (as if AC) |
| ECL impairment | P&L. The loss allowance is recognised in OCI and does **not** reduce the carrying amount on the balance sheet |
| Foreign exchange on monetary items | P&L (as if amortised cost) |
| All other fair value changes | OCI |
| Derecognition | Cumulative OCI gain or loss is **reclassified to P&L** |
| Transaction costs | Capitalised in the initial carrying amount |

The cumulative OCI balance at any date is:

$$\text{OCI}_{\text{cum}} = \text{Fair value} - \left(\text{Gross amortised cost} - \text{Loss allowance}\right)$$

Interest income each period (for assets that are not credit-impaired):

$$\text{Interest income}_t = \text{Gross carrying amount}_{t-1} \times \text{EIR}$$

#### FVOCI Equity Instruments

| Component | Treatment |
| --- | --- |
| Fair value changes (including foreign exchange) | OCI |
| Dividends | P&L when the right to payment is established, it is probable benefits will flow and the amount is measurable, **unless** the dividend clearly represents a recovery of part of the investment's cost (IFRS 9 ¶5.7.1A) |
| Impairment | None. No ECL and no impairment test through P&L |
| Derecognition | **No recycling.** The cumulative gain or loss may be transferred within equity (for example to retained earnings), but never to P&L |
| Transaction costs | Capitalised in the initial carrying amount (they therefore sit in the cumulative OCI result) |

**P&L versus OCI allocation (svg_diagram)**

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 750 370" width="750" height="370" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="750" height="370" fill="#ffffff" />
<text x="375" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">P&amp;L versus OCI allocation (svg_diagram)</text>
<rect x="20" y="45" width="170" height="40" fill="#37474f" />
<text x="105" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">Amortised cost</text>
<rect x="20" y="95" width="170" height="140" fill="#e3f2fd" stroke="#1565c0" />
<text x="30" y="113" font-size="12" font-weight="bold" fill="#0d47a1">Profit or loss</text>
<text x="30" y="135" font-size="11" fill="#111111">Interest (EIR)</text>
<text x="30" y="153" font-size="11" fill="#111111">ECL impairment</text>
<text x="30" y="171" font-size="11" fill="#111111">FX on monetary items</text>
<text x="30" y="189" font-size="11" fill="#111111">Gain/loss on derecognition</text>
<rect x="20" y="245" width="170" height="100" fill="#f5f5f5" stroke="#9e9e9e" />
<text x="30" y="263" font-size="12" font-weight="bold" fill="#424242">OCI</text>
<text x="30" y="285" font-size="11" fill="#111111">None</text>
<rect x="200" y="45" width="170" height="40" fill="#2e7d32" />
<text x="285" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">FVOCI debt</text>
<rect x="200" y="95" width="170" height="140" fill="#e3f2fd" stroke="#1565c0" />
<text x="210" y="113" font-size="12" font-weight="bold" fill="#0d47a1">Profit or loss</text>
<text x="210" y="135" font-size="11" fill="#111111">Interest (EIR)</text>
<text x="210" y="153" font-size="11" fill="#111111">ECL impairment</text>
<text x="210" y="171" font-size="11" fill="#111111">FX on monetary items</text>
<text x="210" y="189" font-size="11" fill="#111111">Recycled OCI on sale</text>
<rect x="200" y="245" width="170" height="100" fill="#e8f5e9" stroke="#2e7d32" />
<text x="210" y="263" font-size="12" font-weight="bold" fill="#1b5e20">OCI (recyclable)</text>
<text x="210" y="285" font-size="11" fill="#111111">Other fair value changes</text>
<text x="210" y="303" font-size="11" fill="#111111">Loss allowance (ECL)</text>
<rect x="380" y="45" width="170" height="40" fill="#ef6c00" />
<text x="465" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">FVOCI equity (elected)</text>
<rect x="380" y="95" width="170" height="140" fill="#e3f2fd" stroke="#1565c0" />
<text x="390" y="113" font-size="12" font-weight="bold" fill="#0d47a1">Profit or loss</text>
<text x="390" y="135" font-size="11" fill="#111111">Dividends only</text>
<text x="390" y="153" font-size="11" fill="#111111">(not return of cost)</text>
<rect x="380" y="245" width="170" height="100" fill="#fff3e0" stroke="#ef6c00" />
<text x="390" y="263" font-size="12" font-weight="bold" fill="#e65100">OCI (never recycled)</text>
<text x="390" y="285" font-size="11" fill="#111111">All fair value changes</text>
<text x="390" y="303" font-size="11" fill="#111111">No impairment, no recycling</text>
<rect x="560" y="45" width="170" height="40" fill="#6a1b9a" />
<text x="645" y="70" text-anchor="middle" font-size="13" font-weight="bold" fill="#ffffff">FVTPL</text>
<rect x="560" y="95" width="170" height="140" fill="#e3f2fd" stroke="#1565c0" />
<text x="570" y="113" font-size="12" font-weight="bold" fill="#0d47a1">Profit or loss</text>
<text x="570" y="135" font-size="11" fill="#111111">All fair value changes</text>
<text x="570" y="153" font-size="11" fill="#111111">Interest and dividends</text>
<text x="570" y="171" font-size="11" fill="#111111">Transaction costs expensed</text>
<rect x="560" y="245" width="170" height="100" fill="#f5f5f5" stroke="#9e9e9e" />
<text x="570" y="263" font-size="12" font-weight="bold" fill="#424242">OCI</text>
<text x="570" y="285" font-size="11" fill="#111111">None (exception: own credit</text>
<text x="570" y="303" font-size="11" fill="#111111">on FVO liabilities)</text>
</svg>

### Fair Value Hierarchy and Measurement Inputs

Fair value measurement under IFRS 13 and ASC 820 uses a three-level hierarchy that classifies the inputs to the valuation:

| Level | Inputs | Typical instruments | Forensic sensitivity |
| --- | --- | --- | --- |
| Level 1 | Unadjusted quoted prices in active markets for identical items | Listed equities, exchange-traded bonds | Low. Test for stale prices, blockage and active-market status |
| Level 2 | Observable inputs other than Level 1 (quoted prices for similar items, yield curves, credit spreads) | Corporate bonds, OTC swaps, FX forwards | Medium. Test the vendor and model, input observability, and consistency of the pricing source |
| Level 3 | Unobservable inputs (entity's own assumptions) | Private equity, illiquid structured notes, complex derivatives | High. Management judgment dominates and so does manipulation risk |

For recurring Level 3 measurements, disclosures include a reconciliation from opening to closing balances, quantitative information about significant unobservable inputs, and a narrative sensitivity analysis. For FVTPL Level 3 assets, the portion of unrealised gains or losses in P&L relating to assets still held at the reporting date is also disclosed.

### Impairment Interplay

FVOCI **debt** instruments are within the scope of the ECL model; FVTPL assets and FVOCI equity are not.

| Stage | Trigger | ECL horizon | Interest income basis |
| --- | --- | --- | --- |
| 1 | No significant increase in credit risk since initial recognition | 12-month ECL | Gross carrying amount |
| 2 | Significant increase in credit risk | Lifetime ECL | Gross carrying amount |
| 3 | Credit-impaired | Lifetime ECL | Net carrying amount (gross less allowance) |

A simplified one-period representation of ECL:

$$\text{ECL} = \sum_{t} \frac{PD_t \times LGD_t \times EAD_t}{(1 + EIR)^t}$$

where $PD$ is probability of default, $LGD$ is loss given default and $EAD$ is exposure at default.

### Worked Examples

**Example 1: FVOCI debt with ECL and sale**

An entity buys a five-year bond with a face value of $1,000,000 and a 5% annual coupon at par on 1 January Year 1, in a hold-to-collect-and-sell portfolio. EIR is 5%. At 31 December Year 1, fair value is $980,000 and the 12-month ECL is $4,000 (Stage 1). On 1 January Year 2, the bond is sold for $990,000.

| Date | Journal entry | Dr ($) | Cr ($) |
| --- | --- | --- | --- |
| 1 Jan Y1 | Investment in debt (FVOCI) | 1,000,000 |  |
|  | Cash |  | 1,000,000 |
| 31 Dec Y1 | Cash | 50,000 |  |
|  | Interest income (P&L) |  | 50,000 |
| 31 Dec Y1 | Impairment loss, ECL (P&L) | 4,000 |  |
|  | OCI: loss allowance |  | 4,000 |
| 31 Dec Y1 | OCI: fair value change | 20,000 |  |
|  | Investment in debt (FVOCI) |  | 20,000 |
| 1 Jan Y2 | Cash | 990,000 |  |
|  | Investment in debt (FVOCI) |  | 980,000 |
|  | Gain on derecognition (P&L) |  | 10,000 |
| 1 Jan Y2 | Loss reclassified from OCI (P&L) | 16,000 |  |
|  | OCI: cumulative reclassification |  | 16,000 |

**Output**

- Carrying amount at 31 Dec Y1: $980,000 (fair value).
- Cumulative OCI at 31 Dec Y1: debit of $16,000 (fair value loss of $20,000 less allowance credit of $4,000).
- Check: $980{,}000 - (1{,}000{,}000 - 4{,}000) = -16{,}000$.
- P&L Year 1: interest $50,000 less impairment $4,000 = $46,000 income.
- P&L at sale: gain $10,000 less reclassified loss $16,000 = net $6,000 loss.
- Reconciliation: lifetime P&L $40,000 equals cash received ($50,000 + $990,000) less cash paid ($1,000,000).

**Example 2: FVOCI equity election**

An entity buys 100,000 shares of an unlisted strategic holding for $10 per share plus $10,000 of transaction costs and elects FVOCI. At year-end, the price is $12.50. A dividend of $30,000 (clearly a distribution of profits) is received. In Year 2 the shares are sold at $14 each.

| Step | Entry | Dr ($) | Cr ($) |
| --- | --- | --- | --- |
| Purchase | Equity investment (FVOCI) | 1,010,000 |  |
|  | Cash |  | 1,010,000 |
| Year-end remeasurement | Equity investment (FVOCI) | 240,000 |  |
|  | OCI: fair value gain |  | 240,000 |
| Dividend | Cash | 30,000 |  |
|  | Dividend income (P&L) |  | 30,000 |
| Year 2 remeasurement | Equity investment (FVOCI) | 150,000 |  |
|  | OCI: fair value gain |  | 150,000 |
| Year 2 sale | Cash | 1,400,000 |  |
|  | Equity investment (FVOCI) |  | 1,400,000 |
| Optional transfer within equity | OCI reserve | 390,000 |  |
|  | Retained earnings |  | 390,000 |

**Output**

- Cumulative OCI gain = $1,400,000 − $1,010,000 = $390,000, and none of it ever reaches P&L.
- If the same shares had been FVTPL: P&L would include −$10,000 transaction costs + $250,000 + $150,000 = $390,000 (plus dividends). The economic total is identical, but the timing and the P&L versus OCI location differ. Under FVOCI, reported earnings never include the $390,000.

**Example 3: Held-for-trading FVTPL asset**

An entity buys 50,000 listed shares at $20 for trading, paying $5,000 in commissions. At period-end, the price is $18.

| Step | Entry | Dr ($) | Cr ($) |
| --- | --- | --- | --- |
| Purchase | Financial asset (FVTPL) | 1,000,000 |  |
|  | Transaction cost expense (P&L) | 5,000 |  |
|  | Cash |  | 1,005,000 |
| Period-end | Loss on FVTPL assets (P&L) | 100,000 |  |
|  | Financial asset (FVTPL) |  | 100,000 |

**Output:** P&L charge of $105,000 and carrying amount of $900,000.

**Example 4: Own-credit risk on a liability designated at FVTPL**

An entity issues a bond with a carrying amount of $10.0 million and designates it at FVTPL to remove an accounting mismatch. At period-end, fair value rises to $10.8 million. Of the $0.8 million increase, $0.5 million is attributable to deterioration in the entity's own credit risk and $0.3 million to benchmark interest rate movements.

| Entry | Dr ($ million) | Cr ($ million) |
| --- | --- | --- |
| Fair value loss (P&L) | 0.3 |  |
| OCI: own credit | 0.5 |  |
| Financial liability (FVTPL) |  | 0.8 |

This assumes the OCI presentation does not create or enlarge an accounting mismatch in P&L. If it does, the entire $0.8 million goes to P&L. The own-credit amount is never recycled to P&L.

### Reclassification

IFRS 9 requires reclassification of financial assets **only** when the entity changes its business model for managing them. Such changes are expected to be very infrequent and are driven by external or internal change significant to operations and demonstrable to external parties. Reclassification is applied **prospectively** from the reclassification date, which is the first day of the first reporting period following the change. Changes in intent for particular instruments, temporary disappearance of a market, and transfers between parts of the entity do not qualify. Financial liabilities and equity elected at FVOCI cannot be reclassified, and a designation under the fair value option cannot be revoked.

| From → To | Accounting at reclassification date |
| --- | --- |
| AC → FVTPL | Remeasure to fair value; difference recognised in P&L |
| AC → FVOCI | Remeasure to fair value; difference recognised in OCI; EIR and ECL measurement not adjusted |
| FVTPL → AC | Fair value at the reclassification date becomes the new gross carrying amount; EIR is recomputed from it |
| FVTPL → FVOCI | Continue at fair value; EIR is recomputed based on fair value at the reclassification date |
| FVOCI → AC | Fair value becomes the new carrying amount, but the cumulative OCI is removed against fair value, as if the asset had always been at amortised cost; EIR and ECL are not adjusted |
| FVOCI → FVTPL | Continue at fair value; cumulative OCI is reclassified to P&L as a reclassification adjustment |

### Presentation, Tax and Disclosure

- **Statement of comprehensive income:** OCI items are grouped into those that may be reclassified to P&L later (FVOCI debt, cash flow hedge reserve) and those that will not (FVOCI equity, own credit on FVO liabilities).
- **Deferred tax:** tax effects of items recognised in OCI are also recognised in OCI. A fair value gain on FVOCI equity that is never recycled still generates deferred tax through OCI. Whether the tax base differs from the carrying amount depends on the jurisdiction.
- **IFRS 7 disclosures:** carrying amounts by category; designations and reasons under the FVO; the equity investments elected at FVOCI, the reasons for the election and their fair values; dividends recognised from investments derecognised and still held; any gain or loss transferred within equity; the Level 3 reconciliation and sensitivity; reclassification disclosures including the change in business model and the effect on the financial statements.

### US GAAP Mechanics Compared

- **Trading debt and equity securities:** FV-NI. Under ASC 321, equity securities without readily determinable fair values may use the measurement alternative (cost, less impairment, adjusted for observable price changes in orderly transactions for the same or similar instrument).
- **AFS debt securities:** fair value on balance sheet, unrealised gains and losses in OCI, with credit-related losses recognised through an allowance (limited by the fair-value floor) and non-credit losses in OCI. Realised gains and losses are recycled to net income on sale.
- **HTM debt securities:** amortised cost with a CECL allowance.
- **Transfers:** governed by ASC 320-10-35; transfers between categories are recorded at fair value, and transfers to or from trading should be rare.
- **Intent-based tainting:** unlike the IFRS 9 business model approach, US GAAP HTM classification can be "tainted" by sales or transfers that contradict the stated intent and ability to hold to maturity.

### Forensic Accounting Perspective

Classification between FVTPL, FVOCI and AC determines where volatility appears. Management has incentives to smooth earnings, meet covenants, protect regulatory capital, or hit bonus and analyst targets, and these incentives create manipulation opportunities.

#### Manipulation Levers

| Lever | Mechanism | Standard-specific nuance |
| --- | --- | --- |
| Selective sale of FVOCI debt ("gains trading") | Sell appreciated bonds (gains recycled into P&L) and hold depreciated ones (losses stay in OCI) to manage earnings | Possible because FVOCI recycling happens only on derecognition |
| Business model documentation vs behavior | Declare "hold to collect" to avoid volatility, then sell frequently, or declare "collect and sell" to gain timing flexibility | Compare policy documents, committee minutes and compensation plans against actual disposal history |
| Equity FVOCI election | Elect OCI for investments expected to fall, so declines bypass P&L and no impairment is ever charged | Election is irrevocable and applies instrument by instrument; look for selective elections |
| Aggressive Level 3 inputs | Use optimistic discount rates, illiquidity discounts, or private comparable multiples | Day-one gain deferral limits recognition at inception but not later revaluation |
| ECL staging and overlays | Delay Stage 2 transfers, underweight downside scenarios, release overlays to meet targets | Affects P&L even for FVOCI debt, with an offsetting OCI entry |
| FVO designation | Use the fair value option selectively | Genuine accounting mismatch must exist at designation |
| Reclassification | Claim a change in business model to move assets (for example FVTPL to AC to avoid losses) | Prospective only; must be demonstrable and rare |
| Dividend classification | Recognise a return of capital as dividend income | Clearly a recovery of cost should be credited against the investment |
| Window dressing | Period-end purchases and sales with related parties or at off-market prices, then reversals | Compare transactions around reporting dates |

#### Red Flags

- Realised gains reclassified from OCI that consistently equal the gap between pre-managed earnings and a target.
- Level 3 assets growing faster than revenue or equity, with changing valuation techniques or unexplained input changes.
- Valuation inputs that are always favorable and sit at one end of the range disclosed.
- Persistent differences between carrying fair value and subsequent realised sale prices in one direction.
- Frequent sales from a portfolio labelled hold-to-collect.
- A pattern of FVOCI equity elections for investments with deteriorating fundamentals, with large unrealised losses hidden in OCI.
- Related-party counterparties, off-market trades near period end, or thinly traded securities with stable prices.
- Management or valuation specialists with bonuses tied to fair value gains.
- Weak controls over pricing sources and override of vendor prices.

#### Analytical Indicators (Illustrative Heuristics, Not Standards)

Realised-gain dependence:

$$RG\% = \frac{\text{Gains reclassified from OCI on disposal}}{\text{Profit before tax}}$$

Earnings-smoothing ratio:

$$SR = \frac{\sigma(\Delta \text{NI})}{\sigma(\Delta \text{Operating cash flow})}$$

Valuation back-test error:

$$BE = \frac{\text{Realised sale price} - \text{Prior carrying fair value}}{\text{Prior carrying fair value}}$$

Level 3 exposure:

$$L3 = \frac{\text{Level 3 assets}}{\text{Total equity}}$$

Portfolio yield reasonableness:

$$\text{Implied yield} = \frac{\text{Investment income}}{\text{Average carrying amount}}$$

Interpretation guidelines [Inference]: a persistent positive $RG\%$ in years when operating earnings are weak, a back-test error $BE$ that is consistently one-signed, and an implied yield that diverges from market yields for comparable credits all warrant further procedures. Threshold values depend on the industry and the portfolio, so they should be calibrated against peers.

#### Forensic and Audit Procedures

1. **Test classification evidence:** obtain business model assessments, investment policy statements, ALCO and treasury minutes, performance reports and compensation criteria. Compare them to actual sales history by portfolio.
2. **Test the SPPI assessment:** review contract terms (prepayment, extension, reset, leverage, contingent and ESG-linked features, non-recourse terms, tranching) for a sample of instruments, especially complex or bespoke ones.
3. **Independent fair value re-performance:** use independent pricing sources, valuation specialists, calibration to recent transactions, and sensitivity analysis on significant unobservable inputs.
4. **Subsequent events and back-testing:** compare reported fair values with subsequent actual sale prices and counterparty quotes.
5. **Analyse disposals:** map the timing of sales against earnings targets, bonus thresholds and covenant tests; review counterparties for related-party links.
6. **Review ECL models:** challenge staging triggers, scenario weights, overlays and consistency with observable credit metrics.
7. **Equity elections:** confirm that elections were documented at initial recognition and applied as designed, that transfers within equity are authorised and disclosed, and that dividend classification is appropriate.
8. **Journal entry testing:** target manual entries to OCI reserves, reclassification adjustments, and late entries near period end.
9. **Disclosure reconciliation:** reconcile the Level 3 roll-forward, OCI reserve movements and category totals to the ledger.

**Illustrative Scenario (Hypothetical)**

A bank classifies a government and corporate bond portfolio as FVOCI. Pre-managed profit before tax is $40 million against a $50 million target. The portfolio carries $30 million of unrealised gains on some bonds and $25 million of unrealised losses on others. Management sells enough appreciated bonds to realise $10 million, which is reclassified from OCI into P&L, and the target is met. The bonds with losses are retained. A forensic analyst would flag that realised gains exactly bridge the target gap, that the retained portfolio carries unrealised losses, that sales timing clusters in the final weeks of the period, and that the loss-making bonds are not tested for credit deterioration. All this should prompt a review of the business model evidence and the ECL staging.

### Common Pitfalls

- Treating the FVOCI loss allowance as a reduction of the carrying amount. The carrying amount stays at fair value, and the allowance is a component of OCI.
- Recycling elected-equity OCI to P&L on sale. Not permitted under IFRS 9.
- Recognising impairment on FVOCI equity. No impairment applies.
- Expensing transaction costs for FVOCI assets. They are capitalised, unlike FVTPL.
- Applying the equity FVOCI election to instruments held for trading.
- Assuming a single sale invalidates a hold-to-collect model. Frequency, size, timing and reasons all matter.
- Classifying hybrid financial assets by bifurcating the embedded derivative. For financial asset hosts the whole instrument is assessed.
- Confusing US GAAP's AFS category with IFRS 9 FVOCI. The tests, equity treatment and impairment mechanics differ.
- Overlooking that interest income and ECL on FVOCI debt are measured as for AC.

**Conclusion**

FVTPL and FVOCI define the two fair-value-based measurement categories under IFRS 9. FVTPL places all fair value changes in P&L and requires no impairment. FVOCI debt reports amortised-cost-style P&L while carrying fair value, with the remainder in recyclable OCI. FVOCI equity places all fair value changes in permanently non-recycled OCI, and only dividends reach P&L. The classification determines earnings volatility, regulatory metrics and the profile of disclosures. It also creates predictable manipulation incentives that forensic accountants test through business model evidence, Level 3 valuation back-testing, disposal pattern analysis and ECL scrutiny.

**Related Topics**

- Amortised cost and the effective interest method, including credit-impaired assets and modifications
- IFRS 9 expected credit loss model: staging, significant increase in credit risk, forward-looking scenarios
- IFRS 13 / ASC 820 fair value measurement, valuation techniques and Level 3 governance
- Hedge accounting: fair value, cash flow and net investment hedges
- Embedded derivatives and compound financial instruments
- Derecognition of financial assets and transfers with continuing involvement
- Insurance and bank-specific classification interactions (IFRS 17, regulatory capital filters)
- Earnings management detection models and accrual analysis
- Forensic valuation of illiquid and Level 3 instruments
- Disclosure analysis under IFRS 7 and ASC 825