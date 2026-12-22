## Crypto Asset Accounting under IFRS


IFRS Accounting Standards contain no crypto-specific standard. Holders and issuers apply existing standards: IAS 38 *Intangible Assets*, IAS 2 *Inventories*, IFRS 9 *Financial Instruments*, IFRS 15 *Revenue from Contracts with Customers*, IAS 36 *Impairment of Assets*, IFRS 13 *Fair Value Measurement*, IAS 12 *Income Taxes*, and others. They rely on the IFRS Interpretations Committee's 2019 agenda decision on holdings of cryptocurrencies. This reference covers classification, measurement models, revenue and operating activities, custody and lending, tokens with contractual rights, issuer accounting, tax, presentation, disclosure, comparison with US GAAP, and forensic risk. Paragraph references reflect standards as generally understood and should be verified against the current IFRS text for the reporting period.

For orientation, US GAAP now requires qualifying crypto assets (those that are fungible, cryptographically secured, blockchain-based, issued by third parties, and carrying no enforceable claim on other assets) to be measured at fair value through net income under ASC 350-60. IFRS has no equivalent, and the same bitcoin can produce different earnings under the two frameworks.

### 1. Framework and Authority

#### 1.1 The 2019 IFRIC Agenda Decision

The Interpretations Committee's June 2019 agenda decision on holdings of cryptocurrencies addressed a digital or virtual currency that has these features:

- It is recorded on a distributed ledger.
- It is secured by cryptography.
- It is not issued by a jurisdictional authority or other party.
- It does not give rise to a contract between the holder and another party.

The Committee concluded that:

| Question | Conclusion |
| --- | --- |
| Is it cash? | No. It is not used as a medium of exchange or as the basis for measuring transactions in financial statements in the way fiat currency is. |
| Is it a financial asset (IAS 32)? | No. It is not cash, not an equity instrument of another entity, and not a contractual right to receive cash or another financial asset. |
| Is it an intangible asset? | Generally yes. It is capable of being separated from the holder and sold or transferred individually, and it does not give the holder a right to receive a fixed or determinable amount of money. |
| What if held for sale in the ordinary course of business? | IAS 2 applies. |
| Otherwise? | IAS 38 applies. |

The decision also covered disclosures (IAS 38 paragraphs 118 to 128, IAS 2 paragraphs 36 to 39, IFRS 13 where fair value is used, IAS 1 judgments and estimates, and IAS 10 for material post-period price changes).

#### 1.2 Hierarchy for Unaddressed Issues (IAS 8)

Where no IFRS specifically applies (for example, staking rewards or airdrops), management develops an accounting policy under IAS 8 paragraphs 10 to 12. It refers to standards dealing with similar issues, then to the *Conceptual Framework*, and may consider other standard-setters' recent pronouncements to the extent they do not conflict. The policy should result in information that is relevant and reliable. It must be applied consistently and disclosed.

#### 1.3 Classification Decision Flow

```mermaid
flowchart TD
    A["Digital asset held"] --> B{"Contractual right to receive cash or another financial asset, or an equity or debt instrument of another entity?"}
    B -- Yes --> F1["Financial asset: IFRS 9 and IAS 32. Assess business model and SPPI. Consider IAS 7 cash equivalent test."]
    B -- No --> C{"Represents a right to a specific nonfinancial asset or service?"}
    C -- Yes --> F2["Apply standard for the underlying right after contract analysis: IAS 2, IAS 16, IAS 38, IFRS 15"]
    C -- No --> D{"Held for sale in the ordinary course of business?"}
    D -- Yes --> E{"Commodity broker-trader measuring at fair value less costs to sell?"}
    E -- Yes --> E1["IAS 2.3(b): fair value less costs to sell, changes in profit or loss"]
    E -- No --> E2["IAS 2: lower of cost and net realizable value"]
    D -- No --> G["IAS 38 intangible asset"]
    G --> H{"Active market exists and class uses revaluation model?"}
    H -- Yes --> H1["Revaluation model: increases to OCI, decreases to profit or loss after surplus, IAS 36 applies"]
    H -- No --> H2["Cost model: typically indefinite life, IAS 36 impairment testing, reversals allowed"]
```

**Key Points**

- Classification turns on the **rights attached to the token** and the **purpose for which it is held**, not on the name used in the market.
- Classification is a significant judgment requiring disclosure under IAS 1 and documentation for audit.

---

### 2. Token Types and Likely Standards

| Token or holding | Typical IFRS treatment | Notes |
| --- | --- | --- |
| Bitcoin, Ether, similar native tokens held for investment or treasury | IAS 38 (cost model, or revaluation model if an active market exists) | Typically indefinite useful life, so no amortization |
| Same assets held by a trader for sale in the ordinary course | IAS 2 (lower of cost and NRV; broker-traders may use fair value less costs to sell) | Requires evidence of ordinary-course sale business |
| Fiat-backed stablecoin with a contractual right to redeem for cash | Financial asset (IFRS 9); potentially cash equivalent (IAS 7) if criteria met | Classification depends on enforceable redemption terms and credit risk of the issuer |
| Stablecoin without a contractual redemption right | Generally IAS 38 [Inference] | Depends on terms and legal analysis |
| Tokenized equity, debt, or fund interest | IFRS 9, IAS 28, IFRS 10 or IFRS 11 as applicable | Follow the underlying instrument |
| Utility token giving rights to goods or services | Intangible asset or prepaid service depending on terms [Inference] | Analyze the contract; may be a right to services (prepayment) |
| Commodity-backed token (for example, redeemable for a physical commodity) | Depends on whether it is a contract to receive a commodity or a financial asset | Requires contract-specific judgment [Inference] |
| NFTs | IAS 38 or IAS 2 depending on purpose and rights | Not interchangeable, so unit-level cost tracking |
| Entity's own issued token | Issuer accounting (Section 9) | Not an asset of the issuer in the ordinary sense |
| Wrapped, receipt, or liquidity pool tokens | Depends on enforceable rights to the underlying | No IFRS-specific guidance; policy judgment |

---

### 3. IAS 38 Cost Model

#### 3.1 Recognition and Initial Measurement

An intangible asset is recognized when it is identifiable (separable or arising from contractual or legal rights), controlled by the entity, expected to generate future economic benefits, and measurable at cost (IAS 38.21). Control for crypto typically rests on ability to direct the asset, through private key control or enforceable custody terms, and to restrict others' access.

$$\text{Cost}=\text{Purchase Price}+\text{Directly Attributable Costs}$$

Unlike US GAAP's approach (where fair value excludes transaction costs), IFRS capitalizes **directly attributable** costs such as brokerage and exchange fees, subject to the cost definition in IAS 38.27. Costs not directly attributable, and general overhead, are expensed.

**Exchanges of assets.** A crypto-for-crypto swap is measured at the fair value of the asset given up, unless the fair value of the asset received is more clearly evident, or at the carrying amount of the asset given up if the exchange lacks commercial substance or fair value cannot be measured reliably (IAS 38.45 to 47). Most swaps have commercial substance because cash flows and risks change.

#### 3.2 Useful Life and Amortization

Most holders conclude crypto has an **indefinite useful life** (no foreseeable limit to the period of net cash inflows or benefits). Indefinite-life assets are not amortized (IAS 38.107). They are:

- tested for impairment annually and whenever there is an indication of impairment (IAS 36.10(a));
- reassessed each period to confirm that the indefinite-life conclusion still holds (IAS 38.109), with a change to a finite life treated as a change in estimate.

Evidence that could challenge an indefinite life includes protocol deprecation, planned token migrations, sunset schedules, or regulatory prohibition.

#### 3.3 Impairment (IAS 36)

$$\text{Recoverable Amount}=\max(\text{FVLCD},\ \text{Value in Use})$$



$$\text{FVLCD}=\text{Fair Value}-\text{Costs of Disposal}$$



$$\text{Impairment Loss}=\max(0,\ \text{Carrying Amount}-\text{Recoverable Amount})$$

**Practical points**

- For a standalone holding, value in use is rarely determinable because the asset generates no independent cash inflows. Recoverable amount is then fair value less costs of disposal, based on IFRS 13.
- If the asset does not generate largely independent cash inflows (for example, tokens used operationally within a business), test the cash-generating unit (IAS 36.66 onward).
- IFRS impairment compares carrying amount with recoverable amount **at the reporting date**. A price that fell and then recovered within the period does not itself create a loss. This differs from the former US practice of using the lowest price during the period.
- Interim reports follow IAS 34, with impairment tested at the interim date. [Inference: reversal at later dates is permitted for intangibles other than goodwill.]
- Impairment is recognized in profit or loss (or against the revaluation surplus first if the asset has been revalued, IAS 36.60 to 61).

**Reversal.** An impairment loss on an asset other than goodwill is reversed if the recoverable amount has increased, but only up to the carrying amount that would have existed had no impairment been recognized (IAS 36.114 to 117). Increases above cost are not recognized under the cost model.

**Example: impairment and reversal (USD)**

An entity holds 1,000,000 units of a token traded in an active market, carried at cost of $2.50 per unit ($2,500,000). At the reporting date the price is $2.00. Costs of disposal are 0.5% of proceeds. Value in use cannot be determined.

- FVLCD = 1,000,000 × 2.00 × (1 − 0.005) = $1,990,000
- Impairment = 2,500,000 − 1,990,000 = $510,000



```
Dr Impairment loss                510,000
  Cr Intangible assets - crypto               510,000
```

If the price later rises to $2.40, FVLCD = 1,000,000 × 2.40 × 0.995 = $2,388,000.

- Cap = carrying amount without impairment = $2,500,000
- Reversal = min(2,388,000, 2,500,000) − 1,990,000 = $398,000



```
Dr Intangible assets - crypto     398,000
  Cr Reversal of impairment loss              398,000
```

#### 3.4 Cost Formulas

IAS 38 does not specify how to determine the carrying amount of interchangeable units when a portion is sold. Under IAS 8 an entity selects a policy, commonly FIFO or weighted average, and may look to IAS 2 cost formulas by analogy [Inference]. The policy must be applied consistently to similar assets, and specific identification of individual units is difficult to justify for interchangeable units absent a clear basis.

$$\bar{c}=\frac{\sum q_i c_i}{\sum q_i}$$

**Example (USD)**

Lots: 2 BTC bought at $50,000 and 3 BTC at $60,000 (total cost $280,000; weighted average $56,000). The entity sells 2 BTC at $70,000 ($140,000 proceeds).

| Formula | Cost of units sold | Gain |
| --- | --- | --- |
| FIFO | 100,000 | 40,000 |
| Weighted average | 112,000 | 28,000 |

The choice changes recognized profit, which is why the policy is a disclosure and audit focus.

#### 3.5 Derecognition

An intangible asset is derecognized on disposal or when no future economic benefits are expected (IAS 38.112). Gain or loss equals net disposal proceeds less carrying amount, recognized in profit or loss, and **gains are not classified as revenue** (IAS 38.113). The date of disposal is determined by applying the IFRS 15 criteria for when the recipient obtains control (IAS 38.114). That criterion is the starting point for assessing lending and transfer arrangements.

---

### 4. IAS 38 Revaluation Model

#### 4.1 Conditions

The revaluation model is available only if fair value can be determined by reference to an **active market** (IAS 38.75). IAS 38.8 describes an active market as one where:

- the items traded are homogeneous,
- willing buyers and sellers can normally be found at any time, and
- prices are available to the public.

Additional requirements:

- **Class basis:** all assets in the same class must be revalued, unless there is no active market for a particular asset, in which case it is carried at cost less impairment (IAS 38.72 and 38.81). Class is a group of assets of similar nature and use.
- **Frequency:** revaluations must be frequent enough that the carrying amount does not differ materially from fair value at the reporting date (IAS 38.79).
- **Fair value:** determined under IFRS 13 (principal market, no blockage factors for Level 1, transaction costs excluded from fair value).
- **Loss of active market:** if the active market ceases, the carrying amount is the last revalued amount less subsequent impairment (IAS 38.82).
- **First-time adoption:** initial application of a revaluation policy is treated as a revaluation under the standard and not as a retrospective change under IAS 8 (IAS 8.17).

Major tokens (for example, Bitcoin and Ether) may satisfy the active market test depending on market structure, whereas thinly traded tokens often do not [Inference]. Entities should evidence the conclusion with volume and depth data.

#### 4.2 Accounting for Revaluation Changes

- A **revaluation increase** is recognized in other comprehensive income and accumulated in equity as revaluation surplus, except to the extent it reverses a revaluation decrease of the same asset previously recognized in profit or loss, in which case it is recognized in profit or loss up to that amount (IAS 38.85).
- A **revaluation decrease** is recognized in profit or loss, except that it is recognized in OCI to the extent of any credit balance in the revaluation surplus for the same asset (IAS 38.86).
- On derecognition, the revaluation surplus may be transferred directly to retained earnings. It is not reclassified through profit or loss (IAS 38.87).
- The unit of account for tracking surplus across fungible units is not specified. Tracking by crypto type is a practical approach, and the policy should be documented [Inference].

```mermaid
flowchart TD
    R["Revalue asset to fair value"] --> I{"Increase or decrease?"}
    I -- Increase --> I1{"Reverses an earlier profit or loss decrease on the same asset?"}
    I1 -- Yes --> I2["Profit or loss up to the earlier decrease, excess to OCI and revaluation surplus"]
    I1 -- No --> I3["OCI and revaluation surplus"]
    I -- Decrease --> D1{"Revaluation surplus exists for the same asset?"}
    D1 -- Yes --> D2["OCI to extent of surplus, excess to profit or loss"]
    D1 -- No --> D3["Profit or loss"]
```

#### 4.3 Impairment After Revaluation

Revalued crypto is still within IAS 36. When fair value is determined by an active market price, recoverable amount approximates fair value less costs of disposal, so impairment typically arises only to the extent of disposal costs [Inference].

---

### 5. IAS 2 Inventories

#### 5.1 When IAS 2 Applies

IAS 2 applies when crypto is held for sale in the ordinary course of business, is in the process of production for such sale, or is held in the form of materials to be consumed in production. Examples include exchanges or dealers that maintain crypto inventory to trade with customers. Whether a miner that routinely sells mined coins applies IAS 2 or IAS 38 is a judgment, and practice varies [Inference]. Evidence includes business model, sales frequency, internal policies, and how the entity describes its activities.

#### 5.2 Measurement

- **General:** lower of cost and net realizable value (IAS 2.9), applied item by item or to groups of similar items. Cost formulas for interchangeable items are FIFO or weighted average (IAS 2.25).
- **Write-downs** are recognized in cost of sales in the period, and a reversal is recognized up to the original write-down when NRV recovers (IAS 2.33 to 34). Gains above cost are not recognized.
- **Commodity broker-traders** that measure inventories at fair value less costs to sell recognize changes in profit or loss in the period of change (IAS 2.3(b) and 2.5). Commodity broker-trader status requires that the entity buys or sells commodities for others or on its own account, principally to generate profit from short-term price fluctuations or broker-trader margins. Whether crypto qualifies as a commodity for this purpose, and whether the entity meets the definition, is a judgment [Inference].

Revenue on sale of IAS 2 inventory is measured gross under IFRS 15, with the carrying amount charged to cost of sales.

---

### 6. Worked Comparison Across Approaches

**Facts.** On 2 January Year 1 an entity buys 10 BTC at $60,000 each, plus $3,000 of directly attributable brokerage fees, so cost is $603,000 ($60,300 per BTC). Prices at year-end: $65,000 (Year 1) and $58,000 (Year 2). On 30 June Year 2 it sells 4 BTC at $70,000 ($280,000). Assume costs of disposal are negligible and the active market condition is met where revaluation is used.

#### 6.1 Cost Model Entries



```
Year 1
2 Jan   Dr Intangible assets - crypto      603,000
          Cr Cash                                    603,000
31 Dec  Impairment test: recoverable amount 650,000 exceeds carrying amount. No entry.

Year 2
30 Jun  Dr Cash                            280,000
          Cr Intangible assets - crypto              241,200   (4 x 60,300)
          Cr Gain on disposal of intangible assets    38,800
31 Dec  Remaining 6 BTC: carrying 361,800; recoverable amount 348,000 (6 x 58,000)
        Dr Impairment loss                  13,800
          Cr Intangible assets - crypto               13,800
```

#### 6.2 Revaluation Model Entries



```
Year 1
2 Jan   Dr Crypto assets                   603,000
          Cr Cash                                    603,000
31 Dec  Dr Crypto assets                    47,000   (650,000 less 603,000)
          Cr OCI - revaluation surplus                47,000

Year 2
30 Jun  Revalue 4 BTC to sale price: 280,000 less 260,000
        Dr Crypto assets                    20,000
          Cr OCI - revaluation surplus                20,000
        Dr Cash                            280,000
          Cr Crypto assets                           280,000
        Transfer surplus on units sold (4,700 x 4 BTC + 20,000 = 38,800)
        Dr Revaluation surplus              38,800
          Cr Retained earnings                        38,800
31 Dec  Remaining 6 BTC: carrying 390,000, fair value 348,000, decrease 42,000
        Surplus attributable to remaining units: 28,200
        Dr OCI - revaluation surplus        28,200
        Dr Profit or loss - revaluation loss 13,800
          Cr Crypto assets                            42,000
```

#### 6.3 IAS 2 Broker-Trader (Fair Value Less Costs to Sell) Entries



```
Year 1
31 Dec  Dr Inventory - crypto               47,000
          Cr Profit or loss - fair value gain         47,000
Year 2
30 Jun  Dr Inventory - crypto               20,000
          Cr Profit or loss - fair value gain         20,000
        Dr Cash                            280,000
          Cr Revenue / inventory                     280,000  (presentation per policy)
31 Dec  Dr Profit or loss - fair value loss 42,000
          Cr Inventory - crypto                       42,000
```

#### 6.4 Output (USD)

| Approach | Year 1 profit or loss | Year 1 OCI | Year 2 profit or loss | Year 2 OCI | Year-end 2 carrying amount |
| --- | --- | --- | --- | --- | --- |
| IAS 38 cost model | 0 | 0 | 25,000 (gain 38,800 less impairment 13,800) | 0 | 348,000 |
| IAS 38 revaluation model | 0 | 47,000 | (13,800) | (8,200) (+20,000 less 28,200) | 348,000 |
| IAS 2 at lower of cost and NRV | 0 | 0 | 25,000 (gross profit 38,800 less write-down 13,800) | 0 | 348,000 |
| IAS 2 broker-trader (FVLCTS) | 47,000 | 0 | (22,000) | 0 | 348,000 |

All four approaches reach the same **cumulative** result of $25,000 over two years (cash of $280,000 plus holdings of $348,000, less cost of $603,000). The frameworks differ in **timing** and in **where** the result appears (profit or loss versus OCI). Total equity is identical, but reported earnings, earnings volatility, and key performance ratios differ.

---

### 7. Revenue, Mining, Staking, and Other Operating Activities

#### 7.1 Receiving Crypto as Consideration (IFRS 15)

Crypto received from a customer is **noncash consideration** measured at fair value at contract inception (IFRS 15.66 to 69). Subsequent changes in the fair value of the crypto, when caused only by the form of consideration (price movements), are not variable consideration and do not adjust revenue (IFRS 15.68). They are accounted for under the standard that applies to the crypto asset held.

**Example (USD).** A seller agrees to receive 0.01 BTC for goods when 1 BTC = $60,000. When it receives the BTC, the price is $62,000, and the entity measures crypto under the IAS 38 cost model.



```
Dr Intangible assets - crypto         600    (cost = fair value at contract inception)
  Cr Revenue                                   600
```

Under the cost model, the $20 increase between inception and receipt is not recognized. Under the revaluation model, the entity records the asset at $600 on initial recognition and revalues it to $620, with a $20 credit to OCI [Inference: initial measurement at fair value at the date of recognition under IFRS 15 and subsequent revaluation under IAS 38; policy should be documented].

Paying suppliers in crypto is a disposal. Gain or loss equals the fair value of the settled obligation (or carrying amount of the payable) less the carrying amount of the crypto.

#### 7.2 Mining

A miner that provides hash-computation services to a pool operator generally has a contract with a customer, and the reward is noncash consideration under IFRS 15 measured at fair value.

- **Measurement date:** fair value at contract inception (often daily) or at the date of reward. Practice varies, and the policy should be disclosed [Inference].
- **Costs:** electricity, hosting, and staff are operating expenses. Mining machines are IAS 16 property, plant and equipment, depreciated over their useful lives, with impairment testing under IAS 36. Price declines, protocol reward reductions, and rising network difficulty are indicators.
- **Hosting and power arrangements:** hosting arrangements with identified dedicated equipment may contain a lease (IFRS 16). Power purchase agreements may contain derivatives or qualify for the own-use scope exception (IFRS 9.2.4).
- **Rewards held after receipt:** classified under IAS 38 or IAS 2 based on the entity's purpose.

**Example (USD).** A miner receives 0.5 BTC for a day's service, measured at $60,000 per BTC ($30,000). Electricity and hosting cost $15,000, and depreciation is $5,000.



```
Dr Intangible assets - crypto (or inventory)  30,000
  Cr Revenue - mining                                  30,000
Dr Cost of sales (power and hosting)          15,000
Dr Depreciation expense                        5,000
  Cr Cash / payables / accumulated depreciation        20,000
```

#### 7.3 Staking, Validators, and Airdrops

There is no IFRS standard for staking rewards or airdrops. The IAS 8 hierarchy applies, and practice is diverse:

| Fact pattern | Possible approach | Considerations |
| --- | --- | --- |
| Operating a validator for own account | Revenue from validation services (IFRS 15, with the network as customer) or other income on a policy basis | Assess whether a customer exists and what performance obligation is satisfied |
| Staking on behalf of customers for a fee | IFRS 15, with principal-versus-agent analysis (IFRS 15.B34 to B38) | Control of rewards before transfer determines gross versus net presentation |
| Delegated staking of own tokens to a third-party validator | Other income or revenue on a policy basis | Reward measured at fair value when earned |
| Airdrops and fork distributions | Recognized when control is obtained and measurable [Inference] | No customer in most cases, so IFRS 15 may not apply |
| Slashing risk | IAS 37 (provision or contingent liability) | Recognize when an obligating event has occurred and a reliable estimate exists |

Lock-up and unbonding periods affect liquidity disclosure and may affect the "active market" analysis if the staked tokens cannot be sold.

---

### 8. Custody, Safeguarding, Lending, and Derecognition

#### 8.1 Custody

IFRS has no equivalent of the former SAB 121 requirement for on-balance-sheet recognition of crypto held for others. A custodian assesses whether it controls the assets and has an obligation.

- If the entity does not control the assets (client retains rights and the entity lacks the ability to use them), they are generally off balance sheet, with disclosure of material arrangements and risks.
- If the entity controls assets (for example, can rehypothecate or commingle them with its own), assess recognition of both the asset and the corresponding liability to return them.
- Evaluate safeguarding obligations, indemnities, and insurance under IAS 37 and IFRS 9 as applicable.

#### 8.2 Lending, Pledging, and Rehypothecation

Entities that lend or pledge crypto assess whether the asset is derecognized by considering whether control passes to the counterparty, drawing on IAS 38.114 and IFRS 15 control indicators. Considerations include:

- whether the borrower can sell, pledge, or otherwise use the units;
- whether the lender holds a contractual right to return of equivalent units rather than the original units;
- whether the lender retains exposure to price changes;
- counterparty credit risk and collateral.

A right to receive crypto back is not a financial asset by definition (IAS 32.11), and measurement and presentation of that right are not specified [Inference]. Entities should disclose the judgment, counterparty concentrations, and amounts lent or pledged. Borrowers recognize an obligation to deliver crypto, with measurement an accounting policy matter [Inference].

#### 8.3 Theft, Hacks, and Loss of Keys

Stolen or irretrievable crypto is derecognized when the entity expects no future economic benefits (IAS 38.112), with the loss in profit or loss. Expected recoveries (insurance, legal claims) are reimbursement assets or contingent assets recognized only when virtually certain (IAS 37.31 to 35 and 37.53). Disclose the event, the loss, and any contingent recoveries.

---

### 9. Tokens With Contractual Rights, Stablecoins, and Issuer Accounting

#### 9.1 Holder: Stablecoins and Financial Assets

A token that gives the holder a contractual right to receive cash from the issuer is a financial asset under IAS 32.11. Under IFRS 9 it is classified by business model and contractual cash flow characteristics (solely payments of principal and interest, SPPI). A redeemable stablecoin at par with no leverage or variability may qualify for amortized cost [Inference], but features such as discretionary redemption, fees, caps, or reserve-asset linkage could cause it to fail SPPI and be measured at fair value through profit or loss.

**Cash equivalent test (IAS 7.6 and 7.7).** A cash equivalent is a short-term, highly liquid investment that is readily convertible to a known amount of cash, is subject to an insignificant risk of changes in value, and is held to meet short-term cash commitments. A stablecoin must first be a financial asset with an enforceable redemption right. Entities then assess the issuer's credit quality, reserve quality, redemption friction, and the ability to redeem directly or only on secondary markets.

#### 9.2 Embedded and Linked Features

Tokens combining features (for example, redemption linked to a crypto price) may contain embedded derivatives. If the host is a financial asset, IFRS 9 treats the whole instrument as one asset assessed for SPPI. If the host is not a financial asset, bifurcation analysis applies.

#### 9.3 Derivatives on Crypto

Futures, forwards, options, and swaps with crypto underlyings generally meet the IFRS 9 derivative definition, because their value changes with an underlying price variable that is not specific to a party. They are measured at fair value through profit or loss unless in a designated hedge relationship. Contracts to buy or sell crypto settled by physical delivery are assessed under the own-use scope exception (IFRS 9.2.4 to 2.7).

#### 9.4 Issuer Accounting for Tokens

| Token feature | Likely accounting |
| --- | --- |
| Obligation to deliver goods or services | Contract liability (IFRS 15), revenue on delivery |
| Obligation to deliver cash or financial assets | Financial liability (IAS 32 and IFRS 9) |
| Residual interest in net assets | Equity instrument (IAS 32), subject to classification criteria |
| Simple agreement for future tokens (SAFT) | Hybrid contract; financial liability or derivative depending on terms (IAS 32, IFRS 9) [Inference] |
| No obligation, no rights | Judgmental; consider revenue or other income at issuance, with IAS 37 for any constructive obligations [Inference] |
| Tokens retained by the issuer | Generally not recognized as an asset at nil cost [Inference] |

Issuance costs, related-party holders (IAS 24), and promises of future token functionality require specific analysis.

---

### 10. Tax, Foreign Currency, Cash Flows, and Presentation

#### 10.1 Income Taxes (IAS 12)

Crypto is generally treated as property for tax purposes in many jurisdictions, with gains taxed on disposal. Book carrying amounts and tax bases then differ whenever carrying amount is changed by impairment or revaluation.

$$DT=\tau\,(CA-TB)$$

A positive result is a taxable temporary difference (deferred tax liability). A negative result is a deductible temporary difference (deferred tax asset), recognized only to the extent that taxable profit of the appropriate character (for example, capital gains) is probable (IAS 12.24 and 12.27). Deferred tax on items recognized in OCI is recognized in OCI (IAS 12.61A).

**Example A: revaluation model (21% rate, tax basis equals cost of $603,000).** At the end of Year 1 the carrying amount is $650,000.

- Taxable temporary difference = 650,000 − 603,000 = 47,000
- Deferred tax liability = 47,000 × 21% = $9,870



```
Dr OCI - revaluation surplus (tax effect)      9,870
  Cr Deferred tax liability                             9,870
```

**Example B: cost model, Year 2.** Current tax on the realized $38,800 gain is $8,148. The impairment of $13,800 creates a deductible temporary difference (tax basis $361,800 versus carrying amount $348,000), so the deferred tax asset is $2,898 (assuming recoverability).

- Total tax expense = 8,148 − 2,898 = $5,250, which equals 21\% × $25,000 pre-tax profit.

#### 10.2 Foreign Currency (IAS 21)

Crypto is generally not a monetary item, because it does not give a right to receive a fixed or determinable number of currency units (IAS 21.16). Crypto assets measured at cost are translated at the transaction-date rate. Assets carried at fair value (revalued) are translated at the rate when fair value was determined (IAS 21.23). Crypto is not ordinarily the functional currency of an entity [Inference].

#### 10.3 Cash Flows (IAS 7)

- Acquisition and disposal of crypto held as intangible assets are generally investing activities (IAS 7.16). Crypto held as inventory for sale gives rise to operating cash flows.
- Crypto is not cash or a cash equivalent, so crypto-for-crypto exchanges and receipt of crypto for goods are noncash transactions, excluded from the cash flow statement and disclosed (IAS 7.43).
- When crypto is converted to fiat, the cash inflow is classified according to the nature of the underlying activity.

#### 10.4 Presentation in the Statement of Financial Position and Performance

- Present crypto as a separate line item or disaggregate within intangible assets or inventories when material (IAS 1.54 and 1.55).
- Impairments, reversals, and disposal gains and losses appear in profit or loss, with disposal gains not presented as revenue (IAS 38.113). Revaluation gains appear in OCI and are not reclassified to profit or loss.
- **IFRS 18** *Presentation and Disclosure in Financial Statements*, effective for annual periods beginning on or after 1 January 2027, introduces operating, investing, and financing categories and defined subtotals. Income and expenses from crypto holdings will need classification judgment, which depends on whether the entity's main business activity involves investing and whether assets generate returns largely independently of other resources [Inference]. Management-defined performance measures that adjust for crypto gains or losses will be subject to specific disclosure and reconciliation requirements.

---

### 11. Disclosure

| Requirement | Source | Content |
| --- | --- | --- |
| Intangible asset reconciliation by class | IAS 38.118 | Opening balance, additions, disposals, impairments, reversals, revaluations, closing balance |
| Indefinite useful life | IAS 38.122 | Carrying amount and reasons for the indefinite-life assessment |
| Revaluation model | IAS 38.124 | Effective date, carrying amount under the cost model, revaluation surplus movement, valuation methods and assumptions |
| Impairment | IAS 36.126 to 134 | Losses and reversals, events and circumstances, recoverable amount basis |
| Inventory | IAS 2.36 to 39 | Policies, carrying amounts by classification, write-downs, amounts at fair value less costs to sell |
| Fair value measurement | IFRS 13.91 to 99 | Hierarchy level, valuation technique, inputs, principal market |
| Judgments | IAS 1.122 | Classification (IAS 38 versus IAS 2 versus IFRS 9), active market, staking and mining policies |
| Estimation uncertainty | IAS 1.125 | Key assumptions for impairment and fair value |
| Non-adjusting events | IAS 10.21 | Material price changes after the reporting period |
| Related parties | IAS 24 | Related-party tokens and transactions |
| Financial instruments | IFRS 7 | Applicable to tokens classified as financial assets or derivatives |
| Custody and lending | IAS 1, IAS 37, IFRS 7 | Nature, amounts, risks, counterparties |

---

### 12. IFRS Versus US GAAP

| Dimension | IFRS | US GAAP (ASC 350-60) |
| --- | --- | --- |
| Specific standard | None; IFRIC 2019 decision and existing standards | Dedicated subtopic |
| Default measurement | Cost less impairment (IAS 38) or lower of cost and NRV (IAS 2) | Fair value for in-scope assets |
| Fair value option | Revaluation model if active market (OCI); broker-traders at FVLCTS (profit or loss) | Mandatory fair value through net income |
| Upward changes | OCI (revaluation) or not recognized (cost) | Net income |
| Impairment | Point-in-time test; reversals allowed up to cost basis | Not applicable for in-scope assets |
| Transaction costs on acquisition | Capitalized if directly attributable | Policy; fair value excludes costs |
| Cost formula | Policy under IAS 8 (FIFO, weighted average) | Disclosure of cost-basis method |
| Equity impact of gains | Revaluation surplus | Retained earnings via net income |
| Custody | No on-balance-sheet mandate; control analysis | Loss contingency analysis (after SEC SAB 122) |

---

### 13. Controls, Audit, and Forensic Considerations

#### 13.1 Audit Assertions

| Assertion | Risk | Procedures |
| --- | --- | --- |
| Existence and rights | Assets not controlled, pledged, or lent | On-chain balance at a stated block height; signed message from the address; custodian confirmations; review of lending and collateral agreements |
| Completeness | Unrecorded wallets, forks, rewards, airdrops | Wallet inventory, key ceremony records, extended public key derivation, exchange account review |
| Classification | Wrong standard chosen | Evidence of business model and ordinary-course sales; contract and token rights analysis |
| Valuation | Wrong principal market, stale prices, unsupported active market | Independent re-pricing at the cutoff timestamp; volume and depth analysis; IFRS 13 documentation |
| Impairment | Missed indicators, delayed testing | Review of indicators and test dates; recomputation of FVLCD |
| Cut-off | Timestamp and time zone errors | Match block timestamps to policy |
| Presentation | Misclassification of gains, OCI, revenue | Reconcile roll-forwards to the ledger and OCI |

#### 13.2 IFRS-Specific Manipulation Levers

| Lever | Description | Test |
| --- | --- | --- |
| Classification shopping | Moving between IAS 38, IAS 2, and IFRS 9 to select the favorable earnings pattern | Review sales frequency, trading activity, contracts, and business-model documentation |
| Selective revaluation | Adopting the revaluation model after price increases to bypass profit or loss, or asserting an active market only when prices rise | Test active market evidence, class consistency, and timing of policy adoption; assess IAS 8 requirements for policy change |
| Loss of active market assertion | Declaring the market inactive after price declines to freeze carrying amounts (IAS 38.82) | Compare volumes and depth around the change; examine policy rationale |
| Delayed or avoided impairment | Ignoring indicators, using stale or off-market prices, or testing only at year-end | Compare price histories to testing dates; review for indicator documentation |
| Gain harvesting under the cost model | Selling units to realize gains and repurchasing at a higher cost | Analyze buy and sell patterns around period ends; test lot selection |
| Cost-formula cherry-picking | Choosing lots that produce the desired gain or loss | Verify consistent formula use; reconcile lot-level records |
| Reversal timing | Recognizing reversals to offset weak periods | Review recoverable amount support and the cap at original cost |
| Capitalizing excessive fees | Treating non-directly-attributable costs as cost of the asset | Compare fees to market rates; test against IAS 38.27 |
| Related-party and self-issued tokens | Inflated values from affiliate-driven prices | Days-to-liquidate analysis; related-party identification (IAS 24); independent price comparison |
| Staking and mining revenue classification | Presenting holding gains as operating revenue | Review policy basis; compare to peer practice; trace reward flows |
| Unrecognized losses | Not derecognizing stolen or unrecoverable assets; booking recoveries early | On-chain evidence; legal and insurer correspondence; test virtually-certain recovery criterion |
| Performance measure adjustments | Excluding losses but retaining gains in adjusted metrics | Reconcile adjusted measures to IFRS profit; assess consistency |

**Liquidity test for price reliability**

$$\text{Days to Liquidate}=\frac{\text{Units Held}}{\text{Participation Rate}\times\text{Average Daily Volume}}$$

*Example:* 5,000,000 tokens held, average daily volume 200,000 tokens, participation rate 10%. Days = 5,000,000 ÷ (0.10 × 200,000) = 250 days. A holding that takes this long to sell at a modest share of volume raises questions about whether a quoted price represents an accessible principal market for the entire position. IFRS 13 prohibits blockage discounts for Level 1 inputs, so the question is whether the price qualifies as Level 1 and whether the market is active.

#### 13.3 On-Chain Evidence and Reconciliation

$$\text{Ledger Units}=\text{On-chain Wallet Units}+\text{Custodian and Exchange Units}\pm\text{Reconciling Items}$$

Reconciling items include in-transit transfers, unrecorded network fees, and unrecorded rewards or forks. Blockchain analytics outputs (address clustering, tracing across chains, exchange attribution) are probabilistic leads that need corroboration from bank records, KYC data, contracts, and device evidence. Examiners should document confidence levels and limitations.

---

### 14. Current and Pending Developments

The following items reflect information available through early November 2026. They should be re-verified, since projects and discussions may change.

- The June 2019 decision remains the primary source of guidance. Under that agenda decision, IAS 2 applies to cryptocurrencies held for sale in the ordinary course of business, and IAS 38 applies when IAS 2 does not. [kpmg](https://kpmg.com/us/en/articles/2024/digital-assets-under-ifrs-accounting-standards.html)
- Professional guidance emphasizes facts and circumstances. Many crypto assets are accounted for under IAS 38 or IAS 2, while a token giving the holder a right to redeem for cash may be a financial asset under IFRS 9. The same source notes that crypto assets are typically not amortized and are tested for impairment. [kpmg](https://kpmg.com/xx/en/our-insights/ifrg/2026/qa-cryptoassets-holdings.html)
- **IASB research on intangible assets.** An IASB staff paper prepared for the May 2026 Board meeting on the intangible assets project describes stakeholder views that IAS 38 requirements are insufficient or unsuitable for certain assets such as cryptocurrencies, and notes the Board's decision about when to explore the topic within the project, with cryptocurrencies among the test cases. [Verify the staff paper and any subsequent Board decisions.] [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/may/iasb/ap17d-implications-project-direction.pdf)
- **ASAF discussion.** A secondary source reports that the topic returned to the agenda of the IASB's Accounting Standards Advisory Forum in October 2026, but that no new IFRS requirements have been proposed. [Unverified: confirm against IFRS Foundation meeting records.] [taxbakers](https://taxbakers.com/industries/crypto-assets-accounting/)
- **Cash equivalents.** At a joint IASB–FASB meeting, IASB members noted that the IASB has recently looked into the definition of cash equivalents. On the US side, FASB issued a proposed ASU on August 18, 2026, on cash equivalents, with comments due by November 19, 2026. The proposal affects US GAAP only, but may influence global practice and stakeholder expectations for stablecoin classification. [iasplus](https://www.iasplus.com/en/meeting-types/iasb/2026/iasb-fasb-joint-june/crypto)[deloitte](https://dart.deloitte.com/USDART/home/news/all-news/2026/aug/fasb-disclosures-cash-equivalents-clarifications-evaluation-certain-digital-assets)
- **IFRS 18** takes effect for annual periods beginning on or after 1 January 2027 and will change presentation of income and expenses and disclosure of management-defined performance measures.

**Key Points**

- Until the IASB amends or replaces IAS 38 or issues crypto-specific requirements, entities continue to apply the 2019 decision and existing standards.
- Policies for staking, mining, lending, and wrapped tokens rely on IAS 8 and should be explicitly documented and disclosed.

---

**Conclusion**

Under IFRS, crypto assets are accounted for using existing standards, chiefly IAS 38 for holdings and IAS 2 for ordinary-course trading inventories, with IFRS 9 for tokens that carry contractual rights to cash or other financial assets. The cost model with annual and trigger-based IAS 36 impairment is the default for most holders. The revaluation model is available only with an active market and a consistent class-wide policy, and it routes increases through OCI. Because the standards were not designed for crypto, significant judgments surround classification, active market determination, cost formulas, staking and mining revenue, custody, lending, and stablecoin treatment, and each needs a documented IAS 8 policy and disclosure. The same economic position can produce different profit, OCI, and equity timing across the available approaches and relative to US GAAP, though cumulative results converge over the asset's life. For forensic work, focus on classification evidence, active-market assertions, impairment timing, cost-formula consistency, related-party and self-issued tokens, on-chain verification of existence and control, and the reconciliation of performance measures to IFRS results. All thresholds, paragraph references, and developments should be confirmed against current IFRS text and IASB materials.

**Related Topics**

- IAS 38 scope review and the IASB intangible assets research project
- IFRS 13 principal market, active market, and Level 1 criteria for digital assets
- IAS 36 impairment testing and cash-generating unit determination for mining operations
- IFRS 15 noncash consideration and principal-versus-agent analysis for staking services
- IFRS 9 classification of stablecoins and SPPI analysis
- IAS 7 cash equivalent criteria and treasury management of stablecoin balances
- IAS 32 classification of token issuances, SAFTs, and hybrid instruments
- Custody, rehypothecation, and derecognition analysis under IFRS
- IFRS 18 classification of crypto gains and losses and management-defined performance measures
- Deferred tax on revalued crypto under IAS 12
- Blockchain analytics, tracing, and proof-of-reserves procedures in forensic engagements
- US GAAP ASC 350-60 and cross-framework reconciliation for multinational groups