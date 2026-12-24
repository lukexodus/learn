## SPAC Structures, Warrants, and Redeemable Shares


### Overview

A **Special Purpose Acquisition Company (SPAC)** is a shell company with no operations. It raises capital in an initial public offering (IPO) in order to acquire a private operating company, usually within a fixed period (typically 18 to 24 months, with exchange rules capping the total at 36 months). The acquisition is called the **initial business combination**, or **de-SPAC transaction**. Investor cash is held in a **Trust Account** until the deal closes or the SPAC liquidates.

Three features drive most of the accounting, valuation, and forensic issues:

1. **Redeemable shares.** Public shareholders can redeem their shares for a pro rata share of the trust, which makes the shares equity-like but not permanent equity.
2. **Warrants.** These are bundled into IPO units and issued separately to the sponsor. Their terms often determine whether they are liabilities or equity.
3. **The sponsor "promote."** Founder shares are bought for a nominal sum and convert into roughly 20% of post-IPO shares, which creates incentive conflicts.

**Key Points**

- Redeemable public shares are classified as temporary (mezzanine) equity under ASC 480-10-S99-3A. This typically produces a stockholders' deficit on the SPAC's balance sheet.
- Warrants are classified as liabilities or equity under ASC 815-40. The April 2021 SEC Staff Statement on SPAC warrants triggered a wave of restatements.
- The sponsor's economics are positive at almost any deal outcome. Public investors' economics depend on redemption rights, which act as a free option.
- Regulatory frameworks, tax law, and market practice evolve. Behavior and requirements may vary by jurisdiction, period, and charter terms.

---

### Structural Anatomy

#### Parties and Instruments

| Element | Description | Accounting relevance |
| --- | --- | --- |
| Sponsor | Entity that forms the SPAC, funds at-risk capital, and sources the deal | Related-party transactions, conflicts, support agreements |
| Founder shares (Class B or founder common) | Bought for a nominal amount (often $25,000). Convert into Class A on a 1:1 basis, subject to anti-dilution adjustments, at the business combination | Equity. Not redeemable. Forfeiture and transfer terms may trigger ASC 718 or SAB Topic 5.T analysis |
| Units | One Class A share plus a fraction of a warrant (1/2, 1/3, or 1/4) sold at $10.00 | Proceeds allocated between shares and public warrants |
| Public shares (Class A) | Redeemable for a pro rata share of the trust | Temporary equity |
| Public warrants | Exercisable for one Class A share at $11.50 | Equity or liability depending on terms |
| Private placement warrants | Sold to the sponsor at the IPO to fund costs and trust overfunding | Often liabilities. Usually valued with Level 3 inputs |
| Trust Account | Proceeds invested in U.S. Treasuries of 185 days or less, or in money market funds meeting Rule 2a-7 | Restricted, non-current investment. Interest income |
| Underwriters | Receive upfront fees (often 2%) and deferred fees (often 3.5%) payable only on closing | Offering costs. Deferred fee liability |
| PIPE and FPA investors | Additional capital committed at the de-SPAC | Possible derivative or liability accounting |

#### Typical Terms (Illustrative, Not Universal)

| Term | Typical range |
| --- | --- |
| Unit price | $10.00 |
| Trust funding per public share | $10.00 to $10.30 (overfunded trusts became common in 2021 and later) |
| Sponsor promote | 20% of post-IPO shares (equals 25% of public shares) |
| Warrant exercise price | $11.50 per share |
| Warrant term | 5 years from the business combination |
| Company redemption trigger (warrants) | $0.01 per warrant when the share price is at least $18.00 for 20 of 30 trading days |
| Search period | 18 to 24 months, extendable by shareholder vote |
| Administrative support fee | Around $10,000 per month to the sponsor |

#### Lifecycle

```mermaid
flowchart TD
    A["Sponsor forms SPAC and buys founder shares"] --> B["IPO of units: Class A share plus fraction of warrant"]
    B --> C["Proceeds placed in Trust Account"]
    B --> D["Private placement warrants sold to sponsor"]
    C --> E["Search period: typically 18 to 24 months"]
    E --> F{"Target identified by deadline?"}
    F -- "Yes" --> G["Merger agreement, PIPE, FPAs"]
    G --> H["Registration statement and shareholder meeting"]
    H --> I{"Shareholder vote and redemption window"}
    I -- "Approved" --> J["Close de-SPAC: pay redemptions, release remaining trust cash"]
    I -- "Not approved" --> K["Terminate deal"]
    F -- "No" --> L{"Extension vote or liquidation"}
    K --> L
    L -- "Extend" --> E
    L -- "Liquidate" --> M["Public shares redeemed from trust; founder shares and private warrants expire worthless"]
    J --> N["Combined company: reverse recapitalization accounting is typical"]
```

#### Sources and Uses Example

Assume a SPAC with these terms:

- 20,000,000 units at $10.00, for IPO proceeds of $200,000,000.
- Each unit has one Class A share and one-half of a public warrant, so 10,000,000 public warrants.
- Trust funded at $10.10 per share, or $202,000,000.
- Founder shares equal to 25% of public shares, or 5,000,000 shares, bought for $25,000.
- 8,000,000 private placement warrants sold at $1.00, for $8,000,000.
- Upfront underwriting of 2% ($4,000,000), deferred underwriting of 3.5\% ($7,000,000), and other offering costs of $600,000.

| Sources | Amount | Uses | Amount |
| --- | --- | --- | --- |
| IPO proceeds | $200,000,000 | Trust Account | $202,000,000 |
| Private placement | $8,000,000 | Upfront underwriting fee | $4,000,000 |
| Founder shares | $25,000 | Other offering costs | $600,000 |
|  |  | Cash held outside trust | $1,425,000 |
| **Total** | **$208,025,000** | **Total** | **$208,025,000** |

The deferred underwriting fee of $7,000,000 is a liability. It is paid from the trust only if the business combination closes.

---

### Redeemable Shares

#### Legal and Economic Mechanics

- **Redemption right.** Public shareholders can redeem at the business combination, or at an extension vote, for a pro rata share of the trust. The redemption price is the trust balance (including interest, less permitted tax and working capital withdrawals) divided by public shares outstanding.

$$RV = \frac{T - W}{N_{public}}$$

Here $T$ is the trust balance, $W$ is permitted withdrawals, and $N_{public}$ is the number of public shares outstanding.

- **Vote independence.** Holders can generally redeem whether they vote for or against the deal, or do not vote at all. This decouples economic exposure from governance.
- **Excess share limit.** Charters often restrict any shareholder, or group acting together, from redeeming more than 15% of the public shares without SPAC consent. This limits blocking tactics.
- **Sponsor waivers.** The sponsor and directors waive redemption rights on founder shares and, typically, on public shares they hold. They also waive the right to liquidating distributions from the trust on founder shares.
- **Liquidation.** If no deal closes by the deadline, public shares are redeemed from the trust. Founder shares and private warrants expire worthless, and public warrants typically expire worthless as well.
- **Extensions.** Shareholders vote on a charter amendment to extend the deadline, and redemption rights are triggered again. The sponsor may deposit extension funds into the trust or offer non-redemption incentives.
- **Redemptions as a free option.** A public investor holding a unit can redeem the share at roughly the trust value and keep the warrant. Arbitrage-oriented holders did this at scale, and redemption rates frequently exceeded 80% on 2022 to 2023 deals [Unverified; varies by data source].

#### Accounting: Temporary Equity

**Authoritative basis.** ASC 480-10-S99-3A (the SEC staff's guidance on redeemable equity securities) requires equity securities redeemable at the holder's option, or upon events not solely within the issuer's control, to be classified outside permanent equity.

Historically, many SPACs classified only the portion of Class A shares that kept net tangible assets above $5,000,001 as temporary equity and the rest as permanent equity. Following SEC staff comments in 2021, SPACs concluded that **all** public shares are temporary equity. The initial business combination requires a shareholder vote, so redemptions are not solely within the SPAC's control.

**Measurement.**

1. At IPO, initially record Class A shares at the proceeds allocated to them, less allocated offering costs and any amounts allocated to liability-classified instruments.
2. Remeasure the carrying amount to the redemption value. The SEC staff guidance permits either accreting immediately as incurred or accreting over the period until the earliest redemption date. Most SPACs remeasure immediately.
3. Record accretion against additional paid-in capital (APIC) first, then accumulated deficit.

The effect is that the SPAC's permanent equity is often negative, which is a stockholders' deficit, even though the SPAC holds trust assets.

$$\text{Accretion} = RV_{total} - \text{Carrying amount before accretion}$$

**Subsequent remeasurement.** Each period, the carrying amount is adjusted for trust earnings to reflect the redemption value. Redemptions reduce temporary equity at the redemption price.

#### Earnings per Share

SPACs commonly present two classes of earnings per share (EPS):

- Class A (redeemable) and Class B (non-redeemable founder shares).
- Both participate pro rata in earnings under the two-class method. Common practice allocates net income or loss, including the effect of accretion, pro rata based on weighted-average shares, which produces the same EPS for each class.
- Some entities treat accretion as a deemed dividend, which changes the numerator. [Inference: practice varies, so check the policy disclosed.]
- Warrants are typically excluded from diluted EPS when anti-dilutive. Under the treasury stock method, warrants out of the money at the average price do not add shares.

#### Trust Account Accounting

- Trust investments are classified as held-to-maturity or trading securities under ASC 320. Many SPACs elect trading, with fair value changes in earnings. Money market fund holdings are measured at net asset value.
- Trust assets are presented as non-current "Investments held in Trust Account" because of their restricted use.
- In the statement of cash flows, deposits into the trust and withdrawals for redemptions are investing activities. Redemption payments are financing activities.
- A Delaware-domiciled SPAC is taxed on interest income net of deductible franchise taxes. A Cayman SPAC generally has no income tax [Inference: verify facts for each SPAC].

**Trust roll-forward.**

$$T_{end} = T_{beg} + I + D_{ext} - W_{tax} - W_{ops} - R$$

Here $I$ is interest income, $D_{ext}$ is sponsor extension deposits, $W_{tax}$ and $W_{ops}$ are permitted withdrawals, and $R$ is redemptions.

#### Excise Tax on Redemptions

The Inflation Reduction Act of 2022 introduced a 1% excise tax on certain stock repurchases by covered corporations after December 31, 2022. For a SPAC:

- The tax applies to the fair market value of shares redeemed in a year, net of the fair value of shares issued in that year, with a $1,000,000 de minimis threshold.
- Redemptions in a complete liquidation are exempt, subject to Treasury guidance on timing.
- The liability is recorded when the redemption occurs and charged to equity (APIC or accumulated deficit) as a cost of the redemption. SPAC disclosures commonly state that trust funds will not be used to pay the tax.
- Treasury regulations address several SPAC-specific scenarios. Consult current guidance.

**Example.** An extension vote triggers redemption of $100,000,000 of shares with no offsetting issuance. The liability is $0.01 \times \$100{,}000{,}000 = \$1{,}000{,}000$, which is funded from the SPAC's operating cash or sponsor loans rather than the trust.

---

### Warrants

#### Standard Terms

- **Exercisability.** Usually 30 days after the business combination, with a registration statement for the underlying shares required to be effective. If not, holders can exercise on a cashless basis.
- **Expiration.** Five years after the business combination, or earlier upon redemption or liquidation.
- **Redemption by the company.** Typically at $0.01 per warrant if the share price is at least $18.00 for 20 of 30 trading days. A second tier often allows redemption at $0.10 when the price is at least $10.00 and below $18.00, with a cashless exercise table that determines shares received.
- **Private warrants.** Often exercisable on a cashless basis, and not redeemable by the company while held by the sponsor or permitted transferees. These terms differ from the public warrants.
- **Amendments.** Changes adverse to public warrant holders typically need approval by a specified percentage of warrants, commonly 50% to 65%.
- **Price adjustments.** If the SPAC issues shares for capital raising below $9.20 (with specified conditions), the exercise price and the $18.00 trigger reset by formula.

#### Classification

**Background.** In April 2021, the SEC staff issued a statement on accounting and reporting considerations for warrants issued by SPACs. Two provisions were identified as leading to liability classification under ASC 815-40 (the guidance on contracts in an entity's own equity):

1. **Tender offer provisions.** If a tender offer is accepted by more than 50% of holders of the shares, all warrant holders are entitled to cash on specified terms. The settlement amount can differ depending on who holds the underlying shares, which prevents the warrant from being indexed to the entity's own stock.
2. **Holder-dependent terms.** Private warrants exercisable on a cashless basis or not redeemable when held by the sponsor, but with different terms once transferred, make the settlement amount depend on the characteristics of the holder. Such a feature is not an input to the fair value of a fixed-for-fixed option, so the instruments fail the indexation test.

Most public warrants were found to be equity-classified if the tender offer provision was absent or amended. Private warrants more often failed indexation.

**Decision flow.**

```mermaid
flowchart TD
    A["Warrant issued by SPAC"] --> B{"Within ASC 480 scope"}
    B -- "Yes" --> L1["Liability under ASC 480"]
    B -- "No" --> C{"Indexed to entity's own stock under ASC 815-40-15"}
    C -- "No: settlement depends on holder identity or other non fair value inputs" --> L2["Derivative liability: fair value through earnings"]
    C -- "Yes" --> D{"Meets equity classification conditions under ASC 815-40-25"}
    D -- "No: net cash settlement outside issuer control" --> L2
    D -- "Yes" --> E["Equity classified: measured at issuance, no remeasurement"]
```

**Consequences of liability classification.**

- Initial measurement at fair value, with the excess or shortfall relative to the proceeds recorded as described below.
- Remeasurement at fair value at every reporting date, with changes recorded in earnings. SPAC net income therefore swings with warrant prices, and gains or losses are non-cash.
- Offering costs allocated to liability-classified warrants are expensed immediately.
- Fair value hierarchy: public warrants with quoted prices are Level 1 once traded separately. Private warrants without observable inputs are Level 3.

**Proceeds versus fair value.** If private warrant proceeds exceed fair value, the excess is commonly recorded as a capital contribution (APIC). If fair value exceeds proceeds, the excess is generally a cost (expense or offering cost) depending on facts and substance [Inference: assess under ASC 718 or SAB Topic 5.T case by case].

**Restatement impact (2021).** Many SPACs restated financial statements for warrant classification, filed amended annual reports, and reported material weaknesses in internal control over financial reporting (ICFR) relating to complex financial instruments.

#### Valuation

Common approaches:

- **Black-Scholes-Merton** for private warrants, adjusted for terms such as the $18.00 redemption feature.
- **Monte Carlo simulation** or **binomial lattice** to capture the redemption trigger, which effectively caps the warrant value, and the probability of completing a business combination.
- **Quoted prices** once public warrants trade separately.

$$C = S_0 N(d_1) - K e^{-rT} N(d_2)$$



$$d_1 = \frac{\ln(S_0/K) + (r + \sigma^2/2)T}{\sigma\sqrt{T}}, \qquad d_2 = d_1 - \sigma\sqrt{T}$$

Here $S_0$ is the share price, $K$ is the exercise price, $r$ is the risk-free rate, $T$ is the term, and $\sigma$ is volatility. Plain Black-Scholes ignores the redemption feature and overstates value relative to a model that incorporates it.

**Judgmental inputs.**

- **Volatility.** Pre-merger volatility is usually unobservable. It is often estimated from comparable public companies or implied from public warrant prices.
- **Term.** Expected time to the business combination plus the five-year life.
- **Share price.** Often anchored to the trust value before a deal is announced, then to the market price afterward.
- **Probability of business combination.** Material to any warrant that is worthless on liquidation.

#### Related Instruments

| Instrument | Typical accounting analysis |
| --- | --- |
| Over-allotment option (underwriters) | Freestanding instrument. Often liability-classified under ASC 480, initially at fair value, with changes in earnings until exercise or expiry |
| Forward purchase agreements (FPAs) | Evaluated under ASC 480 and ASC 815-40. Often assets or liabilities at fair value |
| Working capital loans convertible into warrants (often at $1.50 per warrant) | Evaluate embedded conversion features. Bifurcation or fair value option may apply |
| Founder shares transferred to anchor investors | Fair value treated as an offering cost (SAB Topic 5.T), offset in equity |
| Founder shares transferred to directors or officers | Compensation under ASC 718, typically with performance-condition recognition deferred until the business combination closes |
| Non-redemption agreements at extension | Fair value of shares or benefits transferred may be recorded as a cost of the extension. [Inference: practice varies] |
| Deferred underwriting commission | Liability at closing. If underwriters waive it, the accounting depends on allocation between offering costs and other items |

---

### Worked Example: IPO Accounting

This example uses the terms from the sources and uses table. Assume:

- Public warrants: 10,000,000 with an allocated value of $6,000,000 and equity classification.
- Private warrants: 8,000,000 with a fair value of $0.90 each, or $7,200,000, and liability classification.
- Total offering costs: $4,000,000 upfront, $7,000,000 deferred, and $600,000 other, or $11,600,000.
- Costs are allocated by relative IPO proceeds: 3% to public warrants and 97% to Class A shares.

**Step 1. Allocate offering costs.**

| Allocation | Amount |
| --- | --- |
| To public warrants (charged to APIC) | $348,000 |
| To Class A shares (reduces temporary equity) | $11,252,000 |

**Step 2. Initial temporary equity.**

| Item | Amount |
| --- | --- |
| IPO proceeds | $200,000,000 |
| Less proceeds allocated to public warrants | ($6,000,000) |
| Less offering costs allocated to Class A | ($11,252,000) |
| Initial carrying amount | $182,748,000 |
| Redemption value (20,000,000 × $10.10) | $202,000,000 |
| **Accretion required** | **$19,252,000** |

**Step 3. Equity before accretion.**

| Item | Amount |
| --- | --- |
| Founder shares | $25,000 |
| Public warrants | $6,000,000 |
| Less offering costs to warrants | ($348,000) |
| Excess of private placement proceeds over warrant fair value ($8,000,000 − $7,200,000) | $800,000 |
| APIC before accretion | $6,477,000 |
| Accretion | ($19,252,000) |
| **Accumulated deficit after charging the balance of accretion** | **($12,775,000)** |

**Resulting balance sheet.**

| Assets | Amount | Liabilities and equity | Amount |
| --- | --- | --- | --- |
| Trust Account | $202,000,000 | Deferred underwriting fee | $7,000,000 |
| Cash outside trust | $1,425,000 | Private warrant liability | $7,200,000 |
|  |  | Class A subject to redemption | $202,000,000 |
|  |  | Stockholders' deficit | ($12,775,000) |
| **Total** | **$203,425,000** | **Total** | **$203,425,000** |

**Subsequent measurement.** Suppose the private warrant fair value falls to $0.70 at year end. The liability becomes $5,600,000, so the SPAC records a gain of $1,600,000 in earnings. Trust interest income also increases the trust and the temporary equity carrying amount through further accretion.

---

### De-SPAC Accounting

#### Reverse Recapitalization versus Acquisition

- **Typical treatment.** The target is the accounting acquirer, even though the SPAC is the legal acquirer. The SPAC is a shell and generally not a "business" under ASC 805, so the transaction is a **reverse recapitalization** (ASC 805-40 concepts). Net assets of the SPAC are recorded at carrying value, and **no goodwill or intangibles** are recognized.
- **Accounting acquirer indicators.** Voting interests after the combination, board composition, senior management, relative size, and the entity that initiated the deal.
- **Presentation.** The combined entity's historical financials are those of the target, retroactively adjusted for the exchange ratio. Net cash proceeds appear in financing activities.
- **Transaction costs.** Direct incremental costs are typically charged against APIC as a reduction of the proceeds. Costs not directly attributable are expensed.
- **Rare alternative.** When the SPAC is the accounting acquirer of a business, full acquisition accounting applies (goodwill, purchase price allocation, and acquisition costs expensed).

#### Other De-SPAC Instruments

- **Earnouts.** Additional shares issued to target holders or the sponsor on performance or price triggers. Under ASC 815-40 they are frequently liabilities at fair value, particularly if triggers include change-of-control adjustments. Evaluate each earnout on its terms.
- **Sponsor forfeiture or vesting.** Founder shares subject to forfeiture on price triggers may be liability- or equity-classified depending on the analysis.
- **Public and private warrants after closing.** They become warrants of the combined company. Liability-classified warrants are remeasured to fair value at the closing date. Amendments may support reclassification to equity at fair value on the modification date.
- **Warrant exchanges.** Offers to exchange warrants for shares are modifications. The difference in fair value is recognized under ASC 815-40 modification guidance.
- **PIPEs and convertible notes.** Evaluate for derivatives, embedded features, and discounts.
- **Tax receivable agreements and Up-C structures.** Additional liabilities and noncontrolling interests, where applicable.

---

### Regulatory and Legal Framework

- **SEC rules (adopted January 2024, effective mid-2024).** The final rules addressed SPAC IPO and de-SPAC disclosure and conduct [verify whether subsequent rulemaking or policy changes have modified these requirements]:
  - Enhanced disclosure about sponsor compensation, conflicts of interest, and dilution.
  - Target company named as a co-registrant on the de-SPAC registration statement.
  - Removal of the Private Securities Litigation Reform Act (PSLRA) safe harbor for forward-looking statements in SPAC offerings, so projections carry more liability exposure.
  - Enhanced disclosure of projections and the bases for them.
  - Clarification of underwriter status for certain SPAC IPO participants in the de-SPAC.
  - Financial statement requirements aligned with Regulation S-X.
  - Guidance on Investment Company Act status where a SPAC holds assets for an extended period.
- **Exchange listing rules.** Major U.S. exchanges require a business combination within 36 months of the IPO, with a minimum fair market value of the target relative to the trust.
- **Delaware fiduciary law.** *In re MultiPlan Corp. Stockholders Litigation* (Del. Ch. 2022) allowed claims that sponsor-controlled boards impaired redemption rights by failing to disclose material information. The decision exposed sponsors and directors to claims reviewed under an entire fairness standard.
- **Going concern.** Mandatory liquidation within 12 months of issuance commonly gives rise to substantial doubt about going concern under ASC 205-40.
- **Disclosure controls and ICFR.** Material weaknesses have commonly related to complex financial instruments, accruals, and related-party transactions.

---

### Forensic Accounting Perspective

#### Incentive Analysis: Sponsor versus Public Investor

Sponsor payoff at a given post-merger share price $P$:

$$\Pi_{sponsor} = N_F \cdot P + N_{PW} \cdot \max(P - K, 0) - C$$

Here $N_F$ is founder shares, $N_{PW}$ is private warrants, $K$ is the exercise price, and $C$ is the sponsor's capital at risk.

Using the earlier example ($N_F = 5{,}000{,}000$, $N_{PW} = 8{,}000{,}000$, $K = 11.50$, $C = 8{,}025{,}000$):

| Post-merger price | Sponsor payoff | Public holder (share only, vs $10.00 unit price) |
| --- | --- | --- |
| Liquidation | ($8,025,000) | Receives about $10.10 per share |
| $5.00 | $16,975,000 | (50%) |
| $10.00 | $41,975,000 | 0% |
| $15.00 | $94,975,000 | +50% |

The sponsor breaks even on founder shares alone at $C / N_F = 8{,}025{,}000 / 5{,000{,}000} = \$1.605$ per share. Sponsors therefore profit from completing nearly any deal, while public holders lose if the share price falls below the redemption value. This creates a **completion bias**, since the sponsor loses everything if no deal closes. The simplified table ignores lock-ups, forfeiture, earnout terms, and sponsor financing costs.

#### Net Cash per Share

Dilution and costs reduce the cash actually delivered to the combined company relative to the nominal $10.00 per share.

$$NCPS = \frac{T_{remaining} + PIPE - \text{Deferred fees} - \text{Transaction costs}}{N_{public\ remaining} + N_{founder} + N_{PIPE}}$$

**Example.** After 50% redemptions:

- Remaining trust: $101,000,000 (10,000,000 shares at $10.10).
- PIPE: $50,000,000 at $10.00, or 5,000,000 shares.
- Deferred underwriting fee: $7,000,000.
- Transaction costs: $15,000,000.
- Founder shares: 5,000,000.

$$NCPS = \frac{101 + 50 - 7 - 15}{10 + 5 + 5} = \frac{129}{20} = 6.45$$

The result is $6.45 per share, well below the $10.00 headline. Academic studies of SPAC mergers (for example, Klausner, Ohlrogge, and Ruan) have found that net cash per share is materially below the nominal $10.00, because of the promote, warrants, and fees [Unverified: confirm figures against the published studies].

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Warrant classification | Terms inconsistent with the classification chosen (holder-dependent features, tender offer provisions) | Misclassification, restatement risk |
| Warrant valuation | Volatility or probability assumptions that are unsupported or change without explanation | Earnings manipulation through Level 3 inputs |
| Trust interest income | Income does not reconcile to Treasury yields on the balance and dates | Misappropriation, misreporting, or unauthorized withdrawals |
| Related-party transactions | Consulting, administrative, or loan arrangements with sponsor affiliates beyond disclosed terms | Self-dealing, undisclosed compensation |
| Founder share transfers | Transfers to third parties without offering cost or compensation accounting | Understated costs |
| Extension arrangements | Non-redemption agreements, deposits, or side payments recorded inconsistently | Costs bypassing income or equity |
| Deferred fees and waivers | Underwriter waivers not reflected or poorly explained | Misstated liabilities and equity |
| Projections | De-SPAC projections far above historical results and then missed | Securities fraud exposure after loss of the PSLRA safe harbor |
| Target financials | Rapid revenue growth, related-party customers, weak controls | Target fraud, which the SPAC due diligence may have missed |
| ICFR | Repeated material weaknesses over complex instruments | Higher risk of misstatement |
| Going concern | Deadlines near expiration without realistic alternatives | Disclosure and recoverability issues |

#### Forensic Procedures

1. **Trust verification.** Confirm the balance and holdings directly with the trustee. Recompute interest as balance × yield × days / 365 and reconcile permitted withdrawals to tax computations and the charter.
2. **Share roll-forward.** Reconcile founder shares, public shares, redemptions, and conversions to transfer agent records and the charter. Verify that founder shares equal the stated percentage of post-IPO shares.
3. **Redemption testing.** Vouch redemption payments to transfer agent and trustee records. Confirm temporary equity carrying value equals redemption value after each event.
4. **Warrant classification review.** Read the warrant agreement. Test each provision against ASC 815-40 indexation and equity classification conditions, including tender offer terms, holder-dependent terms, and adjustment clauses.
5. **Valuation challenge.** Re-perform models with independent inputs. Test sensitivity to volatility and probability of closing.
6. **Related-party search.** Identify sponsor affiliates, officers, and directors. Trace payments out of operating cash and the trust. Review loans, notes, and consulting contracts.
7. **Sources and uses.** Rebuild the de-SPAC sources and uses and compare to the proxy or registration statement. Review how transaction costs were allocated between equity and expense.
8. **Projection testing.** Compare de-SPAC projections to actual results and to the target's historical growth, and review which data the sponsor relied on.
9. **Dilution reconstruction.** Compute net cash per share and fully diluted share count including warrants, earnouts, and converted notes.
10. **Excise tax and income tax.** Recompute the 1% excise tax liability, netting for share issuances, and check the timing of recognition.

#### Enforcement and Litigation Context

Examples cited in public records (verify details against primary sources):

- **Akazoo / Modern Media Acquisition Corp.** The target's reported business and revenues were alleged to be largely fabricated.
- **Stable Road / Momentus.** The SEC charged parties over misleading statements about the target's technology before the merger.
- **Digital World Acquisition Corp. (DWAC).** The SPAC settled with the SEC in 2024 over misrepresentations about merger discussions with its target. The reported penalty was $18,000,000.
- **MultiPlan.** Delaware litigation over impaired redemption rights, described above.

---

### Common Pitfalls

- Treating public warrants as equity without testing the full warrant agreement, including amendments after the IPO.
- Recording offering costs for liability-classified warrants in equity rather than expensing them.
- Failing to remeasure temporary equity for trust income and redemptions, so the carrying amount differs from the redemption value.
- Presenting EPS inconsistently across periods, for example mixing pro rata and deemed dividend approaches.
- Overlooking the excise tax liability at extension meetings.
- Using plain Black-Scholes for warrants with a redemption cap without testing the effect.
- Assuming goodwill arises in a de-SPAC where reverse recapitalization applies.
- Ignoring earnout and sponsor vesting terms that create liabilities.
- Relying on headline trust value per share and ignoring dilution from the promote, warrants, and costs.

---

### Conclusion

SPACs combine features of an IPO, a blind pool, and a forward-looking option on the target. Their accounting depends on the contractual terms of redeemable shares and warrants. All public shares are temporary equity, so SPAC balance sheets typically show a stockholders' deficit. Warrant classification turns on indexation and equity classification under ASC 815-40, and holder-dependent or tender offer provisions can force liability treatment and fair value volatility. In the de-SPAC, reverse recapitalization is typical, and earnouts and sponsor arrangements often require separate analysis. For forensic work, the key points are the sponsor's skewed incentives, the gap between nominal and net cash per share, the verification of the trust, and the reliability of Level 3 valuations and projections. Practice, regulation, and tax guidance continue to change, so confirm current requirements for any specific engagement.

---

### Related Topics

- ASC 815-40 indexation and equity classification in depth
- ASC 480 liabilities and mezzanine equity beyond SPACs
- Fair value measurement (ASC 820) and Level 3 valuation of derivatives
- Monte Carlo and lattice models for warrant valuation
- Reverse recapitalization and ASC 805 business definition analysis
- Earnout accounting and contingent consideration
- Excise tax on stock repurchases (IRC Section 4501) and SPAC liquidation scenarios
- SEC enforcement actions involving SPACs and projection liability
- Fiduciary duty litigation (MultiPlan) and redemption-right impairment claims
- PIPE, FPA, and structured financing accounting
- Going concern evaluation under ASC 205-40
- ICFR material weaknesses over complex financial instruments