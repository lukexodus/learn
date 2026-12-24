## SAP Business One and SAP Business ByDesign


### Overview

SAP Business One (B1) and SAP Business ByDesign (ByD) are two of SAP's ERP offerings positioned below SAP S/4HANA in the company's product portfolio, targeting small businesses and the mid-market respectively. Both are relevant to MRP/ERP study as contrasting architectural and deployment philosophies: B1 as a compact, partner-hosted or on-premise SMB suite with a mature add-on ecosystem, and ByD as a genuine multi-tenant SaaS "suite-in-a-box" for the upper mid-market. As of 2026, their market trajectories have diverged significantly, which is itself an important case study in ERP product lifecycle and vendor strategy.

**Current status note**: SAP announced in September 2025 that Business ByDesign will be delisted from the SAP price list for new customers effective April 20, 2026, though existing customers continue to receive full support, security, and compliance updates with no announced end date for maintenance. SAP's product strategy has shifted toward directing new customers to SAP S/4HANA Cloud and SAP Business One instead. This is a **net-new sales delisting**, not a shutdown, but it materially affects ByD's relevance for new implementations and its long-term roadmap investment. [ERP Research](https://www.erpresearch.com/en-us/sap-business-bydesign-overview)[Silent Infotech](https://silentinfotech.com/blog/erp-5/is-sap-business-bydesign-a-dead-end-380)

### SAP Business One — Architecture and Positioning

- **Target segment**: SAP Business One is SAP's functionally broad, all-in-one SMB ERP for small businesses and corporate subsidiaries, typically in the 10–250 user range. [ERP Experte](https://www.erp-experte.at/en/comparison/sap-business-one-vs-sap-business-bydesign)
- **Deployment model**: Runs on-premise or partner-hosted, and is deeply extensible via SDK and a large third-party add-on ecosystem, though it is demanding in terms of implementation, consulting, and cost. [ERP Experte](https://www.erp-experte.at/en/comparison/sap-business-one-vs-sap-business-bydesign)
- **Database options**: Available on SAP HANA (in-memory) or Microsoft SQL Server, depending on deployment.
- **Core modules**: Financials, Sales, Purchasing, Business Partners, Banking, Inventory, Production (basic MRP), Project Management, Service, and Human Resources.
- **MRP capability**: Business One includes a native MRP Wizard supporting forecast-based and order-based planning, single-level and multi-level BOM explosion, and generation of Purchase/Production Recommendations, but lacks the sophistication of advanced planning modules found in S/4HANA (e.g., no native APO-style heuristics or optimizer).
- **Extensibility**: Delivered through SAP Business One SDK (DI API, UI API), Service Layer (REST-based), and a certified partner add-on marketplace (SAP Store) covering industry verticals (e.g., food & beverage, apparel, chemicals).
- **Pricing model**: Rough 2026 pricing for SAP Business One runs approximately $50–$100 per user per month, though named-user subscription/perpetual licensing uses Professional User and Limited User tiers, with Professional Users priced roughly $1,800–$2,600 per user per year on subscription. [ERP Research](https://www.erpresearch.com/en-us/blog/sap-cloud-erp-ultimate-guide)[Vendorbenchmark](https://vendorbenchmark.com/compare/sap-business-one-vs-sap-business-bydesign-pricing)

### SAP Business ByDesign — Architecture and Positioning

- **Target segment**: SAP Business ByDesign is SAP's genuine multi-tenant cloud ERP for the project- and service-heavy upper midmarket with international multi-company structures. Typical user counts range from roughly 20 to 1,500 users. [ERP Experte](https://www.erp-experte.at/en/comparison/sap-business-one-vs-sap-business-bydesign)[Silvertouch](https://sap.silvertouch.com/blog/sap-business-one-vs-sap-business-bydesign)
- **Deployment model**: A genuine SAP-hosted multi-tenant SaaS with quarterly upgrades running on HANA, requiring no customer-managed infrastructure or basis operations — unlike Business One's partner-hosted or on-premise model. [ERP Experte](https://www.erp-experte.at/en/comparison/sap-business-one-vs-sap-business-bydesign)
- **Localization**: Native multi-company, multi-currency, and multi-language support with standard localization for approximately 21 countries, including Germany, Austria, and Switzerland. [ERP Experte](https://www.erp-experte.at/en/comparison/sap-business-one-vs-sap-business-bydesign)
- **Core modules**: Professional Services Automation (project management), Supplier Relationship Management (procure-to-pay for stock and non-stock), Supply Chain Management (demand planning, strategic sourcing, make-to-stock, physical inventory management), Human Resources Management (expense reimbursement, resource management, time and labor management), and Business Analytics, alongside integrated Financials and CRM. [Wikipedia](https://en.wikipedia.org/wiki/SAP_Business_ByDesign)
- **MRP capability**: ByDesign's application layout includes dedicated MRP Exceptions and Production Order screens as part of its embedded supply chain planning functionality, integrated natively with the financials and procurement modules within the same suite (no middleware required, unlike B1's partner-add-on model). [ERP Research](https://www.erpresearch.com/en-us/sap-business-bydesign-overview)
- **Manufacturing depth**: ByDesign covers many operational areas but lacks depth in any single one — manufacturing support is basic with no process manufacturing capability, making it less suited to complex discrete or process manufacturers than to project- and service-oriented mid-market firms. [ERP Pilot](https://www.erp-pilot.com/erp/systems/sap-business-bydesign)
- **Pricing model**: Rough 2026 pricing for SAP Business ByDesign runs approximately $100–$200 per user per month, with Business One typically 35–55% cheaper than ByDesign at signing for comparable user counts, though ByDesign offers materially more capability at scale — multi-entity consolidation, embedded analytics, and true SaaS economics. [ERP Research](https://www.erpresearch.com/en-us/blog/sap-cloud-erp-ultimate-guide)[Vendorbenchmark](https://vendorbenchmark.com/compare/sap-business-one-vs-sap-business-bydesign-pricing)

### Comparative Decision Framework

| Dimension | SAP Business One | SAP Business ByDesign |
| --- | --- | --- |
| Target org size | ~10–250 users, single entity | ~20–1,500 users, multi-entity |
| Architecture | On-premise / partner-hosted | True multi-tenant SaaS (SAP-hosted) |
| Best fit | Simple discrete manufacturing/distribution, single location | Multi-company, multi-currency, project/service-heavy operations |
| Extensibility | Broad SDK + large add-on marketplace | More constrained; limited customization surface |
| Manufacturing depth | Moderate (native MRP Wizard) | Basic (no process manufacturing) |
| 2026 strategic status | Actively sold and developed; SAP's primary SMB recommendation | Delisted for new customers (April 20, 2026); existing customers fully supported, no new development emphasis |
| Typical relative cost | Lower entry cost | 35–55% higher at signing, per benchmark data |

### Decision Flow: Which Fits a Given Organization

```mermaid
flowchart TD
    A[Organization sizing ERP need] --> B{User count and entity complexity?}
    B -- "Under ~100 users, single entity, simple ops" --> C[SAP Business One]
    B -- "Multi-entity, international, project/service-heavy" --> D{Net-new deployment?}
    D -- Yes, after Apr 2026 --> E[ByDesign unavailable for new sale — evaluate S/4HANA Cloud Public instead]
    D -- No, existing ByD customer --> F[Continue on ByDesign — supported, no forced migration]
    C --> G{Deep vertical/manufacturing complexity?}
    G -- Yes --> H[Extend via SDK/add-on marketplace or evaluate S/4HANA Cloud]
    G -- No --> I[Business One fits as-is]
```

### Implications for New Implementations (2026)

- **New Business One deployments**: Remain fully viable and actively supported; SAP continues to position B1 as its primary go-to-market SMB ERP.
- **New ByDesign deployments**: No longer possible after April 20, 2026 as a net-new sale, meaning any organization currently evaluating ERP options for a multi-entity mid-market scenario is being steered by SAP toward **S/4HANA Cloud Public Edition** instead, per multiple industry analyses. [Inference — the precise timeline and completeness of SAP's steering strategy toward S/4HANA Cloud Public reflects vendor and partner commentary rather than a formal SAP roadmap document reviewed directly.] [ERP Research](https://www.erpresearch.com/en-us/sap-business-bydesign-overview)
- **Existing ByDesign customers**: Continue receiving full support, security, and compliance updates with no announced end date for maintenance, but should factor the lack of forward feature investment into long-term platform strategy decisions, since the partner ecosystem, implementation talent pool, and vendor development investment are expected to shift toward the actively-sold platforms. [Yahoo Finance](https://finance.yahoo.com/news/navigator-business-solutions-reaffirms-commitment-125600991.html)[Silent Infotech](https://silentinfotech.com/blog/erp-5/is-sap-business-bydesign-a-dead-end-380)
- Some third-party sources speculate more aggressively about ByDesign's timeline — one analysis projects an expected full wind-down by 2028–2029 — but this exceeds what SAP has officially confirmed and should be treated as [Speculation] rather than vendor-confirmed fact. [ERP Pilot](https://www.erp-pilot.com/erp/systems/sap-business-bydesign)

### Common Pitfalls in Product Selection

- **Conflating "no new sales" with "end of life"**: Existing ByDesign customers are not being forced to migrate; treating the April 2026 delisting as an urgent forced-migration trigger without organizational need can cause unnecessary re-implementation cost and risk.
- **Underestimating B1's manufacturing ceiling**: Organizations with complex multi-level, engineer-to-order, or process manufacturing needs frequently outgrow Business One's native MRP capabilities and must either heavily customize via add-ons or move to S/4HANA.
- **Assuming ByDesign fits deep manufacturing needs**: ByDesign's manufacturing functionality is basic with no process manufacturing support, making it a poor fit for organizations whose core value chain is manufacturing-intensive rather than project/service-intensive. [ERP Pilot](https://www.erp-pilot.com/erp/systems/sap-business-bydesign)
- **Underestimating total cost of ownership**: Total cost of ownership is driven far more by implementation, data migration, and customization than by license price alone for both products. [ERP Research](https://www.erpresearch.com/en-us/blog/sap-cloud-erp-ultimate-guide)

### Related Topics

- SAP S/4HANA Cloud (Public and Private Editions) as the strategic successor path for ByDesign customers
- MRP Wizard mechanics and BOM explosion logic in SAP Business One
- Multi-tenant SaaS ERP architecture vs. partner-hosted/on-premise deployment models
- ERP vendor lock-in and platform lifecycle risk assessment
- Tiered ERP market segmentation (SMB vs. mid-market vs. enterprise) as a product study framework
- Migration methodologies for legacy ERP-to-cloud ERP transitions