## Customer Data Platforms and the 360 Degree Customer View


### Overview

**Key Points**

- A Customer Data Platform (CDP) is a system that unifies customer data from multiple source systems — ERP, CRM, e-commerce, marketing automation, support/service, and web/behavioral analytics — into a single, persistent, addressable customer profile
- The "360-degree customer view" is the resulting outcome: a composite profile spanning transactional history (ERP), relationship/case history (CRM), engagement history (marketing), and behavioral history (web/product usage), queryable and activatable by downstream systems
- Distinct from a data warehouse: a CDP is built specifically for identity resolution and activation (pushing unified profiles/segments back out to operational systems), whereas a warehouse is typically optimized for analytical querying and reporting
- In an MRP/ERP context, the CDP's unique value is incorporating **operational and transactional truth** (actual orders, inventory-driven events, service/warranty status) rather than relying solely on CRM-recorded interactions or marketing engagement signals

### CDP vs. Adjacent Systems

| System | Primary Purpose | Data Grain | Update Pattern |
| --- | --- | --- | --- |
| CRM | Manage relationships, sales pipeline, cases | Contact/account-level | Transactional, real-time |
| ERP/MRP | Execute and record transactions (orders, inventory, production) | Transaction/document-level | Transactional, real-time |
| Data Warehouse | Historical analysis and reporting | Aggregated/historical | Batch, often daily |
| CDP | Unify identity and enable activation | Unified customer profile | Near-real-time, event-driven |
| Marketing Automation Platform | Orchestrate campaigns and journeys | Contact/engagement-level | Event-driven |

A CDP typically sits alongside, not instead of, these systems — ingesting from ERP/CRM/marketing/web sources and pushing resolved profiles and segments back out for activation (see prior module on marketing automation integration for one activation pattern).

### Core Architecture

```mermaid
flowchart TB
    subgraph Sources["Source Systems"]
        A[ERP - Orders, Customer Master]
        B[CRM - Contacts, Cases, Contracts]
        C[E-Commerce/Portal - Behavioral]
        D[Marketing Platform - Engagement]
        E[Support/Service - Tickets, Warranty]
        F[Web/App Analytics - Events]
    end
    subgraph CDP["Customer Data Platform"]
        G[Ingestion Layer - APIs, SDKs, Batch]
        H[Identity Resolution Engine]
        I[Unified Profile Store]
        J[Segmentation Engine]
        K[Activation/Export Layer]
    end
    subgraph Activation["Downstream Activation"]
        L[Marketing Automation]
        M[Customer Portal Personalization]
        N[Sales/CRM Enrichment]
        O[Analytics/BI]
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
    J --> K
    K --> L
    K --> M
    K --> N
    K --> O
```

#### Layer Responsibilities

- **Ingestion Layer** — collects data via native connectors, APIs, SDKs (web/mobile event tracking), and batch file imports; must normalize disparate schemas (ERP customer master fields differ structurally from CRM contact fields) into a common intake format
- **Identity Resolution Engine** — the core CDP capability; matches and merges records referring to the same real-world customer across systems using deterministic keys (customer ID, email, phone) and probabilistic matching (fuzzy name/address matching, device fingerprinting) where deterministic keys are unavailable
- **Unified Profile Store** — persists the resolved "golden record" plus the full event/interaction history feeding it; typically a hybrid of a profile database (current state) and an event store (historical timeline)
- **Segmentation Engine** — builds audience segments and computed traits (RFM scores, churn risk, lifetime value) from the unified profile for use by downstream systems
- **Activation/Export Layer** — pushes profiles, segments, or computed traits back to operational systems (marketing platforms, portals, CRM) via APIs, webhooks, or reverse ETL

### Identity Resolution

Identity resolution is the technical core of CDP functionality and the primary differentiator from simpler data integration approaches.

#### Matching Approaches

- **Deterministic matching** — exact match on a reliable identifier (ERP customer ID, verified email, government ID in some B2B contexts); high confidence, but requires the identifier to be consistently present across all source systems
- **Probabilistic matching** — statistical confidence scoring based on multiple weaker signals (name similarity, address similarity, phone number, device/browser fingerprint); necessary when deterministic keys are inconsistent (e.g., a customer uses different emails for web browsing versus ERP account setup) but introduces false-positive/false-negative merge risk that must be tuned and monitored
- **Household/account-level resolution** — particularly relevant in B2B contexts tied to ERP customer/ship-to hierarchies, where multiple individual contacts must resolve to a single organizational account for segmentation and reporting purposes

#### Identity Graph

The output of identity resolution is typically represented as an identity graph — a network of linked identifiers (emails, device IDs, ERP customer IDs, loyalty IDs) all resolved to a single profile node. This graph must be maintained incrementally as new identifiers appear (e.g., a known customer logs in from a new device) without triggering incorrect merges.

### Data Types Composing the 360 View

- **Transactional data (ERP)** — order history, purchase frequency/recency/monetary value, product mix, payment history, credit status
- **Operational/service data (ERP/CRM)** — warranty and service contract status (see earlier module), open cases, service history, entitlement consumption
- **Relationship data (CRM)** — sales opportunity history, account ownership, relationship notes, contract terms
- **Behavioral data (web/portal/app)** — browsing history, cart behavior, portal login frequency, content engagement, product usage telemetry where instrumented
- **Engagement data (marketing platform)** — email opens/clicks, campaign response history, channel preferences
- **Declared/zero-party data** — preferences, surveys, and information the customer explicitly provides (distinct from inferred behavioral data)

### Activation Patterns

**Example**

A manufacturer's CDP resolves a B2B contact's web portal login activity, ERP order history, and an open warranty case into a single account profile. When the segmentation engine computes that:

1. The account's reorder interval for a consumable component is overdue by more than 20%, **and**
2. No open service case exists blocking fulfillment, **and**
3. The account has an active service contract (queried from ERP contract data)

...a segment membership event fires, and the activation layer pushes this account into a "replenishment opportunity" audience in the marketing automation platform (see prior module) and simultaneously flags it in CRM for the account manager's next outreach — a single computed insight activated across two different downstream systems from one underlying data model.

### Real-Time vs. Batch Profile Updates

- **Streaming/real-time CDPs** — ingest events (order placed, page viewed, case opened) via streaming pipelines (e.g., Kafka-backed) and update profiles within seconds, enabling in-session personalization on a portal or storefront
- **Batch-oriented CDPs** — resolve identity and update profiles on a scheduled cycle (hourly/daily), sufficient for segmentation-driven campaigns but insufficient for real-time personalization use cases
- Most modern CDP platforms support both patterns simultaneously — streaming ingestion for behavioral/event data, batch sync for less-volatile ERP master data (customer master, contract terms)

### Governance and Data Quality Considerations

- **System-of-record conflicts** — when the same field (e.g., customer address, phone) exists in both ERP and CRM with different values, the CDP's merge logic must apply a defined precedence rule (commonly: ERP is authoritative for billing/financial fields, CRM for relationship/contact preference fields) rather than arbitrarily selecting the most-recently-updated value
- **Privacy and consent inheritance** — the unified profile must carry forward consent and opt-in status accurately; a CDP that resolves identity across systems without correspondingly resolving and respecting the most restrictive applicable consent state creates compliance risk (see prior module's discussion of consent propagation)
- **Merge/unmerge auditability** — because identity resolution can incorrectly merge two distinct customers (a false positive) or fail to merge the same customer (a false negative), CDP implementations require an audit trail and manual override/unmerge capability [Inference: this is standard practice in mature CDP deployments to manage identity resolution error rates, though specific tooling varies by platform]
- **Data latency mismatches** — activation decisions made on stale ERP-sourced data (e.g., inventory or credit status) can produce incorrect downstream actions; time-sensitive fields require explicit freshness SLAs between ERP and CDP sync pipelines

### Implementation Considerations

- **Build vs. buy** — commercial CDP platforms (e.g., Segment, Tealium, Adobe Real-Time CDP, Salesforce Data Cloud) provide out-of-box identity resolution and connectors; a custom-built CDP on a data warehouse/lakehouse foundation (increasingly common as "composable CDP" architectures using tools like Snowflake/Databricks plus a reverse-ETL layer) offers more control but requires building identity resolution logic in-house
- **ERP as a first-class source, not an afterthought** — many CDP implementations originate from the marketing/digital side of the organization and under-integrate ERP transactional data; a genuinely complete 360-degree view requires ERP order, inventory, and service data to be treated with the same priority as web/marketing behavioral data
- **Scalability of identity resolution** — probabilistic matching at scale (millions of profiles) has meaningful computational cost and requires periodic re-resolution as new data arrives, not just one-time batch processing at initial load
- **Organizational ownership** — because a CDP spans marketing, sales, service, and operations data, unclear ownership (is it a marketing tool or an enterprise data asset?) is a common cause of implementation stagnation; governance structure should be established before technical build-out

### Related Topics

- Marketing Automation Integration
- Master Data Governance
- Identity Resolution and Probabilistic Matching Techniques
- Consent Management and Data Privacy Compliance
- Customer Portals and E-Commerce Integration
- Data Warehouse and Lakehouse Architecture
- Reverse ETL Patterns