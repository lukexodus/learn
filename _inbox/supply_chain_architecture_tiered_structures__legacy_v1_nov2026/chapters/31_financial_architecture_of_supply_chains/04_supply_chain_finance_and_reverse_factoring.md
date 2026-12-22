## Supply Chain Finance and Reverse Factoring


### Prerequisites

Each prerequisite below is needed for the sections that follow. If one is unfamiliar, learn it first.

| Prerequisite | Why it is needed first |
| --- | --- |
| **Trade credit and payment terms** (e.g., "net 90" means the buyer pays 90 days after the invoice date) | Reverse factoring exists because buyers pay suppliers late, and suppliers must fund the wait. |
| **Working capital and the cash conversion cycle** | Every benefit and cost in supply chain finance is measured as a change in cash tied up in operations. |
| **Time value of money / discounting** | The financing fee is an interest charge over the number of days an invoice is paid early. |
| **Credit risk and credit spreads** | The financing rate depends on how likely the *payer* is to default, not the seller. |
| **Assignment of receivables / true sale** | Reverse factoring transfers the right to be paid on an invoice from the supplier to a funder. |

**Quick refreshers:**

- **Accounts receivable (AR):** money a company is owed by customers. For a supplier, an unpaid invoice is an AR.
- **Accounts payable (AP):** money a company owes suppliers. For a buyer, the same invoice is an AP.
- **Days Payable Outstanding (DPO):** average days a company takes to pay suppliers.
- **Days Sales Outstanding (DSO):** average days a company waits to be paid by customers.
- **Days Inventory Outstanding (DIO):** average days inventory is held before sale.
- **Cash conversion cycle (CCC):** the time between paying cash for inputs and collecting cash from customers.

$$CCC = DIO + DSO - DPO$$



$$DPO = \frac{\text{Accounts Payable}}{\text{COGS}} \times 365$$

A longer DPO shortens the CCC and frees cash for the buyer. A longer DSO lengthens the CCC and starves the supplier. Supply chain finance tries to give both sides what they want at once.

---

### The Core Problem: A Concrete Story

**Example**

A large manufacturer (the *buyer*) has an investment-grade credit rating and borrows cheaply. Its Tier-1 component supplier is a mid-sized company that borrows at roughly double that rate.

1. The buyer negotiates **90-day payment terms** to preserve its own cash.
2. The supplier ships goods on day 0 and must pay its own workers and sub-suppliers within 30 days.
3. The supplier is stuck funding about 60 days of the buyer's working capital at its own, higher borrowing cost.

Without intervention, the supplier faces three bad options. It can borrow expensively, accept financial stress, or raise prices to compensate.

**The reverse factoring insight:** the *invoice* is a promise by a strong credit (the buyer) to pay on day 90. A bank or investor will buy that promise at a small discount reflecting the **buyer's** low credit risk, not the supplier's. The supplier gets cash on day ~10 at a rate it could never get alone, and the buyer keeps its 90-day terms.

**Key Points**

- The financing rate is anchored to the **buyer's credit quality**.
- The buyer typically does not pay for the financing. The supplier pays the discount, though who bears the cost can be negotiated.
- The buyer must **approve** the invoice first, which converts a disputable claim into a near-certain payment obligation.

---

### Supply Chain Finance Landscape

#### Definition

**Supply chain finance (SCF)** is the umbrella term for financing and risk-mitigation techniques that optimize working capital and liquidity tied up in supply chain transactions. The industry body GSCFF (Global Supply Chain Finance Forum, a coalition including ICC, BAFT, FCI, EBA, IFA and ITFA) published *Standard Definitions for Techniques of Supply Chain Finance*, first issued in 2016 and updated in later editions. In that taxonomy, **payables finance** is the buyer-led technique commonly called **reverse factoring** or **approved payables finance**.

#### Taxonomy of Techniques

| Technique | Who initiates | What is financed | Credit risk anchor | Funding source |
| --- | --- | --- | --- | --- |
| **Reverse factoring (payables finance)** | Buyer | Buyer-approved invoices | Buyer | Bank or investor |
| **Classic factoring / receivables discounting** | Supplier | Supplier's receivables (often a pool) | Buyer(s) and supplier | Factor or bank |
| **Dynamic discounting** | Buyer | Approved invoices | Not applicable (buyer pays early itself) | Buyer's own cash |
| **Forfaiting** | Exporter | Trade receivables, often with an avalized bill or promissory note | Importer's bank or importer | Forfaiter |
| **Distributor / dealer finance** | Seller | Distributors' purchases | Distributor | Bank |
| **Inventory / pre-shipment / PO finance** | Supplier | Goods or purchase orders before invoicing | Goods, buyer, supplier | Lender |

**Key Points**

- Reverse factoring is **"reverse"** because the *buyer* sponsors the program, unlike classic factoring where the seller approaches the factor.
- Dynamic discounting uses the buyer's *own cash*. Reverse factoring uses *third-party* funding. They are often offered side by side on one platform.

---

### Reverse Factoring Mechanics

#### Parties and Roles

| Party | Role |
| --- | --- |
| **Anchor buyer** | Sponsors the program, approves invoices, and pays the funder at maturity. |
| **Supplier** | Opts in, sells approved invoices early, and receives cash less a discount. |
| **Funder** | A bank or non-bank investor that buys the invoice and pays the supplier. |
| **Platform provider** | Software handling invoice ingestion, approval workflow, early-payment requests, and funding allocation (often bank-owned or a fintech). |
| **Credit insurer** (optional) | Insures the funder against buyer non-payment. |

#### Step-by-Step Flow

1. **Order and delivery.** Supplier ships goods and issues an invoice (e.g., due in 90 days).
2. **Invoice upload.** The invoice enters the buyer's ERP and is transmitted to the SCF platform.
3. **Buyer approval.** The buyer confirms the invoice is valid (goods received, price correct). It then becomes an *approved payable*, backed by an **irrevocable payment undertaking** (IPU) to pay at maturity, subject to program terms.
4. **Supplier election.** The supplier chooses whether to take early payment, on which invoices, and when.
5. **Funding.** The funder pays the supplier the invoice amount less a discount.
6. **Maturity settlement.** On the original due date, the buyer pays the **full invoice amount** to the funder.

The supplier may also choose to wait and be paid by the buyer at maturity as usual, so participation is optional per invoice.

(svg_diagram) rendering of the flow follows:

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 410" width="100%" role="img" aria-label="Reverse Factoring Flow (svg_diagram)">
<title>Reverse Factoring Flow (svg_diagram)</title>
<rect x="0" y="0" width="760" height="410" fill="#FFFFFF" stroke="#CCCCCC" />
<text x="380" y="22" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Reverse Factoring Flow (svg_diagram)</text>
<rect x="30" y="40" width="180" height="70" rx="8" fill="#E8F0FE" stroke="#3B5BA9" stroke-width="2" />
<text x="120" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Supplier</text>
<text x="120" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Tier-1 seller</text>
<rect x="550" y="40" width="180" height="70" rx="8" fill="#E8F0FE" stroke="#3B5BA9" stroke-width="2" />
<text x="640" y="70" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Anchor Buyer</text>
<text x="640" y="90" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Strong credit rating</text>
<rect x="290" y="170" width="180" height="60" rx="8" fill="#FFF4D6" stroke="#B8860B" stroke-width="2" />
<text x="380" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">SCF Platform</text>
<text x="380" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Approval + early-pay request</text>
<rect x="290" y="320" width="180" height="70" rx="8" fill="#E3F6E8" stroke="#2E7D4F" stroke-width="2" />
<text x="380" y="350" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#111111">Funder</text>
<text x="380" y="370" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bank or investor</text>
<line x1="210" y1="75" x2="550" y2="75" stroke="#333333" stroke-width="2" marker-end="url(#rfArrow)" />
<text x="380" y="66" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">1. Goods delivered + invoice issued</text>
<line x1="610" y1="110" x2="470" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#rfArrow)" />
<text x="548" y="150" font-family="Arial, sans-serif" font-size="11" fill="#111111">2. Approves invoice</text>
<text x="548" y="164" font-family="Arial, sans-serif" font-size="11" fill="#111111">(payment undertaking)</text>
<line x1="150" y1="110" x2="290" y2="200" stroke="#333333" stroke-width="2" marker-end="url(#rfArrow)" />
<text x="200" y="150" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">3. Requests early payment</text>
<line x1="380" y1="230" x2="380" y2="320" stroke="#333333" stroke-width="2" stroke-dasharray="5,4" marker-end="url(#rfArrow)" />
<text x="390" y="280" font-family="Arial, sans-serif" font-size="11" fill="#111111">funding instruction</text>
<polyline points="290,355 45,355 45,110" fill="none" stroke="#2E7D4F" stroke-width="2" marker-end="url(#rfArrow)" />
<text x="52" y="376" font-family="Arial, sans-serif" font-size="11" fill="#111111">4. Early payment less discount (~day 10)</text>
<polyline points="690,110 690,355 470,355" fill="none" stroke="#B22222" stroke-width="2" marker-end="url(#rfArrow)" />
<text x="685" y="345" text-anchor="end" font-family="Arial, sans-serif" font-size="11" fill="#111111">5. Full payment at day 90</text>
</svg>

#### Sequence View

```mermaid
sequenceDiagram
    autonumber
    participant S as Supplier
    participant B as Anchor Buyer
    participant P as SCF Platform
    participant F as Funder
    S->>B: Deliver goods and issue invoice
    B->>P: Send invoice data from ERP
    B->>P: Approve invoice with payment undertaking
    P->>S: Notify invoice is eligible for early payment
    S->>P: Request early payment
    P->>F: Funding instruction
    F->>S: Pay invoice amount minus discount
    Note over B,F: Time passes until original due date
    B->>F: Pay full invoice amount at maturity
    F->>P: Settlement confirmation
    P->>S: Update status to settled
```

---

### Pricing and Economics

#### Formulas

Let $A$ be the invoice face amount, $r$ the annual program rate, $t$ the days between early payment and maturity, and $B$ the day-count basis (commonly 360 or 365, depending on currency and contract).

$$D = A \times r \times \frac{t}{B}$$



$$P = A - D - F$$



$$r_{eff} = \frac{D + F}{P} \times \frac{B}{t}$$

Here $D$ is the discount, $F$ is any flat fee, $P$ is the net proceeds to the supplier, and $r_{eff}$ is the simple annualized effective cost.

The program rate is typically built as:

$$r = \text{Reference rate (e.g., SOFR, EURIBOR)} + \text{Spread reflecting buyer credit} + \text{Funder and platform margin}$$

#### Worked Example 1: Supplier Economics

**Example**

- Invoice $A = 1{,}000{,}000$ (any currency), terms 90 days
- Supplier requests early payment on day 10, so $t = 80$
- Program rate $r = 6.0\%$, $B = 360$, no flat fee

$$D = 1{,}000{,}000 \times 0.06 \times \frac{80}{360} = 13{,}333.33$$



$$P = 1{,}000{,}000 - 13{,}333.33 = 986{,}666.67$$



$$r_{eff} = \frac{13{,}333.33}{986{,}666.67} \times \frac{360}{80} \approx 0.0608 \; (6.08\%)$$

If the supplier's alternative borrowing cost is 11%, bridging the same 80 days would cost:

$$1{,}000{,}000 \times 0.11 \times \frac{80}{360} = 24{,}444.44$$

**Output:** The supplier saves about $11,111 (in the invoice's currency units) on this single invoice. The 6% and 11% rates are illustrative assumptions, not market quotes.

#### Worked Example 2: Buyer Economics

Extending payment terms releases cash roughly in proportion to spend:

$$\Delta WC = \frac{V}{365} \times \Delta DPO$$

where $V$ is annual spend flowing through the program and $\Delta DPO$ is the days of extension.

**Example**

- $V = 240{,}000{,}000$ per year, terms extended from 60 to 90 days ($\Delta DPO = 30$)

$$\Delta WC = \frac{240{,}000{,}000}{365} \times 30 \approx 19{,}726{,}027$$

At an illustrative 5% cost of capital, that freed cash is worth about 986,000 per year to the buyer.

**Output:** The buyer gains about 19.7 million in liquidity. This is a one-time release of working capital that persists as long as the extended terms and program continue.

#### Bridge to Dynamic Discounting: The Cost of Early-Payment Discounts

Many buyers offer terms like **"2/10 net 30"** (2% discount if paid within 10 days, otherwise due in 30). The implied annualized cost to the buyer of *not* taking the discount is:

$$r_{implied} = \frac{d}{1-d} \times \frac{365}{N - t_d}$$

For $d = 0.02$, $N = 30$, $t_d = 10$:

$$r_{implied} = \frac{0.02}{0.98} \times \frac{365}{20} \approx 0.372 \; (37.2\%)$$

This shows why a 2% discount is expensive financing from the supplier's side, and why reverse factoring at roughly 6% is attractive by comparison.

**Key Points**

- The supplier benefits when $r_{eff}$ is below its alternative cost of funds.
- The buyer benefits from extended DPO. It usually pays no explicit fee, though a program may include platform fees.
- [Inference] The pricing split between buyer and supplier is often a negotiated commercial outcome, and it varies widely by program.

---

### Reverse Factoring vs Adjacent Instruments

| Dimension | Reverse factoring | Classic factoring | Dynamic discounting |
| --- | --- | --- | --- |
| Sponsor | Buyer | Supplier | Buyer |
| Funding | Third party | Third party | Buyer's cash |
| Pricing driver | Buyer credit | Buyer and supplier credit, invoice quality | Negotiated sliding scale |
| Invoice pre-approval | Required | Not required (may be verified after the fact) | Required |
| Buyer balance-sheet effect | Possibly debt-like (see accounting section) | None | None (cash is used) |
| Typical scale constraint | Funder credit limit on the buyer | Factor's appetite per seller | Buyer's cash availability |
| Supplier recourse | Typically non-recourse (contract-dependent) | Recourse or non-recourse | Not applicable |

---

### Tiered Supply Chains and Multi-Tier Extension

#### The Tier Problem

Supply chains are layered:

- **Tier-1** supplies the OEM or retailer directly.
- **Tier-2** supplies Tier-1.
- **Tier-3** and below supply Tier-2, and so on.

Reverse factoring works best for Tier-1 because the invoice is owed by the anchor buyer. A Tier-2 invoice is owed by Tier-1, a weaker credit, so a standard program cannot give Tier-2 the anchor's credit pricing. Yet deeper tiers are often the smallest, most financially fragile companies.

#### Approaches to Multi-Tier Financing

| Approach | Mechanism | Trade-off |
| --- | --- | --- |
| **Tier-1 invoice as proxy** | Tier-2 sells to Tier-1, and Tier-1 offers the Tier-2 invoice into a program priced on Tier-1's credit. | Better than none, but the rate is higher than the anchor's. |
| **Anchor-backed sub-tier program** | The anchor approves Tier-2 invoices directly (or guarantees them) via visibility into bills of materials or purchase orders. | Requires deep data integration and anchor willingness to take on exposure. |
| **Pooled receivables finance** | Tier-2 receivables are financed as a pool using factoring or securitization structures. | Cost reflects Tier-1 credit and pool performance. |
| **Pre-shipment / inventory finance** | Lend against purchase orders or goods in the supply chain. | Needs collateral control and monitoring. |
| **Cascading onboarding** | Tier-1 suppliers invite their own suppliers onto the platform. | Depends on platform tooling and funder appetite. |

[Unverified] Industry commentary often reports that program penetration drops sharply beyond Tier-1 and that onboarding rates among eligible suppliers are well below 100%. Exact figures vary by source and program.

**Key Points**

- Credit pricing follows the **obligor on the invoice**. Moving down a tier changes the obligor unless a guarantee or approval from the anchor is added.
- Visibility into sub-tier transactions is usually the binding constraint, not funding capacity.

---

### Legal and Contractual Architecture

Behavior and enforceability vary by jurisdiction and contract. The following describes common structures, not legal advice.

| Document | Purpose |
| --- | --- |
| **Master program agreement** | Sets program limits, eligibility criteria, pricing mechanics, and termination rights between the buyer, funder and platform. |
| **Supplier participation agreement** | Terms on which a supplier joins, including assignment of receivables and fee disclosure. |
| **Payment undertaking (IPU)** | The buyer's commitment to pay approved invoices at maturity, usually without set-off against the funder. |
| **Assignment / true sale terms** | Transfers the right to receive payment from the supplier to the funder. |
| **Credit insurance policy** (if used) | Covers the funder against buyer non-payment under policy conditions. |

Issues to resolve in contracts:

- **True sale vs secured loan.** If the transfer is recharacterized as a loan, the legal and accounting effects change.
- **Anti-assignment clauses.** Supply contracts may prohibit assignment of receivables. Some jurisdictions override these for trade receivables, others do not.
- **Dispute and set-off rules.** Any invoice dispute after approval should not undermine the funder's claim.
- **Notice and perfection.** Requirements (such as registration under local secured-transactions law) differ by country.
- **Termination mechanics.** Whether the funder can stop financing, and how outstanding approved invoices are treated, determines supplier risk.

---

### Accounting, Disclosure, and Regulatory Treatment

The central accounting question is whether the buyer's payable should remain **trade payables** or be reclassified as **borrowings (financial debt)** because of the program.

| Framework | Development |
| --- | --- |
| **IFRS** | The IFRS Interpretations Committee issued an agenda decision (December 2020) on how to present liabilities in reverse factoring arrangements. The IASB then amended **IAS 7** and **IFRS 7** (issued May 2023, effective for annual periods beginning on or after 1 January 2024) to require disclosures about *supplier finance arrangements*. |
| **US GAAP** | **ASU 2022-04** requires buyers in supplier finance programs to disclose key terms and obligations, with a roll-forward of obligations added in later periods. |

Factors that influence whether a payable looks like debt (entity-specific judgment; consult accounting standards and auditors):

- Whether payment terms have been extended well beyond normal terms in the industry.
- Whether the buyer receives a financing benefit (for example, a fee or interest-like term).
- Whether the buyer provides security or guarantees beyond the original obligation.
- Whether the legal nature of the liability has been substantially modified.

[Unverified] Credit rating agencies may adjust reported leverage when they judge program liabilities to be debt-like. Specific policies differ by agency and over time, so confirm current methodology directly.

**Key Points**

- Disclosure requirements aim to reveal the *existence and scale* of supplier finance exposure to investors and lenders.
- Supplier-side derecognition (removing the receivable from the balance sheet) depends on transfer-of-risk-and-rewards criteria and varies by case.
- Funders' regulatory capital treatment depends on the jurisdiction, the structure, and whether the exposure is to the buyer or the supplier.

---

### Risk Analysis

| Risk | Description | Typical mitigation |
| --- | --- | --- |
| **Buyer credit risk** | If the anchor buyer deteriorates or fails, approved invoices may go unpaid. | Credit limits, insurance, monitoring, diversification across anchors. |
| **Funder withdrawal (liquidity risk)** | If funders reduce limits or exit, suppliers lose access to early payment while the buyer's terms remain extended. | Multiple funders, committed facilities, contingency plans. |
| **Concentration risk** | Large exposure to one buyer or sector. | Exposure caps, portfolio limits. |
| **Hidden leverage / disclosure risk** | Obligations not visible to investors or lenders. | Disclosure compliance, transparent reporting. |
| **Fraud** | Fictitious or duplicated invoices financed by more than one funder. | Buyer approval workflow, unique invoice identifiers, registry checks. |
| **Operational risk** | Data errors between ERP and platform, mismatched payment dates. | Reconciliation controls, automated validation. |
| **Legal recharacterization** | Courts or auditors treating the arrangement differently from its documented form. | Careful drafting, counsel review in each jurisdiction. |
| **Supplier dependence** | Suppliers adapt their cash flow to early payment, and a program shutdown creates stress. | Gradual onboarding, termination notice periods. |

#### Case Studies

Details below are based on public reporting and may differ across sources.

- **Carillion (UK, liquidated January 2018).** Its use of supplier finance became a focus of regulatory and parliamentary scrutiny and fed into the disclosure reforms described above.
- **Greensill Capital (insolvency, 2021).** The failure highlighted reliance on credit insurance coverage and concentration in some receivables pools, and drew attention to the risk that funding for supply chain finance programs can be withdrawn.

---

### Technical Architecture and Data Flow

#### Components

| Layer | Component | Function |
| --- | --- | --- |
| Source systems | Buyer ERP (AP module) | Invoice data, goods receipt, payment schedule |
| Integration | API or file interface (e.g., CSV, XML, EDI) | Transmit invoices and approval status |
| Core platform | Invoice engine, approval workflow, pricing engine, funder allocation | Run the program lifecycle |
| Funding | Funder systems | Credit limit checks, payment execution |
| Payments | Banking rails | Pay supplier early, collect from buyer at maturity |
| Controls | Reconciliation, audit log, KYC/AML, reporting | Compliance and risk oversight |

#### Invoice Lifecycle State Machine

```mermaid
stateDiagram-v2
    [*] --> Submitted
    Submitted --> Validated: Data checks pass
    Submitted --> Rejected: Data checks fail
    Validated --> Approved: Buyer approves with payment undertaking
    Validated --> Disputed: Buyer raises dispute
    Disputed --> Approved: Dispute resolved
    Disputed --> Rejected: Invoice cancelled
    Approved --> EarlyPaymentRequested: Supplier elects early payment
    Approved --> Settled: Buyer pays at maturity without financing
    EarlyPaymentRequested --> Funded: Funder pays supplier
    Funded --> Settled: Buyer pays funder at maturity
    Rejected --> [*]
    Settled --> [*]
```

#### Pricing Engine Example

**Example**

```python
from dataclasses import dataclass
from datetime import date
from decimal import Decimal, ROUND_HALF_UP

CENT = Decimal("0.01")


@dataclass(frozen=True)
class ApprovedInvoice:
    invoice_id: str
    face_amount: Decimal
    due_date: date
    buyer_approved: bool


def quote_early_payment(
    inv: ApprovedInvoice,
    request_date: date,
    annual_rate: Decimal,
    day_basis: int = 360,
    flat_fee: Decimal = Decimal("0"),
) -> dict:
    """Return an early-payment quote for a buyer-approved invoice."""
    if not inv.buyer_approved:
        raise ValueError("Invoice not approved by buyer; ineligible for funding")

    tenor_days = (inv.due_date - request_date).days
    if tenor_days <= 0:
        raise ValueError("Invoice is already due; no financing tenor remains")

    discount = (
        inv.face_amount * annual_rate * Decimal(tenor_days) / Decimal(day_basis)
    ).quantize(CENT, ROUND_HALF_UP)

    proceeds = inv.face_amount - discount - flat_fee
    effective_rate = (
        (discount + flat_fee) / proceeds * Decimal(day_basis) / Decimal(tenor_days)
    )

    return {
        "invoice_id": inv.invoice_id,
        "tenor_days": tenor_days,
        "discount": discount,
        "net_proceeds": proceeds,
        "effective_annual_rate": effective_rate.quantize(Decimal("0.0001")),
    }


invoice = ApprovedInvoice(
    invoice_id="INV-1001",
    face_amount=Decimal("1000000.00"),
    due_date=date(2026, 4, 1),       # issued 2026-01-01 with 90-day terms
    buyer_approved=True,
)

print(quote_early_payment(invoice, date(2026, 1, 11), Decimal("0.06")))
```

**Output**



```
{'invoice_id': 'INV-1001', 'tenor_days': 80, 'discount': Decimal('13333.33'),
 'net_proceeds': Decimal('986666.67'), 'effective_annual_rate': Decimal('0.0608')}
```

This is illustrative. Production systems must also handle holiday calendars and business-day conventions, tiered fee schedules, multi-currency conversion, partial payments, credit notes, and funder-specific eligibility rules. Behavior of real platforms varies by vendor and configuration.

---

### Implementation Roadmap

1. **Feasibility.** Confirm that the buyer's credit profile and spend base justify a program, and quantify target DPO extension and supplier population.
2. **Accounting and legal review.** Assess disclosure, classification, covenant, and rating implications before launch.
3. **Funder selection.** Decide on a single bank, multiple banks, or a marketplace of funders, and secure committed credit limits.
4. **Platform and integration.** Connect the buyer's ERP to the platform and define the invoice approval workflow and SLAs.
5. **Policy design.** Set eligibility rules, pricing methodology, fee allocation, and dispute handling.
6. **Supplier segmentation and onboarding.** Prioritize suppliers by spend and by financing need, and provide KYC support and clear communication.
7. **Operate and monitor.** Track KPIs, reconcile daily, and review funder limits and concentration.
8. **Expand.** Move toward sub-tier suppliers or additional geographies once Tier-1 operations are stable.

#### Key Performance Indicators

| KPI | Meaning |
| --- | --- |
| **Onboarding rate** | Share of targeted suppliers enrolled |
| **Utilization rate** | Share of approved invoices actually financed |
| **Weighted average discount rate** | Average pricing across financed invoices |
| **Average days accelerated** | How much earlier suppliers are paid vs terms |
| **DPO change** | Buyer's payment-term extension |
| **Funder concentration** | Share of funding from each funder |
| **Dispute rate** | Share of invoices disputed or rejected |
| **Approval turnaround time** | Days from invoice receipt to buyer approval |

---

### Best Practices and Common Pitfalls

**Best practices**

- Treat the program as a **supplier benefit first**, since extending terms without offering financing simply shifts burden to suppliers.
- Approve invoices **quickly**. Slow approvals erode the value of early payment.
- Use **multiple funders** to reduce withdrawal risk.
- Disclose the program transparently to auditors, lenders, and rating agencies, in line with current disclosure standards.
- Keep early payment **optional** and avoid coercive onboarding.

**Common pitfalls**

- Extending DPO aggressively and then relying on the program to keep suppliers solvent, which creates dependency risk.
- Underestimating the data-integration effort between ERP and platform.
- Overlooking anti-assignment clauses in legacy supply contracts.
- Ignoring sub-tier suppliers, who often have the greatest financing need.
- Treating the financing rate as fixed. It moves with reference rates and the buyer's credit.

---

### Checkpoint

Verify understanding before advancing. Answers follow.

1. **Why is the financing rate in reverse factoring tied to the buyer's credit rather than the supplier's?**

   *Answer:* The funder is paid by the buyer at maturity, so the buyer's default risk is what the funder prices.
2. **An invoice for 500,000 is due in 60 days. The supplier requests payment 15 days after issue at a 5% annual rate (basis 360). What is the discount?**

   *Answer:* $t = 45$. $D = 500{,}000 \times 0.05 \times \frac{45}{360} = 3{,}125$.
3. **A buyer spends 365 million annually through a program and extends terms by 20 days. How much working capital is released?**

   *Answer:* $\frac{365{,}000{,}000}{365} \times 20 = 20{,}000{,}000$.
4. **Why is Tier-2 financing harder than Tier-1?**

   *Answer:* The Tier-2 invoice's obligor is Tier-1, not the anchor, so pricing reflects a weaker credit unless the anchor approves or guarantees it.
5. **If you struggled with question 2, which prerequisite should you revisit?**

   *Answer:* Time value of money and day-count conventions.

---

**Conclusion**

Reverse factoring converts a buyer-approved invoice into early cash for the supplier at a price anchored to the buyer's credit. Done well, it lets buyers hold longer payment terms and lets suppliers fund themselves cheaply. Its limits are equally structural. Pricing follows the obligor, so benefits thin out in lower tiers, funding can be withdrawn, and accounting and disclosure scrutiny has increased. Sound programs combine clear legal documentation, diversified funding, fast invoice approval, transparent reporting, and optional supplier participation.

**Related Topics**

- Dynamic discounting models and treasury-funded early payment
- Factoring, forfaiting, and receivables securitization
- Inventory finance and purchase-order finance
- Trade credit insurance and credit risk transfer
- Multi-tier supply chain visibility and data integration
- Working capital optimization (CCC management)
- Supplier finance disclosure standards (IAS 7 / IFRS 7 amendments, ASU 2022-04)
- ESG-linked (sustainability-linked) supply chain finance
- Digital trade finance platforms and e-invoicing standards
- Supplier risk monitoring and financial distress early warning