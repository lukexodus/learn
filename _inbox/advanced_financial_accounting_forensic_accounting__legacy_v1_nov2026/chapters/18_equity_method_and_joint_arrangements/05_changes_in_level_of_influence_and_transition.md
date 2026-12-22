## Changes in Level of Influence and Transition


### Scope and Core Definitions

An investor's accounting for an investee depends on its **level of influence**. Because that level can change through share transactions, investee actions, or contractual amendments, the investor must change its accounting model at a specific date. This topic covers the recognition, measurement, and disclosure consequences of those changes under IFRS and US GAAP, together with forensic indicators of manipulation.

Concepts used throughout:

- **Financial asset (investment at fair value):** an equity interest without significant influence, measured under IFRS 9 (FVTPL, or FVOCI by irrevocable election) or ASC 321 (fair value through net income, or the measurement alternative for equity securities without readily determinable fair values).
- **Significant influence:** the power to participate in, but not control, the financial and operating policy decisions of an investee. It is presumed at 20% or more of voting power (IAS 28.5; ASC 323-10-15-8).
- **Equity method:** the investment is recorded at cost and adjusted for the investor's share of post-acquisition profit or loss, other comprehensive income (OCI), and distributions.
- **Joint control:** contractually agreed sharing of control, requiring unanimous consent of the parties that collectively control the arrangement (IFRS 11). A joint arrangement is either a **joint venture (JV)**, accounted for under the equity method, or a **joint operation (JO)**, accounted for by recognizing the party's share of assets, liabilities, revenues, and expenses.
- **Control:** power over the investee, exposure to variable returns, and the ability to use that power to affect returns (IFRS 10; ASC 810), leading to consolidation.
- **Basis difference:** the difference between the cost of the investment and the investor's share of the investee's net book value, allocated to identifiable assets and liabilities and to goodwill.

**Key Points**

- Every change in influence has a **transition date** that determines when one model stops and the next begins.
- **Upward transitions** (financial asset → equity method) are generally *not* remeasured under US GAAP, while **crossing into control** triggers remeasurement of the previously held interest to fair value under both frameworks.
- **Downward transitions** (equity method → financial asset, control → equity method) generate gain or loss, and IFRS also remeasures the retained interest when significant influence is lost.
- OCI balances, basis differences, suspended losses, and deferred taxes all need explicit treatment at the transition date.
- Transitions are a recurring area of earnings management because they allow gains to be recognized from fair value estimates.

### The Spectrum of Influence

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 920 300" width="920" height="300" role="img" aria-label="Investor influence spectrum (svg_diagram)">
<title>Investor Influence Spectrum and Transition Points (svg_diagram)</title>
<rect width="920" height="300" fill="#ffffff" />
<text x="460" y="30" font-family="Arial, sans-serif" font-size="17" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Investor Influence Spectrum and Transition Points (svg_diagram)</text>
<rect x="20" y="55" width="200" height="105" rx="8" fill="#eaf2fb" stroke="#2b5c8a" />
<text x="120" y="82" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Financial Asset</text>
<text x="120" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">IFRS 9 / ASC 321</text>
<text x="120" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Fair value (typically &lt;20%)</text>
<rect x="250" y="55" width="200" height="105" rx="8" fill="#eaf7ee" stroke="#2f7d4a" />
<text x="350" y="82" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Significant Influence</text>
<text x="350" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">IAS 28 / ASC 323</text>
<text x="350" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Equity method (typically 20-50%)</text>
<rect x="480" y="55" width="200" height="105" rx="8" fill="#fff5e0" stroke="#b07a10" />
<text x="580" y="82" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Joint Control</text>
<text x="580" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">IFRS 11 / IAS 28</text>
<text x="580" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">JV: equity method</text>
<text x="580" y="142" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">JO: share of assets/liabilities</text>
<rect x="710" y="55" width="190" height="105" rx="8" fill="#fbeaea" stroke="#a33a3a" />
<text x="805" y="82" font-family="Arial, sans-serif" font-size="14" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Control</text>
<text x="805" y="104" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">IFRS 10 / ASC 810</text>
<text x="805" y="124" font-family="Arial, sans-serif" font-size="12" text-anchor="middle" fill="#1a1a1a">Consolidation</text>
<line x1="222" y1="95" x2="248" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="248" y1="125" x2="222" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="452" y1="95" x2="478" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="478" y1="125" x2="452" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="682" y1="95" x2="708" y2="95" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<line x1="708" y1="125" x2="682" y2="125" stroke="#444444" stroke-width="2" marker-end="url(#arr)" />
<text x="20" y="195" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">A. Financial asset to equity method: add new cost to carrying amount; prospective (ASC 323-10-35-33); IFRS policy choice.</text>
<text x="20" y="217" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">B. Equity method to financial asset: IFRS remeasures to fair value via P&amp;L (IAS 28.22); US GAAP carries forward the carrying amount.</text>
<text x="20" y="239" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">C. Equity method or financial asset to control: remeasure previously held interest to fair value (IFRS 3.42 / ASC 805-10-25-10).</text>
<text x="20" y="261" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">D. Control to equity method or financial asset: retained interest at fair value, gain or loss in P&amp;L (IFRS 10.25 / ASC 810-10-40-5).</text>
<text x="20" y="283" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">E. Associate to JV (and back): equity method continues, no remeasurement (IAS 28.24).</text>
</svg>

### Assessing Whether Influence Has Changed

#### Quantitative Indicators

- **Voting power thresholds:** 20% or more creates a rebuttable presumption of significant influence, and below 20% creates a presumption of none. Both presumptions are rebuttable with evidence.
- **Potential voting rights:** IAS 28.7 requires consideration of currently exercisable or convertible instruments (options, warrants, convertibles). US GAAP gives less explicit guidance on potential voting rights for significance of influence, and practice may vary.
- **Dilution or accretion of percentage:** the investee issues or repurchases shares, or other investors buy or sell, changing the investor's percentage without any investor action.

#### Qualitative Indicators (IAS 28.6; ASC 323-10-15-6)

- Representation on the board of directors or equivalent governing body
- Participation in policy-making, including dividends and other distributions
- Material transactions between investor and investee
- Interchange of managerial personnel
- Provision of essential technical information
- Concentration of other owners (for example, an investor with 30% where one other holder has a majority and has excluded the investor from governance)

#### Events That Commonly Change Influence

| Event | Typical effect |
| --- | --- |
| Investor buys additional shares or exercises options | Step up in influence (financial asset → equity method → control) |
| Investor sells shares | Step down |
| Investee issues shares to third parties (dilution) | Step down without investor action |
| Investee repurchases or redeems shares | Step up without investor action |
| Loss of board seats, expiry of shareholder agreement | Loss of significant influence or joint control |
| Investee enters bankruptcy, restructuring, or regulatory control | Loss of influence even with unchanged ownership |
| Amendment of joint arrangement contract | Reclassification between JV and JO, or loss of joint control |
| Lapse of veto or protective rights | Change in joint control or control |

**Key Points**

- Reassessment is event-driven and must be performed when facts and circumstances indicate that one of the elements has changed (IFRS 10.8 and B80 for control; IAS 28 and IFRS 11 judgments are similarly reassessed).
- The determination date is the date the change in rights or facts is effective, not the date of the board meeting or press release.

### Equity Method Mechanics Used by Every Transition

The carrying amount of an equity method investment rolls forward as:

$$CA_t = CA_{t-1} + s \cdot NI_t - D_t - A_t - U_t \pm s \cdot OCI_t$$

where $s$ is the ownership percentage, $NI_t$ the investee's net income, $D_t$ the dividends received, $A_t$ the amortization of the basis difference attributable to depreciable or amortizable assets, $U_t$ the investor's share of unrealized intra-entity profit, and $OCI_t$ the investee's other comprehensive income.

The basis difference at acquisition is:

$$BD = Cost - s \times NBV_{investee}$$

where $NBV_{investee}$ is the investee's net book value. The portion of $BD$ allocated to goodwill is not amortized and is not separately tested for impairment (IAS 28.32 and 28.42; ASC 323-10-35-13). The investment as a whole is tested instead.

**Measurement date and stub periods.** On the transition date the investor recognizes its share of investee earnings only for the period during which it held significant influence. In practice the investor prorates or uses interim investee financial statements. The investee's reporting period may lag the investor's by up to three months if consistently applied, with adjustments for significant intervening events (IAS 28.33-34; ASC 323-10-35-6).

### Transition 1: Financial Asset to Equity Method (Step Up to Significant Influence)

#### US GAAP (ASC 323-10-35-33, after ASU 2016-07)

- The investor adds the cost of the additional interest to the **current carrying amount** of the previously held interest.
- The equity method is adopted **prospectively** from the date the investment qualifies. There is no retroactive restatement of earlier periods.
- For equity securities measured at fair value through net income (ASC 321), the carrying amount at the transition date already reflects fair value, so no separate catch-up gain arises.
- For equity securities under the measurement alternative, the carrying amount (cost, adjusted for impairment and observable price changes) is used.
- If the previously held interest was an available-for-sale debt security, the unrealized gain or loss in AOCI is recognized in earnings at the date the investment qualifies for the equity method.

#### IFRS (IAS 28)

IAS 28 does not prescribe how to measure the cost of an associate acquired in stages. Practice recognizes two approaches, and the entity should select and apply one consistently:

1. **Cost-accumulation approach:** cost equals the carrying amount (fair value under IFRS 9) of the previously held interest plus the fair value of consideration paid for the additional interest. No gain or loss is recognized on the previously held interest beyond what IFRS 9 already measured.
2. **Fair-value (IFRS 3-analogous) approach:** the previously held interest is remeasured to fair value at the date significant influence is obtained, with the difference recognized in profit or loss.

For equity instruments previously designated at FVOCI, accumulated OCI is not recycled to profit or loss under IFRS 9, and its treatment (transfer within equity) is a point where practice may vary [Inference].

**Example**

An investor holds 10% of Investee Co., carried at fair value of 1,000,000 (all amounts in $). On January 1, Year 2, it buys a further 15% for 1,800,000, reaching 25% and obtaining significant influence.

Investee data at January 1, Year 2:

- Net book value: 8,000,000
- Equipment fair value exceeds book value by 1,600,000, with 8 years of remaining life (straight-line)

Basis difference allocation (combined-cost approach):

$$BD = (1{,}000{,}000 + 1{,}800{,}000) - 0.25 \times 8{,}000{,}000 = 800{,}000$$

| Component | Amount ($) | Treatment |
| --- | --- | --- |
| Equipment step-up (25% × 1,600,000) | 400,000 | Amortized over 8 years = 50,000 per year |
| Residual (goodwill) | 400,000 | Not amortized; included in carrying amount |

Some practitioners compute a separate basis difference for each acquisition layer. This is more precise where the investor held an equity-method interest earlier, but the combined approach is common when the first tranche was never equity-accounted [Inference].

Year 2 results: Investee net income 1,200,000; dividends declared and paid 400,000.

| Entry | Debit | Credit | Amount ($) |
| --- | --- | --- | --- |
| Acquire additional 15% and reclassify prior 10% | Investment in Investee (equity method) | Cash 1,800,000; Equity securities at FV 1,000,000 | 2,800,000 |
| Share of income (25% × 1,200,000) | Investment in Investee | Equity income | 300,000 |
| Amortize basis difference | Equity income | Investment in Investee | 50,000 |
| Dividends received (25% × 400,000) | Cash | Investment in Investee | 100,000 |

**Output**

| Roll-forward | Amount ($) |
| --- | --- |
| Initial carrying amount | 2,800,000 |
| Share of income | +300,000 |
| Basis difference amortization | −50,000 |
| Dividends received | −100,000 |
| Ending carrying amount | 2,950,000 |
| Net equity income recognized | 250,000 |

### Transition 2: Equity Method to Financial Asset (Loss of Significant Influence)

#### IFRS (IAS 28.22-23)

- The equity method is discontinued **from the date significant influence is lost**.
- If the retained interest is a financial asset, it is measured at **fair value** at that date, and that fair value is its initial carrying amount under IFRS 9.
- Profit or loss includes the difference between (a) the fair value of the retained interest plus any disposal proceeds and (b) the carrying amount of the investment at the date significant influence is lost:

$$G = (FV_{retained} + P) - CA$$

- Amounts previously recognized in OCI related to the investee are accounted for as though the investee had directly disposed of the related assets and liabilities. This means **recycling** items such as foreign currency translation reserves, FVOCI debt reserves, and cash flow hedge reserves to profit or loss, and transferring non-recyclable items within equity.

#### US GAAP (ASC 323-10-35-36 and 35-39; ASC 321)

- The investor discontinues the equity method and does **not** retroactively adjust the carrying amount.
- The carrying amount at the date of discontinuance becomes the new basis, and subsequent measurement follows ASC 321 (fair value through net income if readily determinable, or the measurement alternative).
- Under fair value measurement, the difference between the carrying amount and fair value is recognized in net income at the first remeasurement, not at the transition date.
- The investor's share of investee AOCI is generally offset against the carrying amount at discontinuance (ASC 323-10-35-39). Cumulative translation adjustments are governed by sale or liquidation guidance in ASC 830-30. Verify current text for the specific facts.

**Example**

An investor holds 30% of Investee Co. under the equity method, with a carrying amount of 5,000,000. It sells 12% for 2,400,000 cash and retains 18%, losing significant influence. The fair value of the retained 18% is 3,600,000 (the same per-share price as the sale). Assume no OCI balances for the baseline.

**IFRS entry at the date of loss of significant influence (amounts in $):**

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 2,400,000 |  |
| Financial asset (retained 18% at fair value) | 3,600,000 |  |
| Investment in associate |  | 5,000,000 |
| Gain on disposal and remeasurement |  | 1,000,000 |

Check: $(3{,}600{,}000 + 2{,}400{,}000) - 5{,}000{,}000 = 1{,}000{,}000$. Of this, 400,000 is the gain on the 12% sold and 600,000 is the remeasurement of the retained 18%.

**US GAAP entries (amounts in $), assuming carrying amount is allocated pro rata:**

| Step | Debit | Credit | Amount |
| --- | --- | --- | --- |
| Sale of 12% | Cash 2,400,000 | Investment 2,000,000; Gain on sale 400,000 | 2,400,000 |
| Reclassify retained 18% at carrying amount | Equity securities | Investment | 3,000,000 |
| First remeasurement to fair value (if fair value remains 3,600,000) | Equity securities | Unrealized gain (net income) | 600,000 |

**OCI variant (IFRS):** if the investor's share of the investee's foreign currency translation reserve is a 300,000 credit, IFRS also reclassifies it from equity to profit or loss in full, raising total P&L recognition to 1,300,000.

**Retained interest without a readily determinable fair value (US GAAP):** if the measurement alternative applies, no remeasurement to fair value occurs, and the carrying amount carries forward subject to impairment and observable price changes.

### Transition 3: Equity Method or Financial Asset to Control (Step Acquisition)

Under both frameworks, obtaining control of an investee in which the investor held a previously held equity interest is a business combination achieved in stages.

- The **previously held interest is remeasured to acquisition-date fair value**, with the gain or loss recognized in profit or loss (IFRS 3.42; ASC 805-10-25-10).
- Amounts in OCI related to the previously held interest are recycled on the same basis as if the investor had disposed of it directly.
- The equity method (or fair value accounting) is discontinued and consolidation begins on the acquisition date.
- The **fair value of the previously held interest** (not a control premium on top of it) enters the goodwill computation.

Goodwill is:

$$GW = C + NCI + FV_{PHI} - FV_{NA}$$

where $C$ is consideration transferred, $NCI$ the non-controlling interest measured at fair value (or, under IFRS only, at the proportionate share of identifiable net assets), $FV_{PHI}$ the fair value of the previously held interest, and $FV_{NA}$ the fair value of identifiable net assets. The remeasurement gain is:

$$G = FV_{PHI} - CA_{PHI}$$

**Example**

An investor holds 30% of Target Co. under the equity method with a carrying amount of 4,500,000. It acquires a further 40% for cash of 7,200,000, obtaining a 70% controlling interest.

- Fair value of previously held 30%: 5,400,000
- Fair value of 30% NCI: 5,100,000
- Fair value of identifiable net assets: 15,000,000

$$GW = 7{,}200{,}000 + 5{,}100{,}000 + 5{,}400{,}000 - 15{,}000{,}000 = 2{,}700{,}000$$



$$G = 5{,}400{,}000 - 4{,}500{,}000 = 900{,}000$$

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Identifiable net assets of Target (at fair value) | 15,000,000 |  |
| Goodwill | 2,700,000 |  |
| Cash |  | 7,200,000 |
| Investment in associate (carrying amount) |  | 4,500,000 |
| Gain on remeasurement of previously held interest |  | 900,000 |
| Non-controlling interest |  | 5,100,000 |
| **Totals** | **17,700,000** | **17,700,000** |

**Key Points**

- A **pre-existing relationship** between the parties (for example, a supply contract at off-market terms) must be separated from the business combination and settled or recognized separately (IFRS 3.51-53; ASC 805-10-25-20 to 25-22).
- A previously recognized **share of investee OCI** is recycled to profit or loss.
- Acquisition-related costs are expensed, not capitalized.

### Transition 4: Control to Equity Method or Financial Asset (Loss of Control)

When a parent loses control of a subsidiary but retains an interest:

- Assets, liabilities, and NCI of the former subsidiary are **derecognized** at their carrying amounts.
- The **retained interest is recognized at fair value** on the date control is lost, and this fair value becomes its initial cost for equity method or financial asset accounting (IFRS 10.25 and B98; ASC 810-10-40-5).
- The gain or loss in profit or loss is:

$$G = (FV_{consideration} + FV_{retained} + CA_{NCI}) - CA_{net\ assets\ (incl.\ goodwill)}$$

- All amounts in OCI related to the subsidiary are reclassified or transferred as though the subsidiary's assets and liabilities had been disposed of directly.

**Example**

A parent owns 80% of Sub Co. The consolidated carrying amount of Sub's net assets (including goodwill) is 15,000,000 and the NCI (20%) carrying amount is 3,000,000. The parent sells 55% for 12,100,000 and retains 25% with a fair value of 5,500,000, gaining significant influence only.

$$G = (12{,}100{,}000 + 5{,}500{,}000 + 3{,}000{,}000) - 15{,}000{,}000 = 5{,}600{,}000$$

| Account | Debit ($) | Credit ($) |
| --- | --- | --- |
| Cash | 12,100,000 |  |
| Investment in associate (retained 25% at fair value) | 5,500,000 |  |
| Non-controlling interest | 3,000,000 |  |
| Net assets of Sub (derecognized) |  | 15,000,000 |
| Gain on loss of control |  | 5,600,000 |

Of the gain, 3,850,000 relates to the 55% sold and 1,750,000 to the remeasurement of the retained 25% (5,500,000 less 25% × 15,000,000 = 3,750,000).

### Transition 5: Changes Within the Equity Method Category

#### Associate to Joint Venture and Back (IAS 28.24)

When an associate becomes a joint venture, or the reverse, the entity **continues to apply the equity method** and does **not remeasure** the retained interest. US GAAP has no separate associate/joint venture accounting distinction for the equity method. Both are accounted for under ASC 323.

#### Increasing the Stake While Retaining the Equity Method

- No remeasurement of the existing interest occurs (IAS 28.10; ASC 323-10-35-33).
- The newly acquired layer has its own cost, and its basis difference is computed against the investor's incremental share of fair values at the date of the additional purchase.
- Goodwill is not separately tracked per layer for impairment purposes; the whole investment is tested.

#### Decreasing the Stake While Retaining the Equity Method

- The investor derecognizes the proportionate share of the carrying amount, with a gain or loss in profit or loss.
- Under IFRS, amounts previously recognized in OCI are **reclassified proportionately** to profit or loss when the reduction would require reclassification on disposal of the related assets or liabilities (IAS 28.25).
- Dilution from investee share issues is treated as a deemed partial disposal, and the investor recognizes a gain or loss for the change in its proportionate share of net assets. US GAAP practice follows ASC 323-10-40-1 together with SEC staff guidance (SAB Topic 5.H) for certain issuances; verify the applicable policy election for the facts.

#### Held-for-Sale Classification

IFRS 5 and IAS 28.20 require that when an interest, or a portion of it, is classified as held for sale, the equity method is **discontinued for the portion classified**, and the retained portion continues under the equity method until disposal. US GAAP does not stop applying the equity method upon held-for-sale classification, but the investment is measured at the lower of carrying amount and fair value less costs to sell (ASC 360-10, as applicable).

#### Equity Losses Beyond the Investment: Suspension and Resumption

- When cumulative share of losses reduces the carrying amount to zero, the investor ordinarily suspends recognition of further losses. IFRS includes long-term interests that are in substance part of the net investment (IAS 28.38 and 28.14A).
- Further losses may still be recorded if the investor has committed to provide financial support or has guaranteed the investee's obligations.
- Equity accounting **resumes** only after the investor's share of subsequent profits equals the share of losses not recognized (IAS 28.39; ASC 323-10-35-21).
- The suspension and resumption points are effectively transitions in the carrying amount, and they should be documented with an unrecognized-loss tracking schedule.

### Transition 6: Joint Arrangement Reclassifications

#### Contract Changes Between Joint Venture and Joint Operation

IFRS 11 classification depends on rights and obligations under the arrangement's legal form, contractual terms, and other facts and circumstances. If these change, the parties reassess the classification. IFRS 11 does not provide detailed transition steps for converting between a JV (equity method) and a JO (share of assets and liabilities), so entities typically derecognize one model and recognize the other at carrying amount or fair value depending on facts. This treatment may vary and is judgment-intensive [Inference].

#### Obtaining Joint Control or Control of a Joint Operation That Is a Business

| Scenario | IFRS treatment |
| --- | --- |
| Acquiring an interest in a JO that is a business, obtaining joint control | Apply IFRS 3 principles for the acquired portion. Previously held interests are **not remeasured** (IFRS 11.B33A-B33C and B33CA) |
| Increasing a JO interest while retaining joint control | Previously held interests are **not remeasured** (IFRS 11.B33C) |
| A party with an interest in a JO that is a business obtains control of that business | Treated as a business combination achieved in stages, and the previously held interest **is remeasured** (IFRS 3.42A) |
| JV or associate becomes subsidiary | Remeasurement under IFRS 3.42 |

#### US GAAP Considerations

- US GAAP does not have a separate joint operation model. Most corporate joint ventures use the equity method (ASC 323-10-15), though proportionate consolidation is permitted for certain undivided interests in some industries (for example, extractive and construction).
- Joint venture formation: ASU 2023-05 (ASC 805-60) requires a newly formed joint venture to apply the acquisition method and recognize contributed assets at fair value in its own standalone financial statements, for joint ventures formed on or after January 1, 2025. This affects the initial measurement within the JV rather than the investor's transition date entries.

### Impairment Triggered by a Change in Influence

| Aspect | IFRS (IAS 28.40-43 and IAS 36) | US GAAP (ASC 323-10-35-31 to 35-32) |
| --- | --- | --- |
| Trigger | Objective evidence of impairment (for example, significant financial difficulty of the investee, loss of an active market) | Loss in value that is other than temporary |
| Unit tested | Entire carrying amount as a single asset, including embedded goodwill | Investment as a whole |
| Measurement | Carrying amount compared to recoverable amount (higher of value in use and fair value less costs of disposal) | Written down to fair value |
| Reversal | Permitted | Not permitted |

A loss of influence, a dilutive transaction at a lower price, or the investee's restructuring is often an impairment indicator. Impairment testing should be completed **before** recording the transition entry so that the carrying amount used is not overstated.

### Deferred Tax Considerations

- Equity method earnings and OCI create **outside basis differences** (the difference between the investor's carrying amount and the tax basis of the investment).
- Under IAS 12.39, a deferred tax liability is generally recognized for taxable temporary differences on associates unless the investor controls the timing of reversal and reversal in the foreseeable future is improbable. For associates, the investor usually cannot control reversal, so the liability is generally recognized. For joint ventures and subsidiaries the exception may be available [Inference, fact-dependent].
- ASC 740-30 has analogous rules and treats equity method investees as presumed to reverse through dividends unless distinguishable evidence indicates otherwise.
- A step up to control or a loss of control changes the nature of the outside basis difference and requires recomputation of deferred taxes at the transition date.

### Disclosure Requirements

**IFRS 12** requires disclosure of:

- Significant judgments and assumptions in determining that the entity has significant influence, joint control, or control, including changes in those conclusions (IFRS 12.7-9)
- Gains or losses recognized on loss of control, and the portion attributable to remeasurement of the retained interest (IFRS 12.19)
- Summarized financial information for material associates and joint ventures (IFRS 12.21-23 and B12-B16)
- Reconciliation of summarized information to the carrying amount

**US GAAP (ASC 323-10-50 and SEC rules):**

- Name and percentage ownership of each investee
- Accounting policies, including the difference between carrying amount and the investor's share of underlying net assets, and the accounting treatment of that difference
- Aggregate market value where quoted
- Summarized financial information when material (Regulation S-X Rules 4-08(g), 3-09, and 10-01(b))

### Decision Framework

```mermaid
flowchart TD
    A["Event: change in ownership, rights, or facts"] --> B{"Does investor have control?"}
    B -- "Yes, new" --> C["Consolidate: remeasure previously held interest to fair value (IFRS 3.42 / ASC 805-10-25-10)"]
    B -- "No, lost" --> D["Deconsolidate: retained interest at fair value, gain or loss in P&L (IFRS 10.25 / ASC 810-10-40-5)"]
    B -- "No change" --> E{"Joint control exists?"}
    E -- "Yes" --> F{"IFRS: JV or JO?"}
    F -- "JV" --> G["Equity method; associate to JV: no remeasurement (IAS 28.24)"]
    F -- "JO" --> H["Recognize share of assets, liabilities, revenues, expenses (IFRS 11)"]
    E -- "No" --> I{"Significant influence?"}
    I -- "Newly obtained" --> J["Equity method prospectively; add new cost to carrying amount"]
    I -- "Lost" --> K["Discontinue equity method; IFRS remeasures at fair value; US GAAP carries forward carrying amount"]
    I -- "Unchanged" --> L["Continue current model; monitor indicators and impairment"]
```

### Forensic Accounting Perspective

#### Why Transitions Attract Manipulation

Transitions combine judgment about control or influence with fair value estimates, and they produce one-time gains in profit or loss. Where a threshold such as 20% determines whether an investee's results are included, small changes in ownership or contractual rights can materially alter reported performance.

#### Red Flags and Corresponding Tests

| Red flag | Possible scheme | Forensic procedure |
| --- | --- | --- |
| Holdings of 19.9% or just below 50% with unusual contractual rights | Avoiding equity accounting or consolidation to keep losses or debt off balance sheet | Review shareholder agreements, side letters, board minutes, and veto rights; confirm directly with investee and counterparties |
| Shares parked with friendly parties (nominees, related parties) | Concealing true ownership or control | Trace beneficial ownership, funding sources for share purchases, and repurchase or put arrangements |
| Large remeasurement gain on step acquisition near period end | Timing the acquisition to recognize a gain | Compare valuation date to period end; obtain independent valuation; test key inputs (discount rates, projections) |
| Fair value of previously held interest inflated relative to price paid for incremental stake | Inflating gain by extrapolating a premium price paid for control | Examine whether the valuation includes a control premium that should not be attributed to the non-controlling stake; test consistency with comparable transactions |
| Deconsolidation with retained interest recorded at high fair value | Manufacturing a gain on loss of control | Test valuation techniques and whether control was genuinely lost (retained rights, call options, de facto control) |
| Reclassification between JV and JO without contractual change | Selecting the model that presents revenue or leverage more favorably | Compare classification to legal form, contractual rights, and decision-making in the arrangement |
| Equity income far exceeds dividends over several years | Aggressive equity pickup, possible fictitious or inflated investee earnings | Compute the ratio of dividends received to equity income, test cash conversion, and obtain investee audited statements |
| No impairment despite investee losses, covenant breaches, or distressed funding | Deferring write-downs | Compare carrying amount to market capitalization, recent financing rounds, and forecast support |
| Delayed or absent recycling of OCI at transition | Overstating equity or avoiding P&L losses | Re-perform OCI reserve rollforwards and recycling calculations |
| Selective timing of share sales to cross 20% in a quarter | Shifting earnings between periods | Examine trade dates, counterparties, and pre-arranged agreements |

#### Analytical Ratios

- **Equity income to operating income:** a rising share without matching cash flows suggests earnings quality risk.
- **Dividends received to equity income:** persistently low values suggest earnings that are not converting to cash.
- **Carrying amount to market value (for listed investees):** a persistent premium suggests unrecognized impairment.
- **Investment roll-forward integrity:** opening balance + share of income − dividends − amortization ± OCI ± transactions should reconcile to the closing balance. Unexplained residuals signal errors or manipulation.

**Key Points**

- Fair value and control conclusions should be corroborated by evidence external to management, including investee-side confirmations and executed legal documents.
- Behavior and detection effectiveness of these procedures may vary by jurisdiction, industry, and the sophistication of the arrangement.

### Common Pitfalls

1. Applying the equity method retroactively on a step up to significant influence under US GAAP, which has been prohibited since ASU 2016-07.
2. Remeasuring the retained interest to fair value when an associate becomes a joint venture (or the reverse) under IAS 28.24.
3. Omitting recycling of OCI balances (foreign currency translation, hedges, FVOCI debt) at loss of influence or on obtaining control.
4. Including a control premium in the fair value of a previously held non-controlling interest used for the goodwill and gain computation.
5. Failing to separate pre-existing relationships from the business combination consideration.
6. Using stale investee financial statements without adjusting for significant events near the transition date.
7. Continuing to record equity losses against long-term interests or loans that are not part of the net investment, or failing to track suspended losses.
8. Ignoring deferred tax consequences of the outside basis difference at the transition date.
9. Treating a dilution event as having no accounting effect, when it is a deemed partial disposal that can create a gain or loss.

### Comparative Summary

| Transition | IFRS | US GAAP |
| --- | --- | --- |
| Financial asset → equity method | No explicit guidance; cost-accumulation or fair-value approach by policy | Cost accumulation, prospective (ASC 323-10-35-33) |
| Equity method → financial asset | Retained interest remeasured to fair value; difference to P&L; OCI recycled (IAS 28.22-23) | Carrying amount carries forward; ASC 321 applies thereafter; AOCI offset (ASC 323-10-35-36, 35-39) |
| Associate ↔ JV | Continue equity method; no remeasurement (IAS 28.24) | Both under ASC 323; no distinction |
| Equity method / financial asset → subsidiary | Remeasure previously held interest to fair value; gain or loss in P&L (IFRS 3.42) | Same (ASC 805-10-25-10) |
| Subsidiary → equity method / financial asset | Retained interest at fair value; gain or loss in P&L (IFRS 10.25, B98) | Same (ASC 810-10-40-5) |
| JO → control of business | Remeasure previously held interest (IFRS 3.42A) | No JO concept |
| Obtaining joint control of JO that is a business | No remeasurement of previously held interest (IFRS 11.B33CA) | No JO concept |
| Held-for-sale classification | Equity method ceases for the classified portion (IAS 28.20) | Equity method continues; measured at lower of carrying amount and fair value less costs to sell |
| Impairment reversal | Permitted (IAS 36) | Not permitted |
| NCI measurement on acquiring control | Fair value or proportionate share of net assets | Fair value |

Standard paragraph references reflect the standards as commonly applied; entities should confirm against the current authoritative text and any local adoption.

**Conclusion**

Changes in the level of influence are discrete accounting events. Each requires a determination of the date of change, application of the correct transition model, and appropriate handling of OCI, basis differences, deferred taxes, and impairment. IFRS and US GAAP diverge most on equity method to financial asset transitions and on the initial cost of an associate acquired in stages. Both frameworks agree on remeasuring the previously held interest on gaining control and the retained interest on losing it. For forensic accountants, the key risks are the valuations that drive one-time gains, contrived structures near thresholds, and inconsistent application of transition rules across periods.

**Related Topics**

- Business combinations achieved in stages and goodwill measurement
- Deconsolidation and loss of control accounting
- Basis difference allocation and amortization under the equity method
- Impairment of equity method investments (IAS 36 and OTTI)
- Joint arrangements: joint operations versus joint ventures under IFRS 11
- Proportionate consolidation and undivided interests under US GAAP
- Fair value measurement for step acquisitions (IFRS 13 and ASC 820)
- Variable interest entities and consolidation avoidance schemes
- Related party transactions and nominee shareholdings
- Foreign currency translation reserve recycling on partial disposal