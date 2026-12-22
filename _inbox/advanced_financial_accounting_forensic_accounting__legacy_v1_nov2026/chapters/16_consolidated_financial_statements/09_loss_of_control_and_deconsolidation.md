## Loss of Control and Deconsolidation


### Overview

A parent consolidates a subsidiary only while it **controls** it. When control ends, the parent stops consolidating the subsidiary from that date. This is **deconsolidation**. It is a significant accounting event because the group is treated as having disposed of the subsidiary's assets and liabilities, and as having acquired a new investment in whatever interest it retains.

Under the economic entity view, loss of control differs from a change in ownership that keeps control. A change that keeps control is an equity transaction between owners. Loss of control is an earnings event, so the parent:

1. **Derecognizes** the subsidiary's assets, liabilities, goodwill, and noncontrolling interest (NCI) at their carrying amounts.
2. **Recognizes** the fair value of any consideration received.
3. **Recognizes** any retained interest at **fair value** on the date control is lost.
4. **Reclassifies** or transfers the accumulated other comprehensive income (OCI) related to the subsidiary.
5. **Recognizes** the resulting **gain or loss in profit or loss**.

*Refresher on control:* An investor controls an investee when it has power over the investee, exposure or rights to variable returns, and the ability to use its power to affect those returns (IFRS 10.7). Control is reassessed whenever facts and circumstances indicate a change in any of these elements. Under US GAAP, the voting interest and variable interest entity (VIE) models apply instead, and a primary beneficiary of a VIE consolidates the VIE.

**Key Points**

- Loss of control can occur **with or without a sale**: through a sale of shares, dilution from a share issuance by the subsidiary, expiry of a contractual right, or a court, government, or regulator taking over the subsidiary.
- The gain or loss is measured on the **whole subsidiary**, not only on the portion sold. It includes the remeasurement of any retained interest to fair value.
- The retained interest becomes a new investment. It may be an associate, a joint venture, or a financial asset, depending on the rights retained.
- Accumulated OCI is accounted for **as if the parent had directly disposed of the related assets and liabilities**. Items that would be recycled go to profit or loss. Items that would not be recycled move within equity.
- The subsidiary's income and expenses are consolidated up to the date control is lost. The NCI shares in that income up to that date.
- A plan to sell a controlling interest can require classification of **all** the subsidiary's assets and liabilities as held for sale, even if a noncontrolling stake will be retained (IFRS 5.8A).
- Transaction costs of the disposal are expensed or included in the gain or loss. They are not charged to equity, in contrast to ownership changes without loss of control.
- Cash flows are shown in investing activities, net of cash and cash equivalents disposed of.
- Paragraph references and wording vary by standard version and jurisdiction, and behavior may vary by facts and circumstances. Verify them against the framework currently applicable to the reporting entity.

### Standards Framework

| Topic | IFRS | US GAAP |
| --- | --- | --- |
| Core requirement | IFRS 10.25 and B97 to B99 | ASC 810-10-40-3A to 40-6 |
| Events that cause deconsolidation | Any change in the elements of control (IFRS 10.8 and B80) | ASC 810-10-40-4: sale of interests, expiry of a contractual agreement, subsidiary share issuance, government, court, administrator, or regulator takeover |
| Retained interest | Fair value at the date control is lost (IFRS 10.B98(b)(iii)) | Retained noncontrolling investment at fair value (ASC 810-10-40-5) |
| Treatment of accumulated OCI | IFRS 10.B99 and IAS 21.48 to 48D | ASC 830-30-40 for the cumulative translation adjustment (CTA), plus the AOCI release guidance |
| Held for sale and discontinued operations | IFRS 5.8A and IFRS 5.32 | ASC 360-10-45 and ASC 205-20 |
| Retained interest as an associate or joint venture | IAS 28 (equity method); IFRS 11 | ASC 323 (equity method) |
| Retained interest as a financial asset | IFRS 9 | ASC 321 or ASC 825 (fair value option) |
| Non-reciprocal distribution of a subsidiary to owners (spin-off) | IFRIC 17: measured at fair value, difference to profit or loss | ASC 505-60 and ASC 845-10-30: generally at carrying amount, no gain or loss for a pro rata spin-off |
| Nonfinancial assets, in-substance real estate | Not separately scoped | ASC 610-20 |
| Bankruptcy or legal reorganization | Control reassessed under IFRS 10 | ASC 810-10-15-10: majority owner may not consolidate if control does not rest with it |
| Cash flows | IAS 7.39 to 42: investing, net of cash disposed | ASC 230: investing |
| Disclosure | IFRS 12.19 | ASC 810-10-50-1B |

**Notes**

- IFRS 10.B98 requires the **full** gain or loss on loss of control. IAS 28.28 (as it applies to sales to an associate or joint venture) and the 2014 amendments to IFRS 10 and IAS 28 address a conflict on partial versus full gain recognition. The mandatory effective date of those amendments was deferred indefinitely, and practice may vary. [Verify the current status before applying.]
- IFRS 18 replaces IAS 1 for annual periods beginning on or after 1 January 2027. [Verify where gains on loss of control are classified under the IFRS 18 categories.]
- Under US GAAP, ASC 810-10-40-3A applies to a subsidiary or group of assets that is a business or nonprofit activity. Sales of in-substance real estate and contracts with customers follow other guidance.

### What Causes Loss of Control

| Trigger | Description | Typical consequence |
| --- | --- | --- |
| Sale of shares | Parent sells enough shares that it no longer has power | Consideration received, retained stake remeasured |
| Dilution | Subsidiary issues shares to outsiders, and the parent's rights fall below the control threshold | No consideration to parent, retained stake remeasured |
| Contractual expiry | A shareholder agreement, management contract, or voting arrangement expires | Retained interest remeasured |
| External takeover | Court, government, trustee, or regulator takes control (such as receivership or expropriation) | Often an immediate loss with an uncertain fair value |
| Change in rights | Potential voting rights lapse, or decision-making rights are transferred to another party | Reassess power under IFRS 10 B80 to B85 |
| Distribution to owners | Parent distributes the subsidiary's shares to its own shareholders (spin-off) | IFRIC 17 or ASC 505-60 |
| Deemed disposal in a series | Several linked transactions that together end control | Single transaction, per IFRS 10 B97 |

### Decision Flow

```mermaid
flowchart TD
    A[Event affecting the parent's rights or ownership in a subsidiary] --> B{Does the parent still control after the event?}
    B -->|Yes| C[Equity transaction between owners, no gain or loss]
    B -->|No| D{Are there multiple linked arrangements?}
    D -->|Yes, B97 indicators| E[Treat arrangements as a single transaction]
    D -->|No| F[Single loss-of-control event]
    E --> G[Determine date control is lost]
    F --> G
    G --> H[Stop consolidating from that date]
    H --> I[Derecognize assets, liabilities, goodwill, NCI at carrying amounts]
    I --> J[Recognize fair value of consideration received]
    J --> K{Is an interest retained?}
    K -->|Yes| L[Recognize retained interest at fair value]
    K -->|No| M[Skip retained interest]
    L --> N[Reclassify or transfer accumulated OCI under B99]
    M --> N
    N --> O[Recognize gain or loss in profit or loss]
    O --> P[Classify retained interest: associate, joint venture, or financial asset]
    P --> Q[Disclose gain split, apply discontinued operations rules, classify cash flows as investing]
```

### Core Formulas

Let $C$ be the fair value of consideration received (net of nothing; costs are handled separately), $FV_{ret}$ the fair value of the retained interest, $NCI_{cv}$ the carrying amount of the NCI (including its share of OCI), $NA_{cv}$ the subsidiary's net assets at consolidated carrying amounts (including goodwill), and $R_{OCI}$ the net amount of the parent's accumulated OCI reclassified to profit or loss (a credit balance recycled is positive).

**Total gain or loss**

$$G = \left(C + FV_{ret} + NCI_{cv}\right) - NA_{cv} + R_{OCI} - TC$$

where $TC$ is the transaction costs of the disposal.

**Gain or loss on the interest disposed of**

$$G_{disp} = C - \left(P\%_{sold}\right)\times CV_P + R_{OCI} - TC$$

where $CV_P$ is the carrying amount of the parent's share of the subsidiary's net assets before the transaction, and $P\%_{sold}$ is the fraction of the parent's holding sold.

**Gain or loss on remeasurement of the retained interest**

$$G_{rem} = FV_{ret} - CV_{ret}$$



$$CV_{ret} = \left(1 - P\%_{sold}\right) \times CV_P$$

**Reconciliation**

$$G = G_{disp} + G_{rem}$$

[Inference: this decomposition assumes the NCI carrying amount equals the NCI's proportionate share of net assets, which is the usual simplification. Where the NCI carries a non-proportionate share of goodwill, the decomposition can differ, though the total gain $G$ is unaffected.]

**Net investing cash flow**

$$CF_{inv} = C_{cash} - Cash_{sub}$$

where $C_{cash}$ is cash consideration received and $Cash_{sub}$ is cash and cash equivalents held by the subsidiary at the date of loss.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 250" width="780" height="250" font-family="Arial, sans-serif" font-size="12">
<title>Gain on Loss of Control (svg_diagram)</title>
<text x="390" y="26" text-anchor="middle" font-size="15" font-weight="bold">Gain on Loss of Control (svg_diagram)</text>
<rect x="15" y="70" width="110" height="80" fill="#e6f4ea" stroke="#333" />
<text x="70" y="104" text-anchor="middle">Consideration</text>
<text x="70" y="122" text-anchor="middle">received (C)</text>
<text x="140" y="115" text-anchor="middle" font-size="18">+</text>
<rect x="155" y="70" width="110" height="80" fill="#e6f4ea" stroke="#333" />
<text x="210" y="104" text-anchor="middle">Retained</text>
<text x="210" y="122" text-anchor="middle">interest at FV</text>
<text x="280" y="115" text-anchor="middle" font-size="18">+</text>
<rect x="295" y="70" width="110" height="80" fill="#e6f4ea" stroke="#333" />
<text x="350" y="104" text-anchor="middle">NCI carrying</text>
<text x="350" y="122" text-anchor="middle">amount</text>
<text x="420" y="115" text-anchor="middle" font-size="18">-</text>
<rect x="435" y="70" width="110" height="80" fill="#fce8e6" stroke="#333" />
<text x="490" y="98" text-anchor="middle">Net assets</text>
<text x="490" y="116" text-anchor="middle">derecognized</text>
<text x="490" y="134" text-anchor="middle">(incl. goodwill)</text>
<text x="560" y="115" text-anchor="middle" font-size="18">+</text>
<rect x="575" y="70" width="90" height="80" fill="#fff4e5" stroke="#333" />
<text x="620" y="98" text-anchor="middle">OCI</text>
<text x="620" y="116" text-anchor="middle">recycled</text>
<text x="620" y="134" text-anchor="middle">(parent)</text>
<text x="680" y="115" text-anchor="middle" font-size="18">=</text>
<rect x="695" y="70" width="70" height="80" fill="#e8f0fe" stroke="#333" />
<text x="730" y="104" text-anchor="middle">Gain or</text>
<text x="730" y="122" text-anchor="middle">loss</text>
<text x="390" y="190" text-anchor="middle">Recognized in profit or loss. Costs of disposal reduce the gain.</text>
<text x="390" y="212" text-anchor="middle">The retained interest component is disclosed separately.</text>
</svg>

### Accumulated OCI on Loss of Control

IFRS 10.B99 requires amounts previously recognized in OCI in relation to the subsidiary to be accounted for as if the parent had **directly disposed of the related assets or liabilities**.

| OCI item | Treatment on loss of control |
| --- | --- |
| Cumulative translation adjustment (CTA), parent share | Reclassified to profit or loss (IAS 21.48) |
| CTA attributable to the NCI | **Derecognized**, not reclassified to profit or loss (IAS 21.48B) |
| Cash flow hedge reserve, where the hedged item is in the subsidiary | Reclassified to profit or loss, or basis adjustment, as appropriate under IFRS 9 |
| Revaluation surplus on property (IAS 16) | Transferred directly to retained earnings (not recycled) |
| Remeasurement of defined benefit plans (IAS 19) | Not recycled; may be transferred within equity |
| FVOCI equity investment reserve | Not recycled; may be transferred within equity |
| FVOCI debt investment reserve | Recycled to profit or loss |

**Comparison note:** Under US GAAP, the parent's CTA related to a foreign subsidiary is released into earnings when a sale or liquidation of an investment in a foreign entity occurs, and a loss of control is included within the scope of a sale of an investment in a foreign entity (ASC 830-30-40). [Verify the current text, including the guidance on a group of assets within a foreign entity.]

### Retained Interest After Deconsolidation

The retained interest is **initially recognized at fair value** on the date control is lost. That fair value is its deemed cost for later accounting.

| Retained rights | IFRS accounting | US GAAP accounting |
| --- | --- | --- |
| Significant influence (usually 20% to 50% voting) | Associate: equity method (IAS 28) | Equity method (ASC 323) |
| Joint control | Joint venture: equity method (IAS 28 and IFRS 11) | Equity method, or proportionate consolidation only in limited industries (ASC 323; ASC 810-10-45-14) |
| Neither | Financial asset at FVTPL or FVOCI election (IFRS 9) | ASC 321, with a fair value or measurement alternative election |

- For an equity-method investee, the difference between the fair value at deconsolidation and the retained share of identifiable net assets is notional goodwill inside the investment, and it is not separately amortized.
- Unrealized profit on earlier downstream sales to the former subsidiary that are still held by it is eliminated to the extent of the retained interest under the equity method (IAS 28.28; ASC 323-10-35-7).
- A parent that later regains control accounts for it as a business combination achieved in stages.

### Worked Example 1: Partial Sale, Retained Associate

**Example**

*Facts* (amounts in currency units, CU)

- P owns 80% of S, and the NCI holds 20%. S is consolidated using the full goodwill method.
- At the date control is lost, consolidated carrying amounts are: assets 2,000,000 (including goodwill 100,000 and cash 150,000), liabilities 600,000.
- Net assets: $2{,}000{,}000 - 600{,}000 = 1{,}400{,}000$.
- NCI carrying amount: 280,000 ($20\% \times 1{,}400{,}000$).
- Accumulated CTA in consolidated equity: 50,000 credit, of which 40,000 attributable to the parent and 10,000 to the NCI.
- P sells 60 percentage points (of its 80%) to a third party for 1,000,000 cash and retains 20%, which gives significant influence over S. The fair value of the retained 20% is 330,000.
- Transaction costs are ignored in this example.

*Step 1: Total gain*

$$G = (1{,}000{,}000 + 330{,}000 + 280{,}000) - 1{,}400{,}000 + 40{,}000 = 250{,}000$$

*Step 2: Decomposition*

- Parent's carrying share of net assets: $80\% \times 1{,}400{,}000 = 1{,}120{,}000$.
- Fraction sold: $\frac{60}{80} = 75\%$. Carrying amount of interest sold: $75\% \times 1{,}120{,}000 = 840{,}000$.
- Gain on disposal: $1{,}000{,}000 - 840{,}000 + 40{,}000 = 200{,}000$.
- Carrying amount of the retained interest: $1{,}120{,}000 - 840{,}000 = 280{,}000$.
- Gain on remeasurement: $330{,}000 - 280{,}000 = 50{,}000$.
- Check: $200{,}000 + 50{,}000 = 250{,}000$.

*Consolidated deconsolidation entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Cash (consideration received) | 1,000,000 |  |
| Investment in associate (fair value) | 330,000 |  |
| Liabilities of S | 600,000 |  |
| Noncontrolling interest | 280,000 |  |
| CTA reserve (parent share, recycled) | 40,000 |  |
| Assets of S (including goodwill and cash) |  | 2,000,000 |
| Gain on loss of control |  | 250,000 |

Debits total 2,250,000 and credits total 2,250,000.

**Output**

| Measure | Amount (CU) |
| --- | --- |
| Total gain in profit or loss | 250,000 |
| Of which: gain on the interest sold, including 40,000 CTA recycled | 200,000 |
| Of which: gain on remeasuring the retained 20% | 50,000 |
| Opening carrying amount of associate | 330,000 |
| Net investing cash inflow ($1{,}000{,}000 - 150{,}000$) | 850,000 |
| CTA attributable to the NCI (derecognized within the NCI, not recycled) | 10,000 |

*Interpretation:* The group reports a full gain on the whole subsidiary. The 50,000 remeasurement component is disclosed separately (IFRS 12.19; ASC 810-10-50-1B). Going forward, S is accounted for under the equity method.

### Worked Example 2: Full Disposal with Transaction Costs

**Example**

*Facts*

- P owns 100% of S. S's net assets at consolidated carrying amounts, including goodwill of 100,000, are 800,000. There is no NCI and no intragroup balance.
- Accumulated CTA: 30,000 credit.
- P sells all of S for 1,100,000 cash. Transaction costs are 20,000, paid in cash.

*Computation*

$$G = 1{,}100{,}000 - 800{,}000 + 30{,}000 - 20{,}000 = 310{,}000$$

*Entry (summary)*

| Account | Debit | Credit |
| --- | --- | --- |
| Cash (net: 1,100,000 − 20,000) | 1,080,000 |  |
| Liabilities of S | (included in net assets below) |  |
| CTA reserve | 30,000 |  |
| Net assets of S derecognized, as a single line |  | 800,000 |
| Gain on disposal of subsidiary |  | 310,000 |

Check: debits 1,110,000 and credits 1,110,000.

**Output**

- Gain: 310,000 after transaction costs, recognized in profit or loss.
- No retained interest, so no remeasurement component.
- Cash inflow in investing activities is the net consideration received less the subsidiary's cash disposed. [Inference: practice differs on whether disposal costs sit in investing or operating activities; apply and disclose the entity's policy.]

### Worked Example 3: Loss of Control Through Dilution (No Sale)

**Example**

*Facts*

- P owns 55% of S. S's net assets before the event are 900,000 at consolidated carrying amounts (including goodwill). The NCI is 45%.
- S issues new shares to an outside investor, and P's interest falls to 40%. P loses control because the facts show it no longer has power over S. P keeps significant influence.
- P receives no cash. The fair value of P's retained 40% is 480,000.
- There is no OCI.

*Computation*

- P's carrying share before the event: $55\% \times 900{,}000 = 495{,}000$.
- Gain or loss: $480{,}000 - 495{,}000 = -15{,}000$ (a loss).

[Inference: measuring the loss against P's pre-issuance carrying share treats the investor's new capital as belonging to the new investor. Practice varies in how the NCI carrying amount at the date of loss is measured when control is lost through dilution.]

*Entry*

| Account | Debit | Credit |
| --- | --- | --- |
| Investment in associate (fair value) | 480,000 |  |
| Loss on loss of control | 15,000 |  |
| Net assets of S and NCI derecognized, net |  | 495,000 |

**Output**

- The loss of 15,000 is recognized in profit or loss even though P sold nothing.
- It is entirely a remeasurement amount, because no interest was disposed of for consideration.
- A parent that structures a subsidiary share issuance to a friendly investor can therefore create a gain or loss with no cash movement, which is a forensic focus area.

### Variation: Retained Interest Is a Financial Asset

If P retains 10% with no significant influence, the same gain formula applies. The retained 10% is recognized at fair value under IFRS 9 (or ASC 321 / ASC 825). It is then measured at FVTPL, or at FVOCI if the entity made an irrevocable election for an eligible equity investment. A later change in fair value follows that classification.

### Spin-Offs and Distributions to Owners

| Item | IFRIC 17 (IFRS) | ASC 505-60 and ASC 845-10-30 (US GAAP) |
| --- | --- | --- |
| Measurement of distribution | Fair value of assets distributed | Carrying amount for a pro rata spin-off to owners |
| Gain or loss | Difference between fair value of dividend payable and carrying amount of net assets distributed goes to profit or loss | Generally no gain or loss for a pro rata spin-off |
| Scope | Excludes common control transactions | Non-pro-rata or other distributions may follow different guidance |

[Verify the scope limits and the treatment of non-pro-rata spin-offs before applying.]

### Series of Transactions

IFRS 10.B97 requires the parent to consider whether several arrangements should be accounted for as a single transaction. Indicators include:

1. The arrangements are entered into at the same time or in contemplation of each other.
2. They form a single transaction designed to achieve an overall commercial effect.
3. The occurrence of one depends on the occurrence of at least one other.
4. One arrangement, considered on its own, is not economically justified, but it is economically justified when considered with the others.

If the arrangements are a single transaction that includes loss of control, the earlier steps are **not** treated as equity transactions. The parent recognizes the gain or loss as a single event. Under US GAAP, ASC 810-10-40 and practice apply similar substance-over-form reasoning. [Verify the specific US GAAP text for linked transactions.]

### Held for Sale and Discontinued Operations

- If the parent is committed to a plan that involves loss of control and the held-for-sale criteria are met, **all** assets and liabilities of the subsidiary are classified as held for sale, even if the parent will keep a noncontrolling stake (IFRS 5.8A).
- Those assets are measured at the lower of carrying amount and fair value less costs to sell. Any impairment is recognized before the sale.
- If the subsidiary represents a separate major line of business or geographical area, it is a **discontinued operation** (IFRS 5.32; ASC 205-20). Its results, and the gain or loss on disposal, are presented as a single amount below continuing operations.
- Consolidation continues up to the date of loss of control, even while held for sale.

### Intragroup Balances and Related Parties After Loss of Control

- Balances and transactions that were eliminated before the date of loss become **external** at that date. For example, a loan from P to S is no longer eliminated. It becomes a receivable from a former subsidiary, tested for expected credit losses (IFRS 9) or measured under the applicable US GAAP credit loss model (ASC 326).
- Transactions after the date of loss are **related party transactions** if the former subsidiary is an associate or joint venture, and are disclosed (IAS 24; ASC 850).
- Guarantees given by the parent for the former subsidiary's debts are separate liabilities, measured under IFRS 9 or ASC 460, and are not eliminated.
- Revenue and cost of sales on transactions with the former subsidiary are no longer eliminated in the group's income statement after the date of loss.

### Income Tax Effects

- Current tax on the gain is recognized in profit or loss, because the underlying gain is in profit or loss. This differs from ownership changes that retain control, where the tax goes to equity.
- Deferred tax on outside basis differences in the subsidiary is reversed on loss of control. A new deferred tax assessment is made for the retained interest, which has a new carrying amount and tax base.
- If the retained interest's fair value exceeds its tax base, a deferred tax liability may arise on the remeasurement gain, unless a recognition exception applies. [Inference: whether a liability arises and its measure depend on the tax jurisdiction and the manner of expected recovery.]
- Tax losses of the former subsidiary that were recognized as deferred tax assets in the consolidated statements are derecognized with the subsidiary.

### Presentation and Disclosure

**Statement of profit or loss and OCI**

- Income and expenses of the subsidiary are included up to the date of loss.
- The gain or loss on loss of control is presented in profit or loss, within discontinued operations if applicable, otherwise in a separately identifiable line or disclosed in the notes.
- Amounts reclassified from OCI are shown as reclassification adjustments.

**Statement of financial position**

- The subsidiary's assets and liabilities are removed. The retained interest appears as an investment in an associate or joint venture, or as a financial asset.

**Statement of changes in equity**

- The NCI related to the subsidiary is reduced to zero, and the related OCI reserves are reclassified or transferred.

**Statement of cash flows**

- Proceeds from the disposal, net of cash and cash equivalents held by the subsidiary, are shown within investing activities (IAS 7.39 to 42).
- The aggregate details of disposal, such as total consideration, the portion in cash, and the assets and liabilities disposed of by major category, are disclosed (IAS 7.40).

**Disclosures (IFRS 12.19; ASC 810-10-50-1B)**

- The gain or loss, and the portion attributable to remeasuring the retained interest to fair value.
- The line item in profit or loss where the gain or loss is recognized, when not separately presented.
- A description of the valuation technique and inputs used for the retained interest's fair value.
- Details of the buyer, the disposal date, and any continuing involvement.

### Consolidation Worksheet Workflow

1. Reassess control at each reporting date and whenever circumstances change.
2. Identify the precise date control is lost, using the legal transfer date and any substantive rights.
3. Assess whether several arrangements are a single transaction under IFRS 10.B97, or the equivalent US GAAP analysis.
4. Consolidate the subsidiary's results up to that date, with NCI attribution on the pre-transaction percentages.
5. Bring the subsidiary's net assets, goodwill, and NCI up to the date of loss, including fair value adjustments and impairments.
6. Measure the fair value of consideration received and of any retained interest, using documented valuation techniques.
7. Determine and reclassify the accumulated OCI, split between recycled and non-recycled items and between parent and NCI.
8. Calculate the gain or loss, and split it between the disposal and the remeasurement components.
9. Classify the retained interest and apply the equity method or financial instrument accounting.
10. Re-recognize previously eliminated intragroup balances as external, and test them for credit losses.
11. Recognize tax effects, and assess held-for-sale and discontinued operations presentation.
12. Prepare the cash flow, disclosures, and reconciliation of the gain.

### Common Errors

| Error | Consequence | Correction |
| --- | --- | --- |
| Treating a loss of control as an equity transaction | Gain or loss omitted from profit or loss | Recognize in profit or loss |
| Recognizing a gain only on the interest sold | Gain understated | Include the remeasurement of the retained interest |
| Carrying the retained interest at its old carrying amount | Investment misstated | Measure at fair value on the date control is lost |
| Not recycling accumulated CTA | Profit misstated | Reclassify the parent's CTA |
| Recycling the NCI's share of CTA to profit or loss | Profit overstated or understated | Derecognize it within the NCI, no recycling |
| Recycling OCI items that cannot be recycled | Profit misstated | Transfer within equity (for example, revaluation surplus, FVOCI equity) |
| Charging transaction costs to equity | Equity and profit misstated | Include in the gain or loss calculation |
| Leaving the subsidiary consolidated after the date of loss | Net assets, income, and disclosure misstated | Stop consolidating from the date of loss |
| Ignoring linked transactions | Gain deferred or split incorrectly | Apply IFRS 10 B97 |
| Netting cash disposed against proceeds incorrectly in the cash flow statement | Cash flow misclassified | Show net of cash and equivalents held by the subsidiary |
| Continuing to eliminate balances with the former subsidiary | Assets and revenues misstated | Treat as external and test for expected credit losses |
| Ignoring a held-for-sale classification before the sale | Impairment and presentation errors | Apply IFRS 5.8A at the date criteria are met |
| Using book value instead of fair value for the retained interest | Gain misstated | Obtain fair value using a defensible technique |

### Forensic Accounting Perspective

Loss of control gives management broad scope to affect reported profit, leverage, and risk disclosures. The gain can be large, it depends on fair value estimates, and it can be created without a cash sale.

**Typical schemes and distortions**

- **Engineered deconsolidation:** reducing ownership or rights just enough to deconsolidate a loss-making or highly leveraged subsidiary, while retaining de facto control through side agreements, management contracts, guarantees, or related parties.
- **Inflated retained-interest fair value:** using aggressive discount rates, forecasts, or comparable multiples to support a large remeasurement gain.
- **Related-party buyers:** selling the controlling stake to a friendly party at a favorable price, sometimes with a buy-back or put option that makes the sale a financing in substance.
- **Gain from dilution:** arranging for the subsidiary to issue shares to a cooperative investor so that the parent books a remeasurement gain with no cash received.
- **Timing:** closing a transaction just before period-end or a covenant test date to improve earnings or hide debt.
- **Hidden obligations:** deconsolidating the subsidiary while leaving guarantees, comfort letters, and intercompany loans unrecorded or undisclosed.
- **Splitting disposals:** staging several small sales to avoid a single large gain, or to avoid triggering discontinued operations disclosure.
- **Selective recycling:** omitting the CTA or hedge reserve release, or releasing it in the wrong period.
- **Round-tripping:** channeling sale proceeds back to the subsidiary or the parent through loans, deposits, or customer contracts so that the economic substance is unchanged.

**Analytical red flags**

- Gains on disposal that account for a large portion of reported income, especially in a year with weak operations.
- Retained interest fair value that is far above the transaction price paid by a third party, or above market multiples.
- The buyer is a related party, a recently formed entity, or financed by the seller.
- A subsidiary is deconsolidated, yet the group still provides financing, supplies, management, or guarantees.
- Material intercompany balances with a former subsidiary that are not impaired despite the entity's deteriorating position.
- Absence of the required disclosure of the remeasurement component, or inconsistent descriptions across the notes.
- Cash proceeds that do not agree to bank records, or consideration paid in non-cash assets with unsupported valuation.
- Journal entries to the investment, OCI reserves, and gain accounts posted near the transaction date by senior management or outside the normal approval chain.

**Recalculation tests**

$$G^{expected} = \left(C + FV_{ret} + NCI_{cv}\right) - NA_{cv} + R_{OCI} - TC$$



$$G_{rem}^{expected} = FV_{ret} - \left(1 - P\%_{sold}\right) \times CV_P$$

Compare the expected values with the amounts recorded. A difference points to an incorrect net asset base, an unrecorded OCI release, an unrecorded cost, or a misstated fair value.

**Procedures an investigator may apply**

1. Obtain the sale and purchase agreement, shareholder agreements, board and committee minutes, and all side letters, and read them for puts, calls, guarantees, buy-backs, and management rights.
2. Identify the counterparty and test for related-party and financing links.
3. Agree cash consideration to bank statements, and test the valuation of any non-cash or deferred consideration.
4. Independently value the retained interest and compare it with the amount used, including the discount rate and projections.
5. Recompute the net assets derecognized, the NCI, and the OCI released, and re-perform the gain calculation.
6. Test the date of loss of control against legal completion, board approval, and the actual exercise of power.
7. Test whether linked transactions were aggregated, and whether the retained interest's classification is supported by governance rights.
8. Review post-transaction commercial activity with the former subsidiary for evidence of continuing control or round-tripping.
9. Reconcile the cash flow statement, equity movements, and disclosures to the underlying entries.
10. Review journal entries to gain, investment, reserve, and intercompany accounts around the transaction date.

### Practice Problems

**Problem 1 (full disposal).** P owns 100% of S. S's net assets at consolidated carrying amounts, including goodwill, are 500,000. The CTA is a 20,000 credit. P sells S for 650,000 cash and pays 10,000 of costs. Compute the gain.

**Solution.**

$$G = 650{,}000 - 500{,}000 + 20{,}000 - 10{,}000 = 160{,}000$$

**Problem 2 (partial sale, retained associate).** P owns 70% of S. Net assets at consolidated carrying amounts are 1,000,000, and the NCI carrying amount is 300,000. CTA is a 60,000 credit, of which 42,000 is the parent's and 18,000 is the NCI's. P sells 30 percentage points for 420,000 cash and retains 40%, with fair value 560,000. Compute the total gain and its two components.

**Solution.**

- Total: $(420{,}000 + 560{,}000 + 300{,}000) - 1{,}000{,}000 + 42{,}000 = 322{,}000$
- Parent's carrying share: $70\% \times 1{,}000{,}000 = 700{,}000$. Fraction sold: $\frac{30}{70}$, so carrying amount sold is 300,000.
- Gain on disposal: $420{,}000 - 300{,}000 + 42{,}000 = 162{,}000$
- Retained carrying amount: $700{,}000 - 300{,}000 = 400{,}000$. Remeasurement: $560{,}000 - 400{,}000 = 160{,}000$
- Check: $162{,}000 + 160{,}000 = 322{,}000$

**Problem 3 (dilution).** P owns 55% of S. S's net assets are 900,000. S issues shares to an investor, and P's interest falls to 40%, which results in loss of control with significant influence retained. The fair value of the retained 40% is 480,000. Compute the gain or loss.

**Solution.**

- Carrying share before: $55\% \times 900{,}000 = 495{,}000$.
- Result: $480{,}000 - 495{,}000 = -15{,}000$, a loss recognized in profit or loss.
- [Inference: this approach assumes the new investor's contribution is not attributed to the parent.]

**Problem 4 (cash flow).** P sells a subsidiary for 900,000 cash. The subsidiary held cash and cash equivalents of 120,000 at the date of loss. Compute the net investing cash flow, ignoring costs.

**Solution.**

$$CF_{inv} = 900{,}000 - 120{,}000 = 780{,}000$$

The 780,000 is the investing inflow. The disposal details, including total consideration and cash disposed, are disclosed.

**Problem 5 (linked transactions).** In March, P sells 30% of S (80% to 50%), keeping control through a shareholder agreement. In May, as part of the same negotiation and conditional on the March sale, P sells another 30%, taking it to 20%. Identify the accounting issue.

**Solution.**

- The two sales are linked and are likely a single transaction under IFRS 10.B97, because they were negotiated together and the second depends on the first.
- The March sale is not treated as an equity transaction. The group recognizes a single gain or loss on loss of control when control ends, with the retained 20% at fair value on that date.
- The profit effect of the arrangement is assessed as a whole, not step by step.

### Conclusion

Loss of control ends consolidation and is accounted for as a disposal of the subsidiary's net assets and the NCI, together with the recognition of any retained interest at fair value. The parent recognizes the full gain or loss in profit or loss, including the remeasurement of the retained interest and the release of related accumulated OCI under the "as if disposed directly" principle. Correct accounting requires identifying the date of loss of control, testing for linked arrangements, measuring fair values on a documented basis, splitting recycled from non-recycled OCI, and re-recognizing intragroup balances as external. Presentation draws on the held-for-sale, discontinued operations, cash flow, and disclosure rules. In forensic work, the recalculation tests above expose engineered deconsolidations, inflated retained-interest values, undisclosed guarantees, and disguised financings.

**Related Topics**

- Changes in ownership without loss of control and equity transaction accounting
- Business combinations achieved in stages
- Noncontrolling interest attribution and presentation
- Equity method accounting for associates and joint ventures after deconsolidation
- Held-for-sale classification and discontinued operations
- Cumulative translation adjustment and foreign operation disposal
- Variable interest entities and reconsideration events
- IFRIC 17 and spin-off accounting
- Forensic analysis of deconsolidation, related-party disposals, and off-balance-sheet structures