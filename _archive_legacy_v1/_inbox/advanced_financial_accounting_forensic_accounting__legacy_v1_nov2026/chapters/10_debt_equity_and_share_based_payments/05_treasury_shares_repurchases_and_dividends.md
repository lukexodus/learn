## Treasury Shares, Repurchases, and Dividends


### Scope and Terminology

This topic covers how an entity returns capital to owners and how it accounts for its own equity instruments after issuance.

1. **Treasury shares (treasury stock):** Shares that were issued and then reacquired by the issuer but not cancelled. They stay legally issued but are not outstanding. They carry no vote, receive no dividends, and are excluded from the earnings per share (EPS) denominator.
2. **Share repurchases (buybacks):** Open-market purchases, tender offers, accelerated share repurchase (ASR) agreements, negotiated block purchases, forward contracts, and put options on own shares.
3. **Retirement of shares:** Permanent cancellation of reacquired shares. Whether shares go to treasury or are automatically retired depends on corporate law.
4. **Dividends and other distributions:** Cash dividends, property (in-kind) dividends, stock dividends, stock splits, liquidating dividends, and scrip dividends.
5. **Distribution capacity:** Legal limits (surplus, distributable profits, solvency tests) and contractual limits (restricted payments covenants) on dividends and buybacks.

**Key Points**

- Treasury share transactions are equity transactions. Neither US GAAP nor IFRS permits a gain or loss on purchasing, selling, issuing, or cancelling own shares in profit or loss.
- US GAAP allows the **cost method** (treasury stock as a contra-equity account) and the **retirement method** (constructive or actual retirement). IFRS deducts treasury shares from equity and is silent on the allocation among equity components, so policy is disclosed and applied consistently.
- A dividend creates a liability only when declared (US GAAP and IFRS). Dividends declared after the reporting date are nonrecognized subsequent events.
- Contracts to repurchase own shares for cash (forward purchases, written puts) can create liabilities, because classification turns on settlement terms.
- Buybacks change EPS, book value per share, leverage, return on equity, and covenant headroom. They are therefore central to earnings-management and capital-maintenance analysis.
- The legality of distributions depends on jurisdiction-specific capital-maintenance rules, and an unlawful distribution can expose directors and recipients to liability.
- Legal, tax, and securities-regulation details vary by jurisdiction and change over time. Verify against current primary sources.

### Share Capital Lifecycle

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 370" width="100%" role="img" aria-labelledby="t2 d2">
<title id="t2">Share Capital Lifecycle: Authorized, Issued, Outstanding, Treasury (svg_diagram)</title>
<desc id="d2">Authorized shares divide into unissued and issued; issued shares divide into outstanding and treasury; arrows show repurchase, reissue, and retirement.</desc>
<rect width="900" height="370" fill="#ffffff" />
<text x="450" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Share Capital Lifecycle: Authorized, Issued, Outstanding, Treasury (svg_diagram)</text>
<rect x="20" y="40" width="860" height="50" rx="6" fill="#e3efff" stroke="#333333" />
<text x="450" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#111111">Authorized shares (maximum permitted by the charter)</text>
<rect x="20" y="110" width="260" height="60" rx="6" fill="#eeeeee" stroke="#333333" />
<text x="150" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Authorized but unissued</text>
<text x="150" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Available for future issuance</text>
<rect x="300" y="110" width="580" height="60" rx="6" fill="#ffe9b3" stroke="#333333" />
<text x="590" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Issued shares</text>
<text x="590" y="154" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Sold to holders at some time and not retired</text>
<rect x="300" y="200" width="300" height="80" rx="6" fill="#d6f0d0" stroke="#333333" />
<text x="450" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Outstanding shares</text>
<text x="450" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Vote, receive dividends,</text>
<text x="450" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">counted in EPS denominator</text>
<rect x="680" y="200" width="200" height="80" rx="6" fill="#f5cfa8" stroke="#333333" />
<text x="780" y="226" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Treasury shares</text>
<text x="780" y="244" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Held by issuer: no vote,</text>
<text x="780" y="260" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">no dividends, not in EPS</text>
<line x1="600" y1="235" x2="678" y2="235" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="640" y="228" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Repurchase</text>
<line x1="680" y1="255" x2="602" y2="255" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="640" y="272" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Reissue</text>
<path d="M780,282 L780,322 L150,322 L150,172" fill="none" stroke="#333333" stroke-width="1.5" marker-end="url(#arr)" />
<text x="465" y="316" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Retirement or cancellation (restores authorized-but-unissued status where law provides)</text>
<text x="450" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Some legal regimes have no treasury category: reacquired shares become unissued automatically.</text>
</svg>

### Legal and Regulatory Framework

#### Corporate Law Regimes (Illustrative)

| Jurisdiction or regime | Treasury shares | Distribution limit (summary) |
| --- | --- | --- |
| Delaware (DGCL §§160, 170, 174) | Permitted | Repurchases may not impair capital. Dividends come from surplus or, if none, net profits of the current or prior year. Directors face liability for willful or negligent unlawful payments. |
| Model Business Corporation Act states and California | Treasury category eliminated; reacquired shares become authorized but unissued | Two-part test: the corporation must be able to pay debts as they fall due (equity solvency), and assets must not be less than liabilities plus preferential rights (balance sheet test). |
| United Kingdom (Companies Act 2006) | Permitted for qualifying companies | Distributions come from accumulated realized profits less accumulated realized losses (distributable reserves). Public companies face an additional net-asset test. Stamp duty or stamp duty reserve tax applies to purchases of own shares. |
| European Union listed issuers | Varies by member state | The Market Abuse Regulation safe harbor for buybacks sets conditions on price, volume, and disclosure. |
| India (Companies Act, buyback provisions) | Generally not permitted; bought-back shares are extinguished | Buybacks are limited by caps on paid-up capital and free reserves. |

These are summaries. Local statutes, articles of association, and regulator guidance control, and they change.

**Delaware surplus note.** Delaware courts have allowed directors to determine surplus by revaluing assets and liabilities to current fair values rather than relying only on book values (*Klang v. Smith's Food & Drug Centers*, Del. 1997).

#### US GAAP

- **ASC 505-30, Treasury Stock:** Cost method, retirement, reissuance, and purchases at prices significantly above market tied to other rights (ASC 505-30-25 and 505-30-30).
- **ASC 505-20, Stock Dividends and Stock Splits:** Small stock dividends (generally below 20% to 25% of outstanding shares) are capitalized at fair value. Large ones are treated as splits.
- **ASC 480-10:** Forward contracts and written puts that require physically settled repurchase of a fixed number of shares for cash are liabilities.
- **ASC 815-40:** The *indexation* and *equity classification* tests. A contract indexed to the issuer's own stock and settled in shares within the issuer's control can be classified in equity. Failing either test produces a derivative at fair value through earnings.
- **ASC 260:** EPS, including weighted-average share counts, retroactive adjustment for splits and stock dividends, and the treatment of prepaid forward elements of ASRs.
- **ASC 845-10-30:** Nonreciprocal transfers of nonmonetary assets to owners, including property dividends.
- **ASC 718:** Share-based payments, including net share settlement for employee tax withholding.
- **ASC 230-10-45-15:** Financing classification of dividends and repurchases.
- **ASC 855:** Subsequent events, including dividends declared after the balance sheet date.
- **Regulation S-X (Rules 3-04, 4-08(e), 5-02, and Schedule I via Rule 12-04):** Changes in equity, dividend restrictions, balance sheet equity captions, and parent-only condensed information.
- **Regulation S-K Item 703:** Tabular disclosure of issuer purchases of equity securities.

#### IFRS

- **IAS 32.33 to 32.34:** Treasury shares are deducted from equity. No gain or loss is recognized in profit or loss on purchase, sale, issue, or cancellation. The amount held is disclosed. Consideration paid or received is recognized directly in equity.
- **IAS 32.35 to 32.37:** Distributions to holders of equity instruments are debited directly to equity, and transaction costs of equity transactions are deducted from equity.
- **IAS 32.23 and AG27:** A contract that obliges the entity to purchase own shares for cash creates a financial liability at the present value of the redemption amount, with a corresponding debit to equity.
- **IAS 10.12 to 10.13:** Dividends declared after the reporting period are not recognized as a liability at the reporting date.
- **IFRIC 17:** Distributions of non-cash assets to owners are measured at the fair value of the assets distributed. The difference between that fair value and the carrying amount is recognized in profit or loss on settlement. Common control transactions are outside its scope.
- **IAS 33:** EPS. Bonus issues and splits are applied retrospectively (IAS 33.64).
- **IAS 12.52A to 12.52B and 12.57A:** Income tax consequences of dividends.
- **IAS 7.17 and IAS 7.34:** Repurchases are financing cash flows. Dividends paid may be classified as financing or operating, applied consistently.
- **IAS 1:** Disclosure of dividends recognized and proposed, and of shares held by the entity, its subsidiaries, and associates.
- **IFRS 10:** Parent shares held by a subsidiary or consolidated employee trust are treated as treasury shares in consolidated statements.

#### Securities Regulation (US)

- **Rule 10b-18 (Exchange Act) safe harbor:** An issuer's open-market purchases are shielded from manipulation liability under Rule 10b-5 if they meet four conditions on manner (one broker or dealer per day), timing (restrictions around the open and the close), price (not above the highest independent bid or last independent transaction price), and volume (generally 25% of average daily trading volume, with a once-a-week block exception). The safe harbor is voluntary, and falling outside it does not create a presumption of a violation.
- **Rule 10b5-1 plans:** Amendments effective in 2023 added conditions on good faith and plan operation. The cooling-off periods apply to directors and officers and not to issuers.
- **Rule 13e-4 (issuer tender offers):** Procedural requirements, including a minimum offer period and extension rules for changes in terms.
- **Item 703 of Regulation S-K:** Quarterly and annual tabular disclosure of monthly purchases, average price paid, shares purchased under publicly announced programs, and the remaining approved amount.
- **SEC share repurchase modernization rule (2023):** It added daily reporting and expanded narrative disclosure. A federal appeals court vacated it in December 2023. [Unverified] Later regulatory action should be checked against current SEC releases.

### Treasury Share Accounting

#### Cost Method (Treasury Stock as Contra-Equity)

- **Acquisition:** Debit Treasury stock at total cost (price plus commissions and other direct costs). Credit Cash.
- **Reissuance above cost:** The excess is credited to additional paid-in capital (APIC), treasury stock.
- **Reissuance below cost:** The shortfall is debited first to APIC from prior treasury stock transactions (same class), then to retained earnings. Some policies and laws also permit charging other APIC.
- **Cost flow:** Specific identification, first-in first-out, or average cost, applied consistently. The average cost per share is:

$$\bar{c}=\frac{\text{Total cost of shares held in treasury}}{\text{Number of treasury shares}}$$

- **Dividends on treasury shares:** None is declared or paid, because treasury shares are not outstanding.
- **Presentation:** Treasury stock is a deduction within equity. The caption discloses shares issued and shares outstanding.

#### Retirement Method (Actual or Constructive Retirement)

When shares are retired (or the entity is required by law to treat them as retired), the stock account is reduced.

- Debit common stock for par or stated value.
- Debit APIC for the pro rata share of original paid-in capital, or follow the allocation policy permitted under ASC 505-30.
- Debit retained earnings for any remaining excess of cost over those amounts.
- If the repurchase price is below the original issue price, the excess is credited to APIC (retirement). Never record it in profit or loss.

**IFRS note.** IAS 32 requires treasury share consideration to go directly to equity but does not prescribe which equity component to debit on cancellation. Entities select and disclose a policy within the applicable law.

#### Purchases at a Premium to Market Tied to Other Rights

If shares are bought from a holder at a price significantly above market, and the transaction includes other rights or privileges (a standstill agreement, settlement of litigation, or a release), ASC 505-30-25 requires the price to be allocated between the treasury shares at fair value and the other elements. Each other element is accounted for by its nature (for example, an expense). Where nothing else can be identified, the full price is generally treated as the cost of the shares. This is the accounting for **targeted repurchases** (so-called greenmail).

#### Worked Examples

**Example 1: Cost Method with Reissuances**

Opening equity of an SEC registrant (US GAAP, amounts in USD):

| Component | Amount |
| --- | --- |
| Common stock ($1 par, 10,000,000 shares issued and outstanding) | 10,000,000 |
| Additional paid-in capital | 110,000,000 |
| Retained earnings | 80,000,000 |
| **Total equity** | **200,000,000** |

Transactions:

1. Repurchase 500,000 shares at $20 = $10,000,000.
2. Reissue 200,000 shares at $24 = $4,800,000.
3. Reissue 100,000 shares at $15 = $1,500,000.
4. Reissue 100,000 shares at $10 = $1,000,000.

Average cost is $20 per share (single purchase lot).

**Output**

| # | Account | Debit | Credit |
| --- | --- | --- | --- |
| 1 | Treasury stock | 10,000,000 |  |
|  | Cash |  | 10,000,000 |
| 2 | Cash | 4,800,000 |  |
|  | Treasury stock (200,000 × $20) |  | 4,000,000 |
|  | APIC, treasury stock |  | 800,000 |
| 3 | Cash | 1,500,000 |  |
|  | APIC, treasury stock (shortfall of $500,000) | 500,000 |  |
|  | Treasury stock (100,000 × $20) |  | 2,000,000 |
| 4 | Cash | 1,000,000 |  |
|  | APIC, treasury stock (remaining balance) | 300,000 |  |
|  | Retained earnings (balance of shortfall) | 700,000 |  |
|  | Treasury stock (100,000 × $20) |  | 2,000,000 |

Closing equity:

| Component | Amount |
| --- | --- |
| Common stock | 10,000,000 |
| APIC (110,000,000 plus net APIC, treasury stock of 0) | 110,000,000 |
| Retained earnings (80,000,000 − 700,000) | 79,300,000 |
| Treasury stock (100,000 shares at $20) | (2,000,000) |
| **Total equity** | **197,300,000** |

Check: 200,000,000 − 10,000,000 + 4,800,000 + 1,500,000 + 1,000,000 = 197,300,000.

**Example 2: Retirement Method**

The same repurchase of 500,000 shares at $20 ($10,000,000) is retired. Average original issue price is $12 per share ($1 par plus $11 APIC).

- Par: 500,000 × $1 = $500,000
- Pro rata APIC: 500,000 × $11 = $5,500,000
- Excess charged to retained earnings: $10,000,000 − $500,000 − $5,500,000 = $4,000,000

**Output**

| Account | Debit | Credit |
| --- | --- | --- |
| Common stock | 500,000 |  |
| APIC | 5,500,000 |  |
| Retained earnings | 4,000,000 |  |
| Cash |  | 10,000,000 |

If the same shares had been repurchased at $9 ($4,500,000), the entry would debit common stock $500,000 and APIC $5,500,000, credit cash $4,500,000, and credit APIC (retirement) $1,500,000. No gain is recognized.

### Repurchase Structures and Accounting

#### Open Market and Tender Offers

- **Open market programs:** Recorded on trade date or settlement date according to policy. Unsettled purchases at period end are an accrued liability, and the unpaid amount is a non-cash item for cash flow purposes.
- **Fixed-price and Dutch-auction tender offers:** Recorded at the purchase price plus direct costs on acceptance and settlement. Dutch-auction offers let holders offer shares within a price range, and the issuer buys at the lowest price that fills the target.
- **Odd-lot offers:** Small holdings are repurchased, often at modest premiums. Accounting follows the general treasury stock model.

#### Accelerated Share Repurchase (ASR)

An ASR is a contract with a bank. The issuer prepays the full notional amount and receives an initial delivery of shares (commonly 70% to 85% of the notional). The final number of shares depends on the volume-weighted average price (VWAP) over the term less an agreed discount, with a final settlement in shares or cash.

The accounting usually treats the ASR as two elements:

1. **Treasury stock purchase** for the initial shares delivered, recorded at the amount paid for them. The shares leave the weighted-average share count when delivered.
2. **Forward contract on own shares** for the remainder. If it meets the ASC 815-40 criteria (indexed to the issuer's own stock and settled in shares or in a manner within the issuer's control), it is equity-classified and not remeasured. If it fails, it is a derivative at fair value through earnings.

**Example 3: Accelerated Share Repurchase**

An issuer prepays $500,000,000 on an ASR. Initial delivery is 80\% of the notional at the $50.00 closing price:

$$\frac{0.80\times500{,}000{,}000}{50}=8{,}000{,}000\text{ shares}$$

At completion, the average VWAP is $48.00 and the discount is $1.00, giving a final price of $47.00 per share.

$$\text{Total shares}=\frac{500{,}000{,}000}{47}\approx10{,}638{,}298\text{ shares}$$

Additional shares delivered at settlement are approximately 2,638,298.

**Output** (amounts in USD)

| Date | Account | Debit | Credit |
| --- | --- | --- | --- |
| Inception | Treasury stock (8,000,000 shares) | 400,000,000 |  |
|  | APIC, forward contract | 100,000,000 |  |
|  | Cash |  | 500,000,000 |
| Final settlement | Treasury stock | 100,000,000 |  |
|  | APIC, forward contract |  | 100,000,000 |

Total treasury stock is $500,000,000 for 10,638,298 shares, an average cost of $47.00. Between inception and settlement, the undelivered shares are generally antidilutive for diluted EPS, because the forward contract can only reduce shares outstanding, unless the contract could require the issuer to deliver shares or cash to the bank. If the contract may require delivery of shares, the dilution effect is evaluated under the treasury stock method for EPS. This is a different concept from treasury share accounting, and it is a frequent source of confusion.

#### Forward Purchase Contracts and Written Puts on Own Shares

- **Physically settled forward (fixed shares for cash):** Under ASC 480-10 and IAS 32.23, the entity recognizes a liability for the present value of the settlement amount, with the offsetting debit to equity. The liability accretes to the settlement amount, and the accretion is interest cost.
- **Net-cash or net-share settled contracts:** Classification depends on ASC 815-40 (US GAAP) or the fixed-for-fixed condition (IFRS). Contracts that qualify are in equity. Contracts that do not are derivatives at fair value through earnings.
- **Premium received on an equity-classified written put:** Credited to APIC.

**Example 4: Physically Settled Forward Purchase**

An entity agrees to buy 1,000,000 of its own shares for $30,000,000 in one year. The discount rate is 6%.

- Initial liability: $30,000,000 ÷ 1.06 ≈ $28,301,887.
- Accretion for the year: $1,698,113 (interest cost).

**Output** (amounts in USD)

| Date | Account | Debit | Credit |
| --- | --- | --- | --- |
| Inception | Equity (treasury stock or APIC, per policy) | 28,301,887 |  |
|  | Forward purchase liability |  | 28,301,887 |
| Year end | Interest cost | 1,698,113 |  |
|  | Forward purchase liability |  | 1,698,113 |
| Settlement | Forward purchase liability | 30,000,000 |  |
|  | Cash |  | 30,000,000 |

#### Net Share Settlement of Employee Awards

When an issuer withholds shares to cover an employee's statutory tax obligation on vesting, the cash paid to the tax authority is treated as a repurchase of shares. Under ASC 718, withholding up to the maximum statutory rate does not by itself cause liability classification of the award. The payment is classified as a financing outflow.

#### Subsidiaries, Employee Trusts, and Cross-Holdings

- Parent shares held by a consolidated subsidiary or consolidated employee benefit trust are eliminated in consolidation and presented as treasury shares.
- Shares held by an equity-method investee in the investor are eliminated to the extent of the investor's interest, and a reciprocal holding reduces equity in the investor's statements.

```mermaid
flowchart TD
    A["Contract to acquire own shares"] --> B{"Shares already acquired?"}
    B -->|Yes| C{"Price significantly above market with other rights such as a standstill?"}
    C -->|Yes| D["Allocate price: fair value of shares to treasury stock, remainder to other elements"]
    C -->|No| E["Record full cost including direct costs"]
    D --> F{"Retire the shares or hold in treasury?"}
    E --> F
    F -->|Hold| G["Cost method: contra-equity treasury stock"]
    F -->|Retire| H["Reduce common stock, APIC, retained earnings"]
    B -->|No, forward or written put| I{"Physical settlement of fixed shares for cash?"}
    I -->|Yes| J["Liability at present value of settlement amount, debit equity"]
    I -->|No, equity classification criteria met| K["Equity-classified contract, no remeasurement"]
    I -->|No, criteria not met| L["Derivative at fair value through earnings"]
```

### Dividends

#### Dividend Types and Accounting

| Type | Recognition | Typical entry at declaration |
| --- | --- | --- |
| Cash dividend | Liability on declaration. No entry on record date. | Dr Retained earnings (or dividends declared); Cr Dividends payable |
| Property (in-kind) dividend | US GAAP: assets generally remeasured to fair value with gain or loss, except spin-offs and similar pro rata distributions at carrying amount (ASC 845-10-30). IFRS: IFRIC 17 liability at fair value of assets, remeasured through settlement, difference to profit or loss. | Dr Retained earnings; Cr Dividends payable (nonmonetary) |
| Small stock dividend (generally below 20% to 25%) | Capitalize fair value of shares issued | Dr Retained earnings (fair value); Cr Common stock (par); Cr APIC (excess) |
| Large stock dividend (above that threshold) or stock split | Treat as split; capitalize par or stated value only if the dividend form is retained | Dr Retained earnings or APIC (par only); Cr Common stock |
| Stock split | No entry other than par adjustment; share counts and per-share data restated retroactively | Memorandum |
| Liquidating dividend | Return of capital | Dr APIC (and sometimes common stock); Cr Cash |
| Scrip or share-alternative dividend | Treated as dividend declared; value attributed to shares issued | Dr Retained earnings; Cr Common stock and APIC |
| Dividends in arrears (cumulative preferred) | Not a liability until declared; disclosed | Memorandum |

**Dividend dates.** Under the T+1 US securities settlement cycle (effective May 2024), the ex-dividend date and record date generally coincide. Under longer cycles the ex-date falls one business day before the record date. Verify the applicable exchange conventions.

```mermaid
flowchart LR
    A["Declaration date: liability recognized, equity reduced"] --> B["Ex-dividend date: shares trade without the dividend entitlement"]
    B --> C["Record date: holders of record fixed, no entry"]
    C --> D["Payment date: liability settled, cash outflow in financing activities"]
```

#### Declared After the Reporting Date

- **US GAAP:** A dividend declared after the balance sheet date but before issuance of the financial statements is a nonrecognized subsequent event (ASC 855). Disclose it, and consider presenting it as a pro forma adjustment where significant.
- **IFRS:** The same outcome under IAS 10.12 to 10.13. A liability is not recognized at the reporting date, and the dividend is disclosed.

#### Worked Examples

**Example 5: Cash Dividend**

On March 1, the board declares a dividend of $0.50 per share. Shares issued are 21,000,000, of which 1,000,000 are in treasury. The record date is March 20 and the payment date is April 15.

- Outstanding shares: 20,000,000. Dividend: 20,000,000 × $0.50 = $10,000,000. Treasury shares do not participate.

**Output** (amounts in USD)

| Date | Account | Debit | Credit |
| --- | --- | --- | --- |
| March 1 | Retained earnings | 10,000,000 |  |
|  | Dividends payable |  | 10,000,000 |
| March 20 | No entry |  |  |
| April 15 | Dividends payable | 10,000,000 |  |
|  | Cash |  | 10,000,000 |

**Example 6: Small and Large Stock Dividends**

An entity has 1,000,000 shares outstanding, $1 par, and a market price of $30.

| Scenario | New shares | Debit retained earnings | Credit common stock | Credit APIC |
| --- | --- | --- | --- | --- |
| 10% stock dividend (small) | 100,000 | 3,000,000 | 100,000 | 2,900,000 |
| 30% stock dividend (large) | 300,000 | 300,000 | 300,000 | 0 |

Prior-period EPS is restated retroactively. If net income was $2,200,000 on 1,000,000 shares ($2.20 per share), restated EPS after the 10% stock dividend is:

$$\frac{2{,}200{,}000}{1{,}100{,}000}=\$2.00$$

Per-share dividend amounts are adjusted the same way: $DPS'=\frac{DPS}{1+s}$ where $s$ is the stock dividend fraction.

**Example 7: Property Dividend**

An entity declares a dividend of marketable securities carried at $2,000,000 with a fair value of $3,000,000.

**Output** (amounts in USD, illustrative sequence under IFRIC 17 and typical US GAAP pro rata treatment for non-spin-off distributions)

| Stage | Account | Debit | Credit |
| --- | --- | --- | --- |
| Declaration | Retained earnings | 3,000,000 |  |
|  | Dividend payable (nonmonetary) |  | 3,000,000 |
| Settlement | Dividend payable | 3,000,000 |  |
|  | Securities |  | 2,000,000 |
|  | Gain on distribution |  | 1,000,000 |

Under US GAAP, when the distribution is a spin-off or similar pro rata distribution, the assets are distributed at carrying amount, and no gain is recognized. The two frameworks differ here.

### Capital Maintenance and Legality of Distributions

#### Surplus Test (Delaware-style)

$$\text{Surplus}=\text{Total assets}-\text{Total liabilities}-\text{Stated capital}$$

Directors may use a reasonable valuation of assets and liabilities, but the valuation must be made in good faith and on a reasonable basis.

**Example 8: Combined Dividend and Repurchase**

| Item | Amount (USD) |
| --- | --- |
| Total assets (fair value basis) | 300,000,000 |
| Total liabilities | 180,000,000 |
| Stated capital | 20,000,000 |
| **Surplus** | **100,000,000** |

A planned dividend of $80,000,000 plus a buyback of $50,000,000 equals $130,000,000, which exceeds surplus by $30,000,000. The combination would impair capital. Directors should size the distribution to remain within surplus and consider solvency over a forward period.

#### Solvency and Creditor Protection

- **Equity insolvency test:** Can the company pay its debts as they fall due after the distribution?
- **Balance sheet test:** Do assets at least cover liabilities and liquidation preferences?
- **Fraudulent transfer law:** A distribution made when the entity is insolvent or rendered insolvent, without reasonably equivalent value, may be challenged by a trustee or creditors. Leveraged recapitalizations that fund dividends or buybacks with new debt receive particular scrutiny.
- **Recipient exposure:** In some regimes (the UK, for example), recipients who knew or had reasonable grounds to know of the unlawfulness must repay.

#### Restricted Payments Covenants

Credit agreements and indentures often limit dividends and buybacks through a "builder" basket and fixed baskets.

**Example 9: Builder Basket**

| Component | Amount (USD) |
| --- | --- |
| Starting amount | 20,000,000 |
| 50% of cumulative consolidated net income since closing (net income 80,000,000) | 40,000,000 |
| Equity contributions received | 10,000,000 |
| Less: prior restricted payments | (15,000,000) |
| **Remaining capacity** | **55,000,000** |

Where cumulative consolidated net income is negative, many agreements deduct 100% of the loss. Definitions of "consolidated net income," "restricted payment," and the treatment of mezzanine equity or redemptions are contract-specific, so the credit documents control.

**Regulated entities.** Banks and insurers face supervisory approval and capital-plan constraints on dividends and repurchases. Under Basel III, an institution's own shares are deducted from Common Equity Tier 1 (CET1) capital.

### EPS and Financial Metrics

#### Basic EPS

$$\text{Basic EPS}=\frac{NI-D_p}{WASO}$$

where $NI$ is net income, $D_p$ is preferred dividends (and other adjustments to income available to common holders), and $WASO$ is the weighted-average number of shares outstanding. Treasury shares are excluded from the date of repurchase and included again from the date of reissuance. A buyback made midyear affects the weighted average only for the portion of the year the shares are out of circulation.

#### Accretion and Dilution of a Buyback

Let $N$ be shares outstanding, $P$ the repurchase price, $B$ the dollars spent, $i$ the pre-tax cost of funds (interest rate on debt or forgone yield on cash), and $t$ the tax rate, assuming the buyback occurs at the start of the period:

$$EPS_{post}=\frac{NI-(1-t)iB}{N-B/P}$$

The buyback is EPS-accretive if and only if:

$$\frac{EPS}{P}>(1-t)i$$

That is, the earnings yield of the stock exceeds the after-tax cost of funds. This is a necessary result of the algebra, but it ignores effects on valuation, risk, and growth.

**Example 10: Accretion Test**

| Input | Value |
| --- | --- |
| Net income | $100,000,000 |
| Shares outstanding | 50,000,000 |
| EPS | $2.00 |
| Share price | $40 (earnings yield 5.0%) |
| Buyback | $200,000,000, debt-funded |
| Tax rate | 25% |

**Output**

| Debt interest rate | After-tax cost | Post-buyback NI | Shares | EPS | Result |
| --- | --- | --- | --- | --- | --- |
| 6% | 4.5% | 91,000,000 | 45,000,000 | $2.022 | Accretive (+1.1%) |
| 8% | 6.0% | 88,000,000 | 45,000,000 | $1.956 | Dilutive (−2.2%) |

#### Book Value per Share and Leverage

A buyback above book value per share lowers book value per share. For example, equity of $500,000,000 on 50,000,000 shares ($10.00 per share) falls to $300,000,000 on 45,000,000 shares ($6.67 per share) after buying 5,000,000 shares at $40. Repeated buybacks funded by debt can push reported equity negative while the business remains economically sound, which complicates leverage comparisons.

#### Payout Analytics

$$\text{Dividend payout ratio}=\frac{\text{Dividends declared}}{NI}\qquad\text{Total payout ratio}=\frac{\text{Dividends}+\text{Net repurchases}}{NI}$$



$$\text{Net repurchase}=\text{Shares repurchased}-\text{Shares issued under compensation and other plans}$$

Gross repurchases can overstate the reduction in share count when most of the activity only offsets dilution from employee awards.

### Presentation, Cash Flow, and Disclosure

#### Statements

- **Balance sheet:** Treasury stock is a deduction in equity. Disclose shares authorized, issued, and outstanding for each class (Regulation S-X Rule 5-02).
- **Statement of changes in equity:** Show purchases, reissuances, retirements, and dividends declared with per-share amounts.
- **Cash flow statement:** Repurchases and dividends paid are financing activities under US GAAP (ASC 230-10-45-15) and financing under IAS 7.17 for repurchases. IAS 7.34 permits dividends paid to be classified as operating or financing.
- **Excise tax on repurchases:** Practice on cash flow classification varies. [Inference] Many entities treat it as a direct cost of the repurchase and classify it with financing flows, but policy should be disclosed.

#### Required Disclosures (Representative)

- **US GAAP and SEC:** Repurchase authorizations and amounts remaining, monthly purchase table (Item 703), dividends declared per share, dividend restrictions (Regulation S-X Rule 4-08(e)), restricted net assets and parent-only financial information where required (Schedule I), ASR terms and accounting, forward contracts and puts on own stock, and subsequent-event dividends.
- **IFRS:** Dividends recognized and the per-share amount (IAS 1.107), proposed dividends not recognized (IAS 1.137), treasury shares held by the entity, its subsidiaries, and associates (IAS 32.34 and IAS 1.79), related-party transactions where shares are purchased from related parties (IAS 24), and capital management disclosures (IAS 1.134 to 1.136).

### Tax Considerations

#### United States Corporate Level

- **Excise tax on repurchases (IRC §4501):** A 1% excise tax applies to the fair market value of stock repurchased by publicly traded U.S. corporations, for repurchases occurring after December 31, 2022, and the issuing corporation (not the selling shareholder) pays it. [beancount](https://beancount.io/blog/2026/05/12/section-4501-stock-buyback-excise-tax-form-7208-1-percent-public-companies-final-regulations-2026-guide)
- **Netting:** The tax base is repurchases reduced by qualifying issuances and statutory exceptions. Statutory exceptions include reorganization-related exchanges, contributions to employer retirement plans, repurchases treated as dividends for tax purposes, and a de minimis threshold for net repurchases below $1 million in the year. The de minimis threshold means no tax is due where net repurchases for the year are under $1 million. [beancount](https://beancount.io/blog/2026/05/12/section-4501-stock-buyback-excise-tax-form-7208-1-percent-public-companies-final-regulations-2026-guide)[policyrisk](https://policyrisk.com/wiki/stock-buyback-excise-tax)
- **Reporting:** Covered corporations report the tax on Form 7208, attached to Form 720. [beancount](https://beancount.io/blog/2026/05/12/section-4501-stock-buyback-excise-tax-form-7208-1-percent-public-companies-final-regulations-2026-guide)
- **Regulations:** Final regulations were reportedly released on November 21, 2025, and were more favorable to taxpayers than the 2024 proposals. [Unverified] Details of the final regulations, transitional relief, and amended-return mechanics should be confirmed against the regulations and IRS guidance. [beancount](https://beancount.io/blog/2026/05/12/section-4501-stock-buyback-excise-tax-form-7208-1-percent-public-companies-final-regulations-2026-guide)
- **Rate and proposals:** A bill introduced in 2026, the Stock Buyback Accountability Act, would raise the rate from 1% to 4%, but the rate stays at 1% unless Congress changes the law. [Unverified] Confirm the current rate before computing or accruing the tax. [smartasset](https://smartasset.com/investing/midterm-election-could-stock-buyback-tax-jump-to-4-percent)
- **Book accounting for the excise tax:** [Inference] The tax is not an income tax, and it is commonly treated as a direct cost of the repurchase. It is recorded as part of the cost of the shares (or as a reduction of equity) with a liability accrued. Practice varies in estimating issuance offsets during the year, so follow the entity's documented policy and current firm guidance.
- **Other US provisions:** Interest on debt used to fund a repurchase is generally deductible, but §162(k) disallows deductions for other amounts paid in connection with a redemption. §5881 imposes a 50% excise tax on greenmail gains.

#### Shareholder Level (Illustrative)

- A redemption is treated as a sale or exchange only if it meets tests such as substantially disproportionate redemption, complete termination of interest, or not essentially equivalent to a dividend (IRC §302). Otherwise it is a distribution (IRC §301) taxed as a dividend to the extent of earnings and profits.
- Qualified dividend rates, withholding on cross-border dividends, and dividends-received deductions for corporate holders depend on holding period and jurisdiction.

#### Other Jurisdictions

- Dividend withholding tax regimes, stamp duty on repurchases (for example, the UK), and tax treatment of buybacks as capital or income distributions differ by country. Verify locally.

### Interaction with Share-Based Payments and Employee Trusts

- **Satisfying awards from treasury shares:** On exercise or vesting, treasury shares are reissued at cost. The difference between cost and proceeds plus recognized compensation cost is adjusted in APIC (and retained earnings if APIC is insufficient under the entity's policy).
- **Anti-dilution programs:** Buybacks to offset dilution from awards reduce the share count increase but consume cash. Excise tax netting recognizes issuances to employees as offsets in the tax base.
- **Employee stock ownership plans (ESOPs):** Unallocated shares held by a leveraged ESOP are presented as a deduction from equity, and the related ESOP debt follows ASC 718-40.
- **IFRS 2:** Shares acquired by the entity or a consolidated trust to settle equity-settled awards are treasury shares, deducted from equity.

### US GAAP and IFRS Comparison

| Topic | US GAAP | IFRS |
| --- | --- | --- |
| Treasury shares | Cost method or retirement method (ASC 505-30) | Deducted from equity (IAS 32.33); no prescribed allocation of components |
| Gain or loss on own-share transactions | Never in profit or loss | Never in profit or loss |
| Forward to purchase own shares for cash | Liability at present value of settlement (ASC 480-10) | Liability at present value of redemption amount (IAS 32.23) |
| Dividend liability | At declaration | At declaration; not for dividends declared after the reporting date (IAS 10.12) |
| Non-cash distributions | Fair value with gain or loss, except spin-offs and similar pro rata distributions at carrying amount (ASC 845-10-30) | Fair value; difference recognized in profit or loss (IFRIC 17) |
| Stock dividends | Small: fair value capitalized; large: par (ASC 505-20) | No specific guidance; bonus issues applied retrospectively in EPS (IAS 33.64) |
| Cash flow classification of dividends paid | Financing only | Financing or operating (IAS 7.34) |
| Cash flow classification of repurchases | Financing | Financing |
| Subsidiary holding parent shares | Treasury shares in consolidation | Treasury shares in consolidation (IFRS 10) |
| Tax on dividends | Generally at shareholder level; excise tax on buybacks is not an income tax | IAS 12.52A to 12.52B and 12.57A for entity-level income tax consequences of dividends |

### Forensic Accounting Perspective

#### Common Red Flags and Schemes

| Red flag | Possible scheme | Detection procedure |
| --- | --- | --- |
| Buybacks timed to the closing weeks of a period, or to the amount needed to meet an EPS target | Earnings management through share count; academic research has found evidence that firms use repurchases to meet or beat EPS thresholds (Almeida, Fos, and Kronlund, 2016) | Compare pre-buyback EPS to targets and consensus; test whether purchases cluster before period end; review incentive compensation metrics |
| Buybacks funded with debt while liquidity deteriorates | Value extraction before distress; weakened creditor position | Free cash flow versus payout, covenant headroom, liquidity forecasts, subsequent-event review |
| Dividends or buybacks exceeding legal capacity | Unlawful distribution | Recompute surplus or distributable reserves; solvency analysis; review board minutes and legal opinions |
| Repurchases at premiums from specific holders | Greenmail, disguised payments to insiders, related-party value transfer | Compare price to VWAP and prevailing bid; identify counterparties; review side agreements, standstill clauses, and board approvals |
| Side agreements, parked shares, or financing of share purchases by affiliates | Circumventing capital-maintenance rules or masking real shareholdings | Trace funds, confirm with transfer agent and custodians, review affiliated-party transactions |
| Gain recognized on sale of treasury shares | Misapplication of own-share accounting to inflate profit | Search for credits to income arising from equity transactions; reperform accounting |
| ASR accounted for incorrectly (full notional as treasury stock, forward element ignored) | Misstated EPS and equity classification | Reperform the two-element accounting; review ASC 815-40 analysis; check share delivery confirmations |
| Forward or put contracts on own stock not recorded | Understating liabilities and overstating equity | Confirm with banks; review derivative registers and trading agreements; search legal documentation |
| Dividends declared but not accrued, or accrued before declaration | Cut-off manipulation | Obtain board resolutions with dates; reconcile dividends payable and shareholder register; test cut-off |
| Item 703 or authorization disclosures do not tie to the ledger | Misreporting repurchase activity | Reconcile broker confirmations, transfer agent records, and treasury stock rollforward to disclosures |
| Excise tax omitted or computed on the wrong base | Understated tax or misclassified cost | Reperform the netting computation; compare Form 7208 workpapers with equity rollforward |
| Intercompany dividends used to create distributable reserves or regulatory capital | Capital round-tripping in groups | Trace cash through the group; test subsidiary distributable reserves; review regulatory capital filings |
| Distributions shortly before insolvency | Value leakage; basis for recovery claims | Timeline of distributions versus going-concern indicators and creditor claims |

**Reference pattern: Carillion plc.** Carillion collapsed in January 2018 after continuing dividend payments while carrying a large pension deficit and weakening cash conversion. A 2018 UK parliamentary report criticized the board's capital allocation. The case illustrates why distributable reserves tests should be reviewed alongside cash generation, pension obligations, and going-concern evidence, not only reported profits.

#### Forensic Analysis Workflow

1. **Collect authority documents:** Board authorizations, repurchase program terms, Rule 10b5-1 plan documents, ASR and forward contracts, dividend resolutions, bylaws, and credit agreements.
2. **Reconcile share counts:** Tie issued, treasury, and outstanding shares to the transfer agent, brokers' trade confirmations, and the treasury stock rollforward.
3. **Reperform accounting:** Cost, retirement allocation, reissuance gains and shortfalls, ASR two-element accounting, forward liability and accretion, and dividend cut-off.
4. **Test legality and solvency:** Recompute surplus or distributable reserves at each distribution date and evaluate forecast liquidity.
5. **Price and timing analysis:** Compare purchase prices with VWAP and the highest independent bid, look for concentration at period end or around earnings, and compare with insider transactions.
6. **EPS and incentive analysis:** Compute EPS before and after buybacks, compare to bonus and performance-share thresholds, and test for bunching just above targets.
7. **Covenant and regulatory analysis:** Recompute restricted payments capacity and regulatory capital deductions.
8. **Journal entry testing:** Review manual entries to treasury stock, APIC, retained earnings, and dividends payable, especially near period end.
9. **Related-party and disclosure review:** Identify counterparties, off-market pricing, undisclosed arrangements, and gaps between authorizations, disclosures, and filings.
10. **Tax computation:** Reperform excise tax netting, exceptions, and period allocation.

### Practitioner Checklist

1. Identify the legal regime: does it allow treasury shares, and what limits distributions?
2. Obtain the board authorization and confirm that actual purchases stay within it.
3. Classify each contract on own shares (equity, liability, derivative) using the settlement terms.
4. Choose and document the cost or retirement method and cost-flow assumption.
5. Allocate ASR consideration between treasury stock and forward contract.
6. Record dividends at declaration, and handle non-cash distributions at the applicable measurement basis.
7. Evaluate stock dividends by size and restate share and per-share data retroactively for splits and stock dividends.
8. Test legal capacity and covenants before each distribution.
9. Compute EPS effects with weighted-average timing, and evaluate ASR and forward dilution.
10. Compute and record the excise tax as applicable, and reconcile to tax filings.
11. Complete cash flow classification, Item 703, dividend-restriction, and subsequent-event disclosures.
12. Reassess classification when contract terms are amended or settlement alternatives change.

### Common Errors

- Recognizing a gain or loss in profit or loss on reissuing treasury shares.
- Paying or accruing dividends on treasury shares.
- Counting treasury shares in the EPS denominator, or ignoring weighted-average timing.
- Confusing the **treasury stock method** (an EPS dilution computation for options and warrants) with **treasury share accounting**.
- Recording the full ASR notional as treasury stock without separating the forward element.
- Failing to record a liability for a physically settled forward or written put on own shares.
- Debiting retained earnings for reissuance shortfalls before exhausting prior APIC from treasury transactions, where policy requires that order.
- Applying fair value capitalization to a large stock dividend, or par value only to a small one.
- Recognizing a dividend liability before declaration, or failing to disclose a dividend declared after year end.
- Classifying repurchases or dividends as operating cash flows under US GAAP.
- Computing the excise tax without netting issuances, or accruing it on the wrong date.
- Treating accounting equity as legal distributable capacity without checking local law.
- Reading "net income" in a covenant as reported GAAP net income without checking the contractual definition.

**Conclusion**

Treasury shares, repurchases, and dividends are the mechanisms through which equity capital flows back to owners. The accounting is generally simple in structure: own-share transactions bypass profit or loss, dividends are liabilities only when declared, and contracts to buy own shares for cash create liabilities. The complexity lies in contract classification (ASRs, forwards, puts), the interaction with EPS, legal capital maintenance, covenants and taxes, and the incentives that make buybacks and dividends a recurring forensic risk. Competent analysis therefore combines reperformance of the accounting with legal-capacity testing, price and timing analytics, reconciliation to external records, and review of the incentives behind each distribution decision.

**Related Topics**

- Earnings per share: basic, diluted, two-class method, and the treasury stock method
- Share-based payment accounting and net settlement features
- Redeemable and mezzanine equity classification of preferred shares
- Equity-linked contracts under ASC 815-40 and IAS 32 fixed-for-fixed
- Debt covenant analysis and restricted payments baskets
- Capital maintenance, distributable reserves, and director liability for unlawful distributions
- Leveraged recapitalizations, fraudulent transfer, and insolvency challenges to distributions
- Spin-offs, nonreciprocal transfers, and IFRIC 17 distributions
- Bank regulatory capital plans, CET1 deductions, and supervisory approval of buybacks
- Forensic analytics of earnings management through share count and payout policy