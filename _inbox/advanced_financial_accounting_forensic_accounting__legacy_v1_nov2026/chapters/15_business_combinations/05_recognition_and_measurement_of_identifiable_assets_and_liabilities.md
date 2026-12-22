## Recognition and Measurement of Identifiable Assets and Liabilities


### Scope and Conceptual Foundation

The **acquisition method** is the required accounting model for a business combination under IFRS 3 (*Business Combinations*) and ASC 805 (*Business Combinations*, US GAAP). An acquirer obtains control of a business and must report, in its consolidated financial statements, the acquiree's identifiable assets and liabilities as if it had purchased them directly at the acquisition date. The acquisition date is the date the acquirer obtains control.

The method has four core steps:

1. Identify the acquirer.
2. Determine the acquisition date.
3. **Recognize and measure the identifiable assets acquired, the liabilities assumed, and any non-controlling interest (NCI) in the acquiree.**
4. Recognize and measure goodwill or a gain from a bargain purchase.

Step 3 is the subject of this topic. Its output determines the residual amount, goodwill. **Goodwill** is the future economic benefit from assets that are not individually identified and separately recognized. It is the excess of the consideration transferred, plus any NCI and any previously held equity interest, over the net identifiable assets at fair value.

$$G = C + FV_{NCI} + FV_{PHI} - N$$

Where:

- $G$ = goodwill (if negative, a bargain purchase)
- $C$ = acquisition-date fair value of consideration transferred (cash, other assets, liabilities incurred, equity issued, contingent consideration)
- $FV_{NCI}$ = amount recognized for the non-controlling interest
- $FV_{PHI}$ = acquisition-date fair value of any equity interest the acquirer previously held in the acquiree
- $N$ = net identifiable assets, meaning the fair value (or exception-based amount) of identifiable assets acquired less liabilities assumed

Because $G$ is a residual, every error, bias, or manipulation in measuring $N$ moves goodwill by the same amount. This is why the topic matters for both financial reporting and forensic accounting.

**Prerequisite: Business versus Asset Acquisition**

The principles below apply only if the acquired set of activities and assets is a *business*. When an entity acquires a group of assets that is not a business, it allocates the cost to the individual assets and liabilities based on relative fair values. No goodwill arises, and transaction costs are generally capitalized. Under US GAAP, ASU 2017-01 introduced a "screen test": if substantially all of the fair value of the gross assets is concentrated in a single identifiable asset or group of similar assets, the set is not a business. IFRS 3 has an equivalent optional concentration test.

> Accounting standards are amended periodically. Paragraph references, thresholds, and practical application can vary by jurisdiction and fact pattern, so verify against the current authoritative text.

### The Recognition Principle

At the acquisition date, the acquirer recognizes, separately from goodwill, the identifiable assets acquired and liabilities assumed.

#### Recognition Conditions

To qualify for recognition, an item must satisfy two conditions:

1. **Definition test.** At the acquisition date the item meets the definition of an asset or liability. IFRS 3 refers to the IASB *Conceptual Framework*, and ASC 805 refers to the FASB Concepts Statements.
2. **Exchange test.** The item must be part of what the acquirer and acquiree (or its former owners) exchanged in the business combination. It must not be the result of a separate transaction.

#### Items Recognized That the Acquiree Never Recorded

Recognition at the acquirer's level is independent of the acquiree's own books. Items commonly recognized for the first time include:

- Internally generated brands, customer relationships, and proprietary technology
- In-process research and development (IPR&D)
- Favorable or unfavorable contract positions (except operating-lease terms, which are folded into the underlying asset's fair value or the right-of-use asset)
- Contingent liabilities meeting the relevant criteria

#### Items Not Recognized

| Item | Reason |
| --- | --- |
| Assembled workforce | Not an identifiable asset (neither separable nor arising from contractual or legal rights). It is subsumed in goodwill. |
| Acquirer's planned restructuring costs | Not an obligation of the acquiree at the acquisition date. These are post-combination expenses. |
| Acquisition-related costs (advisory, legal, valuation, due diligence fees) | Not part of the exchange. They are expensed as incurred, except debt and equity issuance costs, which follow their own guidance. |
| Contingent assets (IFRS) | Not recognized. US GAAP recognizes them if contractual (at fair value) or if non-contractual and more likely than not. |
| Acquiree's existing goodwill | Eliminated and replaced by newly derived goodwill. |
| Acquiree's valuation allowances on receivables | Credit risk is embedded in fair value (see the receivables discussion below). |
| Acquiree's accumulated depreciation and deferred charges | The fair value basis resets. |

#### Classification and Designation

At the acquisition date the acquirer classifies and designates acquired items based on contractual terms, economic conditions, and its own operating and accounting policies as they exist at that date. Examples include:

- Investment classification (amortized cost, fair value through P&L or OCI)
- Hedge designations, which are reassessed
- Embedded derivatives, which are re-evaluated for bifurcation

The exceptions are lease classification and insurance contract classification, which generally stay as at inception (or the latest modification date) of the contract.

#### Separate Transactions

The acquirer must identify amounts that are *not* part of the exchange and account for them under the relevant standard. Three indicators help determine whether a transaction is separate:

- **Reasons for the transaction.** Who benefits, the acquirer or the acquiree and its former owners?
- **Who initiated it.** A transaction initiated by the acquirer primarily for its own benefit is likely separate.
- **Timing.** Arrangements entered into near the combination, or during negotiations, deserve scrutiny.

Common separate transactions are:

- **Settlement of pre-existing relationships.** Examples are supply contracts and licenses between acquirer and acquiree. A gain or loss is recognized in earnings, usually measured as the lesser of the contract's off-market amount or any stated settlement provision.
- **Compensation for future services.** An example is contingent payments to selling shareholders who remain employed, where payment forfeits on termination. These are post-combination remuneration, not consideration.
- **Acquirer-incurred acquisition costs.**

**Example: Pre-existing Relationship**

Acquirer A licenses technology from Target T at an above-market royalty. The contract has a stated early-termination penalty of $8 million, and the above-market component is valued at $5 million. On acquisition, the settlement loss is $5 million (the lesser amount), recognized in A's earnings. It is not added to goodwill. The consideration transferred is reduced by the settlement amount.

### The Measurement Principle

The acquirer measures identifiable assets acquired and liabilities assumed at their **acquisition-date fair values**, unless a specific exception applies.

#### Fair Value Framework

Fair value is defined in IFRS 13 and ASC 820 as the price that would be received to sell an asset, or paid to transfer a liability, in an orderly transaction between market participants at the measurement date (an *exit price*). Key features:

- **Market-participant perspective.** The valuation uses assumptions market participants would use, not the acquirer's specific plans or synergies.
- **Highest and best use.** For non-financial assets, fair value assumes the use that maximizes value and is physically possible, legally permissible, and financially feasible. This applies even if the acquirer intends a different use, for example a *defensive* intangible asset the acquirer plans to shelve.
- **Valuation approaches:**
  - *Market approach*: prices from comparable transactions
  - *Income approach*: present value of future cash flows
  - *Cost approach*: current replacement cost adjusted for obsolescence
- **Fair value hierarchy.**
  - Level 1: quoted prices in active markets for identical items
  - Level 2: observable inputs other than Level 1
  - Level 3: unobservable inputs. Most intangible asset valuations fall in Level 3, which raises estimation uncertainty and the risk of manipulation.

#### Decision Flow

```mermaid
flowchart TD
    A["Item acquired or assumed at acquisition date"] --> B{"Part of the exchange for the acquiree, not a separate transaction?"}
    B -- No --> C["Account separately: settlement, remuneration, or acquisition cost expensed"]
    B -- Yes --> D{"Meets definition of asset or liability at acquisition date?"}
    D -- No --> E["Do not recognize: assembled workforce, acquirer restructuring plans"]
    D -- Yes --> F{"Recognition exception applies?"}
    F -- Yes --> G["Apply exception standard: income taxes, employee benefits, contingent liabilities, indemnification assets"]
    F -- No --> H{"Measurement exception applies?"}
    G --> H
    H -- Yes --> I["Measure per exception: reacquired rights, share-based awards, held for sale, leases"]
    H -- No --> J["Measure at acquisition-date fair value using market participant assumptions"]
    I --> K["Provisional amounts during measurement period of up to 12 months"]
    J --> K
    K --> L["Residual: goodwill or bargain purchase gain"]
```

### Exceptions to the Recognition and Measurement Principles

#### Recognition Exceptions

| Item | Treatment | Rationale |
| --- | --- | --- |
| Contingent liabilities | **IFRS:** recognized if there is a present obligation from a past event and fair value is reliably measurable, even if an outflow is not probable. **US GAAP:** contractual contingencies recognized at fair value if determinable. Otherwise recognized only if probable and reasonably estimable under ASC 450. Non-contractual contingencies are recognized only if "more likely than not" meets the definition of a liability. | IAS 37 or ASC 450 criteria would otherwise block recognition of obligations that influence price |
| Income taxes | Deferred taxes are recognized and measured under IAS 12 or ASC 740, not at fair value | Tax law-driven measurement |
| Employee benefits | Recognized and measured under IAS 19 or ASC 710, 712, 715 | Specialized actuarial guidance |
| Indemnification assets | Recognized at the same time and on the same basis as the indemnified item | Symmetry with the underlying liability |
| Liabilities within scope of IAS 37 or IFRIC 21 (IFRS) | Apply those standards to decide whether a present obligation exists at the acquisition date (2020 amendment) | Avoids recognizing "Day 2" liabilities such as levies not yet triggered |

#### Measurement Exceptions

| Item | Measurement basis |
| --- | --- |
| Reacquired rights | Value based on the remaining contractual term, ignoring potential renewals market participants might assume |
| Share-based payment awards (replacement awards) | Measured under IFRS 2 or ASC 718 at a market-based measure |
| Assets held for sale | Fair value less costs to sell (IFRS 5, ASC 360-10) |
| Indemnification assets | Same basis as indemnified item, less a valuation allowance for collectibility if not measured at fair value |
| Leases (acquiree as lessee) | Lease liability at PV of remaining payments as if a new lease at the acquisition date. The ROU asset equals the liability adjusted for favorable or unfavorable terms. Short-term leases (and low-value assets under IFRS 16) may be exempt. |
| Insurance contracts | Measured under IFRS 17 or ASC 944 |
| Contract liabilities (US GAAP, after ASU 2021-08) | Measured under ASC 606 as if the acquirer had originated the contract |

### Treatment by Asset and Liability Class

#### Receivables and Credit-Impaired Financial Assets

Receivables and loans are recognized at fair value, which embeds expected credit losses. The acquirer does not carry over the acquiree's allowance for doubtful accounts. Under US GAAP (ASC 326), *purchased credit-deteriorated (PCD)* assets use a "gross-up" approach: the allowance for expected credit losses is added to the purchase price to establish the amortized cost basis, so there is no Day 1 earnings charge. Non-PCD financial assets recorded at fair value are followed by an allowance recognized through earnings after the acquisition date.

#### Inventory

| Inventory type | Fair value approach |
| --- | --- |
| Finished goods | Estimated selling price less costs of disposal and a reasonable profit allowance for the selling effort |
| Work in process | Estimated selling price of finished goods less costs to complete, costs of disposal, and a profit allowance for completing and selling |
| Raw materials | Current replacement cost (typically) |

The resulting **inventory step-up** (fair value over carrying amount) reverses through cost of sales as the inventory is sold. This temporarily depresses post-acquisition gross margin.

#### Property, Plant, and Equipment

- **Land and buildings:** typically valued with the sales comparison or income capitalization approaches.
- **Machinery and equipment:** typically valued with the cost approach, *replacement cost new less depreciation* (RCNLD), adjusted for physical deterioration, functional obsolescence, and economic obsolescence, or by market comparables.
- The new fair value becomes the cost basis. Accumulated depreciation is eliminated, and depreciation is reset over the remaining useful life.

#### Debt and Other Financial Liabilities

Debt is measured at fair value using current market yields for similar credit risk and term. If market rates have risen since issuance, fair value is below carrying amount (a discount). The discount unwinds through interest expense under the effective interest method.

#### Deferred Revenue and Contract Liabilities

- **IFRS:** measured at fair value, often the cost to fulfill plus a normal profit margin. This typically produces a *haircut* relative to the acquiree's carrying amount, reducing post-acquisition revenue.
- **US GAAP (after ASU 2021-08):** contract liabilities are measured under ASC 606 as if the acquirer had originated the contracts, which generally reduces haircuts.

#### Leases

- *Lessee (acquiree):* the lease liability equals PV of remaining lease payments discounted at the acquirer's incremental borrowing rate (or the implicit rate if readily determinable). The ROU asset equals that liability, adjusted for favorable or unfavorable terms relative to market.
- *Lessor (acquiree):* for operating leases, the underlying asset is measured at fair value considering the lease terms. Separate favorable or unfavorable contract assets and liabilities are not recognized.

#### Contingent Liabilities: Subsequent Measurement

- **IFRS:** the higher of (a) the IAS 37 amount and (b) the initially recognized amount less cumulative income recognized under IFRS 15.
- **US GAAP:** contingencies initially recognized at fair value are subsequently measured at the higher of the initial amount, adjusted systematically, or the ASC 450 amount.

#### Deferred Taxes

Deferred tax assets and liabilities arise from temporary differences between the fair-valued carrying amounts and the tax bases of acquired items. No deferred tax liability is recognized on the initial recognition of non-deductible goodwill. Changes in the acquirer's own deferred tax assets because of the combination are recognized outside acquisition accounting.

#### Employee Benefits

Defined benefit pension and similar obligations are recognized at the funded status (projected benefit obligation less fair value of plan assets). Unrecognized actuarial gains or losses and prior service costs on the acquiree's books are eliminated.

#### Indemnification Assets

If the seller contractually indemnifies the acquirer for a specific contingency, such as a tax or legal exposure, the acquirer recognizes an indemnification asset at the same time and on the same basis as the indemnified item. The asset is subject to an allowance if the indemnity's collectibility is uncertain.

#### Reacquired Rights

If the acquirer reacquires a right it had previously granted to the acquiree (for example, a franchise or license), the right is recognized as an intangible asset valued over the *remaining contractual term*. It is amortized over that term. A settlement gain or loss is recognized if the contract's terms were favorable or unfavorable relative to the market.

#### Contingent Consideration versus Assumed Liabilities

Contingent consideration (earn-outs) is part of the consideration transferred and is measured at fair value at the acquisition date. It is not an assumed liability of the acquiree. If classified as a liability, it is remeasured at fair value each period through earnings. If classified as equity, it is not remeasured.

### Identifiable Intangible Assets

An intangible asset is identifiable if it meets either of two criteria:

- **Separability:** it can be sold, transferred, licensed, rented, or exchanged, individually or with a related contract, asset, or liability.
- **Contractual-legal:** it arises from contractual or other legal rights, regardless of transferability.

#### Common Categories

| Category | Examples |
| --- | --- |
| Marketing-related | Trademarks, trade names, trade dress, internet domain names, non-competition agreements |
| Customer-related | Customer lists, order backlog, customer contracts and relationships (contractual and non-contractual) |
| Artistic-related | Books, music, films, photographs, audiovisual material |
| Contract-based | Licenses, royalty and franchise agreements, supply and service contracts, operating rights, mortgage servicing rights |
| Technology-based | Patented and unpatented technology, software, databases, trade secrets |

#### In-Process Research and Development

Acquired IPR&D is recognized at fair value as an **indefinite-lived intangible asset** until the project is completed or abandoned. At completion it is reclassified to a finite-lived asset and amortized. At abandonment it is written off. Subsequent R&D expenditures on the project follow IAS 38 (IFRS) or are expensed as incurred (US GAAP, ASC 730).

#### Defensive Intangible Assets

An acquired asset the acquirer does not intend to actively use, or intends to use in a way other than its highest and best use, is still measured at the fair value of its market-participant use. Its useful life reflects the period over which it contributes to the acquirer's competitive position.

#### Valuation Methods

**Multi-Period Excess Earnings Method (MPEEM).** MPEEM is typically used for the primary revenue-driving intangible, such as customer relationships or developed technology. The value equals the present value of after-tax cash flows attributable to the asset after deducting returns on other contributory assets.

$$FV = \sum_{t=1}^{n}\frac{EBIT_t(1-\tau) - CAC_t}{(1+r)^t} + TAB$$

Where:

- $EBIT_t$ = operating profit attributable to the asset in period $t$
- $\tau$ = tax rate
- $CAC_t$ = contributory asset charges (returns on working capital, fixed assets, workforce, and other intangibles)
- $r$ = discount rate reflecting the risk of the asset
- $TAB$ = tax amortization benefit (see below)

**Relief-from-Royalty (RFR).** RFR is commonly used for trade names, technology, and patents. The value is the PV of royalty payments avoided by owning the asset.

$$FV = \sum_{t=1}^{n}\frac{Rev_t \cdot \rho \cdot (1-\tau)}{(1+r)^t} + TAB$$

Where $Rev_t$ is revenue attributable to the asset, and $\rho$ is the market-derived royalty rate.

**With-and-Without Method.** This method is common for non-compete agreements. It values the asset as the difference between the business's value with the asset and without it.

**Cost Approach.** This approach is used for assets such as internally developed software or an assembled workforce when it is valued for contributory-asset-charge purposes. It estimates reproduction or replacement cost less obsolescence.

**Tax Amortization Benefit.** If a market participant could deduct the amortization of the asset's fair value for tax purposes, a TAB adds to its fair value. A common closed-form approach for an asset amortized straight-line over $n$ years is:

$$FV = \frac{PV_{pre\text{-}TAB}}{1 - \tau \cdot \frac{A}{n}}, \qquad A = \sum_{t=1}^{n}\frac{1}{(1+r)^t}$$

Here $PV_{pre\text{-}TAB}$ is the fair value before the TAB. Whether the TAB is included depends on whether market participants would obtain a tax basis step-up, which depends on deal structure and jurisdiction.

#### Useful Life

An intangible asset is **finite-lived** if it has a foreseeable limit to its period of benefit. It is amortized systematically over its useful life. It is **indefinite-lived** if no foreseeable limit exists. It is not amortized but is tested for impairment at least annually. The useful life assigned in the purchase price allocation directly drives post-acquisition earnings.

### Measurement Period

If the initial accounting for the combination is incomplete by the end of the first reporting period after the acquisition date, the acquirer reports **provisional amounts**. The *measurement period* ends when the acquirer receives the information it was seeking or learns that no more is obtainable, and in any case not later than **one year** from the acquisition date.

- Adjustments are made only for new information about facts and circumstances that **existed at the acquisition date**. Changes from post-acquisition events (meeting a target, a new market development) are not measurement-period adjustments.
- **IFRS:** provisional amounts are adjusted retrospectively, with comparative information revised.
- **US GAAP (ASU 2015-16):** adjustments are recognized in the period in which they are determined, including the cumulative effect on earnings, with no retrospective restatement. The effect on earnings and the line items affected must be disclosed.
- Corrections after the measurement period are accounted for as errors (IAS 8 or ASC 250).

### Worked Calculation

**Example**

Alpha Corp acquires 80% of Beta Ltd on 1 July 20X6 for cash consideration of $600 million (USD millions below). The fair value of the 20\% NCI is $140 million, based on Beta's quoted share price, which excludes a control premium. Alpha also incurs $12 million of legal and advisory fees and plans a $30 million restructuring of Beta's operations. The tax rate is 25%. For simplicity, assume tax bases equal Beta's pre-acquisition carrying amounts (no tax step-up) and compute deferred taxes only on asset fair value differences and the litigation liability.

**Step 1: Assets and Liabilities**

| Item | Carrying amount | Fair value | Note |
| --- | --- | --- | --- |
| Cash | 40.0 | 40.0 |  |
| Receivables | 90.0 | 85.0 | Allowance not carried over. Credit risk is in fair value. |
| Inventory | 120.0 | 150.0 | Finished-goods approach |
| PP&E | 300.0 | 380.0 | Market and RCNLD |
| Customer relationships | 0.0 | 120.0 | MPEEM |
| Trade name | 0.0 | 60.0 | Relief-from-royalty |
| IPR&D | 0.0 | 45.0 | Indefinite-lived until completion |
| Developed technology | 10.0 | 70.0 | Relief-from-royalty |
| **Total identifiable assets** |  | **950.0** |  |
| Accounts payable | 70.0 | 70.0 |  |
| Debt | 200.0 | 190.0 | Market rates above coupon |
| Deferred revenue | 30.0 | 18.0 | Cost to fulfill plus margin (IFRS) |
| Litigation liability | 0.0 | 20.0 | Present obligation. Fair value reliably measurable. |
| Pension deficit | 15.0 | 15.0 | IAS 19 or ASC 715 funded status |
| **Total liabilities** |  | **313.0** |  |

The assembled workforce (estimated at $25 million) is not recognized and remains in goodwill. The $12 million of fees is expensed. The $30 million restructuring is a post-combination expense and is not a liability at the acquisition date.

**Step 2: Deferred Taxes**

| Item | Temporary difference (fair value less tax base) |
| --- | --- |
| Receivables | (5.0) |
| Inventory | 30.0 |
| PP&E | 80.0 |
| Customer relationships | 120.0 |
| Trade name | 60.0 |
| IPR&D | 45.0 |
| Developed technology | 60.0 |
| **Net taxable difference on assets** | **390.0** |

Deferred tax liability on assets: $390.0 \times 25\% = 97.5$.

Deferred tax asset on the deductible litigation liability: $20.0 \times 25\% = 5.0$.

**Net deferred tax liability = 92.5.**

**Step 3: Net Identifiable Assets**

$$N = 950.0 - 313.0 - 92.5 = 544.5$$

**Step 4: Goodwill (Full-Goodwill Method)**

$$G = 600.0 + 140.0 - 544.5 = 195.5$$

**Alternative: Partial-Goodwill Method (IFRS option only)**

If NCI is measured at its proportionate share of net identifiable assets, $0.20 \times 544.5 = 108.9$:

$$G = 600.0 + 108.9 - 544.5 = 164.4$$

US GAAP requires NCI at fair value, so only the full-goodwill result applies.

**Step 5: Consolidation Entry (USD millions)**

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | 40.0 |  |
| Receivables | 85.0 |  |
| Inventory | 150.0 |  |
| PP&E | 380.0 |  |
| Customer relationships | 120.0 |  |
| Trade name | 60.0 |  |
| IPR&D | 45.0 |  |
| Developed technology | 70.0 |  |
| Goodwill | 195.5 |  |
| Accounts payable |  | 70.0 |
| Debt |  | 190.0 |
| Deferred revenue |  | 18.0 |
| Litigation liability |  | 20.0 |
| Pension liability |  | 15.0 |
| Net deferred tax liability |  | 92.5 |
| Cash paid by Alpha (consideration) |  | 600.0 |
| Non-controlling interest |  | 140.0 |
| **Total** | **1,145.5** | **1,145.5** |

In Alpha's separate financial statements, the 600.0 is recorded as an investment in the subsidiary. The entry above reflects the consolidated view.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 450" width="720" height="450" role="img" aria-label="Goodwill derivation chart">
<rect x="0" y="0" width="720" height="450" fill="#ffffff" />
<text x="360" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#1a1a1a">Goodwill Derivation: Purchase Side vs. Net Assets Side (svg_diagram)</text>
<text x="360" y="48" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">All amounts in USD millions at the acquisition date</text>
<rect x="90" y="64" width="170" height="56" fill="#f4b183" stroke="#7f4a1e" stroke-width="1.5" />
<text x="175" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">NCI at FV: 140.0</text>
<rect x="90" y="120" width="170" height="240" fill="#9dc3e6" stroke="#1f4e79" stroke-width="1.5" />
<text x="175" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Consideration: 600.0</text>
<rect x="420" y="64" width="170" height="78.2" fill="#ffd966" stroke="#7f6000" stroke-width="1.5" />
<text x="505" y="108" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Goodwill: 195.5</text>
<rect x="420" y="142.2" width="170" height="217.8" fill="#a9d18e" stroke="#375623" stroke-width="1.5" />
<text x="505" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Net identifiable</text>
<text x="505" y="263" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">assets at FV: 544.5</text>
<line x1="260" y1="64" x2="420" y2="64" stroke="#888888" stroke-width="1" stroke-dasharray="4 3" />
<line x1="260" y1="360" x2="420" y2="360" stroke="#888888" stroke-width="1" stroke-dasharray="4 3" />
<text x="340" y="58" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#444444">740.0</text>
<text x="175" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Purchase side</text>
<text x="505" y="382" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1a1a1a">Net assets side</text>
<text x="602" y="160" font-family="Arial, sans-serif" font-size="11" fill="#333333">Assets at FV: 950.0</text>
<text x="602" y="178" font-family="Arial, sans-serif" font-size="11" fill="#333333">Liabilities: (313.0)</text>
<text x="602" y="196" font-family="Arial, sans-serif" font-size="11" fill="#333333">Net DTL: (92.5)</text>
<text x="360" y="420" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Goodwill = 600.0 + 140.0 − 544.5 = 195.5</text>
</svg>

**Step 6: Post-Acquisition Earnings Effects (Year 1, Pre-Tax)**

Assume the inventory is sold within the first year, the PP&E step-up depreciates over 10 years, customer relationships amortize over 10 years, developed technology over 7 years, and the trade name over 15 years. IPR&D is not amortized until completion.

| Fair value adjustment | Calculation | Pre-tax charge |
| --- | --- | --- |
| Inventory step-up | 150.0 − 120.0 | 30.0 |
| PP&E step-up depreciation | 80.0 / 10 | 8.0 |
| Customer relationships amortization | 120.0 / 10 | 12.0 |
| Developed technology step-up amortization | 60.0 / 7 | 8.6 |
| Trade name amortization | 60.0 / 15 | 4.0 |
| **Total** |  | **62.6** |

The release of the deferred tax liability offsets 25% of these charges (15.65), for an after-tax impact of about 46.95. Under IFRS, the deferred revenue haircut of 12.0 (30.0 carrying less 18.0 fair value) also reduces revenue recognized after the acquisition date.

### Bargain Purchase

A **bargain purchase** arises when the net identifiable assets exceed the sum of consideration transferred, NCI, and previously held equity interest:

$$Gain = N - (C + FV_{NCI} + FV_{PHI}), \quad \text{if } > 0$$

Before recognizing a gain, the acquirer must **reassess** whether it correctly identified all assets acquired and liabilities assumed, and review the procedures used to measure each component. If a gain remains, it is recognized in profit or loss at the acquisition date and attributed to the acquirer. Bargain purchases are uncommon, and they often occur in forced or distressed sales. Because the gain increases earnings immediately, regulators view it as a high-risk area for overstated asset measurements.

### IFRS and US GAAP Comparison

| Topic | IFRS 3 | US GAAP (ASC 805) |
| --- | --- | --- |
| NCI measurement | Choice: fair value or proportionate share of net identifiable assets (transaction by transaction) | Fair value only |
| Contingent liabilities | Recognized if present obligation and reliably measurable fair value | Contractual: fair value if determinable. Non-contractual: more likely than not, then ASC 450 |
| Contingent assets | Not recognized | Contractual recognized at fair value. Non-contractual recognized if more likely than not |
| Measurement-period adjustments | Retrospective, with comparatives restated | Recognized in the period determined, with disclosure of effect |
| Deferred revenue | Fair value | ASC 606 basis (after ASU 2021-08) |
| Credit losses on acquired financial assets | IFRS 9 expected credit loss model | ASC 326 with gross-up for PCD assets |
| Assets held for sale | Fair value less costs to sell | Fair value less costs to sell |
| Leases | Lease liability from remaining payments. Short-term and low-value exemptions | Lease liability from remaining payments. Short-term exemption only |
| Acquisition-related costs | Expensed | Expensed |
| Restructuring by the acquirer | Not recognized unless a present obligation of the acquiree | Not recognized unless a present obligation of the acquiree |
| IPR&D | Recognized at fair value as an intangible | Recognized at fair value as indefinite-lived until completion or abandonment |
| Goodwill after acquisition | Not amortized, tested for impairment | Not amortized, tested for impairment (private company alternative to amortize is available) |

### Disclosure Requirements

Required disclosures broadly include:

- Name and description of the acquiree, acquisition date, and percentage of voting interests acquired
- Primary reasons for the combination and a qualitative description of factors making up goodwill (synergies, assembled workforce, and others)
- Acquisition-date fair value of total consideration and each major class, including contingent consideration
- Amounts recognized for each major class of assets acquired and liabilities assumed
- For acquired receivables: fair value, gross contractual amounts, and best estimate of uncollectible cash flows
- Contingent liabilities recognized, and the basis for non-recognition of any
- Whether goodwill is deductible for tax purposes
- Revenue and earnings of the acquiree since the acquisition date, and pro forma combined revenue and earnings
- Details of provisional amounts and measurement-period adjustments
- Gains or losses on bargain purchases, with an explanation

### Forensic Accounting Perspective

Purchase price allocation (PPA) is a rich area for earnings management because it depends on Level 3 estimates, involves large amounts, and is performed once with limited external verification. The allocation of purchase price among assets with different amortization patterns determines future earnings.

#### Common Manipulation Patterns

| Scheme | Mechanism | Earnings effect | Detection approach |
| --- | --- | --- | --- |
| Overstated acquired liabilities ("cookie-jar" or "spring-loading") | Recognize inflated restructuring, litigation, warranty, or other reserves at acquisition. Goodwill rises. Later release the excess to income. | Future earnings inflated, past goodwill overstated | Reserve rollforward analysis. Compare reserve creation with subsequent cash utilization and releases. |
| Allocation to indefinite-lived or long-lived assets | Assign excess price to goodwill, IPR&D, land, or trade names with long lives instead of short-lived assets | Lower amortization and depreciation, higher post-acquisition earnings | Compare useful lives with industry norms and with the acquirer's historical assumptions |
| Understated inventory or deferred revenue step-up | Minimize inventory fair value or the revenue haircut | Avoids margin dilution, but sets up inflated post-deal margins if carrying amount is later written down | Compare fair value to net realizable value and to subsequent gross margin |
| Aggressive customer relationship values | Inflate projections or attrition assumptions in MPEEM | Larger intangibles, bigger amortization. Possible later impairment. | Compare MPEEM revenue, attrition, and margins with actual results and with the goodwill impairment model |
| Misclassifying expenses as acquisition costs or consideration | Capitalize or push into goodwill costs that should be expensed (for example, post-combination compensation) | Immediate earnings overstated | Review contingent payments to employee-owners and the retention conditions |
| Measurement-period abuse | Make late adjustments that shift amounts to goodwill, or reverse earlier allocations without new facts about acquisition-date conditions | Moves expenses outside current earnings | Track every provisional adjustment and tie it to documented new information |
| Overvalued acquired assets in related-party or non-arm's-length deals | Inflate fair value to justify a high price or avoid recognizing a loss | Overstated assets, delayed impairment | Obtain independent valuations and compare with third-party transactions |
| Bargain purchase gains | Understate consideration or inflate net assets | Immediate gain in earnings | Challenge fair values and test for omitted liabilities |

Regulatory enforcement history includes actions alleging improper use of acquisition reserves and purchase accounting to manage earnings (for example, SEC matters involving Tyco International in the early 2000s). Disputes over acquired-company financial reporting have also led to major litigation, such as Hewlett-Packard's 2012 write-down related to Autonomy. Details of these matters should be confirmed from primary regulatory and court documents.

#### Analytical Procedures

1. **Reconcile the implied IRR to WACC.** The discount rate that equates the price paid to the projected cash flows of the acquired business should approximate the weighted average cost of capital (WACC).

$$\sum_{t=1}^{n}\frac{CF_t}{(1+IRR)^t} + \frac{TV}{(1+IRR)^n} = \text{Enterprise price paid}$$

2. **Test the WARA.** The weighted average return on assets should reconcile to the WACC. Here $w_i$ is the fair value weight of asset class $i$ and $r_i$ is its required return, with goodwill typically carrying the highest return.

$$WACC \approx WARA = \sum_i w_i \, r_i$$

A material gap suggests the individual asset values or their discount rates are inconsistent.

3. **Reserve rollforward.** For each acquisition-related reserve:

$$R_{close} = R_{open} + A - U - Rel$$

where $A$ is additions, $U$ is cash utilization, and $Rel$ is releases to income. Recurring releases with low utilization indicate overstated initial reserves.

4. **Ratio screens.**

| Metric | Formula | What it can reveal |
| --- | --- | --- |
| Goodwill intensity | Goodwill / consideration transferred | An allocation tilted to non-amortized goodwill |
| Intangibles allocation | Identifiable intangibles / consideration transferred | Variation in allocation relative to peers |
| Indefinite-lived share | Indefinite-lived intangibles / total identifiable intangibles | Avoidance of amortization |
| Step-up ratio | Fair value of inventory / carrying amount | Deviations from expected margins |
| Measurement-period drift | Change in goodwill during the measurement period / initial goodwill | Late shifting of amounts |
| Early impairment | Goodwill impairment within 24 months of acquisition | Overpayment or inflated PPA assumptions |

5. **Cross-check projections.** Compare management forecasts used in the PPA, the goodwill impairment test, the board-approved budget, and the actual results. Inconsistent projections are a major red flag.
6. **Evaluate the valuation specialist.** Assess independence, qualifications, the information supplied by management, and the sensitivity of fair values to the discount rate, royalty rate, attrition, and growth assumptions.

**Example: Reserve Rollforward Test**

At acquisition, the acquirer recognized a $30 million restructuring and litigation reserve, which increased goodwill. Over the next two years:

| Period | Opening | Additions | Cash utilization | Release to income | Closing |
| --- | --- | --- | --- | --- | --- |
| Year 1 | 30.0 | 0.0 | 8.0 | 0.0 | 22.0 |
| Year 2 | 22.0 | 0.0 | 4.0 | 15.0 | 3.0 |

Only 12.0 of the 30.0 was used in cash, and 15.0 (50% of the initial reserve) was released to earnings in Year 2. The pattern suggests the initial reserve was overstated, and the release flattered Year 2 earnings. A forensic examiner would review the original estimate's support, the timing of the release relative to earnings targets, and whether the original amount was a present obligation of the acquiree at the acquisition date.

#### Red Flags Checklist

- Goodwill and intangibles make up an unusually large share of the purchase price with thin support
- Heavy reliance on Level 3 inputs with limited benchmarking
- Fair value step-ups on assets that never generate cash returns (for example, land or IPR&D) with limited evidence
- Frequent or large measurement-period adjustments that increase goodwill
- Acquired reserves released to income soon after the acquisition
- Early goodwill impairment, or heavy use of non-GAAP metrics that exclude acquisition-related amortization
- Management compensation tied to post-acquisition earnings or EPS
- Acquisitions from related parties or with opaque contingent consideration terms
- Inventory step-up unrelated to realized margins
- Acquired receivables at fair values that look unusually close to carrying amounts despite aging

### Common Errors and Practical Pitfalls

- Carrying over the acquiree's book values, allowances, or goodwill rather than re-measuring
- Recognizing the acquirer's intended restructuring as an assumed liability
- Using entity-specific rather than market-participant assumptions in valuations
- Omitting deferred taxes or incorrectly recording a deferred tax liability on initial goodwill
- Treating contingent consideration as an assumed liability rather than part of consideration
- Failing to separate compensation arrangements from consideration
- Misapplying lease measurement exceptions, including the favorable or unfavorable lease adjustment to the ROU asset
- Applying measurement-period adjustments for post-acquisition events
- Not reassessing before recognizing a bargain purchase gain

**Key Points**

- The acquisition method requires recognizing identifiable assets and liabilities at fair value, subject to specific recognition and measurement exceptions.
- Recognition depends on the *Conceptual Framework* definitions and the exchange test. Many intangible assets never recorded by the acquiree are recognized for the first time.
- The assembled workforce, acquirer restructuring costs, and acquisition-related costs are not recognized as part of the acquisition accounting.
- Goodwill is a residual, so errors or biases in measuring identifiable net assets flow directly into goodwill.
- Fair value of intangibles relies heavily on unobservable inputs, so valuation assumptions, useful lives, and tax effects deserve scrutiny.
- The measurement period is limited to one year and only reflects facts that existed at the acquisition date.
- Forensic analysis focuses on reserves, asset-life allocations, projection consistency, measurement-period drift, and early impairments.
- IFRS and US GAAP differ in NCI measurement, contingent liabilities, contingent assets, and the treatment of measurement-period adjustments.

**Conclusion**

Recognition and measurement of identifiable assets and liabilities is the core analytical stage of the acquisition method. It sets the opening balance sheet of the combined entity and defines future depreciation, amortization, and impairment. For the accountant it is a rule-based and judgment-intensive exercise. For the forensic professional it is a high-risk area, because the purchase price allocation controls how acquisition costs move through future earnings. Systematic testing of recognition decisions, valuation inputs, reserve behavior, and consistency across internal forecasts is essential for evaluating the reliability of acquisition accounting.

**Related Topics**

- Consideration transferred and contingent consideration accounting
- Non-controlling interest measurement and full versus partial goodwill
- Goodwill impairment testing and reporting unit identification
- Bargain purchases and reassessment procedures
- Step acquisitions and remeasurement of previously held interests
- Reverse acquisitions and acquirer identification
- Valuation techniques for intangible assets (MPEEM, relief-from-royalty, with-and-without)
- Deferred tax accounting in business combinations
- Share-based payment replacement awards
- Business combinations under common control
- Earnings management through acquisition accounting
- SEC enforcement actions related to purchase accounting and acquisition reserves