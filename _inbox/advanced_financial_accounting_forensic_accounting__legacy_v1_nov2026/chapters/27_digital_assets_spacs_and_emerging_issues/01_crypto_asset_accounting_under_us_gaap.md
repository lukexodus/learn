## Crypto Asset Accounting under US GAAP


This reference covers the recognition, measurement, presentation, disclosure, tax, control, and forensic dimensions of holding and transacting in crypto assets under US GAAP. The central standard is ASC 350-60, *Intangibles—Goodwill and Other—Crypto Assets*, created by ASU 2023-08. Several adjacent areas remain unsettled or are under active FASB standard-setting: stablecoins, wrapped tokens, lending, staking, and derecognition. Paragraph-level citations and effective dates should be verified against the current Codification before use on an engagement.

### 1. Background and Framework Evolution

#### 1.1 Why the Old Model Failed

Before ASU 2023-08, US GAAP had no crypto-specific guidance. Entities generally classified crypto assets as **indefinite-lived intangible assets** under ASC 350-30. That produced an asymmetric, impairment-only model:

- Initial measurement at cost.
- Impairment recognized when fair value fell below carrying amount, in practice often measured against the lowest observable price during the period.
- No write-up for recoveries; gains were recognized only on sale.
- Balance sheet amounts diverged from economic value, and reported income was volatile and path-dependent.

#### 1.2 Timeline of Key Developments

| Date | Development |
| --- | --- |
| 2014 | IRS Notice 2014-21 treats virtual currency as property for federal tax purposes (drives book-tax differences). |
| March 2022 | SEC SAB 121 requires certain entities safeguarding crypto assets for others to recognize a liability and a corresponding asset. |
| December 13, 2023 | FASB issues ASU 2023-08, creating Subtopic 350-60. |
| Fiscal years beginning after December 15, 2024 | ASU 2023-08 effective for all entities, with early adoption permitted. |
| January 2025 | SEC SAB 122 rescinds SAB 121; safeguarding obligations are evaluated as loss contingencies. |
| July 2025 | GENIUS Act enacted, creating a US federal framework for payment stablecoins. |
| 2026 | FASB projects on crypto transfers and on cash-equivalent classification of certain digital assets (see Section 12). |

#### 1.3 Old Model Versus ASC 350-60

| Attribute | Pre-ASU 2023-08 (ASC 350-30) | ASC 350-60 |
| --- | --- | --- |
| Measurement | Cost less impairment | Fair value (ASC 820) at each reporting date |
| Gains on appreciation | Deferred until sale | Recognized in net income each period |
| Reversal of losses | Prohibited | Not applicable; remeasured both directions |
| Presentation | Within other intangibles | Separate line item from intangibles not at fair value |
| Disclosures | Limited | Holdings, cost basis, restrictions, roll-forward, gains and losses |

**Key Points**

- ASC 350-60 is a scope-driven standard. An asset outside its scope does not default to fair value.
- Fair value changes run through net income, not other comprehensive income.
- The standard addresses measurement, presentation, and disclosure. It does not address every recognition, derecognition, revenue, or custody question.

---

### 2. Scope of ASC 350-60

#### 2.1 The Six Scope Criteria

A crypto asset is within ASC 350-60 only if it meets **all** of the following:

| # | Criterion | Practical meaning |
| --- | --- | --- |
| 1 | Meets the Codification Master Glossary definition of an intangible asset (nonfinancial, no physical substance) | Excludes cash, financial instruments, and tangible assets |
| 2 | Does **not** provide the holder with enforceable rights to or claims on underlying goods, services, or other assets | Excludes redeemable stablecoins, tokenized securities, and asset-backed tokens |
| 3 | Created or resides on a distributed ledger based on blockchain or similar technology | Excludes purely centralized database tokens |
| 4 | Secured through cryptography | Typically public-key cryptography controlling transfer |
| 5 | Fungible | Excludes NFTs (unique) |
| 6 | Not created or issued by the reporting entity or its related parties | Excludes the entity's own tokens and related-party issuances |

```mermaid
flowchart TD
    A["Digital asset held by the reporting entity"] --> B{"Meets Master Glossary definition of an intangible asset?"}
    B -- No --> N1["Apply other GAAP: cash, financial instrument, inventory, derivative"]
    B -- Yes --> C{"Enforceable rights to or claims on underlying goods, services, or other assets?"}
    C -- Yes --> N2["Outside 350-60: e.g. redeemable stablecoin, tokenized security, asset-backed token"]
    C -- No --> D{"Created on or resides on a blockchain or similar DLT?"}
    D -- No --> N3["Outside 350-60"]
    D -- Yes --> E{"Secured through cryptography?"}
    E -- No --> N3
    E -- Yes --> F{"Fungible?"}
    F -- No --> N4["Outside 350-60: e.g. NFTs, apply ASC 350-30 or ASC 330 based on purpose"]
    F -- Yes --> G{"Created or issued by the reporting entity or its related parties?"}
    G -- Yes --> N5["Outside 350-60: issuer accounting under ASC 606, 480, 815 as applicable"]
    G -- No --> H["In scope: fair value each reporting date, changes in net income"]
```

#### 2.2 Classification of Common Digital Assets

| Asset | Typical conclusion | Notes |
| --- | --- | --- |
| Bitcoin, Ether, similar native tokens held by non-issuers | In scope | Standard case |
| Fiat-backed stablecoin with an enforceable redemption right | Outside scope (criterion 2) | Holder accounting is unsettled; see Section 7 |
| Algorithmic or non-redeemable stablecoin | Potentially in scope [Inference] | Depends on whether any enforceable claim exists |
| NFTs | Outside scope (not fungible) | Generally ASC 350-30; inventory (ASC 330) for dealers |
| Tokenized securities and tokenized deposits | Outside scope | Account under the underlying instrument's guidance |
| Tokens issued by the reporting entity or related parties | Outside scope (criterion 6) | Issuer accounting applies |
| Wrapped, receipt, and liquidity-provider tokens | Currently unclear; scope expansion tentatively decided for some | See Section 12 |
| Shares of a spot crypto ETF or trust | Outside scope; equity security (ASC 321) or investment | Fund-level accounting differs (see Section 8) |
| Crypto held by investment companies or broker-dealers | Specialized industry guidance applies (ASC 946, ASC 940) | Confirm specialized-guidance carve-outs |

**Key Points**

- Evaluate each token individually. Two tokens on the same blockchain can have different scope conclusions.
- Document the scope analysis, including legal review of any redemption or claim rights, as audit evidence.

---

### 3. Recognition and Measurement

#### 3.1 Recognition and Control

ASC 350-60 does not prescribe a separate recognition model. An entity recognizes a crypto asset when it controls the asset: it can direct its use and obtain substantially all of its remaining benefits. The analysis turns on facts such as:

- Who holds the private keys or signing authority?
- Do contractual terms with a custodian leave the entity with ownership of specific assets, or only an unsecured claim against the custodian?
- Is the asset commingled in an omnibus account, and what does the legal agreement say about bankruptcy remoteness?

An unsecured claim against a custodian that holds the keys may be a receivable rather than a crypto asset. This distinction became central after several platform failures in which customers were treated as unsecured creditors.

#### 3.2 Initial Measurement by Source

ASU 2023-08 focuses on subsequent measurement. Initial measurement follows other applicable GAAP, so the source of the asset matters.

| Source | Initial measurement approach |
| --- | --- |
| Purchase for cash | Transaction price (cost). Treatment of fees varies (see note below). |
| Receipt as consideration for goods or services | Noncash consideration at fair value at contract inception (ASC 606) |
| Mining | Noncash consideration for validation services, at fair value (policy-dependent date) |
| Staking rewards | Policy-dependent; see Section 5 |
| Crypto-for-crypto exchange | Nonmonetary exchange; asset received measured at fair value, asset given up derecognized |
| Airdrops and hard fork distributions | Recognized when control is obtained; measured at fair value [Inference: classification as other income is common, and practice varies] |

**Transaction fees on purchase.** Because fair value under ASC 820 excludes transaction costs, an entity that capitalizes purchase fees typically records a corresponding loss at the first remeasurement. An entity that expenses them records the loss immediately. The cumulative net income effect is the same, so the entity should set a policy and apply it consistently.

#### 3.3 Subsequent Measurement and ASC 820

At each reporting date (including interim dates), measure every in-scope crypto asset at fair value and recognize the change in net income.

$$CA_t=\sum_{i} q_{i,t}\,P_{i,t}$$

where $q_{i,t}$ is the number of units of asset $i$ held and $P_{i,t}$ is its fair value per unit at the reporting date.

Net income effect for the period, combining realized and unrealized components:

$$G_t = CA_t - CA_{t-1} + D_t - A_t$$

where $D_t$ is proceeds (fair value) of units disposed and $A_t$ is the cost or fair value of units added during the period.

**ASC 820 application points**

- **Unit of account:** the individual unit (for example, one BTC). ASC 820 prohibits blockage factors for Level 1 inputs, so large holdings are not discounted for size.
- **Principal market:** the market with the greatest volume and activity that the entity can access, or, absent a principal market, the most advantageous market. For assets traded on many venues, entities must determine and document which venue qualifies and whether the entity has access.
- **Level 1 versus Level 2:** a price from the principal market for an identical asset is a Level 1 input. A composite index price built from many venues may not meet Level 1 criteria [Inference: conclusions vary by pricing source and market structure]. Thinly traded tokens often require Level 2 or Level 3 inputs.
- **Reporting-date cutoff:** crypto markets trade continuously. Policy must specify the cutoff timestamp and time zone (for example, 23:59:59 UTC) and apply it consistently, including at interim dates.
- **Transaction costs:** excluded from fair value.
- **Forks and splits:** each resulting asset is evaluated separately for control, scope, and fair value.
- **Subsequent events:** price movements after the reporting date are generally nonrecognized subsequent events (ASC 855), but significant moves may warrant disclosure.

#### 3.4 Derecognition and Cost Basis

On sale, exchange, or payment of an obligation, derecognize the asset at its carrying amount (the most recent fair value). A cost-basis method is needed for tax and for required disclosures. Common methods:

| Method | Description |
| --- | --- |
| FIFO | First units acquired are first disposed |
| Specific identification | Entity identifies the exact lots disposed |
| HIFO | Highest cost lots disposed first (a form of specific identification) |
| Average cost | Weighted average per asset (availability for tax varies) |

The entity must disclose the cost-basis method used.

#### 3.5 Worked Example: Purchase, Remeasurement, Sale

Facts: A company buys 10 BTC on 2 January Year 1 at $60,000 per BTC. Year-end prices: $65,000 (Year 1) and $58,000 (Year 2). On 30 June Year 2 it sells 4 BTC at $70,000. Transaction fees are ignored.



```
Year 1
2 Jan   Dr Crypto assets (BTC)              600,000
          Cr Cash                                    600,000

31 Dec  Dr Crypto assets (BTC)               50,000     (10 x 65,000 = 650,000 less 600,000)
          Cr Gain on crypto assets                    50,000

Year 2
30 Jun  Remeasure the 4 BTC being sold to 70,000 each
        Dr Crypto assets (BTC)               20,000     (4 x 70,000 = 280,000 less 260,000)
          Cr Gain on crypto assets                    20,000
        Dr Cash                             280,000
          Cr Crypto assets (BTC)                     280,000

31 Dec  Remeasure remaining 6 BTC to 58,000: 348,000 versus 390,000 carrying
        Dr Loss on crypto assets             42,000
          Cr Crypto assets (BTC)                      42,000
```

**Output (net income effect, USD)**

| Item | Year 1 | Year 2 |
| --- | --- | --- |
| Gain on disposal (remeasured at sale) | 0 | 20,000 |
| Unrealized remeasurement gain (loss) on holdings | 50,000 | (42,000) |
| **Net income effect before tax** | **50,000** | **(22,000)** |

Check: starting from $600,000, the entity ends Year 2 with $280,000 cash and $348,000 of BTC ($628,000), a cumulative gain of $28,000, which equals 50,000 − 22,000. Applying the formula to Year 2: $G_2 = 348{,}000 - 650{,}000 + 280{,}000 - 0 = -22{,}000$.

**Cost-basis view for disclosure and tax.** Under specific identification of the $60,000 lots, the tax-basis gain on the sale is $4\times(70{,}000-60{,}000)=\$40{,}000$. This differs from the $20,000 book gain recognized in Year 2, because $20,000 of the appreciation was already recognized in Year 1. [Verify exact disclosure requirements for the realized and unrealized split and the baseline against which it is computed, including whether the beginning carrying amount or acquisition cost is used.]

**Comparison with the former impairment-only model.** Assume the lowest intra-period price in Year 2 was $55,000.

| Metric | Impairment-only model | Fair value model (ASC 350-60) |
| --- | --- | --- |
| Year 1 carrying amount | $600,000 | $650,000 |
| Year 1 net income effect | $0 | $50,000 |
| Year 2: gain on 4 BTC sold | $40,000 (280,000 − 240,000) | $20,000 |
| Year 2: impairment or remeasurement on 6 BTC held | ($30,000) (6 × (60,000 − 55,000)) | ($42,000) |
| Year 2 net income effect | $10,000 | ($22,000) |
| Year 2 carrying amount | $330,000 | $348,000 |

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 320" width="640" height="320" font-family="Arial, sans-serif" font-size="12">
<title>Year-End Carrying Amount: Impairment-Only Model vs Fair Value Model (svg_diagram)</title>
<rect width="640" height="320" fill="#ffffff" />
<text x="320" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Year-End Carrying Amount, USD thousands (svg_diagram)</text>
<line x1="60" y1="250" x2="600" y2="250" stroke="#333333" />
<line x1="60" y1="50" x2="60" y2="250" stroke="#333333" />
<text x="54" y="254" text-anchor="end" fill="#111111">0</text>
<text x="54" y="54" text-anchor="end" fill="#111111">700</text>
<rect x="120" y="78.6" width="60" height="171.4" fill="#9aa5b1" />
<rect x="190" y="64.3" width="60" height="185.7" fill="#2f6fb0" />
<rect x="360" y="155.7" width="60" height="94.3" fill="#9aa5b1" />
<rect x="430" y="150.6" width="60" height="99.4" fill="#2f6fb0" />
<text x="150" y="72" text-anchor="middle" fill="#111111">600</text>
<text x="220" y="58" text-anchor="middle" fill="#111111">650</text>
<text x="390" y="149" text-anchor="middle" fill="#111111">330</text>
<text x="460" y="144" text-anchor="middle" fill="#111111">348</text>
<text x="185" y="270" text-anchor="middle" fill="#111111">Year 1</text>
<text x="425" y="270" text-anchor="middle" fill="#111111">Year 2</text>
<rect x="180" y="288" width="14" height="14" fill="#9aa5b1" />
<text x="200" y="300" fill="#111111">Cost less impairment (former model)</text>
<rect x="400" y="288" width="14" height="14" fill="#2f6fb0" />
<text x="420" y="300" fill="#111111">Fair value (ASC 350-60)</text>
</svg>

#### 3.6 Transition

ASU 2023-08 requires a **cumulative-effect adjustment** to the opening balance of retained earnings as of the beginning of the annual reporting period in which the entity adopts (including when adopting in an interim period; early adoption in an interim period is treated as of the beginning of that fiscal year).

**Example (USD)**: An entity adopts on 1 January Year 3. Under the former model, the 6 BTC are carried at $330,000, and fair value is $348,000. Tax basis is $360,000. Assume a 21% rate and no valuation allowance.

- Pre-tax adjustment = 348,000 − 330,000 = 18,000
- Deductible temporary difference falls from 30,000 (360,000 − 330,000) to 12,000 (360,000 − 348,000), so the deferred tax asset declines from 6,300 to 2,520, a decrease of 3,780



```
Dr Crypto assets                       18,000
  Cr Deferred tax asset                          3,780
  Cr Retained earnings (opening)                14,220
```

---

### 4. Presentation and Disclosure

#### 4.1 Financial Statement Presentation

- **Balance sheet:** present crypto assets measured at fair value separately from other intangible assets that are not measured at fair value. Current versus non-current classification follows ASC 210 principles (expected realization within one year). Practice varies depending on intent and liquidity [Inference].
- **Income statement:** recognize fair value changes in net income, presented separately from changes in the carrying amount of other intangibles. The standard does not mandate operating versus non-operating classification. The business model (for example, treasury holding versus trading versus mining) informs the choice, and the policy should be disclosed.
- **Cash flows (ASC 230):** cash receipts from sale of crypto assets received as noncash consideration and converted nearly immediately into cash are operating cash flows. Other purchases and sales are generally classified by the nature of the activity (commonly investing for holdings held as an investment). [Verify current paragraph text.] Noncash receipts of crypto as consideration are disclosed as noncash activity.

#### 4.2 Required Disclosures (Summary)

| Disclosure | Frequency | Content |
| --- | --- | --- |
| Significant holdings | Annual and interim | For each significant holding: name, units, cost basis, and fair value. Non-significant holdings in aggregate. |
| Restrictions | Annual and interim | Fair value of holdings subject to contractual sale restrictions, plus the nature and remaining duration |
| Cost-basis method | Annual and interim | FIFO, specific identification, or other |
| Roll-forward | Annual | Opening balance, additions, dispositions, net gains and losses, closing balance |
| Gains and losses | Annual and interim | Amounts for assets held at period end versus assets disposed of, and the income statement line items affected |
| Fair value disclosures | Per ASC 820 | Hierarchy level and valuation technique |
| Policies | Per ASC 235 | Principal market, pricing sources, cutoff time, scope conclusions |

Significance is a matter of judgment; the ASU does not set a bright-line threshold. [Inference: some preparers use 5% of total crypto holdings as a practical screen.]

**Example: illustrative roll-forward (Year 2, USD)**

| Line | Amount |
| --- | --- |
| Opening balance | 650,000 |
| Additions | 0 |
| Dispositions (at fair value on disposal date) | (280,000) |
| Net gains: realized on disposed assets | 20,000 |
| Net losses: unrealized on assets held | (42,000) |
| **Closing balance** | **348,000** |

**Example: illustrative holdings table (closing)**

| Asset | Units | Cost basis | Fair value |
| --- | --- | --- | --- |
| BTC | 6 | $360,000 | $348,000 |

---

### 5. Operating Activities: Payments, Mining, and Staking

#### 5.1 Accepting Crypto as Payment

Under ASC 606, crypto received as noncash consideration is measured at fair value at **contract inception**. Subsequent price changes between inception and receipt, if due to the form of the consideration, are not revenue; they are recognized under ASC 350-60 in net income.

**Example (USD):** A company sells goods for 0.01 BTC when 1 BTC = $60,000 at contract inception. When the BTC is received, 1 BTC = $62,000.



```
Dr Crypto assets (BTC)                620
  Cr Revenue                                  600   (0.01 x 60,000 at inception)
  Cr Gain on crypto assets                     20   (0.01 x 2,000 change)
```

Paying vendors in crypto is a disposal. Derecognize the asset at its carrying amount (remeasured to date), and recognize the difference against the payable settled in net income.

#### 5.2 Mining

A miner provides hash-computation services to a mining pool operator or the network. The pool operator is typically the customer, and the contract is commonly a daily arrangement. The miner receives noncash consideration (the cryptocurrency reward) measured at fair value under ASC 606.

**Key issues**

- **Measurement date:** many miners measure revenue at fair value on the day the reward is earned. Practice varies, so policy should be disclosed [Inference].
- **Pool payout methods** (such as FPPS, PPS, PPLNS) affect variability, timing, and the constraint analysis.
- **Transaction fee revenue** is included in the reward and recognized with it.
- **Mining equipment** (ASIC miners) is PP&E under ASC 360, depreciated over a short useful life, with impairment tests triggered by events such as protocol reward halvings, difficulty increases, and price declines.
- **Hosting arrangements** with dedicated equipment may contain an embedded lease (ASC 842).
- **Power purchase agreements** may include derivatives or qualify for the normal purchases and normal sales scope exception (ASC 815).
- **Rewards held after receipt** are remeasured under ASC 350-60.

**Example (USD):** A pool pays a miner 0.5 BTC for a 24-hour period; fair value at receipt is $60,000 per BTC. Daily electricity is $12,000, hosting $3,000, and depreciation $5,000.



```
Dr Crypto assets (BTC)                30,000   (0.5 x 60,000)
  Cr Mining revenue                            30,000
Dr Cost of revenue (power, hosting)   15,000
Dr Depreciation expense                5,000
  Cr Cash / payables / accumulated depreciation  20,000
```

Operating margin on the day = 30,000 − 12,000 − 3,000 − 5,000 = $10,000. Cash cost per BTC mined = 15,000 ÷ 0.5 = $30,000.

#### 5.3 Staking and Validator Operations

Entities that stake their own crypto in proof-of-stake networks, or operate validators, earn rewards. Accounting practice is diverse:

| View | Basis | Considerations |
| --- | --- | --- |
| Revenue from validation services | ASC 606, with the network as customer | Supported where the entity performs an activity-based service |
| Other income or gains | Non-customer earnings, measured at fair value on receipt | Common where the entity only locks its own assets |
| Fees from staking on behalf of others | ASC 606, principal-versus-agent | Fee recognized net or gross depending on control of the rewards |

Other staking issues:

- **Lock-up and unbonding periods** create restricted holdings requiring disclosure, and may raise liquidity and fair value questions.
- **Slashing risk** (penalties for validator misbehavior) is evaluated as a loss contingency (ASC 450).
- **Liquid staking tokens** (for example, a receipt token for staked ETH) are in a scope gap addressed by pending FASB deliberations (Section 12).

**Key Points**

- Choose a policy for staking rewards, document the basis, apply it consistently, and disclose it.
- Do not assume revenue (ASC 606) versus other income produces the same earnings or non-GAAP implications.

---

### 6. Custody, Safeguarding, and Lending

#### 6.1 Custodial Arrangements and SAB 122

SAB 121 required on-balance-sheet liability and asset recognition for platform operators safeguarding crypto assets for users. SAB 122, issued in January 2025, rescinded it. Entities now evaluate whether to recognize a liability for the risk of loss under existing loss-contingency guidance (ASC 450-20), and disclose the nature and amount of crypto assets held for others, the custody arrangements, and the risks of loss.

**Key judgments**

- Whether the entity controls the assets or merely provides administrative services.
- Whether the custodian can rehypothecate or pledge client assets, and whether that activity is disclosed to customers.
- Whether customer assets are bankruptcy-remote from the custodian.
- Whether the custodian has insurance, and whether coverage actually covers the risks (hacks, insider theft, key loss).

#### 6.2 Crypto Lending, Borrowing, and Rehypothecation

ASC 860 governs transfers of **financial assets**. A crypto asset in ASC 350-60 scope is an intangible, not a financial asset, so ASC 860 derecognition does not apply directly. Practice for lenders and borrowers has been diverse:

- Lender: continue to recognize the crypto asset (lent asset remains owned) or derecognize it and record a receivable for the right to return, with potential embedded derivatives [Inference].
- Borrower: record the borrowed crypto and an obligation measured at fair value, potentially with remeasurement through net income.
- Both parties: assess counterparty credit risk, collateral, and concentration disclosures.

FASB is deliberating derecognition for crypto transfers, including lending (Section 12).

---

### 7. Stablecoins, Wrapped Tokens, NFTs, and Issuer Accounting

#### 7.1 Stablecoins (Holder Perspective)

A fiat-backed stablecoin that gives the holder an enforceable right to redeem fails scope criterion 2. Its accounting then depends on its characteristics. Possible approaches include treating it as a financial instrument, a cash equivalent (subject to the existing definition of short-term, highly liquid investments readily convertible to known amounts of cash, with insignificant risk of changes in value), or another asset [Inference: practice has been diverse]. The August 2026 FASB proposal in Section 12 addresses this.

**Evaluate**

- Is the redemption right enforceable against the issuer (not only through a secondary market)?
- Is redemption available on demand, at par, and without significant fees or minimums?
- Are the reserves segregated and invested in highly liquid, low-risk assets, and is the structure compliant with applicable law (including the GENIUS Act framework for permitted payment stablecoin issuers)?
- Does the holder access the issuer directly, or only through intermediaries or exchanges?

#### 7.2 NFTs and Other Out-of-Scope Assets

- **NFTs** are generally indefinite-lived intangibles (ASC 350-30, cost less impairment, no write-ups), unless held as inventory for sale in the ordinary course (ASC 330, lower of cost and net realizable value).
- **Tokenized securities and real-world assets** follow the guidance for the underlying instrument (ASC 320, 321, 825, or other), based on the rights conveyed.
- **Tokens the entity issues** are excluded from ASC 350-60 by criterion 6. Issuer accounting depends on rights granted to token holders:
  - Utility tokens sold in exchange for a promise to deliver goods or services: contract liability under ASC 606, with revenue when delivered.
  - Simple agreements for future tokens (SAFTs): analysis under ASC 480, 815, and 470 depending on terms.
  - Tokens retained by the issuer: generally nil cost basis, with no asset recognition [Inference: practice varies].
  - Payment stablecoin issuers: a liability for tokens outstanding, with reserve assets presented per their nature.

---

### 8. Related Guidance: Derivatives, Funds, Compensation, and Tax

#### 8.1 Derivatives and Funds

- **Crypto futures, forwards, options, and swaps** are evaluated under ASC 815. A contract on a crypto underlying that is readily convertible to cash may meet the net settlement characteristic [Inference: depends on market depth and contract terms].
- **Embedded derivatives:** contracts denominated or indexed to crypto prices require evaluation (crypto is not a currency under ASC 830).
- **Spot crypto ETFs and trusts:** the investor in shares applies ASC 321 (equity securities) if fair value is readily determinable. The fund or trust itself may be an investment company (ASC 946) measuring holdings at fair value.
- **Crypto-denominated convertible debt:** analyze ASC 470-20 and ASC 815-40 (settlement features).

#### 8.2 Income Taxes (ASC 740)

Crypto is property for US federal tax purposes. Tax is generally recognized on disposal, whereas book fair value changes are recognized in net income each period. This creates temporary differences.

$$DT=\tau\,(CA-TB)$$

A positive result is a deferred tax liability. A negative result is a deferred tax asset subject to valuation allowance assessment, including the **capital loss** character of the loss.

**Example (USD, 21% rate, using the facts in Section 3.5)**

| Date | Book carrying amount | Tax basis | Temporary difference | Deferred tax |
| --- | --- | --- | --- | --- |
| End of Year 1 | 650,000 | 600,000 | 50,000 taxable | DTL 10,500 |
| End of Year 2 | 348,000 | 360,000 | 12,000 deductible | DTA 2,520 |

Year 2 tax: current tax on the $40,000 realized tax gain is $8,400. Deferred tax benefit is 10,500 + 2,520 = $13,020. Total tax benefit = 8,400 − 13,020 = −$4,620, which equals 21% × ($22,000) pre-tax book loss. This ties out.

**Other tax considerations**

- Broker reporting (Form 1099-DA) and wallet-level basis tracking rules affect tax lot practices [verify current effective dates and safe harbors].
- The Corporate Alternative Minimum Tax can bring book fair value gains into adjusted financial statement income for large corporations [verify current guidance and relief].
- State tax treatment may vary.

#### 8.3 Other Areas

- **Concentration risk (ASC 275)** and **going concern (ASC 205-40)** for entities with significant crypto exposure.
- **Non-GAAP measures** that exclude crypto gains and losses should reconcile to GAAP and avoid asymmetry (excluding losses but retaining gains).
- **Crypto-denominated compensation** requires analysis under ASC 710 or ASC 718 depending on terms.

---

### 9. IFRS Comparison

| Topic | US GAAP (ASC 350-60) | IFRS |
| --- | --- | --- |
| Holder, long-term | Fair value through net income (in-scope assets) | IAS 38: cost less impairment, or revaluation model if an active market exists |
| Revaluation gains | Net income | Other comprehensive income (revaluation surplus), with limited reversal of impairment |
| Broker-traders | Specialized guidance (ASC 940) | IAS 2: fair value less costs to sell |
| Source of guidance | Dedicated subtopic | 2019 IFRS Interpretations Committee agenda decision applying IAS 2 and IAS 38 |

[Verify whether the IASB has since issued or proposed further crypto guidance.]

---

### 10. Internal Controls and Audit

#### 10.1 Assertions and Procedures

| Assertion | Risk | Typical control or audit procedure |
| --- | --- | --- |
| Existence | Assets not controlled or not held | On-chain balance at a specific block height; signed message from the address; test transfer; custodian confirmations or SOC reports |
| Rights and obligations | Assets pledged, lent, or held for others | Review custody, lending, and collateral agreements; legal opinions on ownership |
| Completeness | Unrecorded wallets, forks, airdrops, rewards | Wallet inventory and key ceremony records; extended public key (xpub) derivation; review of exchange and DeFi accounts |
| Valuation | Wrong price source, cutoff, or principal market | Independent re-pricing; test principal market determination; compare to alternative sources |
| Cut-off | Timestamps in wrong time zone or block confirmation delays | Match block timestamps to policy cutoff |
| Presentation and disclosure | Misclassification, incomplete roll-forward | Reconcile roll-forward to the ledger; check disclosure completeness |

#### 10.2 Key Control Domains

- **Key management:** multi-signature schemes, hardware security modules, segregation of duties between initiators and approvers, key backup and recovery, personnel off-boarding.
- **Wallet and subledger reconciliation:** automated on-chain data pulls reconciled to the general ledger, by asset and by wallet.
- **Third-party reliance:** custodians, exchanges, and pricing vendors; SOC 1 and SOC 2 reports; complementary user entity controls.
- **Change management and access controls** for nodes, wallets, and APIs.
- **Policy governance:** principal market selection, pricing source hierarchy, staking, lending, and counterparty limits approved by the board or committee.

---

### 11. Forensic Accounting Applications

#### 11.1 Establishing Existence and Ownership

Blockchain data is public, but ownership is not self-evident. Typical steps:

1. Obtain the list of addresses the entity claims to control, including derivation paths and extended public keys for hierarchical wallets.
2. Verify control through a **cryptographic signed message** from each address, or a small test transfer (a "Satoshi test"), witnessed by the examiner.
3. Snapshot balances at a stated block height and timestamp, and reconcile to the ledger.
4. Confirm third-party balances directly with custodians and exchanges. API read-only balances alone are insufficient.
5. Identify encumbrances: pledges, loans, staking lock-ups, and rehypothecation.

**Reconciliation framework:** For each asset,

$$\text{Ledger Units}=\text{On-chain Wallet Units}+\text{Custodian and Exchange Units}\pm\text{Reconciling Items}$$

Reconciling items include in-transit transfers, pending confirmations, unrecorded network fees, and unrecorded forks, airdrops, or rewards.

#### 11.2 Tracing Funds

| Technique | Purpose | Limitations |
| --- | --- | --- |
| Address clustering (for example, common-input ownership heuristic in UTXO chains) | Group addresses likely controlled by one entity | Probabilistic; CoinJoin and shared custody can break heuristics |
| Change address identification | Follow remaining balance after payments | Heuristics can be wrong |
| Exchange deposit address attribution | Link flows to regulated venues, enabling subpoena or KYC requests | Requires vendor labels or legal process |
| Commingled fund tracing methods (FIFO, LIFO, pro-rata, lowest intermediate balance) | Assign tainted funds to downstream transfers | Method choice affects results; courts differ |
| Cross-chain and bridge tracing | Follow chain-hopping | Bridge liquidity pools obscure one-to-one flows |
| Mixer and privacy tool analysis | Detect obfuscation | May be impossible to resolve with certainty |

Blockchain analytics outputs are leads that require corroboration with off-chain records (bank statements, KYC files, emails, device forensics). Express attribution confidence explicitly.

#### 11.3 Valuation Red Flags and Tests

- **Thin liquidity:** compute days to liquidate.

$$\text{Days to Liquidate}=\frac{\text{Units Held}}{\text{Participation Rate}\times\text{Average Daily Volume}}$$

*Example:* 5,000,000 tokens held, average daily volume 200,000 tokens, participation rate 10%. Days = 5,000,000 ÷ (0.10 × 200,000) = 250 days. A quoted Level 1 price for a holding that would take about 250 days to sell at a modest participation rate warrants scrutiny of whether the price reflects a real, accessible market. (Blockage factors are prohibited for Level 1, but the question here is whether the price is Level 1 at all.)

- **Self-referential value:** assets whose price is driven by tokens the entity or related parties created, or by thin trading among affiliates.
- **Price source shopping:** selecting the highest of several venues or an index inconsistent with the stated policy.
- **Cutoff games:** using a timestamp near a price spike.
- **Wash trading:** self-trades inflating volume and price; compare reported exchange volume to on-chain flows and order-book depth.

#### 11.4 Mining Revenue Analytic

Expected mining output provides a reasonableness test:

$$\text{Expected BTC per Day}\approx\frac{\text{Miner Hashrate}}{\text{Network Hashrate}}\times\text{Blocks per Day}\times(\text{Subsidy}+\text{Average Fees per Block})\times\text{Uptime}$$

*Illustrative example:* Miner 5 EH/s; network 700 EH/s; 144 blocks per day; subsidy 3.125 BTC; average fees 0.2 BTC per block; uptime 100%.

- Share = 5 ÷ 700 = 0.0071429
- Network daily rewards = 144 × 3.325 = 478.8 BTC
- Expected output ≈ 478.8 × 0.0071429 ≈ 3.42 BTC per day

Large unexplained excesses versus expected output (after adjusting for uptime, pool luck variance, and fee changes) suggest overstated revenue, undisclosed purchases booked as mining, or misreported hashrate. [Assumptions illustrative; subsidy and network values change over time.]

#### 11.5 Common Schemes and Red Flags

| Scheme | Description | Indicators and procedures |
| --- | --- | --- |
| Overstated holdings | Reporting crypto the entity does not control | Failure to provide signed messages; reliance on screenshots; unwillingness to move test amounts |
| Undisclosed encumbrance or rehypothecation | Pledged, lent, or reused assets reported as owned and unencumbered | Review custody and lending contracts; trace outflows to counterparties |
| Customer fund misuse and commingling | Platform treats client assets as its own | Compare on-chain wallets to customer liabilities; look for related-party borrowing and transfers to affiliated trading firms |
| Inflated illiquid or self-issued token values | Collateral or equity valued by affiliate-driven prices | Day-to-liquidate analysis; compare to independent prices; analyze counterparties |
| Round-tripping | Entity funds counterparties who buy its token or services | Trace funding sources of buyers; test for circular flows |
| Proof-of-reserves manipulation | Temporary borrowing to inflate a snapshot; attestations ignoring liabilities | Examine flows around snapshot dates; require a liabilities-side attestation |
| Mining fabrication | Inflated hashrate or mined output | Hashrate reconciliation; power consumption versus claimed output; pool statements |
| Misclassification of realized versus unrealized results | Misstated disclosures or non-GAAP adjustments | Re-perform roll-forward; reconcile to cost-basis records |
| Cut-off manipulation | Pricing at favorable timestamps | Test timestamp against policy; compare to alternate price sources |
| Hidden liabilities | Customer deposits or borrowings off-balance-sheet | Search for on-chain inflows without matching ledger liabilities |

Publicly reported failures (for example, Mt. Gox in 2014, QuadrigaCX in 2019, and the 2022 collapses of Terraform, Celsius, and FTX) illustrate recurring themes: weak key management, commingling, valuation of affiliate-issued tokens, and misleading reserve claims. Consult court records, regulatory filings, and examiner reports for specific facts.

#### 11.6 Digital Asset Treasury Companies

Public companies that hold crypto as a primary treasury strategy are often analyzed using net asset value metrics. Definitions vary across analysts:

$$\text{mNAV}=\frac{\text{Market Cap}+\text{Debt}+\text{Preferred}-\text{Cash}}{\text{Crypto Holdings at Fair Value}}$$

**Forensic and analytical points**

- Fair value accounting makes net income and equity volatile; unrealized gains inflate reported earnings in up markets.
- Financing patterns (at-the-market equity issuance, convertible notes, preferred stock) influence dilution and fixed charges.
- Non-GAAP metrics may exclude losses selectively.
- Verify holdings through on-chain and custodian evidence, not only public statements.

#### 11.7 Illustrative Code: FIFO Lot Tracking

The following Python sketch reproduces the worked example. Behavior is illustrative; production systems need rounding rules, fee handling, multi-asset support, and audit trails.

```python
from collections import deque
from decimal import Decimal as D

lots = deque()  # each lot: [quantity, unit_cost]

def buy(qty, price):
    lots.append([D(qty), D(price)])

def sell(qty, price):
    qty, proceeds, cost = D(qty), D(qty) * D(price), D(0)
    while qty > 0:
        lot = lots[0]
        take = min(qty, lot[0])
        cost += take * lot[1]
        lot[0] -= take
        qty -= take
        if lot[0] == 0:
            lots.popleft()
    return proceeds - cost  # cost-basis (tax-style) gain

buy(10, 60000)
print(sell(4, 70000))                      # 40000 (tax-basis gain)
print(sum(l[0] * l[1] for l in lots))      # 360000 (remaining cost basis)
fair_value = sum(l[0] for l in lots) * D(58000)
print(fair_value)                          # 348000 (book carrying amount at year-end)
```

---

### 12. Recent and Pending FASB Developments

The following items reflect information available through early November 2026 and should be re-verified, since they are exposure drafts or tentative decisions and could change before finalization.

- ASU 2023-08 created Subtopic 350-60 in December 2023, requiring in-scope crypto assets to be measured at fair value each period with changes in net income. ASC 350-60 requires fair value measurement of qualifying crypto assets each reporting period with changes recognized in net income. [breezing](https://breezing.io/blog/asc-350-60-crypto-accounting/)
- Fiat-backed stablecoins with an enforceable redemption right are generally outside the scope of Subtopic 350-60. Most fiat-backed stablecoins are excluded from the scope of the subtopic. [eco](https://eco.com/support/en/articles/15606765-fasb-and-stablecoin-holdings-the-gaap-treatment-corporate-treasuries-actually-need-to-apply)
- **Cash-equivalent proposal (August 2026).** On August 18, 2026, FASB issued a proposed ASU to Topic 230 on cash equivalents, with comments due by November 19, 2026. The proposal adds illustrative examples for evaluating whether certain digital assets, principally stablecoins, may be presented as cash equivalents. It would not change the definition of cash equivalents, and it adds disclosure requirements for every entity that presents assets as cash equivalents, whether or not it holds digital assets. Presentation as a cash equivalent would remain an accounting policy election. A secondary source characterizes the examples as turning on on-demand redemption, a direct claim on the issuer, and segregated liquid reserves. That source describes three tests: on-demand redemption, a direct issuer claim, and one-to-one segregated liquid reserves. [Unverified: confirm the criteria and illustrative examples in the exposure draft itself.] The same source reports that secondary-market liquidity alone is not sufficient. No effective date has been set. [fasb disclosures cash equivalents clarifications evaluation certain digital assets +3](https://dart.deloitte.com/USDART/home/news/all-news/2026/aug/fasb-disclosures-cash-equivalents-clarifications-evaluation-certain-digital-assets)
- **Transfers of crypto assets project.** FASB is addressing accounting for crypto asset transfers, including expanding the scope of Subtopic 350-60 and clarifying derecognition guidance. [iasplus](https://www.iasplus.com/en/meeting-types/iasb/2026/iasb-fasb-joint-june/crypto)
- **Wrapped and receipt tokens (April 2026 tentative decision).** At its April 15, 2026 meeting, the Board unanimously agreed to expand the scope of Subtopic 350-60 to cover crypto assets giving holders enforceable rights to receive another in-scope crypto asset, such as wrapped tokens. [cbiz](https://www.cbiz.com/insights/article/fasb-tentatively-decides-to-expand-digital-asset-guidance-including-stablecoin-cash-equivalent-examples)
- **Lending (August 2026 tentative decisions).** One secondary source reports that FASB's August 2026 tentative decisions keep lent crypto on the balance sheet and extend ASC 350-60 to wrapped tokens. [Unverified: rely on FASB's published tentative-decision summaries before applying.] [cryptacount](https://www.cryptacount.com/en/news/fasb-asc-350-60-crypto-derecognition-wrapped-tokens-lending-2026/)
- **AICPA practice aid.** On August 25, 2026, the AICPA released an updated practice aid on accounting for and auditing digital assets. [kryptos](https://kryptos.io/blog/are-stablecoins-cash-equivalents-fasb-proposal)

**Key Points**

- Until final standards issue, entities apply existing guidance and document policies for wrapped tokens, lent assets, staking receipts, and stablecoins.
- Tentative Board decisions are not authoritative GAAP.

---

**Conclusion**

ASC 350-60 replaced an impairment-only model with mandatory fair value measurement through net income for in-scope crypto assets, supported by separate presentation and expanded disclosures. Its scope is deliberately narrow: fungible, cryptographically secured, blockchain-based assets with no enforceable claims, and not issued by the reporting entity or related parties. Stablecoins, NFTs, tokenized instruments, self-issued tokens, and many DeFi constructs sit outside it, and standard-setting for several of those areas is still in progress. Revenue, mining, staking, custody, lending, tax, and derivatives questions require judgment under adjacent standards. For forensic work, the highest-value procedures are independent proof of control (signed messages and block-height snapshots), reconciliation of wallets and custodians to the ledger, scrutiny of price sources and market access for thinly traded assets, tracing of flows with explicit confidence levels, and analytic tests (such as mining output reasonableness) against operational data. All thresholds, effective dates, and pending-standard descriptions should be confirmed against current authoritative text.

**Related Topics**

- ASC 820 fair value measurement: principal market, hierarchy, and unit of account for digital assets
- ASC 606 noncash consideration and variable consideration for crypto payments
- Stablecoin issuer accounting and reserve assets under the GENIUS Act framework
- Wrapped tokens, liquid staking tokens, and DeFi liquidity pool accounting
- Crypto lending, collateralization, and rehypothecation derecognition
- SAB 122 and loss-contingency analysis for custodians
- Mining economics, ASC 360 impairment of ASIC equipment, and hosting-lease analysis
- Blockchain analytics, address clustering, and attribution in litigation
- Proof-of-reserves attestations and liabilities-side verification
- Corporate alternative minimum tax and crypto fair value gains
- Digital asset treasury company analysis and non-GAAP reporting
- Token issuer accounting: SAFTs, utility tokens, and foundation structures