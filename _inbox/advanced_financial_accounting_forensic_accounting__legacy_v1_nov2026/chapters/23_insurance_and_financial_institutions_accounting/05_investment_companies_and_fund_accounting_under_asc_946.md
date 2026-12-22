## Investment Companies and Fund Accounting under ASC 946


### Scope and Conceptual Foundation

ASC 946, *Financial Services—Investment Companies*, prescribes the specialized US GAAP model for entities that qualify as investment companies. Its main departures from general GAAP are:

- All investments are measured at **fair value**, with changes recognised in earnings.
- Controlled investees are generally **not consolidated**.
- The primary performance measure is the **net increase in net assets from operations**.
- Financial statements include a **schedule of investments** and **financial highlights**.

The model applies to registered funds (mutual funds, ETFs, closed-end funds, unit investment trusts), business development companies (BDCs), and many private funds (hedge funds, private equity, venture capital, private credit, real estate funds).

**Refresher on foundational terms**

| Term | Concise meaning |
| --- | --- |
| Net asset value (NAV) | Total assets less total liabilities of the fund. NAV per share is NAV divided by shares or units outstanding |
| Fair value (ASC 820) | Exit price in an orderly transaction between market participants at the measurement date |
| Investment adviser / general partner (GP) | The party that manages the fund, usually earning management and performance fees |
| Limited partner (LP) / shareholder | An investor whose ownership is tracked through shares or a capital account |
| Capital account | Each partner's balance: contributions plus allocated income, less allocated losses, distributions and withdrawals |
| Carried interest / incentive allocation | Share of fund profits allocated to the GP above a hurdle or high-water mark |
| Regulated investment company (RIC) | Fund that meets Internal Revenue Code Subchapter M tests and passes income through to shareholders, avoiding entity-level tax |
| Master-feeder | Structure where feeder funds invest substantially all assets in a master fund |
| Unit of account | The level at which an asset is aggregated or disaggregated for measurement |
| Blockage factor | A discount for the quantity held relative to trading volume, prohibited by ASC 820 |

**Key Points**

- Investment company status is an accounting classification with its own tests. It is not the same as registration under the Investment Company Act of 1940, although registered funds are investment companies for GAAP purposes.
- Behaviour described here follows US GAAP as issued by the FASB and SEC rules for registered funds. Interpretations, effective dates and thresholds can vary by fund type, and should be confirmed against the current Codification.

### Determining Investment Company Status

#### Assessment Framework

An entity is regulated as an investment company under GAAP if it is regulated under the Investment Company Act of 1940, or if it meets the criteria in ASC 946-10-15, introduced by ASU 2013-08.

**Fundamental characteristics** (all three required, ASC 946-10-15-6):

1. It obtains funds from one or more investors and provides them investment management services.
2. It commits to investors that its business purpose and only substantive activities are investing the funds solely for returns from capital appreciation, investment income, or both.
3. It does not obtain, or have the objective of obtaining, returns or benefits from an investee or its affiliates that are not normally attributable to ownership interests, or that are other than capital appreciation or investment income.

**Typical characteristics** (ASC 946-10-15-7) are weighed on a holistic basis, and an entity lacking one needs a documented explanation:

| Characteristic | Typical investment company | Indicator against status |
| --- | --- | --- |
| Number of investments | More than one | Single investment or a single investee's affiliates |
| Number of investors | More than one | Single investor |
| Investor relationships | Investors are not related parties of the parent or adviser | Investors are related parties |
| Ownership interests | Equity or similar interests (units, partnership interests) | Only debt or non-ownership claims |
| Fair value management | Substantially all investments are managed and evaluated on a fair value basis | Cost or amortised cost management |

The assessment is made at inception and reassessed when there is a change in purpose, design or other facts and circumstances.

```mermaid
flowchart TD
    A["Entity evaluated"] --> B{"Regulated under the Investment Company Act of 1940?"}
    B -- "Yes" --> C["Investment company: apply ASC 946"]
    B -- "No" --> D{"Obtains investor funds and provides investment management services?"}
    D -- "No" --> N["Not an investment company: general GAAP applies"]
    D -- "Yes" --> E{"Business purpose and only substantive activities are investing for appreciation, income, or both?"}
    E -- "No" --> N
    E -- "Yes" --> F{"Obtains returns or benefits from investees other than appreciation or income?"}
    F -- "Yes" --> N
    F -- "No" --> G["Assess typical characteristics: multiple investments, multiple unrelated investors, ownership interests, fair value management"]
    G --> H{"Overall judgement supports investment company status?"}
    H -- "Yes" --> C
    H -- "No" --> N
    C --> I["Reassess on change in purpose or design"]
```

#### Change in Status

- **Becoming an investment company**: the entity applies ASC 946 prospectively, adjusts investments to fair value at the date of change, and recognises the difference in earnings. It also discloses the effect on net assets.
- **Ceasing to be an investment company**: the entity applies other GAAP prospectively, and the fair value of investments at the date of change becomes the new cost basis. Disclosure of the change and its effect is required.
- **Parent entities**: a non-investment-company parent that consolidates an investment company subsidiary retains the subsidiary's specialized accounting in consolidation (ASC 946-810).

#### Fund Types

| Fund type | Regulatory and structural features | Reporting notes |
| --- | --- | --- |
| Open-end mutual fund | Registered, continuous issuance and redemption at daily NAV | Reg S-X Article 6, N-CSR, N-PORT |
| ETF | Registered or exempt, creation and redemption by authorised participants in kind or cash | Same as above, plus premium and discount disclosures |
| Closed-end fund and interval fund | Registered, fixed capital or periodic tender offers | Form N-CSR, offering costs charged to capital |
| Unit investment trust (UIT) | Fixed portfolio, no active management | Limited reporting items |
| Business development company (BDC) | Elects treatment under the 1940 Act, invests in private or thinly traded companies | 10-K and 10-Q, Reg S-X Article 6 and Article 12 schedule |
| Hedge fund | Private, partnership or corporate, performance fees, redemption terms | Capital account roll-forward, side pocket and gate disclosure |
| Private equity and venture fund | Private, commitments and capital calls, carried interest | Level 3 valuations, unfunded commitment disclosure |
| Fund of funds | Invests in other funds | Underlying funds at fair value, often using NAV as a practical expedient |
| Digital asset or commodity trust | Often a grantor trust or similar | [Inference] Some follow ASC 946 and others use other GAAP depending on facts and status |

### Core Measurement Model

#### Investments at Fair Value

Investments are measured at fair value under ASC 946-320 and ASC 820. Changes in fair value are recognised in the statement of operations as **net change in unrealised appreciation or depreciation**, and gains or losses on disposal are **realised gains or losses**.

$$\text{Realised gain} = \text{Proceeds} - \text{Cost basis (tax lot, average cost or other policy)}$$



$$\text{Change in unrealised} = (FV_{end} - Cost_{end}) - (FV_{begin} - Cost_{begin}) + \text{Reversal on realisation}$$

The reversal term takes previously recognised unrealised amounts out of unrealised when the investment is sold, so the same gain is not counted twice.

| Topic | Accounting |
| --- | --- |
| Trade date | Purchases and sales recognised at trade date. Payables and receivables for securities purchased or sold are recorded. |
| Interest income | Accrued, with amortisation of discount and premium (see ASC 946-320). PIK interest is recognised as income and added to cost. BDCs place loans on non-accrual per policy. |
| Dividend income | Recognised on the ex-dividend date, net of foreign withholding taxes unless reclaimable |
| Securities lending | Lending income recognised, collateral reinvestment disclosed, securities on loan disclosed |
| Repurchase agreements | Collateralised borrowing or lending, with collateral and counterparty disclosure |
| Short sales | Liability measured at fair value, dividend and interest on shorted positions are expenses |
| Foreign currency | ASC 830 and ASC 946-830. An investment company is not required to separate the effect of exchange rate changes from price changes in operations, but may do so. |
| Derivatives | Fair value through earnings. Hedge accounting is not applied. Disclosures under ASC 815 apply, with an exemption from some presentation items. |
| Restricted securities | Fair value with consideration of restrictions, subject to the new ASU 2026-03 requirement discussed below |

#### Consolidation

An investment company generally does **not consolidate** investees. It measures them at fair value, whether or not it controls them. There are narrow exceptions (ASC 946-810):

- A controlled operating entity that provides substantially all of its services to the investment company or its affiliates is consolidated.
- Wholly owned subsidiaries formed to hold investments (for example, a Cayman commodity subsidiary of a registered fund) are commonly consolidated, subject to SEC rules and fund policy. [Inference: practice and requirements differ across fund types, so verify before applying.]
- An investment company does not apply the equity method to investees. Financial support disclosures and consolidated VIE guidance do not apply as they do to commercial entities.

**Master-feeder structures**: the feeder records its investment in the master at fair value (usually the feeder's proportionate share of master NAV), and the master's financial statements are included with or provided alongside the feeder's. The feeder allocates income to its investors, and expenses at both levels are reflected in the feeder's financial highlights.

#### Fair Value Hierarchy and NAV Practical Expedient

| Level | Inputs | Typical funds' assets |
| --- | --- | --- |
| Level 1 | Quoted prices for identical instruments in active markets | Listed equities, ETFs, exchange-traded futures |
| Level 2 | Observable inputs other than Level 1 | Corporate bonds priced by vendors, OTC derivatives, certain loans |
| Level 3 | Significant unobservable inputs | Private company equity, private credit, real estate, complex derivatives |
| NAV expedient | Not categorised in the hierarchy | Investments in funds, where NAV per share is used as fair value under ASC 820-10-35-59 |

A fair value determination must reflect the unit of account. A **blockage factor** based on the size of the position relative to trading volume is prohibited for Level 1 inputs (ASC 820-10-35-44). Registered funds also follow Rule 2a-5 under the 1940 Act, which requires board oversight or designation of a valuation designee with documented methodologies, testing and reporting.

```mermaid
flowchart TD
    A["Investment identified for valuation"] --> B{"Quoted price in an active market for identical instrument?"}
    B -- "Yes" --> C["Level 1: use quoted price, no blockage factor"]
    B -- "No" --> D{"Fund interest with NAV per share and practical expedient eligible?"}
    D -- "Yes" --> E["Use NAV, adjust for known differences from measurement date, not in hierarchy"]
    D -- "No" --> F{"Significant inputs observable?"}
    F -- "Yes" --> G["Level 2: vendor price, matrix pricing, observable model inputs"]
    F -- "No" --> H["Level 3: market, income or cost approach with calibration"]
    H --> I["Valuation committee review, back-testing and documentation"]
    G --> J["Pricing vendor challenge and tolerance testing"]
    C --> K["Disclose level, techniques and significant unobservable inputs as required"]
    E --> K
    I --> K
    J --> K
```

#### New Requirement: Contractual Sale Restrictions (ASU 2026-03)

ASU 2022-03 had clarified that an entity does not consider a contractual restriction on the sale of an equity security when measuring fair value, because the restriction is a characteristic of the holder and not of the security. In 2026, the FASB created a narrow exception for investment companies.

- On 9 September 2026 the FASB issued ASU 2026-03, which amends ASC 820 so that investment companies in the scope of ASC 946 must consider the effect of a contractual sale restriction when measuring an equity security's fair value. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/fasb-asu-contractual-sale-restrictions)
- The effect is incorporated by applying a discount that reflects what market participants would demand for being unable to sell during the restriction period, whether the restriction is viewed as a characteristic of the holder or of the security. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/fasb-asu-contractual-sale-restrictions)
- Restrictions arising from a separate arrangement, such as pledging the securities as collateral for a borrowing, are outside the ASU, and it applies only to equity securities and not to other asset classes. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/fasb-asu-contractual-sale-restrictions)
- Investment companies must also disclose the amount of the discount attributable to contractual sale restrictions included in the fair value measurement, in addition to existing ASC 820-10-50-6B disclosures. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/fasb-asu-contractual-sale-restrictions)
- The ASU is effective for annual periods beginning after 15 December 2027, including interim periods within them, with early adoption permitted. It applies prospectively, including to restrictions already in effect on the adoption date, with the adjustment recognised in current-period earnings and disclosed. [deloitte](https://dart.deloitte.com/USDART/home/publications/deloitte/heads-up/2026/fasb-asu-contractual-sale-restrictions)
- Entities that are not investment companies continue to exclude the restriction from fair value.

The stakeholder concerns that prompted the change, in the FASB's words as reported by practitioners, were overstated NAV, distorted performance and management fees, and inconsistent outcomes among purchasing, redeeming and remaining shareholders.

**Example**

A registered fund holds 1,000,000 shares of a listed company. The unrestricted quoted price is CU 10.00, and the shares are subject to a lock-up with six months remaining. A discount of 8% is supported by a valuation technique reflecting the restriction period and volatility. [Inference: the ASU does not prescribe a specific technique, and the percentage here is illustrative.]

| Measure | Before ASU 2026-03 adoption (ASU 2022-03 basis) | After adoption |
| --- | --- | --- |
| Fair value | 1,000,000 × 10.00 = CU 10,000,000 | 10,000,000 × (1 − 0.08) = CU 9,200,000 |
| Adoption adjustment (earnings) |  | CU 800,000 decrease |

**Output**

- With 5,000,000 shares outstanding, NAV per share falls by CU 0.16 (800,000 / 5,000,000) on first application.
- The fund discloses the CU 800,000 adjustment in the adoption period and the discount amount included in fair value in each period in which the restriction affects measurement.
- Performance and fee calculations based on NAV are affected prospectively, and funds should assess whether fee agreements or governing documents need clarification.

### Income Statement, Net Assets and Presentation

#### Components of the Financial Statements

| Statement or note | Content |
| --- | --- |
| Statement of assets and liabilities | Investments at fair value (with cost), cash, receivables and payables for securities, accrued fees, capital shares or partners' capital, and net assets with NAV per share |
| Schedule of investments | Issuer, security type, quantity, fair value and percent of net assets, grouped by type, industry or country. Registered funds follow Reg S-X Article 12. Private funds present a condensed schedule showing investments above 5% of net assets. |
| Statement of operations | Investment income, expenses, net investment income, realised gains and losses, change in unrealised appreciation or depreciation, and net increase in net assets from operations |
| Statement of changes in net assets | Operations, distributions, and capital share transactions (subscriptions, redemptions, reinvestments) |
| Statement of cash flows | Required unless the exemption in ASC 230-10-15-4(c) is met |
| Financial highlights (ASC 946-205-50) | Per-share data (for share-based funds), total return, ratio of expenses and net investment income to average net assets, portfolio turnover (registered funds) |
| Notes | Accounting policies, fair value hierarchy, derivatives, risks, related parties and fees, commitments, tax, subsequent events |

The cash flow statement exemption in ASC 230-10-15-4(c) is available only if conditions are met. These include substantially all investments being highly liquid and carried at fair value, little or no debt, and a statement of changes in net assets being presented. Funds using leverage or holding illiquid investments, such as BDCs and many private funds, typically present a cash flow statement.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 360" width="760" height="360" role="img" aria-labelledby="fs1">
<title id="fs1">Fund Performance and Net Asset Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="360" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Fund Performance and Net Asset Flow (svg_diagram)</text>
<rect x="30" y="55" width="210" height="55" fill="#cfe2f3" stroke="#1f4e79" stroke-width="1.5" />
<text x="135" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Net investment income</text>
<text x="135" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Income less expenses</text>
<rect x="275" y="55" width="210" height="55" fill="#d9ead3" stroke="#38761d" stroke-width="1.5" />
<text x="380" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Net realised gain or loss</text>
<text x="380" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">On sales, settlements, FX</text>
<rect x="520" y="55" width="210" height="55" fill="#fff2cc" stroke="#bf9000" stroke-width="1.5" />
<text x="625" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#111111">Net change in unrealised</text>
<text x="625" y="97" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Fair value less cost movements</text>
<line x1="135" y1="110" x2="300" y2="158" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="380" y1="110" x2="380" y2="158" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="625" y1="110" x2="460" y2="158" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="180" y="160" width="400" height="55" fill="#fce5cd" stroke="#b45f06" stroke-width="1.5" />
<text x="380" y="183" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Net increase in net assets from operations</text>
<text x="380" y="202" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Statement of operations bottom line</text>
<line x1="380" y1="215" x2="380" y2="248" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<rect x="30" y="250" width="130" height="55" fill="#efefef" stroke="#555555" stroke-width="1.5" />
<text x="95" y="274" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Subscriptions and</text>
<text x="95" y="291" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">redemptions</text>
<rect x="180" y="250" width="400" height="55" fill="#e6d9f2" stroke="#674ea7" stroke-width="1.5" />
<text x="380" y="273" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" fill="#111111">Ending net assets and NAV per share</text>
<text x="380" y="292" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Beginning + operations + capital activity - distributions</text>
<rect x="600" y="250" width="130" height="55" fill="#efefef" stroke="#555555" stroke-width="1.5" />
<text x="665" y="283" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Distributions</text>
<line x1="160" y1="277" x2="178" y2="277" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<line x1="600" y1="277" x2="582" y2="277" stroke="#444444" stroke-width="1.5" marker-end="url(#ar)" />
<text x="380" y="340" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#444444">Statement of changes in net assets reconciles beginning to ending net assets</text>
</svg>

#### Expenses, Fees and Organisation Costs

| Item | Treatment |
| --- | --- |
| Management fee | Expense accrued on average net assets, committed capital or invested capital, according to the agreement |
| Performance fee (registered funds) | Fulfilment-type fulcrum fees are expenses, and the fulcrum structure must comply with the 1940 Act |
| Carried interest or incentive allocation (private funds) | Allocation of profits to the GP capital account, not an expense, using a hypothetical liquidation at period end |
| Organisation costs | Expensed as incurred |
| Offering costs | Continuously offered funds defer and amortise over 12 months. Closed-end funds typically charge them to paid-in capital at issuance. [Inference: confirm against ASC 946-20 and the fund's policy.] |
| Expense waivers and reimbursements | Presented as reductions to expenses, with disclosure of recoupment rights and expiry (commonly three years) |
| 12b-1 and shareholder servicing | Class-specific expenses allocated to the relevant share class |
| Fund of funds | Expenses of underlying funds are indirect and are excluded from the expense ratio but disclosed in the prospectus fee table |

#### Distributions and Tax

- **RICs** (IRC Subchapter M) generally distribute at least 90% of investment company taxable income to avoid entity-level tax, and must meet diversification and income tests. Excise tax applies if distributions are inadequate.
- Book-tax differences are classified as permanent (reclassified among components of net assets) or temporary (reversing). Components of distributable earnings are disclosed.
- **Partnerships and similar pass-through funds** recognise no income tax at the fund level, and tax is borne by investors. Taxable blockers and corporate subsidiaries recognise current and deferred taxes under ASC 740.
- Funds assess uncertain tax positions under ASC 740 and may accrue foreign capital gains taxes on appreciated securities.

### Net Asset Value and Capital Account Mechanics

#### NAV and Pricing

$$NAV = \text{Total assets} - \text{Total liabilities}$$



$$NAV_{per\ share} = \frac{NAV}{\text{Shares outstanding}}$$

Open-end funds strike NAV at least once per business day under the forward pricing rule (Rule 22c-1), typically as of the close of the NYSE. Purchases and redemptions are processed at the next calculated NAV.

- **Multiple-class funds** (Rule 18f-3) allocate income and gains by relative net assets, and expenses by class. Each class has its own NAV.
- **NAV errors**: funds adopt board-approved policies for identification, correction and compensation, commonly based on materiality thresholds (often cited at 0.5% of NAV for non-money-market funds). [Inference: policies and thresholds vary and depend on fund type and board decisions.]

#### Mutual Fund Statement and Highlights Example

**Example**

A fund has average net assets of CU 200,000,000 over the year.

| Statement of operations | CU |
| --- | --- |
| Dividend income | 1,200,000 |
| Interest income | 300,000 |
| **Total investment income** | **1,500,000** |
| Advisory fee (0.60% of average net assets) | (1,200,000) |
| Administration and other expenses | (250,000) |
| Fee waiver | 50,000 |
| **Net expenses** | **(1,400,000)** |
| **Net investment income** | **100,000** |
| Net realised gain | 2,500,000 |
| Net change in unrealised appreciation | 3,100,000 |
| **Net increase in net assets from operations** | **5,700,000** |

**Ratios**

$$\text{Net expense ratio} = \frac{1{,}400{,}000}{200{,}000{,}000} = 0.70\%$$



$$\text{Gross expense ratio} = \frac{1{,}450{,}000}{200{,}000{,}000} = 0.725\%$$



$$\text{NII ratio} = \frac{100{,}000}{200{,}000{,}000} = 0.05\%$$



$$\text{Portfolio turnover} = \frac{\min(\text{Purchases}, \text{Sales})}{\text{Average net assets}} = \frac{70{,}000{,}000}{200{,}000{,}000} = 35\%$$

where purchases were CU 80,000,000 and sales CU 70,000,000, excluding short-term securities.

**Per-share data and total return**

| Line | CU per share |
| --- | --- |
| NAV, beginning | 19.40 |
| Net investment income | 0.35 |
| Net realised and unrealised gain | 0.95 |
| Distributions | (0.70) |
| **NAV, end** | **20.00** |

$$\text{Total return} = \frac{20.00 + 0.70 - 19.40}{19.40} = 6.70\%$$

The return assumes distributions are reinvested at the period-end NAV for simplicity, and the reported figure applies reinvestment at actual dates.

#### Private Fund Capital Accounts and Carried Interest

Private fund partners' capital is allocated through capital accounts. For performance allocations, the fund determines each partner's capital as if the fund were liquidated at its fair values at the reporting date, then applies the partnership agreement's waterfall (the hypothetical liquidation approach). The carried interest is therefore recognised periodically, including unrealised amounts, and can reverse (clawback).

**Example**

A fund's LPs contributed CU 100,000,000. The agreement provides a return of capital, an 8% annual compounded preferred return over three years, a 100% GP catch-up, then an 80/20 split. At the reporting date, hypothetical liquidation proceeds equal fair value net assets of CU 150,000,000.

**Step 1: Return of capital**

CU 100,000,000 to LPs.

**Step 2: Preferred return**

$$100{,}000{,}000 \times (1.08^3 - 1) = 25{,}971{,}200$$

**Step 3: GP catch-up**

Remaining proceeds are $150{,}000{,}000 - 100{,}000{,}000 - 25{,}971{,}200 = 24{,}028{,}800$. The catch-up $C$ gives the GP 20% of cumulative profit distributed:

$$C = 0.20 \times (25{,}971{,}200 + C) \Rightarrow C = 6{,}492{,}800$$

**Step 4: Residual split**

Remaining: $24{,}028{,}800 - 6{,}492{,}800 = 17{,}536{,}000$, split 80% to LPs (CU 14,028,800) and 20% to the GP (CU 3,507,200).

| Recipient | Amount (CU) |
| --- | --- |
| LPs: capital, preferred return and residual | 100,000,000 + 25,971,200 + 14,028,800 = 140,000,000 |
| GP: catch-up and residual (carried interest) | 6,492,800 + 3,507,200 = 10,000,000 |

**Output**

- Total profit is CU 50,000,000, and the carried interest of CU 10,000,000 is exactly 20% of it, confirming that the catch-up is complete.
- If CU 6,000,000 was accrued at the prior period end, the entry increases the accrual by CU 4,000,000, with a debit to LP capital (allocation) and a credit to the GP's capital account or carried interest payable.
- If fair values fall, the accrual reverses, and any clawback obligation is assessed against the agreement and the GP's guarantees.

**Hedge fund features**: equalisation (or series accounting) to treat investors entering at different NAVs fairly, high-water marks, side pockets for illiquid investments, redemption gates and suspensions, and redemptions payable (a liability once the redemption is effective). Each is disclosed.

### Fund Types: Specific Accounting Matters

#### Business Development Companies

- Elect to be regulated as BDCs under the 1940 Act, file 10-K and 10-Q, and generally also elect RIC tax treatment.
- Interest income recognition includes OID, PIK and non-accrual policies. Interest on loans is placed on non-accrual when collectability is doubtful, per policy.
- **Incentive fees** are commonly two parts: an income-based fee and a capital-gains fee. The GAAP accrual for the capital gains fee includes unrealised appreciation, computed as if the portfolio were liquidated, even if the contractual fee is payable only on realised gains.
- **Asset coverage** limits leverage. In general a BDC must maintain asset coverage of at least 150% (if it meets approval and disclosure conditions) or 200% otherwise:

$$\text{Asset coverage} = \frac{\text{Total assets} - \text{liabilities not representing senior securities}}{\text{Senior securities}}$$

For example, a BDC with total assets of CU 600,000,000 and borrowings of CU 250,000,000 (the only senior securities) has asset coverage of 600 / 250 = 240%. At a 150% minimum, maximum senior securities are 600 / 1.5 = CU 400,000,000, so it has CU 150,000,000 of additional borrowing capacity before new investments or asset value changes. [Inference: the coverage test depends on the BDC's elected threshold.]

#### Private Equity and Venture Funds

- Portfolio companies are mostly Level 3, valued using market approaches (comparable multiples, recent transactions), income approaches (discounted cash flows) and cost approaches. Valuations are **calibrated** to the transaction price at initial recognition and updated for changes in inputs. The AICPA valuation guide for portfolio company investments of venture capital and private equity funds is a common reference.
- **Capital calls and unfunded commitments** are disclosed. Subscription lines of credit are borrowings of the fund, and their use affects IRR, so disclosure of the facility terms and amounts is important.
- **Fees**: management fees on committed capital during the investment period and on invested capital thereafter are typical, and fee offsets for transaction or monitoring fees are reflected as reductions of fee expense according to the agreement.

#### Funds of Funds

- Underlying funds are measured at fair value, usually at NAV as a practical expedient, with disclosures of redemption terms, notice periods and unfunded commitments by strategy.
- The measurement date for NAV may precede the fund's reporting date. The fund adjusts for known events, including subsequent contributions and distributions, and for significant market movements. [Inference: adjustments require judgement and documentation.]

#### Funds With Derivatives and Leverage

- Futures, forwards, swaps and options are fair valued, with daily variation margin on futures often treated as a settlement of unrealised gains and losses. Initial margin and collateral are disclosed as restricted cash or pledged securities.
- Registered funds follow Rule 18f-4, which imposes derivatives risk management programs, value-at-risk limits and reporting, and Rule 12d1-4 for fund-of-funds arrangements.

### SEC and Regulatory Reporting for Registered Funds

| Requirement | Summary |
| --- | --- |
| Regulation S-X Article 6 | Form and content of financial statements for registered funds and BDCs |
| Form N-CSR | Annual and semiannual reports, with certifications and audited annual financial statements |
| Form N-PORT | Monthly portfolio holdings reporting to the SEC, with public disclosure of certain periods. [Unverified: amendments have carried phased compliance dates, so confirm the current schedule.] |
| Form N-CEN | Annual census report |
| Tailored shareholder reports | Streamlined shareholder reports under the amended rule, with additional information made available online |
| Rule 2a-5 | Fair value determination framework, valuation designee, testing and board reporting |
| Rule 22e-4 | Liquidity risk management program and liquidity classification |
| Rule 18f-4 | Derivatives risk management |
| Money market fund reforms | Liquidity and fee provisions for money market funds. [Unverified: confirm current requirements.] |
| Form PF | Confidential reporting for registered investment advisers to private funds |
| Auditing and custody | Audits under PCAOB standards for registered funds. Custody and surprise examination requirements for advisers. |

Industry practice is also shaped by the AICPA Audit and Accounting Guide: Investment Companies and the AICPA valuation guides.

### Forensic Accounting Perspective

Fund reporting rests on valuations, fee calculations and custody arrangements, and each is a fraud and misstatement risk. Public examples include the Madoff Ponzi scheme, in which trading and custody records were fabricated, and the 2015 Third Avenue Focused Credit Fund liquidation, which highlighted liquidity mismatch between holdings and redemption rights.

| Indicator | Possible implication | Forensic procedure |
| --- | --- | --- |
| Level 3 marks consistently above subsequent exit prices | Inflated NAV, performance and fees | Back-test marks against realisations and the last mark before exit |
| Marks that rise in the quarter before fundraising or fee resets | Valuation manipulation | Compare valuation timing with fundraising and fee calendars and review valuation committee minutes |
| Returns with unusually low volatility and high serial correlation | Return smoothing or fictitious returns | Compute $\rho_1 = Cov(r_t, r_{t-1})/Var(r_t)$ on monthly returns and compare to strategy peers |
| Reported returns that do not match market data for stated strategy | Fictitious trades | Reconcile trades to broker and exchange records and obtain direct custodian confirmations |
| Reliance on the NAV practical expedient without confirmation of the underlying fund's NAV and audit | Unsupported valuation | Obtain underlying statements, test recent audited financial statements and reconcile capital activity |
| Stale prices on thinly traded or vendor-priced securities | Mispriced NAV | Compare vendor prices to trades and alternative sources and test price challenges |
| Related-party counterparties or valuation inputs | Non-arm's-length marks | Trace valuation inputs to independent sources and review related-party disclosures |
| Management fees computed on inflated or incorrect fee bases | Fee overstatement | Recompute fees from the agreement, including offsets, waivers and billing basis |
| Carried interest accrual inconsistent with hypothetical liquidation | Misallocated profits | Rebuild the waterfall at fair value, test clawback and catch-up mechanics |
| Cross trades or trade allocation favouring certain accounts | Cherry-picking | Analyse allocation timing, post-trade performance by account and pre-allocation records |
| Quarter-end spikes in leverage or repo activity that reverse after period end | Window dressing | Compare average and period-end balances and review subsequent events |
| Undisclosed side pockets, gates or redemption suspensions | Liquidity misrepresentation | Review governing documents, investor correspondence and redemption queues |
| Expense allocations among funds that shift cost to a favoured vehicle | Misallocation of expenses | Test allocation policy and recompute allocations by fund and class |
| Classification of unobservable-input assets in Level 2 | Understated risk and disclosures | Review inputs against hierarchy definitions and vendor documentation |
| Large unexplained differences between realised and unrealised components | Gains management or misclassification | Re-perform realised and unrealised roll-forwards by position |

**Key Points**

- Recompute NAV from custodian and broker records independently, and trace subscriptions and redemptions to bank statements and investor records.
- Test governance evidence: valuation policies, committee minutes, board materials for registered funds and the independence of pricing sources.
- Test how ASU 2026-03 is applied once effective, including discount methodology, consistency across funds with the same restricted securities, and the required disclosure of the discount amount.

### Common Pitfalls

- Treating an entity as an investment company because it holds investments, without evaluating the fundamental and typical characteristics.
- Consolidating controlled portfolio companies or applying the equity method in an ASC 946 fund.
- Applying hedge accounting to fund derivatives.
- Applying a blockage factor to Level 1 positions.
- Using the NAV practical expedient without considering whether the investee reports at fair value and whether the investment is in the scope of the expedient.
- Treating carried interest as a management expense instead of an allocation, or accruing it on a realised basis only.
- Omitting the cash flow statement without confirming that every exemption condition in ASC 230-10-15-4(c) is met.
- Ignoring that, once ASU 2026-03 is effective, investment companies reflect the sale restriction discount for contractual restrictions, but non-investment-company parents and other entities do not.
- Reporting financial highlights using inconsistent investor-class or time-weighted bases.
- Forgetting that offering costs, organisation costs and expense waivers each have specific timing and presentation rules.

**Conclusion**

ASC 946 replaces the transaction-based model of commercial entities with a fair value, net-assets model built for entities that exist to generate returns from investing. Correct application requires three things. First, a documented determination that the entity is an investment company. Second, rigorous fair value measurement and governance, now extended by ASU 2026-03 for contractual sale restrictions on equity securities. Third, correct capital account, fee and carried interest mechanics for the specific fund structure. Because most of a fund's value is set by estimates and most of its economics depend on fee formulas applied to those estimates, forensic review should concentrate on valuation support, independent confirmation of existence and custody, and recomputation of fees, allocations and NAV.

**Related Topics**

- ASC 820 fair value measurement: hierarchy, calibration and the NAV practical expedient
- Investment Company Act of 1940: Rules 2a-5, 12d1-4, 18f-3, 18f-4, 22c-1 and 22e-4
- Regulated investment company taxation under Subchapter M
- Business development company regulation and asset coverage
- Private equity and venture capital valuation techniques
- Hedge fund accounting: equalisation, series accounting, side pockets and gates
- Master-feeder and fund-of-funds structures
- Derivatives, margin and collateral accounting in funds
- ASC 810 consolidation and VIE analysis for non-investment-company parents
- Fund audits: custody confirmations, valuation testing and PCAOB standards
- Fund fraud detection and return analytics
- Digital asset funds and trusts

**Next Steps**

- Build a hypothetical liquidation waterfall model with preferred return, catch-up, clawback and multiple closings, and reconcile it to a sample set of financial statements.
- Prepare a Level 3 valuation file with calibration, sensitivity and a back-test against exits, then model the ASU 2026-03 discount for restricted equity holdings.
- Rebuild financial highlights, expense ratios and turnover for a published registered fund from its financial statements and N-CSR.
- Verify the current status of SEC fund reporting amendments, and the adoption timeline for ASU 2026-03, before applying them to a specific fund.