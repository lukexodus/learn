## Cash and Bank Management


### Overview

Cash and Bank Management is the treasury-adjacent module responsible for tracking an organization's bank accounts, processing incoming and outgoing payments, reconciling bank statements against the general ledger, and forecasting liquidity. It sits downstream of both Accounts Payable (outgoing vendor payments) and Accounts Receivable (incoming customer payments), consolidating the cash effects of the procure-to-pay and order-to-cash cycles that MRP-driven activity ultimately triggers. While MRP itself operates entirely in units and dates rather than currency and liquidity, the cash flow timing that Cash Management forecasts is directly shaped by the volume and timing of MRP-generated purchase orders (future cash outflows) and MRP-fulfilled sales orders (future cash inflows).

### Bank Account Structure and House Banks

```mermaid
flowchart TD
    A[Company Code] --> B[House Bank 1]
    A --> C[House Bank 2]
    B --> D[Bank Account:<br/>Operating Account]
    B --> E[Bank Account:<br/>Payroll Account]
    C --> F[Bank Account:<br/>Foreign Currency Account]
    D --> G[GL Account:<br/>Cash at Bank]
    E --> H[GL Account:<br/>Payroll Clearing]
```

| Element | Definition | Purpose |
| --- | --- | --- |
| House Bank | A representation of a physical bank relationship the company maintains | Groups one or more bank accounts under a single bank identifier for payment processing |
| Bank Account (Account ID) | A specific account at a house bank | Linked to a GL account for real-time balance reflection |
| Bank Account Master Data | IBAN/routing details, currency, account purpose | Required for both outgoing payment file generation and incoming payment matching |

**Key Points**

- Each house bank account is linked to a specific GL cash account, meaning every payment run (AP outgoing) or incoming payment (AR) posts directly to the GL in real time, keeping the book cash balance synchronized with treasury's operational view.
- Multi-currency operations (introduced in the enterprise structure discussion) often require dedicated foreign-currency bank accounts per house bank, since holding and disbursing funds in a vendor's or customer's native currency can reduce foreign exchange conversion costs on high-volume MRP-driven international procurement.

### Bank Statement Processing and Reconciliation

```mermaid
flowchart LR
    A[Electronic Bank Statement<br/>Received - MT940/BAI2/CAMT] --> B[Automatic Matching Algorithm]
    B --> C{Match Found?}
    C -->|Yes - AP Payment| D[Clear Vendor Open Item]
    C -->|Yes - AR Receipt| E[Clear Customer Open Item]
    C -->|No Match| F[Manual Posting /<br/>Suspense Account]
    D --> G[Bank GL Account<br/>Reconciled]
    E --> G
    F --> G
```

| Statement Format | Description |
| --- | --- |
| MT940 | SWIFT standard format for end-of-day bank statement data, widely used internationally |
| BAI2 | Common North American bank statement format |
| CAMT.053/054 | ISO 20022 XML-based statement formats, increasingly the global standard replacing older proprietary formats |

**Key Points**

- Automatic bank statement reconciliation matches incoming payments to open AR items (often using remittance reference numbers) and outgoing payments to the AP payment runs that generated them, minimizing manual cash application effort for the high transaction volumes typical in organizations with active MRP-driven procurement and fulfillment cycles.
- Unmatched items (a common occurrence when a customer pays without referencing an invoice number, or a vendor payment fails) require manual investigation — a process that, while purely financial, can create urgency when an unresolved vendor payment discrepancy risks a supply disruption for an MRP-critical material.
- The Goods Receipt/Invoice Receipt (GR/IR) clearing account discussed in Accounts Payable is a distinct reconciliation concern from bank statement reconciliation: GR/IR reconciles logistics receipt against invoice, while bank reconciliation reconciles the AP-posted payment against the bank's confirmation that funds actually left the account.

### Cash Position and Liquidity Forecasting

Cash management's forward-looking function — **liquidity forecasting** — aggregates expected future cash inflows and outflows from multiple sources, several of which trace directly back to MRP-driven activity.

```mermaid
flowchart TD
    A[Liquidity Forecast] --> B[Cash Inflows]
    A --> C[Cash Outflows]
    B --> D[Open AR Items:<br/>Expected Customer Payments]
    B --> E[Forecasted Sales:<br/>Not Yet Invoiced]
    C --> F[Open AP Items:<br/>Scheduled Vendor Payments]
    C --> G[Open Purchase Orders:<br/>MRP-Generated, Not Yet Invoiced]
    C --> H[Payroll and<br/>Fixed Obligations]
    D & E --> I[Net Cash Position<br/>by Period]
    F & G & H --> I
```

$$NetCashPosition_t = \sum_{i} Inflow_{i,t} - \sum_{j} Outflow_{j,t}$$

| Forecast Input | Source | Relevance to MRP |
| --- | --- | --- |
| Open Purchase Orders (Not Yet Invoiced) | Materials Management, originating from MRP-generated requisitions | A direct, quantifiable future cash outflow visible in the system as soon as MRP converts a requirement into a purchase order |
| Open Sales Orders (Not Yet Delivered/Billed) | Sales & Distribution, consuming MRP-planned fulfillment | A forward cash inflow estimate contingent on MRP successfully meeting the delivery date |
| Payment Terms Distribution | Vendor and Customer Masters | Determines the timing spread of forecasted cash flows, not just their total value |

**Key Points**

- The value of open, not-yet-invoiced purchase orders — a figure directly generated by MRP's procurement proposals as they convert through the purchasing process — is one of the most significant and readily available inputs to a manufacturing company's near-term cash outflow forecast, making MRP's planning horizon and lot-sizing decisions an indirect but material driver of treasury's liquidity planning accuracy.
- A sudden shift in MRP-driven procurement volume (e.g., a large safety stock build-up ahead of an anticipated demand surge, or an aggressive lot-sizing consolidation) can materially move the near-term cash outflow forecast, meaning treasury and supply chain planning benefit from coordinated visibility into significant planning parameter changes, even though no automated system linkage typically triggers this communication.
- Liquidity forecasts that rely heavily on sales order fulfillment dates inherit any date risk already present in MRP's own scheduling — if MRP is chronically unable to meet promised delivery dates due to capacity or material constraints, the cash inflow forecast built on those delivery dates will be similarly unreliable.

### Payment File Generation and Outbound Payment Processing

```mermaid
flowchart LR
    A[AP Payment Proposal Run] --> B[Payment Medium<br/>Workbench/Format]
    B --> C[Payment File Generated:<br/>e.g., SEPA, ACH, Wire Format]
    C --> D[Transmitted to<br/>House Bank]
    D --> E[Bank Executes Payment]
    E --> F[Bank Statement Confirms<br/>Debit to Company Account]
```

| Payment Format | Region/Use Case |
| --- | --- |
| SEPA Credit Transfer | Eurozone standardized electronic payments |
| ACH (Automated Clearing House) | United States domestic electronic payments |
| SWIFT/Wire Transfer | International, particularly cross-border and high-value payments |
| Positive Pay File | Check-based payments, transmitted to the bank to prevent check fraud by pre-authorizing specific check numbers/amounts |

**Key Points**

- Payment file format compliance is a country-specific localization concern (paralleling the localization chapter discussion) — a payment run for vendors in different countries may need to generate multiple distinct payment files formatted according to each destination bank's requirements.
- Payment file generation operates on the population of AP open items due for payment regardless of whether those items originated from MRP-driven procurement or non-MRP spend (services, capital assets, overhead), meaning treasury's payment processing itself does not distinguish the underlying source of the payable.

### Cash Pooling and Intercompany Cash Management

For organizations with multiple company codes (as discussed in the multi-company enterprise structure topic), cash management often extends into **cash pooling** — consolidating cash balances across subsidiary bank accounts into a central treasury account to optimize interest income and reduce external borrowing.

```mermaid
flowchart TD
    A[Subsidiary Bank Account 1<br/>Company Code 2000] --> D[Zero-Balancing<br/>Cash Pool]
    B[Subsidiary Bank Account 2<br/>Company Code 3000] --> D
    C[Subsidiary Bank Account 3<br/>Company Code 4000] --> D
    D --> E[Central Treasury Account]
    E --> F[Intercompany Loan<br/>Postings]
```

**Key Points**

- Cash pooling is a treasury optimization technique entirely independent of MRP's operational planning, but it means that a subsidiary's ability to fund its own MRP-driven procurement (particularly for a subsidiary that is a net cash consumer due to high inventory investment) may depend on centralized treasury allocation decisions rather than that subsidiary's own local cash generation.
- Intercompany loan postings arising from cash pooling are distinct from the intercompany trading transactions (stock transport orders, transfer pricing) discussed in the intercompany processes topic — one concerns the movement of cash for liquidity purposes, the other concerns the movement of goods for supply chain purposes, though both occur between the same set of legal entities.

### Integrated Example

**Example**

A manufacturing company's treasury team runs a weekly liquidity forecast covering the next 13 weeks.

1. The forecast's largest single outflow category is open purchase orders not yet invoiced, valued at $2.3 million, almost entirely originating from MRP-generated purchase requisitions across three plants that have been converted to purchase orders but not yet received or invoiced.
2. A planning review reveals that Plant 2's MRP run recently increased safety stock targets for a key raw material ahead of an anticipated seasonal demand increase, adding approximately $400,000 to the near-term procurement outflow forecast — information the planning team shares proactively with treasury rather than treasury discovering it only as purchase orders appear in the system.
3. On the inflow side, $1.8 million in open sales orders are scheduled for delivery within the forecast window, contingent on MRP successfully meeting production and procurement lead times; treasury applies a modest probability discount to this figure based on the plants' historical on-time delivery performance.
4. Bank statement reconciliation for the current week clears 94% of expected AP payments and AR receipts automatically via reference matching; the remaining 6% requires manual investigation, including one vendor payment that failed due to an outdated bank account number in the vendor master, temporarily delaying settlement for an invoice tied to an MRP-critical raw material shipment.
5. Treasury flags the failed payment for expedited manual resolution given the supply-chain sensitivity, illustrating the practical, informal coordination that often occurs between cash management and procurement/planning functions even without a formal system-level linkage.

### Cross-Structure Integration Summary

| Cash/Bank Element | Owning Process | MRP-Related Interaction |
| --- | --- | --- |
| Bank Statement Reconciliation | Cash Management | Clears AP/AR open items generated by MRP-driven procurement and fulfillment; distinct from GR/IR clearing |
| Liquidity Forecast | Treasury / Cash Management | Directly consumes the value of open, MRP-generated purchase orders and MRP-fulfilled sales orders as forecast inputs |
| Payment File Generation | Cash Management (via AP) | Executes payments for MRP-driven procurement invoices alongside all other AP spend, without distinguishing source |
| Cash Pooling | Corporate Treasury | Indirect — centralized liquidity allocation can affect a subsidiary's practical ability to fund local MRP-driven procurement |

[Inference] The specific terminology (house bank, electronic bank statement formats, payment medium workbench, cash pooling/zero-balancing) follows conventions common to SAP ERP/S4HANA Cash and Bank Management as a widely referenced implementation pattern; other platforms (Oracle Cash Management, Microsoft Dynamics 365 Cash and Bank Management, dedicated treasury management systems like Kyriba) implement functionally equivalent capabilities under different terminology, while the underlying principle that operational procurement and fulfillment activity is a primary driver of near-term liquidity forecasting is a general characteristic of manufacturing-sector treasury management.

### Next Steps

- **Related Topics**:
  - Electronic Bank Statement Formats and Automatic Reconciliation Rules
  - Liquidity Forecasting Models and Cash Flow Categorization
  - Payment Medium Formats and Cross-Border Payment Compliance
  - Cash Pooling Structures and Intercompany Loan Accounting
  - Treasury and Supply Chain Planning Coordination Practices
  - Foreign Currency Bank Accounts and Exposure Management