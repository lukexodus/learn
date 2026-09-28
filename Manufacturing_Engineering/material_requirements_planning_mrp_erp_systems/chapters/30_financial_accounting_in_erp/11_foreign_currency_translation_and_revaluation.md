## Foreign Currency Translation and Revaluation

### Overview

Foreign Currency Translation and Revaluation covers the ERP processes for converting transactions and balances denominated in foreign currencies into an entity's functional or reporting currency. This encompasses two distinct mechanics: **transaction-level revaluation** of open monetary items (AR, AP, bank balances) as exchange rates fluctuate between transaction date and settlement or period-end, and **financial statement translation** of an entire subsidiary's accounts from its functional currency into the group reporting currency. For MRP-integrated ERP systems, this directly affects the valuation of open purchase orders, foreign-currency vendor invoices, and intercompany inventory transfers priced in a currency other than the operating entity's functional currency.

### Core Concepts

#### Functional Currency vs. Transaction Currency vs. Reporting Currency

- **Functional Currency**: The currency of the primary economic environment in which an entity operates — determined by factors like the currency that mainly influences sales prices and labor/material costs, not simply the entity's country of incorporation.
- **Transaction Currency**: The currency in which a specific transaction (PO, invoice, payment) is denominated, which may differ from the entity's functional currency.
- **Reporting/Presentation Currency**: The currency used in the consolidated financial statements of the parent group, which may differ from any individual subsidiary's functional currency.

#### Monetary vs. Non-Monetary Items

This distinction determines which balances are subject to ongoing revaluation:

- **Monetary Items**: Cash, receivables, payables, loans — fixed or determinable amounts of currency to be received or paid. Revalued at each period-end using the closing/spot rate.
- **Non-Monetary Items**: Inventory, fixed assets, prepaid expenses — measured at historical cost. Generally NOT revalued for currency movement after initial recognition (remain at the rate in effect on the transaction date), unless carried at fair value.

$$\text{Revalue at period-end:} \quad Monetary\ Items \quad | \quad \text{Do NOT revalue:} \quad Non\text{-}Monetary\ Items\ (at\ cost)$$

### Transaction-Level Revaluation

#### Initial Recognition

A foreign-currency transaction is recorded at the spot rate on the transaction date:

$$Recorded\ Amount_{functional} = Foreign\ Currency\ Amount \times Spot\ Rate_{transaction\ date}$$

#### Period-End Revaluation of Open Items

Open monetary items still outstanding at period-end (unpaid invoices, unsettled receivables) are revalued to the closing rate, with the difference posted as an unrealized FX gain or loss:

$$Unrealized\ FX\ Gain/Loss = Foreign\ Currency\ Amount \times (Rate_{closing} - Rate_{original\ or\ prior\ revaluation})$$

This unrealized gain/loss flows through the **income statement** (unlike the CTA in financial statement translation, which flows to equity/OCI — see below).

#### Settlement/Realized Gain or Loss

When the item is actually settled (payment made/received), a realized gain or loss is calculated against the rate at settlement:

$$Realized\ FX\ Gain/Loss = Foreign\ Currency\ Amount \times (Rate_{settlement} - Rate_{last\ revaluation\ or\ original})$$

### Revaluation Process Flow

```mermaid
flowchart TD
    A[Foreign Currency Transaction Recorded at Spot Rate] --> B[Transaction Posted to Open Item Ledger - AR/AP]
    B --> C{Period-End Reached?}
    C -- Yes --> D[Identify All Open Monetary Items]
    D --> E[Retrieve Closing Rate per Currency Pair]
    E --> F[Calculate Unrealized Gain/Loss per Open Item]
    F --> G[Post Unrealized FX Gain/Loss to Income Statement]
    G --> H[Update Carrying Value of Open Item at Closing Rate]
    C -- No --> I[Item Remains Open]
    H --> J{Item Settled?}
    I --> J
    J -- Yes --> K[Calculate Realized Gain/Loss at Settlement Rate]
    K --> L[Reverse Prior Unrealized Adjustment]
    L --> M[Post Realized FX Gain/Loss to Income Statement]
    J -- No --> C
```

### Financial Statement Translation (Subsidiary to Group Currency)

This is a period-end process applied to an entire subsidiary's trial balance for consolidation purposes, distinct from transaction-level revaluation:

$$Balance\ Sheet\ Items \rightarrow Closing\ Rate$$



$$Income\ Statement\ Items \rightarrow Average\ Rate\ for\ Period$$



$$Equity\ Items \rightarrow Historical\ Rate\ at\ Transaction\ Date$$

The resulting imbalance from using different rates across the balance sheet is captured as the **Cumulative Translation Adjustment (CTA)**, posted directly to Other Comprehensive Income (equity) rather than the income statement:

$$CTA = Total\ Assets_{translated} - Total\ Liabilities_{translated} - Equity_{translated\ at\ historical\ rates} - Net\ Income_{translated\ at\ average\ rate}$$

This mechanism (the **Current Rate Method**) applies when the subsidiary's local currency is also its functional currency. If the subsidiary's functional currency differs from its local currency, the **Temporal Method** applies instead, with translation gains/losses flowing through the income statement rather than OCI.

### Worked Example — Transaction Revaluation

**Scenario**: A US-functional-currency entity issues a purchase order and receives an invoice from a European supplier for €50,000 on November 1, when the rate is 1 EUR = 1.08 USD. Fiscal period-end is November 30, rate = 1 EUR = 1.12 USD. Payment settles December 15, rate = 1 EUR = 1.10 USD.

**Step 1 — Initial recognition (Nov 1):**

$$€50{,}000 \times 1.08 = \$54{,}000\ \text{(recorded as AP)}$$

**Step 2 — Period-end revaluation (Nov 30):**

$$€50{,}000 \times 1.12 = \$56{,}000$$



$$Unrealized\ Loss = \$56{,}000 - \$54{,}000 = \$2{,}000\ (loss,\ since\ USD\ weakened\ against\ EUR,\ increasing\ the\ USD\ cost\ to\ settle)$$

**Step 3 — Settlement (Dec 15):**

$$€50{,}000 \times 1.10 = \$55{,}000$$



$$Realized\ Gain\ from\ Nov\ 30\ to\ Dec\ 15 = \$56{,}000 - \$55{,}000 = \$1{,}000\ (gain)$$

**Net effect over the life of the transaction**: $\$54,000$ original cost, $\$55,000$ actual cash paid → net $1,000 total FX loss, composed of a $2,000 unrealized loss reversed partially by a $1,000 realized gain in the following period — both correctly reflecting the exchange rate path over the transaction's life rather than only the final outcome.

### Worked Example — Financial Statement Translation

**Scenario**: A UK subsidiary (GBP functional currency) reports to a US parent (USD reporting currency).

- Net Income (GBP): £500,000, average rate for the year = 1.25 USD/GBP
- Closing net assets (GBP): £3,000,000, closing rate = 1.30 USD/GBP
- Opening equity (GBP): £2,500,000, historical rate = 1.20 USD/GBP

$$Net\ Income_{USD} = £500{,}000 \times 1.25 = \$625{,}000$$



$$Closing\ Net\ Assets_{USD} = £3{,}000{,}000 \times 1.30 = \$3{,}900{,}000$$



$$Opening\ Equity_{USD} = £2{,}500{,}000 \times 1.20 = \$3{,}000{,}000$$



$$CTA = \$3{,}900{,}000 - (\$3{,}000{,}000 + \$625{,}000) = \$275{,}000$$

This $275,000 CTA is posted to Other Comprehensive Income within consolidated equity, reflecting the pound's appreciation against the dollar over the period, and does not impact consolidated net income.

### Module Implementation by ERP System

- **SAP S/4HANA**: Foreign currency valuation via `FAGL_FC_VAL` (open item revaluation) and Group Reporting/Currency Translation for consolidation-level translation; exchange rate tables maintained in `OB08`/`TCURR`.
- **Oracle Fusion Cloud Financials**: Revaluation and Translation processes within General Ledger; supports multiple rate types (spot, average, historical, corporate/custom rates) per currency pair.
- **Microsoft Dynamics 365 Finance**: Currency revaluation process for open AR/AP and bank balances; Financial consolidation currency translation via the Consolidation workspace.
- **NetSuite**: Multi-currency management with automated revaluation processes (Consolidated Exchange Rates) and OneWorld for multi-subsidiary translation.

Exact process/transaction names, automated vs. manual rate feed integration, and translation rule configuration vary by release; validate against current vendor documentation for the specific version and localization deployed.

### Exchange Rate Types Commonly Configured

- **Spot Rate**: Rate at a specific point in time, used for initial transaction recording.
- **Average Rate**: Period-average rate, used for income statement translation.
- **Closing/Period-End Rate**: Rate on the last day of the period, used for balance sheet revaluation/translation.
- **Historical Rate**: Rate at the original transaction date, retained for equity items and certain non-monetary balances.
- **Budget/Planning Rate**: A fixed rate used for budgeting purposes, independent of actual market movement.

### Common Pitfalls

- **Revaluing Non-Monetary Items**: Incorrectly applying period-end revaluation to inventory or fixed assets carried at historical cost, distorting their carrying value.
- **Rate Feed Gaps or Staleness**: Automated exchange rate feeds failing silently, causing revaluation runs to use outdated rates without an obvious error.
- **Mixing Realized and Unrealized in One Account**: Not separating realized from unrealized FX gain/loss accounts, complicating cash flow statement preparation (since only realized amounts represent actual cash impact).
- **Incorrect Functional Currency Determination**: Assigning an entity's functional currency based on incorporation country rather than the actual economic indicators the standard requires, leading to systematically wrong translation method application (current rate vs. temporal method).
- **CTA Excluded from Consolidation Reconciliation**: Failing to properly roll forward the CTA balance in equity, causing the consolidated balance sheet to fail to balance after a translation run.

### Related Topics

- Financial Consolidation and Reporting
- Intercompany Transfer Pricing and Inventory Valuation
- Multi-Currency Purchase Order and Invoice Processing
- Hedge Accounting for Foreign Currency Exposure
- Tax Management: VAT, GST, and Sales Tax
- Period-End Close Process Automation
- Standard Costing vs. Actual Costing in Multi-Entity Manufacturing
- Audit Trail and Financial Controls in ERP Systems