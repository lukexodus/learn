## Reverse Factoring and Approved Payables Finance


### Overview

Reverse Factoring and Approved Payables Finance is a supply chain finance mechanism that resolves the working capital tension described in Payment Terms and Working Capital Impact and Cash to Cash Cycle Across Network Tiers: it allows a buyer to maintain extended payment terms for its own cash conversion benefit while giving its suppliers access to early payment at a financing cost typically well below what those suppliers could independently obtain — converting what would otherwise be a zero-sum negotiation over payment timing into an arrangement where the buyer's own strong credit standing is used to unlock cheaper financing for its entire supply base.

### The Core Mechanism

**Structure**

Reverse factoring (also called Supply Chain Finance, Approved Payables Finance, or Payables Finance, terminology varying by provider and market) inverts the traditional factoring relationship. In ordinary invoice factoring, an individual supplier sells its own receivables to a financial institution at its own credit risk and discount rate. In reverse factoring, the *buyer* establishes and sponsors the program, and the financial institution prices the early-payment discount based on the *buyer's* credit rating — since the underlying obligation being financed is the buyer's approved payable, not the supplier's general creditworthiness.

**Step-by-Step Flow**

```mermaid
flowchart TD
    A["Supplier delivers goods,
issues invoice to Buyer"] --> B["Buyer approves invoice
(confirms goods/services
received and accepted)"]
    B --> C["Approved invoice uploaded
to Supply Chain Finance platform"]
    C --> D{"Supplier chooses:
wait for standard
terms, or accelerate?"}
    D -->|"Accelerate"| E["Financial institution pays
Supplier early, at a discount
reflecting Buyer's credit rating"]
    D -->|"Wait"| F["Supplier receives full
invoice value at
original due date"]
    E --> G["Buyer pays Financial
Institution the full invoice
amount at original due date
(e.g., Net 90)"]
```

**Why the Discount Rate Is Lower**

The financial institution's risk in a reverse factoring transaction is tied to the buyer's payment obligation on an *already-approved* invoice — meaning the goods have been delivered and accepted, removing performance risk from the equation — and the buyer is typically a larger, higher-credit-rated entity than the individual supplier. This combination (approved invoice plus strong buyer credit) allows the financial institution to offer a discount rate reflecting the buyer's cost of borrowing rather than the supplier's own, often materially higher, cost of borrowing — the central economic benefit that makes reverse factoring valuable to suppliers who would otherwise need to factor receivables or draw on more expensive working capital lines at their own credit rate.

### Distinguishing Reverse Factoring from Traditional Factoring

| Aspect | Traditional Factoring | Reverse Factoring |
| --- | --- | --- |
| Who initiates the program | Individual supplier | Buyer (on behalf of its supply base) |
| Credit risk priced against | Supplier's creditworthiness | Buyer's creditworthiness |
| Invoice status financed | Any receivable, often unconfirmed | Only buyer-approved invoices |
| Typical discount rate | Higher (reflects supplier risk) | Lower (reflects buyer's stronger credit) |
| Supplier participation | Supplier's own unilateral decision | Buyer must sponsor/enable the program; supplier opts in per invoice |

### Benefits to Each Party

**Supplier Benefits**

- **Lower-cost working capital access**: early payment at a discount rate typically well below the supplier's own borrowing cost, directly addressing the working capital strain that extended payment terms would otherwise impose.
- **Optional, invoice-by-invoice flexibility**: suppliers typically choose whether to accelerate payment on a given invoice or wait for standard terms, allowing them to manage their own cash needs selectively rather than being forced into a blanket financing arrangement.
- **Improved cash flow predictability**: converts an uncertain, potentially variable payment timeline into a reliable, on-demand early-payment option.
- **Reduced dependence on the supplier's own credit facilities**: preserves the supplier's own borrowing capacity and covenant headroom for other purposes, since the reverse factoring facility operates independently of the supplier's own balance sheet financing.

**Buyer Benefits**

- **Maintains extended DPO**: the buyer continues paying the financial institution on its originally negotiated terms (e.g., Net 90), preserving its own cash conversion cycle benefit even though the supplier is paid early.
- **Strengthens supply base financial resilience**: addressing the Business Continuity risk that aggressive payment terms can otherwise create, since suppliers with better access to affordable working capital are structurally less likely to experience the kind of financial distress that threatens supply continuity.
- **Potential for further payment term extension**: some buyers use the existence of a reverse factoring program as the basis for negotiating even longer standard payment terms with suppliers, since suppliers who have access to the accelerated-payment option are generally more willing to accept extended nominal terms.
- **Relationship and reputational benefit**: offering a genuinely valuable financing tool to suppliers, particularly smaller ones with limited financing access, can offset some of the reputational and regulatory scrutiny extended-payment-term practices otherwise attract.

### Accounting and Disclosure Considerations

**Key Points**

- Reverse factoring programs have drawn significant accounting scrutiny in several jurisdictions over whether the buyer's obligation to the financial institution should be classified as ordinary trade payables or as debt — the distinction matters because reclassifying reverse-factored payables as debt can materially affect a buyer's reported leverage ratios and financial covenants, and this reclassification question has been the subject of specific accounting standard-setter guidance (including IFRS interpretations addressing the appropriate balance sheet presentation and disclosure of these programs).
- [Inference] The specific accounting treatment and required disclosure depend on the precise contractual structure of the program (whether the buyer's payment obligation terms and character genuinely changed as a result of the program) and the applicable accounting framework, making this an area where finance and accounting expertise should be directly involved in structuring any reverse factoring program rather than treating it purely as a procurement or treasury initiative.
- Credit rating agencies have in some cases applied additional scrutiny to companies with large reverse factoring programs specifically because of the potential for these programs to obscure a company's true underlying leverage if not adequately disclosed, adding a reputational and capital-markets dimension to the structuring decision beyond its direct working-capital purpose.

### Application Across Tiers

**Key Points**

- Reverse factoring programs are typically sponsored at the tier with the strongest credit standing (most often the OEM, though a strong Tier 1 can sponsor a program for its own Tier 2 suppliers), meaning the benefit cascades most naturally downward through the network rather than upward — a Tier 2 supplier generally cannot sponsor a reverse factoring program benefiting its Tier 1 customer, since the mechanism depends on the sponsoring party's credit strength being genuinely superior to that of the suppliers it intends to benefit.
- Multi-tier reverse factoring extension (a program sponsored by the OEM but made available to Tier 2 or Tier 3 suppliers, not just direct Tier 1 relationships) is technically possible but operationally more complex, since it requires the OEM to have visibility into, and often a direct invoicing/approval relationship with, tiers it does not directly contract with — connecting to the broader multi-tier visibility challenge discussed under Business Continuity and Audit Rights Clauses and Cash to Cash Cycle Across Network Tiers.
- Where a Tier 1 organization is itself financially strained by extended OEM payment terms (see the concentration effect discussed in Cash to Cash Cycle Across Network Tiers), the Tier 1 benefiting from an OEM-sponsored reverse factoring program can directly address its own working capital squeeze, potentially without needing to separately negotiate improved terms with its own Tier 2 suppliers — illustrating how a single well-structured program at one tier boundary can relieve pressure that would otherwise concentrate at the structurally weakest point in the network.

### Common Failure Modes

- **Program adoption low due to unfavorable discount pricing or platform friction**: a reverse factoring program nominally available to suppliers but priced or administratively burdensome enough that few suppliers actually use it, providing little genuine working capital relief despite existing on paper.
- **Reclassification risk not properly assessed before program launch**: a buyer establishing a large reverse factoring program without adequately analyzing whether the arrangement's specific terms risk debt reclassification, only discovering the accounting and disclosure consequence after the program is already in wide use.
- **Program used to justify further payment term extension without corresponding supplier benefit verification**: a buyer extending nominal payment terms on the assumption that the reverse factoring program adequately compensates suppliers, without confirming actual supplier participation rates and discount economics genuinely offset the extended terms' burden.
- **Limited to Tier 1 despite genuine financial strain existing further upstream**: a program structured only for direct suppliers, missing the tier where cash-to-cash pressure may actually concentrate most severely, per the network-level analysis in the related topic.

### Related Topics

- Payment Terms and Working Capital Impact
- Cash to Cash Cycle Across Network Tiers
- Business Continuity and Audit Rights Clauses
- Total Cost of Ownership and Landed Cost
- Dynamic discounting and buyer-funded early payment programs
- IFRS/accounting standard-setter guidance on supplier finance arrangement disclosure