## Hedge Accounting Eligibility under IFRS 9 and ASC 815

<syllabot_broad_topic/>

### Purpose and Scope

This reference covers the conditions an entity must meet before it may apply hedge accounting under two frameworks:

- **IFRS 9 *Financial Instruments*, Chapter 6** (IASB), together with the disclosure requirements of IFRS 7.
- **ASC 815 *Derivatives and Hedging*** (FASB, US GAAP), mainly Subtopics 815-20 (general hedging criteria), 815-25 (fair value hedges), 815-30 (cash flow hedges) and 815-35 (net investment hedges).

It also gives a forensic accounting view of where eligibility is most often misapplied or manipulated.

**Concept refresher: hedge accounting.** Derivatives are normally measured at fair value through profit or loss (P&L). The exposure being hedged is often measured differently: at amortised cost, not yet recognised (a forecast transaction), or through other comprehensive income (OCI). That creates an *accounting mismatch*: the economic offset exists but the reported earnings do not show it. Hedge accounting is an elective override that changes the timing or location of recognition so the offset appears in the same period or line item. Because it is elective and rule-bound, eligibility testing is where preparers, auditors and forensic examiners focus.

**Key Points**

- Hedge accounting is a **voluntary** designation under both frameworks, and it applies **prospectively** from designation. It cannot be applied retroactively to gains already earned.
- Both frameworks use three gates: (1) eligible instruments, items and risks; (2) formal designation and documentation at inception; (3) effectiveness requirements.
- IFRS 9 is **principles-based**: economic relationship, credit risk not dominant, and a hedge ratio consistent with risk management. It has no numeric bright line.
- ASC 815 is **rules-based**: "highly effective" expectation, a long list of ineligible items, and specific methods (shortcut, critical terms match, portfolio layer).
- Key differences: risk components of non-financial items, net positions, voluntary discontinuation, treatment of ineffectiveness, and HTM interest rate risk.
- Both frameworks are moving. See the status section below for what was current as of November 2026.

---

### Governing Standards and Current Status (as of November 2026)

| Aspect | IFRS 9 (Chapter 6) | ASC 815 |
| --- | --- | --- |
| Issuer | IASB | FASB |
| Hedge types | Fair value, cash flow, net investment in a foreign operation | Fair value, cash flow, net investment (foreign currency hedges) |
| Policy choice | May continue IAS 39 hedge accounting instead of Chapter 6 (para 7.2.21) | Single model |
| Macro/portfolio hedging | Excluded from Chapter 6; IAS 39 portfolio fair value hedge of interest rate risk may be retained | Portfolio layer method (ASU 2017-12, extended by ASU 2022-01) |
| Disclosure | IFRS 7 paras 21A–24G | ASC 815-10-50 |

**Recent and pending developments**

- The IASB published the Exposure Draft *Risk Mitigation Accounting* on 3 December 2025, proposing amendments to IFRS 9 and IFRS 7 for dynamic interest rate risk management in portfolios. [bdo](https://www.bdo.global/en-gb/insights/ifrs-and-corporate-reporting/2025/iasb-publishes-exposure-draft-risk-mitigation-accounting)
- The IASB lengthened that Exposure Draft's comment period to 30 November 2026. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/june/cmac-gpf/ap1a-iasb-update.pdf)
- The proposed model is described as neither fair value nor cash flow hedge accounting, and as an alternative accounting policy to hedge accounting. [forvismazars](https://www.forvismazars.com/uk/en/insights/financial-and-corporate-reporting-updates/ifrs-9-risk-mitigation-accounting-proposals)
- Summaries of the proposals indicate they would replace the IAS 39 requirements, which would be withdrawn. This remains a proposal and may change. [charteredaccountantsanz](https://www.charteredaccountantsanz.com/news-and-analysis/news/risk-mitigation-accounting-a-new-way-to-account-for-dynamic-hedging-risk)
- The IASB work plan lists a Request for Information for the post-implementation review of IFRS 9 hedge accounting as expected in Q3 2026. [Unverified: whether it has been published as of this writing.] [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/june/cmac-gpf/ap1a-iasb-update.pdf)
- IFRS 9 was also amended for *Contracts Referencing Nature-dependent Electricity* (issued December 2024, effective for annual periods beginning on or after 1 January 2026). It eases hedge designation for variable-volume renewable electricity contracts, for example certain virtual power purchase agreements.
- ASC 815 changes (details follow in the ASC 815 section):
  - **ASU 2017-12** (targeted hedging improvements).
  - **ASU 2022-01** (portfolio layer method).
  - **ASU 2025-09** (hedge accounting improvements).
  - A proposed ASU issued 17 June 2026 targeting interest rate risk of held-to-maturity (HTM) debt securities, the SOFR benchmark definition, and net investment hedge instruments, with comments due 17 August 2026. [crowe](https://www.crowe.com/insights/take-into-account/fasb-proposes-new-updates-to-hedge-accounting-in-asc-815)
- Reference rate reform relief under ASC 848 had a sunset of 31 December 2024 and is no longer available for new elections.
- The EU has endorsed IFRS 9 but retains a carve-out of IAS 39 for portfolio hedging of core demand deposits. Jurisdictional endorsement may affect which model applies.

---

### Eligibility Architecture: The Three Gates

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 340" width="100%" role="img" aria-label="Three eligibility gates for hedge accounting under IFRS 9 and ASC 815">
<title>Hedge Accounting Eligibility Gates (svg_diagram)</title>
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Hedge Accounting Eligibility Gates (svg_diagram)</text>
<rect x="15" y="40" width="260" height="46" rx="8" fill="#bbdefb" stroke="#1565c0" stroke-width="1.5" />
<text x="145" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0d2a4a">Gate 1: Eligible Components</text>
<rect x="320" y="40" width="260" height="46" rx="8" fill="#c8e6c9" stroke="#2e7d32" stroke-width="1.5" />
<text x="450" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#123d16">Gate 2: Designation and Documentation</text>
<rect x="625" y="40" width="260" height="46" rx="8" fill="#ffe0b2" stroke="#ef6c00" stroke-width="1.5" />
<text x="755" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5a2c00">Gate 3: Effectiveness</text>
<line x1="275" y1="63" x2="318" y2="63" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<line x1="580" y1="63" x2="623" y2="63" stroke="#37474f" stroke-width="2" marker-end="url(#arr)" />
<rect x="15" y="100" width="260" height="225" rx="8" fill="#f5f9ff" stroke="#1565c0" />
<text x="27" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0d2a4a">IFRS 9</text>
<text x="27" y="143" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">FVTPL derivatives; FX-only non-derivatives</text>
<text x="27" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">External-party contracts only</text>
<text x="27" y="177" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Risk components incl. non-financial items</text>
<text x="27" y="194" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Net positions and layers permitted</text>
<text x="27" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#0d2a4a">ASC 815</text>
<text x="27" y="244" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Derivatives; non-derivatives for FX only</text>
<text x="27" y="261" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">HTM interest rate risk barred (today)</text>
<text x="27" y="278" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Non-financial: FX, whole item, or specified</text>
<text x="27" y="295" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">components (broadened by ASU 2025-09)</text>
<rect x="320" y="100" width="260" height="225" rx="8" fill="#f4fbf4" stroke="#2e7d32" />
<text x="332" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#123d16">IFRS 9</text>
<text x="332" y="143" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Formal designation at inception</text>
<text x="332" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Risk objective and strategy</text>
<text x="332" y="177" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Instrument, item, risk, hedge ratio</text>
<text x="332" y="194" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Sources of ineffectiveness</text>
<text x="332" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#123d16">ASC 815</text>
<text x="332" y="244" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Contemporaneous formal documentation</text>
<text x="332" y="261" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Risk objective, item, instrument, risk</text>
<text x="332" y="278" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Effectiveness method; shortcut or</text>
<text x="332" y="295" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">critical-terms-match election</text>
<rect x="625" y="100" width="260" height="225" rx="8" fill="#fff8ef" stroke="#ef6c00" />
<text x="637" y="124" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a2c00">IFRS 9</text>
<text x="637" y="143" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Economic relationship exists</text>
<text x="637" y="160" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Credit risk does not dominate</text>
<text x="637" y="177" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Hedge ratio = ratio actually used</text>
<text x="637" y="194" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Prospective assessment; rebalancing</text>
<text x="637" y="225" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#5a2c00">ASC 815</text>
<text x="637" y="244" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Expected to be highly effective at inception</text>
<text x="637" y="261" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Ongoing: qualitative allowed if facts</text>
<text x="637" y="278" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">support; quantitative if circumstances</text>
<text x="637" y="295" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">change; voluntary dedesignation allowed</text>
</svg>

---

### IFRS 9 Eligibility

#### Eligible Hedging Instruments

| Instrument | Eligible? | Notes |
| --- | --- | --- |
| Derivative measured at FVTPL | Yes | Except certain written options (see below) |
| Non-derivative financial asset or liability at FVTPL | Yes | Excludes liabilities designated at FVTPL where own-credit changes go to OCI |
| Non-derivative financial instrument (not FVTPL) | **FX risk only** | The FX risk component may be the hedging instrument, for example foreign-currency debt in a net investment hedge. It cannot be an equity investment at FVOCI. |
| Written option | Generally no | Only if designated to offset a purchased option, including one embedded in another instrument. A combination that is in effect a **net written option** at designation is ineligible (paras 6.2.5–6.2.6). |
| Contract with a party inside the reporting entity | No | Only external-party contracts qualify (para 6.2.3). Intragroup exposures are handled through special hedged-item rules. |

**Designation granularity (para 6.2.4).** The whole instrument must be designated, with these permitted exceptions:

- Separating the intrinsic value and time value of an option, designating only the intrinsic value change.
- Separating the spot and forward elements of a forward contract, or the foreign currency basis spread.
- A **proportion** of the entire instrument (for example 60% of the notional).

A change in fair value arising from only part of the instrument's remaining life cannot be designated. A combination of derivatives, or of derivatives and eligible non-derivatives, may be jointly designated.

#### Eligible Hedged Items

A hedged item must be **reliably measurable** and must be one of the following:

- A recognised asset or liability.
- An unrecognised firm commitment.
- A **highly probable** forecast transaction. "Highly probable" is a higher threshold than "more likely than not".
- A net investment in a foreign operation.

The item may be a single item, a group, or a component of either. It must involve a party **external** to the reporting entity, with limited exceptions:

- The FX risk of an intragroup monetary item whose exchange differences are not fully eliminated on consolidation.
- A highly probable forecast intragroup transaction in a non-functional currency whose FX risk affects consolidated profit or loss.

An **aggregated exposure**, such as a forecast commodity purchase combined with a derivative that converts its currency, can itself be a hedged item. Equity instruments measured at FVOCI are eligible hedged items for fair value hedges, with the hedging gains and losses recognised in OCI and never recycled.

#### Eligible Risks and Components (para 6.3.7)

IFRS 9 lets an entity hedge only part of an item's exposure:

- **Risk components**: a separately identifiable and reliably measurable component of the price or cash flow, for example a benchmark interest rate, or a crude-oil price component in jet fuel pricing. This applies to **non-financial** items as well as financial ones.
- **Selected contractual cash flows**, for example only the first five years of interest on a ten-year bond.
- **Nominal components**: a proportion of the item, or a **layer** (for example the bottom 100 of 500 in forecast sales).

For financial items, inflation and similar risks qualify as components only under conditions, such as being contractually specified.

#### Qualifying Criteria (para 6.4.1)

All three must be satisfied for hedge accounting to apply:

1. The relationship consists only of eligible hedging instruments and eligible hedged items.
2. At inception there is **formal designation and documentation** of the relationship and the entity's risk management objective and strategy. The documentation covers the instrument, item, nature of risk, and how effectiveness will be assessed, including sources of ineffectiveness and how the hedge ratio is determined.
3. The relationship meets **all** effectiveness requirements:
   - An **economic relationship** exists between hedged item and hedging instrument.
   - The effect of **credit risk** does not *dominate* the value changes.
   - The **hedge ratio** equals the ratio the entity actually uses for risk management. The entity must not intentionally weight the ratio to create ineffectiveness that yields an accounting outcome inconsistent with the purpose of hedge accounting.

#### Assessing the Economic Relationship

IFRS 9 prescribes no method and no numeric threshold. The assessment is **prospective only**, with no retrospective 80–125% test. Common approaches:

- **Qualitative**, when critical terms (notional, maturity, underlying, settlement dates) match.
- **Quantitative**: dollar-offset, regression, variance reduction, or scenario analysis.

#### Rebalancing and Discontinuation

- **Rebalancing (para 6.5.5)**: if the risk management objective is unchanged but the hedge ratio no longer meets it, the entity **must** adjust the quantities (rebalance). Rebalancing preserves the relationship rather than ending it.
- **Discontinuation (para 6.5.6)**: allowed only prospectively, and only when the relationship stops meeting the qualifying criteria after rebalancing, or the risk management objective changes, or the instrument expires or is sold. **Voluntary** discontinuation while the objective is unchanged is not permitted.
- For a cash flow hedge, the cash flow hedge reserve (CFHR) stays in equity if the hedged future cash flows are still expected to occur. It is reclassified immediately if they are no longer expected.

#### Accounting Models and Cost of Hedging

- **Fair value hedge**: hedging gain or loss goes to P&L. The hedged item's carrying amount is adjusted for the hedged risk, and the adjustment is recognised in P&L. For FVOCI equity, both sides go to OCI.
- **Cash flow hedge**: the CFHR is adjusted to the **lower of (in absolute terms)** the cumulative gain or loss on the instrument and the cumulative change in present value of the hedged cash flows. Any excess is ineffectiveness in P&L. When the hedged item results in a **non-financial** asset or liability, the CFHR amount is removed and included directly in its initial cost (a basis adjustment).
- **Net investment hedge**: the effective portion goes to OCI (foreign currency translation reserve) and is recycled on disposal of the foreign operation.
- **Cost of hedging**: the option time value, forward element, or foreign currency basis spread may be excluded from the designation. Amounts are deferred in OCI and released depending on whether the item is *transaction-related* or *time-period related*.

#### Special Eligibility Topics

- **Groups and net positions (para 6.6.1)**: a group is eligible if each item is individually eligible and the items are managed together for risk management. Net positions qualify in defined circumstances, with additional specification requirements for cash flow hedges of net FX positions.
- **Credit exposures (section 6.7)**: an entity hedging credit risk with a credit derivative may designate the credit exposure at FVTPL instead of applying hedge accounting.
- **Own-use contracts (para 2.5)**: a contract to buy or sell a non-financial item may be irrevocably designated at FVTPL to eliminate an accounting mismatch.
- **Nature-dependent electricity (2024 amendments)**: a variable nominal volume of forecast electricity transactions may be designated as the hedged item under conditions.
- **Macro hedging**: IFRS 9 Chapter 6 does not address open portfolios. Entities may continue IAS 39 portfolio fair value hedge accounting for interest rate risk.

```mermaid
flowchart TD
    A["Risk management objective identified"] --> B{"Eligible hedging instrument? External party, FVTPL derivative or FX-risk non-derivative, not a net written option"}
    B -- No --> X["No hedge accounting: apply default measurement"]
    B -- Yes --> C{"Eligible hedged item? Recognised item, firm commitment, highly probable forecast, or net investment; external party; reliably measurable"}
    C -- No --> X
    C -- Yes --> D{"Formal designation and documentation at inception?"}
    D -- No --> X
    D -- Yes --> E{"Economic relationship exists?"}
    E -- No --> X
    E -- Yes --> F{"Credit risk dominates value changes?"}
    F -- Yes --> X
    F -- No --> G{"Hedge ratio equals ratio actually used for risk management?"}
    G -- No --> X
    G -- Yes --> H["Apply fair value, cash flow, or net investment hedge accounting"]
    H --> I{"Hedge ratio no longer meets objective?"}
    I -- Yes, objective unchanged --> J["Rebalance"]
    J --> H
    I -- Objective changed or criteria fail after rebalancing --> K["Discontinue prospectively"]
```

---

### ASC 815 Eligibility

*Paragraph references are for orientation and should be verified against the current Codification.*

#### Threshold: Derivative Definition and Scope

A contract is a derivative if it has (ASC 815-10-15-83):

- An underlying (or underlyings).
- A notional amount or payment provision.
- No initial net investment, or one smaller than required for similar-response contracts.
- Terms that permit or require net settlement, or are readily settleable net.

Scope exceptions apply, such as normal purchases and normal sales, certain insurance contracts, and certain contracts indexed to an entity's own equity. ASU 2025-07 refined certain scope exceptions, including for contracts with underlyings tied to a party's own operations or activities. A contract that falls outside the definition or is scope-excepted cannot be a hedging instrument.

#### Hedge Designations

| Hedge type | Hedged exposure | Where hedge results go |
| --- | --- | --- |
| Fair value hedge | Changes in fair value of a recognised asset or liability or unrecognised firm commitment | Earnings, with a basis adjustment to the hedged item |
| Cash flow hedge | Variability in cash flows of a recognised item or forecasted transaction | OCI, reclassified when the hedged transaction affects earnings |
| Net investment hedge | FX exposure of a net investment in a foreign operation | Cumulative translation adjustment (OCI) |

#### Eligible Hedging Instruments

- **Derivatives** are eligible. Designation is of the instrument in its entirety, or a proportion of it, with exceptions for excluded components such as option time value, forward points, and cross-currency basis spread.
- **Non-derivatives** are eligible **only for FX risk**: net investment hedges and hedges of the FX risk of firm commitments.
- **Written options and net written options.** A written option, or a combination that is a net written option, is not eligible. The tests look at whether a net premium was received, whether terms are symmetrical, and whether the written option's notional exceeds the purchased option's. The exception is a written option that offsets a purchased option embedded in the hedged item. ASU 2025-09 removes the net written option assessment for a compound derivative of a swap plus a written option designated in an interest rate hedge. See the ASU 2025-09 bullets below.
- **External parties**: external derivatives are the general rule. FX-specific provisions allow certain intra-entity derivatives to be used in consolidated statements when offset by external contracts.

#### Eligible Hedged Items and Risks

**Fair value hedges (ASC 815-20-25-12).** The item is a recognised asset or liability, an unrecognised firm commitment, or a portion of either. The portion may be:

- A percentage of the item.
- One or more selected contractual cash flows (including partial-term hedging).
- An embedded put or call.
- The residual value of a lessor's net investment in certain leases.

For **financial** items, the designated risk may be:

- Overall fair value changes.
- A **benchmark interest rate**: the Treasury rate, the OIS rate based on the Fed Funds Effective Rate, the OIS rate based on SOFR, or the SIFMA Municipal Swap Rate. LIBOR has ceased.
- Foreign exchange.
- Credit risk.

For **non-financial** items in a fair value hedge, the designated risk is either overall fair value changes or FX.

**Cash flow hedges (ASC 815-20-25-15).** For a forecasted transaction:

- It must be **probable** ("likely to occur") and described with enough specificity to identify it when it occurs.
- It must involve a party external to the reporting entity and present variability that could affect reported earnings.
- It cannot be remeasured through earnings.
- For a group of transactions, the transactions must share (and after ASU 2025-09, exhibit **similar**) risk exposure.

Variable-rate financial instruments also qualify. For non-financial items, ASU 2017-12 permitted hedging of **contractually specified** components, and ASU 2025-09 broadens this further.

**Ineligible hedged items (ASC 815-20-25-43).** These include:

- Items already **remeasured through earnings** (trading securities, fair value option items), because there is no accounting mismatch.
- An investment accounted for under the **equity method**.
- A noncontrolling interest in a consolidated subsidiary.
- Transactions with owners and an entity's own equity instruments.
- A firm commitment to enter a business combination or acquire or dispose of a subsidiary.
- **Held-to-maturity (HTM) debt securities** for **interest rate** risk and prepayment risk. Only credit risk and FX may currently be designated.

#### Documentation Requirements (ASC 815-20-25-3)

At inception, formal documentation must identify:

- The hedging relationship and the entity's risk management objective and strategy.
- The hedging instrument, the hedged item, and the nature of the risk being hedged.
- For forecasted transactions, the expected timing and quantity.
- How effectiveness will be assessed, and whether the shortcut method or critical terms match will be used.

Absent proper contemporaneous documentation, hedge accounting is not available from inception. Per ASU 2017-12, the **initial prospective effectiveness assessment** may be completed after designation, but no later than the first quarterly effectiveness assessment date.

#### Effectiveness Requirements

- The relationship must be expected to be **highly effective** at inception, and the entity must reassess whenever financial statements are issued or earnings reported (at least quarterly).
- "Highly effective" is not codified numerically. A dollar-offset range of 80–125% and regression thresholds are common practice conventions, not Codification text.
- Under ASU 2017-12, if the initial test shows the hedge is highly effective, later assessments may be **qualitative** when facts and circumstances support it. A quantitative test is required if circumstances change.
- ASU 2017-12 eliminated the requirement to **separately measure and report ineffectiveness** for cash flow hedges. Changes in the hedging instrument's fair value included in the effectiveness assessment go to OCI and are reclassified into the same income statement line as the hedged item.
- Counterparty credit risk must be considered. Perfect-effectiveness assumptions require an evaluation of default risk.

#### Shortcut Method and Critical Terms Match

- **Shortcut method** (815-20-25-102 through 25-111): for an interest rate swap hedging a recognised interest-bearing item, all stated criteria must be met, including matching notional and principal, matching maturities, no off-market swap beyond permitted tolerances, and a compliant floating leg. If the criteria are met, the hedge is assumed perfectly effective. ASU 2017-12 added a fallback: an entity that **documented a long-haul quantitative method at inception** can use it if the shortcut method is later found to have been misapplied, instead of losing hedge accounting.
- **Critical terms match** (forecasted transactions): if the critical terms of the hedging instrument and the forecasted transaction match, the entity may assume perfect effectiveness, subject to the counterparty default consideration. ASU 2017-12 relaxed this for certain forecasted non-financial transactions where timing differs by a small window (up to 31 days [verify against the Codification text]).

#### Portfolio Layer Method

ASU 2017-12 introduced the "last-of-layer" method for closed portfolios of prepayable financial assets, and ASU 2022-01 renamed it the **portfolio layer method**, extended it to multiple layers, and broadened eligible assets. It permits hedging of a layer expected to remain outstanding, ignoring prepayment as to that layer.

#### Discontinuation and Missed Forecasts

- An entity may **voluntarily dedesignate** a hedge prospectively. IFRS 9 prohibits this where the objective is unchanged.
- If a hedged forecasted transaction becomes **probable not to occur** by its original date or within an additional two-month period, amounts in AOCI are generally reclassified to earnings immediately, unless extenuating circumstances apply. A **pattern of missed forecasts** casts doubt on the entity's ability to forecast and can prevent future cash flow hedge accounting for similar transactions.

#### ASU 2025-09, *Hedge Accounting Improvements*

FASB issued ASU 2025-09 on 25 November 2025 to address five issues, intended to let entities achieve and maintain hedge accounting for a greater number of highly effective economic hedges. In summary: [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)

- **Similar risk assessment for cash flow hedges of groups**: the "shared risk exposure" requirement is replaced by a "similar risk exposure" requirement, assessed at inception and throughout the life of the hedge. Group members may be viewed as similar when the derivative is highly effective against each risk, and a qualitative ongoing assessment may be permitted in certain circumstances. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)
- **Choose-your-rate debt**: a cash flow hedge framework for forecasted interest payments on variable-rate borrowings where the borrower can switch both the index and the tenor, with simplifying assumptions allowed. The guidance cannot be applied by analogy to other facts. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)
- **Non-financial forecasted transactions**: eligible pricing components for forecasted purchases and sales can be designated without being contractually specified, subject to criteria that follow the normal purchases and normal sales "clearly and closely related" logic. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)
- **Net written options**: the net written option assessment is removed for a compound derivative of a swap plus a written option designated as the hedging instrument in a cash flow or fair value hedge of interest rate risk. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)
- **Dual hedges of foreign-currency debt**: where the same foreign-currency debt is both a net investment hedging instrument and a fair value hedged item for interest rate risk, the fair value hedge basis adjustment is excluded from the net investment hedge effectiveness analysis, and remeasurement at spot goes to earnings. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)
- **Effective dates**: for public business entities, annual periods beginning after 15 December 2026; for other entities, after 15 December 2027. Early adoption is permitted. Application is prospective, with an election to apply to existing relationships and relief to modify certain critical terms without dedesignation. [rsmus](https://www.rsmus.com/insights/financial-reporting/fasb-issues-asu-hedge-accounting-improvements)

#### Proposed ASU (June 2026)

The 17 June 2026 proposed ASU would allow interest rate risk to be designated as the hedged risk for HTM debt securities in fair value and cash flow hedges, define the SOFR benchmark so any SOFR tenor can be designated (not only the OIS rate), and allow certain float-to-float cross-currency swaps with different reset dates as net investment hedging instruments. The comment deadline was 17 August 2026. [Unverified: any redeliberation or final ASU after that date.] [Inference] If finalised, the HTM amendment would materially affect banks that keep HTM classification but manage interest rate risk. [crowe](https://www.crowe.com/insights/take-into-account/fasb-proposes-new-updates-to-hedge-accounting-in-asc-815)

```mermaid
flowchart TD
    A["Contract or instrument"] --> B{"Meets derivative definition and not scope-excepted?"}
    B -- No --> X["No hedge accounting under ASC 815-20: apply other GAAP"]
    B -- Yes --> C{"Eligible hedging instrument? Not a net written option; non-derivative only for FX"}
    C -- No --> X
    C -- Yes --> D{"Eligible hedged item and designated risk? Not remeasured through earnings, not equity-method, HTM interest rate barred"}
    D -- No --> X
    D -- Yes --> E{"Contemporaneous documentation at inception?"}
    E -- No --> X
    E -- Yes --> F{"Expected to be highly effective, initial prospective assessment?"}
    F -- No --> X
    F -- Yes --> G["Designate fair value, cash flow, or net investment hedge"]
    G --> H{"Ongoing assessment: still highly effective?"}
    H -- Yes --> G
    H -- No --> I["Dedesignate prospectively"]
    G --> J["Entity may voluntarily dedesignate prospectively"]
```

---

### Side-by-Side Comparison

| Topic | IFRS 9 | ASC 815 |
| --- | --- | --- |
| Philosophy | Principles-based, aligned to risk management | Rules-based with detailed criteria and exceptions |
| Hedge accounting election | Optional, prospective | Optional, prospective |
| Documentation | Formal at inception, including hedge ratio and sources of ineffectiveness | Formal, contemporaneous, including effectiveness method |
| Effectiveness test | Economic relationship; credit risk not dominant; hedge ratio | "Highly effective" expectation; qualitative ongoing assessment allowed |
| Numeric bright line | None | None codified (80–125% is practice convention) |
| Retrospective test | None | Retrospective test removed; ongoing reassessment still required |
| Ineffectiveness measurement | Cash flow hedge: lower-of test, excess to P&L | Cash flow hedge: no separate measurement; fair value hedge: inherent in earnings |
| Non-financial risk components | Allowed if separately identifiable and reliably measurable | Fair value hedges: entire item or FX only. Cash flow hedges: contractually specified components, broadened by ASU 2025-09 |
| Net positions | Permitted in defined cases | Not designated per se; portions of gross exposures achieve similar results |
| Layers | Permitted | Portfolio layer method for financial assets (ASC 815-25) |
| HTM or amortised cost interest rate risk | Amortised cost assets can be hedged | HTM debt securities barred today; proposed change pending |
| Equity instruments | FVOCI equity eligible for fair value hedges | Equity-method and FV-NI equity not eligible |
| Written options | Only to offset purchased options; net written options ineligible | Same principle; detailed tests; ASU 2025-09 relief for certain compound derivatives |
| Non-financial hedge basis adjustment | Mandatory for forecast non-financial item purchases | None; AOCI released when item affects earnings |
| Shortcut method | None | Available for qualifying swaps |
| Rebalancing | Required when objective is unchanged | No formal concept; dedesignate and redesignate |
| Voluntary discontinuation | Not allowed while objective unchanged | Permitted prospectively |
| Forecast probability threshold | Highly probable | Probable |
| Portfolio or macro hedging | IAS 39 retained as option; RMA proposed | Portfolio layer method |

---

### Quantitative Tools for Effectiveness and Hedge Ratio

**Hedge ratio** (quantity hedged versus quantity of instrument):

$$HR = \frac{Q_{\text{hedging instrument}}}{Q_{\text{hedged item}}}$$

**Dollar-offset ratio**, commonly benchmarked to 80–125% in practice:

$$DOR = \left|\frac{\Delta FV_{\text{instrument}}}{\Delta FV_{\text{hedged item}}}\right|$$

**Regression** of instrument value changes on hedged item (or hypothetical derivative) value changes:

$$\Delta V_{HI,t} = \alpha + \beta\,\Delta V_{HedgedItem,t} + \varepsilon_t$$

Practice commonly looks for a slope $\beta$ between about $-0.8$ and $-1.25$ (sign depends on how changes are measured), a high $R^2$ (often $\ge 0.80$), and a statistically significant slope. These thresholds are conventions, not Codification or IFRS text.

**Minimum-variance hedge ratio**, a quantitative basis for choosing a risk-management hedge ratio:

$$h^{*} = \rho_{S,F}\,\frac{\sigma_S}{\sigma_F}$$

where $\rho_{S,F}$ is the correlation between spot and futures price changes, and $\sigma_S$ and $\sigma_F$ are their standard deviations.

**IFRS 9 cash flow hedge reserve (lower-of test)**, with both sums taken since inception:

$$CFHR = \min\left(\left|\sum \Delta FV_{\text{instrument}}\right|,\ \left|\sum \Delta PV_{\text{hedged cash flows}}\right|\right)$$

(taking the sign of the instrument's cumulative gain or loss, and only where the two move in opposite directions in the usual way).

---

### Worked Scenarios

**Example: Cash Flow Hedge of a Forecast Foreign Currency Sale**

A USD-functional entity forecasts a highly probable sale of EUR 10,000,000 in six months. It enters a forward contract to sell EUR 10,000,000 at 1.1000 USD/EUR, designating it in a cash flow hedge of the EUR/USD risk (documentation completed at inception). Discounting is ignored for simplicity.

At month 3, the remaining-term forward rate is 1.0700:

- Forward gain: $(1.1000 - 1.0700)\times 10{,}000{,}000 = 300{,}000$ USD.
- Hypothetical derivative change (proxy for the hedged cash flows): 300,000 USD.

At month 6, the spot rate is 1.0500:

- Cumulative forward gain: $(1.1000 - 1.0500)\times 10{,}000{,}000 = 500{,}000$ USD.
- Sale recognised at spot: $1.0500 \times 10{,}000{,}000 = 10{,}500{,}000$ USD.

**Output**

| Date | Entry | Debit (USD) | Credit (USD) |
| --- | --- | --- | --- |
| Month 3 | Derivative asset | 300,000 |  |
|  | OCI (CFHR) |  | 300,000 |
| Month 6 | Derivative asset | 200,000 |  |
|  | OCI (CFHR) |  | 200,000 |
| Month 6 | Cash (forward settlement) | 500,000 |  |
|  | Derivative asset |  | 500,000 |
| Month 6 | Cash or receivable | 10,500,000 |  |
|  | Revenue |  | 10,500,000 |
| Month 6 | OCI (CFHR) | 500,000 |  |
|  | Revenue (reclassification) |  | 500,000 |

Revenue totals 11,000,000 USD, which equals the locked-in rate: $1.10 \times 10{,}000{,}000$.

**Variant: unequal value changes at month 3**

| Case | Instrument change | Hypothetical derivative change | IFRS 9 treatment | ASC 815 (post ASU 2017-12) |
| --- | --- | --- | --- | --- |
| Over-hedge | 320,000 | 300,000 | 300,000 to OCI; 20,000 to P&L | 320,000 to OCI if still highly effective and all components included |
| Under-hedge | 280,000 | 300,000 | 280,000 to OCI; no P&L | 280,000 to OCI |

Forward points or spot-forward components may be excluded from designation under both frameworks, with separate accounting for the excluded amounts.

**Example: Fair Value Hedge of Fixed-Rate Debt**

An entity issues $100,000,000 five-year 4.00% fixed-rate notes and enters a receive-fixed, pay-floating interest rate swap designated as a fair value hedge of the benchmark interest rate component. At the first quarter end, rates rise:

- Swap fair value change: loss of $2,000,000.
- Change in fair value of the notes attributable to the hedged benchmark rate: decrease of $1,900,000 (a gain on the liability).
- Dollar-offset ratio: $\frac{2{,}000{,}000}{1{,}900{,}000} \approx 1.053$, or 105%, within the conventional 80–125% band.

**Output**

| Entry | Debit | Credit |
| --- | --- | --- |
| Interest expense (hedging loss) | $2,000,000 |  |
| Derivative liability |  | $2,000,000 |
| Notes payable (basis adjustment) | $1,900,000 |  |
| Interest expense (hedging gain) |  | $1,900,000 |

Net P&L effect is a $100,000 loss, which is the ineffectiveness. It shows in the same line item (interest expense) under both frameworks. Under ASC 815 the shortcut method could have assumed a zero net result if all criteria were met. Under IFRS 9, no shortcut exists and effectiveness is supported by the economic relationship analysis.

**Example: Rebalancing a Commodity Hedge (IFRS 9)**

An entity hedges 100,000 barrels of jet fuel purchases with Brent futures at a hedge ratio of 0.90 (90,000 barrels of futures). The analysis shows the correlation has weakened and the minimum-variance ratio is now 0.80. The risk management objective is unchanged, so the entity **must rebalance** by reducing the designated futures to 80,000 barrels. The 10,000 barrels removed are no longer part of the relationship, and any ineffectiveness before rebalancing is recognised in P&L. If the objective itself had changed, the entity would discontinue the relationship instead.

**Example: Eligibility Screening Scenarios**

| Scenario | IFRS 9 | ASC 815 |
| --- | --- | --- |
| Pay-fixed swap hedging interest rate risk on a fixed-rate bond held at amortised cost / HTM | Eligible fair value hedge, subject to criteria | Not eligible for interest rate risk if HTM (proposed change pending) |
| Hedge of only the Brent component of jet fuel purchases | Eligible if component is separately identifiable and reliably measurable | Cash flow hedge: eligible if contractually specified (or eligible component after ASU 2025-09); not available in a fair value hedge of inventory |
| Zero-cost collar designated as hedging instrument | Eligible if not a net written option at designation | Eligible if net written option tests are passed |
| Fair value hedge of an equity-method associate's value | Not eligible (FX net investment hedge may be) | Not eligible (net investment hedge may be) |
| Hedge of an entity's own shares | Not eligible | Not eligible |
| Forecast sale that is only "possible" | Not eligible (not highly probable) | Not eligible (not probable) |
| Intragroup monetary item FX risk | Eligible if exchange differences are not fully eliminated on consolidation | Eligible FX cash flow hedge in defined cases |
| Net position of EUR receivables and payables | Net position designation permitted in defined cases | Net position not designated per se; portion of gross exposures may be |
| Voluntary stop of a hedge to avoid a loss | Not permitted if objective unchanged | Permitted prospectively (forensic red flag if frequent) |

---

### Documentation Checklist

| Element | What to capture |
| --- | --- |
| Risk management objective and strategy | Board/treasury policy reference; exposure being managed; why hedging |
| Hedging instrument | Trade ID, counterparty, notional, maturity, key terms, ISDA confirmation, proportion designated |
| Hedged item | Item or group, volume, timing, currency, risk component or layer designated |
| Hedged risk | Specific risk (benchmark rate, FX pair, commodity component); how measured |
| Designation date and hedge type | Date and time; fair value, cash flow, or net investment |
| Effectiveness assessment | Method (qualitative, regression, dollar-offset, critical terms match, shortcut); frequency; hypothetical derivative design |
| Hedge ratio (IFRS 9) | Basis for ratio; rebalancing triggers |
| Sources of ineffectiveness | Credit risk, basis, timing, currency basis, notional mismatches |
| Excluded components | Forward points, time value, basis spread; accounting treatment |
| Probability support (forecasts) | Budgets, contracts, historical forecast accuracy |
| Fallback method (ASC 815 shortcut) | Long-haul method documented at inception |
| Approvals | Preparer, reviewer, authorised approver |

---

### Forensic Accounting Perspective

Hedge accounting converts derivative volatility into smoother earnings or shifts it to OCI, which creates incentives and opportunities for misstatement. Documented regulatory and restatement matters, including well-known cases involving large government-sponsored enterprises in the mid-2000s, have involved failure to meet derivative and hedge accounting criteria, with restatements as a result. Typical patterns include ineligible designations, misapplied shortcut methods, and deficient documentation.

**Red Flags and Examination Procedures**

| Red flag | Why it matters | Examination procedure |
| --- | --- | --- |
| Documentation dated after the designation date, or missing | Hedge accounting is unavailable from inception without contemporaneous documentation | Compare document metadata, approval timestamps, and trade confirmation dates; obtain treasury system audit logs |
| Hindsight designation: derivative designated after seeing gains | Cherry-picking to manage earnings | Reconcile designation dates to trade dates and market moves; test for clustering of designations after favourable moves |
| Frequent dedesignation and redesignation | Voluntary dedesignation under ASC 815 can be used to time gains or losses | Roll-forward of all designations; analyse timing against earnings targets |
| Hedged item is ineligible (equity method, trading assets, HTM interest rate risk) | Mechanically ineligible under ASC 815-20-25-43 | Map each hedged item to its measurement basis and classification |
| Shortcut method used where terms do not match | Perfect effectiveness is assumed without evidence | Recompute terms (notional, repricing, maturity, swap fair value at inception); check for documented long-haul fallback |
| Persistently near-zero ineffectiveness | Possible overreliance on assumptions or understated ineffectiveness | Independently recompute hypothetical derivative changes using external market data |
| Forecast transactions repeatedly missed or deferred, with growing AOCI | Probable/highly probable threshold may be unsupported | Compare forecasts to actuals; test for "pattern of missed forecasts" consequences; examine stale AOCI balances |
| Hedging notional exceeds exposure | Over-hedging or speculative positions | Reconcile hedged exposure to sub-ledgers, contracts, and budgets |
| Net written options hidden in collars or structured swaps | Ineligible instrument | Review term sheets and premium flows; test net written option criteria |
| Counterparty credit deterioration ignored | Credit risk may dominate or defeat perfect-effectiveness assumptions | Review counterparty ratings, CDS spreads, and credit valuation adjustments |
| Derivative valuations unsupported (Level 3 inputs) | Misvaluation distorts both the instrument and effectiveness | Obtain counterparty statements, independent valuations, and model inputs |
| Hedging results in the wrong income statement line | Affects gross margin and EBITDA metrics | Trace reclassifications from AOCI to the same line as the hedged item |
| Related-party counterparties or unusual intermediaries | Sham or off-market hedges | Verify counterparty independence, ISDA agreements, and margin and settlement flows |

**Procedures Summary**

1. Obtain the full hedge inventory and reconcile it to ISDA confirmations, counterparty statements, and the general ledger.
2. Test each designation: instrument eligibility, hedged item eligibility, designated risk, documentation date and content.
3. Re-perform effectiveness assessments, including independently built hypothetical derivatives.
4. Roll forward AOCI or CFHR by hedge and test reclassification timing to earnings.
5. Test forecast reliability using historical forecast-versus-actual analyses.
6. Evaluate controls: segregation of duties between trading, documentation, and accounting; approval workflows; system change controls over hedge designations.
7. Quantify the effect if hedge accounting were disqualified: all derivative fair value changes would flow through earnings, and basis adjustments would be reversed. Evaluate error correction implications under the applicable standards.

---

### Disclosure Requirements (Overview)

- **IFRS 7 (paras 21A–24G)**: risk management strategy; amount, timing and uncertainty of future cash flows (instrument terms, average rates, hedge ratios); effects on the statement of financial position and performance (carrying amounts, ineffectiveness, line items affected); and reconciliations of the CFHR and cost of hedging reserve.
- **ASC 815-10-50**: objectives and strategies for using derivatives; tabular fair values and balance sheet location; gains and losses by hedge type and income statement line; cumulative fair value hedge basis adjustments; and additional disclosures for credit-risk-related contingent features.

---

### Common Pitfalls

- Assuming hedge accounting applies automatically because an economic hedge exists. Designation and documentation at inception are mandatory.
- Confusing IFRS 9's **rebalancing** requirement with ASC 815's dedesignate-and-redesignate approach.
- Applying the shortcut method to relationships that fail one condition, such as an off-market swap, mismatched repricing, or an embedded floor.
- Treating 80–125% as a codified rule under either framework.
- Designating a risk component under ASC 815 for a non-financial fair value hedge, where only the entire item or FX qualifies.
- Ignoring counterparty credit risk when assuming perfect effectiveness.
- Using a net written option as the hedging instrument.
- Forgetting the basis adjustment when an IFRS 9 cash flow hedge ends in a non-financial asset.
- Designating a hedge relationship but failing to maintain the hedged forecast's probability evidence.
- Assuming standards are static. Both frameworks have pending or recent amendments, and jurisdictional endorsement may differ.

---

### Self-Assessment Questions

1. **Q:** Under IFRS 9, can an entity voluntarily stop a hedging relationship that still meets its risk management objective?

   **A:** No. Discontinuation is permitted only when the qualifying criteria are no longer met after rebalancing, or the risk management objective changes.
2. **Q:** An entity holds HTM debt securities and wants to hedge their interest rate risk. Is this eligible today?

   **A:** Under current ASC 815 the answer is no for interest rate risk (only credit and FX). Under IFRS 9, amortised cost assets are eligible hedged items. The FASB proposal from June 2026 would change the US GAAP position if finalised.
3. **Q:** A cash flow hedge's instrument has cumulative gain of 320,000 and the hypothetical derivative's cumulative change is 300,000. What is recorded in OCI under IFRS 9?

   **A:** 300,000, the lower of the two in absolute terms, with 20,000 to P&L.
4. **Q:** What changed for groups of forecasted transactions in cash flow hedges under ASU 2025-09?

   **A:** The shared-risk requirement became a similar-risk requirement, assessed at inception and throughout the hedge.
5. **Q:** Name two documented items a forensic examiner should compare when testing for hindsight designation.

   **A:** The designation documentation date and the trade date, together with market movements between them.

---

**Conclusion**

Hedge accounting eligibility turns on three gates: eligible components, contemporaneous formal documentation, and effectiveness. IFRS 9 aligns eligibility with risk management using principles such as economic relationship and hedge ratio. ASC 815 relies on detailed rules and exceptions, with notable constraints (HTM interest rate risk, non-financial risk components in fair value hedges, net positions) that are being incrementally relaxed through ASU 2017-12, ASU 2022-01, ASU 2025-09, and a pending 2026 proposal. In parallel, the IASB is developing an optional Risk Mitigation Accounting model for dynamic interest rate risk. For forensic practitioners, the most productive tests are documentation timing, designation patterns, eligibility mapping, independent effectiveness recomputation, and AOCI reclassification integrity. This material is educational. Apply the authoritative standard text and professional judgment to specific facts, since outcomes can vary with jurisdiction, contract terms, and auditor interpretation.

**Related Topics**

- Embedded derivatives and bifurcation (IFRS 9 and ASC 815-15)
- Cash flow hedge reclassification mechanics and AOCI/CFHR roll-forwards
- Net investment hedges and foreign currency translation (IAS 21, ASC 830)
- Portfolio layer method and macro hedging (IAS 39 portfolio hedges, Risk Mitigation Accounting)
- Cost of hedging: forward points, option time value, cross-currency basis
- Fair value measurement of derivatives and credit valuation adjustments
- Hedge accounting restatements and error correction analysis (ASC 250, IAS 8)
- Disclosure analysis (IFRS 7 hedge tables, ASC 815-10-50) and ICFR controls over hedging