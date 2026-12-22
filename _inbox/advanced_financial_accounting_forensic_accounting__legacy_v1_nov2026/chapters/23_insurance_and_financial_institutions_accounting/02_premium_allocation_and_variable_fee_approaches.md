## Premium Allocation and Variable Fee Approaches


### Scope and Conceptual Foundation

IFRS 17 *Insurance Contracts* (effective for annual periods beginning on or after 1 January 2023, as amended in June 2020) measures groups of insurance contracts under one of three models. This topic covers the two variants of the General Measurement Model (GMM): the **Premium Allocation Approach (PAA)**, a simplified measurement of the liability for remaining coverage, and the **Variable Fee Approach (VFA)**, a modification of the GMM for contracts with direct participation features.

**Refresher on foundational terms**

| Term | Concise meaning |
| --- | --- |
| Group of insurance contracts | The unit of account: contracts in the same portfolio, same annual cohort, and same profitability bucket (onerous at initial recognition, no significant possibility of becoming onerous, or remaining) |
| Fulfilment cash flows (FCF) | Probability-weighted present value of future cash flows plus a risk adjustment for non-financial risk |
| Risk adjustment (RA) | Compensation the entity requires for bearing uncertainty about the amount and timing of non-financial cash flows |
| Contractual service margin (CSM) | Unearned profit of a group, recognised in profit or loss as services are provided |
| Liability for remaining coverage (LRC) | Obligation to provide coverage for the unexpired period (future service) |
| Liability for incurred claims (LIC) | Obligation for claims and expenses already incurred but not yet paid, including incurred-but-not-reported (IBNR) claims |
| Coverage units | Measure of the quantity of service provided, used to release the CSM |
| Insurance acquisition cash flows (IACF) | Cash flows to sell, underwrite and start a group of contracts that are directly attributable to the portfolio |
| Investment component | Amount a policyholder receives regardless of whether an insured event occurs; excluded from insurance revenue and insurance service expenses (para 85) |
| Insurance service result | Insurance revenue less insurance service expenses |

**Key Points**

- PAA simplifies only the LRC. The LIC is always measured on a fulfilment cash flow basis.
- VFA changes how the CSM is updated, so that variability tied to underlying items is absorbed by the CSM instead of flowing straight to profit or loss.
- PAA is an optional accounting policy election, made per group, that is available only if eligibility conditions are met. VFA is required for contracts that meet the direct participation criteria.
- Behaviour described here follows IFRS 17 as issued by the IASB. Jurisdictional endorsement (for example, the EU annual-cohort optional exemption) and local regulatory practice may vary.

### Measurement Model Landscape

| Dimension | GMM | PAA | VFA |
| --- | --- | --- | --- |
| Typical contracts | Longer-duration protection, annuities without participation | Short-duration general insurance (motor, property, health, travel), reinsurance held | With-profits, participating, some unit-linked with insurance elements |
| Eligibility | Default | Coverage period ≤ 1 year, or reasonable expectation of no material difference from GMM (paras 53–54) | Direct participation criteria met at inception (B101) |
| LRC basis | PV of future cash flows + RA + CSM | Premiums received, less IACF, less amounts recognised as revenue | PV of future cash flows + RA + CSM |
| CSM | Explicit, locked-in rate accretion | None (loss component only if onerous) | Explicit, adjusted for entity's share of underlying items, no locked-in accretion |
| Financial risk changes | Mostly P&L or OCI; CSM locked-in | Mostly through LIC discounting | Largely absorbed in CSM |
| Revenue driver | Expected claims and expenses, RA release, CSM release, IACF allocation | Premium allocated on passage of time or expected risk pattern (B126) | Same as GMM |

```mermaid
flowchart TD
    A["Group of insurance contracts identified"] --> B{"Direct participating contract and not a reinsurance contract?"}
    B -- "Yes" --> C["VFA applies as a modification of GMM"]
    B -- "No" --> D{"Coverage period of every contract one year or less?"}
    D -- "Yes" --> E["PAA permitted as an accounting policy election"]
    D -- "No" --> F{"Reasonable expectation of no material difference from GMM, and no significant variability before claims are incurred?"}
    F -- "Yes" --> E
    F -- "No" --> G["GMM applies"]
    E --> H["LRC simplified, LIC measured on fulfilment cash flow basis"]
    C --> I["CSM absorbs change in entity share of underlying items"]
    G --> J["CSM accretes at locked-in rate"]
```

**Key Points**

- The PAA eligibility tests in paras 53–54 apply at the group level irrespective of how cash flows are determined. Direct participating contracts rarely satisfy them in practice because of variability tied to underlying items [Inference].
- Eligibility is assessed at inception of the group, and the PAA election is applied consistently to that group.

### Premium Allocation Approach

#### Eligibility

An entity may use the PAA for a group only if, at inception, either of the following holds (para 53):

1. The entity reasonably expects the PAA to produce a measurement of the LRC that would not differ materially from the GMM.
2. The coverage period of each contract in the group is one year or less. Coverage period includes coverage from all premiums within the contract boundary.

Even when the coverage period exceeds one year, the "no material difference" test is applied to the LRC only, and the entity cannot use the PAA where significant variability in fulfilment cash flows is expected before a claim is incurred (para 54). Variability increases with the extent of cash flows related to embedded derivatives and with the length of the coverage period.

[Inference] The standard does not specify a quantitative materiality threshold. Entities typically document a qualitative and quantitative assessment (for example, a model comparison on representative scenarios), and the thresholds used vary between entities.

The PAA may also be used for reinsurance contracts held under the same two criteria (para 69), with a modified version of the mechanics (see the reinsurance subsection below).

#### Initial Measurement of the LRC

At initial recognition, the carrying amount of the LRC is (para 55(a)):

- premiums received at initial recognition,
- less any insurance acquisition cash flows paid at that date (unless expensed under the election in para 59(a)),
- plus or minus any amount from derecognition of an asset for insurance acquisition cash flows recognised before the group (paras 28A–28F).

#### Subsequent Measurement of the LRC

The roll-forward is (para 55(b)):

$$LRC_{close} = LRC_{open} + P - IACF + A_{IACF} + F - R - IC$$

where $P$ is premiums received, $IACF$ is acquisition cash flows paid and capitalised, $A_{IACF}$ is amortisation of capitalised acquisition cash flows recognised as insurance service expense, $F$ is the financing component adjustment, $R$ is insurance revenue recognised for coverage provided, and $IC$ is any investment component paid or transferred to the LIC.

#### Insurance Revenue Recognition

Revenue is the allocation of expected premium receipts (excluding investment components, adjusted for financing effects) to each period of coverage (B126). The allocation basis is:

- the **passage of time**, by default, or
- the **expected timing of incurred insurance service expenses** if the expected release-of-risk pattern differs significantly from the passage of time.

$$R_t = P_{exp} \times \frac{d_t}{D}$$

where $P_{exp}$ is expected premium receipts for the coverage period, $d_t$ is the number of coverage days in the period, and $D$ is total coverage days. The formula applies when passage of time is the allocation basis.

Premium refunds payable on cancellation regardless of insured events are typically investment components and are excluded from revenue [Inference: whether a given refund qualifies depends on contract terms and is a judgement].

#### Insurance Acquisition Cash Flows

If every contract in the group has a coverage period of one year or less, the entity may choose to expense IACF when incurred (para 59(a)). Otherwise, IACF reduces the LRC and is amortised over the coverage period, with the amortisation recognised as insurance service expense and added back to the LRC.

The expensing election changes the timing of the expense, not the total premium recognised as revenue. Where IACF is incurred before the related group is recognised, an asset for insurance acquisition cash flows may be recognised and tested for recoverability (B35A–B35D).

#### Financing Component

The entity need not adjust the LRC for the time value of money if, at initial recognition, the time between providing each part of the services and the related premium due date is no more than one year (para 56). Where a significant financing component exists, the LRC is accreted at the discount rate determined at initial recognition of the group (B72(e)).

#### Onerous Contracts

The entity assumes no contracts in the group are onerous at initial recognition unless facts and circumstances indicate otherwise (para 57). If at any time during coverage the facts and circumstances indicate the group is onerous, the entity compares the carrying amount of the LRC with the FCF related to remaining coverage (paras 57–58). The fulfilment cash flows for this test include the risk adjustment and, if the LRC is discounted, the discounting.

$$Loss = \max\left(0,\ FCF_{RC} - LRC_{carrying}\right)$$

where $FCF_{RC}$ is the fulfilment cash flows related to remaining coverage and $LRC_{carrying}$ is the LRC before the loss component. The loss is recognised in profit or loss as an insurance service expense and increases the LRC (a loss component).

[Inference] Subsequent allocation of the loss component to future periods under the PAA is not prescribed in the same detail as under the GMM. Practice varies, and entities commonly use a systematic allocation consistent with claims incurred.

#### Liability for Incurred Claims

The LIC is measured as the FCF for incurred claims (para 59(b)). This includes the risk adjustment, and incurred expenses such as claims handling costs. Discounting may be omitted if claims are expected to be paid or settled within one year after the date they are incurred. When discounting is applied, the rate is determined at the date the claim is incurred (B72(e)).

#### Reinsurance Contracts Held

Under the PAA, reinsurance held follows the same LRC logic with these differences (paras 69–70C):

- Premiums paid are net of ceding commissions and similar amounts, and the carrying amount reflects the allocation of the reinsurance cost.
- No onerous test applies, but a loss-recovery component is established when a loss is recognised on onerous underlying contracts that are covered by reinsurance (paras 66A–66B, 70A–70C).
- Cash flows are adjusted for the risk of non-performance by the reinsurer.

#### Aggregation and Recognition

- Portfolios are groups of contracts with similar risks managed together. Groups are determined at no finer than annual cohort (para 22), with jurisdictional exemptions where endorsed (for example, the EU optional exemption).
- Initial recognition occurs at the earliest of the beginning of the coverage period, the date the first payment is due or received, and the date the group becomes onerous (para 25).

#### Presentation and Disclosure

Insurance revenue, insurance service expenses and insurance finance income or expenses are presented in profit or loss, with LRC and LIC presented in the balance sheet (paras 78–80). Required disclosures include reconciliations of LRC and LIC (para 100), significant judgements and changes in judgements, including PAA eligibility and the use of the election to expense IACF (para 117), and confidence level or equivalent for the risk adjustment (para 119).

**Key Points**

- PAA does not produce a CSM. Profit emerges through revenue allocation as coverage is provided.
- The LRC can never fall below the FCF for remaining coverage; if the group is onerous, the loss component adjusts it up.
- Risk adjustment explicitly affects the PAA only in the LIC and in onerous testing.

### PAA Worked Example

**Example**

An insurer writes 1,000 one-year motor policies on 1 January 20X1. Assumptions:

- Premium received at inception: CU 1,200 per policy, so CU 1,200,000 in total.
- Insurance acquisition cash flows paid at inception: CU 144,000 (12% of premium), capitalised.
- Expected claims: CU 840,000 (70% loss ratio). Expected claims handling costs: CU 60,000. Risk adjustment: CU 40,000.
- No discounting (claims expected to be settled within one year, no significant financing component).
- Passage of time is the revenue allocation basis (evenly across 12 months).

**Step 1: Initial measurement of the LRC**

$$LRC_{0} = 1{,}200{,}000 - 144{,}000 = 1{,}056{,}000$$

**Step 2: Onerous test at initial recognition**

$$FCF_{RC} = 840{,}000 + 60{,}000 + 40{,}000 = 940{,}000$$

Since $940{,}000 < 1{,}056{,}000$, the group is not onerous.

**Step 3: LRC roll-forward by quarter** (revenue CU 300,000 per quarter; IACF amortisation CU 36,000 per quarter)

| Period end | Opening LRC | Revenue | IACF amortisation | Closing LRC |
| --- | --- | --- | --- | --- |
| Q1 | 1,056,000 | (300,000) | 36,000 | 792,000 |
| Q2 | 792,000 | (300,000) | 36,000 | 528,000 |
| Q3 | 528,000 | (300,000) | 36,000 | 264,000 |
| Q4 | 264,000 | (300,000) | 36,000 | 0 |

**Step 4: Month 1 journal entries**

| Entry | Debit | Credit | CU |
| --- | --- | --- | --- |
| Premium received | Cash | LRC | 1,200,000 |
| Acquisition cash flows paid | LRC | Cash | 144,000 |
| Revenue for month 1 | LRC | Insurance revenue | 100,000 |
| IACF amortisation | Insurance service expense | LRC | 12,000 |
| Claims incurred in month 1 | Insurance service expense | LIC | 70,000 |
| Claims paid | LIC | Cash | 20,000 |

**Output**

- LRC at end of month 1: $1{,}056{,}000 - 100{,}000 + 12{,}000 = 968{,}000$.
- LIC at end of month 1: $70{,}000 - 20{,}000 = 50{,}000$.

**Step 5: Full-year insurance service result** (assume claims and handling costs incurred total CU 760,000 and CU 640,000 paid, risk adjustment and discounting ignored for simplicity)

| Line | CU |
| --- | --- |
| Insurance revenue | 1,200,000 |
| Incurred claims and handling costs | (760,000) |
| IACF amortisation | (144,000) |
| **Insurance service result** | **296,000** |
| LIC at year-end (760,000 − 640,000) | 120,000 |

**Step 6: Alternative with the IACF expensing election**

If the entity expenses the CU 144,000 immediately, initial LRC is CU 1,200,000 and a CU 144,000 insurance service expense is recognised on day 1. Revenue over the year remains CU 1,200,000 in total.

**Step 7: Onerous variant**

Assume the expected loss ratio is 90%:

$$FCF_{RC} = 1{,}080{,}000 + 60{,}000 + 40{,}000 = 1{,}180{,}000$$



$$Loss = 1{,}180{,}000 - 1{,}056{,}000 = 124{,}000$$

| Entry | Debit | Credit | CU |
| --- | --- | --- | --- |
| Recognise loss on onerous group | Insurance service expense | LRC (loss component) | 124,000 |

The LRC after the loss is CU 1,180,000, equal to the fulfilment cash flows.

### Variable Fee Approach

#### Direct Participating Contracts

An insurance contract has direct participation features if, at inception (B101):

1. The contractual terms specify that the policyholder participates in a share of a clearly identified pool of underlying items.
2. The entity expects to pay the policyholder an amount equal to a substantial share of the fair value returns on the underlying items.
3. The entity expects a substantial proportion of any change in the amounts paid to the policyholder to vary with the change in fair value of the underlying items.

"Underlying items" are items that determine some of the amounts payable to the policyholder. They can comprise any items (B106), including a reference portfolio of assets or the net assets of the entity, so the entity does not have to hold them. Criteria 2 and 3 are assessed over the duration of the group on a probability-weighted average basis. The assessment is made at inception and is not revisited unless the contract is modified. Reinsurance contracts issued or held cannot be direct participating (B109). Investment contracts with discretionary participation features are in scope of the VFA if they meet the criteria and are within the scope of IFRS 17.

#### Variable Fee Concept

For these contracts, the entity's obligation to the policyholder is the fair value of the underlying items less a variable fee for the entity's services. The variable fee is (B104(b)):

$$VF_t = S_t - NV_t$$

where $S_t$ is the entity's share of the fair value of the underlying items, and $NV_t$ is the fulfilment cash flows that do not vary based on the underlying items (for example, fixed expenses, mortality benefits and the risk adjustment).

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 330" width="760" height="330" role="img" aria-labelledby="vf1">
<title id="vf1">Variable Fee Decomposition (svg_diagram)</title>
<rect x="0" y="0" width="760" height="330" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Variable Fee Decomposition (svg_diagram)</text>
<text x="40" y="62" font-family="Arial, sans-serif" font-size="13" fill="#111111">Fair value of underlying items</text>
<rect x="40" y="72" width="480" height="56" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="280" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Policyholder share (varies with underlying items)</text>
<rect x="520" y="72" width="200" height="56" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="620" y="106" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Entity share (S)</text>
<line x1="520" y1="128" x2="40" y2="190" stroke="#888888" stroke-dasharray="4 3" />
<line x1="720" y1="128" x2="720" y2="190" stroke="#888888" stroke-dasharray="4 3" />
<text x="40" y="182" font-family="Arial, sans-serif" font-size="13" fill="#111111">Entity share decomposed</text>
<rect x="40" y="196" width="460" height="56" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="270" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Variable fee (VF) = S - NV, adjusts the CSM</text>
<rect x="500" y="196" width="220" height="56" fill="#efefef" stroke="#555555" stroke-width="1.5" />
<text x="610" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Non-varying FCF (NV)</text>
<text x="40" y="290" font-family="Arial, sans-serif" font-size="12" fill="#444444">Changes in S and in NV relating to future service adjust the CSM; changes in the policyholder share do not.</text>
</svg>

#### CSM Roll-Forward under the VFA

The CSM at the end of the period equals the opening CSM adjusted for (para 45, B104–B118):

$$CSM_{t} = CSM_{t-1} + N_t + \Delta S_t - \Delta NV^{fs}_t + X_t - Rel_t$$

where $N_t$ is the CSM on new contracts added to the group, $\Delta S_t$ is the change in the entity's share of the fair value of the underlying items, $\Delta NV^{fs}_t$ is the increase in non-varying fulfilment cash flows relating to future service (a decrease raises the CSM), $X_t$ is currency exchange differences on the CSM, and $Rel_t$ is the CSM release for services provided. The CSM cannot be negative. If unfavourable changes exceed the CSM, the excess is recognised as a loss with a loss component (applying para 48 mechanics through para 45).

Key differences from the GMM roll-forward:

- **No locked-in interest accretion.** The CSM instead tracks current fair values through the entity's share of underlying items.
- **Changes in time value of money and financial risks not arising from underlying items** (for example, a financial guarantee) also adjust the CSM (B113(a)). Under the GMM these are generally outside the CSM.
- **Changes relating to current or past service** still go to profit or loss.

#### CSM Release and Coverage Units

The CSM release is determined by identifying coverage units for the group (B119):

$$Rel_t = CSM_{pre} \times \frac{CU_t}{CU_t + \sum_{k>t} CU_k}$$

where $CSM_{pre}$ is the CSM before release, $CU_t$ is coverage units provided in the current period, and the denominator is current plus expected remaining coverage units. For direct participating contracts, coverage units reflect both insurance coverage and investment-related service, and the measure of the quantity of benefits and expected coverage duration is a significant judgement.

#### Risk Mitigation Option

If the entity uses derivatives, or reinsurance contracts held measured at fair value through profit or loss, to mitigate financial risk in VFA contracts, it may elect not to adjust the CSM for the changes in the entity's share of underlying items or in FCF arising from that financial risk (B115–B118). Conditions include:

- A documented risk management objective and strategy for using derivatives or reinsurance.
- An economic offset between the VFA contracts and the mitigating instruments.
- Discontinuation of the option prospectively if the conditions cease to be met.

The change is then recognised in profit or loss, which is intended to match the fair value movement of the hedging instrument.

#### Insurance Finance Income or Expenses

The entity may disaggregate insurance finance income or expenses between profit or loss and other comprehensive income (para 88). For VFA contracts where the entity holds the underlying items, the profit or loss amount is set to eliminate accounting mismatches with income or expense on the underlying items (para 89(b)). A current-period book yield approach is commonly used, so insurance finance expense in profit or loss mirrors investment income recognised on the underlying items.

#### Revenue, Expenses and Onerous Testing

Insurance revenue follows the same structure as the GMM: expected claims and expenses (excluding investment components), release of the risk adjustment, CSM release and allocation of IACF. A VFA group is onerous when fulfilment cash flows plus adjustments exceed what the CSM can absorb, which produces a loss component and a loss in profit or loss.

**Key Points**

- The VFA shifts financial-market volatility from profit or loss into the CSM, so reported profit tends to be smoother.
- The VFA is not an option. A contract that meets the B101 criteria must use it.
- The three criteria are tested at inception, and "substantial" is a judgement that must be documented.

(svg_diagram) For a process view of how a change in estimates is routed under the VFA, see the flowchart below.

```mermaid
flowchart TD
    A["Change in estimate on a VFA group"] --> B{"Does it relate to future service?"}
    B -- "No, current or past service" --> C["Recognise in profit or loss"]
    B -- "Yes" --> D{"Is it a change in policyholder share of underlying items?"}
    D -- "Yes" --> E["Changes policyholder liability, offset by investment result, no CSM effect"]
    D -- "No" --> F{"Is it a change in entity share or non-varying FCF?"}
    F -- "Yes" --> G["Adjust CSM, floored at zero"]
    F -- "No" --> H["Assess under B113 and B96-B100"]
    G --> I{"Risk mitigation option applies?"}
    I -- "Yes" --> J["Financial risk effect to profit or loss"]
    I -- "No" --> K["Remains in CSM"]
    G --> L{"Loss exceeds CSM?"}
    L -- "Yes" --> M["Loss component and loss in profit or loss"]
```

### VFA Worked Example

**Example**

An insurer issues 1,000 three-year contracts for a single premium of CU 1,000 each (CU 1,000,000 total). The premium is invested in a clearly identified fund. The policyholder receives the fund value at maturity, less the entity's annual fee of 1.5% of fund fair value. Simplifying assumptions for illustration: no discounting, equal coverage units in each year, no acquisition costs, and no currency effects.

**Step 1: Initial measurement** (present values)

| Component | CU |
| --- | --- |
| Premium inflow | (1,000,000) |
| Payments to policyholders (varies with underlying items) | 955,000 |
| Non-varying: expenses | 15,000 |
| Non-varying: risk adjustment | 3,000 |
| **Fulfilment cash flows** | **(27,000)** |
| **CSM** | **27,000** |
| **Liability at initial recognition** | **0** |

Check using the variable fee: entity's share (fees) CU 45,000 less non-varying FCF CU 18,000 equals CU 27,000.

**Step 2: CSM roll-forward at end of year 1**

| Movement | CU |
| --- | --- |
| Opening CSM | 27,000 |
| Change in entity's share of fair value of underlying items relating to future service (fund outperformed) | +6,000 |
| Change in non-varying FCF relating to future service (expenses re-estimated higher) | (2,000) |
| CSM before release | 31,000 |
| Release (1 of 3 equal coverage units) | (10,333) |
| **Closing CSM** | **20,667** |

**Output**

- Insurance revenue includes CSM release of CU 10,333 (plus other revenue components, omitted here for simplicity).
- The CU 6,000 favourable market movement raised the CSM rather than creating an immediate gain.
- No interest accretion is applied to the CSM.

**Step 3: Adverse variant**

Suppose an unfavourable CU 40,000 change in non-varying FCF relating to future service occurs in year 1:

$$27{,}000 - 40{,}000 = -13{,}000$$

The CSM is reduced to zero and the CU 13,000 excess is recognised as a loss in profit or loss, creating a loss component.

### Comparative Analysis

| Topic | PAA | VFA |
| --- | --- | --- |
| Purpose of simplification | Reduce operational burden on short-duration business | Reflect that the entity's compensation is a fee for investment-related services |
| Where profit appears | Revenue allocated over coverage period | CSM release over coverage units |
| Sensitivity to market movements | Limited to LIC discounting and onerous testing | Mostly absorbed by CSM |
| Key judgements | Eligibility, allocation pattern, IACF treatment, LIC adequacy, risk adjustment | B101 criteria, coverage units, risk mitigation option, discount rate selection |
| Primary audit risk | Under-reserving, delayed loss recognition | Misclassification, CSM manipulation |
| Rough US GAAP analogue | Unearned premium and short-duration contract accounting | No direct analogue; long-duration targeted improvements differ materially [Inference] |

### Forensic Accounting Perspective

Both approaches involve significant management judgement, which creates earnings management opportunities.

**PAA red flags and procedures**

| Indicator | Possible implication | Forensic procedure |
| --- | --- | --- |
| PAA elected for multi-year contracts with volatile cash flows | Avoiding CSM and RA complexity, delaying loss recognition | Rebuild a GMM model on representative scenarios and compare LRC |
| Group combined ratio above 100% with no loss component | Onerous test not performed or stale assumptions | Recompute $FCF_{RC}$ against LRC with current assumptions |
| Persistent favourable prior-year development in LIC | Reserve cushions released to smooth earnings | Analyse claims triangles, actual-versus-expected runoff, and risk adjustment confidence level |
| Growing deferred IACF relative to premium | Over-capitalisation of acquisition costs | Test directly attributable classification and recoverability |
| Revenue on passage of time for seasonal or catastrophe-exposed risk | Revenue pattern not matching risk release | Compare incurred cost pattern with the revenue allocation |
| Portfolio and group definitions changed between periods | Burying onerous contracts in profitable groups | Re-perform grouping, inspect pricing and risk similarity evidence |
| Discount rates shifting without market support | Understated LIC | Reconcile to yield curves and locked-in rates |

**VFA red flags and procedures**

| Indicator | Possible implication | Forensic procedure |
| --- | --- | --- |
| Contracts with weak participation classified as VFA | Seeking CSM absorption of volatility | Inspect contract terms and documentation for each B101 criterion |
| CSM increases correlating with market rallies | Entity share assumptions inflated | Recompute $\Delta S_t$ from fund data and fee schedules |
| Risk mitigation option elected without contemporaneous documentation | Retrospective cherry-picking | Verify documented strategy dates, hedge effectiveness evidence and discontinuation |
| Back-loaded coverage units | Deferring CSM release | Recompute coverage units and compare with expected service pattern |
| Underlying items pool not clearly identified | Weak support for direct participation | Trace pool composition to policy terms |
| Large unexplained gaps between insurance finance expense and investment income | Mismatch from disaggregation policy | Reconcile disaggregation under para 89(b) |

**Key Points**

- A forensic review should test the numbers (recomputation of roll-forwards) and the judgements (documentation dated at inception, consistency across periods).
- Disclosures on significant judgements and reconciliations (paras 100 and 117) provide cross-checks. Inconsistencies between disclosures and financial statement amounts are themselves a red flag.

### Common Pitfalls

- Treating the PAA as simplifying the LIC. It does not.
- Forgetting to include the risk adjustment in the onerous test and in the LIC.
- Applying the IACF expensing election to groups with any contract exceeding one year of coverage.
- Including premium refunds that are investment components in insurance revenue.
- Accreting interest on the CSM under the VFA, which the model does not require.
- Reassessing VFA classification at each reporting date instead of only on modification.
- Mixing locked-in discount rates and current rates when measuring changes under the VFA.

**Conclusion**

The PAA and VFA tailor IFRS 17 to two very different business models. The PAA gives short-duration insurers a practical, premium-based measurement of unexpired coverage while keeping claims liabilities on a full fulfilment basis. The VFA recognises that for participating contracts the insurer earns a fee, so changes in that fee, arising from market movements and non-varying cash flows, are deferred in the CSM. Both rely heavily on judgement over eligibility, grouping, allocation patterns, coverage units and discount rates. A rigorous reviewer tests the arithmetic, the supporting documentation and the consistency of those judgements across periods and against disclosures.

**Related Topics**

- General Measurement Model: building blocks, locked-in discount rates and CSM accretion
- Risk adjustment for non-financial risk: techniques and confidence level disclosure
- Level of aggregation and annual cohorts, including the EU optional exemption
- Contract boundary, recognition and derecognition
- Reinsurance contracts held: loss-recovery components and non-performance risk
- Insurance finance income or expenses: OCI option and current-period book yield
- Transition approaches: full retrospective, modified retrospective and fair value
- IFRS 17 and IFRS 9 interaction, including classification overlay
- Disclosure requirements: reconciliations, sensitivity analysis and claims development
- Forensic analytics for insurers: reserve adequacy testing and claims triangle analysis
- Comparison with US GAAP long-duration targeted improvements

**Next Steps**

- Build a spreadsheet model of a PAA group with onerous testing and a loss component allocation.
- Extend the VFA example with discounting, uneven coverage units and the risk mitigation option.
- Practise a forensic walkthrough of an insurer's LRC and LIC reconciliations from published financial statements.