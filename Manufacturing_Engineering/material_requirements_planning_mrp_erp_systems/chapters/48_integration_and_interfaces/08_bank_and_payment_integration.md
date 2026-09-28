## Bank and Payment Integration


### Overview

Bank and payment integration connects MRP/ERP financial modules directly to banking infrastructure and payment networks, automating cash management, payment execution, and reconciliation. This integration is critical for accounts payable (vendor payments), accounts receivable (customer collections), treasury operations (cash positioning), and financial reporting accuracy.

### Integration Landscape Overview

```mermaid
flowchart TB
    ERP[MRP/ERP Core<br/>Financial Modules] -->|Payment Instructions| BANK[Bank Systems /<br/>Payment Gateway]
    BANK -->|Bank Statements,<br/>Confirmations| ERP
    ERP -->|Invoice Data| PAY[Payment Processors<br/>Stripe, PayPal, Adyen]
    PAY -->|Transaction Confirmations| ERP
    ERP -->|Payment Files| SWIFT[SWIFT / ACH / SEPA<br/>Payment Networks]
    SWIFT --> BANK
```

### Core Integration Categories

**Key Points**

- **Outbound payment processing**: ERP generates payment instructions (vendor payments, payroll, tax remittances) transmitted to banks for execution
- **Inbound bank statement reconciliation**: banks transmit statement/transaction data back to ERP for automated matching against open receivables and cash application
- **Customer payment processing**: integration with payment gateways for card, ACH, or digital wallet transactions on customer-facing invoices
- **Treasury/cash positioning**: real-time or near-real-time balance visibility across multiple bank accounts to support cash forecasting and working capital decisions

### Outbound Payment Processing

#### Payment File Formats and Standards

- **ISO 20022**: increasingly the global standard for structured financial messaging, used for payment initiation (`pain.001`), payment status reports (`pain.002`), and bank statements (`camt.053`); many major payment networks (SEPA, and increasingly SWIFT and domestic RTP systems) have migrated to or are migrating toward ISO 20022 [Unverified: exact regional migration timelines vary by country and network and should be confirmed against current regulatory guidance]
- **NACHA/ACH**: the standard format for U.S. Automated Clearing House transactions, used for domestic vendor payments, payroll, and direct debits
- **SWIFT MT/MX messages**: used for international wire transfers; MT103 (customer credit transfer) is common for cross-border vendor payments, with MX (ISO 20022-based) messages progressively replacing legacy MT formats
- **SEPA Credit Transfer/Direct Debit**: standard formats for Euro-denominated payments within the Single Euro Payments Area
- **Positive Pay files**: fraud prevention files sent to banks listing authorized check payments (check number, amount, payee) so the bank can flag discrepancies at presentment

#### Typical Outbound Payment Flow

```mermaid
flowchart LR
    A[ERP: AP Invoice<br/>Approved for Payment] --> B[Payment Run /<br/>Batch Process]
    B --> C[Payment File Generated<br/>ISO 20022 / NACHA / SWIFT]
    C -->|SFTP / API / Bank Portal| D[Bank / Payment Network]
    D -->|Execution Confirmation| E[ERP: Payment Status Updated]
    D -->|Payment Rejected| F[ERP: Exception Queue<br/>for Investigation]
```

#### Integration Patterns

- **Host-to-Host (H2H) connectivity**: direct, often SFTP-based file exchange between ERP/treasury systems and bank servers, frequently secured with PGP encryption; still widely used for high-volume, high-value corporate banking due to its maturity and reliability
- **Bank API integration**: increasingly available from major banks (JPMorgan, Citi, Bank of America, HSBC) offering REST APIs for payment initiation, real-time balance inquiry, and statement retrieval, reducing reliance on batch file transfer
- **Multi-bank connectivity via SWIFT**: corporates with multiple banking relationships often connect via SWIFT (through a service bureau or SWIFT Alliance) to achieve a single standardized channel to many banks rather than maintaining separate integrations per bank

### Inbound Bank Statement Reconciliation

#### Purpose and Data Exchanged

Banks transmit account activity (deposits, withdrawals, fees, interest) back to ERP treasury/cash management modules, enabling automated bank reconciliation rather than manual statement review.

**Key Points**

- **BAI2 format**: a widely used U.S. bank statement format (Bank Administration Institute) providing structured transaction-level detail for automated reconciliation
- **camt.053/camt.054**: ISO 20022 bank-to-customer statement and debit/credit notification formats, increasingly standard internationally
- **MT940**: SWIFT's legacy end-of-day statement message format, still common for international corporate banking
- Statement data feeds **automated cash application** (matching incoming payments to open AR invoices) and **bank reconciliation** (matching bank-reported transactions to ERP general ledger entries)

#### Typical Reconciliation Flow

```mermaid
flowchart LR
    A[Bank: Daily/Intraday<br/>Statement] -->|BAI2 / camt.053 / MT940| B[ERP: Statement Import]
    B --> C{Automated Matching<br/>Engine}
    C -->|Matched| D[GL Auto-Reconciled]
    C -->|Unmatched| E[Exception Queue<br/>for Manual Review]
    F[Customer Payment Received] --> B
    B --> G[Cash Application:<br/>Match to Open AR Invoice]
```

#### Integration Considerations

- **Matching tolerance rules**: automated cash application engines require configured tolerance thresholds (amount variance, partial payments, remittance advice matching) to achieve high straight-through-processing rates without excessive false matches
- **Intraday vs end-of-day statements**: treasury operations requiring real-time cash visibility need intraday balance/transaction reporting (camt.052 or equivalent), while standard reconciliation often relies on end-of-day statements (camt.053)

### Customer Payment Gateway Integration

#### Purpose and Data Exchanged

For organizations accepting card payments, ACH debits, or digital wallets directly (particularly relevant where e-commerce or customer self-service portals exist), ERP integrates with payment gateways/processors.

**Key Points**

- **ERP → Payment Gateway**: invoice/payment amount, customer payment method token (never raw card data, per PCI-DSS), transaction request
- **Payment Gateway → ERP**: transaction approval/decline, transaction ID, settlement confirmation, chargeback/dispute notifications
- Common processors: Stripe, Adyen, PayPal, Authorize.net — typically integrated via REST APIs with webhook callbacks for asynchronous status updates (e.g., settlement, refund, chargeback events)

#### PCI-DSS and Tokenization

- **Tokenization** is essential: ERP systems should never store raw payment card numbers (PAN); instead, the payment gateway returns a token representing the stored payment method, which ERP references for recurring or future transactions
- This architecture significantly reduces the ERP's PCI-DSS compliance scope, since cardholder data never traverses or resides in ERP infrastructure

```mermaid
flowchart LR
    A[Customer: Enters<br/>Card Details] --> B[Payment Gateway:<br/>Tokenizes Card]
    B -->|Token Only<br/>No Raw PAN| C[ERP: Stores Token,<br/>References for Billing]
    C -->|Charge Request<br/>+ Token| B
    B -->|Approval/Decline| C
    B -->|Settlement Confirmation<br/>Webhook| C
```

### Treasury and Cash Positioning

**Key Points**

- Multi-bank environments often require a **Treasury Management System (TMS)** — distinct from Transportation TMS — as an intermediary layer aggregating balance and transaction data across banks before feeding a consolidated cash position into ERP
- **Cash pooling** integrations (notional or physical pooling across subsidiary accounts) require careful coordination between ERP intercompany accounting and bank-side pooling arrangements
- Real-time or near-real-time balance visibility supports short-term cash forecasting, which in turn can inform working-capital-sensitive MRP decisions (e.g., deferring non-critical purchase order releases during cash-constrained periods)

### Security and Controls

**Key Points**

- **Segregation of duties**: payment file creation, approval, and release are typically enforced as distinct roles within ERP workflow controls to prevent fraud
- **Dual/multi-factor authorization**: high-value payment batches commonly require multiple approvers before transmission to the bank
- **Encryption in transit and at rest**: payment files and bank credentials require strong encryption (PGP for file-based transfer, TLS for API connections, secure credential vaulting rather than embedded credentials)
- **Positive pay and fraud monitoring**: outbound check/ACH positive pay integration helps banks detect and block fraudulent presentment against authorized payment records
- **Audit trail requirements**: all payment instructions, approvals, and bank confirmations should be retained with full audit trails to support both internal controls and external audit/regulatory requirements

### Comparative Summary

| Integration Type | Primary Direction | Common Formats | Typical Latency |
| --- | --- | --- | --- |
| Outbound vendor/payroll payments | ERP → Bank | ISO 20022 (pain.001), NACHA, SWIFT MT/MX | Batch (scheduled payment runs) |
| Bank statement reconciliation | Bank → ERP | BAI2, camt.053/054, MT940 | Batch (daily) or intraday |
| Customer payment processing | ERP ↔ Gateway | REST API + webhooks | Real-time |
| Treasury cash positioning | Bank → ERP/TMS | camt.052, bank APIs | Real-time / intraday |

### Common Pitfalls

- **Storing raw payment card data**: a severe PCI-DSS violation risk; tokenization via the payment gateway must be enforced architecturally, not just by policy
- **Inadequate exception handling for failed payments**: rejected or returned payments (e.g., ACH returns, wire recalls) require clear exception workflows back into ERP AP, not silent failure
- **Underestimating reconciliation matching complexity**: partial payments, short payments, and payments covering multiple invoices frequently defeat naive 1:1 matching logic, requiring more sophisticated remittance-advice-aware matching rules
- **Format assumptions across banking relationships**: different banks may support different file format versions or dialects even within the same nominal standard (e.g., BAI2 variants), requiring careful format validation during bank onboarding
- **Neglecting format migration timelines**: as networks migrate from legacy formats (SWIFT MT) to ISO 20022 MX equivalents, ERP integration layers require planned updates to avoid disruption when banks deprecate legacy formats [Unverified: specific deprecation dates vary by bank and network and should be verified against current bank/network communications]

**Related Topics**

- ISO 20022 Message Standards (pain, camt, pacs)
- PCI-DSS Compliance and Payment Tokenization
- Automated Cash Application and Remittance Matching
- Treasury Management System (TMS) Architecture
- SWIFT Connectivity Models (Alliance, Service Bureau)
- Segregation of Duties in Financial Controls
- Positive Pay and Payment Fraud Prevention