## Lack of Exchangeability and Foreign Exchange Disclosures


### Scope and Purpose

This topic covers how an entity decides whether one currency can be exchanged for another and what rate it uses when it cannot. It also covers the disclosures that tell users how foreign-currency exposures and exchange restrictions affect the financial statements.

- **Under IFRS**, the governing text is IAS 21 *The Effects of Changes in Foreign Exchange Rates* as amended by *Lack of Exchangeability*, issued in August 2023. Related requirements sit in IFRS 7, IFRS 12, IAS 7, IAS 1, IAS 36, and IFRS 13.
- **Under US GAAP**, the main texts are ASC 830 *Foreign Currency Matters* and ASC 810 for consolidation. For SEC registrants, Regulation S-X and the MD&A requirements of Regulation S-K also apply.

In forensic work the subject matters because the rate chosen for a non-exchangeable currency is a **management estimate**. A rate that is too favourable overstates the reporting-currency value of assets, understates losses, and can conceal trapped cash. The disclosures are the main check on that estimate. Paragraph references are indicative, and wording and behaviour may vary by edition, jurisdiction, and local adoption.

### Foundational Concepts Refresher

- **Spot exchange rate**: the rate for immediate delivery. The **closing rate** is the spot rate at the end of the reporting period.
- **Monetary items**: units of currency held, plus assets and liabilities settled in a fixed or determinable number of currency units. They are retranslated at the closing rate, with the difference taken to profit or loss.
- **Translation of a foreign operation**: assets and liabilities are translated at the closing rate and income and expenses at transaction-date rates (an average rate is often used as an approximation). The difference is recognised in OCI and accumulates in the foreign currency translation reserve (FCTR), called the cumulative translation adjustment (CTA) under US GAAP.
- **Exchange controls**: legal or regulatory limits on obtaining foreign currency or remitting it abroad. Typical forms are central-bank allocation of foreign currency, approval requirements for dividends or loan repayments, and mandatory surrender of export proceeds.
- **Multiple or parallel rates**: an official rate, one or more auction or secondary-market rates, and an informal or parallel rate can coexist. The official rate may be quoted while little or no foreign currency can actually be bought at it.
- **Non-deliverable forward (NDF)**: a derivative settled in a freely convertible currency, not in the restricted one. It is sometimes used as an observable market indicator for restricted currencies.
- **Hyperinflation** often accompanies exchange restrictions, but the two are separate assessments. A currency can be non-exchangeable without the economy being hyperinflationary, and the reverse.

The reporting-currency value of a foreign-currency amount depends on which rate is used. With rates quoted as units of local currency per one unit of reporting currency ($S$ in LC per USD):

$$V_{USD}=\frac{M_{LC}}{S}$$

The percentage gap between an estimated rate and an official rate, and the implied reduction in value if the official rate is used instead of the estimate, are:

$$Gap=\frac{S_{est}}{S_{off}}-1 \qquad Overstatement=1-\frac{S_{off}}{S_{est}}$$

A relative purchasing-power-parity adjustment, one possible estimation approach, is:

$$S_t=S_0\times\frac{1+\pi_{LC}}{1+\pi_{FC}}$$

where $\pi_{LC}$ and $\pi_{FC}$ are cumulative inflation in the local and foreign currencies since the date $S_0$ was last considered reliable [Inference: purchasing power parity is a long-run tendency and can track short-run rates poorly].

### Exchangeability under IAS 21

#### Background

Before the amendments, IAS 21 specified the rate to use when exchangeability was only temporarily lacking, namely the first subsequent rate at which an exchange could be made. It did not address what to do when the lack of exchangeability was not temporary. The amendments replaced that gap with a defined assessment and an estimation objective. [rsm](https://www.rsm.global/australia/insights/ifrs-news/lack-exchangeability-amendments-ias-21)[rcgt](https://www.rcgt.com/app/uploads/2023/08/alert_2023-08_lack-of-exchangeability_p.pdf)

#### Definition and Assessment (IAS 21.8A–8C and Application Guidance)

A currency is **exchangeable** into another currency when the entity can obtain the other currency, at the measurement date and for a specified purpose, on both of these conditions:

1. The exchange can be completed within a time frame that allows for a normal administrative delay.
2. It can be done through a market or exchange mechanism in which an exchange transaction would create **enforceable rights and obligations**.

If the entity can obtain no more than an **insignificant amount** of the other currency, the currency is **not exchangeable** for that purpose.

**Key Points**

- The assessment is made **at each measurement date** and **for a specified purpose**. A currency may be exchangeable for one purpose, such as paying for imports, and not for another, such as remitting dividends.
- Normal administrative delay means the delay that ordinarily applies. Unusually long waiting lists or queues for foreign currency can indicate lack of exchangeability.
- An exchange mechanism that gives no enforceable rights (for example, informal arrangements) does not make a currency exchangeable.
- Legal restrictions, market depth, and the ability to obtain the quantity the entity needs all bear on the assessment, and the entity's own intentions or choices do not.
- For translating a foreign operation, the assessment concerns the foreign operation's functional currency relative to the presentation currency [verify specifics against the amended text].
- The IASB expected the assessment to lead to estimation of a spot rate only in a narrow set of circumstances. [iasplus](https://www.iasplus.com/en/publications/global/igaap-in-focus/2023/ias-21/at_download/file/iGAAP%20in%20Focus%20-%20Lack%20of%20Exchangeability.pdf)

### Estimating the Spot Rate When a Currency Is Not Exchangeable

#### Estimation Objective

When a currency is not exchangeable, the entity **estimates the spot rate** at the measurement date. The estimate should be the rate that would have applied to an **orderly transaction between market participants** at the measurement date and that faithfully reflects the prevailing economic conditions.

#### Permitted Approaches

- The amendments give no detailed technique for estimating the rate. An entity may use an observable exchange rate without adjustment, or another estimation technique. [kpmg](https://kpmg.com/be/en/insights/ifrs-insights/lack-of-exchangeability.html)
- **Observable rate without adjustment**: for example, a spot rate for a purpose other than the one for which exchangeability is being assessed, or the first rate at which the entity could obtain the currency for the purpose in question. The rate must still satisfy the estimation objective.
- **Another estimation technique**: for example, starting from an observable rate and adjusting it, or using other economic data (inflation differentials, import and export prices, NDF-implied rates) [Inference: these are illustrative techniques, not a prescribed list].
- The IASB decided not to establish a hierarchy of observable exchange rates. The entity therefore has to document why its chosen rate meets the objective. [pwc](https://www.pwc.ch/en/insights/accounting/filling-the-gap-in-currency-accounting-new-ifrs-requirements-for-lack-of-exchangeability.html)

#### Points Entities Should Document

1. The purpose for which exchangeability was assessed and the evidence that the currency is not exchangeable for that purpose.
2. The set of observable rates considered (official, auction, parallel, NDF) and why each was accepted or rejected.
3. The depth and reliability of each market, including volumes, spreads, and whether transactions create enforceable rights.
4. Any adjustment applied and the data behind it.
5. The consistency of the technique across periods and across group entities.
6. How the estimate is updated and what happens when exchangeability is restored.

#### Decision Flow

```mermaid
flowchart TD
    A[Need spot rate at measurement date] --> B{Exchangeable for the specified purpose?}
    B -- Yes: normal delay and enforceable rights, more than insignificant amount --> C[Use the observable spot rate for that purpose]
    B -- No --> D{Observable rate that meets the estimation objective?}
    D -- Yes --> E[Use that observable rate without adjustment]
    D -- Needs adjustment --> F[Adjust an observable rate or use another technique]
    E --> G[Disclose nature, financial effects, rate used, estimation process and risks]
    F --> G
    C --> H[Normal IAS 21 foreign exchange disclosures]
    G --> I[Reassess exchangeability at every reporting date]
    H --> I
```

### Accounting Consequences of a Non-Exchangeable Currency

| Area | Effect |
| --- | --- |
| Foreign-currency transactions | Initial recognition and retranslation of monetary items use the estimated spot rate. Exchange differences go to profit or loss |
| Foreign operations | Assets and liabilities are translated at the estimated closing rate. Income and expenses use the estimated rates at transaction dates or an average estimated rate. Differences go to OCI and the FCTR |
| Net investment loans | The classification rules for net-investment monetary items are unchanged, but the rate used is the estimate |
| Impairment (IAS 36) | Foreign-currency cash flows are discounted at a rate appropriate to that currency and translated at the spot rate at the date of the value-in-use calculation, which is the estimate if the currency is not exchangeable (IAS 36.54) |
| Fair value (IFRS 13) | Fair values determined in a non-exchangeable currency are translated at the estimated rate. The principal-market and orderly-transaction notions interact with the estimate |
| Expected credit losses (IFRS 9) | Receivables and loans in the restricted currency may carry higher credit and transfer risk, including the risk of being unable to convert proceeds |
| Hedge accounting | Hedges of non-exchangeable currency exposures may rely on NDFs or similar instruments. Eligibility and effectiveness assessments depend on how the hedged item is measured |
| Income taxes (IAS 12) | Deferred tax on translation differences and on restated or remeasured items follows the translated carrying amounts and tax bases |
| Hyperinflation (IAS 29) | If the functional currency is also hyperinflationary, IAS 29 restatement is applied first, and the estimated closing rate is then used for translation |
| First-time adopters (IFRS 1) | Consequential amendments to IFRS 1 align its assessment of exchangeability with the revised IAS 21. [iasplus](https://www.iasplus.com/en/publications/global/igaap-in-focus/2023/ias-21/at_download/file/iGAAP%20in%20Focus%20-%20Lack%20of%20Exchangeability.pdf) |

### IFRS Disclosure Requirements

#### Disclosures Specific to Non-Exchangeability (IAS 21.57A–57B)

When an entity estimates a spot rate because a currency is not exchangeable, it provides information that lets users understand how the lack of exchangeability affects, or is expected to affect, financial performance, financial position, and cash flows. The disclosures cover the nature and financial impact of the lack of exchangeability, the spot rate used, and the estimation process. The full list is: [grantthornton](https://www.grantthornton.com.ph/contentassets/156b3c0d453e44638d02a2b597cea5a8/amendments-to-ias-21---lack-of-exchangeability.pdf)

1. The nature and financial effects of the currency not being exchangeable.
2. The spot exchange rate or rates used.
3. The estimation process.
4. The risks to which the entity is exposed because of the lack of exchangeability.
5. Where a foreign operation is affected, additional information about that operation, such as its name, country, and principal place of business, its nature (subsidiary, joint arrangement, associate, branch), summarised financial information, and any significant restrictions on access to its assets [verify scope against the amended text].

#### Other Relevant IFRS Disclosures

| Source | Content |
| --- | --- |
| IAS 21.51–57 | Exchange differences recognised in profit or loss, net exchange differences in OCI with a reconciliation of the FCTR, functional and presentation currency and the reasons for any change, convenience translations |
| IFRS 7.31–42 | Nature and extent of currency risk, concentrations of risk, and sensitivity analysis to reasonably possible changes in exchange rates |
| IAS 1.122 and 1.125 | Significant judgements (for example, assessing exchangeability and selecting the rate) and sources of estimation uncertainty |
| IAS 7.48 | Significant cash and cash equivalent balances held by the entity that the group cannot use, such as balances subject to exchange controls, with commentary |
| IFRS 12.13 and 12.22 | Significant restrictions on the ability to access or use assets and settle liabilities of the group, including exchange controls |
| IFRS 13 | Valuation techniques and inputs where fair value depends on a non-exchangeable currency |
| IAS 29.39 | If the currency is also hyperinflationary, the index and restatement information |
| IAS 10 | Material post-year-end changes in exchange rates are non-adjusting events requiring disclosure |

### Transition and Effective Date

- The amendments apply to annual periods beginning on or after 1 January 2025, with earlier application permitted. Early application must be disclosed. [kpmg](https://kpmg.com/be/en/insights/ifrs-insights/lack-of-exchangeability.html)
- Comparative information is not restated on initial application. [thomsonreuters](https://www.thomsonreuters.com/en-us/help/statutory-reporting/asia-region/singapore-ifrs-country/v10-cud)
- If the entity has a foreign-currency transaction or a foreign operation in a currency that is not exchangeable at the date of initial application:
  - it translates the affected amounts at the estimated spot rate at that date,
  - it recognises the effect as an adjustment to the opening balance of **retained earnings** for transactions, or to the **cumulative amount of translation differences** in equity for foreign operations.
- Jurisdictions that adopt IFRS through local endorsement may apply different dates or timing, so entities should confirm the local requirements.

### US GAAP: ASC 830 and Related Guidance

#### Rate Selection and the Absence of an Estimation Framework

- US GAAP has no concept of estimating an exchange rate for a non-exchangeable currency, although it requires disclosure of the lack of exchangeability. [kpmg](https://kpmg.com/us/en/articles/2024/q4-2024-new-ifrs-accounting-standards-amendments-are-you-ready.html)
- ASC 830-10-30-3 addresses a **temporary** lack of exchangeability: the first subsequent rate at which exchanges could be made is used. This mirrors the superseded IAS 21 approach.
- Where **more than one rate** is available, ASC 830 directs the entity to use the rate applicable to the specific transaction (for example, the rate at which settlement could occur). For translation of statements, the rate applicable to dividend remittances is generally relevant [verify paragraph references for the facts].
- Exchange restrictions that are not temporary are handled through judgement, consistent with the SEC staff's expectations for registrants.

#### Consolidation Consequences (ASC 810)

- ASC 810-10-15-10 states that a majority-owned subsidiary is not consolidated where control does not rest with the majority owner. Its examples include operating under foreign exchange restrictions, controls, or other governmental uncertainties so severe that they cast significant doubt on the parent's ability to control the subsidiary.
- Deconsolidation, if it occurs, produces a gain or loss and requires careful valuation of any retained interest or cost-method investment. Some multinationals have deconsolidated operations in countries with severe controls [verify specific facts for any named company].

#### Disclosure Requirements (ASC and SEC)

| Source | Content |
| --- | --- |
| ASC 830-20-50-1 | Aggregate transaction gain or loss included in net income for the period |
| ASC 830-30-45-12 | Analysis of changes in the CTA |
| ASC 830-20-50-2 | Material rate changes after the date of the financial statements and their effects where practicable |
| ASC 275-10-50 | Risks and uncertainties, including significant concentrations and vulnerability from them |
| Regulation S-X 4-08(e) and Schedule I (Rule 12-04) | Restrictions on dividends and, where restricted net assets of consolidated subsidiaries exceed 25% of consolidated net assets, condensed parent-only information |
| Regulation S-K Item 303 | MD&A discussion of known trends, uncertainties, liquidity, and the effects of exchange controls and foreign cash |
| Regulation S-K Item 105 | Risk factors relating to currency controls and devaluation |

### Comparison of IFRS and US GAAP

| Aspect | IFRS (IAS 21 as amended) | US GAAP (ASC 830) |
| --- | --- | --- |
| Definition of exchangeability | Defined (administrative delay, enforceable rights, insignificant amount) | No codified definition |
| Rate when not exchangeable | Estimate a spot rate that meets the estimation objective | No estimation framework. Temporary lack uses the first subsequent rate (ASC 830-10-30-3) |
| Rate hierarchy | None. Entity documents its judgement | Rate applicable to the transaction or remittance |
| Specific disclosures | IAS 21.57A–57B | Not prescriptive. Covered by ASC 275, ASC 830, and SEC requirements |
| Transition | Prospective with equity adjustment, no comparative restatement | Not applicable |
| Consolidation consequence | IFRS 10 control assessment | ASC 810-10-15-10 foreign exchange restrictions example |
| Hyperinflation interplay | IAS 29 restatement then translation | Remeasurement if highly inflationary |

### Worked Examples

#### Example 1: Translating a Subsidiary When the Official Rate Is Not Obtainable

**Facts**

- Parent P (USD functional and presentation) owns Subsidiary S, whose functional currency is the XCU.
- The official rate is XCU 100 per USD. At 31 December, the central bank allocates only an insignificant amount of USD, so the XCU is not exchangeable for the purpose of settling imports or remitting dividends.
- A legal but thin parallel market trades at XCU 180 per USD. NDFs imply XCU 170 per USD. Management documents that the parallel market is shallow and that the NDF is the more reliable indicator, and estimates a closing rate of XCU 175.
- S's net assets are XCU 90,000,000.

**Calculation**

| Basis | Rate (XCU per USD) | Net assets (USD) |
| --- | --- | --- |
| Official | 100 | 900,000 |
| Parallel | 180 | 500,000 |
| NDF-implied | 170 | 529,412 |
| Estimated closing rate | 175 | 514,286 |

- Gap of estimate over official: $\frac{175}{100}-1=75\%$.
- Overstatement if the official rate were used: $1-\frac{100}{175}=42.9\%$.
- The difference in reported net assets between the official rate and the estimate is $900{,}000-514{,}286=385{,}714$.

**Output**

- Net assets are translated at the estimated rate of 175 (USD 514,286). Translation differences go to OCI and the FCTR, and the disclosure requirements apply.

#### Example 2: Retranslating a Monetary Receivable

**Facts**

- P holds a receivable of XCU 20,000,000 from a customer in the restricted country. The estimated spot rate was XCU 120 per USD at the start of the period and XCU 175 at the end.

**Calculation**

- Opening USD value: $\frac{20{,}000{,}000}{120}=166{,}667$.
- Closing USD value: $\frac{20{,}000{,}000}{175}=114{,}286$.
- Exchange loss: $166{,}667-114{,}286=52{,}381$, recognised in profit or loss.

The entity also assesses expected credit losses and the risk that the proceeds cannot be converted or transferred.

#### Example 3: Initial Application on 1 January 2025

**Facts**

- Subsidiary S's currency was non-exchangeable at 1 January 2025. P had previously used the official rate of XCU 100 per USD. At the date of initial application, P estimates XCU 150 per USD. S's net assets are XCU 60,000,000.

**Calculation**

- At the previous rate: $\frac{60{,}000{,}000}{100}=600{,}000$.
- At the estimated rate: $\frac{60{,}000{,}000}{150}=400{,}000$.
- Adjustment: $-200{,}000$, recognised in the cumulative translation differences within equity. Comparatives are not restated.

#### Example 4: Sensitivity Disclosure

**Facts**

- P has a net monetary exposure of XCU 30,000,000 translated at the estimated rate of 175.

**Calculation**

| Scenario | Rate | Value (USD) | Change |
| --- | --- | --- | --- |
| Base | 175.0 | 171,429 |  |
| Estimated rate 10% higher | 192.5 | 155,844 | -15,584 |
| Estimated rate 10% lower | 157.5 | 190,476 | +19,048 |

The entity discloses the range of reasonably possible rates and the effect on the reported amounts as part of its estimation-uncertainty and currency-risk disclosures.

### Illustration: Spectrum of Candidate Rates

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 300" width="780" height="300" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Candidate Exchange Rates for a Non-Exchangeable Currency (svg_diagram)</title>
<rect x="0" y="0" width="780" height="300" fill="#ffffff" stroke="#cccccc" />
<text x="390" y="26" text-anchor="middle" font-size="16" font-weight="bold" fill="#111111">Candidate Exchange Rates for a Non-Exchangeable Currency (svg_diagram)</text>
<line x1="60" y1="170" x2="740" y2="170" stroke="#333333" stroke-width="2" marker-end="url(#ax)" />
<text x="400" y="270" text-anchor="middle" fill="#111111">XCU per USD (higher number means weaker XCU)</text>
<line x1="170" y1="160" x2="170" y2="180" stroke="#333333" stroke-width="2" />
<text x="170" y="198" text-anchor="middle" fill="#111111">100</text>
<rect x="100" y="90" width="140" height="50" rx="6" fill="#e8f0fe" stroke="#1a56db" />
<text x="170" y="112" text-anchor="middle" font-weight="bold" fill="#111111">Official rate</text>
<text x="170" y="130" text-anchor="middle" fill="#111111">not obtainable</text>
<line x1="555" y1="160" x2="555" y2="180" stroke="#333333" stroke-width="2" />
<text x="555" y="198" text-anchor="middle" fill="#111111">170</text>
<rect x="470" y="50" width="130" height="50" rx="6" fill="#f3e8ff" stroke="#7e22ce" />
<text x="535" y="72" text-anchor="middle" font-weight="bold" fill="#111111">NDF-implied</text>
<text x="535" y="90" text-anchor="middle" fill="#111111">market indicator</text>
<line x1="583" y1="160" x2="583" y2="180" stroke="#b45309" stroke-width="3" />
<text x="583" y="224" text-anchor="middle" font-weight="bold" fill="#111111">175</text>
<rect x="505" y="232" width="156" height="28" rx="6" fill="#fff4e5" stroke="#b45309" />
<text x="583" y="251" text-anchor="middle" fill="#111111">Management estimate</text>
<line x1="610" y1="160" x2="610" y2="180" stroke="#333333" stroke-width="2" />
<text x="610" y="198" text-anchor="middle" fill="#111111">180</text>
<rect x="620" y="90" width="120" height="50" rx="6" fill="#e6f4ea" stroke="#188038" />
<text x="680" y="112" text-anchor="middle" font-weight="bold" fill="#111111">Parallel market</text>
<text x="680" y="130" text-anchor="middle" fill="#111111">thin, legal</text>
</svg>

### Quality of Disclosure: Illustrative Wording

The following is an illustrative note structure and not authoritative wording:

- **Nature and effect**: "The functional currency of Subsidiary S, the XCU, was not exchangeable into the US dollar at 31 December for the purposes of settlement and remittance, because the central bank made only insignificant amounts of US dollars available at the official rate. As a result, the Group translated S's results and financial position at an estimated rate."
- **Rate used and process**: "The Group estimated a closing rate of XCU 175 per US dollar using NDF-implied rates, adjusted for the depth of the parallel market. The official rate was XCU 100 per US dollar."
- **Effect**: "Using the estimated rate reduced the carrying amount of S's net assets by USD 385,714 relative to the official rate and was recognised in OCI."
- **Risks**: "The Group is exposed to further devaluation, to restrictions on dividend remittance, and to the risk that cash held in XCU of USD 120,000 cannot be converted."
- **Sensitivity**: "A 10% change in the estimated rate would change the reported net monetary exposure by approximately USD 15,584 to USD 19,048."

### Forensic Perspective

#### Incentives and Manipulation Patterns

- **Rate shopping**: choosing the official rate when it flatters reported assets, or the parallel rate when it avoids a gain on a liability, without a consistent documented basis.
- **Retaining an unobtainable official rate** to avoid impairments, translation losses, and covenant breaches.
- **Inconsistent rates across group entities** that hold similar balances or exposures.
- **Delayed or selective assessment of exchangeability**: concluding the currency is exchangeable because some trivial amounts could be converted.
- **Trapped cash hidden in cash equivalents**: presenting restricted local-currency balances as freely available liquidity, or omitting the IAS 7.48 commentary.
- **Dividend and intercompany settlement timing**: using intercompany loans, management fees, or royalties to extract value at advantageous rates, and thereby shifting exchange differences between profit or loss and OCI.
- **Deconsolidation or consolidation choices** that move losses off the group statements.
- **Non-GAAP and constant-currency metrics** that remove the effect of devaluation from commentary.
- **Reliance on inactive markets**: using a thin or unreliable parallel or NDF quote because it supports the preferred outcome.

#### Red Flags

1. The accounts use an official rate while treasury, tax, or procurement records show actual conversions at materially different rates.
2. The estimation process is undocumented, or the rate changes between periods without an explanation.
3. The disclosure omits the rate used, the process, or the risks, although the group has material balances in a restricted currency.
4. Cash balances in the restricted country are large relative to what has been remitted historically.
5. Different group entities apply different rates to the same currency.
6. Foreign operations in affected countries show declining reported margins that diverge from local-currency operating data.
7. Management commentary stresses local-currency growth while the reporting-currency result is falling.
8. Impairment is rare despite sharp local-currency depreciation against the reporting currency.
9. Dividends or loan repayments from the affected subsidiary are repeatedly delayed or blocked.

#### Forensic Procedures

1. Obtain central-bank rules, auction results, and bank confirmations to evidence what could actually be converted, in what amount, and with what delay.
2. Build a table of all candidate rates (official, auction, parallel, NDF) at each measurement date and compare them with the rate applied.
3. Recompute translated balances and exchange differences under the applied rate and under alternatives.
4. Review the estimation memo for objective, consistency, and evidence of how the rate was updated.
5. Test restricted-cash disclosures against bank statements and remittance history.
6. Compare accounting positions with tax filings, transfer pricing documents, and covenant calculations.
7. Review the control assessment for subsidiaries operating under severe controls, including the consolidation conclusion.

**Example 5: Screening Script for Applied Rates**

```python
import pandas as pd

def rate_gap_screen(df: pd.DataFrame, tolerance: float = 0.15) -> pd.DataFrame:
    """
    df columns: entity, applied_rate, official_rate, parallel_rate, ndf_rate
    Rates are quoted as local currency per 1 unit of reporting currency.
    Flags entities whose applied rate deviates from the median of the benchmark
    rates by more than the tolerance (a screening parameter, not a standard).
    """
    out = df.copy()
    benchmarks = ["official_rate", "parallel_rate", "ndf_rate"]
    out["bench_median"] = out[benchmarks].median(axis=1, skipna=True)
    out["dev_vs_median"] = out["applied_rate"] / out["bench_median"] - 1
    out["gap_official_vs_median"] = out["bench_median"] / out["official_rate"] - 1
    out["flag"] = out["dev_vs_median"].abs() > tolerance
    return out

data = pd.DataFrame({
    "entity": ["S1", "S2"],
    "applied_rate": [100.0, 172.0],
    "official_rate": [100.0, 100.0],
    "parallel_rate": [180.0, 180.0],
    "ndf_rate": [170.0, 170.0],
})
print(rate_gap_screen(data))
```

**Output**

| entity | bench_median | dev_vs_median | gap_official_vs_median | flag |
| --- | --- | --- | --- | --- |
| S1 | 170.0 | -41.2% | 70.0% | True |
| S2 | 170.0 | +1.2% | 70.0% | False |

A flagged entity requires inquiry, not a conclusion. S1 applied a rate far lower (in local currency per reporting currency) than the benchmarks, which overstates the reporting-currency value of local-currency assets. The tolerance is an illustrative screening parameter.

### Common Errors and Misconceptions

1. Assuming that an official rate is always the spot rate. If the entity can obtain only an insignificant amount of currency at that rate, the currency may not be exchangeable.
2. Performing the exchangeability assessment once instead of at each measurement date and for each purpose.
3. Treating the unadjusted parallel-market rate as automatically correct. The rate must meet the estimation objective and the market must be reliable.
4. Assuming a hierarchy of rates exists in the amended standard. It does not, which puts more weight on documentation.
5. Restating comparatives on initial application of the amendments.
6. Omitting the disclosures about risks, the estimation process, and affected foreign operations.
7. Treating exchange restrictions as relevant only to translation and ignoring IAS 7.48, IFRS 12.13, impairment, expected credit losses, and the control assessment.
8. Applying IFRS concepts to US GAAP reporting, which has no estimation framework, or the reverse.
9. Confusing non-exchangeability with hyperinflation. They are separate assessments and may both apply.

**Conclusion**

Lack of exchangeability turns a mechanical translation step into a judgement that can move reported assets, profit or loss, OCI, and liquidity messages. Under IFRS, the amended IAS 21 supplies a definition of exchangeability, an estimation objective for the spot rate, and targeted disclosures, without a rate hierarchy. US GAAP offers no estimation framework and relies on rate selection by transaction type, consolidation judgement, and SEC disclosure. For preparers, reviewers, and forensic examiners, the key evidence is the documented basis for the rate, consistency across the group, reconciliation to what could actually be converted, and complete disclosure of effects, risks, and restricted cash. Behaviour and requirements may vary by framework version, jurisdiction, and facts, and should be confirmed against the standards in force.

**Related Topics**

- Hyperinflationary economies under IAS 29 and ASC 830
- Net investment in foreign operations and intragroup loans
- Functional currency determination and indicators
- Translation of foreign operations and the FCTR roll-forward
- Hedge accounting for foreign currency exposures, including non-deliverable forwards
- IAS 36 impairment testing for cash-generating units in restricted-currency economies
- Control assessment and deconsolidation under IFRS 10 and ASC 810
- Restricted cash, trapped cash, and liquidity disclosures (IAS 7, IFRS 12, SEC MD&A)
- Fraud risk assessment and earnings management detection in multinational groups