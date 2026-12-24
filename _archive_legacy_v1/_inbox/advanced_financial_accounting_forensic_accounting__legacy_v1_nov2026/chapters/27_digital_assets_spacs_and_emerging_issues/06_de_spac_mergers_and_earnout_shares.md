## De SPAC Mergers and Earnout Shares


### Overview

A **de-SPAC transaction** is the initial business combination in which a Special Purpose Acquisition Company (SPAC), a listed shell holding public investors' cash in a Trust Account, combines with a private operating company (the **target**). The target becomes publicly listed through the SPAC. Public shareholders can redeem their shares for a pro rata share of the trust (see **Temporary equity**: redeemable shares are classified outside permanent equity under ASC 480-10-S99-3A). Redemptions therefore determine how much cash reaches the combined company.

**Earnout shares** are additional shares, or the right to receive them, that are issued or released only if post-closing conditions are met. The conditions are usually share-price milestones, and sometimes operating or regulatory milestones. They bridge valuation gaps between the target's holders, the sponsor, and public investors. They are also among the most judgmental and manipulation-prone items in de-SPAC accounting.

**Key Points**

- The usual accounting outcome is a **reverse recapitalization**. The target is the accounting acquirer, the SPAC is treated as a non-business shell, and no goodwill or acquired intangibles are recognized. Direct transaction costs are charged against equity.
- Under IFRS, the same fact pattern is typically analyzed under IFRS 2 and produces a non-cash **listing expense** in profit or loss.
- Earnout classification follows ASC 480, ASC 815-10, and ASC 815-40 (own-equity contracts), or ASC 718 when the recipient is providing services. Liability-classified earnouts are remeasured to fair value through earnings. A **falling** share price produces a **gain**.
- Earnout fair values usually require Monte Carlo simulation with Level 3 inputs (unobservable inputs under ASC 820).
- Earnouts alter incentives, because holders benefit from share-price milestones. Forensic review should test the terms, valuation, trigger measurement, and trading behavior around measurement windows.
- Requirements and practice vary by contract language, jurisdiction, reporting framework, period, and auditor judgment. Confirm against the current authoritative text for any specific engagement.

---

### De-SPAC Transaction Mechanics

#### Parties, Agreements, and Instruments

| Element | Role | Accounting or forensic relevance |
| --- | --- | --- |
| SPAC | Legal acquirer and listed registrant | Usually the accounting acquiree in a reverse recapitalization |
| Target | Private operating company | Usually the accounting acquirer. Its historical financials become the registrant's |
| Sponsor | Controls the SPAC and holds founder shares and private warrants | Conflicts of interest. Its payoff is positive at almost any closing price |
| Business combination agreement | Sets exchange ratio, conditions, covenants, termination rights, earnout terms | Primary source for classification analysis |
| Merger subsidiaries | Vehicles for forward or reverse triangular mergers | Determines legal survivor and tax treatment |
| Registration statement (Form S-4, or F-4 for a foreign private issuer) | Discloses the deal to shareholders, with a proxy statement for the vote | Source of projections, dilution tables, fairness opinions |
| PIPE investors | Buy new shares or convertible securities at closing | May involve discounts, side terms, or sponsor-affiliated investors |
| Forward purchase agreements (FPAs) and prepaid forward share arrangements | Commit investors to buy shares, or let them sell shares back for cash | Often derivatives. May reduce effective cash per share |
| Sponsor support agreement | Sponsor agrees to vote in favor, waive redemption and anti-dilution rights, and accept lock-ups or forfeiture | Source of sponsor earnout and vesting terms |
| Lock-up agreements | Restrict transfers by sellers and sponsor, often with price-based early releases | Valuation inputs for marketability discounts |
| Transfer agent and trustee | Process redemptions and release trust cash | Independent source for forensic reconciliation |

#### Transaction Structures

| Structure | Description | Comment |
| --- | --- | --- |
| Reverse triangular merger | A merger subsidiary of the SPAC merges into the target. The target survives as a subsidiary | Common, because target contracts and permits generally remain in place |
| Forward triangular merger | The target merges into a SPAC subsidiary | Less common, because contracts may need assignment |
| Domestication or continuance | A Cayman SPAC becomes a Delaware corporation (or another jurisdiction) before or at closing | Affects tax, governing law, and registrant status |
| Up-C structure | The SPAC becomes the holding company of an operating partnership. Sellers retain units and typically hold non-economic voting stock | Adds noncontrolling interests, tax receivable agreement liabilities, and deferred taxes |
| Foreign target or foreign private issuer | The SPAC or a new holding company files Form F-4 | Different reporting forms, and possibly IFRS financial statements |

#### Timeline and Process

```mermaid
flowchart TD
    A["Target sourcing and diligence by sponsor"] --> B["Negotiate business combination agreement and earnout terms"]
    B --> C["Sign agreement, announce deal, execute PIPE and FPAs"]
    C --> D["File registration statement or proxy with projections and dilution disclosure"]
    D --> E["SEC review and effectiveness"]
    E --> F["Mail materials to shareholders"]
    F --> G["Shareholder meeting, vote, and redemption deadline"]
    G --> H{"Closing conditions met: minimum cash, listing approval, vote, regulatory approvals"}
    H -- "No" --> I["Waive condition, renegotiate, extend, or terminate"]
    I --> G
    H -- "Yes" --> J["Close: pay redemptions, release remaining trust cash, fund PIPE, pay costs"]
    J --> K["File Form 8-K with target information within four business days"]
    K --> L["Lock-up periods, resale registration, earnout measurement period begins"]
```

#### Redemptions, Minimum Cash, and Financing Backstops

- **Redemption right.** Public holders can redeem at closing whether they vote for the deal, against it, or not at all. The redemption price is the trust balance (net of permitted withdrawals) divided by public shares outstanding.

$$RV = \frac{T - W}{N_{public}}$$

- **Minimum cash condition.** The agreement often requires "available closing cash" (remaining trust cash plus PIPE proceeds, before transaction costs) of at least a stated amount. Parties can waive the condition, and waivers are a disclosure and diligence signal.
- **Redemption dynamics.** Public holders can redeem and keep their warrants, so the redemption right works as a free option. Redemption rates in 2022 and 2023 were frequently very high [Unverified: varies by data source and deal].
- **Backstops.** PIPEs, convertible notes, FPAs, prepaid forwards, and sponsor-provided inducements raise cash after redemptions.
- **Non-redemption agreements.** Some investors agree not to redeem in exchange for founder shares, warrants, or other consideration from the sponsor. The fair value of what the sponsor transfers is commonly treated as a cost of raising capital recorded against equity, because the benefit accrues to the registrant [Inference: practice varies and depends on whether the transferor is the sponsor and what the registrant receives].
- **Anti-dilution on founder shares.** Founder shares typically convert into common stock on a 1:1 basis, adjusted so the sponsor keeps its percentage when shares are issued in connection with the deal. Sponsors frequently waive this adjustment in the support agreement.

#### Closing Funds Flow and Pro Forma Ownership

**Example**

Assume the following de-SPAC terms:

- The SPAC has 20,000,000 public shares and a trust of $202,000,000 ($10.10 per share). It also has 5,000,000 founder shares, 10,000,000 public warrants (strike $11.50, equity-classified), 8,000,000 private warrants (liability-classified), and $1,425,000 of cash outside the trust.
- The target's pre-money equity value is $800,000,000, paid in shares at a $10.00 reference price, so target holders receive 80,000,000 shares. The target has 40,000,000 shares outstanding before closing, so the **exchange ratio** is $80{,}000{,}000 / 40{,}000{,}000 = 2.0$.
- Public holders redeem 60% of shares (12,000,000 shares, paid $121,200,000). That leaves 8,000,000 public shares and $80,800,000 in the trust.
- The PIPE is $40,000,000 at $10.00, or 4,000,000 shares.
- Transaction costs total $20,000,000: a $7,000,000 deferred underwriting fee plus $13,000,000 of advisory, legal, and other costs.
- The minimum cash condition is $100,000,000. Available closing cash is $80{,}800{,}000 + 40{,}000{,}000 = 120{,}800{,}000$, so the condition is met.

| Sources | Amount | Uses | Amount |
| --- | --- | --- | --- |
| Remaining trust cash | $80,800,000 | Rollover equity to target holders (non-cash) | $800,000,000 |
| PIPE | $40,000,000 | Transaction costs | $20,000,000 |
| Target rollover equity (non-cash) | $800,000,000 | Cash to combined balance sheet | $100,800,000 |
| **Total** | **$920,800,000** | **Total** | **$920,800,000** |

Adding the $1,425,000 of cash outside the trust, total cash on the combined balance sheet is $102,225,000.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 680 240" width="680" height="240" role="img" aria-labelledby="own-title">
<title id="own-title">Pro Forma Ownership at Closing (svg_diagram)</title>
<rect x="0" y="0" width="680" height="240" fill="#ffffff" />
<text x="40" y="30" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a202c">Pro Forma Ownership at Closing (svg_diagram)</text>
<rect x="40" y="50" width="495" height="50" fill="#2b6cb0" />
<rect x="535" y="50" width="49.5" height="50" fill="#dd6b20" />
<rect x="584.5" y="50" width="31" height="50" fill="#38a169" />
<rect x="615.5" y="50" width="24.5" height="50" fill="#805ad5" />
<text x="60" y="80" font-family="Arial, sans-serif" font-size="14" fill="#ffffff">Target holders 82.5%</text>
<rect x="40" y="125" width="14" height="14" fill="#2b6cb0" />
<text x="62" y="137" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Target holders: 80,000,000 shares (82.5%)</text>
<rect x="40" y="150" width="14" height="14" fill="#dd6b20" />
<text x="62" y="162" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Public holders after redemptions: 8,000,000 shares (8.2%)</text>
<rect x="40" y="175" width="14" height="14" fill="#38a169" />
<text x="62" y="187" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">Sponsor founder shares: 5,000,000 shares (5.2%)</text>
<rect x="40" y="200" width="14" height="14" fill="#805ad5" />
<text x="62" y="212" font-family="Arial, sans-serif" font-size="13" fill="#1a202c">PIPE investors: 4,000,000 shares (4.1%)</text>
</svg>

**Fully diluted ownership.** Assume the sponsor holds 1,500,000 of its founder shares subject to vesting (counted within its 5,000,000 shares), and sellers can earn up to 5,000,000 earnout shares. Warrants are counted gross for simplicity, ignoring the treasury stock method.

| Holder | Shares at closing | Earnout shares | Warrants | Fully diluted | Share of total |
| --- | --- | --- | --- | --- | --- |
| Target holders | 80,000,000 | 5,000,000 | 0 | 85,000,000 | 70.8% |
| Public holders | 8,000,000 | 0 | 10,000,000 | 18,000,000 | 15.0% |
| Sponsor | 5,000,000 | 0 | 8,000,000 | 13,000,000 | 10.8% |
| PIPE investors | 4,000,000 | 0 | 0 | 4,000,000 | 3.3% |
| **Total** | **97,000,000** | **5,000,000** | **18,000,000** | **120,000,000** | **100%** |

**Net cash per share (NCPS).** This measure shows how much cash the combined company actually receives for each share issued to non-target investors.

$$NCPS = \frac{T_{rem} + PIPE - C}{N_{pub} + N_{F} + N_{PIPE}}$$

Here $T_{rem}$ is remaining trust cash, $C$ is transaction costs including deferred underwriting fees, $N_{pub}$ is remaining public shares, $N_F$ is founder shares, and $N_{PIPE}$ is PIPE shares.

$$NCPS = \frac{80{,}800{,}000 + 40{,}000{,}000 - 20{,}000{,}000}{8{,}000{,}000 + 5{,}000{,}000 + 4{,}000{,}000} = \frac{100{,}800{,}000}{17{,}000{,}000} \approx 5.93$$

The combined company receives about $5.93 of net cash per non-target share, well below the $10.00 reference price.

---

### Accounting for the De-SPAC

#### Is the SPAC a Business, and Who Is the Accounting Acquirer?

**Business screen.** Under ASC 805-10-55, a set of assets and activities is a business only if it includes at least an input and a substantive process that together contribute to creating outputs. A SPAC holds cash and has no operations, so it is generally not a business. The transaction is then **not a business combination** under ASC 805. It is treated as a reverse recapitalization, in which the target is deemed to issue shares for the SPAC's net monetary assets.

**Accounting acquirer indicators (ASC 805-10-55-11 through 55-15, applied by analogy).**

| Indicator | Typical de-SPAC conclusion |
| --- | --- |
| Relative voting rights after closing | Target holders usually hold a majority, particularly after heavy redemptions |
| Large minority voting interest | Assess whether any holder, such as the sponsor, holds a significant block |
| Composition of the governing body | Target-designated directors usually form the majority |
| Composition of senior management | Target management usually continues |
| Terms of the exchange | Premium analysis is of limited use, because the SPAC has no operating value |
| Relative size | The target is usually far larger |
| Which entity initiated the deal | Not decisive. The sponsor sourced the deal, but the target's holders end up in control |

If an assessment concludes the SPAC acquires a business, it applies full acquisition accounting. In that case the purchase price is allocated, goodwill may arise, acquisition costs are expensed, and earnouts are contingent consideration. This is rare.

#### Reverse Recapitalization Mechanics

1. **Continuation of the target.** The combined company's historical financial statements are those of the target. Pre-closing equity, share counts, and per-share data are retroactively restated using the exchange ratio.
2. **SPAC net assets.** The SPAC's net assets are recorded at **carrying value**, with no step-up and no goodwill. The SPAC's historical equity accounts are eliminated, including temporary equity for redeemable shares, which is reclassified to permanent equity as redemption rights lapse.
3. **Transaction costs.** Direct, incremental costs of the equity issuance are charged against APIC (consistent with SAB Topic 5.A). Costs not directly attributable to the issuance are expensed.
4. **Cash flow presentation.** Net proceeds from the reverse recapitalization are generally presented in financing activities. Costs directly related to the equity issuance are presented in financing activities, and other costs follow their nature.
5. **EPS.** Weighted-average shares before closing equal the target's historical shares multiplied by the exchange ratio. After closing, they include all shares outstanding.

**Example journal entries (combined company perspective)**

Using the terms above, with seller and sponsor earnouts excluded:

Net assets acquired from the SPAC (after redemption payments, at carrying value):

| Account | Debit | Credit |
| --- | --- | --- |
| Cash and trust investments ($80,800,000 + $1,425,000) | $82,225,000 |  |
| Deferred underwriting fee payable |  | $7,000,000 |
| Accrued transaction costs |  | $13,000,000 |
| Private warrant liability (fair value at closing, 8,000,000 × $0.80) |  | $6,400,000 |
| Common stock and APIC (net assets contributed) |  | $55,825,000 |

PIPE issuance:

| Account | Debit | Credit |
| --- | --- | --- |
| Cash | $40,000,000 |  |
| Common stock and APIC |  | $40,000,000 |

Settlement of transaction costs at closing:

| Account | Debit | Credit |
| --- | --- | --- |
| Deferred underwriting fee payable | $7,000,000 |  |
| Accrued transaction costs | $13,000,000 |  |
| Cash |  | $20,000,000 |

**Result.** Cash rises by $102,225,000 ($82,225,000 + $40,000,000 − $20,000,000). Equity rises by $95,825,000, and the private warrant liability of $6,400,000 remains. Cash less the warrant liability equals $95,825,000, so the entries reconcile. Total equity is the target's restated historical equity plus $95,825,000, with no goodwill. The equity-classified public warrants stay in equity and carry over as warrants of the combined company.

#### Treatment of SPAC Instruments at Closing

| Instrument | Typical treatment |
| --- | --- |
| Public warrants (equity-classified) | Carry over within equity, with no remeasurement. Review post-closing amendments, which may affect classification |
| Private warrants (liability-classified) | Remeasured to fair value at the closing date, then through earnings each period |
| Deferred underwriting fee | A liability paid at closing and charged to equity, or reduced if underwriters waive it. Waivers require allocation analysis |
| Founder shares | Convert into common stock. Any vesting or forfeiture terms are analyzed as earnouts (see below) |
| FPAs and prepaid forwards | Often derivative assets or liabilities at fair value under ASC 480 and ASC 815-40 |
| Convertible notes and sponsor loans | Evaluate embedded derivatives, discounts, and conversion features |
| Non-redemption inducements | Fair value of transferred consideration is commonly recorded as a cost against equity [Inference: practice varies] |
| Warrant exchanges or amendments | Modifications. Measure the change in fair value and assess classification |

#### IFRS Treatment

Under IFRS, a SPAC that is not a business falls outside IFRS 3. Practice generally applies **IFRS 2 (share-based payment)**. The target is deemed to issue shares to the SPAC's shareholders in exchange for the SPAC's net assets plus the **listing service**. The excess of the fair value of the shares deemed issued over the SPAC's identifiable net assets is expensed as a listing expense.

**Example (simplified)**

- Shares deemed issued to SPAC holders: 8,000,000 public + 5,000,000 founder = 13,000,000, valued at the $10.00 quoted SPAC share price, which gives $130,000,000. Equity-classified warrants would also enter the measurement and are ignored here for simplicity.
- SPAC identifiable net assets before the PIPE: $55,825,000, using the carrying amounts from the entries above.
- Listing expense: $130{,}000{,}000 - 55{,}825{,}000 = 74{,}175{,}000$, a non-cash charge.

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Business combination accounting | Not applied when the SPAC is not a business | Not applied, because IFRS 3 does not apply |
| Excess of value over SPAC net assets | No goodwill or expense. Equity is adjusted | Listing expense in profit or loss under IFRS 2 |
| Earnout classification | ASC 815-40, ASC 480, or ASC 718 | IAS 32 fixed-for-fixed test. Failing instruments are liabilities at fair value through profit or loss |
| Transaction costs | Charged to equity when directly attributable | Allocated between equity issue costs and expense |

---

### Earnout Shares

#### Definition, Types, and Typical Terms

An earnout share arrangement delivers additional equity, or releases restricted equity, when specified future conditions are met.

| Feature | Common variants | Accounting sensitivity |
| --- | --- | --- |
| Recipients | Target holders (seller earnouts), the sponsor (vesting or forfeiture of founder shares), employees (earnout restricted stock units or options), occasionally investors | Capacity of the recipient decides between ASC 718 and ASC 815-40 |
| Trigger type | Share price milestones, operating metrics (revenue, EBITDA, bookings), regulatory or clinical milestones, time, or combinations | Market versus performance conditions. Indexation analysis |
| Price measurement | Volume-weighted average price (VWAP) at or above a threshold for 20 trading days within any 30 consecutive trading days, or closing price | Path dependence in valuation |
| Tiers | Two to four tiers, sometimes with catch-up so a higher tier vests lower tiers | Number of barriers in the simulation |
| Term | Commonly three to seven years | Valuation horizon |
| Settlement | Shares in most cases. Up-C structures may use units plus voting shares | Net cash settlement points to liability |
| Change of control | Acceleration, price-contingent vesting, or forfeiture | Often decisive for classification |
| Adjustments | Equitable adjustment for splits, dividends, and reorganizations | Preserves a fixed-for-fixed settlement |
| Service condition | Forfeiture on termination for employee recipients | Compensation indicator |
| Rights while unvested | Voting and dividend rights, or none | Effect on EPS and fair value |

**Illustrative terms**

- **Seller earnout.** Up to 5,000,000 additional shares over five years: 2,000,000 at a $12.50 VWAP trigger, 2,000,000 at $15.00, and 1,000,000 at $17.50.
- **Sponsor vesting.** 1,500,000 founder shares are unvested at closing: 750,000 vest at $12.50 and 750,000 at $15.00. Unvested shares are forfeited after five years.
- **Change of control.** If a change of control occurs within the term at a per-share price at or above a trigger, the corresponding tier vests.
- **Trigger test.** VWAP at or above the threshold for any 20 trading days within any 30 consecutive trading day period.

#### Classification Framework

For earnouts issued to legacy target holders in their capacity as owners (not for services), classification generally follows these steps.

```mermaid
flowchart TD
    A["Earnout arrangement identified"] --> B{"Recipient providing services to the combined company, or award forfeited on termination of service"}
    B -- "Yes" --> C["ASC 718: share-based payment. Grant date fair value including market condition. Expense over service period"]
    B -- "No" --> D{"Within scope of ASC 480 as a liability"}
    D -- "Yes" --> E["Liability at fair value, remeasured through earnings"]
    D -- "No" --> F{"Indexed to the entity's own stock under ASC 815-40-15"}
    F -- "No" --> E
    F -- "Yes" --> G{"Meets equity classification conditions under ASC 815-40-25"}
    G -- "No" --> E
    G -- "Yes" --> H["Equity classified. No remeasurement. Contingently issuable shares for EPS"]
```

**Indexation (ASC 815-40-15).** Indexation uses a two-step approach:

1. **Exercise contingencies.** A contingency is acceptable if it depends on the entity's own stock price, or on an index calculated solely by reference to the entity's operations (such as revenue or EBITDA). It is not acceptable if it depends on an observable market other than the entity's own stock, or on an index unrelated to the entity's operations.
2. **Settlement amount.** The settlement amount must equal the difference between the fair value of a fixed number of shares and a fixed strike price. Only inputs to the fair value of a fixed-for-fixed forward or option on equity shares are permitted.

**Provisions that frequently force liability classification:**

- Change-of-control terms that accelerate vesting regardless of the deal price, or that change the number of shares based on factors other than the share price.
- Settlement amounts that depend on the identity of the holder (for example, different terms for the sponsor versus other holders).
- Cash settlement for some holders but not others in a tender offer or change of control (ASC 815-40-55 on events outside the issuer's control).
- Variable share counts that are not tied to a fixed-for-fixed formula.
- Insufficient authorized and unissued shares to settle in shares.

Non-market operating milestones generally do not preclude indexation on their own, but each arrangement requires a complete analysis [Inference: depends on the specific terms and auditor interpretation].

#### Initial Measurement and Subsequent Accounting

**Liability-classified earnout in a reverse recapitalization.**

- At closing, the earnout is recognized at fair value as a liability. The offset is a charge to equity (APIC, or accumulated deficit if APIC is insufficient). Practice treats this as a deemed distribution to the target's shareholders, because no acquisition accounting applies.
- At each period end, the liability is remeasured to fair value, and changes are recorded in earnings. Gains and losses are non-cash.
- When a trigger is met, the relevant portion is remeasured to fair value immediately before settlement. The shares are then issued, and the liability is reclassified to equity.

**Equity-classified earnout.** No liability is recognized and there is no remeasurement. The earnout shares are disclosed and treated as contingently issuable shares for EPS.

**Example (seller earnout, liability-classified)**

The following figures are hypothetical outputs of a Monte Carlo model.

| Tier | Shares | Trigger | Discounted hit factor | Fair value |
| --- | --- | --- | --- | --- |
| 1 | 2,000,000 | $12.50 | 0.45 | $11,250,000 |
| 2 | 2,000,000 | $15.00 | 0.30 | $9,000,000 |
| 3 | 1,000,000 | $17.50 | 0.20 | $3,500,000 |
| **Total** | **5,000,000** |  |  | **$23,750,000** |

Each tier's value is $N_k \times K_k \times f_k$, where $f_k$ is the discounted probability-weighted hit factor produced by the simulation. This approximates the value of receiving shares worth about the trigger price when the trigger is reached.

| Date and event | Entry |
| --- | --- |
| Closing: recognize the liability | Debit APIC $23,750,000; credit earnout liability $23,750,000 |
| First quarter-end: share price falls and fair value drops to $14,500,000 | Debit earnout liability $9,250,000; credit gain on change in fair value $9,250,000 |
| Tier 1 trigger met: carrying amount of the Tier 1 portion is $22,000,000 just before the trigger, and the closing price is $12.80, so fair value is $2{,}000{,}000 \times 12.80 = 25{,}600{,}000$ | Debit loss $3,600,000; credit earnout liability $3,600,000 |
| Issue the Tier 1 shares | Debit earnout liability $25,600,000; credit common stock and APIC $25,600,000 |

The inverse relationship between the share price and reported earnings is a common source of confusion. A falling price lowers the liability and generates income, and a rising price creates losses.

For the same terms, the sponsor's 1,500,000 vesting shares, if liability-classified, would have a hypothetical fair value of $750{,}000 \times 12.50 \times 0.45 + 750{,}000 \times 15.00 \times 0.30 = 4{,}218{,}750 + 3{,}375{,}000 = 7{,}593{,}750$.

#### Valuation

**Monte Carlo simulation** is the standard technique, because price-based triggers are path-dependent barrier conditions.

**Share price dynamics (risk-neutral geometric Brownian motion):**

$$S_{t+\Delta t} = S_t \exp\left[\left(r - q - \frac{\sigma^2}{2}\right)\Delta t + \sigma\sqrt{\Delta t}\,Z_t\right], \qquad Z_t \sim N(0,1)$$

**Trigger time for tier $k$.** The trigger time $\tau_k$ is the first date within the term $T$ on which the VWAP condition is satisfied (for example, 20 trading days within any 30 consecutive trading days at or above $K_k$).

**Fair value:**

$$FV = \sum_{k} N_k \cdot \frac{1}{M}\sum_{m=1}^{M} \mathbb{1}\left\{\tau_k^{(m)} \le T\right\}\, e^{-r\tau_k^{(m)}}\, S^{(m)}_{\tau_k}$$

Here $N_k$ is the number of shares in tier $k$, $M$ is the number of simulated paths, $r$ is the risk-free rate, $q$ is the dividend yield, and $\sigma$ is volatility.

**Key inputs and judgments:**

| Input | Comment |
| --- | --- |
| Share price at valuation date | The quoted price. Illiquid or thinly traded stocks complicate this |
| Volatility | Often derived from peer companies and implied volatility of traded warrants. The most sensitive and judgmental input |
| Risk-free rate and term | Matched to the remaining earnout period |
| Trigger mechanics | Model the VWAP and the 20-of-30 trading day condition, not only a single-day barrier |
| Catch-up and acceleration | Model the actual contractual terms and change-of-control paths |
| Marketability discount | May apply if shares are locked up or escrowed |
| Dilution | Account for the effect of issued shares on price where terms permit [Inference: sophistication varies] |

The inputs are largely unobservable, so the earnout is typically **Level 3** under ASC 820. Level 3 liabilities require a roll-forward and quantitative disclosure of significant unobservable inputs.

#### Earnouts to Sponsors, Employees, and Other Recipients

- **Employees and executives.** When the award is forfeited on termination, or the recipient is an employee, ASC 718 applies. A price trigger is a **market condition**. The grant-date fair value (from a Monte Carlo or lattice model) is recognized over the derived service period, even if the market condition is never met, as long as the service is rendered. Reversal occurs only for forfeiture because of failed service.
- **Seller earnouts to target holders who are also employees.** Indicators from ASC 805-10-55-25, applied by analogy, point toward compensation: forfeiture on termination of employment, compensation below market levels, and differential terms for employee holders versus others. Where these exist, treat the award as compensation under ASC 718.
- **Sponsor vesting shares.** Analysis depends on facts: whether sponsor affiliates provide services to the combined company, and whether the arrangement is a capital-raising or transaction cost. SAB Topic 5.T addresses expenses borne by principal stockholders on the registrant's behalf. Sponsor-held shares with vesting are commonly analyzed under ASC 815-40 as a freestanding instrument, or under ASC 718 where the holders are officers or directors [Inference: practice varies].
- **Forfeiture at closing.** Founder shares forfeited as part of the deal are recorded as an equity transaction (cancellation).
- **Up-C structures.** Earnouts may take the form of operating partnership units paired with voting shares, which adds noncontrolling interest and tax receivable agreement considerations.

#### When the SPAC Is the Accounting Acquirer

If acquisition accounting applies, seller earnouts are **contingent consideration** under ASC 805-30. They are recognized at acquisition-date fair value as part of consideration transferred, and then classified under ASC 480 and ASC 815-40. Liability-classified contingent consideration is remeasured to fair value through earnings. Equity-classified contingent consideration is not remeasured. This differs from the reverse recapitalization, where no acquisition accounting applies and the initial recognition is charged to equity.

#### Earnings per Share and Contingently Issuable Shares

- **Basic EPS.** Contingently issuable shares and unvested sponsor shares are excluded until all necessary conditions are satisfied (ASC 260-10-45-13 and 45-48).
- **Diluted EPS.** For conditions based on market price, contingent shares are included if the condition would be met assuming the end of the reporting period were the end of the contingency period (ASC 260-10-45-52 and 45-53). Warrants are included under the treasury stock method when in the money on average.
- **Numerator adjustments.** When liability-classified instruments are included as dilutive, the numerator is adjusted to remove the fair value gains or losses on those instruments if the share-settlement assumption is dilutive (ASC 260-10-45-45).

**Example**

Assume net income of $20,000,000, average and period-end price of $13.00, basic weighted-average shares of 95,500,000 (97,000,000 less 1,500,000 unvested sponsor shares), 18,000,000 warrants at an $11.50 strike, and earnout tiers as described. The $13.00 price is above the $12.50 Tier 1 threshold and below the $15.00 Tier 2 threshold, so only Tier 1 shares (2,000,000 seller and 750,000 sponsor) are included. The numerator is not adjusted, to keep the example simple.

- Basic EPS: $20{,}000{,}000 / 95{,}500{,}000 \approx 0.21$
- Treasury stock method warrant shares: $18{,}000{,}000 \times (1 - 11.50/13.00) \approx 2{,}076{,}923$
- Diluted shares: $95{,}500{,}000 + 2{,}000{,}000 + 750{,}000 + 2{,}076{,}923 = 100{,}326{,}923$
- Diluted EPS: $20{,}000{,}000 / 100{,}326{,}923 \approx 0.20$

In a loss period, the dilutive effects are excluded because they would be anti-dilutive.

#### Tax Considerations

- The intended tax treatment of the merger (for example, a reorganization under IRC Section 368(a) or a Section 351 exchange) depends on facts. The continuity and control requirements can be difficult to satisfy when redemptions are high [Inference: confirm with tax advisers].
- Seller earnouts may be treated as additional purchase price, with possible imputed interest. Sponsor or employee earnouts may be compensation under Section 83.
- Ownership changes may limit net operating loss use under Section 382.
- The 1% excise tax on certain stock repurchases (IRC Section 4501) can apply to SPAC redemptions. Shares issued in the same year can offset redemptions in the netting computation, and Treasury regulations address SPAC-specific scenarios. Confirm the current rules.

---

### Regulatory, Legal, and Disclosure Considerations

- **Registration and disclosure.** Registrants use Form S-4 (or F-4) with a proxy statement. After closing, a Form 8-K ("super 8-K") with target information is due within four business days, and it contains Form 10 information. The former shell company is restricted in resales under Rule 144(i) and in use of Form S-8 for a period after that filing. Confirm the current rules.
- **SEC rules adopted in January 2024.** The final SPAC rules expanded disclosure on sponsor compensation, conflicts, dilution, and projections (new Items 1601 to 1610 of Regulation S-K). They also required the target to co-sign as a co-registrant, treated the de-SPAC as a sale under Rule 145a, and removed the PSLRA safe harbor for forward-looking statements by amending the "blank check company" definition. They also set a minimum dissemination period for registration statements. Verify the current status and any subsequent changes against the current rule text.
- **Exchange listing.** The combined company must satisfy initial listing standards. Heavy redemptions can threaten compliance with holder and float requirements.
- **Fiduciary duty.** In *In re MultiPlan Corp. Stockholders Litigation* (Del. Ch. 2022), the court allowed claims that sponsor-controlled boards impaired redemption rights through inadequate disclosure, applying an entire fairness analysis. Later decisions applied or distinguished the case.
- **Securities liability.** Without the PSLRA safe harbor, projections in SPAC registration statements carry more exposure under Sections 11 and 12(a)(2) of the Securities Act and Rule 10b-5.
- **Internal control.** Newly public combined companies commonly report material weaknesses over complex financial instruments, accruals, and related-party transactions.

---

### Forensic Accounting Perspective

#### Incentive Analysis

Earnouts shift incentives in several directions:

- **Sellers** gain if the share price reaches milestones, which can encourage promotional disclosure or short-term price support in measurement windows.
- **Sponsors** benefit from closing almost any deal, because founder shares and private warrants are worthless if the SPAC liquidates. Sponsor vesting shares tied to price milestones add a second incentive to support the stock price.
- **Public holders** can redeem at the trust value and keep warrants. Those who remain bear dilution from the promote, warrants, earnouts, and costs.
- **Liability-classified earnouts** make reported earnings inversely sensitive to the share price. Management can influence results through Level 3 inputs.

#### Red Flags

| Area | Red flag | Why it matters |
| --- | --- | --- |
| Projections | Aggressive de-SPAC projections that are later missed by wide margins | Securities liability and potential misstatement |
| Net cash per share | Proxy dilution tables use scenarios far from actual redemptions | Misleading investors about cash delivered |
| Side arrangements | Undisclosed non-redemption deals, sponsor inducements, or FPA terms | Hidden costs and unfair treatment |
| Sponsor-affiliated PIPE investors | Insiders funding the PIPE to meet the minimum cash condition | Round-tripping and misleading condition satisfaction |
| Earnout terms | Change-of-control or holder-specific terms inconsistent with the chosen classification | Misclassification and restatement risk |
| Earnout valuation | Volatility, term, or discount assumptions that shift without explanation, or differ from other filings | Earnings management through Level 3 inputs |
| Trigger measurement | Unusual trading, promotional news flow, or buybacks clustered inside VWAP windows | Price manipulation to hit milestones |
| Operating milestones | Revenue or EBITDA triggers met through pull-forward, channel stuffing, or reclassification | Metric manipulation |
| Board determinations | Milestone achievement certified without supporting calculation | Control weakness |
| Founder share transfers | Transfers to investors or insiders recorded without a cost or compensation charge | Understated expense |
| Target financials | Fast growth, weak controls, related-party customers, small or unknown auditors | Diligence failure or target fraud |
| Post-closing liquidity | Rapid cash burn and going concern doubt soon after closing | Cash shortfall relative to representations |
| Warrant and earnout disclosures | Missing Level 3 roll-forwards or sensitivity disclosures | Disclosure deficiency |

#### Forensic Procedures

1. **Funds flow reconciliation.** Compare the closing funds flow memorandum to trust, trustee, bank, and transfer agent records. Confirm redemptions, PIPE receipts, and payments of transaction costs.
2. **Cap table reconstruction.** Rebuild fully diluted shares, including founder shares, earnouts, warrants, converted notes, and shares issued to investors. Compare with the registration statement.
3. **Minimum cash and conditions.** Test whether the minimum cash condition was met on its original terms, how it was waived or amended, and who funded the PIPE.
4. **Side agreement search.** Review sponsor support, non-redemption, and FPA agreements, and confirm the disclosures and accounting for each.
5. **Accounting acquirer review.** Re-perform the indicators analysis and the business screen. Test whether the reverse recapitalization conclusion is supported.
6. **Earnout terms versus classification.** Read the full agreement and test each provision against indexation and equity classification conditions, including change of control, holder-specific terms, and settlement mechanics.
7. **Valuation challenge.** Re-perform the Monte Carlo model with independent inputs. Test sensitivity to volatility, term, and barrier mechanics, and compare assumptions to other filings and valuation reports.
8. **Trigger testing.** Recompute VWAP from market data and trading calendars, confirm the 20-of-30 day logic, and trace the board's certification and the transfer agent's share issuance.
9. **Trading analysis.** Examine volume, block trades, share lending, buyback timing, and news releases around measurement windows and before the closing vote.
10. **Projection back-testing.** Compare projections to actual results and to the target's historical growth, and identify the data the sponsor relied on.
11. **Transaction cost allocation.** Test the split of costs between equity and expense, and confirm the treatment of deferred fee waivers.
12. **Tax and excise tax recomputation.** Recompute the excise tax base with netting for issuances, and verify the timing of recognition.

#### Enforcement and Litigation Context

The following public matters illustrate common themes. Verify details against primary sources.

- **Nikola and VectoIQ.** The SEC charged Nikola and its founder over misleading statements about the company's technology and operations ahead of and after the merger.
- **Momentus and Stable Road.** The SEC charged parties over misleading statements about the target's technology and safety record before the merger.
- **Digital World Acquisition Corp.** The SPAC settled with the SEC in 2024 over misrepresentations about merger discussions with its target.
- **MultiPlan.** Delaware litigation over impaired redemption rights, described above.
- **Akazoo and Modern Media Acquisition Corp.** The target's reported business was alleged to be largely fabricated.

---

### Common Pitfalls

- Treating the transaction as a business combination and recognizing goodwill when the SPAC is a non-business shell.
- Charging transaction costs to the income statement when they are direct, incremental equity issuance costs, or the reverse.
- Classifying earnouts as equity without reading change-of-control, holder-specific, and settlement terms.
- Forgetting that a falling share price produces a gain on liability-classified earnouts.
- Valuing path-dependent earnouts with a simple option formula instead of simulating VWAP triggers and catch-up terms.
- Omitting the sponsor's vesting shares, non-redemption inducements, or FPA terms from dilution and cost analysis.
- Including unvested or contingently issuable shares in basic EPS.
- Using the proxy's headline $10.00 per share instead of net cash per share after redemptions, the promote, and costs.
- Ignoring ASC 718 where earnout recipients are employees or the awards are forfeited on termination.
- Ignoring the IFRS listing expense when the registrant reports under IFRS.

---

**Conclusion**

A de-SPAC merger combines a capital raise, a reverse listing, and a set of contingent equity arrangements. In the usual US GAAP reverse recapitalization, the target is the accounting acquirer, the SPAC's net assets are carried over at book value, and costs are charged to equity. Under IFRS the same facts typically produce a non-cash listing expense. Earnout shares add judgment: classification turns on the recipient's role, indexation, and equity classification conditions, and liability-classified earnouts create earnings volatility driven by Level 3 valuation. For forensic work, the priorities are reconstructing actual cash and dilution, testing earnout terms against classification, re-performing valuations, verifying trigger measurement, and scrutinizing the incentives around milestone dates. Practice, regulation, and tax guidance continue to evolve, so confirm current requirements for any specific engagement.

**Related Topics**

- ASC 815-40 indexation and equity classification of contracts in an entity's own equity
- Contingently issuable shares and the two-class method under ASC 260
- Share-based payments with market conditions under ASC 718
- Fair value measurement and Level 3 disclosures under ASC 820
- Monte Carlo and lattice models for barrier and path-dependent instruments
- Reverse recapitalization versus business combination under ASC 805
- IFRS 2 listing expense and IAS 32 classification of equity-linked instruments
- Forward purchase agreements and prepaid forward share arrangements
- SEC SPAC rules, Rule 145a, and projection liability
- Fiduciary duty claims arising from impaired SPAC redemption rights
- Excise tax on stock repurchases and SPAC redemptions
- Detecting earnings management through fair value changes in derivative liabilities