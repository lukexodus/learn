## Stablecoins, Tokens, and Custody Obligations


This reference covers the accounting, regulatory, control, and forensic dimensions of three connected areas: stablecoins (issuers and holders), tokens more broadly (issuer and holder accounting for utility, governance, wrapped, receipt, and tokenized real-world asset tokens), and obligations to safeguard digital assets for others (custody). Standards are described as generally understood under US GAAP and IFRS. Regulatory and standard-setting items are moving quickly, so paragraph references, effective dates, and the status of proposals should be verified before use on an engagement.

For orientation, US GAAP Subtopic ASC 350-60 requires fair value measurement through net income for crypto assets that are fungible, cryptographically secured, blockchain-based, not issued by the reporting entity or its related parties, and that give the holder no enforceable rights to underlying goods, services, or other assets. Tokens that fail any criterion, including redeemable stablecoins, are accounted for under other guidance. Under IFRS there is no crypto-specific standard. Holdings are generally intangible assets (IAS 38) or inventory (IAS 2), and tokens with contractual rights to cash are financial assets (IFRS 9).

### 1. Taxonomy and Regulatory Landscape

#### 1.1 Stablecoin Types

| Type | Mechanism | Principal risks | Core accounting question |
| --- | --- | --- | --- |
| Fiat-backed payment stablecoin | Reserves in cash, deposits, short-term government securities, repurchase agreements | Reserve quality, redemption friction, issuer insolvency, operational failure | Issuer: redeemable liability and reserve assets. Holder: financial instrument, cash equivalent, or other asset |
| Tokenized deposit | Commercial bank deposit liability recorded on a distributed ledger | Bank credit, deposit insurance limits | Deposit liability of the bank; claim on the bank for the holder |
| Crypto-collateralized stablecoin | Over-collateralized by crypto held in smart contracts | Collateral volatility, oracle failure, liquidation cascades | Whether the holder has an enforceable claim on collateral; protocol-level accounting is unsettled |
| Algorithmic (seigniorage) stablecoin | Supply adjusted by algorithm, often paired with a volatile token | Reflexive collapse (the 2022 Terra/UST failure is the standard example) | Often no enforceable claim; high loss risk |
| Commodity-backed token | Claims on gold or other commodities held in vaults | Vault verification, custody, redemption mechanics | Analyze the underlying right |
| Yield-bearing or synthetic dollar token | Return from Treasury exposure or derivative strategies | Counterparty, basis, and strategy risk | May be a fund share, security, or derivative |
| Central bank digital currency | Central bank liability | Limited current relevance | Likely a monetary asset of the holder |

#### 1.2 Token Types Beyond Stablecoins

| Token | Typical features | Likely accounting lens |
| --- | --- | --- |
| Native or payment token (for example, a base-layer protocol coin) | Fee payment, validator incentives | Holder: ASC 350-60 (US) or IAS 38 / IAS 2 (IFRS) |
| Utility or access token | Redeemable for platform services | Issuer: contract liability or financial liability depending on terms |
| Governance token | Voting rights over a protocol | Judgment; may be an intangible asset for holders |
| Security or investment token | Profit rights, equity-like claims | Underlying instrument's guidance (equity, debt, fund interest) |
| NFT | Non-fungible; unique | Out of ASC 350-60 scope; ASC 350-30 or inventory (US); IAS 38 or IAS 2 (IFRS) |
| Wrapped token | Represents a claim to another crypto asset held in custody or a smart contract | Pending FASB scope decisions; risk of bridge and custodian failure |
| Receipt or liquidity pool token | Evidences a deposit or a pool share | Depends on enforceable rights; derecognition questions for the underlying |
| Liquid staking token | Receipt for staked assets, tradable | Same as receipt tokens; lock-up and slashing exposure |
| Tokenized real-world asset | Digital representation of a security, fund share, or other asset | Account for the underlying instrument |

#### 1.3 US Regulatory Context for Payment Stablecoins

The GENIUS Act (enacted July 2025) creates a federal framework for payment stablecoins. Its principal features, which should be verified against the statute and implementing rules, are:

- permitted issuers (bank subsidiaries, federal qualified nonbank issuers, and state qualified issuers below a size threshold);
- a requirement that issuers hold reserves backing outstanding tokens on a one-to-one basis in specified liquid assets;
- an obligation to redeem tokens at par;
- monthly public disclosure of reserve composition, with an examination by a registered public accounting firm;
- a prohibition on issuers paying interest or yield to holders solely for holding the token; and
- holder priority in the issuer's insolvency [verify statutory text].

Implementation is under way. On October 21, 2026, the OCC issued a final rule implementing the GENIUS Act for entities under its oversight. It requires identifiable, segregated reserve assets sufficient to back outstanding payment stablecoins one-to-one, generally requires redemptions within two business days, requires notice to the OCC when redemption requests exceed 10% of a brand's outstanding value, and prohibits paying interest or yield solely for holding a token. The rule takes effect on January 18, 2027, the same day the Act becomes effective. Issuers must stress test reserve portfolios and demonstrate the ability to access and monetize reserves under normal and stressed conditions, and the monthly reserve examination must be performed by a registered public accounting firm without mandating a specific attestation standard. The rule also sets conditions under which foreign issuers may operate in the United States, including comparability determinations by Treasury, OCC registration, and holding reserves in the United States. [OCC Finalizes GENIUS Act Rules For Payment Stablecoin Issuers +3](https://www.legal500.com/intelligence/united-states/finance-and-banking/occ-finalizes-genius-act-rules-for-payment-stablecoin-issuers)

**Key Points**

- Regulatory status affects accounting indirectly. It shapes whether a holder has an enforceable redemption claim, how reserves must be held, and what disclosures and attestations exist.
- Regulatory compliance does not by itself determine accounting classification under GAAP or IFRS.

---

### 2. Stablecoin Issuer Accounting

(svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 270" width="720" height="270" font-family="Arial, sans-serif" font-size="13">
<title>Stablecoin Issuance and Redemption Cycle (svg_diagram)</title>
<rect width="720" height="270" fill="#ffffff" />
<text x="360" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Stablecoin Issuance and Redemption Cycle (svg_diagram)</text>
<rect x="20" y="100" width="150" height="60" rx="6" fill="#eef3f8" stroke="#355" />
<text x="95" y="127" text-anchor="middle" fill="#111111">Customer or</text>
<text x="95" y="145" text-anchor="middle" fill="#111111">distributor</text>
<rect x="270" y="95" width="170" height="70" rx="6" fill="#fdf3e1" stroke="#355" />
<text x="355" y="120" text-anchor="middle" fill="#111111">Issuer: mint and burn</text>
<text x="355" y="140" text-anchor="middle" fill="#111111">Liability: tokens</text>
<text x="355" y="156" text-anchor="middle" fill="#111111">outstanding at par</text>
<rect x="540" y="40" width="165" height="60" rx="6" fill="#e6f4ea" stroke="#355" />
<text x="622" y="66" text-anchor="middle" fill="#111111">Segregated reserve</text>
<text x="622" y="84" text-anchor="middle" fill="#111111">assets (1:1)</text>
<rect x="540" y="165" width="165" height="60" rx="6" fill="#eef3f8" stroke="#355" />
<text x="622" y="191" text-anchor="middle" fill="#111111">Token supply on</text>
<text x="622" y="209" text-anchor="middle" fill="#111111">distributed ledger</text>
<line x1="170" y1="130" x2="268" y2="130" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="219" y="122" text-anchor="middle" fill="#111111">1. USD in</text>
<line x1="440" y1="112" x2="538" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="498" y="88" text-anchor="middle" fill="#111111">3. Invest</text>
<line x1="440" y1="150" x2="538" y2="195" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="498" y="186" text-anchor="middle" fill="#111111">2. Mint</text>
<text x="360" y="255" text-anchor="middle" fill="#111111">Redemption reverses the flow: tokens burned, reserves liquidated, USD paid out</text>
</svg>

#### 2.1 Liability for Tokens Outstanding

An issuer that sells tokens redeemable at par for fiat currency records a liability when tokens are issued. Key points:

- **Measurement:** the amount payable on redemption (par). Under IFRS, a financial liability with a demand feature is measured at no less than the amount payable on demand (IFRS 13.47). Under US GAAP the classification and caption vary in practice (for example, a "stablecoin liability" or customer funds payable), and the policy should be disclosed [Inference].
- **Derecognition:** when the token is redeemed and burned, or the obligation is legally released. Because the redemption right is typically perpetual, breakage is generally not recognized, and unclaimed property (escheat) obligations may apply [verify jurisdictional rules].
- **Supply reconciliation:** the liability equals tokens outstanding across all chains and wallets, excluding tokens held by the issuer that have not been issued to customers, and adjusted for in-transit bridging and pending burns.

$$\text{Liability}=\sum_{c}\left(\text{Circulating Supply}_{c}-\text{Issuer-Held Units}_{c}\right)\pm\text{In-Transit Items}$$

#### 2.2 Reserve Assets

Reserve assets are typically segregated cash, deposits, short-term Treasury securities, overnight repurchase agreements backed by such securities, and shares of qualifying government money market funds. Accounting considerations:

- **Classification:** debt securities under ASC 320 (held-to-maturity at amortized cost, or trading at fair value, by intent) or IFRS 9 (amortized cost or fair value through profit or loss by business model). Money market fund shares follow fund share guidance. Repurchase agreements are secured financings or reverse repos under ASC 860 or IFRS 9.
- **Restriction and presentation:** present reserves separately (for example, "segregated reserve assets") with disclosure of restrictions, composition, and fair value. Reserve cash is restricted cash for cash flow reporting.
- **Valuation:** the OCC's final rule counts US coins and currency at face value and other reserve assets at fair value, net of associated liabilities such as those from repurchase transactions. [mayerbrown](https://www.mayerbrown.com/en/insights/publications/2026/11/occ-finalizes-genius-act-rulemaking)
- **Consolidation:** if reserves sit in a separate vehicle (a fund or trust), assess consolidation under ASC 810 (VIE and voting models) or IFRS 10.
- **Credit and concentration:** disclose counterparty concentrations (banks, repo counterparties, custodians), and apply credit loss models (ASC 326 or IFRS 9 expected credit losses) where applicable.

$$\text{Reserve Coverage Ratio}=\frac{\text{Reserve Asset Value}}{\text{Tokens Outstanding at Par}}$$



$$\text{Same-Day Liquidity Ratio}=\frac{\text{Cash}+\text{Overnight Repo}}{\text{Tokens Outstanding at Par}}$$

#### 2.3 Revenue and Expenses

- **Reserve income** (interest on Treasury securities, repo, and deposits) is the principal source of revenue for most issuers. Presentation as revenue or interest income depends on whether it is part of ordinary activities [Inference].
- **Transaction fees** on minting or redemption fall under ASC 606 or IFRS 15, generally at a point in time.
- **Distribution arrangements** where partners share reserve income require principal-versus-agent analysis and judgment about whether payments are cost of revenue, reductions of revenue, or consideration payable to a customer.
- **Yield restrictions:** the OCC's preamble to the final rule indicated that certain indirect payments could violate the statutory yield prohibition. Loyalty programs, partner rewards, and exchange incentives therefore require legal and accounting review for both compliance and classification. [arnoldporter](https://www.arnoldporter.com/en/perspectives/advisories/2026/10/implementing-the-genius-act-the-occs-final-rule)
- **Capital and operational backstop funding** requirements apply in addition to reserves. The OCC rule makes clear that reserve backing is only one component of an issuer's financial obligations. [gibsondunn](https://www.gibsondunn.com/the-genius-act-occ-finalizes-its-payment-stablecoin-framework/)

#### 2.4 Worked Example: Mint, Reserve Investment, Income, and Redemption

Facts (USD millions): customers send $500 to an issuer, which mints 500 tokens. It invests $300 in Treasury bills with maturities of 93 days or less, $150 in overnight repos, and holds $50 in cash. One month of reserve income is $1.9. Later, holders redeem 40 tokens.



```
Mint
  Dr Cash                                   500
    Cr Stablecoin liability                          500
Reserve funding
  Dr Segregated reserve assets - T-bills    300
  Dr Segregated reserve assets - repo       150
  Dr Segregated reserve assets - cash        50
    Cr Cash                                          500
One month of reserve income
  Dr Reserve assets / income receivable       1.9
    Cr Reserve income (revenue)                       1.9
Redemption of 40 tokens (after liquidating repo)
  Dr Stablecoin liability                    40
    Cr Segregated reserve assets - cash              40
```

**Output**

| Measure | After redemption |
| --- | --- |
| Tokens outstanding and liability | 460 |
| Reserve assets supporting tokens | 460 |
| Reserve coverage ratio | 1.00 |
| Reserve income recognized | 1.9 (held outside the 1:1 pool when released to the issuer, subject to the applicable rules) |

If redemption requests reach 60 within one day, that is 12% of the original 500 outstanding. Under the framework described above this would exceed the 10% notification threshold and require notification to the regulator within the specified time. [Verify current thresholds and procedures.]

#### 2.5 IFRS Issuer Notes

Under IFRS the token is typically a financial liability (IAS 32) measured at amortized cost with the demand feature at par. Reserve assets are classified under IFRS 9 by business model and cash flow characteristics, with money market fund units generally at fair value through profit or loss. Cash held in reserve is restricted and assessed against IAS 7 for cash equivalents classification.

---

### 3. Stablecoin Holder Accounting

#### 3.1 US GAAP

A stablecoin that gives the holder an enforceable right to redeem for fiat currency fails ASC 350-60 scope criterion 2. The accounting for such holdings has been diverse. Options considered in practice include:

| Approach | Basis | Considerations |
| --- | --- | --- |
| Cash equivalent | ASC 230 definition (short-term, highly liquid, readily convertible to known amounts of cash, insignificant risk of changes in value) | Requires enforceable direct redemption, a high-quality reserve, and an assessment of redemption friction and issuer credit risk; remains an accounting policy election [Inference: until final guidance issues] |
| Other financial asset | Financial instrument guidance (for example, amortized cost with credit loss assessment under ASC 326, or fair value option under ASC 825) | Policy must be consistent and disclosed |
| In-scope crypto asset (ASC 350-60) | Where the token provides no enforceable claim | Not appropriate for tokens with enforceable redemption rights |

Additional points:

- **Foreign-currency stablecoins** (for example, a euro-denominated token with a redemption right) may be monetary assets denominated in a foreign currency, subject to remeasurement under ASC 830 [Inference].
- **Tokens held on exchanges or with intermediaries** expose the holder to counterparty and custodian risk and need separate analysis of recognition (a claim on the intermediary versus direct holding).
- **Received as payment:** revenue is measured at the stated dollar amount if the stablecoin is cash-like, whereas crypto received as noncash consideration is measured at fair value at contract inception.

**FASB proposal on cash equivalents.** On August 18, 2026, FASB issued a proposed ASU that would add illustrative examples on evaluating whether certain digital assets, principally stablecoins, are cash equivalents, with comments due by November 19, 2026. The proposal would not change the definition of cash equivalents, and it would add an annual disclosure requirement for all entities that present assets as cash equivalents, whether or not they hold digital assets. Presenting qualifying assets as cash equivalents would remain an accounting policy election. One secondary source describes the illustrative examples as turning on on-demand redemption, a direct claim on the issuer, and one-to-one segregated liquid reserves. [Unverified: confirm the criteria in the exposure draft itself.] [fasb disclosures cash equivalents clarifications evaluation certain digital assets +2](https://dart.deloitte.com/USDART/home/news/all-news/2026/aug/fasb-disclosures-cash-equivalents-clarifications-evaluation-certain-digital-assets)

#### 3.2 IFRS

- A stablecoin with a contractual right to receive cash from the issuer is a financial asset (IAS 32.11). Classification under IFRS 9 depends on business model and whether cash flows are solely payments of principal and interest. Features such as discretionary redemption, redemption fees, caps, or reserve-linked variability may cause failure of the test and measurement at fair value through profit or loss.
- Cash equivalent classification (IAS 7.6 and 7.7) requires a short-term, highly liquid investment held to meet short-term cash commitments with insignificant risk of changes in value. Assessment is token-specific.
- A stablecoin denominated in a currency other than the functional currency is a monetary item, with exchange differences recognized under IAS 21.
- At a joint IASB–FASB meeting, IASB members noted that the IASB has recently looked into the definition of cash equivalents. [iasplus](https://www.iasplus.com/en/meeting-types/iasb/2026/iasb-fasb-joint-june/crypto)

#### 3.3 Depeg and Impairment Example

A treasury holds 10,000,000 units of a fiat-backed stablecoin and presents them as cash equivalents. Following reserve concerns the market price falls to $0.97, and the issuer suspends redemptions for five business days.

- **Classification:** with redemptions suspended and the market price below par, the holding likely no longer meets the "readily convertible to known amounts of cash" and "insignificant risk" conditions. The entity reassesses and reclassifies out of cash equivalents prospectively, with disclosure.
- **Measurement:** if measured at fair value, the loss is 10,000,000 × (1.00 − 0.97) = $300,000. If measured at amortized cost (US GAAP) or under IFRS 9 expected credit losses, the entity estimates credit losses using probability-weighted outcomes for issuer default and recovery.
- **Disclosure:** nature of the event, amounts affected, liquidity and credit risk exposure, and subsequent events.

---

### 4. Token Issuance and Issuer Accounting

#### 4.1 Frameworks

| Token feature | US GAAP | IFRS |
| --- | --- | --- |
| Obligation to deliver goods or services | Contract liability (ASC 606), revenue on delivery | Contract liability (IFRS 15) |
| Obligation to deliver cash or a variable number of tokens or shares | ASC 480 (liability), ASC 815 (derivative), ASC 470 (debt) | IAS 32 financial liability; IFRS 9 |
| Residual equity-like claim | ASC 480 and equity classification analysis | IAS 32 equity classification criteria |
| No obligation and no holder rights | Judgmental; revenue, other income, or contribution analysis [Inference] | Judgmental; IAS 8 policy [Inference] |
| Issuer's own tokens held in treasury | Not an ASC 350-60 asset (criterion 6); generally nil cost basis [Inference] | Generally not recognized [Inference] |
| Employee or contractor token awards | ASC 710 or ASC 718 depending on terms | IFRS 2 or IAS 19 depending on terms |

The key analysis is **what the issuer has promised**: product delivery, cash, a variable number of units, future development efforts, or nothing. Marketing materials, white papers, smart contract code, and legal terms all inform that analysis.

#### 4.2 Simple Agreements for Future Tokens (SAFTs)

Investor funding before token delivery requires evaluating:

- whether the SAFT is a liability to deliver a variable number of tokens (fixed monetary amount settled in a variable number of units is typically a liability under ASC 480);
- whether it contains embedded features (discounts, caps, termination rights) that require derivative or fair value accounting;
- whether delivery depends on the issuer meeting a launch milestone, which affects probability and classification;
- the tax consequences for the issuer and investors.

#### 4.3 Worked Example: Utility Token Presale With Breakage

An issuer sells 10,000,000 tokens at $1.00 each ($10,000,000). Each token is redeemable for one dollar of platform services. Management estimates that 5% of tokens will never be redeemed. In Year 1, 6,000,000 tokens are redeemed.

Proportional recognition under ASC 606 breakage guidance (comparable to IFRS 15) uses the expected total redemptions of 10,000,000 × 95% = 9,500,000 tokens:

$$\text{Revenue}_{1}=\text{Contract Liability}\times\frac{\text{Tokens Redeemed}}{\text{Expected Total Redemptions}}=10{,}000{,}000\times\frac{6{,}000{,}000}{9{,}500{,}000}\approx 6{,}315{,}789$$



```
Presale
  Dr Cash                           10,000,000
    Cr Contract liability - tokens             10,000,000
Year 1 redemptions and breakage
  Dr Contract liability              6,315,789
    Cr Revenue                                  6,315,789
```

The recognized revenue per redeemed token (about $1.0526) exceeds the redemption value because breakage is recognized in proportion to redemption. The breakage estimate is constrained to avoid significant reversal. A change from 5% to 10% breakage accelerates revenue recognition, which makes the assumption a forensic focus.

#### 4.4 Burns, Buybacks, and Treasury Activity

- Burning tokens that carry a redemption or delivery obligation extinguishes the related liability only if the legal obligation is released.
- Buybacks of tokens the issuer has sold may reduce an obligation, create a gain or loss, or be a nonevent for tokens carrying no obligation. The analysis follows the underlying rights.
- Token reserves held for ecosystem grants, incentives, or future distributions are generally unrecognized until distributed, with costs recognized when the underlying service or obligation is incurred [Inference].

---

### 5. Wrapped, Receipt, Liquidity Pool, and Liquid Staking Tokens

These tokens give the holder a claim to, or evidence of, a position in another crypto asset held by a custodian, smart contract, or protocol. Accounting questions include:

1. **Scope and measurement:** whether the token is in scope of the crypto asset guidance (US GAAP) or is an intangible, financial asset, or other instrument (IFRS), depending on the holder's enforceable rights.
2. **Derecognition of the underlying:** whether depositing the underlying asset into a wrapper, pool, or staking contract transfers control.
3. **Risk exposure:** smart contract risk, bridge hack risk, custodian risk, slashing risk, de-pegging between the wrapped token and the underlying.
4. **Concentration and disclosure:** protocol, custodian, and chain concentrations.

**FASB developments.** FASB tentatively decided to expand ASC 350-60 to include wrapped and receipt tokens, and to clarify when loaned or otherwise transferred crypto intangible assets are derecognized. At its August 19, 2026 meeting, the Board continued deliberations on crypto lending and other transfers, directed staff to draft a proposed ASU, and these tentative decisions do not yet change US GAAP. Under the tentative approach, if a transfer qualifies as a crypto asset lending transaction, the lender would not derecognize the crypto asset that was lent. Lending transactions would not be subject to the ASC 606 control guidance but would be addressed by other guidance. For other transfers, the Board tentatively affirmed continued use of the ASC 606 control model to determine when a crypto intangible asset is transferred. [Verify the status of the proposed ASU before applying.] [fasb makes progress crypto asset transfers project +4](https://kpmg.com/us/en/frv/reference-library/2026/fasb-makes-progress-crypto-asset-transfers-project.html)

Until final guidance issues, entities document policies for wrapped tokens, liquid staking tokens, and lent assets, applying a control analysis, and disclose judgments.

---

### 6. Tokenized Real-World Assets and Tokenized Deposits

**Principle: account for the underlying rights, not the technology.**

| Tokenized item | Accounting lens |
| --- | --- |
| Tokenized money market or Treasury fund share | Investment in a fund or debt security; ASC 321, ASC 320, ASC 946 (investment company), or IFRS 9 |
| Tokenized equity or bond | The security (ASC 320, ASC 321, IFRS 9, IAS 28) |
| Tokenized deposit | Deposit asset of the holder; deposit liability of the bank (ASC 942, IFRS 9) |
| Tokenized receivable or invoice | Receivable (ASC 310, ASC 326, IFRS 9) |
| Tokenized real estate or commodity interest | Underlying ownership interest or contractual right; judgment on whether the holder owns the asset, a beneficial interest, or a claim on an issuer |

A paper prepared for the October 2026 IFRS Foundation ASAF meeting summarizing FASB activity lists derecognition for certain transfers, measurement of wrapped tokens and other assets outside the new scope, tokenized real-world assets, and token issuer accounting as topics under discussion. These are areas where requirements may change. [ifrs](https://www.ifrs.org/content/dam/ifrs/meetings/2026/october/asaf/ap7b-cryptoassets-fasb.pdf)

**Forensic note:** tokenized assets can introduce a gap between the on-chain record and the legal register of ownership. Confirm which record controls in a dispute, how transfers are legally effective, and whether the issuer's register reconciles to chain balances.

---

### 7. Custody Obligations

#### 7.1 Legal Structure Drives Accounting

Whether a provider holds customer crypto as a **custodian (bailee)** or takes **title** (a debtor or borrower of the assets) determines what is on the balance sheet and who bears insolvency risk.

| Feature | Custody (bailment) | Title transfer (lending or "earn" style) |
| --- | --- | --- |
| Legal title | Remains with the customer | Passes to the provider |
| Provider's use rights | None without consent | Provider may use, lend, or pledge |
| Customer's claim | Ownership of specific or identified assets (subject to omnibus arrangements) | Unsecured claim for return of equivalent assets |
| Insolvency position | Customer assets generally outside the estate where segregation and title are clear | Customer is an unsecured creditor |
| Balance sheet | Typically off balance sheet, with contingent liability analysis | On balance sheet: asset and corresponding obligation |

Terms of service, account agreements, and actual practice must be read together. Several platform failures turned on contract language transferring title, and on commingling that contradicted the segregation promised to customers.

#### 7.2 Accounting for Custodians Under US GAAP

**SAB 121 and SAB 122.** For SEC registrants, SAB 121 had required a liability and a corresponding asset for crypto assets safeguarded for platform users. The SEC rescinded SAB 121 through SAB 122 on January 23, 2025. SAB 122 directs entities to assess whether to recognize a liability for the risk of loss by applying contingency guidance, rather than recording the full value of custodied assets. These bulletins apply only to SEC registrants, and disclosure requirements about safeguarding obligations remain, including those under Items 101, 105, and 303 of Regulation S-K. [ankura](https://ankura.com/insights/sec-rescinds-crypto-accounting-rule-what-it-means-for-money-transmitters-and-digital-asset-custody)

Resulting approach:

1. **Determine control and title.** If the entity has legal title or the right to use the assets, recognize the crypto asset (within ASC 350-60 scope if criteria are met, otherwise per other GAAP) and a corresponding obligation to return it.
2. **If the entity is a true custodian (no title, no use right),** keep the assets off balance sheet.
3. **Assess loss contingencies (ASC 450-20).** Recognize a liability if a loss from safeguarding failures (hack, insider theft, key loss, operational error) is probable and reasonably estimable. Disclose if a loss is reasonably possible.
4. **Evaluate insurance and recoveries** separately: recognize a recovery receivable only when probable, and not in excess of the loss recognized.
5. **Disclose** the nature of the custody arrangement, assets held (by type, in aggregate or by significant asset), the control framework, and risks.

```mermaid
flowchart TD
    A["Entity holds or controls crypto for clients"] --> B{"Does legal title or a right to use the assets pass to the entity?"}
    B -- Yes --> C["On balance sheet: recognize asset and obligation to return; assess measurement, embedded derivatives, rehypothecation, and concentration disclosures"]
    B -- No --> D{"Does the entity control keys and operate safeguarding?"}
    D -- No --> E["Administrative role: disclose; assess agency, operational, and legal risk"]
    D -- Yes --> F["Off balance sheet custody: assess loss contingency under ASC 450-20 or IAS 37"]
    F --> G{"Loss probable and estimable?"}
    G -- Yes --> H["Recognize liability; recognize probable insurance recovery separately"]
    G -- No --> I["Disclose if reasonably possible; otherwise monitor"]
```

#### 7.3 Accounting for Custodians Under IFRS

IFRS has no equivalent of SAB 121. The custodian assesses whether the assets meet the definition of an asset (control and future economic benefits, per the *Conceptual Framework*). A pure safekeeping role generally results in off-balance-sheet treatment with an assessment of provisions (IAS 37) for obligations to indemnify clients and IFRS 9 for financial guarantee-like commitments. If the entity can use the assets, they are recognized along with an obligation to return them. Disclose key judgments (IAS 1.122) and risk exposure.

#### 7.4 Custody Revenue

- Fees based on assets under custody (AUC) are variable consideration that fluctuates with market value. Practice commonly recognizes the fee as the uncertainty resolves each period, often by allocating variable fees to the period to which they relate (series guidance) [Inference].
- Principal-versus-agent analysis applies where the custodian uses sub-custodians. Control of the service before transfer determines gross versus net presentation.
- Staking-as-a-service fees and transaction fees follow ASC 606 or IFRS 15 principles. Whether the custodian controls underlying rewards determines gross versus net recognition.

#### 7.5 Worked Example: Custody Loss With Insurance

A custodian holds $800 million of client assets in a bailment arrangement (off balance sheet). A hot-wallet theft of $12 million occurs before year-end, and the custody agreement obliges the custodian to make clients whole. An insurance policy is expected to pay $5 million, and recovery is probable.



```
Dr Loss on custody incident               12.0   (USD millions)
  Cr Customer reimbursement liability              12.0
Dr Insurance recovery receivable           5.0
  Cr Insurance recovery (offset to loss)            5.0
```

Net pre-tax effect = 12.0 − 5.0 = $7.0 million. The recovery is recognized only because it is probable, and gross presentation of the liability and receivable is generally required unless offsetting criteria are met. Disclosures include the nature of the event, the insurance limits and exclusions, and remediation steps.

**Example: title passes (earn-type program).** A provider receives 100 BTC from customers under terms transferring title and permitting use, when BTC trades at $65,000.



```
Dr Crypto assets (BTC)                   6,500,000
  Cr Customer crypto obligation                   6,500,000
```

The asset is subsequently measured per applicable crypto asset guidance, and the obligation to deliver crypto is remeasured on a policy basis [Inference: practice has been diverse; consider embedded derivative analysis]. Concentration, counterparty, and rehypothecation disclosures apply.

#### 7.6 Regulatory Custody Landscape (US)

| Regime | Key features |
| --- | --- |
| Investment Advisers Act custody rule | Advisers with custody of client assets must use a qualified custodian |
| Investment Company Act custody rules | Funds must hold assets with permitted custodians |
| Broker-dealer customer protection (Exchange Act Rule 15c3-3) | Segregation and reserve requirements for customer assets held by broker-dealers |
| Bank and trust custody | OCC and state banking regulators supervise bank and trust company custody activities |
| GENIUS Act-related custody | The OCC's final rule covers three categories: permitted payment stablecoin issuers, foreign issuers, and custody services that OCC-supervised banks provide around stablecoin reserves and token holdings. [tech-insider](https://tech-insider.org/occ-genius-act-stablecoin-rule-jan-2027-2026/) |

**SEC proposal (October 2026).** On October 1, 2026, the SEC proposed amendments to the custody rules that would expressly permit registered advisers, registered funds, and business development companies to use state trust companies for crypto custody, and would allow advisers to self-custody client crypto assets where no qualified custodian is available, subject to additional safeguarding conditions and board oversight for regulated funds. Self-custody would be allowed only for crypto assets that no qualified custodian will hold, and only if the adviser alone holds the keys. This is a proposal, not final. [sullcrom](https://www.sullcrom.com/insights/memo/2026/October/SEC-Proposes-Significant-Custody-Rule-Changes-Crypto-Other-Assets)[crokefairchild](https://crokefairchild.com/2026/10/sec-proposes-crypto-custody-rules-for-investment-advisers-and-regulated-funds/)

#### 7.7 Key Custody Control Domains

- **Key management:** multi-signature or multi-party computation schemes, hardware security modules, hot, warm, and cold wallet tiers, quorum rules, and key ceremonies with dual control.
- **Segregation:** separate wallets per client versus omnibus accounts, with a client ledger reconciled to wallet balances daily.
- **Reconciliation:** automated on-chain balance retrieval compared with the client ledger, by asset and by wallet.
- **Rehypothecation controls:** prohibition or explicit client consent, with technical enforcement.
- **Insurance:** crime and specie coverage, sublimits for hot wallets, exclusions for insider acts.
- **Independent assurance:** SOC 1 and SOC 2 reports, penetration testing, and proof-of-reserves attestations covering both assets and client liabilities.
- **Incident response and disclosure** procedures.

---

### 8. Controls, Audit, and Attestation

| Area | Risk | Audit or assurance procedure |
| --- | --- | --- |
| Issuer supply and liability | Unbacked minting, supply mismatch across chains | Reconcile on-chain supply by chain to the liability ledger; trace mint events to cash receipts |
| Reserve existence | Reserves not held or double-pledged | Direct confirmation from banks and custodians; trace repo and securities positions; verify segregation |
| Reserve composition and valuation | Ineligible assets, stale valuation | Compare holdings to eligibility criteria; independent pricing at the examination date |
| Redemption | Delays, selective honoring | Test redemption logs, timing, and fees against policy |
| Custody existence and rights | Assets not controlled or encumbered | On-chain snapshot at a stated block height, signed messages, confirmations, agreement review |
| Custody liabilities | Understated client claims | Reconcile client ledger totals to wallet holdings; analyze omnibus shortfalls |
| Loss contingencies | Unrecognized incidents or recoveries | Review incident logs, insurer correspondence, legal letters |
| Disclosure | Incomplete risk and judgment disclosure | Check against SAB 122 and Regulation S-K items (where applicable), ASC 450, IAS 1 |

Under the GENIUS framework as implemented by the OCC, the monthly reserve examination is performed by a registered public accounting firm, and issuers and their accounting firms may continue to use AICPA-based frameworks, but the criteria must reflect the Act and OCC requirements, including permitted reserve assets, reserve asset value calculation, and the monthly composition report format. [bpm](https://www.bpm.com/insights/occ-genius-act-final-rule-stablecoin-issuers/)

**Key Points**

- A reserve attestation typically covers reserves at a point in time. A custody or proof-of-reserves report is only meaningful if liabilities (client claims) are in scope.
- Examination and reporting dates matter. Temporary borrowing around a snapshot date can distort results.

---

### 9. Forensic Accounting Applications

#### 9.1 Stablecoin Reserve Analytics

$$\text{Reserve Shortfall}=\text{Tokens Outstanding}-\text{Verified Reserve Asset Value}$$



$$\text{Peg Deviation}=\frac{\text{Market Price}-1.00}{1.00}$$

**Illustrative code** (behavior simplified; real reviews require lot-level, chain-level, and counterparty-level data):

```python
from decimal import Decimal as D

# (face amount in USD millions, price per 1.00 face) for illustration
reserves = {
    "cash":           (D("50"),  D("1.000")),
    "tbills_le_93d":  (D("300"), D("0.998")),
    "overnight_repo": (D("150"), D("1.000")),
}
outstanding = D("500")

reserve_value = sum(face * price for face, price in reserves.values())
coverage = reserve_value / outstanding
same_day = (reserves["cash"][0] * reserves["cash"][1]
            + reserves["overnight_repo"][0] * reserves["overnight_repo"][1]) / outstanding

print(coverage)   # 0.9988  -> below 1.0000, escalate for review
print(same_day)   # 0.4     -> 40% same-day liquidity
if coverage < D("1"):
    print("Flag: reserve value below tokens outstanding")
```

#### 9.2 Custody Analytics

$$\text{Omnibus Shortfall}=\sum\text{Client Claims}-\text{Verified Wallet and Custodian Holdings}$$



$$\text{Implied Fee Rate}=\frac{\text{Custody Revenue}}{\text{Average AUC}}$$

Compare the implied fee rate with the published fee schedule. Large deviations may point to overstated AUC, undisclosed fee arrangements, or revenue recognition errors.

#### 9.3 Schemes and Red Flags

| Scheme | Description | Indicators and procedures |
| --- | --- | --- |
| Unbacked or under-reserved issuance | Minting tokens without matching reserves | Mint events without cash receipts; reserve confirmations that differ from attestations; supply growth inconsistent with deposits |
| Misrepresented reserves | Claims of cash and Treasuries while holding riskier or related-party assets | Compare marketing statements to bank and custodian confirmations; examine related-party loans and commercial paper; review attestation scope and timing |
| Double-pledged or encumbered reserves | Same assets counted for multiple purposes | Trace pledges, liens, repo agreements; direct confirmation of encumbrances |
| Snapshot manipulation | Temporary borrowing to inflate reserves or proof-of-reserves | Review flows around snapshot dates; require liabilities-side coverage |
| Commingling and misappropriation of customer assets | Client assets used for proprietary trading or affiliate funding | Trace outflows from custody wallets to affiliates; compare client ledger to wallet balances; read terms of service against actual use |
| Title-transfer terms hidden in custody-like products | Customers believe assets are segregated but legal terms transfer title | Compare account terms, marketing, and disclosures; identify yield or "earn" features |
| Hidden redemption friction | Fees, minimums, delays, or whitelisting that limit practical redemption | Test redemption logs; review terms and complaints |
| Wash trading and peg support games | Artificial volume or price support | Compare exchange-reported volume to on-chain flows and order-book depth |
| Weak key controls and insider theft | Single points of failure, shared credentials | Review key ceremony records, access logs, and segregation of duties |
| Unrecognized loss contingencies | Hacks or losses not disclosed or accrued | Review incident reports, insurance claims, legal letters, and subsequent withdrawals |
| Bridge and wrapped token insolvency | Wrapped tokens unbacked after bridge compromise | Verify underlying holdings in bridge contracts; compare wrapped supply to locked assets |

Publicly reported episodes illustrate these patterns, including the 2022 collapse of the Terra algorithmic stablecoin, regulatory actions about statements on stablecoin reserves, and the 2022 bankruptcies of crypto lenders and exchanges in which customer assets were treated as part of the estate or were commingled. Consult court records, regulatory orders, and examiner reports for specific facts.

#### 9.4 Tracing and Evidence

- Fiat-backed stablecoins are often issued from addresses controlled by the issuer, and some tokens include **freeze or blacklist functions**. Analysts can trace flows through issuer-controlled addresses and identify points where freezes or redemption requests occurred.
- Cross-chain flows and bridges complicate tracing. Supply must be reconciled per chain and across bridge contracts.
- Attribution from blockchain analytics is probabilistic and requires corroboration from bank records, KYC data, agreements, and communications.
- For custody and reserve claims, require independent proof of control (signed messages from addresses, test transfers witnessed by the examiner), snapshots at a stated block height and timestamp, and direct confirmations from banks and custodians.

---

### 10. Disclosure Checklists

| Role | Key disclosures |
| --- | --- |
| Stablecoin issuer | Tokens outstanding by chain; liability measurement; reserve composition, fair value, restrictions, and concentrations; redemption terms and history; reserve examination reports; yield-related and distribution arrangements; regulatory status and capital requirements; judgments on consolidation of reserve vehicles |
| Stablecoin holder | Classification policy (cash equivalent, financial asset, other); issuer identity and redemption terms; concentration and credit risk; valuation and credit loss estimates; events such as depegs and redemption suspensions |
| Token issuer | Nature of token rights; contract liability and breakage assumptions; SAFT terms and classification; related-party holdings (ASC 850, IAS 24); token reserves and distribution policy; legal and regulatory risks |
| Custodian | Nature and amount of assets held for others (by type or in aggregate); custody model and control framework; loss contingency assessment and any recognized amounts; insurance coverage and limitations; rehypothecation and use of client assets; sub-custodian reliance; key events and incidents |
| Lender or entity transferring assets | Amounts lent or pledged; counterparties and concentrations; derecognition judgments; collateral and legal protections |

---

### 11. Current and Pending Developments

The items below reflect information available through early November 2026. They include proposals and tentative decisions that may change, and should be re-verified before reliance.

- **GENIUS Act implementation.** The OCC issued a final rule on October 21, 2026, requiring segregated one-to-one reserves, generally two-business-day redemption, and a prohibition on paying yield solely for holding a token. The OCC is the first federal banking agency to finalize a rule under the Act, and the final rule relaxed several proposed requirements, including eliminating the rebuttable presumption on yield, while adding obligations such as reserve stress testing and, where necessary, reserve buffers. Other agencies have separate proposals and rules, so the framework applicable to a given issuer depends on its charter and regulator. [legal500](https://www.legal500.com/intelligence/united-states/finance-and-banking/occ-finalizes-genius-act-rules-for-payment-stablecoin-issuers)[wilmerhale](https://www.wilmerhale.com/en/insights/client-alerts/20261027-occ-finalizes-genius-act-rule-for-permitted-payment-stablecoin-issuers-easing-several-key-proposed-requirements-and-raising-new-issues)
- **Custody.** The SEC's October 1, 2026 proposal would expressly permit state trust companies as custodians of crypto for advisers and regulated funds and allow conditional adviser self-custody. SAB 122 remains the SEC staff accounting position for custodians that are SEC registrants. [sullcrom](https://www.sullcrom.com/insights/memo/2026/October/SEC-Proposes-Significant-Custody-Rule-Changes-Crypto-Other-Assets)
- **FASB cash equivalents proposal.** The proposed ASU issued August 18, 2026, to Topic 230 has a comment deadline of November 19, 2026. [deloitte](https://dart.deloitte.com/USDART/home/news/all-news/2026/aug/fasb-disclosures-cash-equivalents-clarifications-evaluation-certain-digital-assets)
- **FASB crypto transfers project.** The Board has directed staff toward a proposed ASU on scope expansion (wrapped and receipt tokens), lending, and derecognition. These tentative decisions do not yet change US GAAP. [accountingtoday](https://www.accountingtoday.com/opinion/the-token-has-been-transferred-but-has-the-asset-left-the-balance-sheet)
- **IASB.** No crypto-specific IFRS requirements have been issued, and the IASB's work on intangible assets and related topics continues. [Verify current IASB agenda and any decisions.]

**Key Points**

- Entities should document policies now for stablecoin holdings, wrapped and receipt tokens, lending, and custody, and be ready to update when final guidance issues.
- Tentative decisions and proposals should not be applied as if they were authoritative.

---

**Conclusion**

Stablecoins, tokens, and custody obligations share one analytical principle: the accounting follows the legal and economic rights attached to the asset, not the technology that records it. For stablecoin issuers, the core issues are the liability for tokens outstanding, segregated reserve assets and their valuation, redemption mechanics, reserve income, and the regulatory and attestation framework now taking shape under the GENIUS Act. For holders, a redeemable stablecoin falls outside the US GAAP crypto asset fair value guidance and is assessed as a financial instrument, a cash equivalent under policy, or another asset, with IFRS pointing to IFRS 9 and IAS 7. Token issuers must determine what has been promised and apply revenue, liability, derivative, or equity guidance accordingly, with breakage and classification assumptions as key estimates. Custodians must distinguish true safekeeping from arrangements in which title or use rights pass, assess loss contingencies for safeguarding failures, and disclose their control frameworks. In forensic work, the highest-value procedures are reconciling on-chain supply to liabilities, independently confirming reserve and custody holdings, testing that proof-of-reserves coverage includes liabilities, reading legal terms against actual practice, tracing flows with explicit confidence levels, and testing loss contingency and disclosure completeness. All thresholds, effective dates, and the status of pending rules and standards should be confirmed against current authoritative sources.

**Related Topics**

- GENIUS Act reserve, redemption, and bankruptcy-priority provisions
- Stablecoin issuer consolidation of reserve vehicles and money market funds
- Cash equivalent assessment under ASC 230 and IAS 7 for digital assets
- ASC 350-60 scope criteria and treatment of wrapped, receipt, and liquid staking tokens
- Crypto lending, collateralization, and derecognition (ASC 606 control model and FASB's transfer project)
- SAB 122, ASC 450-20 loss contingencies, and custodian disclosures
- IFRS 9 SPPI analysis and IAS 37 provisions for custodians
- SAFT, token presale, and utility token accounting under ASC 480, ASC 815, and ASC 606
- Proof-of-reserves, SOC reporting, and reserve examination engagements
- Blockchain analytics, stablecoin tracing, and freeze mechanisms in investigations
- Tokenized money market funds, tokenized deposits, and real-world asset accounting
- Unclaimed property and escheat considerations for digital asset balances