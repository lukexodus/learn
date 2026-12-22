## Business Model Assessment and SPPI Test


### Purpose and Framework

IFRS 9 *Financial Instruments* classifies a financial asset on initial recognition into one of three measurement categories: **amortised cost (AC)**, **fair value through other comprehensive income (FVOCI)** or **fair value through profit or loss (FVTPL)**. For debt-type assets, classification rests on two cumulative assessments (IFRS 9.4.1.1):

1. **The business model test:** the entity's business model for managing the financial assets (how cash flows are generated).
2. **The contractual cash flow characteristics test, known as the SPPI test:** whether the contractual terms give rise, on specified dates, to cash flows that are *solely payments of principal and interest on the principal amount outstanding*.

| Category | Business model condition | Contractual cash flow condition | Reference |
| --- | --- | --- | --- |
| **Amortised cost** | Held to **collect** contractual cash flows | SPPI met | IFRS 9.4.1.2 |
| **FVOCI (debt)** | Held to **collect and sell** | SPPI met | IFRS 9.4.1.2A |
| **FVTPL** | Any other business model (for example, trading or fair value managed) | Any outcome, or SPPI not met | IFRS 9.4.1.4 |

Related classification points:

- **Equity instruments** cannot meet SPPI. They are measured at FVTPL unless the entity makes an irrevocable election at initial recognition to present subsequent fair value changes in OCI. The election is available only for equity investments not held for trading and not contingent consideration in a business combination (IFRS 9.5.7.5).
- **Derivatives** are always FVTPL unless designated as hedging instruments.
- **Hybrid contracts with a financial asset host** are classified in their entirety. Embedded derivatives are not separated, so the SPPI test is applied to the whole instrument (IFRS 9.4.3.2).
- The **fair value option** (IFRS 9.4.1.5) lets an entity irrevocably designate an asset at FVTPL at initial recognition if doing so eliminates or significantly reduces an accounting mismatch.

**Key Points**

- Both tests must be passed for AC or FVOCI. Failing either one results in FVTPL.
- The business model test is applied at **portfolio level**. The SPPI test is applied at **instrument level**.
- "Business model" is not a defined term in IFRS 9. It is determined by the facts and the judgment of key management personnel (as defined in IAS 24).
- Paragraph references below follow IFRS 9 numbering before the May 2024 amendments unless stated. Those amendments added and revised Application Guidance paragraphs, so verify references against the version effective for your reporting period and any local endorsement. Application to specific contracts may vary with facts and jurisdiction.

### Classification Decision Flow

```mermaid
flowchart TD
    A["Financial asset at initial recognition"] --> B{"Equity instrument or derivative?"}
    B -- "Yes" --> C["FVTPL (equity: irrevocable FVOCI election if not held for trading)"]
    B -- "No" --> D{"Contractual cash flows SPPI on specified dates? Assess the whole instrument"}
    D -- "No" --> E["FVTPL"]
    D -- "Yes" --> F{"Business model objective for the portfolio?"}
    F -- "Hold to collect" --> G{"Fair value option elected to remove accounting mismatch?"}
    F -- "Collect and sell" --> H{"Fair value option elected to remove accounting mismatch?"}
    F -- "Other: trading, fair value managed, sale-driven" --> E
    G -- "Yes" --> E
    G -- "No" --> I["Amortised cost"]
    H -- "Yes" --> E
    H -- "No" --> J["FVOCI (debt): fair value in OCI, interest and ECL in profit or loss"]
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340" width="100%" role="img" aria-label="Classification outcome matrix by business model and SPPI result (svg_diagram)">
<title>Classification Outcome Matrix: Business Model by SPPI Result (svg_diagram)</title>
<rect x="0" y="0" width="700" height="340" fill="#ffffff" />
<text x="350" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Classification Outcome Matrix (svg_diagram)</text>
<rect x="200" y="45" width="230" height="40" fill="#e8f5e9" stroke="#2e7d32" stroke-width="1.5" />
<text x="315" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">SPPI met</text>
<rect x="440" y="45" width="230" height="40" fill="#ffebee" stroke="#c62828" stroke-width="1.5" />
<text x="555" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#b71c1c">SPPI not met</text>
<rect x="20" y="95" width="170" height="60" fill="#f5f5f5" stroke="#616161" stroke-width="1.5" />
<text x="105" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hold to collect</text>
<rect x="200" y="95" width="230" height="60" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<text x="315" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Amortised cost</text>
<rect x="440" y="95" width="230" height="60" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="555" y="130" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FVTPL</text>
<rect x="20" y="165" width="170" height="60" fill="#f5f5f5" stroke="#616161" stroke-width="1.5" />
<text x="105" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Hold to collect</text>
<text x="105" y="208" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">and sell</text>
<rect x="200" y="165" width="230" height="60" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="315" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FVOCI (debt)</text>
<rect x="440" y="165" width="230" height="60" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="555" y="200" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FVTPL</text>
<rect x="20" y="235" width="170" height="60" fill="#f5f5f5" stroke="#616161" stroke-width="1.5" />
<text x="105" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Other: trading, fair</text>
<text x="105" y="278" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">value managed</text>
<rect x="200" y="235" width="230" height="60" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="315" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FVTPL</text>
<rect x="440" y="235" width="230" height="60" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="555" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">FVTPL</text>
<rect x="20" y="305" width="650" height="28" rx="6" fill="#fff8e1" stroke="#f9a825" stroke-width="1.5" />
<text x="345" y="324" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">The fair value option (IFRS 9.4.1.5) can override AC or FVOCI to remove an accounting mismatch</text>
</svg>

### The Business Model Assessment

#### Level of Assessment and Who Decides

- The business model is determined at a level that reflects **how groups of financial assets are managed together** to achieve a particular business objective (IFRS 9.B4.1.2). It does not depend on management's intention for an individual instrument, so it is not an instrument-by-instrument approach.
- A single entity may have **more than one business model**. A bank, for example, may hold a banking book (collect), a liquidity portfolio (collect and sell) and a trading book (other). Classification need not be determined at the reporting-entity level.
- The assessment reflects the business model **as determined by key management personnel** (IFRS 9.B4.1.1).
- The assessment is **a matter of fact, not an assertion**. It is typically observable through the activities the entity undertakes to achieve the business model's objective (IFRS 9.B4.1.2B).
- The assessment is based on scenarios the entity **reasonably expects to occur**. "Worst case" or "stress case" scenarios are ignored. If sales would occur only in an unexpected stress scenario, they do not affect the assessment (IFRS 9.B4.1.2A).

#### Evidence to Consider (IFRS 9.B4.1.2B)

No single factor is determinative. The entity considers all relevant evidence available at the assessment date, including:

| Evidence category | Examples |
| --- | --- |
| **Performance evaluation and reporting** | How portfolio performance is reported to key management personnel: by contractual yield and credit losses, or by fair value and trading profit |
| **Risks and their management** | Whether risk limits are expressed as credit exposure and ECL, or as value-at-risk and fair value sensitivity |
| **Manager compensation** | Bonuses based on contractual cash flows collected and credit quality, or on fair value gains and realised trading profit |
| **Sales activity** | Frequency, volume and timing of sales in prior periods, reasons for those sales, and expectations of future sales |
| **Stated objectives and governance** | Board-approved investment policy, treasury mandates, ALCO minutes, portfolio-level limits |

**Information about sales is evidence, not a rule.** Sales do not determine the business model in themselves and are not considered in isolation. They provide evidence of how the stated objective is achieved and how cash flows are realised (IFRS 9.B4.1.2C).

#### Hindsight and Changes in Realised Outcomes

- If cash flows are realised differently from expectations at the assessment date (for example, more or fewer sales than expected), this is **not a prior-period error** and does **not** change the classification of the assets already held in that business model, provided the entity considered all relevant information available when it made the assessment.
- When assessing the business model for **newly originated or purchased** assets, the entity must consider how cash flows were realised in the past, together with all other relevant information (IFRS 9.B4.1.2A).

#### Business Model 1: Hold to Collect Contractual Cash Flows

The objective is to manage assets to collect contractual payments over their life. The entity need not hold every instrument to maturity (IFRS 9.B4.1.3).

| Type of sale | Treatment under IFRS 9.B4.1.3A–B4.1.3B |
| --- | --- |
| **Sales due to increased credit risk** | Not inconsistent with the model, **irrespective of frequency or value**, because credit quality is relevant to the ability to collect |
| **Infrequent sales** (even if significant in value) | May be consistent with the model |
| **Insignificant sales** in value, individually and in aggregate (even if frequent) | May be consistent with the model |
| **Sales close to maturity** where proceeds approximate the remaining contractual cash flows | May be consistent with the model |
| **Other sales** that are more than infrequent and more than insignificant | The entity must assess whether and how they are consistent with an objective of collecting cash flows. Whether a third party imposed the sale or the entity chose it is **not relevant** |
| **Increased frequency or value in a period** | Not necessarily inconsistent, if the entity can explain the reasons and demonstrate that they do not reflect a change in business model |

IFRS 9 sets **no quantitative threshold** for "infrequent" or "insignificant". Entities often set internal monitoring thresholds as a control. These are policy tools, not IFRS bright lines.

**Example**

A bank's commercial loan portfolio has an average gross carrying amount of CU 400,000,000 during the year. Sales during the year:

| Sale reason | Amount (CU) | Counted in monitoring ratio? |
| --- | --- | --- |
| Loans sold after documented credit deterioration | 14,000,000 | No (IFRS 9.B4.1.3A) |
| Loans sold within weeks of maturity at approximately remaining cash flows | 6,000,000 | No (IFRS 9.B4.1.3B) |
| Sales to reduce single-name concentration limit | 10,000,000 | Yes |
| Sales to fund an unexpected liquidity need | 4,000,000 | Yes |

The monitoring ratio, where $S_{\text{counted}}$ is the sales not attributable to credit deterioration or made near maturity and $\overline{GCA}$ is the average gross carrying amount, is:

$$\text{Sales ratio} = \frac{S_{\text{counted}}}{\overline{GCA}}$$

**Output**

$$\text{Sales ratio} = \frac{10{,}000{,}000 + 4{,}000{,}000}{400{,}000{,}000} = 3.5\%$$

If the prior four-year average ratio was about 3.0%, the 3.5% result is unlikely to indicate a change of model by itself. The reasons for the concentration and liquidity sales should still be documented and the explanation retained. This remains a judgment, not a mechanical threshold test.

#### Business Model 2: Hold to Collect and Sell

Both collecting contractual cash flows and selling assets are **integral** to achieving the objective (IFRS 9.B4.1.4A). Typical objectives include managing everyday liquidity needs, maintaining a particular yield profile, or matching the duration of assets to the liabilities they fund. Compared with hold to collect, this model typically involves **greater frequency and value of sales**.

#### Business Model 3: Other (FVTPL)

This covers assets held for trading, managed and evaluated on a fair value basis, or managed to realise cash flows through sale. The entity makes decisions based on fair values, so collecting contractual cash flows is **incidental** and not integral to the objective (IFRS 9.B4.1.5–B4.1.6).

#### Distinguishing the Three Models

| Indicator | Hold to collect | Collect and sell | Other |
| --- | --- | --- | --- |
| Primary source of return | Contractual interest and principal | Contractual cash flows **and** sale proceeds | Fair value changes and trading gains |
| Typical sales | Few; credit-driven, near-maturity or insignificant | Regular, planned and part of liquidity or duration management | Frequent and central |
| Key performance metric | Net interest margin, credit losses | Yield, liquidity coverage, duration match | Fair value return, trading P&L |
| Compensation basis | Contractual earnings, credit quality | Mixed | Fair value performance |
| Typical measurement | AC | FVOCI | FVTPL |

#### Practical Scenarios

| Scenario | Typical assessment | Rationale |
| --- | --- | --- |
| Bank banking-book loans, originated and held, sold only on credit deterioration | Hold to collect (AC) | Collection is the objective; credit-driven sales are not inconsistent |
| Liquidity portfolio of government and corporate bonds, regularly sold to meet liquidity needs and manage yield and duration | Collect and sell (FVOCI) | Both collection and sale are integral |
| Trading book, actively bought and sold | Other (FVTPL) | Managed on a fair value basis |
| Originate-to-distribute mortgages sold to investors shortly after origination | Other (FVTPL) | Objective is realised through sale |
| Loans originated and securitised into a **consolidated** vehicle, with no derecognition at group level | [Inference] Typically hold to collect at group level | The group collects the cash flows and the transfer to a consolidated entity is not a sale outside the group; confirm against facts |
| Trade receivables, all collected from customers | Hold to collect (AC) | Normal collection |
| Trade receivables regularly sold to a factor with derecognition | Judgment required. [Inference] Entities often identify separate portfolios: receivables earmarked for factoring (collect and sell or other) and the retained pool (hold to collect) | Evidence of intent and past practice by pool determines the outcome |
| Portfolio of purchased credit-impaired loans pursued through collection and recovery activity | Hold to collect if realisation is through collection | IFRS 9.B4.1.4 illustrates this case. If realisation is through resale, the answer differs |
| Insurer's assets backing long-dated liabilities | Often collect and sell, [Inference] depending on asset-liability management practice | Sales support duration matching |

#### Documentation and Governance Checklist

- Define each portfolio and the objective approved by key management personnel.
- Record the evidence for each portfolio: management reports, risk limits, compensation scheme, sales history and forecast.
- Record the expected sales activity and the reasons that sales would be acceptable under the model.
- Back-test actual sales against expectations at least annually. [Inference] IFRS 9 does not prescribe a periodic reassessment cycle, but this control supports a defensible classification.
- Keep a log of sales from AC portfolios with reasons, dates, and credit file evidence.

### Reclassification of Financial Assets

#### Conditions (IFRS 9.4.4.1, B4.4.1–B4.4.3)

- Reclassification occurs **only when the entity changes its business model** for managing the financial assets.
- Such changes are expected to be **very infrequent**. They result from external or internal changes that are significant to the entity's operations and demonstrable to external parties.
- The **reclassification date** is the first day of the first reporting period following the change in business model.
- Reclassification is **prospective**. Previously recognised gains, losses (including impairment) or interest are not restated.
- **Financial liabilities** cannot be reclassified. Equity investments designated at FVOCI cannot be reclassified between categories because the election is irrevocable.

The following are **not** changes in business model:

- A change in intention for particular financial assets, even in circumstances of significant changes in market conditions.
- The temporary disappearance of a particular market for financial assets.
- A transfer of financial assets between parts of the entity with different business models.

IFRS 9 has **no "tainting" rule**. Sales from an AC portfolio do not by themselves force reclassification of the remaining assets. The test remains whether the model has changed.

#### Reclassification Accounting

| From → To | Measurement at reclassification date | Gain or loss | EIR and ECL |
| --- | --- | --- | --- |
| **AC → FVTPL** | Fair value | Difference between previous amortised cost and fair value in **profit or loss** | Not applicable going forward |
| **AC → FVOCI** | Fair value | Difference between previous amortised cost and fair value in **OCI** | EIR and ECL measurement **not adjusted** |
| **FVTPL → AC** | Fair value becomes the new gross carrying amount | None | A new EIR is determined from that fair value; the date of reclassification is the date of initial recognition for ECL staging |
| **FVTPL → FVOCI** | Continues at fair value | None | A new EIR is determined from fair value at the reclassification date |
| **FVOCI → AC** | Fair value adjusted for the cumulative OCI gain or loss, so the asset is measured as if it had always been at amortised cost | Cumulative OCI removed from equity | EIR and ECL measurement **not adjusted** |
| **FVOCI → FVTPL** | Continues at fair value | Cumulative OCI **reclassified to profit or loss** as a reclassification adjustment | Not applicable going forward |

In this table, the **effective interest rate (EIR)** is the rate that exactly discounts estimated future cash flows to the gross carrying amount. **Expected credit loss (ECL)** is the probability-weighted present value of credit losses.

**Example**

A bond portfolio is measured at AC with a gross carrying amount of CU 10,000,000 and a loss allowance of CU 20,000. Following a demonstrable change in business model, the reclassification date is 1 January Year 2, and fair value on that date is CU 9,700,000. Previous amortised cost net of allowance is 10,000,000 − 20,000 = CU 9,980,000.

**Output**

*AC → FVTPL:*

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Financial asset at FVTPL | 9,700,000 |  |
| Loss allowance (AC) | 20,000 |  |
| Profit or loss (loss on reclassification) | 280,000 |  |
| Financial asset at AC (gross) |  | 10,000,000 |

*AC → FVOCI* (same facts):

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Financial asset at FVOCI | 9,700,000 |  |
| Loss allowance (AC) | 20,000 |  |
| OCI (net) | 280,000 |  |
| Financial asset at AC (gross) |  | 10,000,000 |

The net OCI debit of CU 280,000 comprises a fair value loss of CU 300,000 (9,700,000 − 10,000,000) offset by CU 20,000 of accumulated impairment, which is carried in OCI because FVOCI assets are not reduced by a loss allowance in the statement of financial position.

*FVOCI → AC* (ignoring ECL for simplicity, with amortised cost of CU 10,000,000, fair value CU 9,700,000 and a cumulative OCI debit of CU 300,000):

| Account | Debit (CU) | Credit (CU) |
| --- | --- | --- |
| Financial asset at AC (gross carrying amount) | 10,000,000 |  |
| Financial asset at FVOCI |  | 9,700,000 |
| OCI (cumulative loss removed) |  | 300,000 |

*FVOCI → FVTPL* (same OCI balance): Dr Profit or loss 300,000; Cr OCI 300,000 (reclassification adjustment). The asset remains at CU 9,700,000.

*FVTPL → AC:* If the bond has 5 years remaining, an annual coupon of CU 400,000 and principal of CU 10,000,000, the new EIR is the rate that discounts those cash flows to CU 9,700,000. By interpolation this is approximately 4.69%.

### The SPPI Test

#### Principal and Interest Defined (IFRS 9.4.1.3)

- **Principal** is the fair value of the financial asset at initial recognition. It may change over the asset's life, for example through repayments.
- **Interest** consists of consideration for:
  - the **time value of money**;
  - the **credit risk** associated with the principal amount outstanding during a period;
  - other **basic lending risks** (for example, liquidity risk) and **costs** (for example, administrative costs);
  - a **profit margin** consistent with a basic lending arrangement.

In extreme economic circumstances, interest can be **negative**, for example when the holder effectively pays to deposit its money.

#### The Basic Lending Arrangement Principle (IFRS 9.B4.1.7A)

Cash flows that are SPPI are consistent with a **basic lending arrangement**. Terms that introduce exposure to risks or volatility unrelated to basic lending, such as changes in **equity prices or commodity prices**, do not give rise to SPPI cash flows. Features that increase variability so that cash flows lack the economic characteristics of interest, such as leverage, fail the test.

#### Assessment Mechanics

1. Assess **each instrument** at initial recognition using the contractual terms in force at that date.
2. Assess in the **currency in which the asset is denominated**.
3. For a **hybrid** asset, assess the whole contract without separating embedded derivatives.
4. Identify every term that could change **timing or amount** of cash flows (rate resets, prepayment, extension, contingent triggers, subordination, non-recourse limits).
5. For each such term, assess cash flows both **before and after** the change.
6. Disregard features that are **de minimis** or **not genuine** (see De Minimis and Non-Genuine Features).

#### Time Value of Money Element and the Benchmark Test (IFRS 9.B4.1.9A–B4.1.9E)

The time value of money element provides consideration for **only the passage of time**. If the interest rate tenor does not match the reset frequency, the element is **modified** and must be assessed.

Common modifications:

- The rate resets each month to a one-year rate (tenor mismatch).
- The rate resets periodically to an average of rates.
- The rate resets to a regulated rate.

The **benchmark cash flow test** compares the undiscounted contractual cash flows of the instrument against those of a **benchmark instrument** that is identical except that its time value of money element is not modified. If the contractual cash flows could be **significantly different** from the benchmark cash flows, the instrument is not SPPI. The key points are:

- The entity considers the effect in **each reporting period and cumulatively** over the life of the instrument.
- Only **reasonably possible** scenarios are considered, not every possible scenario.
- The assessment can be qualitative or quantitative, and may require little analysis if the answer is clear.
- A **regulated interest rate** can serve as a proxy for the time value of money if it provides consideration broadly consistent with the passage of time and does not expose the holder to risks inconsistent with basic lending.

With $CF_t^{\text{inst}}$ and $CF_t^{\text{bench}}$ as the interest cash flows of the instrument and benchmark in period $t$:

$$\Delta_{\text{cum}} = \sum_{t=1}^{n}\left(CF_t^{\text{inst}} - CF_t^{\text{bench}}\right), \qquad \text{Relative difference} = \frac{\left|\Delta_{\text{cum}}\right|}{\sum_{t=1}^{n} CF_t^{\text{bench}}}$$

**Example**

A 3-year loan of CU 1,000,000 repays principal at maturity and pays interest annually. The rate is reset once a year to the **3-month** reference rate (tenor mismatch). The benchmark instrument resets annually to the **12-month** reference rate. In the reasonably possible scenario tested, the 12-month rate is 4.00% in each year and the 3-month rate is 0.50 percentage points lower, at 3.50%.

**Output**

| Year | Benchmark interest at 4.00% (CU) | Instrument interest at 3.50% (CU) | Difference (CU) |
| --- | --- | --- | --- |
| 1 | 40,000 | 35,000 | (5,000) |
| 2 | 40,000 | 35,000 | (5,000) |
| 3 | 40,000 | 35,000 | (5,000) |
| **Cumulative** | **120,000** | **105,000** | **(15,000)** |

$$\text{Relative difference} = \frac{15{,}000}{120{,}000} = 12.5\%$$

[Inference] Many entities would regard a 12.5% difference in interest cash flows as potentially significant and would conclude the test fails, unless other scenarios or the structure show otherwise. IFRS 9 gives no numerical threshold, and entities differ on whether the denominator is interest cash flows only or total cash flows (here, total cash flows differ by only about 1.3%). The policy chosen should be applied consistently and documented. A full assessment would also test other reasonably possible yield-curve scenarios, including inverted and steep curves.

#### Contractual Terms That Change the Timing or Amount of Cash Flows

**Prepayment and extension features (IFRS 9.B4.1.11–B4.1.12A).**

- A prepayment option does not cause failure if the prepayment amount **substantially represents unpaid principal and interest**. This may include **reasonable additional compensation** for early termination, which may be paid or received by either party.
- If the asset is acquired or originated at a **premium or discount** to the contractual par amount, a prepayment at par plus accrued interest meets the condition only if the **fair value of the prepayment feature is insignificant** at initial recognition.
- An extension option is acceptable if the cash flows during the extension period are SPPI, which may include reasonable additional compensation for the extension.

| Prepayment term | SPPI outcome | Comment |
| --- | --- | --- |
| Prepayable at par plus accrued interest | Met | Standard |
| Prepayable at par plus accrued interest plus a fee representing reasonable compensation for lender's costs and reinvestment loss | Likely met | Judgment on whether the fee is reasonable |
| Prepayable at an amount linked to an equity index | Not met | Exposure unrelated to basic lending |
| Bond purchased at 110% of par, prepayable at par, with a prepayment feature of more than insignificant fair value | Not met | Premium or discount condition fails |

**Contingent events (IFRS 9.B4.1.10).** When a contractual term changes cash flows on the occurrence of a contingent event, the entity assesses the cash flows that could arise both before and after the change. The nature of the trigger is not by itself determinative, but it may be an indicator. Examples:

- An interest rate that increases if the debtor misses payments, compensating for higher credit risk, is generally SPPI.
- A rate linked to the debtor's profits or to an equity price is not SPPI.

#### De Minimis and Non-Genuine Features (IFRS 9.B4.1.18)

A contractual cash flow characteristic does not affect classification if:

- it could have only a **de minimis** effect on contractual cash flows, considering each reporting period and cumulatively over the life of the instrument, or
- it is **not genuine**: it affects cash flows only on the occurrence of an event that is **extremely rare, highly abnormal and very unlikely** to occur.

#### Leverage (IFRS 9.B4.1.9)

Leverage increases the variability of cash flows so that they lack the economic characteristics of interest. Stand-alone options, forwards and swaps are examples of leveraged assets and fail SPPI. A loan paying twice a reference rate, or an inverse floating-rate loan, also fails.

#### Non-Recourse Features and Look-Through (IFRS 9.B4.1.16)

A financial asset whose cash flows are limited to specified assets or cash flows of the debtor (a non-recourse asset) is **not automatically excluded** from SPPI. The creditor must **look through** to the underlying assets or cash flows to determine whether the contractual cash flows are payments of principal and interest. If the terms give rise to other cash flows, or limit cash flows in a manner inconsistent with principal and interest, SPPI is not met. Whether the underlying assets are financial or non-financial does not by itself matter. An example is a project finance loan, where the assessment focuses on whether the lender is compensated for the debtor's credit risk or exposed to equity-like performance of the project.

#### Contractually Linked Instruments (IFRS 9.B4.1.20–B4.1.26)

Securitisation tranches and similar structures prioritise payments through **contractual subordination**, which creates concentrations of credit risk. A tranche can meet SPPI only if all of the following conditions hold:

1. The contractual terms of the tranche itself (without looking through) give rise to SPPI cash flows.
2. The underlying pool consists of instruments with SPPI cash flows, plus certain instruments that reduce cash flow variability or align the tranche with the pool.
3. The **credit risk exposure** inherent in the tranche is equal to or less than the credit risk exposure of the underlying pool.

The holder must look through to the underlying pool until it can identify the instruments creating the cash flows.

#### Common Instruments

| Instrument | SPPI? | Reason |
| --- | --- | --- |
| Fixed-rate bond with stated maturity | Yes | Basic lending arrangement |
| Floating-rate loan referencing an interbank or risk-free benchmark, with matched reset and tenor | Yes | Time value of money, credit risk and margin |
| Zero-coupon or deep-discount bond | Yes | Interest accretes through discount |
| Inflation-linked bond, in the same currency and not leveraged | Yes | Inflation indexation can reflect the time value of money |
| Variable-rate loan with a cap or floor, including a floor at zero | Yes, if no leverage | Cap and floor do not add unrelated risk |
| Full-recourse loan secured by collateral | Yes | Collateral does not affect the cash flow assessment |
| Loan with penalty interest on missed payments | Yes | Compensates for credit risk |
| Bond convertible into the issuer's equity (holder's view) | **No** | Equity exposure |
| Inverse floating-rate loan | **No** | Leverage |
| Loan with interest linked to debtor profits or an equity or commodity index | **No** | Unrelated exposure |
| Perpetual instrument where deferred interest does not accrue further interest | **No** | Deferred interest is not consideration for time value of money |
| Credit-linked note exposed to a third-party reference entity | **No** | Not basic lending exposure to the issuer |
| Loan with a monthly rate reset to a 1-year rate | Benchmark test required | Modified time value of money |
| Senior securitisation tranche | Look-through required | Contractually linked instrument analysis |

### Classification Worked Examples

| # | Instrument and facts | Business model | SPPI | Category |
| --- | --- | --- | --- | --- |
| 1 | 10-year government bond held in a liquidity portfolio that is regularly rebalanced | Collect and sell | Met | FVOCI |
| 2 | Corporate loans held to maturity; sold only on credit deterioration | Hold to collect | Met | AC |
| 3 | Convertible bond purchased as an investment | Collect and sell | Not met | FVTPL |
| 4 | Residential mortgages sold within weeks of origination | Other | Met | FVTPL |
| 5 | Perpetual bond with deferral and no interest on deferred amounts | Hold to collect | Not met | FVTPL |
| 6 | Inflation-linked bond in the same currency, held to collect | Hold to collect | Met | AC |
| 7 | Profit-participating loan | Hold to collect | Not met | FVTPL |
| 8 | Listed shares held for trading | Other | Not applicable | FVTPL |
| 9 | Strategic shares not held for trading, with irrevocable FVOCI election | Not applicable | Not applicable | FVOCI (no recycling) |
| 10 | Trade receivables, no significant financing component, all collected | Hold to collect | Met | AC |

### Accounting Consequences by Category

| Aspect | AC | FVOCI (debt) | FVTPL |
| --- | --- | --- | --- |
| Carrying amount | Gross carrying amount less ECL allowance | Fair value | Fair value |
| Interest revenue | EIR on gross carrying amount (credit-impaired assets: on amortised cost) | Same as AC | Interest may be presented separately or within fair value changes, by policy |
| ECL impairment | Yes; allowance reduces the carrying amount | Yes; allowance is recognised in OCI and does not reduce the carrying amount | No |
| Foreign exchange on monetary items | Profit or loss | Profit or loss for the amortised cost basis | Profit or loss |
| Fair value changes | Not recognised | OCI | Profit or loss |
| On derecognition | Gain or loss to profit or loss | Cumulative OCI **recycled** to profit or loss | Already in profit or loss |

- For **trade receivables** without a significant financing component, initial measurement is at the IFRS 15 transaction price. Classification still follows the two tests, and hold-to-collect receivables are typically measured at AC.
- **Equity FVOCI election:** dividends are recognised in profit or loss (unless they clearly represent a recovery of part of the cost), and no amounts are ever recycled to profit or loss.

### The 2024 Amendments to IFRS 9 and IFRS 7

The IASB issued *Amendments to the Classification and Measurement of Financial Instruments* in May 2024, effective for annual periods beginning on or after **1 January 2026**, with earlier application permitted. The amendments followed the IASB's post-implementation review of the IFRS 9 classification and measurement requirements.

| Area | Summary of change |
| --- | --- |
| **Contingent features** | Clarify how to assess contractual cash flows when the cash flows change on a contingent event. Where the event is directly related to changes in basic lending risks and costs (for example, credit risk), SPPI remains possible. Where the event is not directly related (for example, **ESG-linked** margin adjustments), the asset can still be SPPI if the cash flows after the change are **not significantly different** from those on an otherwise identical asset without the feature |
| **Non-recourse features** | Clarify the look-through assessment and that a non-recourse term does not by itself preclude SPPI. The assessment considers whether the creditor is exposed to the debtor's credit risk or primarily to the performance of specified assets |
| **Contractually linked instruments** | Clarify the characteristics of instruments that create concentrations of credit risk through contractual subordination, and how they differ from other arrangements with non-recourse features |
| **IFRS 7 disclosures** | New disclosure on contractual terms that could change the timing or amount of cash flows based on a contingent event not directly related to basic lending risks (IFRS 7.20B–20C), and additional disclosures on equity instruments designated at FVOCI (IFRS 7.11A–11B) |
| **Derecognition of liabilities** | A related change allows an accounting policy choice to derecognise certain financial liabilities settled through electronic payment systems before the settlement date if specified criteria are met |

Transition provisions require retrospective application with an adjustment to opening equity at the date of initial application. [Unverified] Comparative restatement is permitted only without hindsight, and the exact transition disclosure paragraphs should be confirmed in the issued text.

**Example**

A lender holds a 5-year loan of CU 10,000,000 in a hold-to-collect portfolio, with an all-in annual interest of 5.00% (CU 500,000). The margin steps up if the borrower misses a sustainability target.

**Output**

| Case | Step-up | Extra interest per year (CU) | Relative to annual interest | Likely conclusion |
| --- | --- | --- | --- | --- |
| A | 0.05% | 5,000 | 1.0% | [Inference] Not significantly different; SPPI likely met |
| B | 0.50% | 50,000 | 10.0% | [Inference] Requires careful assessment; may fail depending on judgment and entity policy |

Because "not significantly different" is not defined numerically, the entity should document its method, the scenarios considered, and the basis of the threshold it applies.

### Disclosure (IFRS 7)

- **Carrying amounts by category** of financial assets and liabilities (IFRS 7.8).
- **Reclassifications** (IFRS 7.12B–12D): the date, a detailed explanation of the change in business model and a qualitative description of its effect, the amounts reclassified into and out of each category, and, for assets moved to AC or FVOCI from FVTPL, the EIR and interest revenue in later periods.
- **Derecognition of AC assets** (IFRS 7.20A): an analysis of gains and losses arising on derecognition of financial assets measured at amortised cost, and the reasons for derecognising them.
- **Contingent cash flow terms and equity FVOCI designations**: the additional disclosures introduced by the 2024 amendments (see above).
- **Significant judgments:** the judgments made in assessing business models are typically disclosed as significant accounting judgments. [Unverified] Paragraph locations for judgment disclosures may move when IFRS 18 replaces IAS 1.

### Forensic Accounting Perspective

Classification under IFRS 9 depends on management's documented objective and on contract terms, which gives scope for earnings management. A forensic examiner tests whether the facts match the asserted business model and whether SPPI conclusions are supported by the contract.

| Red flag | Concern | Forensic procedure |
| --- | --- | --- |
| Large or irregular sales from an AC portfolio near period-ends, justified after the fact as "credit-driven" | Profit-motivated sales undermining the hold-to-collect classification | Reconcile sales to the treasury blotter; check the credit file date of the downgrade or watch-list entry against the trade date; compute the sales ratio and compare with prior periods |
| FVOCI debt sold selectively to realise gains while loss positions are retained | **Gains trading**: recycling gains to profit or loss while deferring losses in OCI | Compare realised gains on positions sold with unrealised losses on positions retained; review the trader's incentive scheme |
| Traders' or portfolio managers' bonuses based on fair value gains in a book classified as hold to collect | Documented model inconsistent with actual management | Obtain compensation plans and performance reports for key management personnel |
| Reclassification claimed as a business model change with no external or internal trigger, or backdated rather than applied from the first day of the next reporting period | Earnings or capital management | Review board minutes, strategy papers and approvals; test the reclassification date; check the timing against reporting cycles |
| Structured notes or tranches classified as AC without look-through | Hidden leverage or equity-like exposure left at amortised cost | Obtain offering documents and waterfalls; test leverage, subordination and underlying pool composition |
| Missing documentation of the benchmark test for modified time value of money (tenor mismatch, averaging, regulated rates) | Unsupported SPPI conclusions | Re-perform the test with reasonably possible scenarios; challenge the threshold used for "significantly different" |
| ESG-linked or other contingent step-ups not assessed | Unsupported AC classification under the 2024 amendments | Inventory loan agreements for contingent margin terms; recompute cash flow differences |
| Below-market or related-party loans carried at AC | Principal and interest assessed against an incorrect initial fair value | Test the initial fair value and the day-one difference |
| Selective use of the fair value option or FVOCI election for equities | Managing profit or loss volatility | Review the timing of elections and the matching rationale for accounting mismatch |
| Business model disclosures inconsistent with internal management reporting | Misleading disclosure | Compare internal ALCO and risk reports with the notes; reconcile IFRS 7.20A derecognition disclosures to actual sales |

**Example**

During the fourth quarter, an entity sold FVOCI bonds with cumulative unrealised gains of CU 4,200,000, which were recycled to profit or loss. At period-end it retained bonds in the same portfolio with unrealised losses of CU 6,000,000 held in OCI.

**Output**

| Item | Amount (CU) | Profit or loss effect |
| --- | --- | --- |
| Sold positions: gains recycled from OCI | 4,200,000 | Increases profit |
| Retained positions: unrealised losses remaining in OCI | (6,000,000) | None unless impaired |
| Net unrealised position of the portfolio before sales | (1,800,000) |  |

The portfolio had a net unrealised **loss** of CU 1,800,000, yet profit increased by CU 4,200,000. This is consistent with gains harvesting. The examiner should assess the stated reasons for the sales, check whether the retained losses indicate credit impairment requiring ECL recognition, and compare the pattern across periods.

### Common Pitfalls

- Treating the business model as an **accounting policy choice** rather than a factual assessment of how the portfolio is managed.
- Applying the business model test to **individual instruments** instead of portfolios.
- Treating **any** sales as inconsistent with hold to collect. Credit-driven, infrequent, insignificant and near-maturity sales may be consistent with it.
- Overlooking that a **single failed SPPI term** in a hybrid asset leads to FVTPL for the whole asset.
- Ignoring **tenor mismatches** in floating-rate loans.
- Applying SPPI to the **issuer's** liabilities, which are classified under different rules.
- Applying the old pre-amendment guidance to contingent features and non-recourse structures for periods beginning on or after 1 January 2026.

**Conclusion**

Classification of a financial asset under IFRS 9 combines a portfolio-level assessment of how cash flows are generated with an instrument-level assessment of the contractual terms. A reliable analysis follows this sequence:

1. Identify whether the asset is an equity instrument or derivative, which leads to FVTPL (with the FVOCI equity election where available).
2. For debt-type assets, assess the **SPPI test** on the whole instrument: principal as fair value at initial recognition, interest as basic lending consideration, benchmark test for modified time value of money, prepayment and extension features, contingent triggers, leverage, non-recourse and look-through, and contractual linkage.
3. Determine the **business model** for the portfolio using all relevant evidence, including sales history, expectations, performance reporting, risk management and compensation.
4. Map the outcome: AC, FVOCI or FVTPL, and consider the fair value option.
5. Reclassify only on a genuine business model change, prospectively from the first day of the next reporting period.
6. Provide the IFRS 7 disclosures, including those introduced by the 2024 amendments.

Forensically, the highest-risk areas are sales out of AC portfolios, gains harvesting on FVOCI books, undocumented SPPI conclusions, structured products and contingent features, and reclassifications timed to reporting dates.

**Related Topics**

- Expected credit loss model: staging, significant increase in credit risk and forward-looking information
- Effective interest method and amortised cost calculations
- Embedded derivatives in hybrid contracts and bifurcation of financial liabilities
- Financial liabilities classification, fair value option and own credit
- Derecognition of financial assets, continuing involvement and transfers
- Equity instruments at FVOCI and dividend recognition
- Fair value measurement and the fair value hierarchy for financial instruments
- Securitisation structures and tranche analysis
- Sustainability-linked lending and contingent cash flow features
- Forensic detection of earnings management through classification and reclassification