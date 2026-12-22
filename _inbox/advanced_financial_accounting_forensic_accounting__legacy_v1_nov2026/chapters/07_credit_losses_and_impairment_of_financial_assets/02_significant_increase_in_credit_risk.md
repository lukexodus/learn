## Significant Increase in Credit Risk


### Overview and Purpose

Under IFRS 9 *Financial Instruments*, the **expected credit loss (ECL)** impairment model uses a **three-stage general approach**. The stages determine whether the loss allowance equals **12-month ECL** (Stage 1) or **lifetime ECL** (Stages 2 and 3). The **Significant Increase in Credit Risk (SICR)** assessment is the mechanism that moves a financial asset from Stage 1 to Stage 2. It is typically the most judgemental and highest-impact element of the model, because it controls the step-up from a 12-month to a lifetime allowance.

Refresher: **12-month ECL** is the portion of lifetime ECL that results from default events possible within 12 months after the reporting date. **Lifetime ECL** is the expected credit loss resulting from all possible default events over the expected life of the instrument.

**Key Points**

- SICR is a **relative** test: it compares credit risk at the reporting date with credit risk at **initial recognition**, not against an absolute threshold.
- The assessment is based on the change in the **risk of a default occurring** over the expected life of the instrument, not on the change in the amount of expected credit losses.
- Information used must be **reasonable and supportable**, available **without undue cost or effort**, and **forward-looking**.
- There are two rebuttable or optional anchors in the standard: the **30 days past due** rebuttable presumption and the **low credit risk** operational simplification.
- The assessment can be performed **individually or collectively**, but collective assessment must not mask individually deteriorated exposures.
- SICR is **symmetric**: when the criteria are no longer met, the asset reverts to 12-month ECL.
- Because staging thresholds drive earnings and capital, SICR calibration is a primary target of forensic review.

### Where SICR Sits in the Impairment Model

```mermaid
flowchart TD
    A["Reporting date"] --> B{"Credit-impaired or in default?"}
    B -- "Yes" --> S3["Stage 3: lifetime ECL, interest on net carrying amount"]
    B -- "No" --> C{"Low credit risk simplification applied and met?"}
    C -- "Yes" --> S1["Stage 1: 12-month ECL"]
    C -- "No" --> D{"More than 30 days past due and presumption not rebutted?"}
    D -- "Yes" --> S2["Stage 2: lifetime ECL, interest on gross carrying amount"]
    D -- "No" --> E{"Quantitative or qualitative SICR indicators breached?"}
    E -- "Yes" --> S2
    E -- "No" --> S1
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 250" width="760" height="250" role="img" aria-label="SICR relative comparison">
<title>SICR as a Relative Comparison of Default Risk (svg_diagram)</title>
<text x="380" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">SICR as a Relative Comparison of Default Risk (svg_diagram)</text>
<rect x="40" y="55" width="260" height="110" rx="8" fill="#e8f0fe" stroke="#1a56b0" stroke-width="2" />
<text x="170" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">At initial recognition</text>
<text x="170" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Risk of default over expected life</text>
<text x="170" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(based on original terms and data)</text>
<rect x="460" y="55" width="260" height="110" rx="8" fill="#fff4e0" stroke="#ef6c00" stroke-width="2" />
<text x="590" y="85" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">At reporting date</text>
<text x="590" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Risk of default over remaining life</text>
<text x="590" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(current terms, conditions, forecasts)</text>
<line x1="300" y1="110" x2="458" y2="110" stroke="#333333" stroke-width="2" marker-end="url(#arrSicr)" />
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Compare</text>
<text x="380" y="205" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Significant increase: Stage 2 (lifetime ECL). No significant increase: Stage 1 (12-month ECL)</text>
<text x="380" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">The test measures change in default risk, not the absolute level of credit risk</text>
</svg>

### Core Principles of the SICR Assessment

#### Principle 1: Change in Risk of Default, Not Change in Loss Amount

Paragraph 5.5.9 of IFRS 9 requires the entity to assess whether the **risk of a default occurring** on the instrument has increased significantly since initial recognition. The standard focuses on default **probability**, not on the size of the expected loss. Two consequences follow:

- A well-collateralised loan can move to Stage 2 even if its expected loss is small, because the likelihood of default has risen.
- A loan with a very high LGD does not move to Stage 2 solely because the potential loss severity is large.

IFRS 9 (paragraph B5.5.12) states that changes in the amount of ECL are not themselves determinative, although factors such as collateral and guarantees may affect the default risk assessment indirectly where they influence the borrower's incentives or ability to pay.

#### Principle 2: Relative, Not Absolute

The test is relative to initial recognition. This produces behaviours that surprise newcomers:

| Scenario | Likely staging outcome | Reason |
| --- | --- | --- |
| Loan originated at high risk (for example, 8% lifetime PD) that remains at about 8% | Stage 1 | No significant change since origination |
| Loan originated at low risk (for example, 0.3% lifetime PD) that rises to 1.5% | Stage 2 candidate | Large relative increase, although absolute PD remains low |
| Loan originated at high risk that has since deteriorated materially | Stage 2 | Significant relative deterioration |

The standard recognises that, for a given absolute change in default risk, a **lower-risk instrument** will generally show a **greater significant increase** than a higher-risk one. That is why many institutions use both a relative multiple and an absolute floor.

#### Principle 3: Forward-looking and Unbiased Information

Entities must consider **past events, current conditions and reasonable and supportable forecasts** (paragraph 5.5.17(c) and B5.5.49 onwards). They cannot wait for past-due status to confirm deterioration. IFRS 9 explicitly states that, where forward-looking information is available, past-due information alone is not enough to evidence SICR, since it is often a lagging indicator.

#### Principle 4: Comparison Using Equivalent Horizons

The assessment is performed on the risk of default over the **expected life** of the instrument. Compare the **remaining-life** default risk at the reporting date to the default risk over the **same remaining life** estimated at initial recognition. Comparing the lifetime PD at origination for 5 years against the lifetime PD at the reporting date for the residual 2 years would produce a misleading result. The correct comparison is on a like-for-like basis (for example, the 2-year forward PD at origination vs the current 2-year PD).

### The 12-month PD Proxy

IFRS 9 (paragraph B5.5.13) permits the entity to use **changes in the 12-month risk of default** as an approximation for changes in the lifetime risk of default, unless circumstances indicate that a lifetime assessment is necessary. The proxy may not be appropriate when:

- The instrument has a **bullet repayment** or a structure under which default risk is concentrated beyond 12 months (for example, a balloon loan where refinancing risk crystallises later)
- Significant **changes in macroeconomic conditions** are expected whose effect will be stronger beyond the next 12 months
- Factors relevant to credit risk are **only evident beyond 12 months** (for example, a looming covenant reset or a debt maturity wall)
- The instrument has a **step-up** feature or other terms that change risk in later periods

**Example**

A five-year bullet loan to a property developer has a 12-month PD that is unchanged since origination, but the lender knows the developer's refinancing window closes in year 4 and market conditions for the sector are forecast to deteriorate then. A 12-month proxy would suggest no SICR. A lifetime view would indicate a material rise in cumulative PD and a Stage 2 classification.

### Quantitative Indicators

Quantitative indicators measure movement in default risk using numerical inputs.

| Indicator | Description | Typical use |
| --- | --- | --- |
| Change in lifetime or 12-month PD | Relative multiple, absolute increase, or both | Primary driver for modelled portfolios |
| Internal rating notch movement | Downgrade by a defined number of grades since origination | Corporate and commercial portfolios |
| External rating change | Downgrade by rating agencies | Bonds, rated counterparties |
| Credit spread or CDS widening | Market-implied default risk | Traded debt, large corporates |
| Behavioural scores | Application or behavioural scorecard deterioration | Retail portfolios |
| Days past due | Delinquency measures (30 days backstop) | All portfolios as a backstop |
| Loan-to-value (LTV) movement | Collateral coverage deterioration | Mortgages, secured lending |
| Financial ratios | Leverage, interest cover, liquidity | Corporate borrowers |

#### Threshold Design

A typical threshold framework is a **dual test** to limit false positives for low-PD assets and false negatives for high-PD assets:

$$\text{SICR if } \frac{PD_{reporting}}{PD_{origination}} \ge k \;\; \text{and} \;\; \left(PD_{reporting} - PD_{origination}\right) \ge a$$

where $k$ is the relative multiple (for example, 2.0 or 3.0) and $a$ is an absolute increase floor (for example, 0.5 percentage points). Many institutions use a **different threshold by risk band or by origination PD**, because a fixed multiple behaves differently at low and high PD levels. The values of $k$ and $a$ are **entity-specific** and must be calibrated, justified and documented. There is no IFRS-prescribed multiple.

#### Annualised vs Cumulative PD Comparison

When using lifetime PD, the assessment should compare PDs on a consistent basis. A common approach compares the **annualised lifetime PD** at reporting date with the annualised PD at origination for the same remaining term, using:

$$PD_{annualised} = 1 - (1 - CPD_T)^{1/T}$$

where $CPD_T$ is the cumulative PD over the remaining term of $T$ years.

### Qualitative Indicators

IFRS 9 (paragraph B5.5.17) lists factors that may indicate SICR. The list is non-exhaustive, and entities must consider factors relevant to their portfolio.

| Category | Examples |
| --- | --- |
| Borrower operating performance | Actual or expected significant change in operating results; declining revenue or margins; loss of a major customer |
| Financial condition | Increased leverage, falling liquidity, covenant breach or expected breach |
| Credit management signals | Placement on watchlist, internal early-warning flag, referral to a collections or workout unit |
| Forbearance and concessions | Modification, payment holiday, or refinancing granted due to financial difficulty |
| External market indicators | Significant change in credit spreads, price of the borrower's debt or equity, or CDS pricing |
| Industry and macro | Adverse economic, regulatory or technological change affecting the sector or geography |
| Collateral and support | Significant fall in collateral value; reduction in parental or government support; changes in guarantor quality |
| Contract terms | Changes in terms that would have been materially different if originated today (for example, tighter covenants, higher margin, additional collateral demanded) |
| Expected behaviour | Expected changes in borrower payment behaviour; early signs of financial stress such as drawing down committed lines aggressively |

IFRS 9 (paragraph B5.5.17(j)) also refers to **changes in the entity's credit risk management approach** for the instrument, meaning the instrument would be monitored more closely or actively managed.

### The 30 Days Past Due Backstop

Paragraph 5.5.11 establishes a **rebuttable presumption** that credit risk has increased significantly when contractual payments are **more than 30 days past due**. The presumption can be rebutted only when the entity has **reasonable and supportable information** that shows credit risk has not increased significantly despite the arrears (for example, an administrative error or a systems failure affecting payment, rather than any change in borrower condition).

**Key Points**

- The 30 days past due test is a **backstop**, not the primary tool. Past due status typically lags other deterioration signals.
- If an entity's SICR assessment relies mostly on days past due, it is likely missing earlier indicators, and the staging may fail to capture forward-looking risk.
- Rebuttal requires evidence and documentation. A blanket policy to rebut the presumption (for example, by shifting to a 60-day threshold across a portfolio) needs strong support, such as demonstrated historical performance showing that 30-day arrears do not predict default in that portfolio.
- The rebuttable presumption is a **minimum** indicator. An entity may apply an earlier threshold.

### Low Credit Risk Operational Simplification

Paragraph 5.5.10 permits an entity to assume that credit risk has **not** increased significantly if the instrument is determined to have **low credit risk** at the reporting date. IFRS 9 (paragraph B5.5.22) describes low credit risk as an instrument with:

- A **low risk of default**
- A borrower with a **strong capacity** to meet contractual cash flow obligations in the near term
- Adverse changes in economic and business conditions in the longer term that **may, but will not necessarily**, reduce the borrower's ability to fulfil its obligations

An external rating of **investment grade** is described as an example of low credit risk, although the standard does not require an external rating, and entities may use equivalent internal ratings.

**Key Points**

- It is an **option**, not a requirement. Entities may apply it to some instruments and not others, and should apply it consistently.
- Applying the simplification means that an instrument with low credit risk at the reporting date stays in Stage 1 even if its credit risk has risen since origination, provided it is still low.
- The simplification cannot be applied to lease receivables, trade receivables and contract assets measured under the simplified approach, since those are already lifetime ECL.
- Entities cannot treat an instrument as low credit risk solely because it has **high collateral value**, because the criterion focuses on the borrower's risk of default rather than loss severity.
- Entities cannot treat the instrument as low credit risk simply because it is **lower risk relative to the entity's other instruments**, or relative to the jurisdiction in which the entity operates.
- The simplification creates a **cliff effect**: when an instrument drops from investment grade to sub-investment grade, it can jump directly to lifetime ECL. [Inference] Some institutions use this simplification mainly for high-quality securities portfolios because those are most likely to be rated, and use full SICR modelling for loan books.

### Individual vs Collective Assessment

Paragraph 5.5.4 states that, to meet the objective of recognising lifetime ECL for significant increases in credit risk, it may be necessary to perform the assessment on a **collective basis** where evidence of SICR is not yet available at the individual level.

#### Collective Assessment Mechanics

- Group exposures by **shared credit risk characteristics**, such as instrument type, credit risk rating, collateral type, date of initial recognition, remaining term, industry, geographical location, and loan-to-value ratio.
- If the group no longer shares risk characteristics because some exposures have deteriorated, they should be **re-segmented** into appropriate groupings.
- The entity should shift **portions** of a portfolio into Stage 2 where individual-level evidence is lacking but portfolio-level evidence indicates SICR (the "top-down" or "portfolio overlay" staging).

**Example**

A bank's unsecured consumer loan book has no new individual delinquencies. However, the bank observes that a specific employer in one region announces mass layoffs, affecting 5,000 borrowers. Individual behaviour scores have not yet changed. The bank applies a **collective SICR overlay** and transfers 40% of exposures to borrowers in the affected employer segment to Stage 2, using the estimated proportion of employees affected. Individual evidence would have arrived with arrears 60 to 90 days later.

#### Practical Constraint

The standard requires that collective assessment **not obscure** increases in credit risk on individual exposures. An entity cannot use a portfolio average to keep a deteriorated exposure in Stage 1. If an individual exposure meets SICR criteria, it is staged accordingly, regardless of the portfolio.

### Determining Credit Risk at Initial Recognition

SICR requires a **reliable baseline** of credit risk at initial recognition. Challenges include:

| Challenge | Typical response |
| --- | --- |
| Legacy loans originated before data capture was reliable | Use proxy origination data, back-cast PDs, or the earliest available reliable rating |
| Lifetime PD at origination not stored | Retain origination PD curves in the data warehouse; reconstruct only if unavoidable, and document the approach |
| Acquired portfolios | The date of initial recognition is the date of **acquisition** for the acquirer, and the baseline is the credit risk at that date |
| Loans refinanced or modified | Depends on whether the modification results in derecognition (new baseline) or not (original baseline retained) |
| Revolving facilities | The baseline for the facility is the date of initial recognition of the commitment, not of each drawing |

For **loan commitments**, the date of initial recognition is the date the entity becomes party to the **irrevocable commitment**. Where a facility has multiple draws, the SICR assessment for each draw is linked to the commitment's initial recognition.

[Inference] Where the origination baseline is reconstructed, entities commonly retain **conservatism** and flag the backstop indicators, because reconstructed PDs are inherently uncertain.

### Reversal of SICR (Cure)

Paragraph 5.5.7 requires that, if the criteria for lifetime ECL are no longer met at a subsequent reporting date, the entity measures the loss allowance at **12-month ECL** from that date. IFRS 9 does **not** prescribe a minimum probation period.

| Aspect | Practice |
| --- | --- |
| Symmetry | The same criteria that triggered transfer are used to assess reversal, which is the principle that avoids asymmetric policies |
| Probation period | Many entities apply a probation period (for example, 3, 6 or 12 months of performance) before moving an asset back to Stage 1, particularly after forbearance. This is a policy choice that must be reasonable, consistently applied and disclosed |
| Regulatory overlay | Prudential regulators may impose minimum cure periods for regulatory default definitions, which do not automatically transfer to accounting staging |
| Modified loans | For modified (not derecognised) assets, reversion to 12-month ECL requires evidence that credit risk has improved relative to original recognition, including a sustained pattern of payment under the modified terms (IFRS 7 requires disclosure of modified assets that re-migrated to 12-month ECL) |

A forensic reviewer should test whether cure rules are **symmetric** with entry criteria. Quick exit from Stage 2 combined with slow entry is a red flag.

### Interaction with Other Concepts

| Concept | Interaction with SICR |
| --- | --- |
| Definition of default | SICR tests rising default risk. Default (typically 90 days past due or unlikeliness to pay) triggers Stage 3, not Stage 2 |
| Forbearance and modification | Forbearance is a qualitative SICR indicator; modified assets are compared to origination risk on original terms |
| Forward-looking information | Macroeconomic scenarios feed PD curves used in quantitative SICR tests, so scenario changes can move assets between stages |
| Management overlays | Collective staging overlays are a common method of capturing SICR where model data lag |
| Simplified approach | Assets under the simplified approach skip the SICR assessment because they always carry lifetime ECL |
| Purchased or originated credit-impaired (POCI) | POCI assets are outside the three-stage staging for allowance measurement and do not undergo SICR assessment |
| Regulatory capital (Basel) | Basel rating migration is a possible SICR input but is not identical to IFRS 9 SICR |

### Worked Examples

#### Example 1: Dual-threshold SICR Test

**Example**

A bank uses a dual test: SICR occurs when lifetime-comparable PD has at least **doubled** (relative multiple $k = 2$) **and** has risen by at least **0.50 percentage points** (absolute floor $a = 0.50\%$).

| Loan | PD at origination | PD at reporting date | Ratio | Absolute change | Relative test met? | Absolute test met? | SICR? |
| --- | --- | --- | --- | --- | --- | --- | --- |
| A | 0.20% | 0.50% | 2.5 | 0.30 pp | Yes | No | No |
| B | 0.20% | 0.90% | 4.5 | 0.70 pp | Yes | Yes | Yes |
| C | 5.00% | 7.00% | 1.4 | 2.00 pp | No | Yes | No |
| D | 5.00% | 11.00% | 2.2 | 6.00 pp | Yes | Yes | Yes |

**Output**

Loans B and D move to Stage 2. Loan A moves up substantially in relative terms but the absolute move is below the floor, which prevents low-PD volatility from creating excessive stage migration. Loan C has a large absolute change but not a large relative change, so it stays in Stage 1.

#### Example 2: Staging and Allowance Effect

**Example**

A loan with gross carrying amount $2,000,000 has the following ECL values at the reporting date:

- 12-month ECL: $9,000
- Lifetime ECL: $41,000

The loan meets SICR criteria at the reporting date. The prior allowance (Stage 1) was $9,000.

**Output**

| Item | Amount |
| --- | --- |
| Closing allowance (Stage 2, lifetime ECL) | $41,000 |
| Prior allowance (Stage 1, 12-month ECL) | $9,000 |
| Additional impairment loss | $32,000 |

Journal entry: Dr Impairment loss (P&L) $32,000 / Cr Loss allowance $32,000. Interest revenue continues on the gross carrying amount of $2,000,000 at the EIR.

The $32,000 charge is the **stage transfer effect**, a "cliff" step-up. Even if the loan's underlying risk rose gradually, the accounting charge arrives in one reporting period when the threshold is crossed.

#### Example 3: Like-for-like Horizon Comparison

**Example**

A five-year loan was originated with a cumulative PD of 6.0% over five years. After two years, three years remain. The origination PD curve implied a cumulative PD of 3.8% for years 3 to 5 (conditional on survival to the end of year 2). At the reporting date the entity estimates a cumulative PD of 9.5% for the remaining three years.

$$\text{Ratio} = \frac{9.5\%}{3.8\%} = 2.5$$

**Output**

The correct comparison is 9.5% vs 3.8% (same remaining three-year horizon). Comparing 9.5% against the original 6.0% five-year figure would understate the deterioration (ratio 1.58) because the horizons differ. With a relative threshold of 2.0, the loan breaches the threshold on the correct basis and moves to Stage 2.

#### Example 4: Collective Staging

**Example**

A mortgage portfolio of $500 million contains a sub-segment of $80 million in a region hit by a natural disaster. Individual days-past-due remain low because lenders granted informal payment grace. Property values in the region are forecast to fall 25%.

| Item | Amount |
| --- | --- |
| Sub-segment exposure | $80,000,000 |
| Proportion judged to have SICR, based on affected-property analysis | 35% |
| Exposure transferred to Stage 2 | $28,000,000 |

**Output**

The bank transfers $28 million to Stage 2 as a collective adjustment, even though individual delinquency data has not yet shown the deterioration. The bank documents the rationale and re-assesses at each reporting date as individual evidence emerges.

### Worked Staging Decision Table

| Observation | Stage outcome | Basis |
| --- | --- | --- |
| 35 days past due, no evidence of administrative error | Stage 2 | 30-day rebuttable presumption |
| 35 days past due, evidence of bank system error delaying debit | May remain Stage 1 | Presumption rebutted with documented evidence |
| Rating moved from BBB to BB, instrument previously deemed low credit risk | Stage 2 candidate | No longer investment grade, so low credit risk simplification no longer applies, and relative test is assessed |
| Granted payment holiday due to borrower's financial difficulty | Stage 2 at minimum | Forbearance is a qualitative SICR indicator |
| Added to watchlist | Stage 2 in most frameworks | Qualitative indicator, subject to entity policy |
| 100 days past due | Stage 3 | Default rebuttable presumption at 90 days |
| Sovereign investment-grade bond, rating AA maintained | Stage 1 | Low credit risk simplification |

### Governance, Documentation and Model Validation

Because SICR thresholds drive earnings, regulators and auditors expect strong governance. The standard components are:

| Component | Expected content |
| --- | --- |
| Policy | Documented SICR methodology by portfolio, including quantitative thresholds, qualitative triggers, backstops, cure rules and use of low credit risk simplification |
| Calibration | Evidence that thresholds identify deterioration early enough, typically showing the share of Stage 1 defaults that did not pass through Stage 2 |
| Back-testing | Test whether Stage 2 exposures default at a materially higher rate than Stage 1 exposures and whether defaults from Stage 1 are rare |
| Sensitivity analysis | Impact on ECL of changes in thresholds (for example, multiple of 2.0 vs 2.5) |
| Approval | Sign-off from credit risk, finance, and an independent validation function; board audit committee oversight for material changes |
| Change control | Any change to SICR criteria is an estimate or policy change, to be analysed for IAS 8 treatment and disclosed |
| Data lineage | Traceability of origination PDs, rating histories and delinquency fields |

#### Useful Calibration Metrics

$$\text{Stage 2 capture rate} = \frac{\text{Defaults that were in Stage 2 before default}}{\text{Total defaults}}$$



$$\text{Stage 1 leakage} = 1 - \text{Stage 2 capture rate}$$

A high leakage rate indicates the SICR trigger is **too late**. A very low Stage 2 default rate with a very large Stage 2 population suggests triggers are **too sensitive**, producing unnecessary lifetime provisioning.

### Disclosure Requirements (IFRS 7)

IFRS 7 paragraphs 35F onwards require disclosures that explain how SICR is assessed, including:

- How the entity determines whether credit risk has increased significantly, including **how the 30 days past due presumption** was applied or rebutted
- The **inputs, assumptions and estimation techniques** used, including any changes during the period and the reasons
- How instruments were grouped when assessed collectively
- Whether the **low credit risk** simplification was applied and to which instruments
- A reconciliation of the loss allowance showing transfers between 12-month ECL and lifetime ECL (due to SICR and cure)
- Information about **modified financial assets** and their re-migration
- The effect of significant changes in gross carrying amounts on the allowance

Paragraph references should be confirmed against the current IFRS Foundation text, since numbering can change with amendments.

### Forensic Accounting Considerations

SICR calibration is a **high-leverage estimate**. A small change in threshold can move large volumes between stages and alter provisions materially. [Inference] Because the effect is non-linear and threshold-driven, it is attractive for earnings smoothing and capital management.

#### Common Manipulation Patterns

| Pattern | Mechanism | Red flags |
| --- | --- | --- |
| Threshold loosening | Raising PD multiple or notch downgrade threshold without credit-based justification | Changes made near period end, thresholds changed after seeing preliminary results, no back-testing support |
| Rebutting the 30-day presumption | Broad, undocumented rebuttal or shift to 60 days | Past due backstop rebutted across a whole portfolio with no portfolio-specific evidence |
| Misuse of low credit risk | Applying simplification to instruments that are not low credit risk (for example, below investment grade or internal ratings reclassified upward) | Internal rating mapping changed, concentration in high-yield securities classified as low risk |
| Asymmetric cure | Quick return to Stage 1 with no probation, while entry is slow | High migration from Stage 2 to Stage 1 shortly after forbearance |
| Baseline manipulation | Altering reconstructed origination PDs so that current PDs look unchanged | Origination PDs restated retroactively, inconsistent between reports |
| Forbearance masking | Using restructuring to reset staging (treating modification as derecognition) | Rising modification volumes, new lending used to repay existing exposures |
| Collective masking | Using broad pools so deteriorated accounts remain in Stage 1 | Low Stage 2 share inconsistent with watchlist or arrears data |
| Ignoring forward-looking information | Staging based solely on arrears | Stage 2 population closely mirrors the 30 days past due population only |
| Selective overlays | Releasing collective staging overlays without improvement in underlying conditions | Large overlay releases aligned with earnings targets |

#### Forensic Analytical Procedures

1. **Stage distribution analysis:** compare Stage 2 as a percentage of gross exposure over time and against peers, adjusted for portfolio mix. Unexplained declines during periods of rising arrears are suspicious.
2. **Stage 2 to default conversion:** measure default rates from Stage 1 and Stage 2. Stage 1 defaults should be rare if SICR is effective.
3. **Past-due vs staging reconciliation:** confirm that all exposures more than 30 days past due are in Stage 2 or beyond, or have documented rebuttals.
4. **Watchlist and forbearance reconciliation:** confirm that watchlisted and forborne exposures are staged consistently with policy.
5. **Threshold change log review:** identify every change in thresholds, rating mappings and cure rules, and compare dates to period-end and earnings pressures.
6. **Origination data integrity:** test whether origination PDs and ratings are immutable, time-stamped and consistent with credit files.
7. **Transition matrix testing:** build quarterly stage transition matrices and examine anomalous cure rates, particularly spikes at period end.
8. **Peer benchmarking:** compare SICR thresholds, Stage 2 share, and coverage ratios with comparable institutions, recognising that portfolio composition limits comparability.
9. **Manual override testing:** sample manual staging overrides for authorisation, rationale and timing.
10. **Low credit risk population test:** verify that instruments under the simplification have documented ratings and that rating sources are independent of the originating business line.

Behaviour of these indicators varies by portfolio, jurisdiction and economic cycle. They are screening signals that require corroboration and do not by themselves prove misstatement.

### Common Pitfalls

- Treating SICR as an absolute credit quality test rather than a change since initial recognition.
- Using the change in ECL amount rather than the change in risk of default.
- Comparing PDs over mismatched time horizons.
- Using the 12-month PD proxy for bullet or back-ended instruments without checking that it remains appropriate.
- Treating 30 days past due as the primary trigger instead of a backstop.
- Applying the low credit risk simplification to instruments solely because they are well collateralised or relatively strong within a weak portfolio.
- Leaving deteriorated exposures in Stage 1 because the collective pool average looks healthy.
- Failing to reassess SICR for loan commitments and guarantees, where origination is the commitment date.
- Applying asymmetric cure rules, or no probation period after forbearance, without justification.
- Failing to document threshold calibration, back-testing and sensitivity.
- Changing thresholds late in the reporting process without governance review and appropriate disclosure.

**Conclusion**

The SICR assessment is the gateway between 12-month and lifetime expected credit losses under IFRS 9. It requires a relative, forward-looking comparison of default risk against the baseline at initial recognition, supported by quantitative thresholds, qualitative indicators, the 30 days past due backstop and, optionally, the low credit risk simplification. Because the step-up in allowance when an exposure crosses the threshold is large and the thresholds are entity-specific, SICR design is judgemental and open to bias. Strong governance, calibration evidence, symmetric cure rules and independent back-testing are the principal controls, and the same elements form the core of a forensic review.

**Related Topics**

- IFRS 9 stage 3 credit-impaired assets and the definition of default
- Probability of default term structure modelling and point-in-time conversion
- Macroeconomic scenario design and forward-looking information governance
- Management overlays and post-model adjustments
- Loan modification, forbearance and derecognition assessment
- Simplified approach and provision matrices for trade receivables
- Stage transition matrices, roll-rate and vintage analysis
- Model validation and back-testing of staging criteria
- IFRS 7 credit risk disclosures and loss allowance reconciliation
- Earnings management through loan loss provisioning and staging manipulation