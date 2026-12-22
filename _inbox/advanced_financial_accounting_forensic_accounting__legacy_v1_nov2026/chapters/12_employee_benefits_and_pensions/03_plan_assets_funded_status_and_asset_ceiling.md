## Plan Assets, Funded Status, and Asset Ceiling


### Scope and Core Definitions

This topic covers how a sponsoring employer measures and presents the balance sheet position of a **defined benefit (DB) plan**. The position is the net of two quantities: the obligation owed to participants and the assets set aside to pay it. Two frameworks apply:

- **IFRS:** IAS 19 *Employee Benefits* and IFRIC 14 *The Limit on a Defined Benefit Asset, Minimum Funding Requirements and their Interaction*.
- **US GAAP:** ASC 715 *Compensation, Retirement Benefits* (ASC 715-20, 715-30, 715-60).

Paragraph references below reflect the standards as commonly published. Verify against the current text and the jurisdiction's regulatory regime before relying on them.

| Term | Definition |
| --- | --- |
| **DBO (IFRS) / PBO (US GAAP)** | Present value of benefits attributed to employee service rendered to date, including projected future salary increases where the plan formula uses them |
| **ABO (US GAAP)** | Present value of benefits earned to date based on current compensation, with no future salary growth |
| **Plan assets** | Assets that are segregated and restricted to paying plan benefits and that meet the framework's qualifying criteria |
| **Funded status** | Fair value of plan assets minus the benefit obligation |
| **Surplus / deficit** | Positive / negative funded status |
| **Asset ceiling (IFRS only)** | Present value of economic benefits available as refunds from the plan or reductions in future contributions |
| **Effect of the asset ceiling (ACE)** | Portion of a surplus that cannot be recognized because it exceeds the asset ceiling |
| **MFR** | Minimum funding requirement imposed by statute or plan rules |
| **EROA (US GAAP)** | Expected long-term rate of return on plan assets |
| **MRV (US GAAP)** | Market-related value of plan assets, either fair value or a calculated value that smooths gains and losses over no more than five years |
| **Net interest (IFRS)** | Discount rate multiplied by the net defined benefit liability (asset) |

Core identities:

$$FS_t = FVPA_t - DBO_t$$



$$FR_t = \frac{FVPA_t}{DBO_t}$$



$$NDB_t = DBO_t - FVPA_t + ACE_t \quad \text{(IFRS: net DB liability if positive, asset if negative)}$$



$$ACE_t = \max\left(0,\; Surplus_t - Ceiling_t\right)$$

### Plan Assets

#### IFRS Qualifying Criteria (IAS 19.8)

Plan assets comprise two categories.

1. **Assets held by a long-term employee benefit fund.** The fund must satisfy all of the following:
   - It is legally separate from the reporting entity and exists solely to pay or fund employee benefits.
   - Its assets are available only to pay or fund employee benefits.
   - Its assets are not available to the reporting entity's own creditors, even in bankruptcy.
   - Its assets cannot be returned to the entity unless the remaining assets are sufficient to meet all related obligations, or the return reimburses benefits already paid.
2. **Qualifying insurance policies.** The policy must be issued by an insurer that is not a related party, and its proceeds can be used only to pay or fund benefits under the DB plan. The proceeds must also be unavailable to the entity's creditors and returnable only as surplus or reimbursement.

An insurance policy that fails these tests is not a plan asset. If it is virtually certain that the insurer will reimburse some or all of the expenditure to settle the DBO, the entity recognizes a **reimbursement right** as a separate asset (IAS 19.116-119). That right is measured at fair value, and changes in it follow the same recognition pattern as the DBO.

Where a qualifying policy exactly matches the amount and timing of some or all of the benefits payable, its fair value is deemed to equal the present value of the related obligation.

#### US GAAP Definition (ASC 715-30-20)

Plan assets are assets such as stocks, bonds, and other investments that have been **segregated and restricted**, usually in a trust, to provide pension benefits. They include employer and participant contributions and investment earnings, less benefits paid. Assets that remain employer assets, such as rabbi trust holdings for nonqualified plans, are not plan assets because they remain reachable by creditors.

Under US GAAP, irrevocable annuity purchases that transfer the obligation are generally evaluated as **settlements**. Participating contracts and similar arrangements are evaluated for inclusion in plan assets at fair value. Classification depends on contract terms.

#### Decision Logic for Plan Asset Qualification

```mermaid
flowchart TD
    A["Asset or insurance policy earmarked for employee benefits"] --> B{"Held by a legally separate fund or by a non-related qualifying insurer?"}
    B -- "No" --> X["Not a plan asset: remains an employer asset or a reimbursement right"]
    B -- "Yes" --> C{"Usable only to pay or fund employee benefits?"}
    C -- "No" --> X
    C -- "Yes" --> D{"Beyond the reach of employer creditors, including in bankruptcy?"}
    D -- "No" --> X
    D -- "Yes" --> E{"Returnable to employer only as surplus or reimbursement of benefits paid?"}
    E -- "No" --> X
    E -- "Yes" --> F["Plan asset: measure at fair value"]
```

#### Items Excluded or Adjusted

- **Unpaid contributions** due from the employer to the fund are not plan assets until paid.
- **Non-transferable financial instruments** issued by the employer and held by the fund are excluded (IFRS).
- **Transferable employer securities** held by the fund may be plan assets and are measured at fair value. Their amounts must be disclosed because they concentrate risk (IAS 19.143).
- **Fund liabilities unrelated to employee benefits**, such as trade payables and derivative liabilities, reduce plan assets.
- **Property occupied by the entity** may qualify as a plan asset if the criteria are met, with disclosure.

#### Measurement

Plan assets are measured at **fair value** (IFRS 13 / ASC 820) at the reporting date. The fair value hierarchy applies as follows:

| Level | Typical plan holdings |
| --- | --- |
| Level 1 | Listed equities, exchange-traded funds, treasury securities |
| Level 2 | Corporate and municipal bonds, OTC derivatives, commingled funds with observable inputs |
| Level 3 | Private equity, real estate, hedge fund interests, infrastructure, insurance contracts |
| NAV practical expedient (US GAAP) | Investments measured at net asset value per share, excluded from the hierarchy but reconciled in disclosures |

IFRS 13 contains no NAV practical expedient, so IFRS preparers assess these holdings against the hierarchy directly.

#### Costs, Taxes, and Expenses

- Costs of managing plan assets and taxes payable by the plan itself reduce the return on plan assets (IAS 19.130). Taxes already reflected in the actuarial assumptions are excluded.
- Other administration costs are expensed as services are provided.
- US GAAP practice varies on administrative expenses. Some entities net them in actual return and others include them in service cost [Inference: the choice should be consistent and disclosed].

#### Plan Asset Roll-Forward

$$FVPA_t = FVPA_{t-1} + R_t + C^{ER}_t + C^{EE}_t - B_t - X_t \pm S_t \pm FX_t$$

Here $R_t$ is the actual return, $C^{ER}_t$ and $C^{EE}_t$ are employer and employee contributions, $B_t$ is benefits paid, $X_t$ is expenses and taxes paid by the plan, $S_t$ is settlements and transfers, and $FX_t$ is currency translation.

**Key Points**

- Qualification depends on legal separation and restricted access, not on the employer's intent.
- Assets that creditors can reach are never plan assets.
- Fair value, not smoothed value, determines the balance sheet amount. Smoothed MRV affects only US GAAP expense calculations.

### Funded Status

#### Measurement Bases

Funded status differs by purpose, so a single plan can show several different "funded ratios."

| Basis | Obligation measure | Typical use |
| --- | --- | --- |
| Accounting (IAS 19 / ASC 715) | DBO / PBO at a high-quality corporate bond discount rate | Financial statements |
| ABO | Accumulated benefit obligation | US GAAP disclosure, plans with salary-linked formulas |
| Statutory funding (e.g., ERISA / IRC §430 in the US) | Funding target using regulated interest rate segments | Minimum contributions, benefit restrictions |
| Solvency / buyout | Estimated insurer annuity price | Plan termination, risk transfer, trustee negotiations |

US funding rules have been amended several times, including shortfall amortization periods and interest rate stabilization. Confirm the rules in force for the period under review.

#### US GAAP Recognition and Presentation (ASC 715-30-25-1, 715-20-45)

- The employer recognizes the **full funded status** on the balance sheet, measured at the fiscal year-end date, subject to limited practical-expedient exceptions.
- An **overfunded** plan is recognized as a noncurrent asset **in full**. US GAAP has no asset ceiling.
- Underfunded plans are liabilities. The current portion is limited to the amount by which benefits payable within the next 12 months (or operating cycle) from employer assets exceed the fair value of plan assets.
- All overfunded plans are aggregated and presented as assets, and all underfunded plans as liabilities. They are not netted against each other.
- Unrecognized prior service cost or credit and net gains or losses sit in **accumulated other comprehensive income (AOCI)** and are amortized into net periodic benefit cost.
- Under ASU 2017-07, the service cost component is presented with other compensation cost in operating income. The other components are presented outside operating income.
- The **corridor** applies to net gain or loss amortization. Amortize the excess over 10% of the greater of the PBO and MRV, over the average remaining service period of active employees. Faster systematic recognition, or immediate recognition in earnings, is permitted if applied consistently.

#### IFRS Recognition and Presentation (IAS 19.57-64, 120-126)

- The net defined benefit liability (asset) equals the DBO minus plan assets at fair value, with the asset side limited by the ceiling.
- **Service cost** (current, past, and settlement gains or losses) and **net interest** are recognized in profit or loss.
- **Remeasurements** are recognized in OCI and are never recycled to profit or loss, though they may be transferred within equity. They comprise actuarial gains and losses, return on plan assets excluding interest income, and changes in the effect of the asset ceiling excluding interest.
- **Net interest** is the discount rate multiplied by the net liability (asset). It can be viewed as interest cost on the DBO, minus interest income on plan assets, plus interest on the ACE (IAS 19.126). There is no "expected return" concept.
- IAS 19 does not prescribe a current/non-current split.
- A surplus in one plan may be offset against a deficit in another only if the entity has a legally enforceable right to use the surplus and intends to settle net or simultaneously (IAS 19.131).

#### Comparison

| Feature | IFRS (IAS 19) | US GAAP (ASC 715) |
| --- | --- | --- |
| Overfunded plan | Asset limited to the asset ceiling | Asset recognized in full |
| Return on assets in P&L | Discount rate × fair value (interest income) | EROA × MRV |
| Difference from actual return | OCI remeasurement, no recycling | AOCI, amortized via corridor |
| Actuarial gains and losses | OCI, no recycling | AOCI, corridor amortization |
| Past service cost | P&L immediately | AOCI, amortized |
| Minimum funding interaction | IFRIC 14 additional liability | No equivalent liability; funding is disclosed |

### Asset Ceiling

#### Principle (IAS 19.64)

A net defined benefit asset is measured at the **lower of**:

1. the surplus in the plan, and
2. the asset ceiling, determined using the discount rate specified for the DBO (IAS 19.83, based on high-quality corporate bond yields).

#### Availability of Economic Benefits (IFRIC 14)

An economic benefit is available if the entity can realize it during the plan's life or when plan liabilities are settled. Two forms exist.

**Refund.** A refund is available only if the entity has an **unconditional right** to it. The right can arise under any of these assumptions:

- during the life of the plan,
- through gradual settlement of liabilities until all members have left, or
- through full settlement in a single event (wind-up).

A right that depends on uncertain future events outside the entity's control, such as trustee decisions, is not unconditional. The refund amount is the surplus less associated costs, such as taxes on a reversion other than tax of the plan itself. In the US, for example, an excise tax can apply to reversions of plan surplus to the employer.

**Reduction in future contributions.** The benefit is the lower of:

- the surplus, and
- the present value of future service cost over the shorter of the plan's and the entity's expected lives, **less** the estimated minimum funding contributions required for future service in each year (IFRIC 14.20).

$$Ceiling_{contrib} = \min\left(Surplus,\; \sum_{k=1}^{n}\frac{SC_k - MFR^{future}_k}{(1+r)^k}\right)$$

Here $SC_k$ is the future service cost for year $k$, $MFR^{future}_k$ is the minimum funding contribution attributable to future accrual, and $r$ is the IAS 19 discount rate. When no MFR exists, the ceiling is the present value of future service cost, capped at the surplus.

#### Minimum Funding Requirement and Additional Liability (IFRIC 14.24-26)

If a statutory MFR obliges the entity to fund an existing shortfall for services already rendered, the entity determines whether those contributions will be **recoverable** (as a refund or reduction in future contributions) once paid. To the extent they will not be recoverable, the entity recognizes an **additional liability** when the obligation arises. The measurement aims to ensure that no gain or loss is expected when the contributions are later paid. The liability is remeasured through OCI.

#### Interaction with Plan Amendments, Curtailments, and Settlements

Following the 2018 amendments to IAS 19, past service cost and gains or losses on settlement are determined **without** considering the effect of the asset ceiling. The change in the ACE after that event is recognized in OCI, with interest on the ACE handled through net interest. After a plan amendment, curtailment, or settlement, current service cost and net interest for the remainder of the period are recomputed using updated assumptions.

#### Open Interpretive Area

How trustee powers (for example, unilateral rights to wind up the plan or augment benefits) affect the availability of refunds has been a recurring source of diversity in practice. A 2015 proposed amendment to IFRIC 14 on this matter was not finalized [Unverified: confirm current status in the latest IFRS Accounting Standards text].

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 820 380" width="820" height="380" role="img" aria-labelledby="svgTitle">
<title id="svgTitle">Surplus, Asset Ceiling, and Recognized Net Defined Benefit Asset (svg_diagram)</title>
<rect x="0" y="0" width="820" height="380" fill="#ffffff" />
<text x="410" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111827">Surplus, Asset Ceiling, and Recognized Asset (svg_diagram)</text>
<text x="410" y="46" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#374151">Year-end figures from the worked example, USD thousands. Right-hand bar is drawn to scale; left boxes are not.</text>
<rect x="30" y="80" width="170" height="52" fill="#dbeafe" stroke="#1d4ed8" stroke-width="1.5" />
<text x="115" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Plan assets at fair value</text>
<text x="115" y="121" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">10,200</text>
<rect x="30" y="160" width="170" height="52" fill="#fee2e2" stroke="#b91c1c" stroke-width="1.5" />
<text x="115" y="182" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Defined benefit obligation</text>
<text x="115" y="201" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">9,600</text>
<line x1="200" y1="106" x2="258" y2="134" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<line x1="200" y1="186" x2="258" y2="158" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="260" y="116" width="150" height="60" fill="#fef9c3" stroke="#a16207" stroke-width="1.5" />
<text x="335" y="140" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Surplus (FVPA - DBO)</text>
<text x="335" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111827">600</text>
<line x1="410" y1="146" x2="468" y2="146" stroke="#374151" stroke-width="1.5" marker-end="url(#arrow)" />
<rect x="470" y="70" width="100" height="60" fill="#fecaca" stroke="#b91c1c" stroke-width="1.5" stroke-dasharray="5,3" />
<rect x="470" y="130" width="100" height="180" fill="#bbf7d0" stroke="#15803d" stroke-width="1.5" />
<line x1="470" y1="130" x2="580" y2="130" stroke="#111827" stroke-width="1" stroke-dasharray="3,3" />
<text x="590" y="94" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Effect of asset ceiling = 150</text>
<text x="590" y="111" font-family="Arial, sans-serif" font-size="12" fill="#111827">(surplus not recognized)</text>
<text x="590" y="214" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111827">Recognized net DB asset = 450</text>
<text x="590" y="231" font-family="Arial, sans-serif" font-size="12" fill="#111827">(equals the asset ceiling)</text>
<text x="520" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111827">Bar total = surplus of 600</text>
<text x="410" y="362" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#374151">Net DB asset = min(surplus, ceiling); ACE = max(0, surplus - ceiling)</text>
</svg>

#### Balance Sheet Determination Flow

```mermaid
flowchart TD
    S["Measure DBO or PBO and fair value of plan assets"] --> F["Funded status = FVPA minus DBO"]
    F --> Q{"Reporting framework"}
    Q -- "US GAAP ASC 715" --> U{"Sign of funded status"}
    U -- "Positive" --> U1["Recognize noncurrent asset in full, no ceiling"]
    U -- "Negative" --> U2["Recognize liability, current portion limited to next-12-month benefits payable from employer assets in excess of plan assets"]
    Q -- "IFRS IAS 19 and IFRIC 14" --> I{"Surplus?"}
    I -- "No" --> I1["Recognize net defined benefit liability"]
    I -- "Yes" --> I2["Recognize asset at lower of surplus and asset ceiling"]
    I2 --> I3["Test MFR: recognize additional liability if shortfall contributions payable will not be recoverable"]
```

**Key Points**

- The asset ceiling is an IFRS concept. US GAAP recognizes a full surplus.
- The ceiling is a present value computed at the DBO discount rate, so it moves with market yields.
- The ACE earns interest at the discount rate inside net interest. Changes beyond that interest go to OCI.
- An MFR can convert a net asset into a net liability through the additional liability.

### Worked Examples

#### Example 1: IFRS Funded Status with Asset Ceiling

**Example**

Assumptions (USD thousands, flows at year-end for simplicity, discount rate 5%):

- Opening DBO 9,000. Opening plan assets 9,800. Opening surplus 800.
- Opening asset ceiling 500, so opening ACE is 300.
- Current service cost 400. Benefits paid 600 (from plan assets). Employer contributions 300.
- Actual return on plan assets 700. Actuarial loss on DBO 350 (from a lower discount rate).
- Closing asset ceiling 450.

Calculations:

$$\text{Interest cost} = 5\% \times 9{,}000 = 450$$



$$\text{Interest income} = 5\% \times 9{,}800 = 490$$



$$\text{Interest on ACE} = 5\% \times 300 = 15$$



$$\text{Net interest} = 450 - 490 + 15 = -25 \; \text{(income)}$$

Check: $5\% \times (9{,}000 - 9{,}800 + 300) = -25$.

Return excluding interest income is $700 - 490 = 210$.

Closing DBO is $9{,}000 + 400 + 450 - 600 + 350 = 9{,}600$.

Closing plan assets are $9{,}800 + 490 + 210 + 300 - 600 = 10{,}200$.

Closing surplus is $10{,}200 - 9{,}600 = 600$. With a ceiling of 450, the closing ACE is $600 - 450 = 150$.

Change in ACE excluding interest is $150 - (300 + 15) = -165$, a remeasurement gain in OCI because the cap bites less than before.

**Output**

Increase / (decrease) in net DB liability (asset):

| Item | DBO | Plan assets | ACE | Net DB liability (asset) |
| --- | --- | --- | --- | --- |
| Opening | 9,000 | (9,800) | 300 | (500) |
| Current service cost | 400 | – | – | 400 |
| Net interest | 450 | (490) | 15 | (25) |
| Remeasurements | 350 | (210) | (165) | (25) |
| Employer contributions | – | (300) | – | (300) |
| Benefits paid | (600) | 600 | – | – |
| **Closing** | **9,600** | **(10,200)** | **150** | **(450)** |

- **Profit or loss:** service cost 400 less net interest income 25 gives an expense of **375**.
- **OCI:** actuarial loss 350, less return excluding interest 210, less ACE change 165, gives a net **gain of 25**.
- **Balance sheet:** net DB asset of **450**, equal to $\min(600, 450)$.

#### Example 2: IFRIC 14 Additional Liability

**Example**

- Plan assets 1,060. DBO 1,000. IAS 19 surplus 60.
- On the statutory minimum funding basis, required assets are 1,100, so a shortfall of 40 must be paid next year.
- The entity has no unconditional refund right and no reduction in future contributions is available, so the ceiling is 0.

**Output**

- Before the MFR: net asset is $\min(60, 0) = 0$, with ACE of 60.
- After paying 40, assets are 1,100 and the surplus is 100, but the ceiling is still 0, so the 40 is unrecoverable.
- An **additional liability of 40** is recognized when the obligation arises. The remeasurement is recognized in OCI.
- Net balance sheet position: **net liability of 40**.
- When the 40 is paid, the liability is settled. The ACE rises by 40 (an OCI charge) and the liability release is a 40 OCI credit. These offset, and no net gain or loss results.

#### Example 3: US GAAP Funded Status and AOCI

**Example**

Assumptions (USD thousands): discount rate 5%, EROA 7%, MRV equal to opening fair value.

- Opening PBO 12,000. Opening plan assets 10,500. Opening funded status (1,500).
- Service cost 500. Benefits paid 700. Employer contributions 800. Actuarial loss on PBO 400. Actual return on assets 350.
- Interest cost: $5\% \times 12{,}000 = 600$.
- Expected return: $7\% \times 10{,}500 = 735$, so the asset loss is $350 - 735 = -385$.
- Prior service cost amortization 50.
- Opening net loss in AOCI 1,900. Average remaining service period 10 years.
- Corridor: $10\% \times \max(12{,}000, 10{,}500) = 1{,}200$. The excess is $1{,}900 - 1{,}200 = 700$, so amortization is $700 / 10 = 70$.

Net periodic benefit cost:

$$500 + 600 - 735 + 50 + 70 = 485$$

Closing PBO is $12{,}000 + 500 + 600 - 700 + 400 = 12{,}800$.

Closing plan assets are $10{,}500 + 350 + 800 - 700 = 10{,}950$.

**Output**

- Closing funded status: $10{,}950 - 12{,}800 = $ **(1,850)**, presented as a noncurrent liability unless benefits payable within 12 months from employer assets exceed plan assets.
- Of the cost, 500 is service cost in operating income. The other components total $-15$ (income) and are presented outside operating income.
- Summary entry (pre-tax):

| Account | Debit | Credit |
| --- | --- | --- |
| Net periodic pension cost | 485 |  |
| OCI, net loss arising in period (400 + 385) | 785 |  |
| OCI, reclassification of amortization (50 + 70) |  | 120 |
| Cash |  | 800 |
| Accrued pension liability |  | 350 |

- Roll-forward check: $1{,}500 + 485 - 800 + 665 = 1{,}850$, where 665 is the net OCI loss ($785 - 120$).

### Forensic Analysis

Pension accounting combines large balances, long-dated estimates, and judgment-heavy inputs, which creates concentrated manipulation risk.

#### Risk Areas

| Risk area | Mechanism |
| --- | --- |
| Aggressive EROA (US GAAP) | Raising the assumed return increases pension income without changing economics |
| Discount rate selection | Selecting a bond universe or yield curve that produces a higher rate lowers the obligation and service cost |
| Level 3 valuations | Stale or unsupported NAVs for private equity, real estate, and hedge funds inflate plan assets |
| Misclassified assets | Treating creditor-accessible assets (rabbi trusts, employer-controlled accounts) as plan assets |
| Window-dressing contributions | Year-end contributions funded by borrowing, or in-kind contributions of employer stock or property at inflated values |
| Asset ceiling assumptions | Overstating refund rights or future contribution reductions to avoid an ACE or an IFRIC 14 liability |
| Smoothing and corridor choices | Delaying recognition of losses through MRV and amortization policy |
| Mortality and demographic assumptions | Optimistic longevity or lump-sum conversion assumptions that understate the obligation |
| Related-party plan transactions | Plan purchases of employer-affiliated assets at non-arm's-length prices |

#### Analytical Tests

1. **Plan asset roll-forward reconciliation.** Rebuild the roll-forward and confirm that the disclosed beginning balance, actual return, contributions, benefits, and ending balance tie to the fair value hierarchy table and to the balance sheet.
2. **EROA reasonableness.** Compare the EROA with the realized multi-year return and with the return implied by the target asset allocation. Illustration: an EROA of 7.0% against a realized five-year average of 4.2% overstates annual pension income by about 2.8% of assets. On 10,500 of assets that is about 294 per year, or roughly 14.7% of a pre-tax income of 2,000.
3. **Pension income share.** Track pension income or cost divided by pre-tax income and over time. Sustained earnings contribution from non-operating pension income is a quality-of-earnings flag.
4. **Discount rate benchmarking.** Compare the rate with published high-quality corporate bond curves at the same duration. For a PBO of 12,800 with a modified duration of about 12, a 50 basis point drop raises the PBO by roughly $12 \times 0.005 \times 12{,}800 \approx 768$ (approximately 6%).
5. **Allocation versus valuation consistency.** If a plan holds large illiquid positions, test whether year-end values reflect roll-forward from the latest audited NAV and the movement in public comparables.
6. **Cross-document consistency.** Tie the financial statement disclosures to actuarial valuation reports, trustee and custodian statements, and regulatory filings such as US Form 5500. Differences in contributions, benefit payments, or asset totals require explanation.
7. **Contribution timing review.** Examine cash movements and debt issuance around the reporting date, and test whether any contribution was returned or reclaimed after year-end.

[Inference] Thresholds for what counts as "aggressive" are judgment-based and vary by asset mix, geography, and period.

#### Investigative and Audit Procedures

- Obtain direct **custodian and trustee confirmations** for plan assets and independent pricing for Level 2 and Level 3 holdings.
- Review **service organization control reports** (such as SOC 1 or ISAE 3402) for custodians and administrators, and evaluate complementary user entity controls.
- Read trust deeds and plan rules to confirm **legal separation, creditor protection, and surplus return provisions**. These drive both plan asset status and refund rights under IFRIC 14.
- Inspect **MFR schedules** and agreements with trustees or regulators for contributions that may not be recoverable.
- Examine employer securities and property held by the plan, including **related-party** terms and valuation support.
- Engage an actuary or valuation specialist to challenge the discount rate, mortality, and expected-return assumptions.

**Key Points**

- Always test whether the claimed plan assets actually satisfy the qualification criteria.
- The most manipulable plan asset inputs are Level 3 valuations and year-end contributions.
- Under IFRS, the ceiling analysis depends on legal rights, so document review is central.

### Disclosure Requirements

IFRS (IAS 19.138-147) and US GAAP (ASC 715-20-50) require the following. Exact requirements vary by standard version and entity type.

- Reconciliations of opening to closing balances for the DBO, plan assets, ACE, and reimbursement rights (IFRS), or the PBO and plan assets (US GAAP).
- Plan assets disaggregated by class, with the fair value hierarchy level (US GAAP) and quoted versus unquoted status (IFRS).
- The amount of the entity's own transferable financial instruments and occupied property included in plan assets.
- Significant actuarial assumptions, including the discount rate, EROA (US GAAP), and mortality.
- Sensitivity analyses (IFRS) of the DBO to reasonably possible changes in key assumptions.
- Target and actual asset allocations, and investment policy and strategy (US GAAP).
- Expected contributions for the next period, and the effect of MFRs on the asset ceiling and future contributions (IFRS).
- The ABO and, for US GAAP, the amounts in AOCI expected to be amortized in the next period.

### Common Errors and Pitfalls

- Including unpaid contributions or non-qualifying assets in plan assets.
- Using MRV (smoothed) instead of fair value for the balance sheet funded status.
- Applying an asset ceiling under US GAAP, or omitting it under IFRS.
- Computing the ceiling at a rate other than the IAS 19 discount rate.
- Ignoring MFR shortfall contributions when assessing whether an additional liability exists.
- Letting the ACE influence the determination of past service cost or settlement gains and losses (it should not, following the 2018 amendments).
- Recycling IFRS remeasurements through profit or loss.
- Offsetting surpluses and deficits across plans without a legally enforceable right and intent to settle net.
- Netting overfunded and underfunded plans in a single US GAAP line.

**Conclusion**

Plan assets, funded status, and the asset ceiling together determine whether a DB plan appears on the balance sheet as an asset or a liability and how volatility reaches earnings. The key issues are:

- **Qualification:** whether assets truly satisfy the segregation and creditor-protection tests.
- **Measurement:** fair value, and the reliability of Level 3 valuations.
- **Framework differences:** IFRS applies an asset ceiling and an MFR liability, while US GAAP recognizes full funded status with deferred recognition through AOCI and the corridor.
- **Forensic exposure:** assumption-driven income, stale valuations, and contribution timing.

**Related Topics**

- Defined benefit obligation measurement: projected unit credit method and actuarial assumptions
- Net periodic benefit cost components and the corridor approach
- Settlements, curtailments, and plan amendments
- Multiemployer and group plans
- Other post-employment benefits (OPEB) and ASC 715-60
- Fair value hierarchy and NAV practical expedient for alternative investments
- Pension de-risking: annuity buy-ins, buy-outs, and liability-driven investing
- Regulatory funding rules and PBGC premiums
- Forensic analysis of pension assumptions and earnings quality
- IFRIC 14 minimum funding requirement scenarios