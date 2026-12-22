## Payment Terms Across Tiers


### Overview

**Payment terms** are the contractual rules that say when, how, and under what conditions a buyer pays a seller. In a multi-tier supply chain, every link between a supplier tier and its customer tier has its own payment term. Goods flow downstream from raw material producers (Tier 3) through component makers (Tier 2) and module or system suppliers (Tier 1) to the focal firm (OEM or brand owner). Cash flows back upstream, and each hop delays it by the term negotiated on that link.

A payment term is a credit decision. A buyer that pays in 90 days is borrowing from its supplier for 90 days. Terms across a chain therefore decide who finances inventory and receivables, at what cost of capital, and where liquidity stress accumulates.

This reference covers:

1. How a payment term is constructed and what it costs.
2. How terms cascade and interact across tiers.
3. How effective terms diverge from contractual terms.
4. Which instruments (supply chain finance, discounting, factoring) rebalance the burden.
5. How to design, govern, and regulate term policy across a chain.

**Note:** All figures, rates, and day counts are illustrative. Actual terms, legal limits, accounting treatment, and market practice vary by industry, jurisdiction, contract, and period, and should be validated against current contracts, ledger data, and law.

### Core Concepts and Definitions

| Term | Definition |
| --- | --- |
| Payment term (tenor) | Number of days between a trigger event and the due date, for example "net 60" |
| Trade credit | Credit that a seller extends to a buyer by delivering goods before payment |
| Days Sales Outstanding (DSO) | Average days a seller takes to collect cash after a credit sale |
| Days Payables Outstanding (DPO) | Average days a buyer takes to pay its suppliers |
| Days Inventory Outstanding (DIO) | Average days inventory is held before sale |
| Cash Conversion Cycle (CCC) | $DIO + DSO - DPO$; days that a firm's cash is tied up in operations |
| Cost of capital ($k$) | Annual rate at which a firm funds its working capital |
| Effective payment term | Value-weighted actual days to pay, including late payment and disputes |
| Days Beyond Terms (DBT) | Effective payment days minus contractual days |
| Supply Chain Finance (SCF) | Financing that uses the buyer's credit strength to fund supplier receivables early |
| Reverse factoring | An SCF form in which the buyer approves invoices and a funder pays the supplier early at a rate tied to the buyer's credit |
| Dynamic discounting | Buyer pays early from its own cash for a discount that scales with days saved |
| Incoterms | ICC standardized trade terms (EXW, FOB, CIF, DDP, among others) that define where cost, risk, and often title pass between seller and buyer |
| Retainage | A portion of an invoice held back until completion or acceptance |

### Anatomy of a Payment Term

A complete term specifies five elements:

1. **Trigger event:** the event that starts the clock.
2. **Tenor:** the number of days or a calendar rule.
3. **Day-count convention:** calendar days, business days, or end-of-month rules.
4. **Incentives and penalties:** early-payment discounts, late interest, fixed fees.
5. **Conditions:** acceptance, three-way match, dispute handling, set-off rights.

#### Trigger Events

| Trigger | Description | Implication for the Seller |
| --- | --- | --- |
| Invoice date | Clock starts when the invoice is issued | Seller controls timing but must invoice promptly |
| Invoice receipt date | Clock starts when the buyer receives the invoice | Delivery lags and portal rejections extend the effective term |
| Goods receipt or acceptance | Clock starts at receipt or after inspection | Inspection duration adds to effective term |
| Shipment or bill-of-lading date | Clock starts at dispatch | Favors the seller on long transit lanes |
| End of month (EOM) | Clock starts at the end of the invoice month | Adds on average about half a month to the stated tenor |
| Consumption or pay-on-use | Payment due when the buyer consumes the goods | Seller carries inventory and receivable timing risk |
| Milestone | Payment tied to stages (advance, progress, delivery, acceptance) | Typical for long-cycle, custom, or project-based goods |
| Pay-when-paid or pay-if-paid | Subcontractor paid only after the upstream party is paid | Passes the upstream party's credit and dispute risk down the chain |

**Example**

Net 60 EOM means the due date is 60 days after the end of the invoice month. For an invoice dated on a uniformly random day in a 30-day month, the average added delay is $\frac{0+1+\dots+29}{30} = 14.5$ days. The effective average tenor is therefore about 74.5 days instead of 60.

### Payment Term Types and Instruments

| Type | Mechanism | Typical Use | Who Bears Financing |
| --- | --- | --- | --- |
| Cash in advance (prepayment) | Buyer pays before shipment | High-risk buyers, custom goods, new relationships | Buyer |
| Deposit plus balance | Partial advance, remainder on delivery or acceptance | Tooling, capital equipment | Shared |
| Open account (net N) | Buyer pays N days after the trigger | Most domestic and repeat B2B trade | Seller |
| Early-payment discount ($d/t$ net $N$) | Discount for paying within $t$ days | Seller liquidity, buyer with surplus cash | Seller (discount cost) |
| Letter of credit | Bank pays against compliant documents | Cross-border trade with weak credit visibility | Depends on structure and tenor |
| Documentary collection | Bank passes documents against payment or acceptance | Cross-border trade with moderate trust | Seller until payment |
| Consignment and VMI | Supplier keeps title, buyer pays on consumption | Inventory-heavy, high-turn categories | Supplier |
| Milestone or progress payments | Payment on completion stages | Long-cycle manufacturing | Shared |
| Retainage | Percentage held back until acceptance | Construction, project supply | Seller |
| Reverse factoring (SCF) | Funder pays supplier early, buyer pays funder at maturity | Large buyer with many smaller suppliers | Funder at buyer-linked rate |
| Dynamic discounting | Buyer pays early for a sliding discount | Buyer with surplus cash | Buyer |
| Card payment (virtual card) | Buyer pays by card, supplier receives early and pays a merchant fee | Fast payment to suppliers who accept cards | Supplier (fee) and card issuer |
| Self-billing and Evaluated Receipt Settlement (ERS) | Buyer pays from receipt records without an invoice | High-volume, stable-price flows | Depends on term |

### Why Payment Terms Exist: Theories of Trade Credit

| Motive | Explanation |
| --- | --- |
| Financing | A supplier may have better access to capital, information, or collateral on its own customer than a bank does |
| Transaction cost | Periodic settlement reduces payment frequency and cash management cost |
| Quality guarantee | A payment delay gives the buyer time to inspect and test, which lets the seller signal confidence in product quality |
| Price discrimination | Terms act as a price lever across customer segments |
| Relationship and retention | Generous terms can lock in customers; tight terms can protect weak sellers |
| Bargaining power | Large buyers may impose terms that smaller sellers cannot refuse |

These motives coexist, which explains why terms vary widely even within a single industry.

### The Economics of a Payment Term

#### Price Equivalence of Terms

A supplier that extends $\Delta N$ extra days of credit faces a funding cost. With simple interest, the price premium needed to compensate it is approximately:

$$\frac{\Delta p}{p} \approx k_s \cdot \frac{\Delta N}{365}$$

where $k_s$ is the supplier's cost of capital. A buyer that receives the credit saves $k_b \cdot \frac{\Delta N}{365}$ per dollar of purchases, with $k_b$ the buyer's cost of capital.

**Example**

A supplier with a 12% cost of capital grants 30 extra days. The required premium is $0.12 \times 30/365 = 0.99\%$ of price. A supplier at 10% granting 45 extra days requires $0.10 \times 45/365 = 1.23\%$. Many term extensions are priced by suppliers into quotes, often implicitly.

#### Efficiency Condition

Shifting a window of $W$ days of financing from supplier to buyer changes total chain financing cost per dollar of annual purchases by:

$$\Delta C = \frac{W}{365}\left(k_b - k_s\right)$$

- If $k_b < k_s$, buyer financing is cheaper for the chain, so early payment or SCF creates value.
- If $k_b > k_s$, a term extension is cheaper for the chain, since the supplier is the lower-cost funder.

This ignores risk, transaction cost, and tax effects. In most tiered chains the focal firm has the lowest cost of capital, so term extension typically raises total financing cost unless a financing instrument offsets it.

#### Gains From Trade

Both parties gain when the price concession lies between the two cost-of-capital values:

$$k_b \cdot \frac{W}{365} \le \text{agreed concession} \le k_s \cdot \frac{W}{365} \quad (\text{early payment, } k_s > k_b)$$

The total surplus per dollar of purchases is $\frac{W}{365}(k_s - k_b)$, and negotiation (for example Nash bargaining) divides it.

#### Early-Payment Discounts

For terms $d/t$ net $N$, the annualized implied return on paying early is:

$$r_{simple} = \frac{d}{1-d} \cdot \frac{365}{N-t}, \qquad r_{compound} = \left(1 + \frac{d}{1-d}\right)^{365/(N-t)} - 1$$

**Example**

For 1/10 net 60, $r_{simple} = 7.4\%$ and $r_{compound} = 7.6\%$. Consider a 1,000,000 USD invoice paid 50 days early with a 1% discount.

| Party | Calculation | Result (USD) |
| --- | --- | --- |
| Seller | Interest avoided on 990,000 at 12% for 50 days (16,274) minus discount (10,000) | +6,274 |
| Buyer | Discount (10,000) minus opportunity cost on 990,000 at 4% for 50 days (5,425) | +4,575 |
| Joint surplus |  | +10,849 |

Both parties gain because the seller's cost of capital (12%) exceeds the buyer's opportunity yield (4%). If the buyer's yield were above the implied rate, the buyer would decline the discount.

#### Card Payments as Hidden Early Pay

A supplier that accepts a 2% card fee to be paid on day 5 instead of day 60 pays an implied annualized rate of about $\frac{0.02}{0.98} \times \frac{365}{55} \approx 13.5\%$. Card acceptance can be cheaper than distressed borrowing but is expensive compared with buyer-linked SCF rates [Inference: actual fee levels vary by card type, region, and negotiated rates].

### Determinants of Terms in Tiered Chains

| Factor | Effect on Terms |
| --- | --- |
| Relative size and bargaining power | Larger buyers extract longer terms from smaller suppliers |
| Supplier concentration and switching cost | Hard-to-replace suppliers can negotiate shorter terms |
| Buyer and supplier credit quality | Weak buyers face prepayment demands; weak suppliers face limited access to credit |
| Product type | Custom, high-value, or long-cycle goods use milestone or advance payments; commodities often use shorter terms or index-linked settlement |
| Industry norms | Terms cluster by sector and region |
| Geography and trade regime | Cross-border flows use LCs, collections, or prepayment more often; legal caps apply in some jurisdictions |
| Seasonality | Dating programs or deferred terms smooth supplier production |
| Inventory ownership | Consignment and VMI shift the payment trigger to consumption |
| Cost of capital gap between parties | Determines whether term extension or early pay is efficient |

#### Typical Term Pattern by Tier

[Inference: qualitative generalization; patterns vary widely by industry and region]

| Tier | Typical Position |
| --- | --- |
| Tier 3 (raw materials and commodities) | Often sells on short terms or prepayment to credit-weak buyers, and buys inputs under spot or short terms. Exposed to price volatility and high fixed cost |
| Tier 2 (components) | Often receives longer terms from Tier 1 than it can obtain from its own suppliers, creating a mid-chain funding gap |
| Tier 1 (modules and systems) | Receives the focal firm's long terms and pays its own suppliers faster, so it carries the largest share of chain trade credit |
| OEM (focal firm) | Typically holds the lowest cost of capital and the longest payables, and may fund suppliers through SCF programs |
| Distribution and retail | Collects quickly from consumers and pays suppliers slowly; payables often exceed receivables |

### Term Cascades Across Tiers

#### The Trade-Credit Position of a Tier

For tier $i$, with annual sales $V_i^{out}$ to its customer at term $N_i^{out}$ and annual purchases $V_i^{in}$ from its supplier at term $N_i^{in}$:

$$AR_i = \frac{V_i^{out} N_i^{out}}{365}, \qquad AP_i = \frac{V_i^{in} N_i^{in}}{365}, \qquad TC_i = AR_i - AP_i$$

$TC_i$ is the **net trade credit** that tier $i$ extends. A positive value means the tier funds the chain, and a negative value means the tier is funded by it. The tier's **net funded days** relative to its own sales are:

$$N_i^{net} = N_i^{out} - \phi_i N_i^{in}, \qquad \phi_i = \frac{V_i^{in}}{V_i^{out}}$$

#### Chain-Level Invariance

Every payable of one tier is a receivable of another, so across a modeled chain:

$$\sum_i TC_i = AR_{\text{final customers}} - AP_{\text{outside the modeled boundary}}$$

Payment terms between tiers redistribute the same working capital; they do not remove it. Real reduction in chain working capital requires lower inventory, faster end-customer collection, and less waste, not term changes alone.

#### Chain Financing Cost

Each receivable is funded at its holder's rate, so the gross cost of trade credit across links $\ell$ with seller rate $k_{s(\ell)}$ is:

$$C = \sum_{\ell} V_\ell \cdot \frac{N_\ell}{365} \cdot k_{s(\ell)}$$

**Example**

A four-party chain has these links (annual values in millions of USD):

| Link | Seller | Buyer | Annual Value | Term (days) | Seller Cost of Capital |
| --- | --- | --- | --- | --- | --- |
| A | Tier 3 | Tier 2 | 40 | 30 | 12% |
| B | Tier 2 | Tier 1 | 100 | 30 | 10% |
| C | Tier 1 | OEM | 300 | 90 | 8% |

The OEM's own cost of capital is 6%. The resulting positions are:

| Party | Receivable (M) | Payable (M) | Net Trade Credit (M) | Financing Cost at Own Rate (M) |
| --- | --- | --- | --- | --- |
| Tier 3 | 3.29 | 0.00 | 3.29 | 0.395 |
| Tier 2 | 8.22 | 3.29 | 4.93 | 0.493 |
| Tier 1 | 73.97 | 8.22 | 65.75 | 5.260 |
| OEM | 0.00 | 73.97 | -73.97 | -4.438 |

Net positions sum to zero, which shows the redistribution property. Tier 1 carries the largest burden because it collects in 90 days while paying Tier 2 in 30. The gross trade-credit financing cost is 7.134 million per year, of which 5.918 million falls on Tier 1. If Tier 1 earns an operating profit of 5% on its 300 million of sales, which is 15 million, financing its net trade credit position (5.26 million) consumes roughly 35% of that profit [illustrative; excludes inventory and other payables].

#### Illustration: Cascade of Terms and Positions

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 900 330" width="900" height="330" role="img" aria-label="Payment term cascade across tiers">
<rect x="0" y="0" width="900" height="330" fill="#ffffff" />
<text x="10" y="26" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#222222">Payment Term Cascade Across Tiers (svg_diagram)</text>
<text x="10" y="46" font-family="Arial, sans-serif" font-size="12" fill="#444444">Goods flow right; cash flows left after the stated term; k = cost of capital; amounts in millions of USD</text>
<rect x="20" y="80" width="150" height="80" fill="#4f8fa8" />
<text x="95" y="108" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff" text-anchor="middle">Tier 3</text>
<text x="95" y="128" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">Raw materials</text>
<text x="95" y="146" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">k = 12%</text>
<rect x="250" y="80" width="150" height="80" fill="#7a9e5c" />
<text x="325" y="108" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff" text-anchor="middle">Tier 2</text>
<text x="325" y="128" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">Components</text>
<text x="325" y="146" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">k = 10%</text>
<rect x="480" y="80" width="150" height="80" fill="#e08e45" />
<text x="555" y="108" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff" text-anchor="middle">Tier 1</text>
<text x="555" y="128" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">Modules and systems</text>
<text x="555" y="146" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">k = 8%</text>
<rect x="710" y="80" width="150" height="80" fill="#a64d4d" />
<text x="785" y="108" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#ffffff" text-anchor="middle">OEM</text>
<text x="785" y="128" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">Focal firm</text>
<text x="785" y="146" font-family="Arial, sans-serif" font-size="12" fill="#ffffff" text-anchor="middle">k = 6%</text>
<line x1="172" y1="105" x2="248" y2="105" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="402" y1="105" x2="478" y2="105" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<line x1="632" y1="105" x2="708" y2="105" stroke="#222222" stroke-width="1.5" marker-end="url(#arr)" />
<text x="210" y="98" font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">goods</text>
<text x="440" y="98" font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">goods</text>
<text x="670" y="98" font-family="Arial, sans-serif" font-size="11" fill="#222222" text-anchor="middle">goods</text>
<line x1="248" y1="135" x2="172" y2="135" stroke="#a64d4d" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arr)" />
<line x1="478" y1="135" x2="402" y2="135" stroke="#a64d4d" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arr)" />
<line x1="708" y1="135" x2="632" y2="135" stroke="#a64d4d" stroke-width="1.5" stroke-dasharray="5 3" marker-end="url(#arr)" />
<text x="210" y="152" font-family="Arial, sans-serif" font-size="11" fill="#a64d4d" text-anchor="middle">net 30</text>
<text x="440" y="152" font-family="Arial, sans-serif" font-size="11" fill="#a64d4d" text-anchor="middle">net 30</text>
<text x="670" y="152" font-family="Arial, sans-serif" font-size="11" fill="#a64d4d" text-anchor="middle">net 90</text>
<text x="95" y="196" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">AR 3.29 | AP 0.00</text>
<text x="325" y="196" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">AR 8.22 | AP 3.29</text>
<text x="555" y="196" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">AR 73.97 | AP 8.22</text>
<text x="785" y="196" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">AR 0.00 | AP 73.97</text>
<rect x="45" y="212" width="100" height="26" fill="#b8c7cf" />
<text x="95" y="230" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">net +3.29</text>
<rect x="275" y="212" width="100" height="26" fill="#b8c7cf" />
<text x="325" y="230" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">net +4.93</text>
<rect x="505" y="212" width="100" height="26" fill="#e08e45" />
<text x="555" y="230" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#ffffff" text-anchor="middle">net +65.75</text>
<rect x="735" y="212" width="100" height="26" fill="#b8c7cf" />
<text x="785" y="230" font-family="Arial, sans-serif" font-size="12" fill="#222222" text-anchor="middle">net -73.97</text>
<text x="450" y="274" font-family="Arial, sans-serif" font-size="12" fill="#444444" text-anchor="middle">Net trade-credit positions sum to zero; Tier 1 funds the largest share because it collects in 90 days and pays in 30.</text>
<text x="450" y="296" font-family="Arial, sans-serif" font-size="12" fill="#444444" text-anchor="middle">Positive net = tier extends credit to the chain; negative net = tier is funded by the chain.</text>
</svg>

#### Who Funds the Window?

For link C, treat the 90-day window between Tier 1 delivery and the OEM's baseline payment date as fixed. The question is which party funds each day of that window, and at what rate. Cost per window is $\frac{V}{365}\sum_j d_j k_j$ for funding segments of $d_j$ days at rate $k_j$.

| Arrangement | Funding of the 90-Day Window | Annual Financing Cost (M) |
| --- | --- | --- |
| OEM pays on day 90 (baseline) | Tier 1: 90 days at 8% | 5.918 |
| OEM pays on day 60 | Tier 1: 60 days at 8%; OEM: 30 days at 6% | 5.425 |
| OEM pays on day 30 | Tier 1: 30 days at 8%; OEM: 60 days at 6% | 4.932 |
| Reverse factoring, Tier 1 paid on day 15 | Tier 1: 15 days at 8%; funder: 75 days at 7% | 5.301 |

Reverse factoring keeps the OEM's 90-day term and its payables benefit intact but replaces Tier 1's 8% funding with the funder's 7% buyer-linked rate for 75 days, saving about 0.617 million per year (10.4%). Shortening the term moves more funding to the lowest-cost party and saves more, but it reduces the OEM's working capital benefit. The chain-optimal allocation and each party's preferred allocation therefore differ, which is why negotiation and contract structure matter.

#### Illustration: Goods, Cash, and Financing Across Tiers

```mermaid
flowchart LR
    T3["Tier 3<br/>Raw materials<br/>k = 12%"]
    T2["Tier 2<br/>Components<br/>k = 10%"]
    T1["Tier 1<br/>Modules<br/>k = 8%"]
    OEM["OEM<br/>Focal firm<br/>k = 6%"]
    FUND["Funder or SCF platform<br/>priced off OEM credit"]

    T3 -->|"goods"| T2
    T2 -->|"goods"| T1
    T1 -->|"goods"| OEM

    OEM -.->|"cash after net 90"| T1
    T1 -.->|"cash after net 30"| T2
    T2 -.->|"cash after net 30"| T3

    T1 -->|"approved invoice"| FUND
    FUND -.->|"early payment at buyer-linked rate"| T1
    OEM -.->|"pays funder at maturity"| FUND
    T1 -.->|"optional faster payment to sub-tier"| T2
    FUND -.->|"optional sub-tier extension"| T2
```

#### The Mid-Chain Squeeze

A tier that receives long terms downstream while paying short terms upstream carries a net funding gap. Tier 1 in the example above has:

$$N_1^{net} = 90 - \frac{100}{300} \times 30 = 80 \text{ days}$$

Tier 1 funds 80 days of its own sales: $300 \times 80/365 = 65.75$ million. A 5-day slip in OEM payment adds $300 \times 5/365 = 4.11$ million of funding need, which can trigger covenant, liquidity, or supplier-payment problems. Squeezed mid-tier suppliers respond in four typical ways:

- Raise prices to recover financing cost.
- Delay payments to their own suppliers, which passes the squeeze to Tier 2 and Tier 3.
- Cut inventory, which reduces service levels.
- Reduce investment, which weakens capacity and quality.

All four responses can reach the focal firm as cost, delay, or disruption [Inference: outcome depends on supplier financial strength and contract terms].

#### Propagation of Late Payment

A payment that is delayed at the focal firm propagates upstream with an amplified liquidity effect. If Tier 1 is paid $x$ days late, it has three options:

1. Absorb the funding cost at its own rate.
2. Pay its own supplier late (passing the delay on).
3. Draw on a credit line (which may be constrained).

Upstream tiers with limited credit access often cannot choose option 3, so late payment tends to concentrate stress in the weakest, smallest, and most capital-constrained nodes. This is a financial counterpart of the bullwhip effect, in which demand variability is amplified as it moves upstream.

### Contractual Versus Effective Terms

Effective payment time is usually longer than contractual time because of late payment, invoice disputes, short-payments, rejected invoices, and slow approval cycles.

$$N_{eff} = \frac{\sum_j A_j \cdot d_j}{\sum_j A_j}, \qquad DBT = N_{eff} - N_{contract}$$

where $A_j$ is invoice amount and $d_j$ is actual days to pay.

**Example**

Four invoices under net 60 terms:

| Invoice | Amount (USD) | Days to Pay | Days Beyond Terms |
| --- | --- | --- | --- |
| 1 | 400,000 | 58 | -2 |
| 2 | 300,000 | 75 | +15 |
| 3 | 200,000 | 95 | +35 (disputed) |
| 4 | 100,000 | 62 | +2 |

- Effective term: $N_{eff} = 70.9$ days; $DBT = 10.9$ days.
- By value, only 40% of invoices were paid within terms.
- For a supplier with 12 million of annual sales, 10.9 extra days represent $12{,}000{,}000 \times 10.9/365 = 358{,}356$ USD of additional receivables, which cost about 35,836 USD per year at a 10% cost of capital.

The supplier's actual financing burden is based on $N_{eff}$, so contractual terms alone understate it.

#### Common Causes of Term Slippage

| Cause | Mechanism |
| --- | --- |
| Invoice errors and mismatches | Three-way match failures reject invoices and restart the clock |
| Slow acceptance or inspection | Acceptance period consumes part of the tenor |
| Payment-run cadence | Weekly or monthly payment runs add average delay |
| Deductions and short-payments | Disputed amounts delay cash for the full invoice or part of it |
| Manual approvals | Approval queues extend cycle time |
| Strategic delay | Late payment used deliberately as a free source of credit |
| Cross-border settlement | Bank cut-offs, correspondent chains, and FX conversion add days |

### Financing Instruments That Rebalance Terms

| Instrument | Mechanism | Benefit to Supplier | Benefit to Buyer | Considerations |
| --- | --- | --- | --- | --- |
| Reverse factoring | Funder pays approved invoices early at buyer-linked rate | Lower-cost early cash | Keeps or extends DPO; supplier stability | Disclosure; program withdrawal risk; deeper tiers may lack access |
| Dynamic discounting | Buyer pays early for a sliding discount | Liquidity on demand | Return on surplus cash | Needs buyer cash; discount rate negotiated |
| Factoring (recourse or non-recourse) | Supplier sells receivables | Immediate cash; non-recourse transfers credit risk | None directly | Cost based on credit risk and volume |
| Receivables securitization | Pool of receivables financed through a special-purpose vehicle | Scale and lower cost | None directly | Needs data, volume, and legal structure |
| Purchase-order financing | Funder advances against confirmed POs | Funds production before delivery | Supply assurance | Usually higher cost; suited to small or growing suppliers |
| Inventory and warehouse financing | Loan secured on stored goods | Frees cash tied in stock | Supply assurance | Collateral valuation and control |
| Trade credit insurance | Insures against buyer non-payment | Credit protection and borrowing support | None directly | Premium; insurer-set credit limits |
| Letters of credit and forfaiting | Bank-mediated assurance or non-recourse purchase of receivables | Payment certainty in cross-border trade | May aid access to new suppliers | Fees; documentary compliance |
| Multi-tier SCF | Extends buyer-linked financing to Tier 2 and Tier 3 | Lower funding cost deeper in the chain | Supply continuity and visibility | Needs visibility into sub-tier transactions and legal structure |

#### Extending Financing to Deeper Tiers

Deeper-tier suppliers usually have no direct relationship with the focal firm, so the focal firm's credit is hard to use directly. Common approaches include:

1. **Tier 1 pass-through programs:** The focal firm obligates or encourages Tier 1 to pay sub-tier suppliers faster and may support Tier 1's liquidity through SCF.
2. **Sub-tier invoice programs:** A funder buys Tier 2 receivables due from Tier 1, priced using a mix of Tier 1 and focal-firm credit, with structures such as confirmed payment obligations from the focal firm or credit insurance.
3. **Tracked-flow programs:** Platforms link the focal firm's purchase orders, Tier 1 purchase orders, and Tier 2 invoices to establish a documented transaction chain so financing can be tied to real demand.
4. **Payment-timing mandates:** Contract clauses require Tier 1 to pay sub-tier suppliers within a stated period.

Whether and how these work depends on data availability, legal structure, and credit support [Inference: practice varies by industry and funder].

### Term Policy Design

#### Segmentation Matrix

Terms should follow supplier segment and risk, not a single global standard.

| Supplier Segment | Characteristics | Typical Policy Approach |
| --- | --- | --- |
| Strategic, financially weak | Hard to replace, thin balance sheet | Shorter terms, fast-pay, or SCF; consider joint risk monitoring |
| Strategic, financially strong | Hard to replace, resilient | Negotiated terms, volume-linked incentives, collaborative planning |
| Leverage (competitive market) | Many alternatives | Standard terms, competitive bidding, discount options |
| Bottleneck (scarce) | Few alternatives | Terms that protect supply, such as shorter terms or advance for capacity |
| Small and medium suppliers | Limited capital access | Short standard terms, fast-pay program; some jurisdictions mandate this |
| Routine and low-spend | Low risk | Automated, standardized terms |

#### Optimization View

Consider a link with annual value $V$ and a window $W$ days to be funded, with $\theta$ the share funded by the supplier. Chain cost is:

$$C(\theta) = \frac{V W}{365}\left[\theta k_s + (1-\theta)k_b\right] + \rho \cdot R(\theta)$$

where $R(\theta)$ is a convex function that increases with the supplier's funding burden and represents expected disruption cost from supplier distress, and $\rho$ is a scaling factor for risk cost. Without the risk term, the problem is linear and the optimal $\theta$ is a corner solution: the lowest-cost-of-capital party funds the window, subject to its liquidity limit. With the risk term, an interior solution usually results, because shifting too much burden to a fragile supplier raises expected disruption cost faster than financing savings accumulate [Inference: the shape and size of $R(\theta)$ must be estimated empirically for each supplier].

#### Policy Elements

- **Standard term catalogue:** A small set of permitted terms by category and supplier segment, with an exception approval process.
- **Term-versus-price trade-off:** Evaluate bids on a term-adjusted price using the buyer's cost of capital.
- **Fast-pay tier:** Short standard terms for small or financially weak suppliers.
- **Flow-down requirement:** Tier 1 commitments to pay sub-tier suppliers within a stated number of days.
- **Change management:** Notice periods (for example 90 to 180 days) before any term extension.
- **Governance:** Joint review by procurement, treasury, finance, and supply risk.

### Contract Clauses Checklist

| Clause | Purpose |
| --- | --- |
| Payment term and trigger | Defines tenor, trigger event, and day-count convention |
| Invoice requirements | Specifies format, data, e-invoicing, and delivery channel |
| Acceptance and verification period | Caps time allowed for inspection or acceptance |
| Early-payment discount | States discount rate, days, and application mechanics |
| Late-payment interest and fees | Sets interest rate and fixed compensation, within legal limits |
| Dispute handling | Requires payment of undisputed amounts and a resolution process |
| Set-off rights | Defines when a buyer can net amounts owed against claims |
| Retainage and holdbacks | States percentage, release conditions, and timing |
| Flow-down obligations | Requires prompt payment of sub-tier suppliers |
| Pay-when-paid or pay-if-paid | Defines (or excludes) conditional payment [enforceability varies by jurisdiction] |
| Currency and FX | States invoice currency, rate-setting date, and hedging responsibility |
| Price adjustment | Links to commodity, energy, or FX indices with defined lags |
| SCF participation | Defines eligibility, financing rates, and treatment of program changes |
| Term-change notice | Requires advance notice before changing terms |
| Termination for non-payment | Defines remedies and cure periods |
| Title transfer and risk | Aligns Incoterms and title with payment trigger |

### Risk Management

| Risk | Description | Mitigation |
| --- | --- | --- |
| Supplier liquidity distress | Stretched terms and weak credit lead to supply interruption | Monitor supplier financial health; use fast-pay or SCF; tier-based exposure limits |
| Program withdrawal | A supplier that depends on SCF loses funding if the program is reduced | Diversify funders; long notice periods; backstop commitments |
| Concentration | Heavy reliance on one funder, buyer, or program | Multiple funders; diversified customer base |
| Buyer credit risk | Seller exposed to buyer non-payment | Credit insurance, letters of credit, limits |
| Term creep | Gradual unilateral extension across portfolio | Policy controls, KPI tracking, approval workflow |
| FX and cross-border risk | Currency moves between invoice and payment | Hedging, local-currency invoicing |
| Legal and reputational | Violating statutory payment limits or fair-dealing norms | Compliance monitoring, supplier-facing transparency |
| Dispute risk | Disputed invoices block payment | Clear acceptance criteria; dispute resolution process |
| Operational | Invoice errors, approval delays | E-invoicing, automated matching, standard data |

### Regulation and Accounting

#### Payment Practice Regulation

Many jurisdictions regulate commercial payment terms, late-payment interest, or reporting. The table is illustrative, and current text should be confirmed for each jurisdiction and period.

| Jurisdiction | Instrument | Core Feature |
| --- | --- | --- |
| European Union | Directive 2011/7/EU | Default B2B payment period of 30 days, extendable to 60 days (or more if not grossly unfair to the creditor); statutory late interest and fixed compensation |
| United Kingdom | Late Payment of Commercial Debts (Interest) Act 1998; reporting regulations for large companies | Statutory interest on late payment; mandatory payment practice reporting for qualifying companies |
| India | Micro, Small and Medium Enterprises Development Act 2006 and Income-tax Act provisions | Time limit on payments to micro and small enterprise suppliers, penal interest, and tax deduction timing rules [Unverified: confirm thresholds and current rules] |
| China | Regulations on Ensuring Payment to Small and Medium-sized Enterprises (2020) | Cap on payment periods for large enterprises paying SMEs [Unverified: confirm current text] |
| United States | Federal Prompt Payment Act and state prompt-pay laws | Applies mainly to government contracts and certain construction or subcontract settings; general B2B terms largely left to contract |
| Canada and Australia | Payment times reporting legislation | Reporting obligations for large entities [Unverified: confirm scope and current status] |

**EU reform status:** The European Commission proposed a regulation to replace the 2011 directive and fix a 30-day maximum payment period for commercial transactions. The European Parliament adopted its first-reading position in April 2024, keeping a 30-day period but allowing up to 60 days between companies where expressly agreed in the contract. One report states that the overhaul stalled after member states failed to agree on the regulation. [Unverified: current legislative status; confirm with the EU institutions and legal counsel before relying on any specific cap]. [The European Commission is proposing to pay invoices within 30 days +2](https://osborneclarke.com/node/22501)

#### Accounting and Disclosure of Supplier Finance

- US GAAP requires disclosure of supplier finance program terms and amounts (ASU 2022-04).
- IFRS requires additional disclosure through amendments to IAS 7 and IFRS 7, effective for annual periods beginning on or after 1 January 2024.
- Whether payables remain classified as trade payables or are reclassified as borrowing depends on the terms of the arrangement, such as whether the buyer's obligation or timing changes. Rating agencies and lenders may treat extended supplier-finance payables as debt-like [classification and treatment vary by case].

### Cash Forecasting and Treasury Integration

Payment terms are a main input to cash forecasts:

1. **Use effective, not contractual, terms:** Model observed days to pay and days to collect by counterparty or segment.
2. **Build payment curves:** Represent the distribution of days to pay, not a single average (for example 40% on time, 35% within 15 days late, 25% beyond).
3. **Optimize payment runs:** Pay on the due date, not early, unless an early-pay discount or program economics justify it.
4. **Coordinate with sales and operations planning:** Link purchase commitments, inventory plans, and customer orders to projected disbursements and receipts.
5. **Stress-test:** Model late customer payment, supplier prepayment demands, SCF program changes, and FX shocks.
6. **Report by tier and segment:** Identify which suppliers or customers drive the cash gap.

### Key Performance Indicators

| KPI | Formula or Definition | Use |
| --- | --- | --- |
| Weighted average payment term (contractual) | $\sum A_j N_j / \sum A_j$ | Policy compliance and benchmarking |
| Effective days to pay | Value-weighted actual days | True supplier financing burden |
| Days beyond terms (DBT) | Effective days minus contractual days | Payment discipline |
| On-time payment rate | Invoices (by value or count) paid by due date / total | Supplier relationship and compliance |
| Invoices paid within 30 / 60 days | Share paid within stated days | Regulatory reporting and small-supplier treatment |
| Dispute rate and resolution time | Disputed invoices / total; average days to resolve | Process quality |
| Perfect invoice rate | Invoices processed without error or dispute / total | Receivable cycle drag |
| Early-pay program participation | Invoices financed / eligible | SCF effectiveness |
| Supplier financing cost | Net trade credit times supplier cost of capital | Hidden cost in prices |
| Term-adjusted price | Price plus financing-cost adjustment | Bid comparison |
| Cash conversion cycle by tier | $DIO + DSO - DPO$ | Chain-wide working capital view |
| Supplier concentration of SCF funding | Share from largest funder | Program risk |

### Implementation Reference

A compact Python implementation of the core calculations:

```python
DAYS = 365


def tier_positions(links, tiers):
    """links: (seller, buyer, annual_value, term_days). Returns receivable/payable per tier."""
    pos = {t: {"receivable": 0.0, "payable": 0.0} for t in tiers}
    for seller, buyer, value, term in links:
        balance = value * term / DAYS
        pos[seller]["receivable"] += balance
        pos[buyer]["payable"] += balance
    return pos


def gross_term_cost(links, rates):
    """Financing cost of trade credit, borne by each seller at its own rate."""
    return sum(v * n / DAYS * rates[s] for s, _, v, n in links)


def window_cost(value, splits):
    """splits: list of (days, rate) describing who funds each part of the window."""
    return value / DAYS * sum(d * r for d, r in splits)


def term_price_premium(rate, extra_days):
    return rate * extra_days / DAYS


def effective_terms(invoices, contractual):
    """invoices: list of (amount, days_to_pay)."""
    total = sum(a for a, _ in invoices)
    eff = sum(a * d for a, d in invoices) / total
    on_time = sum(a for a, d in invoices if d <= contractual) / total
    return eff, eff - contractual, on_time


def discount_annualized(disc, disc_days, net_days):
    periodic = disc / (1 - disc)
    periods = DAYS / (net_days - disc_days)
    return periodic * periods, (1 + periodic) ** periods - 1


def early_pay_surplus(invoice, disc, days_early, seller_rate, buyer_yield):
    discount = invoice * disc
    paid = invoice - discount
    seller_gain = paid * seller_rate * days_early / DAYS - discount
    buyer_gain = discount - paid * buyer_yield * days_early / DAYS
    return seller_gain, buyer_gain


if __name__ == "__main__":
    rates = {"T3": 0.12, "T2": 0.10, "T1": 0.08, "OEM": 0.06}
    links = [("T3", "T2", 40, 30), ("T2", "T1", 100, 30), ("T1", "OEM", 300, 90)]

    pos = tier_positions(links, list(rates))
    for t, p in pos.items():
        net = p["receivable"] - p["payable"]
        print(f"{t:>3}: AR {p['receivable']:6.2f}  AP {p['payable']:6.2f}  net {net:7.2f}  cost {net * rates[t]:6.3f}")
    print(f"Gross trade-credit financing cost: {gross_term_cost(links, rates):.3f}M")

    scenarios = {
        "OEM pays day 90 (baseline)": [(90, 0.08)],
        "OEM pays day 60": [(60, 0.08), (30, 0.06)],
        "OEM pays day 30": [(30, 0.08), (60, 0.06)],
        "Reverse factoring, paid day 15": [(15, 0.08), (75, 0.07)],
    }
    for name, sp in scenarios.items():
        print(f"{name:<32} {window_cost(300, sp):.3f}M")

    print(f"Price premium, 12% supplier, +30 days: {term_price_premium(0.12, 30):.2%}")
    print(f"Price premium, 10% supplier, +45 days: {term_price_premium(0.10, 45):.2%}")

    invoices = [(400_000, 58), (300_000, 75), (200_000, 95), (100_000, 62)]
    eff, beyond, on_time = effective_terms(invoices, 60)
    extra_ar = 12_000_000 * beyond / DAYS
    print(f"Effective terms {eff:.1f}d  beyond terms {beyond:.1f}d  on-time {on_time:.0%}")
    print(f"Extra receivable {extra_ar:,.0f}  annual cost at 10% {extra_ar * 0.10:,.0f}")

    s, c = discount_annualized(0.01, 10, 60)
    print(f"1/10 net 60: simple {s:.1%}  compound {c:.1%}")
    sg, bg = early_pay_surplus(1_000_000, 0.01, 50, 0.12, 0.04)
    print(f"Seller gain {sg:,.0f}  buyer gain {bg:,.0f}  joint {sg + bg:,.0f}")
```

**Output**

```text
 T3: AR   3.29  AP   0.00  net    3.29  cost  0.395
 T2: AR   8.22  AP   3.29  net    4.93  cost  0.493
 T1: AR  73.97  AP   8.22  net   65.75  cost  5.260
OEM: AR   0.00  AP  73.97  net  -73.97  cost -4.438
Gross trade-credit financing cost: 7.134M
OEM pays day 90 (baseline)       5.918M
OEM pays day 60                  5.425M
OEM pays day 30                  4.932M
Reverse factoring, paid day 15   5.301M
Price premium, 12% supplier, +30 days: 0.99%
Price premium, 10% supplier, +45 days: 1.23%
Effective terms 70.9d  beyond terms 10.9d  on-time 40%
Extra receivable 358,356  annual cost at 10% 35,836
1/10 net 60: simple 7.4%  compound 7.6%
Seller gain 6,274  buyer gain 4,575  joint 10,849
```

### Common Pitfalls

- **Treating term extension as a saving:** Extending DPO improves the buyer's metrics but moves working capital to suppliers; chain-level cost rises when the supplier's cost of capital is higher than the buyer's.
- **Using contractual terms as the true term:** Late payment, disputes, and approval delays make effective terms longer, and the supplier's funding cost follows the effective term.
- **One global term for all suppliers:** A uniform policy ignores differences in supplier risk, size, and criticality.
- **Ignoring the mid-chain squeeze:** A tier that receives long terms and pays short terms can carry a large net funding gap that is invisible in the focal firm's own metrics.
- **Overlooking deeper tiers:** Programs that serve only Tier 1 can leave Tier 2 and Tier 3, where capital is scarcest, without relief.
- **Misreading SCF as free:** SCF lowers financing cost for suppliers but creates dependence, disclosure obligations, and withdrawal risk.
- **Ignoring price embedding:** Suppliers often embed term costs in prices, so savings from longer terms can reappear as higher purchase cost.
- **Weak trigger definitions:** Ambiguous triggers (invoice receipt versus invoice date) cause disputes and slippage.
- **Neglecting legal limits and disclosure:** Statutory caps, interest, reporting duties, and accounting disclosure differ by jurisdiction and change over time.
- **Optimizing DPO in isolation from resilience:** The expected cost of disruption from a distressed supplier can exceed the financing saved.

**Key Points**

- A payment term is a credit decision: its tenor, trigger, and conditions set who finances inventory and receivables across the chain.
- In a tiered chain, a payable at one tier is a receivable at another, so terms redistribute working capital but do not remove it.
- Chain financing cost depends on who funds each day of the payment window and at what cost of capital; shifting funding from higher-cost to lower-cost parties reduces total cost.
- Extending buyer terms is efficient only when the buyer's cost of capital exceeds the supplier's; in most tiered chains the focal firm has the lowest cost of capital, so early pay or SCF is more often efficient.
- A mid-chain tier that collects in long terms and pays in short terms carries the largest net funding gap and is most exposed to payment slippage.
- Effective terms usually exceed contractual terms; financing burden and cash forecasts should use observed days to pay.
- SCF, dynamic discounting, factoring, and multi-tier programs rebalance burden but introduce disclosure, dependence, and withdrawal risks.
- Term policy should be segmented by supplier risk, size, and criticality, with governance, notice periods, and flow-down obligations.
- Regulation, accounting treatment, and market practice vary by jurisdiction and change over time and should be verified before decisions.

**Conclusion**

Payment terms across tiers determine how the financing of a supply chain is distributed among firms with very different costs of capital and bargaining power. Because every payable is another tier's receivable, term changes shift burden rather than eliminate it, and the cheapest allocation for the chain is usually the one in which the lowest-cost funder carries more of the window. Firms that measure effective terms, model the net trade-credit position of each tier, price terms explicitly, and use instruments such as supply chain finance to rebalance funding can improve working capital without pushing fragility upstream. Durable value comes from segmented term policy, clear contract triggers, flow-down commitments, and joint attention to supplier liquidity and disruption risk.

**Related Topics**

- Working Capital and Cash Conversion Cycle
- Supply Chain Finance and Reverse Factoring Structures
- Dynamic Discounting and Early Payment Programs
- Multi-Tier Supply Chain Finance and Sub-Tier Visibility
- Trade Credit Insurance and Receivables Risk Management
- Letters of Credit, Documentary Collections, and Forfaiting
- Incoterms, Title Transfer, and Payment Triggers
- Consignment, VMI, and Pay-on-Use Models
- Supplier Financial Risk Assessment and Early Warning Systems
- Prompt Payment Regulation and Payment Practice Reporting
- Supplier Finance Accounting and Disclosure
- Cost of Capital by Tier and Capital Allocation
- Cash Forecasting and Treasury Integration with S&OP
- Contract Design: Price Adjustment, Indexation, and Risk Sharing
- Kraljic Segmentation and Category-Based Payment Policy