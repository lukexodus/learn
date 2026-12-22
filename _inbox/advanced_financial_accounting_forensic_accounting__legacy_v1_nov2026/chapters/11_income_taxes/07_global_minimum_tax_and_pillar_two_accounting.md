## Global Minimum Tax and Pillar Two Accounting


### Overview

The OECD/G20 Global Anti-Base Erosion (GloBE) Model Rules, known as **Pillar Two**, impose a 15% minimum effective tax rate (ETR), computed jurisdiction by jurisdiction, on large multinational enterprise (MNE) groups. Pillar Two top-up taxes are legislated by individual countries. The financial reporting questions are therefore:

- Is the top-up tax an income tax?
- Is it current or deferred?
- How should it be measured, estimated at interim dates, and disclosed?
- What control and fraud risks does it create?

This topic covers the mechanics of the rules, the accounting under IFRS (IAS 12) and US GAAP (ASC 740), disclosure practice, worked examples, the January 2026 Side-by-Side Package, and a forensic accounting lens.

**Key Points**

- Pillar Two taxes are legislated nationally. Accounting follows the law that is enacted or substantively enacted in each jurisdiction, not the OECD text itself.
- Under IFRS, a mandatory, temporary exception means entities neither recognize nor disclose deferred taxes related to Pillar Two income taxes. Current top-up tax is recognized and disclosed.
- Under US GAAP, the FASB staff's publicly stated view is that Pillar Two behaves like an alternative minimum tax. Top-up taxes are treated as period costs, and deferred taxes are not remeasured for them. This is a staff view, not authoritative guidance.
- The GloBE computation is not the IAS 12 / ASC 740 computation. Financial accounting net income is only the starting point, and many adjustments follow.
- The 2026 Side-by-Side Package changes who actually bears top-up tax, especially for US-parented groups. It does not remove the need to track Pillar Two.

---

### Background and Architecture

BEPS 2.0 has two pillars. Pillar One reallocates taxing rights over the largest and most profitable groups. Pillar Two sets a global floor. The Pillar Two rules interlock in a defined order.

| Rule | Full name | Who taxes | Basic function |
| --- | --- | --- | --- |
| QDMTT | Qualified Domestic Minimum Top-up Tax | The low-tax jurisdiction itself | Collects top-up tax locally so that other countries cannot. Creditable against IIR/UTPR. |
| IIR | Income Inclusion Rule | The parent jurisdiction | Parent entity pays top-up tax on its low-taxed subsidiaries' profits (top-down). |
| UTPR | Undertaxed Profits Rule | Other group jurisdictions | Backstop that allocates unpaid top-up tax by a formula based on employees and tangible assets. |
| STTR | Subject to Tax Rule | Source jurisdiction (treaty-based) | Outside the GloBE rules. Applies a treaty top-up on certain related-party payments taxed below 9%. |

Collection follows the order **QDMTT, then IIR, then UTPR**.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 280" width="720" height="280" role="img">
<title>Pillar Two Top-up Tax Collection Order (svg_diagram)</title>
<rect x="0" y="0" width="720" height="280" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Pillar Two Top-up Tax Collection Order (svg_diagram)</text>
<rect x="30" y="60" width="200" height="130" rx="8" fill="#e8f1fb" stroke="#2b6cb0" stroke-width="1.5" />
<text x="130" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">1. QDMTT</text>
<text x="130" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Low-tax jurisdiction taxes</text>
<text x="130" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">its own domestic shortfall</text>
<text x="130" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">first (local current tax)</text>
<rect x="260" y="60" width="200" height="130" rx="8" fill="#eaf7ec" stroke="#2f855a" stroke-width="1.5" />
<text x="360" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">2. IIR</text>
<text x="360" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Parent jurisdiction taxes</text>
<text x="360" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">remaining shortfall of</text>
<text x="360" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">low-taxed subsidiaries</text>
<text x="360" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">(top-down ordering)</text>
<rect x="490" y="60" width="200" height="130" rx="8" fill="#fdf2e3" stroke="#c05621" stroke-width="1.5" />
<text x="590" y="86" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">3. UTPR</text>
<text x="590" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Backstop for any top-up</text>
<text x="590" y="127" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">tax not yet collected,</text>
<text x="590" y="144" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">allocated by employees</text>
<text x="590" y="161" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">and tangible assets</text>
<line x1="232" y1="125" x2="258" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="462" y1="125" x2="488" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="360" y="225" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Safe harbours (transitional CbCR, QDMTT, Side-by-Side) can reduce top-up tax</text>
<text x="360" y="243" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">to zero before these rules apply.</text>
</svg>

---

### Scope and Key Definitions

**Scope.** The rules apply to MNE groups with consolidated revenue of at least €750 million in at least two of the four fiscal years immediately preceding the tested year. Excluded entities include governmental entities, international organizations, non-profits, pension funds, and certain investment funds or real estate investment vehicles that are the ultimate parent entity (UPE).

**Key terms**

- **Constituent Entity:** any group entity or permanent establishment included in the consolidated financial statements.
- **UPE (Ultimate Parent Entity):** the top entity that controls the group and prepares or would prepare consolidated statements.
- **GloBE Income or Loss:** the tax base of the minimum tax, built from financial accounting net income.
- **Covered Taxes:** taxes on income or profits, plus certain taxes in lieu of income tax and taxes on retained earnings and corporate equity.
- **Jurisdictional blending:** the ETR is computed by aggregating all Constituent Entities in a country, not entity by entity.
- **Qualified Financial Statements / consolidation reporting standard:** acceptable GAAPs include IFRS and US GAAP, plus a list of other authorized local GAAPs.

---

### The GloBE Computation

#### Step 1: GloBE Income or Loss

Begin with the Constituent Entity's financial accounting net income or loss, before consolidation eliminations. Then adjust for items including:

1. Net taxes expense (added back).
2. Excluded dividends and excluded equity gains or losses.
3. Included revaluation method gains or losses.
4. Policy disallowed expenses, such as fines and penalties above a threshold and illegal payments.
5. Prior period errors and changes in accounting principles.
6. Asymmetric foreign currency gains or losses.
7. Intragroup transactions adjusted to arm's length.
8. Pension expense adjustments and stock-based compensation elections.

#### Step 2: Adjusted Covered Taxes

$$\text{Adjusted Covered Taxes} = \text{Current Tax Expense} + \text{Total Deferred Tax Adjustment Amount} \pm \text{Other Adjustments}$$

- Exclude accrued taxes for uncertain tax positions, which are counted only when paid.
- Exclude current tax relating to excluded income.
- Reduce for refunds, and adjust for credits that are not qualified refundable tax credits.
- Recast deferred taxes recorded at a rate above 15% down to 15%.
- Recapture deferred tax liabilities that do not reverse within five years, except for listed categories (for example, certain depreciation timing differences).

#### Step 3: Jurisdictional ETR

$$\text{ETR}_j = \frac{\text{Adjusted Covered Taxes}_j}{\text{Net GloBE Income}_j}$$

#### Step 4: Top-up Tax Percentage and Excess Profit

$$\text{Top-up Tax Percentage}_j = \max\left(0,\ 15\% - \text{ETR}_j\right)$$



$$\text{Excess Profit}_j = \text{Net GloBE Income}_j - \text{SBIE}_j$$

The **Substance-Based Income Exclusion (SBIE)** carves out a routine return on real activity:

$$\text{SBIE} = r_p \times \text{Eligible Payroll Costs} + r_t \times \text{Eligible Tangible Assets}$$

In the steady state, $r_p = r_t = 5\%$. A ten-year transition schedule uses higher percentages, shown below (verify against the legislation of each implementing jurisdiction).

| Fiscal year | Payroll rate | Tangible asset rate |
| --- | --- | --- |
| 2026 | 9.4% | 7.4% |
| 2027 | 9.2% | 7.2% |
| 2028 | 8.2% | 6.6% |
| 2029 | 7.2% | 6.0% |
| 2030 | 6.2% | 5.4% |
| 2031 | 5.2% | 5.2% |
| 2032 onward | 5.0% | 5.0% |

#### Step 5: Jurisdictional Top-up Tax

$$\text{Top-up Tax}_j = \left(\text{Top-up Tax Percentage}_j \times \text{Excess Profit}_j\right) + \text{Additional Current Top-up Tax}_j - \text{QDMTT}_j$$

The additional current top-up tax covers post-filing adjustments to prior years and recaptured deferred tax.

#### De Minimis Exclusion

A jurisdiction may be excluded by election if average GloBE revenue is below €10 million **and** average GloBE income is below €1 million.

#### Reporting

In-scope groups file a **GloBE Information Return (GIR)** in a standardized format. The filing is generally due 15 months after fiscal year end, or 18 months for the first transition year. Some jurisdictions require local registration, notification, and domestic top-up tax returns as well.

---

### Deferred Taxes: GloBE Versus Financial Reporting

Deferred taxes appear in two different places, and the two treatments should not be confused.

1. **Within the GloBE ETR.** Deferred tax expense is part of Adjusted Covered Taxes (the "Total Deferred Tax Adjustment Amount"), and is recast or recaptured as noted above.
2. **Within the financial statements.** The accounting question is whether Pillar Two taxes create or change deferred tax assets and liabilities. IFRS answers with a temporary exception. US GAAP answers with the AMT analogy.

**Transition rules.** On entry into the regime, opening deferred tax assets and liabilities are generally taken into account at the lower of the minimum rate and the applicable domestic rate. Deferred tax assets arising from certain intragroup asset transfers after 30 November 2021 are restricted, unless the transfer was taxed at 15% or more.

**GloBE loss election.** A GloBE loss election creates a deferred tax asset (the GloBE Loss DTA) at 15% of the loss, which is used against future GloBE income in that jurisdiction.

---

### Safe Harbours and the 2026 Side-by-Side Package

Safe harbours deem top-up tax to be zero, simplifying both computation and compliance. The main ones are:

| Safe harbour | Concept |
| --- | --- |
| Transitional CbCR Safe Harbour (TCSH) | Uses Qualified Country-by-Country Reporting data. Three tests: de minimis, simplified ETR (15%, 15%, 16%, 17% in successive years), and routine profits. Passing any one test sets top-up tax to zero for that jurisdiction and year. |
| QDMTT Safe Harbour | If a jurisdiction's QDMTT meets the qualifying standard, IIR/UTPR top-up tax for that jurisdiction is deemed zero. |
| Transitional UTPR Safe Harbour | Temporary relief from the UTPR for UPE jurisdictions with a sufficiently high headline corporate rate. |
| Side-by-Side Safe Harbour (2026) | Exempts qualifying groups from the IIR and UTPR. See below. |
| UPE Safe Harbour (2026) | Narrower protection tied to the UPE jurisdiction. See below. |
| Substance-based Tax Incentive Safe Harbour (2026) | Limits the reduction of covered taxes caused by certain tax incentives. |
| Simplified ETR Safe Harbour (2026) | Permanent simplified computation available to QDMTT jurisdictions and Side-by-Side groups. |

**The Side-by-Side Package (published 5 January 2026).** The OECD/G20 Inclusive Framework agreed this package on 5 January 2026. It gives effect to the shared "side-by-side" approach reached by the G7 in 2025.

- The Side-by-Side safe harbour starts with fiscal years from 1 January 2026, and on the publication date only the United States met the eligibility criteria. [rsm](https://www.rsm.global/ireland/node/693)
- Groups whose ultimate parent sits in a jurisdiction with sufficiently robust domestic and worldwide tax regimes can elect to exempt group members from the IIR and UTPR for fiscal years beginning on or after 1 January 2026, and the package also adds a separate UPE Safe Harbour that protects against the UTPR on earnings sourced in the parent's own jurisdiction without blocking the IIR or UTPR elsewhere. [bakermckenzie](https://www.bakermckenzie.com/en/insight/publications/2026/01/pillar-two-side-by-side-package-released)
- The package extends the Transitional CbCR Safe Harbour for another year at the same 17% rate, and introduces both a Substance-based Tax Incentive Safe Harbour and a permanent Simplified ETR Safe Harbour. [Inference: this implies the TCSH now reaches fiscal years beginning on or before 31 December 2027, but the exact dates should be confirmed against the OECD text.] [bakermckenzie](https://www.bakermckenzie.com/en/insight/publications/2026/01/pillar-two-side-by-side-package-released)
- QDMTTs continue to apply in QDMTT jurisdictions even where a group qualifies for the Side-by-Side Safe Harbour. [bakermckenzie](https://www.bakermckenzie.com/en/insight/publications/2026/01/pillar-two-side-by-side-package-released)
- The Inclusive Framework also acknowledged that further improvements are needed and committed to a continuing work program of clarifications and simplifications. [mondaq](https://www.mondaq.com/unitedstates/tax-authorities/1734800/oecd-inclusive-framework-reaches-agreement-on-pillar-two-side-by-side-package)

**Accounting relevance.** The package affects the *measurement of current tax and the disclosure of exposure*. A US-parented group that elects the Side-by-Side Safe Harbour should generally expect little or no IIR/UTPR top-up tax from 2026, while QDMTT exposure in foreign jurisdictions remains. Accounting for fiscal years before 2026 is not changed by the package, and IIR/UTPR exposure may remain for those periods. [Unverified: precise computational mechanics of each new safe harbour should be validated against the primary OECD text and local legislation.]

**Interaction with US domestic reform.** The 2025 US tax legislation (the One Big Beautiful Bill Act) reworked the international regime, rebranding GILTI as net CFC tested income (NCTI) and FDII as foreign-derived deduction eligible income (FDDEI), generally effective for 2026. [Inference: the headline effective rates are about 12.6% and 14%, but actual rates vary by taxpayer facts.] The US regime's relationship to Pillar Two is a key reason the Side-by-Side approach exists.

---

### Accounting Under IFRS (IAS 12)

#### Is Top-up Tax an Income Tax?

IAS 12 applies to income taxes, defined as taxes based on taxable profit. The 2023 amendment's new paragraph 4A clarifies that IAS 12 applies to income taxes arising from tax law enacted or substantively enacted to implement the Pillar Two Model Rules, including QDMTTs. In practice, top-up taxes computed on GloBE income are treated as income taxes.

#### The Temporary Exception (Paragraphs 4A, 88A–88D)

In May 2023, the IASB amended IAS 12 after stakeholders raised concerns about applying deferred tax requirements to the new regime. The Board's stated reasoning was that entities needed time to work out how to apply IAS 12 principles to deferred taxes related to top-up tax, so it introduced a temporary exception to recognizing and disclosing such deferred tax assets and liabilities. [betterregulation](https://service.betterregulation.com/document/655105)

**Key features**

- **Mandatory:** an entity neither recognizes nor discloses deferred tax assets and liabilities related to Pillar Two income taxes.
- **Retrospective:** applied immediately on issue (May 2023) and in accordance with IAS 8.
- **No sunset date:** the exception has no stated end date. [Verify whether the IASB has since changed or removed it.]
- **Disclose the use of the exception** (paragraph 88A).
- **Scope of "Pillar Two income taxes":** top-up taxes under legislation enacted or substantively enacted to implement the Model Rules, including QDMTT, IIR, and UTPR.

#### Current Tax Disclosures (Paragraphs 88B–88D)

| Period type | Disclosure |
| --- | --- |
| Legislation enacted or substantively enacted but not yet in effect | Known or reasonably estimable information that helps users understand the entity's exposure to Pillar Two income taxes. If this is not known or reasonably estimable, say so and describe progress in assessing exposure. |
| Legislation in effect | Separately disclose current tax expense (income) related to Pillar Two income taxes. |

**Examples of exposure information** (illustrative):

- Qualitative description of how the group is affected and which jurisdictions create the exposure.
- Quantitative indicators such as the proportion of profits subject to Pillar Two income taxes and the average effective tax rate on those profits.
- How the group's average effective tax rate would have changed had Pillar Two been in effect.

The disclosure requirements applied to annual periods beginning on or after 1 January 2023. They were not required in interim periods ending on or before 31 December 2022 [as drafted for calendar-year reporters, the relief applied to the earliest interim periods]. The temporary exception itself applied immediately.

#### Substantive Enactment

Under IAS 12, current tax is measured at rates enacted or substantively enacted at the reporting date. Because jurisdictions legislate on different timelines, an entity may have QDMTT in force in one jurisdiction, IIR enacted but not yet effective in another, and UTPR in a third. Each jurisdiction's law is assessed separately.

#### Other IFRS Considerations

- **Tax rate reconciliation (IAS 12.81(c)):** top-up taxes are typically a separate reconciling item between the statutory and effective rate.
- **Recoverability and measurement of existing deferred taxes:** because the exception prohibits recognizing deferred taxes for Pillar Two taxes, existing deferred taxes are not remeasured to reflect the top-up tax.
- **Standalone and subsidiary statements:** where an entity bears QDMTT, it is local current tax. Where IIR top-up tax arises at the parent but relates to subsidiary profits, allocation and recharge arrangements within the group, such as contribution agreements, determine which entity records the expense. [Inference: practice is evolving and is policy-driven, so document the policy.]

---

### Accounting Under US GAAP (ASC 740)

**FASB staff view.** FASB staff members have publicly expressed the following views. They are **not authoritative GAAP**, but they are widely followed in practice.

- Pillar Two is an income tax within the scope of ASC 740 because it is based on income.
- It is similar to an alternative minimum tax (AMT) rather than a change to the regular tax regime.
- Therefore, deferred taxes are **not** adjusted for the effect of Pillar Two top-up taxes on existing temporary differences.
- Top-up taxes are generally recognized as **period costs** in the period in which they are incurred.

**Interim reporting (ASC 740-270).** Top-up taxes arise on an annual jurisdictional basis. Practice generally includes them in the estimated annual effective tax rate (AETR) when they can be reasonably estimated, and treats them discretely otherwise. [Inference: practice may vary, so document the policy.]

**Disclosures.**

- ASC 740-10-50 requires standard disclosures of components of tax expense and the rate reconciliation.
- ASU 2023-09 (Improvements to Income Tax Disclosures) expands rate reconciliation categories and requires disaggregated income taxes paid by jurisdiction. Public business entities adopt for annual periods beginning after 15 December 2024, and others one year later. Pillar Two top-up taxes may appear within the foreign tax effects categories or as a separate item where material.
- For SEC registrants, MD&A (Item 303) expects discussion of known trends and uncertainties, including expected material effects of Pillar Two on tax expense and cash taxes.

---

### IFRS vs US GAAP Comparison

| Topic | IFRS (IAS 12) | US GAAP (ASC 740) |
| --- | --- | --- |
| Characterization | Income tax; paragraph 4A in scope | Income tax; AMT-like (FASB staff view) |
| Deferred tax | Mandatory temporary exception: neither recognize nor disclose | No remeasurement of existing deferred taxes for top-up tax |
| Current top-up tax | Current tax expense; disclosed separately (88C) | Period cost when incurred |
| Exposure disclosure before effective date | Required: qualitative and quantitative where known or reasonably estimable (88D) | Evaluated under MD&A and general disclosure principles |
| Authority | Standard text | Staff view, not authoritative |
| Interim | Best estimate of annual weighted-average rate (IAS 34) | AETR or discrete, by policy (ASC 740-270) |

---

### Process Flow for Accounting and Compliance

```mermaid
flowchart TD
    A["Start: MNE group"] --> B{"Revenue of EUR 750m or more in 2 of 4 prior years?"}
    B -- No --> C["Out of scope: no Pillar Two top-up tax"]
    B -- Yes --> D["Map jurisdictions and enacted legislation"]
    D --> E{"Safe harbour available for the jurisdiction and year?"}
    E -- Yes --> F["Top-up tax deemed zero for that jurisdiction"]
    E -- No --> G["Compute GloBE income and Adjusted Covered Taxes"]
    G --> H["Compute jurisdictional ETR"]
    H --> I{"ETR below 15 percent?"}
    I -- No --> F
    I -- Yes --> J["Apply SBIE and compute top-up tax"]
    J --> K{"QDMTT in the jurisdiction?"}
    K -- Yes --> L["Local entity records QDMTT as current tax"]
    K -- No --> M["IIR at parent or UTPR backstop"]
    L --> N["Record current tax and disclose"]
    M --> N
    F --> O["Disclose safe harbour reliance and exposure"]
    N --> P["Prepare GIR and local returns"]
    O --> P
```

---

### Worked Examples

#### Example 1: Basic Top-up Tax Computation

**Example**

A group operates in Jurisdiction A (no QDMTT). Inputs for fiscal year 2026:

- Net GloBE Income: $200m
- Adjusted Covered Taxes: $20m
- Eligible payroll: $40m
- Eligible tangible assets: $100m

Step 1, ETR:

$$\text{ETR} = \frac{20}{200} = 10\%$$

Step 2, Top-up percentage: $15\% - 10\% = 5\%$.

Step 3, SBIE (2026 rates):

$$\text{SBIE} = 9.4\% \times 40 + 7.4\% \times 100 = 3.76 + 7.40 = 11.16$$

Step 4, Excess profit: $200 - 11.16 = 188.84$.

Step 5, Top-up tax: $5\% \times 188.84 = 9.442$.

**Output**

Jurisdictional top-up tax is approximately $9.44m, collected through the IIR at the parent (or the UTPR if the IIR does not apply).

#### Example 2: Building GloBE Income and Covered Taxes from the Financial Statements

**Example**

Jurisdiction B, aggregate of all Constituent Entities (amounts in $m):

| Item | Amount |
| --- | --- |
| Net profit after tax (financial statements) | 270 |
| Add back: income tax expense (current 14, deferred 6) | +20 |
| Add: policy disallowed expenses (fines) | +5 |
| Less: excluded dividends | −15 |
| **Net GloBE Income** | **280** |

Covered taxes:

| Item | Amount |
| --- | --- |
| Current tax expense | 14 |
| Deferred tax expense | 6 |
| Less: uncertain tax position accrual excluded | −1 |
| **Adjusted Covered Taxes** | **19** |

ETR: $19 / 280 = 6.79\%$, so the top-up percentage is $15\% - 6.79\% = 8.21\%$.

SBIE: payroll $50m and tangible assets $150m give $0.094 \times 50 + 0.074 \times 150 = 4.70 + 11.10 = 15.80$.

Excess profit: $280 - 15.80 = 264.20$.

Top-up tax: $8.21\% \times 264.20 \approx 21.70$.

**Output**

Top-up tax is approximately $21.7m. If Jurisdiction B has a qualifying QDMTT, the local entity pays it and records it as local current tax. The IIR top-up tax at the parent is then reduced to zero by the QDMTT credit.

#### Example 3: Deferred Tax Recast

**Example**

A jurisdiction has a statutory rate of 25%. The financial statements record deferred tax expense of $2.5m on a $10m originating temporary difference. For GloBE purposes, deferred tax is recast at 15% when the statutory rate is higher, so the adjustment is $15\% \times 10 = 1.5$.

**Output**

Deferred tax counted in Adjusted Covered Taxes is $1.5m, not $2.5m. For financial reporting, the $2.5m is still the amount recognized under IAS 12 or ASC 740. The temporary exception under IFRS has no effect on the recast, because the recast belongs to the GloBE computation and not to the financial statements.

#### Example 4: Journal Entry

**Example**

Using Example 2's $21.7m top-up tax, where the group pays it through a QDMTT (amounts in $m):

| Account | Debit | Credit |
| --- | --- | --- |
| Income tax expense: current (Pillar Two) | 21.7 |  |
| Current tax payable |  | 21.7 |

If instead the parent pays an IIR top-up tax and recharges the subsidiary under an intragroup agreement, the parent records current tax payable and an intercompany receivable, and the subsidiary records an intercompany payable. The intercompany balances eliminate on consolidation, while the Pillar Two current tax expense remains.

#### Example 5: Illustrative IFRS Disclosure Note

**Example**

> *Pillar Two.* The group is within the scope of the OECD Pillar Two model rules. Legislation implementing a qualified domestic minimum top-up tax is in effect in Jurisdiction B and legislation implementing the income inclusion rule is in effect in the parent's jurisdiction for the year ended 31 December 2026. The group has applied the mandatory temporary exception in IAS 12 and has neither recognized nor disclosed information about deferred tax assets and liabilities related to Pillar Two income taxes. Current tax expense related to Pillar Two income taxes was $21.7m (2025: $nil). Based on the transitional safe harbour tests, the group expects no top-up tax in most jurisdictions where its effective tax rate is below 15%. Exposure to top-up tax remains in Jurisdiction B.

---

### Computation Aid

A short Python function for the jurisdictional top-up tax illustrates the logic.

```python
def jurisdictional_top_up(globe_income, adjusted_covered_taxes, payroll, tangible,
                          payroll_rate=0.094, tangible_rate=0.074,
                          min_rate=0.15, qdmtt=0.0, additional_current_top_up=0.0):
    """Top-up tax for one jurisdiction. Inputs in the same currency unit."""
    if globe_income <= 0:
        return {"etr": None, "top_up": max(0.0, additional_current_top_up - qdmtt)}
    etr = adjusted_covered_taxes / globe_income
    top_up_pct = max(0.0, min_rate - etr)
    sbie = payroll_rate * payroll + tangible_rate * tangible
    excess_profit = max(0.0, globe_income - sbie)
    top_up = max(0.0, top_up_pct * excess_profit + additional_current_top_up - qdmtt)
    return {"etr": etr, "top_up_pct": top_up_pct, "sbie": sbie,
            "excess_profit": excess_profit, "top_up": top_up}

print(jurisdictional_top_up(280, 19, 50, 150))
```

**Output**

```text
{'etr': 0.0678..., 'top_up_pct': 0.0821..., 'sbie': 15.8,
 'excess_profit': 264.2, 'top_up': 21.70...}
```

The function is a teaching simplification. It ignores election effects, the GloBE loss carry-forward, stateless entities, and the sequence of allocation among IIR, UTPR, and QDMTT.

---

### Forensic Accounting Perspective

Pillar Two creates new incentives and new data risks. A forensic examiner should treat the jurisdictional ETR, safe harbour elections, and top-up tax accruals as areas of heightened fraud and error risk.

| Risk area | Red flag or manipulation | Forensic procedure |
| --- | --- | --- |
| Scope testing | Revenue stated just below €750m through timing, classification, or group structuring | Recompute consolidated revenue for the four prior years. Review acquisitions and disposals, restatements, and revenue cut-off. |
| Safe harbour reliance | Using Country-by-Country Reporting data not prepared from qualified financial statements, or inconsistent with the audited consolidation | Reconcile CbCR to the consolidated statements and to the GIR. Test the qualified status of data sources. |
| GloBE income adjustments | Aggressive use of exclusions, such as classifying income as excluded dividends or equity gains | Obtain support for each adjustment and test classification. |
| Covered taxes | Overstated covered taxes through misclassified non-income taxes, or refunds not netted | Trace to tax returns and payments. Test refund and credit treatment. |
| Uncertain tax positions | Accruals included in covered taxes that should be excluded | Review the tax contingency roll-forward and its treatment in the GloBE file. |
| Deferred taxes | Ignoring the 15% recast, or not tracking the five-year recapture | Test recast schedules and DTL reversal patterns. |
| Intragroup transfers | Asset transfers or financing arrangements designed to create deferred tax assets or shift income into low-tax jurisdictions | Review transfer pricing files and transaction timing. |
| SBIE inputs | Inflated payroll or tangible asset bases | Agree payroll to payroll registers and tangible assets to fixed asset registers. |
| Tax incentive classification | Treating a non-refundable credit as a refundable credit (or the reverse) to change the ETR | Review credit terms against the qualified refundable credit criteria and the accounting classification. |
| Financial statement disclosures | Understating exposure or omitting Pillar Two disclosures | Compare disclosures to internal models and board materials. |

**Controls to examine**

- Data lineage from the ERP to the tax provision and the GIR.
- Version control and review of safe harbour and election decisions.
- Segregation of duties between tax computation and review.
- Alignment among the tax department, the controller, and external auditors on interpretive positions.
- For issuers subject to internal control over financial reporting requirements, whether Pillar Two computations are in scope of key controls.

---

### Implementation Roadmap

1. **Scoping and legal mapping:** list entities, jurisdictions, and the status of enacted legislation for each.
2. **Data readiness:** build the data model for GloBE income, covered taxes, payroll, tangible assets, and deferred tax detail by Constituent Entity.
3. **Safe harbour testing:** test each jurisdiction and year against available safe harbours before running the full computation.
4. **Full computation:** run the GloBE computation only for jurisdictions that fail the safe harbours.
5. **Accounting policy memo:** document the IFRS or US GAAP treatment, the interim approach, and the allocation of top-up tax among entities.
6. **Disclosure drafting:** prepare exposure disclosures and the rate reconciliation line.
7. **Compliance filings:** prepare GIRs, notifications, and domestic top-up tax returns.
8. **Monitoring:** track new OECD guidance and local law changes.

---

### Common Pitfalls

- Treating the IAS 12 effective rate as the GloBE ETR. The two use different bases, deferred tax treatments, and aggregation levels.
- Assuming the IFRS temporary exception covers current tax. It does not, and current Pillar Two tax is recognized and disclosed.
- Treating FASB staff views as authoritative GAAP.
- Failing to reassess jurisdiction-by-jurisdiction substantive enactment each reporting date.
- Assuming a safe harbour applies in all years. Safe harbours are time-limited or condition-dependent, and each must be tested.
- Ignoring QDMTT exposure for groups that qualify for the Side-by-Side Safe Harbour.
- Using unaudited or non-qualified data in safe harbour tests.

---

**Conclusion**

Pillar Two accounting combines a new, national, jurisdiction-by-jurisdiction minimum tax with accounting frameworks designed for conventional income taxes. Under IFRS, the temporary exception removes deferred tax recognition and disclosure for Pillar Two taxes, and current tax and exposure disclosures carry the information load. Under US GAAP, the AMT-like treatment points to period-cost recognition. The January 2026 Side-by-Side Package changes the practical exposure of many groups, notably US-parented groups, while QDMTT, safe harbour eligibility, and data quality continue to drive the accounting, the compliance burden, and the forensic risk.

**Related Topics**

- Deferred tax accounting under IAS 12 and ASC 740, including rate changes and substantive enactment
- Uncertain tax positions (IFRIC 23 and ASC 740-10)
- Interim tax reporting under IAS 34 and ASC 740-270
- Country-by-Country Reporting and qualified financial statements
- Transfer pricing and arm's length adjustments in GloBE income
- Qualified refundable tax credits and marketable transferable tax credits
- Tax controls, ICFR, and audit of the income tax provision
- Forensic analytics of effective tax rates and cash taxes by jurisdiction
- Pillar One (Amount A and Amount B)
- Global Information Return preparation and local filing regimes