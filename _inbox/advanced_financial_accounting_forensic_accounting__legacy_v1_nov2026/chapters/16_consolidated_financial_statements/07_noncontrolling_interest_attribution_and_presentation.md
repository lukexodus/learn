## Noncontrolling Interest Attribution and Presentation


### Overview

When a parent controls a subsidiary without owning 100% of its equity, the consolidated financial statements include 100% of the subsidiary's assets, liabilities, income, and expenses. The equity not owned by the parent is the **noncontrolling interest (NCI)**, called **non-controlling interests** under IFRS.

Two linked tasks follow from this:

1. **Attribution:** splitting consolidated profit, other comprehensive income (OCI), and equity between the owners of the parent and the NCI.
2. **Presentation:** showing the NCI in the right place in each primary statement and in the disclosures.

Both IFRS 10 and ASC 810 adopt the **economic entity** view. The NCI is a component of group equity, not a liability and not a deduction from income.

**Key Points**

- Consolidated net income is the same whatever the NCI percentage. Attribution only splits it between the controlling and noncontrolling owners.
- Profit or loss and each component of OCI are attributed to the owners of the parent and to the NCI, **even if the NCI ends up with a deficit balance** (IFRS 10 B94; ASC 810-10-45).
- The NCI is presented **within equity, separately from the parent owners' equity**.
- The NCI's share of income is calculated on **adjusted** subsidiary income. Adjustments are fair-value differential amortization, upstream unrealized profit, and (under the full goodwill method) goodwill impairment.
- IFRS 3 allows NCI to be measured at acquisition at **fair value or at the proportionate share of identifiable net assets**, chosen transaction by transaction. US GAAP (ASC 805) requires **fair value**.
- Changes in ownership that leave control intact are **equity transactions**. They produce no gain, loss, or goodwill.
- Basic and diluted EPS use only the profit attributable to the parent's ordinary shareholders.
- Paragraph references and wording vary by standard version and jurisdiction. Verify them against the framework currently applicable to the reporting entity.

### Conceptual Framework

| Theory | Treatment of NCI | Status |
| --- | --- | --- |
| Proprietary / parent company | NCI is a liability or a deduction. Only the parent's share of net assets is consolidated. | Largely superseded |
| Parent company extension | Parent's share at fair value, NCI's share at book value. | Largely superseded |
| **Economic entity** | 100% of net assets at fair value. NCI is equity, shown separately. | Basis of IFRS 10 and ASC 810 |

The economic entity view explains why the NCI is shown in equity, why NCI receives its share of losses, and why transactions with the NCI as owners are equity transactions.

### Standards Framework

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Initial NCI measurement | IFRS 3.19: fair value or proportionate share of identifiable net assets (choice per acquisition) | ASC 805-20-30-1: fair value |
| Goodwill | Full goodwill (NCI at fair value) or partial goodwill (proportionate method) | Always full goodwill |
| Presentation in equity | IFRS 10.22; IAS 1.54(q) | ASC 810-10-45-16 |
| Income attribution | IAS 1.81B | ASC 810-10-45-17 and 45-19 |
| Deficit NCI balance | Permitted (IFRS 10 B94) | Permitted (ASC 810-10-45) |
| Cumulative preferred shares of subsidiary | IFRS 10 B95 | Practice follows the same principle |
| Ownership changes without loss of control | IFRS 10 B96 | ASC 810-10-45-23 |
| Goodwill impairment allocation | IAS 36 Appendix C | ASC 350-20-35-57A |
| Put options over NCI | IAS 32.23: financial liability; subsequent accounting shows diversity in practice | ASC 480-10-S99-3A: temporary (mezzanine) equity for SEC registrants |
| Cash flows | IAS 7.42A: financing | ASC 230: financing |
| Disclosure | IFRS 12.12 and B10 | ASC 810-10-50-1A |

**Notes**

- IFRS 18 replaces IAS 1 for annual periods beginning on or after 1 January 2027. The requirement to show profit attributable to owners of the parent and to NCI is expected to continue. [Verify the current IFRS 18 text.]
- Under IFRS 10 B89, attribution is based on **present ownership interests**. Potential voting rights are generally ignored unless they give access to returns now.
- Under US GAAP, a primary beneficiary of a variable interest entity (VIE) also attributes the entity's income and equity to outside interest holders.

### Attribution Mechanics

```mermaid
flowchart TD
    A[Subsidiary reported net income] --> B[Less: amortization of fair-value differentials]
    B --> C[Less: upstream unrealized profit at year end]
    C --> D[Add: upstream profit realized this year]
    D --> E[Adjusted subsidiary income]
    E --> F{Goodwill method}
    F -->|Full goodwill| G[Deduct goodwill impairment, shared by profit ratio]
    F -->|Partial goodwill| H[Impairment charged to parent only]
    G --> I[Split by NCI percentage]
    H --> I
    E --> J{Cumulative preferred held by outsiders?}
    J -->|Yes| K[Preferred dividend to NCI first, then residual split on common]
    J -->|No| I
    K --> I
    I --> L[Income attributable to NCI]
    I --> M[Income attributable to parent owners]
```

**Adjusted subsidiary income**

$$NI_S^{adj} = NI_S - A_{FV} - U_{up}^{end} + U_{up}^{beg}$$

- $NI_S$ is the subsidiary's reported net income.
- $A_{FV}$ is the depreciation or amortization of acquisition-date fair-value differentials.
- $U_{up}^{end}$ is upstream unrealized profit deferred at year-end, from sales by the subsidiary to the parent or to a sister subsidiary.
- $U_{up}^{beg}$ is upstream unrealized profit from the prior year that is realized in the current year.

*Refresher:* Unrealized intragroup profit is eliminated in full on consolidation. When the seller is the subsidiary, the elimination is shared with the NCI in proportion to ownership. When the seller is the parent, the NCI is unaffected.

**Income attributable to NCI (full goodwill method)**

$$NI_{NCI} = NCI\% \times \left(NI_S^{adj} - Imp_{GW}\right)$$

Under the partial goodwill method, the NCI is not charged with goodwill impairment, so $NI_{NCI} = NCI\% \times NI_S^{adj}$.

**NCI roll-forward**

$$NCI_{end} = NCI_{beg} + NI_{NCI} + OCI_{NCI} - Div_{NCI} \pm \Delta_{own}$$

- $\Delta_{own}$ captures NCI added at acquisition and changes from ownership transactions.

**NCI balance proof**

$$NCI_{end} = NCI\% \times \left(E_S + D_{unam} - U_{up}^{end}\right) + GW_{NCI}$$

- $E_S$ is the subsidiary's book equity.
- $D_{unam}$ is the unamortized fair-value differential.
- $GW_{NCI}$ is the unimpaired goodwill attributable to the NCI (zero under the partial goodwill method).

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 210" width="760" height="210" font-family="Arial, sans-serif" font-size="12">
<title>NCI Roll-Forward (svg_diagram)</title>
<text x="380" y="26" text-anchor="middle" font-size="15" font-weight="bold">NCI Roll-Forward (svg_diagram)</text>
<rect x="15" y="70" width="105" height="70" fill="#e8f0fe" stroke="#333" />
<text x="67" y="100" text-anchor="middle">Opening</text>
<text x="67" y="118" text-anchor="middle">NCI</text>
<rect x="140" y="70" width="105" height="70" fill="#e6f4ea" stroke="#333" />
<text x="192" y="100" text-anchor="middle">+ Share of</text>
<text x="192" y="118" text-anchor="middle">adjusted income</text>
<rect x="265" y="70" width="105" height="70" fill="#e6f4ea" stroke="#333" />
<text x="317" y="100" text-anchor="middle">+ Share of</text>
<text x="317" y="118" text-anchor="middle">OCI</text>
<rect x="390" y="70" width="105" height="70" fill="#fce8e6" stroke="#333" />
<text x="442" y="100" text-anchor="middle">- Dividends</text>
<text x="442" y="118" text-anchor="middle">to NCI</text>
<rect x="515" y="70" width="105" height="70" fill="#fff4e5" stroke="#333" />
<text x="567" y="100" text-anchor="middle">+/- Ownership</text>
<text x="567" y="118" text-anchor="middle">changes</text>
<rect x="640" y="70" width="105" height="70" fill="#e8f0fe" stroke="#333" />
<text x="692" y="100" text-anchor="middle">Closing</text>
<text x="692" y="118" text-anchor="middle">NCI</text>
<line x1="120" y1="105" x2="138" y2="105" stroke="#333" stroke-width="2" marker-end="url(#nciarr)" />
<line x1="245" y1="105" x2="263" y2="105" stroke="#333" stroke-width="2" marker-end="url(#nciarr)" />
<line x1="370" y1="105" x2="388" y2="105" stroke="#333" stroke-width="2" marker-end="url(#nciarr)" />
<line x1="495" y1="105" x2="513" y2="105" stroke="#333" stroke-width="2" marker-end="url(#nciarr)" />
<line x1="620" y1="105" x2="638" y2="105" stroke="#333" stroke-width="2" marker-end="url(#nciarr)" />
<text x="380" y="180" text-anchor="middle">Presented within equity, separately from equity of owners of the parent</text>
</svg>

### Initial Measurement at Acquisition

**Goodwill (full method, NCI at fair value)**

$$GW = FV_{consideration} + FV_{NCI} - FV_{identifiable\ net\ assets}$$

**Goodwill (partial method, NCI at proportionate share, IFRS only)**

$$GW = FV_{consideration} + NCI\% \times FV_{identifiable\ net\ assets} - FV_{identifiable\ net\ assets}$$

The full-method NCI usually differs from the proportionate amount. The difference is the goodwill attributable to the NCI, which can be lower than the parent's per-share goodwill because of the absence of a control premium.

### Worked Example 1: Attribution and Roll-Forward

**Facts** (amounts in currency units, CU)

- On 1 January Year 1, P acquires 80% of S for 880,000 cash.
- S's book equity at acquisition: common stock 500,000 and retained earnings 400,000, total 900,000.
- S's equipment has a fair value 100,000 above book value, with 10 years of remaining life (straight-line).
- All other identifiable net assets have fair values equal to book values.
- The fair value of the 20% NCI is 210,000.
- Year 1: S reports net income of 120,000 and declares dividends of 40,000. P's own net income, excluding income from S, is 300,000.

**Step 1: Acquisition-date measurement**

| Item | Full goodwill | Partial goodwill (IFRS) |
| --- | --- | --- |
| Fair value of identifiable net assets | 1,000,000 | 1,000,000 |
| NCI at acquisition | 210,000 | 200,000 (20% × 1,000,000) |
| Goodwill | 90,000 (880,000 + 210,000 − 1,000,000) | 80,000 (880,000 + 200,000 − 1,000,000) |
| Goodwill attributable to parent | 80,000 | 80,000 |
| Goodwill attributable to NCI | 10,000 | 0 |

**Step 2: Adjusted subsidiary income and attribution (Year 1)**

- Excess depreciation: $100{,}000 / 10 = 10{,}000$
- Adjusted income: $120{,}000 - 10{,}000 = 110{,}000$

| Item | Amount |
| --- | --- |
| NCI share (20% × 110,000) | 22,000 |
| Parent share of S (80% × 110,000) | 88,000 |
| P's own net income | 300,000 |
| **Net income attributable to owners of parent** | **388,000** |
| **Consolidated net income** (300,000 + 110,000) | **410,000** |

**Step 3: NCI roll-forward**

| Item | Full goodwill | Partial goodwill |
| --- | --- | --- |
| NCI at acquisition | 210,000 | 200,000 |
| Share of adjusted income | 22,000 | 22,000 |
| Dividends to NCI (20% × 40,000) | (8,000) | (8,000) |
| **NCI at 31 December Year 1** | **224,000** | **214,000** |

**Step 4: Proof of the closing NCI (full goodwill)**

- S's closing book equity: $900{,}000 + 120{,}000 - 40{,}000 = 980{,}000$
- Unamortized equipment differential: $100{,}000 - 10{,}000 = 90{,}000$
- NCI: $20\% \times (980{,}000 + 90{,}000) + 10{,}000 = 214{,}000 + 10{,}000 = 224{,}000$

**Step 5: Investment account (equity method on P's books)**

- $880{,}000 + 88{,}000 - 80\% \times 40{,}000 = 936{,}000$

**Worksheet elimination entries (full goodwill)**

| Entry | Account | Debit | Credit |
| --- | --- | --- | --- |
| E1: investment and equity at acquisition | Common stock, S | 500,000 |  |
|  | Retained earnings, S (1 January) | 400,000 |  |
|  | Equipment | 100,000 |  |
|  | Goodwill | 90,000 |  |
|  | Investment in S |  | 880,000 |
|  | Noncontrolling interest |  | 210,000 |
| E2: equity income, dividends, NCI share | Income from S | 88,000 |  |
|  | NCI in net income | 22,000 |  |
|  | Dividends declared, S |  | 40,000 |
|  | Investment in S |  | 56,000 |
|  | Noncontrolling interest |  | 14,000 |
| E3: excess depreciation | Depreciation expense | 10,000 |  |
|  | Accumulated depreciation |  | 10,000 |

Checks:

- E1 debits and credits each total 1,090,000.
- E2 debits and credits each total 110,000.
- The investment is credited 880,000 + 56,000 = 936,000, which clears the full equity-method balance.
- The NCI credits total 210,000 + 14,000 = 224,000, which matches the roll-forward.

**Goodwill impairment variation**

Suppose total goodwill impairment of 18,000 is recognized at the end of Year 1 (full goodwill method).

- IAS 36 (Appendix C) and ASC 350-20-35-57A allocate the impairment between parent and NCI on the same basis as profit or loss is allocated, here 80/20.
- Parent: 14,400. NCI: 3,600.
- The NCI's charge of 3,600 is below its goodwill of 10,000, so no amount exceeds the NCI goodwill.
- Under the IFRS partial method, only the parent's goodwill is recognized, so the NCI is not charged. The impairment test grosses up recognized goodwill for the NCI's notional share. [Verify against IAS 36 Appendix C and its illustrative example before applying.]

### Worked Example 2: Subsidiary with Cumulative Preferred Shares

**Facts**

- S has 100,000 of 6% cumulative preferred shares held by outside investors, classified as equity.
- P owns 80% of S's common shares.
- S's net income is 200,000, and no preferred dividend has been declared.
- No fair-value adjustments apply.

**Attribution**

- Preferred entitlement for the year: $6\% \times 100{,}000 = 6{,}000$. Under IFRS 10 B95, this is allocated to NCI **whether or not declared**, because the shares are cumulative.
- Income available to common: $200{,}000 - 6{,}000 = 194{,}000$

| Holder | Computation | Amount |
| --- | --- | --- |
| NCI, preferred | 6% × 100,000 | 6,000 |
| NCI, common (20%) | 20% × 194,000 | 38,800 |
| **Total NCI** |  | **44,800** |
| Parent (80% of common) | 80% × 194,000 | 155,200 |
| **Total** |  | **200,000** |

If the preferred shares were **non-cumulative**, only dividends declared would be allocated to the preferred holders. Preferred shares classified as **liabilities** under IAS 32 are not NCI. Their dividends are finance costs.

### Deficit Balances

**Example**

- P owns 70% of S. The NCI balance at the start of the year is 40,000.
- S's adjusted loss for the year is 150,000.
- NCI share: $30\% \times 150{,}000 = 45{,}000$
- Closing NCI: $40{,}000 - 45{,}000 = (5{,}000)$

The NCI continues to absorb its share of losses even though the balance is negative. The deficit is presented as a negative NCI within equity.

Practical matters:

- A persistent deficit may signal going-concern or recoverability concerns at the subsidiary.
- An NCI deficit does not create an asset or a receivable from the NCI holders.
- Disclosure of the subsidiary's summarized financial information is required when the NCI is material.

### Multi-Tier (Indirect) Ownership

**Example**

- P owns 80% of S1. S1 owns 60% of S2.
- P's effective interest in S2: $80\% \times 60\% = 48\%$
- NCI in S2 (from P's viewpoint): $1 - 48\% = 52\%$. This is S2's direct outside holders (40%) plus S1's NCI share of S1's 60% holding ($20\% \times 60\% = 12\%$).

If S2's adjusted income is 100,000:

| Holder | Share | Amount |
| --- | --- | --- |
| Owners of P | 48% | 48,000 |
| NCI: S1's outside holders | 12% | 12,000 |
| NCI: S2's direct outside holders | 40% | 40,000 |
| **Total** | 100% | **100,000** |

S1's own income includes 60% of S2's adjusted income, so S1's NCI (20%) shares in that amount through S1.

### Changes in Ownership Without Loss of Control

A purchase of NCI shares by the parent, or a sale of shares to the NCI while control is retained, is an **equity transaction between owners**. The NCI is adjusted to reflect its new relative interest, and the difference between the consideration and that adjustment goes **directly to equity attributable to the parent**. No gain, loss, or goodwill is recognized, and no remeasurement occurs.

**Parent buys from NCI**

$$\text{Parent equity adjustment} = \text{Consideration paid} - \text{Carrying amount of NCI acquired}$$

A positive amount is a **debit** (reduction) to parent equity.

**Example**

- Continue the Example 1 balances (full goodwill). P owns 80% and the NCI carrying amount is 224,000.
- P buys another 10% of S from the NCI for 150,000 in cash.
- Carrying amount of NCI acquired: $224{,}000 \times \frac{10\%}{20\%} = 112{,}000$
- Difference: $150{,}000 - 112{,}000 = 38{,}000$, charged to equity attributable to owners of the parent.

| Account | Debit | Credit |
| --- | --- | --- |
| Noncontrolling interest | 112,000 |  |
| Additional paid-in capital / parent equity | 38,000 |  |
| Cash |  | 150,000 |

After the transaction, P holds 90% and the NCI is 112,000.

**Parent sells to NCI (control retained)**

- The NCI increases by the carrying amount attributable to the interest sold.
- The difference between proceeds and that increase is a **credit** to parent equity.
- When the NCI includes goodwill under the full method, the amount allocated to the interest sold is a judgment area. [Inference: practice commonly allocates a proportionate share of the subsidiary's net assets, including related goodwill.]

**Subsidiary share issuances**

When a subsidiary issues shares to outsiders and the parent keeps control, the change in the parent's relative interest is also an equity transaction.

**Loss of control (deconsolidation), overview**

- Derecognize the subsidiary's assets, liabilities, and the NCI at their carrying amounts.
- Recognize the consideration received and any retained interest at fair value.
- Reclassify amounts previously in OCI as required by the applicable standards.
- Recognize the resulting gain or loss in profit or loss. This contrasts with the equity treatment above.

### Presentation

**Statement of financial position**

- NCI is presented within equity, separately from equity attributable to owners of the parent (IAS 1.54(q); ASC 810-10-45-16).
- Total equity is the sum of both.

**Statement of profit or loss and OCI**

- Consolidated profit or loss and total comprehensive income are shown at 100%.
- The allocation to owners of the parent and to NCI is shown beneath the totals, for both profit or loss and total comprehensive income.

**Statement of changes in equity**

- A separate column or section shows the NCI: opening balance, profit or loss, OCI, dividends, ownership changes, and closing balance.
- US GAAP also requires a schedule showing effects of changes in the parent's ownership interest on parent equity (ASC 810-10-50-1A).

**Statement of cash flows**

- Dividends paid to NCI are financing outflows.
- Purchases or sales of NCI interests with no change of control are financing flows (IAS 7.42A; ASC 230).
- Cash flows from operations start from consolidated net income or profit, at 100%.

**Earnings per share**

- The numerator is profit attributable to the parent's ordinary shareholders, after deducting parent preferred dividends.
- NCI share of income is excluded.

**Disclosures (IFRS 12.12 and B10; ASC 810-10-50-1A)**

- Name, place of business, and the proportion of ownership interest and voting rights held by NCI for each subsidiary with material NCI.
- Profit or loss allocated to NCI and accumulated NCI at period end.
- Summarized financial information for each such subsidiary, before intragroup eliminations.
- Dividends paid to NCI.
- Effects of ownership changes on equity attributable to owners of the parent.

**Illustrative presentation (Example 1, full goodwill)**

*Statement of profit or loss (extract)*

| Item | Year 1 (CU) |
| --- | --- |
| Consolidated profit | 410,000 |
| Attributable to owners of the parent | 388,000 |
| Attributable to non-controlling interests | 22,000 |

*Basic EPS (assuming 200,000 weighted-average ordinary shares and no parent preferred dividends):*

$$EPS = \frac{388{,}000}{200{,}000} = 1.94 \text{ CU}$$

*Equity section (illustrative balances)*

| Item | 31 Dec Year 1 (CU) |
| --- | --- |
| Share capital | 1,000,000 |
| Retained earnings | 1,500,000 |
| **Equity attributable to owners of the parent** | **2,500,000** |
| Non-controlling interests | 224,000 |
| **Total equity** | **2,724,000** |

*NCI column in the statement of changes in equity*

| Item | NCI (CU) |
| --- | --- |
| Arising on acquisition | 210,000 |
| Profit for the year | 22,000 |
| Dividends | (8,000) |
| **Closing balance** | **224,000** |

**Put options and redeemable NCI**

- Under IFRS, a written put over NCI shares generally creates a financial liability (IAS 32.23). Subsequent accounting shows diversity in practice, such as remeasurement through profit or loss versus equity. Disclose the policy applied.
- Under US GAAP, SEC registrants classify redeemable NCI outside permanent equity (temporary equity). The measurement follows ASC 480-10-S99-3A.

### Consolidation Worksheet Workflow

1. Determine the parent's ownership percentage, including indirect holdings and instruments that give present ownership interests.
2. Measure the NCI at acquisition (fair value or proportionate share, as permitted) and compute goodwill.
3. Adjust subsidiary income for fair-value differential amortization and upstream intragroup profit.
4. Apply the goodwill impairment allocation rule for the chosen goodwill method.
5. Allocate cumulative preferred dividends first, then split the residual on common ownership percentages.
6. Attribute OCI items on the same basis as the underlying profit or loss.
7. Roll forward the NCI: opening, income, OCI, dividends, ownership changes.
8. Post equity-transaction entries for any ownership changes without loss of control.
9. Present NCI within equity and provide the required attribution lines and disclosures.
10. Reconcile: consolidated profit equals attributable-to-parent plus attributable-to-NCI, and closing NCI agrees to the proof formula.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Computing NCI income on reported instead of adjusted subsidiary income | NCI over- or understated | Deduct fair-value differential amortization and upstream deferrals first |
| Presenting NCI between liabilities and equity | Classification error | Present within equity, separately (except redeemable NCI cases) |
| Stopping loss attribution when NCI reaches zero | Parent absorbs NCI losses | Continue attribution into a deficit balance |
| Recognizing gain or loss on buying out NCI | Profit misstated | Treat it as an equity transaction |
| Booking goodwill on a purchase from NCI | Asset overstated | No goodwill arises in a change of ownership without loss of control |
| Charging NCI with impairment under the partial goodwill method | NCI misstated | Charge the parent only (partial method) |
| Ignoring cumulative preferred dividends | Income misallocated | Allocate the entitlement whether or not declared |
| Using direct ownership percentages in multi-tier groups | Wrong NCI percentage | Use effective ownership through the chain |
| Including NCI income in EPS numerator | EPS overstated | Use profit attributable to parent shareholders only |
| Classifying NCI dividends as operating cash outflows | Cash flow misclassified | Classify as financing |

### Forensic Accounting Perspective

NCI attribution is an area where classification and allocation choices change the reported result for different stakeholder groups without changing total group profit.

**Typical schemes and distortions**

- **Loss shifting:** allocating subsidiary losses to the parent's equity or to the wrong period so that the NCI deficit stays hidden, or the reverse, to improve controlling-interest earnings.
- **Misclassifying ownership changes:** recording a purchase from NCI as a business combination or investment to recognize gain or goodwill, or recording a sale to NCI as a gain.
- **Goodwill method selection:** choosing the partial method to avoid grossed-up impairment, or the full method to enlarge assets, to manage impairment risk.
- **Preferred stock misallocation:** omitting cumulative arrears allocated to NCI, which inflates controlling-interest earnings.
- **Hiding obligations to NCI:** treating written puts as equity to avoid recording a liability.
- **Complex ownership structures:** using multi-tier holdings or special entities so that the effective ownership percentage is obscured.
- **Selective consolidation:** using VIE or control arguments to include or exclude subsidiaries, which alters the NCI.

**Analytical red flags**

- NCI share of income that departs materially from NCI ownership percentage without an explanation.
- Persistent negative NCI balances, or a sudden reversal of a deficit.
- Large NCI movements labeled "other" in the statement of changes in equity.
- Equity transaction entries that coincide with period-end earnings targets.
- Summarized subsidiary information that does not agree with the NCI roll-forward.
- Dividends to NCI that are inconsistent with the subsidiary's dividend declarations.
- NCI that is large relative to group size where the controlling shareholders also own the NCI (related-party indicators).

**Recalculation tests**

$$NI_{NCI}^{expected} = NCI\% \times NI_S^{adj}$$



$$NCI_{end}^{expected} = NCI_{beg} + NI_{NCI} + OCI_{NCI} - Div_{NCI} \pm \Delta_{own}$$

Compare the expected values with the amounts reported. A difference points to a mis-stated percentage, an omitted adjustment, or an unrecorded equity transaction.

**Procedures an investigator may apply**

1. Obtain the legal ownership chain and reconcile percentages to share registers and shareholder agreements.
2. Re-perform the NCI income calculation using adjusted subsidiary income for each period.
3. Roll forward the NCI and agree each movement to its source document.
4. Test whether ownership changes were classified as equity transactions and that the correct carrying amounts were used.
5. Review put and call options, side agreements, and cumulative preferred terms for obligations to NCI holders.
6. Compare the goodwill method and impairment allocation with the accounting policy and the standard.
7. Reconcile subsidiary-level financial statements, summarized disclosures, and consolidation worksheets.
8. Review manual journal entries to NCI and equity accounts posted near period-end.

### Practice Problems

**Problem 1 (initial measurement).** P buys 90% of S for 1,350,000. The fair value of S's identifiable net assets is 1,400,000. The fair value of the 10% NCI is 145,000. Compute NCI and goodwill under both methods.

**Solution.**

- Full: NCI = 145,000. Goodwill = $1{,}350{,}000 + 145{,}000 - 1{,}400{,}000 = 95{,}000$.
- Partial: NCI = $10\% \times 1{,}400{,}000 = 140{,}000$. Goodwill = $1{,}350{,}000 + 140{,}000 - 1{,}400{,}000 = 90{,}000$.
- The 5,000 difference is the goodwill attributable to the NCI.

**Problem 2 (attribution and roll-forward).** P owns 75% of S. S's net income is 160,000. Excess depreciation on fair-value differentials is 8,000. Upstream unrealized profit is 12,000 at year-end and 4,000 at the start of the year. S declares dividends of 50,000. The opening NCI is 300,000. Compute NCI income and the closing NCI.

**Solution.**

- Adjusted income: $160{,}000 - 8{,}000 - 12{,}000 + 4{,}000 = 144{,}000$
- NCI income: $25\% \times 144{,}000 = 36{,}000$
- NCI dividends: $25\% \times 50{,}000 = 12{,}500$
- Closing NCI: $300{,}000 + 36{,}000 - 12{,}500 = 323{,}500$

**Problem 3 (ownership change).** P owns 60% of S. The NCI (40%) has a carrying amount of 500,000. P buys another 20% from the NCI for 260,000. Record the transaction.

**Solution.**

- NCI acquired: $500{,}000 \times \frac{20\%}{40\%} = 250{,}000$
- Difference: $260{,}000 - 250{,}000 = 10{,}000$, debited to parent equity.
- Entry: Dr NCI 250,000; Dr parent equity 10,000; Cr Cash 260,000.
- P now owns 80%. The remaining NCI is 250,000.

**Problem 4 (deficit).** P owns 60% of S. The opening NCI is 25,000. S's adjusted loss for the year is 100,000. Compute the closing NCI.

**Solution.**

- NCI share of loss: $40\% \times 100{,}000 = 40{,}000$
- Closing NCI: $25{,}000 - 40{,}000 = (15{,}000)$, a deficit balance presented within equity.

### Conclusion

The noncontrolling interest is a component of group equity. Consolidated statements report 100% of the subsidiary, and attribution then splits profit, OCI, and equity between the parent's owners and the NCI. Correct attribution starts from adjusted subsidiary income, handles goodwill impairment according to the goodwill method, treats cumulative preferred dividends separately, and continues through deficit balances. Presentation places the NCI in equity, shows the attribution under profit and comprehensive income, includes an NCI roll-forward in the statement of changes in equity, classifies NCI cash flows as financing, and discloses summarized information for material NCI. Ownership changes without loss of control stay in equity, and in forensic work the recalculation tests above reveal mis-stated percentages, omitted adjustments, and misclassified transactions.

**Related Topics**

- Full goodwill versus partial goodwill and goodwill impairment testing for CGUs with NCI
- Intragroup profit elimination and attribution by direction of sale
- Loss of control, deconsolidation, and remeasurement of retained interests
- Put options and forward contracts over NCI
- Variable interest entities and primary beneficiary analysis
- Earnings per share with subsidiary-level dilutive securities
- Disclosure of interests in other entities (IFRS 12)
- Forensic analysis of consolidation scope, ownership structures, and equity transactions