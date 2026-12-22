## Broker Dealer and Asset Manager Accounting


### Scope and Purpose

Broker-dealers (BDs) and asset managers (investment advisers, fund sponsors, alternative managers) are both "capital-markets intermediaries", but their accounting models differ sharply:

| Dimension | Broker-Dealer | Asset Manager |
| --- | --- | --- |
| Core activity | Executes, clears, finances and underwrites securities transactions; holds customer assets | Manages client portfolios or funds for a fee |
| Balance sheet | Large, liquidity-ordered, leveraged by repo, stock loan and customer payables | Typically small and asset-light, but may consolidate funds |
| Primary revenue | Commissions, principal transactions, underwriting, interest spread, advisory fees | Management fees (AUM-based), performance fees, carried interest, distribution fees |
| Key regulatory capital | SEC Rule 15c3-1 net capital; Rule 15c3-3 customer protection | Advisers Act custody and marketing rules; fund-level rules (Investment Company Act) |
| Principal GAAP | ASC 940 (Broker-Dealers), ASC 820, ASC 606, ASC 860 | ASC 606, ASC 946 (fund level), ASC 810, ASC 323 |
| Primary fraud exposure | Customer asset misappropriation, net capital manipulation, mismarking, unauthorized trading | Fee manipulation, cherry-picking, valuation fraud, Ponzi structures, performance misrepresentation |

This reference covers (A) broker-dealer accounting and regulatory computations, (B) asset manager accounting, and (C) forensic techniques for both. Regulatory thresholds and compliance dates change; confirm against current rule text before relying on any figure here.

### Standards and Regulatory Framework

| Area | Source | Relevance |
| --- | --- | --- |
| Industry GAAP | ASC 940 (Broker-Dealers), ASC 946 (Investment Companies) | Trade-date accounting, fair-value measurement, investment company reporting |
| Revenue | ASC 606 | Commissions, advisory fees, performance fees (variable consideration), principal vs. agent |
| Fair value | ASC 820 | Level 1/2/3 hierarchy, NAV practical expedient (ASC 820-10-35-59) |
| Transfers | ASC 860, ASC 210-20 | Repo and securities-lending accounting; balance-sheet netting |
| Consolidation | ASC 810 (VIE and voting interest) | Seed capital, sponsored funds, fee arrangements (ASC 810-10-55-37) |
| Credit losses | ASC 326 | Margin loans and customer receivables (collateral maintenance practical expedient) |
| Contingencies | ASC 450 | Clawbacks, regulatory settlements, arbitration |
| BD capital | SEC Rule 15c3-1; FINRA Rule 4110 | Net capital, aggregate indebtedness, haircuts |
| Customer protection | SEC Rule 15c3-3; Rule 8c-1 | Reserve formula, possession or control, hypothecation limits |
| Books and reports | SEC Rules 17a-3, 17a-4, 17a-5, 17a-13 | Records, retention, annual audited reports, FOCUS, quarterly securities counts |
| Margin | Regulation T; FINRA Rule 4210 | Initial 50% (Reg T), maintenance 25% for long equity (minimum) |
| Adviser rules | Advisers Act Rules 206(4)-2 (custody), 206(4)-1 (marketing) | Surprise examinations, performance advertising |
| Fund rules | Investment Company Act Rules 2a-5 (valuation), 2a-7 (money market), 22c-1 (forward pricing) | Fair-value determination, NAV strike |
| IFRS equivalents | IFRS 9, 10 (investment entity exception), 13, 15 | Where IFRS applies instead of US GAAP |

### Part A: Broker-Dealer Accounting

#### Business Model and Revenue Streams

- **Agency commissions:** Executing client orders for a fee.
- **Principal transactions:** Gains and losses on securities held in inventory, including market-making spreads and markups.
- **Underwriting and advisory:** Gross spread on securities offerings and fees for M&A or capital-markets advisory.
- **Net interest:** Margin loan interest, stock-borrow/loan rebate spreads, repo spreads.
- **Asset-based fees:** Wrap and advisory accounts, sweep-program fees, 12b-1 and trailing commissions.
- **Other:** Payment for order flow, clearing fees, account fees.

**Key Points**

- BDs prepare an **unclassified balance sheet**, with assets ordered by liquidity.
- Securities transactions are recorded on **trade date**, not settlement date (ASC 940-320).
- The firm's financial statements and its regulatory computations (net capital, reserve formula) use related but different measurement rules, so a reconciliation between the two is a standard audit and forensic checkpoint.

#### Trade Lifecycle and Accounting Touchpoints

```mermaid
flowchart TD
    A["Order received"] --> B["Execution on trade date T"]
    B --> C["Record trade on T: inventory at fair value or customer receivable/payable"]
    C --> D["Allocation and confirmation"]
    D --> E["Clearing via NSCC / FICC"]
    E --> F["Settlement at T+1 and DTC book-entry movement"]
    F --> G["Update stock record and general ledger"]
    G --> H["Daily or weekly reserve computation (Rule 15c3-3)"]
    G --> I["Net capital computation (Rule 15c3-1)"]
    H --> J["FOCUS reports and annual audited report (Rule 17a-5)"]
    I --> J
    G --> K["Aged fails and break reconciliation"]
```

US equity and most other securities settlement moved to **T+1** on May 28, 2024. The SEC's Treasury clearing mandate (cash Treasuries and repos to central clearing) was extended by the SEC to late 2026 and mid-2027 respectively [Unverified: confirm current compliance dates].

#### Trade-Date Accounting

On trade date, the firm records the economic exposure immediately. Settlement-date accounting is not acceptable for BD financial statements, although the trade-date/settlement-date difference creates receivable and payable balances.

**Example: Inventory purchase and mark-to-market**

```plaintext
Trade date (buy 10,000 shares at USD 10.00 for inventory):
  Dr Securities owned, at fair value        100,000
      Cr Payable to broker-dealers and
         clearing organizations                      100,000

Settlement date (T+1):
  Dr Payable to broker-dealers and
     clearing organizations                 100,000
      Cr Cash                                        100,000

Period end (fair value USD 10.30):
  Dr Securities owned, at fair value          3,000
      Cr Principal transactions (gain)                 3,000
```

**Example: Riskless principal trade with markup**

The firm buys 1,000 shares at 49.95 and simultaneously sells to a customer at 50.00.

```plaintext
Trade date:
  Dr Receivable from customers               50,000
      Cr Payable to clearing organization              49,950
      Cr Principal transactions (markup)                   50

Settlement date:
  Dr Payable to clearing organization        49,950
      Cr Cash                                          49,950
  Dr Cash                                    50,000
      Cr Receivable from customers                     50,000
```

#### Fair Value and the ASC 820 Hierarchy

ASC 820 classifies fair-value inputs into **Level 1** (quoted prices in active markets for identical instruments), **Level 2** (observable inputs other than Level 1) and **Level 3** (unobservable inputs). Most BD inventory (listed equities, Treasuries) is Level 1 or 2; thinly traded credit, structured products and private placements land in Level 3 and carry the highest valuation-fraud risk.

**Forensic checkpoints**

- Pricing source independence: does the trading desk set its own marks?
- Level 3 transfers in and out of Level 3 around period-end.
- Differences between internal marks and third-party prices (broker quotes, pricing vendors).
- Day-one gains on illiquid positions.

#### Revenue Recognition (ASC 606)

| Stream | Typical recognition | Notes |
| --- | --- | --- |
| Agency commissions | Trade date, at a point in time | Performance obligation satisfied when the order is executed |
| Underwriting fees | Offering pricing or closing date | Gross spread; expenses are generally recorded as incurred and not deferred unless the deal is abandoned (judgment) |
| Advisory (M&A) retainers | Over time, as services are rendered | Success fees are variable consideration, constrained until the uncertainty resolves (ASC 606-10-32-11 to 32-13) |
| Wrap/advisory account fees | Over the billing period | Billed quarterly in advance on beginning assets, or in arrears on average assets |
| 12b-1 and trailing commissions | Over time, as assets and holding periods are known | Constrained until the AUM-linked amount is determinable |
| Principal transactions | Fair-value change, outside ASC 606 | Trading gains are not contracts with customers |

**Principal vs. agent (ASC 606-10-55-36 to 55-40):** A BD that controls the service before transfer reports gross revenue; one that arranges for another party to provide it reports net. This judgment affects revenue and margin reporting without changing net income, so it is a common area of reclassification.

#### Underwriting Accounting

In a firm-commitment underwriting, the underwriter buys the securities from the issuer and resells them to investors. The **gross spread** is typically split among a management fee, an underwriting fee and a selling concession; the 20/20/60 split below is illustrative and varies by deal.

| Component | Share of spread | Amount (1,000,000 shares, spread of USD 1.50) |
| --- | --- | --- |
| Management fee | 20% | $300,000 |
| Underwriting fee | 20% | $300,000 |
| Selling concession | 60% | $900,000 |
| **Total gross spread** | 100% | **$1,500,000** |

- Recognize underwriting revenue when the offering prices or closes, and the firm has no remaining performance obligation.
- Unsold securities are recorded in inventory at fair value, and any decline from the offering price is recognized in earnings.
- Syndicate expenses are recorded as incurred or allocated by the lead manager. A "pot" or "net designation" arrangement affects which member recognizes which share.

#### Customer Accounts: Receivables, Payables, Margin

**Customer receivables** include margin loans (secured by customer securities) and unsecured debits. **Customer payables** include free credit balances and credits from short sales.

Margin mechanics: with an initial requirement of $m_i$ (Reg T 50%) and maintenance requirement $m_m$ (25% for long equity, FINRA minimum), the price at which a margin call occurs is:

$$MV_{call} = \frac{Loan}{1 - m_m}$$

**Example**

A customer buys 10,000 shares at 20, so market value is 200,000. At 50% initial margin, equity is 100,000 and the loan is 100,000.

$$MV_{call} = \frac{100000}{1 - 0.25} = 133333$$

The call triggers when the market value falls to about 133,333, or a price of about 13.33 per share.

**Interest accrual:** 100,000 loan at 8% for 30 days (30/360 basis) gives 100,000 × 0.08 × 30/360 = 666.67 of interest income.

**Credit losses (ASC 326):** Fully collateralized margin loans can use the **collateral maintenance practical expedient** (ASC 326-20-35-6), where expected loss is limited to the shortfall between collateral fair value and amortized cost. Unsecured debits (for example, fees receivable, aged fails) require a conventional CECL estimate.

**Fails:** Fails to deliver and fails to receive are recorded on trade date and aged. Aged fails are a standard indicator of operational breakdown, possible fictitious trades or unreconciled positions.

#### Repos, Securities Lending and Stock Borrowed/Loaned

**Repurchase agreements (ASC 860):** Most repos are accounted for as **secured borrowings**, because the transferor maintains effective control through the repurchase agreement (ASC 860-10-40-5 sets the derecognition criteria). The securities stay on the balance sheet, and the firm records a liability for the cash received.

**Example: One-day repo**

The BD pledges Treasuries with a market value of 50.0 million and receives 49.5 million (1% haircut) at an illustrative 4.00% rate.

```plaintext
Inception:
  Dr Cash                                49,500,000
      Cr Securities sold under agreements
         to repurchase                              49,500,000

Overnight interest (act/360):
  Interest expense = 49,500,000 x 4.00% x 1/360 = 5,500
  Dr Interest expense                         5,500
      Cr Accrued interest payable                       5,500
```

**Balance sheet offsetting (ASC 210-20-45-11):** Repos and reverse repos with the same counterparty may be netted if they share the same maturity, are under a qualifying master netting agreement, settle through the same clearing system and meet other criteria. Without netting, gross balance sheets can look much larger than economic exposure, which affects leverage ratios.

**Stock borrowed/loaned:** Recorded at the amount of cash collateral advanced or received. Rebate and fee income or expense accrue over time. Non-cash collateral generally remains off-balance sheet unless the secured party sells or repledges it.

**Rehypothecation limit (Rule 8c-1):** A BD may not pledge customer securities in aggregate beyond 140% of aggregate customer debit balances. Breaches are a recognized misappropriation indicator.

#### Net Capital Rule (SEC Rule 15c3-1)

The net capital rule requires BDs to maintain enough liquid capital to meet obligations to customers and creditors.

$$NC = NW + SL - NA - H - O$$

Where $NW$ is net worth, $SL$ is qualifying subordinated loans, $NA$ is non-allowable assets, $H$ is haircuts and $O$ is other deductions (for example, undue concentration charges).

**Basic method:** Aggregate indebtedness (AI) cannot exceed 15 times net capital, so required net capital is the greater of a fixed dollar minimum (tiered by business activity, up to $250,000 for carrying firms) and $6\tfrac{2}{3}\%$ of AI.

**Alternative method:** The required amount is the greater of $250,000 and 2% of aggregate debit items from the reserve formula.

**ANC broker-dealers:** Large dealers using internal models must maintain tentative net capital of at least $1 billion and net capital of at least $500 million.

**Early warning:** Firms must notify regulators when capital approaches required levels (for example, AI exceeds 12:1 under the basic method).

**Example: Net capital computation (illustrative, simplified haircuts)**

| Line item | Amount (USD millions) |
| --- | --- |
| Stockholders' equity | 12.0 |
| Plus: satisfactory subordinated loans | 2.0 |
| **Tentative net worth** | **14.0** |
| Less: non-allowable assets (fixed assets, unsecured receivables, prepaid) | (3.5) |
| Less: haircut on 4.0 equity securities at 15% | (0.6) |
| Less: haircut on 10.0 four-year Treasury at 3% | (0.3) |
| **Net capital** | **9.6** |
| Aggregate indebtedness | 40.0 |
| Required net capital: greater of fixed minimum and 6⅔% × 40.0 | 2.667 |
| **Excess net capital** | **6.933** |
| AI to NC ratio | 4.17 : 1 |

$$\frac{AI}{NC} = \frac{40.0}{9.6} = 4.17$$

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 380" role="img" aria-label="Net capital bridge">
<title>Net Capital Bridge (svg_diagram)</title>
<text x="360" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Net Capital Bridge (svg_diagram) - USD millions</text>
<line x1="20" y1="300" x2="700" y2="300" stroke="#888" stroke-width="1" />
<rect x="40" y="84" width="80" height="216" fill="#4c78a8" />
<text x="80" y="76" text-anchor="middle" font-size="13" fill="currentColor">12.0</text>
<text x="80" y="320" text-anchor="middle" font-size="12" fill="currentColor">Equity</text>
<rect x="150" y="48" width="80" height="36" fill="#59a14f" />
<text x="190" y="40" text-anchor="middle" font-size="13" fill="currentColor">+2.0</text>
<text x="190" y="320" text-anchor="middle" font-size="12" fill="currentColor">Sub. loans</text>
<rect x="260" y="48" width="80" height="63" fill="#e15759" />
<text x="300" y="40" text-anchor="middle" font-size="13" fill="currentColor">-3.5</text>
<text x="300" y="320" text-anchor="middle" font-size="12" fill="currentColor">Non-allowable</text>
<rect x="370" y="111" width="80" height="16.2" fill="#e15759" />
<text x="410" y="103" text-anchor="middle" font-size="13" fill="currentColor">-0.9</text>
<text x="410" y="320" text-anchor="middle" font-size="12" fill="currentColor">Haircuts</text>
<rect x="480" y="127.2" width="80" height="172.8" fill="#4c78a8" />
<text x="520" y="119" text-anchor="middle" font-size="13" fill="currentColor">9.6</text>
<text x="520" y="320" text-anchor="middle" font-size="12" fill="currentColor">Net capital</text>
<rect x="590" y="252" width="80" height="48" fill="#f28e2b" />
<text x="630" y="244" text-anchor="middle" font-size="13" fill="currentColor">2.67</text>
<text x="630" y="320" text-anchor="middle" font-size="12" fill="currentColor">Required</text>
<text x="360" y="360" text-anchor="middle" font-size="12" fill="currentColor">Excess net capital = 9.6 - 2.67 = 6.93</text>
</svg>

**Haircut notes:** US Treasury haircuts scale with remaining maturity (0% for under three months, rising to 6% for 25 years or more). Equities generally carry 15%, with higher charges for non-marketable or concentrated positions. The percentages above are illustrative; apply the current rule text in practice.

**Forensic checkpoints for net capital**

- Misclassifying non-allowable assets (for example, receivables from affiliates) as allowable.
- Omitting liabilities (contingent liabilities, unrecorded payables) from AI.
- Month-end window dressing, such as temporary repos or capital contributions that reverse after the reporting date.
- Valuation inflation of Level 3 inventory that reduces the haircut base.
- Subordinated loan agreements lacking FINRA approval or containing prepayment features.

#### Customer Protection Rule (SEC Rule 15c3-3)

The rule requires BDs to (1) maintain **physical possession or control** of fully paid and excess-margin customer securities and (2) deposit cash or qualified securities into a **Special Reserve Bank Account for the Exclusive Benefit of Customers** based on the reserve formula. A separate computation covers **Proprietary Accounts of Broker-Dealers (PAB)**.

The reserve formula nets customer-related credits against customer-related debits:

$$Reserve\ Requirement = \max(0,\ \sum Credits - \sum Debits)$$

**Example: Simplified reserve computation (USD millions)**

| Credits | Amount |
| --- | --- |
| Free credit balances in customer accounts | 120 |
| Customer credits from short positions and other items | 15 |
| Securities failed to receive | 8 |
| **Total credits** | **143** |

| Debits | Amount |
| --- | --- |
| Customer margin debit balances | 95 |
| Securities failed to deliver | 6 |
| **Total debits** | **101** |

$$Reserve\ Requirement = 143 - 101 = 42$$

If the Special Reserve Bank Account holds 45, the excess deposit is 3. The actual Exhibit A formula contains many more line items and rules (for example, limits and exclusions on specific debits), so this table is a teaching simplification.

Computation frequency is generally weekly, with a daily computation required for BDs with large customer credits. The SEC adopted daily-computation amendments with a delayed compliance date [Unverified: confirm threshold and current compliance date].

**Forensic checkpoints**

- Timing of deposits: funds deposited after computation date, then withdrawn.
- Customer funds used for proprietary needs (MF Global is the canonical example).
- Debit items included that do not qualify (for example, unsecured, aged or disputed).
- Reserve bank account letters ("Notice and acknowledgment") missing or non-compliant.

#### Financial Reporting and Examination

- **Annual report (Rule 17a-5):** Audited financial statements, supporting schedules (net capital, reserve, possession or control), and a compliance report (carrying firms) or exemption report. Audits are performed by a PCAOB-registered firm under PCAOB standards.
- **FOCUS reports (Form X-17A-5):** Periodic regulatory financial reports (monthly or quarterly depending on activity).
- **Quarterly securities count (Rule 17a-13):** Physical examination and verification of securities and reconciliation to records.
- **SIPC:** Protects customers up to $500,000 per customer, including up to $250,000 for cash claims, if a member BD fails.
- **Books and records (Rules 17a-3, 17a-4):** Ledger, blotters, customer account records, communications; defined retention periods (generally three or six years depending on record type).

### Part B: Asset Manager Accounting

#### Business Model and Key Metrics

**Revenue drivers:**

$$\text{Mgmt Fee Revenue} = \sum_{t=1}^{12} AUM_t \times \frac{\text{fee rate}}{12}$$

**AUM roll-forward example (USD billions)**

| Item | Amount |
| --- | --- |
| Beginning AUM | 50.0 |
| Gross inflows | 6.0 |
| Redemptions | (4.5) |
| Market appreciation | 3.2 |
| FX translation | (0.4) |
| **Ending AUM** | **54.3** |

- Net flows = 6.0 − 4.5 = 1.5; organic growth = 1.5 / 50.0 = 3.0%.
- Average AUM = (50.0 + 54.3) / 2 = 52.15.
- At a 45 basis-point average fee rate, estimated management fee revenue is 52.15 × 0.0045 = $234.7 million. Real estimates use daily or monthly averages instead of a simple average of two points.

**Common non-GAAP measures** (alternative managers): fee-related earnings (FRE) and distributable earnings (DE). Reconcile to GAAP net income and scrutinize adjustments (add-backs of compensation, carry timing).

#### Fee Revenue Recognition

```mermaid
flowchart LR
    A["Investors subscribe to fund"] --> B["Fund administrator computes NAV"]
    B --> C["Fee calculation: management fee and performance fee"]
    C --> D["Fund accrues fee expense"]
    C --> E["Manager invoices or debits fund"]
    E --> F["Manager recognizes revenue under ASC 606"]
    F --> G["Compensation accrual: bonus and carry allocation"]
    D --> H["Fund financial statements under ASC 946"]
    F --> I["Manager consolidation test under ASC 810"]
```

| Fee type | Basis | Accounting treatment |
| --- | --- | --- |
| Management fee | % of AUM or committed capital | Recognized over time as services are performed (monthly/quarterly); AUM-based fees are known by period-end, so constraint typically does not delay recognition |
| Performance fee | % of profits above hurdle/high-water mark | **Variable consideration**; constrained until a significant reversal is not probable (generally at crystallization date) |
| Carried interest (PE, real assets) | Share of fund profits after preferred return | Practice varies between ASC 606 and equity-method-style (performance allocation) approaches [Inference: diversity in practice; confirm firm's accounting policy] |
| Distribution/12b-1 fees | % of AUM | Over time; principal vs. agent judgment for amounts paid to distributors |
| Administration fees | Fixed or % of AUM | Over time |

**Key Points**

- Performance fees depend on market movements outside the manager's control, so the ASC 606 constraint usually prevents recognition before the crystallization date.
- Fund-level accrual (fund records the expense in NAV) and manager-level recognition (manager records revenue) are **not** symmetric during interim periods; this is a common source of reconciliation differences in consolidated structures.

#### Worked Example: Performance Fee with High-Water Mark and Hurdle

Terms: 1.5% annual management fee on beginning NAV, 20% performance fee on profit above the **higher of** the high-water mark (HWM) and beginning NAV grown at a 6% hard hurdle.

$$Threshold = \max\left(HWM,\ NAV_{begin} \times (1 + h)\right)$$



$$Perf\ Fee = 0.20 \times \max\left(0,\ NAV_{pre-perf} - Threshold\right)$$

| Year | Beginning NAV | NAV before performance fee (after management fee) | HWM | Hurdle level | Threshold | Excess | Performance fee (20%) | Ending NAV |
| --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 1 | 100.0 | 117.0 | 100.0 | 106.0 | 106.0 | 11.0 | 2.20 | 114.8 |
| 2 | 114.8 | 108.0 | 114.8 | 121.69 | 121.69 | none | 0 | 108.0 |
| 3 | 108.0 | 120.0 | 114.8 | 114.48 | 114.8 | 5.2 | 1.04 | 118.96 |

*(USD millions; Year 1 management fee: 1.5% × 100.0 = 1.5, so pre-fee gross gains of 18.5 give 117.0.)*

Under a **soft hurdle** (fee on all profit once the hurdle is cleared), Year 1 would be 20% × (117.0 − 100.0) = 3.40 instead of 2.20, so the contract's hurdle type directly changes fee income. After Year 2's loss, the HWM stays at 114.8, which is why Year 3 charges a fee only on gains above that level.

**Manager entries**

```plaintext
Monthly management fee (Year 1, 1.5m / 12 = 125,000):
  Dr Fees receivable                        125,000
      Cr Management fee revenue                       125,000

Year 1 crystallization (constraint resolved):
  Dr Performance fees receivable          2,200,000
      Cr Performance fee revenue                    2,200,000
```

**Fund entries**

```plaintext
Monthly:
  Dr Management fee expense                 125,000
      Cr Accrued management fee payable               125,000
Interim accrual of incentive allocation (reduces NAV):
  Dr Incentive fee expense                  [accrual]
      Cr Accrued incentive fee payable                [accrual]
```

**Clawback:** In European (whole-fund) waterfalls, a GP that received carry early may owe a clawback if later losses reduce total profits. Recognize a liability (or reverse revenue) when payment becomes probable and estimable (ASC 450 and the ASC 606 constraint). Disclose the maximum exposure.

#### Gross vs. Net Presentation and Cost Allocation

- **Fee waivers and expense caps:** Usually presented as a reduction of revenue (net).
- **Fund expenses paid by the manager and reimbursed:** Principal vs. agent test (ASC 606-10-55-36 to 55-40). If the manager acts as agent, record reimbursements net.
- **Distribution and sub-advisory payments:** Gross or net depends on whether the manager controls the service before it transfers to the fund.
- **Soft dollars (Section 28(e) safe harbor):** Client commissions may pay for eligible research and brokerage. Where research is paid from the firm's own resources (for example, under EU/UK unbundling rules), it is an operating expense. Treatment varies by jurisdiction.
- **Expense allocation across funds and the adviser:** A forensic focus, especially in private equity, where portfolio-company fees, monitoring fees, and shared-service costs may be allocated improperly.

#### Consolidation of Funds and Seed Capital

Managers evaluate each sponsored fund under **ASC 810**:

1. **Is the fund a VIE?** (Equity holders lack power, or the entity is structured so that equity at risk is insufficient.)
2. **Is the manager's fee a variable interest?** A decision-maker fee is **not** a variable interest if it is commensurate with services and includes only customary arm's-length terms (ASC 810-10-55-37).
3. **Is the manager the primary beneficiary?** It must have both power over significant activities and an obligation to absorb losses or right to receive benefits that could be significant. Fee-plus-seed-investment combinations require judgment.
4. **If not a VIE,** evaluate the voting-interest model (general partner control for limited partnerships).

When a non-investment-company parent consolidates an investment company fund, it generally **retains investment-company accounting** (fair value through earnings) for that fund's investments in the consolidated statements (ASC 946-10-15 and ASC 810). Consolidated investment products (CIPs) inflate assets and AUM-linked revenue metrics, so analysts reconcile "as reported" to "excluding CIPs".

Under **IFRS 10**, entities meeting the investment entity definition measure subsidiaries at fair value through profit or loss rather than consolidating them.

#### Compensation Accounting

- **Annual bonus and deferred compensation:** Accrue over the service period (ASC 710/718 as applicable).
- **Carry allocation to employees:** Often profits interests; the timing and probability of reversal align with the carry accounting policy above.
- **Revenue-sharing and seed-capital co-invest programs:** Evaluate for consolidation and as compensation.

#### Fund Accounting (ASC 946)

**Net asset value**

$$NAV_{per\ share} = \frac{Total\ Assets - Total\ Liabilities}{Shares\ Outstanding}$$

Open-end funds strike NAV daily with forward pricing (Rule 22c-1). Valuation uses market quotes where readily available and **fair value determinations** otherwise. Rule 2a-5 requires a board-designated valuation designee, written policies and testing of pricing methods.

**NAV errors:** Funds assess materiality (commonly cited around 0.5% of NAV for many funds, with stricter tiers for money market and fixed-income funds [Inference: practice varies by fund board policy]) and reimburse affected shareholders when errors exceed thresholds.

**Statements required under ASC 946**

- Statement of assets and liabilities (with fair-value investments)
- Schedule of investments
- Statement of operations
- Statement of changes in net assets
- Cash flow statement (unless exempt under ASC 230)
- **Financial highlights:** per-share data, total return, expense ratio, net investment income ratio, portfolio turnover

$$\text{Expense Ratio} = \frac{\text{Total Expenses}}{\text{Average Net Assets}}$$

**NAV practical expedient:** For investments in funds that report NAV, an entity may use NAV as a practical expedient for fair value (ASC 820-10-35-59) if the fund is an investment company or has similar attributes. These holdings are excluded from the fair-value hierarchy disclosure.

#### Performance Measurement

**Time-weighted return (TWR)** eliminates the effect of external cash flows:

$$TWR = \prod_{i=1}^{n}(1 + r_i) - 1$$

**Modified Dietz** approximates return when sub-period valuations are unavailable:

$$r = \frac{EMV - BMV - CF}{BMV + \sum w_i\,CF_i}$$

where $w_i = \frac{D - d_i}{D}$ weights each cash flow by the fraction of the period it was invested.

**Example:** BMV = 100, a 20 contribution on day 10 of a 30-day month, EMV = 125.

$$r = \frac{125 - 100 - 20}{100 + 20 \times \frac{30 - 10}{30}} = \frac{5}{113.33} = 4.41\%$$

**Standards:** GIPS provides voluntary global performance presentation standards. The SEC Marketing Rule restricts hypothetical and extracted performance, and requires net-of-fee returns alongside gross returns in most advertisements.

#### Custody, Safeguarding and Regulatory Reporting

- **Custody Rule (206(4)-2):** Advisers with custody must use a qualified custodian, deliver account statements, and, in many cases, undergo an annual **surprise examination** by an independent public accountant. Pooled vehicles may satisfy the rule through audited financial statements delivered within 120 days.
- **Form ADV and Form PF:** Regulatory filings disclosing AUM, fee arrangements, conflicts and (for private funds) leverage and exposures. Inconsistent AUM figures across filings, marketing material and fee invoices are a classic red flag.
- **Fund administrator and prime broker controls:** SOC 1 (SSAE 18 or ISAE 3402) reports are used to evaluate the service organization's controls over NAV, fee calculation and reconciliations.

### Part C: Forensic Accounting Applications

#### Fraud Schemes and Indicators

| Scheme | Mechanism | Primary indicators |
| --- | --- | --- |
| Ponzi / fictitious trading | Fabricated statements and trades; redemptions paid from new capital | Consistently smooth returns, auditor with no scale, custody outside independent party, no verifiable trade confirmations |
| Customer asset misappropriation | Using segregated funds or securities for firm needs | Reserve account shortfalls, unreconciled customer ledger, rehypothecation beyond 140% limit |
| Net capital manipulation | Overstated assets, omitted liabilities, window dressing | Month-end spikes, non-allowable assets reclassified, subordinated loans with unusual terms |
| Cherry-picking | Allocating winning trades to favored accounts after execution | Post-execution allocation timestamps, persistent outperformance of related or preferred accounts |
| Churning | Excessive trading to generate commissions | High turnover and cost-to-equity ratios, trading inconsistent with stated objectives |
| Mismarking / Level 3 inflation | Overvaluing illiquid positions | Marks above vendor/third-party prices, valuation inputs not independently sourced, performance fee crystallization after favorable marks |
| Unauthorized or rogue trading | Concealing losses with fictitious offsetting trades | Large reconciliation breaks, aged fails, suspense account growth, unusually high gross-to-net exposure |
| Front-running / late trading / market timing | Trading ahead of client orders; accepting orders after NAV strike | Trade timestamps versus order timestamps, unusual activity ahead of block orders |
| Fee manipulation | Billing on inflated AUM, double billing, missed breakpoints, fees on uninvested cash | Fee rate variance from contract, AUM in invoices inconsistent with custodian statements |
| Expense allocation abuse | Pushing adviser costs onto funds | Shared-service charges without support, undisclosed monitoring or transaction fees |
| Off-channel communications | Business conducted on unapproved messaging apps | Recordkeeping violations under Rules 17a-4 and Advisers Act equivalents; several large SEC settlements have addressed this |

**Illustrative public cases** (figures as publicly reported and approximate):

- **Madoff Securities (2008):** Fabricated trades and account statements; reported fictitious balances in the tens of billions of dollars; tiny audit firm; self-clearing and self-custody.
- **MF Global (2011):** Customer segregated funds shortfall of roughly $1.6 billion reported at the time of bankruptcy, linked to proprietary exposure and liquidity pressure.
- **Stanford International Bank (2009):** Roughly $7 billion in fraudulent certificates of deposit, supported by inflated or fabricated asset values.
- **Archegos (2021):** Concentrated exposure through total return swaps across multiple prime brokers, with limited visibility of aggregate positions, resulting in multi-billion-dollar losses at lending banks.

#### Churning Analysis

$$Turnover = \frac{Total\ Purchases}{Average\ Account\ Equity}$$



$$Cost\text{-}to\text{-}Equity = \frac{Commissions + Margin\ Interest + Other\ Costs}{Average\ Account\ Equity}$$

**Example:** Purchases of 1,500,000 on average equity of 200,000 give a turnover of 7.5. Total costs of 45,000 give a cost-to-equity of 22.5%.

Commonly cited indicators treat turnover above roughly 6 and annual cost-to-equity above roughly 20% as strongly suggestive of excessive trading [Inference: guideline thresholds used in arbitration and regulatory practice, not bright-line legal tests].

#### Core Forensic Procedures

1. **Three-way and four-way reconciliations:** Books and records, custodian/clearing statements, fund administrator records, prime broker statements.
2. **Independent confirmations:** Confirm positions and cash directly with custodians, DTC participants, banks and counterparties.
3. **Trade-flow tracing:** Trace sampled trades from order ticket to execution, allocation, confirmation, settlement and ledger entry. Missing steps indicate fictitious or manipulated trades.
4. **Stock record vs. general ledger vs. custodian:** Identify breaks and aged differences.
5. **Pricing back-testing:** Compare internal marks to third-party vendor prices and subsequent realized prices.
6. **Fee recalculation:** Rebuild management and performance fees from governing documents and independent NAV and cash-flow data.
7. **Return analysis:** Statistical tests of smoothness (for example, abnormally low volatility, serial correlation), plus Benford-style digit tests on reported values and trade sizes.
8. **Communication review:** Order tickets, chat and email for allocation instructions given after execution.

**Example: Detecting post-execution allocation (SQL)**

```sql
-- Block trades where account allocation was entered after the day's close price was known
SELECT b.block_id,
       a.account_id,
       b.exec_time,
       a.alloc_time,
       a.shares,
       b.exec_price,
       c.close_price,
       (c.close_price - b.exec_price) / b.exec_price AS first_day_return
FROM   block_trades b
JOIN   allocations a ON a.block_id = b.block_id
JOIN   daily_close c ON c.symbol = b.symbol AND c.trade_date = b.trade_date
WHERE  a.alloc_time > b.market_close_time
ORDER  BY a.alloc_time;
```

**Example: Cherry-picking statistical test (Python)**

```python
import pandas as pd
from scipy import stats

# Columns: block_id, account_id, side, exec_price, close_price, shares, favored (bool)
df = pd.read_csv("allocations.csv")

sign = df["side"].map({"BUY": 1, "SELL": -1})
df["first_day_ret"] = sign * (df["close_price"] - df["exec_price"]) / df["exec_price"]

favored = df.loc[df["favored"], "first_day_ret"]
others = df.loc[~df["favored"], "first_day_ret"]

# Welch's t-test (unequal variances)
t_stat, p_value = stats.ttest_ind(favored, others, equal_var=False)

summary = df.groupby("account_id")["first_day_ret"].agg(["mean", "count"])
print(summary.sort_values("mean", ascending=False).head(10))
print(f"Favored mean: {favored.mean():.4%}  Others mean: {others.mean():.4%}")
print(f"t = {t_stat:.2f}, p = {p_value:.4f}")
```

**Output** (illustrative format only; values depend on the data supplied)

```plaintext
            mean  count
account_id
A-1042   0.0061     118
A-0307   0.0057      96
...
Favored mean: 0.5400%  Others mean: -0.0200%
t = 6.84, p = 0.0000
```

A very low p-value with a persistent gap between favored and other accounts, combined with post-close allocation timestamps, supports a cherry-picking inference. Statistical significance is a lead rather than proof; investigators corroborate with documents, communications and account relationships.

**Example: Securities position break (SQL)**

```sql
SELECT COALESCE(s.cusip, c.cusip) AS cusip,
       s.quantity AS stock_record_qty,
       c.quantity AS custodian_qty,
       COALESCE(s.quantity, 0) - COALESCE(c.quantity, 0) AS break_qty,
       MAX(b.age_days) AS oldest_break_days
FROM   stock_record s
FULL OUTER JOIN custodian_positions c ON c.cusip = s.cusip
LEFT JOIN break_log b ON b.cusip = COALESCE(s.cusip, c.cusip)
WHERE  COALESCE(s.quantity, 0) <> COALESCE(c.quantity, 0)
GROUP  BY COALESCE(s.cusip, c.cusip), s.quantity, c.quantity
ORDER  BY ABS(COALESCE(s.quantity, 0) - COALESCE(c.quantity, 0)) DESC;
```

#### Control Framework and Audit Procedures

| Risk area | Control | Test |
| --- | --- | --- |
| Valuation | Independent price verification; valuation committee | Back-test marks to vendor and realized prices; review Level 3 roll-forward |
| Customer assets | Daily segregation and possession or control reports | Re-perform reserve computation; confirm bank letters; test fails ageing |
| Net capital | Month-end computation review; non-allowable asset policy | Recompute NC; inspect subordinated agreements; test cut-off |
| Trade integrity | Order management system audit trail; allocation before execution | Compare timestamps; investigate late allocations |
| Fees | Automated fee engine; board oversight of fee calculations | Independent recalculation; compare to invoices and custodian AUM |
| Custody | Qualified custodian; surprise exam | Direct custodian confirmations; review SOC 1 reports |
| Segregation of duties | Separate trading, operations, valuation and accounting | Access reviews; override and manual-journal testing |

**Conclusion**

Broker-dealer accounting centers on trade-date recording, fair-value measurement, balance-sheet financing (repo, stock loan), and the regulatory computations (net capital and customer reserve) that determine whether a firm may continue operating. Asset manager accounting centers on fee revenue recognition (especially variable consideration for performance fees), fund consolidation judgments, and fund-level valuation and NAV integrity. For forensic work, the shared principle is independent corroboration: trace money and securities to third-party evidence (custodians, clearing agencies, banks) and recompute every regulatory and contractual calculation from source data.

**Related Topics**

- Fair value hierarchy and Level 3 valuation controls
- ASC 810 consolidation of VIEs and investment funds
- Private equity and hedge fund waterfall modeling (European vs. American carry)
- Prime brokerage, total return swaps and counterparty exposure (Archegos case)
- SEC Rule 15c3-3 reserve formula line-item detail and PAB computation
- Securities finance: repo, reverse repo, securities lending, central clearing mandates
- GIPS standards and SEC Marketing Rule compliance testing
- Investigating Ponzi schemes: fund tracing and clawback litigation
- SOC 1 report evaluation for fund administrators and custodians
- Benford's Law and statistical return-smoothness analysis