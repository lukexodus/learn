## Marketing Automation Integration


### Overview

**Key Points**

- Marketing automation integration connects ERP/MRP transactional data (customers, orders, product usage, inventory availability) with marketing platforms (e.g., HubSpot, Marketo, Salesforce Marketing Cloud, Braze) to drive segmentation, lifecycle campaigns, and demand-generation activities grounded in real operational data rather than marketing-only data
- Distinguishes itself from generic CRM integration by its emphasis on **behavioral and transactional triggers** — actual purchase history, product usage/consumption patterns, and inventory-driven signals (e.g., replenishment timing) feeding automated campaign logic
- Sits downstream of both CRM (customer/contact records) and order management (transaction history), and typically flows data in both directions: ERP → marketing platform (customer/order data for segmentation) and marketing platform → ERP/CRM (lead scoring, campaign attribution, opt-in status)

### Why ERP Data Matters to Marketing Automation

Marketing automation platforms are strong at engagement orchestration (email sequences, scoring, journey building) but weak at operational truth. ERP/MRP systems hold the operational truth that makes campaigns relevant:

- **Purchase history and recency/frequency/monetary (RFM) data** — actual order history from ERP, not just web-form submissions, enables accurate customer lifecycle segmentation
- **Product usage/consumption cycles** — for consumable or replenishable products, MRP-adjacent data (historical order intervals, bill-of-materials consumption rates) can predict reorder timing and trigger replenishment campaigns
- **Inventory and availability status** — back-in-stock notifications, pre-order campaigns for MRP-planned production runs, and suppression of promotions for out-of-stock items all require live inventory visibility
- **Account hierarchy and contract data** — B2B marketing segmentation by contract tier, service level, or purchased warranty/service contract status (see prior modules) requires this data to originate from ERP/CRM, not be duplicated and maintained separately in the marketing platform

### Integration Architecture

```mermaid
flowchart TB
    subgraph ERP["ERP / MRP Core"]
        A[Customer Master]
        B[Sales Order History]
        C[Inventory / ATP]
        D[Item Master]
    end
    subgraph CRM["CRM Layer"]
        E[Contact/Account Records]
        F[Case & Contract Data]
    end
    subgraph MW["Integration Layer"]
        G[iPaaS / ETL Pipeline]
        H[Customer Data Platform - optional]
    end
    subgraph MA["Marketing Automation Platform"]
        I[Segmentation Engine]
        J[Campaign/Journey Builder]
        K[Lead Scoring]
    end
    A --> G
    B --> G
    C --> G
    D --> G
    E --> G
    F --> G
    G --> H
    H --> I
    I --> J
    K -.feedback.-> E
    J -.attribution.-> B
```

#### Common Topology Variants

- **Direct point-to-point sync** — ERP/CRM connector pushes customer and order data directly to the marketing platform's native API or bulk import; simplest but brittle at scale and with multiple data sources
- **Customer Data Platform (CDP) as intermediary** — a CDP (e.g., Segment, Tealium) unifies identity across ERP, CRM, web, and marketing platform, resolving a single customer profile before segmentation; increasingly the standard pattern where multiple systems of engagement exist
- **iPaaS/middleware orchestration** — similar to the pattern used for e-commerce integration (see prior module); handles field mapping, deduplication, and scheduled or event-driven sync between ERP and marketing platform

### Data Flow Patterns

#### Outbound (ERP/CRM → Marketing Platform)

- **Batch sync** — nightly or scheduled export of customer master, order history, and product data; standard for RFM segmentation and general list-building where near-real-time is not required
- **Event-driven sync** — order-placed, shipment-confirmed, or back-in-stock events pushed via webhook or message queue to trigger immediate transactional or lifecycle campaigns (cart abandonment follow-up, post-purchase sequences, replenishment reminders)
- **Reverse ETL** — a pattern where a data warehouse/CDP holding unified ERP+CRM+behavioral data pushes curated audience segments back out to the marketing platform, rather than the marketing platform querying ERP directly

#### Inbound (Marketing Platform → ERP/CRM)

- **Lead and opportunity creation** — marketing-qualified leads (MQLs) from the automation platform are pushed into CRM as leads/opportunities, often with campaign source/attribution fields mapped to ERP or CRM custom fields
- **Consent and opt-in status** — critical compliance data (email consent, SMS opt-in, GDPR/CCPA preferences) must sync back to the customer master so all downstream systems (invoicing, service communications) respect the same consent record rather than maintaining a separate, potentially conflicting consent state
- **Campaign attribution on orders** — when a sale is attributable to a specific campaign, that linkage is often written back to the sales order or opportunity record in ERP/CRM for revenue attribution reporting

### Trigger-Based Campaign Examples

**Example**

A B2B distributor's ERP tracks that Customer X historically reorders Item `SKU-4471` every 45 days on average (computed from order history). The integration:

1. A scheduled job in the middleware layer calculates the customer's average reorder interval per item from ERP sales order history
2. When $t_{now} - t_{last\_order} \geq 0.85 \times \text{avg\_interval}$, an event is published to the marketing platform
3. The marketing platform triggers a replenishment-reminder email journey
4. If the customer orders again before the reminder fires, the pending trigger is suppressed via a subsequent "order placed" event

### Identity Resolution and Deduplication

- **Matching keys** — ERP customer ID, email address, and phone number are the typical join keys across systems; B2B environments often require account-level (not just contact-level) matching against ERP customer/ship-to hierarchies
- **Golden record ownership** — organizations must define which system is authoritative for which fields (e.g., ERP is authoritative for billing address and credit status; marketing platform is authoritative for engagement preferences and email frequency caps) to avoid sync conflicts and overwrite loops
- **Deduplication logic** — necessary when the same customer exists as multiple contacts/leads in the marketing platform but a single customer record in ERP; typically resolved by the CDP or middleware layer before segmentation

### Compliance and Data Governance Considerations

- **Consent management** — marketing communications are subject to regulations (CAN-SPAM, GDPR, CCPA/CPRA, TCPA for SMS) requiring consent to be tracked, timestamped, and honored consistently across every system that might trigger a customer communication, including automated ERP-driven emails (invoices, shipment notifications) which are typically treated as transactional and exempt from marketing consent requirements but still subject to jurisdiction-specific rules [Unverified: exact regulatory treatment of transactional-vs-marketing communication boundaries varies by jurisdiction and should be confirmed with legal/compliance counsel for the specific implementation]
- **Data minimization** — only fields genuinely needed for segmentation/personalization should sync to the marketing platform; syncing full ERP customer records (including financial/credit data) to a third-party SaaS marketing tool expands the compliance surface unnecessarily
- **Right-to-be-forgotten propagation** — a deletion/anonymization request must propagate to all synced systems, not just the system of origin, requiring the integration architecture to support deletion events, not only creation/update events

### Common Integration Standards

| Standard/Method | Typical Use |
| --- | --- |
| REST APIs (native connectors) | Most modern marketing platforms provide native ERP/CRM connectors (e.g., HubSpot-Salesforce, Marketo-Dynamics) |
| Webhooks | Event-driven triggers (order placed, case closed, contract renewed) |
| Bulk/batch file transfer (CSV, SFTP) | Legacy ERP systems without modern APIs; nightly customer/order exports |
| CDP SDKs | Identity resolution and event streaming into a unified profile store |

### Implementation Considerations

- **Latency tolerance by use case** — cart-abandonment and back-in-stock triggers require near-real-time sync (seconds to minutes); RFM segmentation and general nurture campaigns tolerate daily batch sync
- **Field mapping governance** — ERP field naming and picklist values (e.g., customer type codes) rarely match marketing platform schema out of the box; a maintained mapping table/transformation layer is required and should be treated as part of master data governance, not a one-time setup task
- **Avoiding marketing-triggered operational noise**: campaigns referencing live inventory or lead-time data must account for MRP planning volatility (a promised ship date can shift); best practice is to source availability messaging from the same ATP/CTP logic used in e-commerce (see prior module) rather than a separately maintained marketing-side estimate
- **Attribution reconciliation**: revenue attributed to campaigns in the marketing platform must reconcile against actual closed/invoiced orders in ERP; discrepancies commonly arise from marketing platforms crediting attribution at opportunity-creation time versus ERP recognizing revenue at invoice/shipment time

### Related Topics

- Customer Data Platform (CDP) Architecture
- Available-to-Promise and Capable-to-Promise Logic
- Master Data Governance
- CRM Case and Contract Management
- Consent Management and Data Privacy Compliance
- Revenue Attribution and Campaign ROI Reporting
- Customer Portals and E-Commerce Integration