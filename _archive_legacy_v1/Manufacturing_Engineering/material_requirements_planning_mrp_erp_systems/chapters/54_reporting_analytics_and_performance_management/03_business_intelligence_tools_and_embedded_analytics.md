## Business Intelligence Tools and Embedded Analytics


### Overview

**Business Intelligence (BI)** is the set of technologies, processes, and practices that turn data into information and insight for decision-making. A **BI tool** is the software layer through which people consume, explore, and share that insight: dashboards, reports, ad hoc query and visual exploration, scorecards, alerts, and increasingly natural-language and AI-assisted interfaces. **Embedded analytics** places analytical capability *inside* the applications where work happens (an ERP screen, a planner's worklist, a supplier portal, a customer-facing product), so that insight is available in the context of a decision rather than in a separate tool.

In ERP and MRP environments the distinction is practical. A supply chain director may use a standalone BI platform to review supplier performance trends across plants and systems, while an MRP planner working in the planning application benefits from an embedded shortage heat map and projected-stock chart on the same screen as the exception message, with one click to act on it. Both draw on the analytical foundations described in earlier topics (warehouses, lakes, semantic layers), and both must honor the same metric definitions and security rules.

**Key Points**

- BI tools differ across three axes: **who authors** (IT-centric enterprise reporting vs. business-user self-service), **where they run** (standalone platform vs. embedded in an application), and **what they emphasize** (pixel-perfect reporting, exploratory visualization, or augmented/AI analytics).
- The tool matters less than the layers beneath it: a governed **semantic layer**, dependable data pipelines, consistent security, and clear ownership determine whether numbers are trusted.
- Embedded analytics succeeds when it is *contextual* (filtered to the user's current object and scope), *actionable* (links to transactions), *performant*, and *secured with the same identity and authorization model* as the host application.
- Architecture choices (live connection vs. imported extract, multi-tenant embedding, licensing model) carry real cost, performance, and security consequences.
- Product names, features, and licensing models change frequently; the vendor references here are illustrative, and current documentation should be verified before selection or implementation.

---

### The BI Capability Landscape

#### Categories of BI Functionality

| Capability | Description | Typical ERP/MRP Use |
| --- | --- | --- |
| Enterprise (paginated) reporting | Pixel-perfect, print-ready, parameterized documents; scheduled distribution | Statutory statements, delivery notes, inventory valuation reports, audit packs |
| Dashboards and scorecards | Consolidated KPI views with drill-down and thresholds | Supply chain scorecard, S&OP dashboard, plant performance |
| Self-service visual analytics | Drag-and-drop exploration, ad hoc questions, blending of datasets | Analysts investigating stockout causes or spend patterns |
| Ad hoc query and OLAP | Multidimensional slice, dice, drill, and pivot | Inventory by plant, material group, and month with variance to plan |
| Data preparation / wrangling | Lightweight shaping, joining, and cleansing by business users | Combining a supplier spreadsheet with warehouse data |
| Alerting and subscriptions | Threshold and anomaly notifications, scheduled emails or messages | Alert when projected stock falls below safety stock |
| Mobile and offline analytics | Optimized views for phones, tablets, and shop-floor displays | Line supervisor dashboards on tablets |
| Augmented analytics | Automated insight discovery, anomaly detection, forecasting, natural-language query, and narrative generation | "Why did OTIF drop in Plant 2 last month?" |
| Planning and what-if | Write-enabled models for budgets, forecasts, and scenarios | S&OP scenario comparison, demand plan collaboration |
| Process and task analytics | Process mining, KPI-to-action workflows | Procure-to-pay bottleneck analysis |
| Embedded and headless analytics | Analytics delivered via APIs, SDKs, or iframes inside other applications | Charts inside an ERP planning cockpit or supplier portal |

#### Positioning Along the Authoring Spectrum

```mermaid
flowchart LR
    A[Governed Enterprise Reporting<br/>IT-authored, pixel-perfect,<br/>scheduled distribution] --> B[Governed Self-service<br/>Certified datasets, business<br/>users build on top]
    B --> C[Free-form Exploration<br/>Analysts blend and explore<br/>any data]
    C --> D[Augmented / Conversational<br/>Natural language, automated<br/>insight, AI-assisted authoring]
    A -. control and consistency .-> A
    D -. flexibility and speed .-> D
```

Governance and flexibility trade against each other along this spectrum. Mature organizations run *all* of these modes concurrently, separated by clear labeling of certified versus exploratory content.

---

### Types of BI Tools and Delivery Models

| Model | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| ERP-native reporting and analytics | Reporting and analytics built into the ERP (application-native report designers, analytical query engines, embedded dashboards) | Real-time on transactional data, inherits ERP authorizations and business logic, no data movement | Limited cross-system integration and history; capability and flexibility tied to vendor and release |
| Enterprise BI platforms | Standalone suites covering reporting, dashboards, self-service, and governance | Breadth, mature governance, cross-source integration | Licensing and infrastructure cost, learning curve, potential metric duplication if semantic layer is weak |
| Cloud-native BI services | Managed BI delivered as SaaS by cloud or software vendors | Fast start, elastic scale, less infrastructure to run | Data residency and egress considerations, dependency on vendor roadmap |
| Open-source and developer-oriented BI | Community or open-core tools and libraries | Lower license cost, flexibility, embeddable | Requires engineering capacity, variable enterprise features and support |
| Spreadsheet-based analysis | Spreadsheets connected to governed data models | Familiar, quick, flexible | Version sprawl, weak governance, error risk if disconnected from certified sources |
| Analytics-as-a-feature (embedded SDKs/APIs) | Charting and analytics components integrated into custom or packaged applications | Deep contextual integration, white-labeling | Development effort, ongoing maintenance, security integration |
| Composite / decision intelligence | Combines analytics with workflows, models, and automated actions | Closes the loop from insight to action | Higher implementation complexity; maturity varies |

**Illustrative vendor landscape (examples only, not endorsements and not exhaustive)**

| Group | Examples |
| --- | --- |
| ERP-vendor analytics | SAP Analytics Cloud and embedded analytics in S/4HANA, Oracle Analytics and Fusion embedded analytics, Microsoft Power BI integrated with Dynamics 365, NetSuite analytics |
| Enterprise and self-service BI | Microsoft Power BI, Tableau, Qlik, Looker, MicroStrategy, IBM Cognos Analytics, Oracle Analytics, Domo, ThoughtSpot |
| Open-source / developer | Apache Superset, Metabase, Grafana, Redash, Streamlit-style app frameworks |
| Embedded-focused | Embedded modes or SDKs of the above, plus specialized embedded analytics vendors and component libraries |
| Warehouse/lakehouse-adjacent | Query and dashboard interfaces bundled with cloud warehouses and lakehouse platforms |

Vendor positioning, feature sets, and pricing change often; evaluate against current documentation and proof-of-concept results rather than summaries.

---

### Reference Architecture

```mermaid
flowchart TB
    subgraph DATA[Data Foundation]
        DW[(Warehouse / Lakehouse<br/>Curated Marts)]
        ODS[(Operational Data Store<br/>Near-real-time)]
        ERPDB[(ERP In-memory / OLTP<br/>Embedded Views)]
    end
    subgraph SEM[Semantic and Governance Layer]
        SL[Semantic Layer<br/>Measures, Dimensions, Hierarchies]
        SEC[Security Model<br/>Row and Column Level]
        CAT[Catalog, Lineage, Certification]
        CACHE[Query Cache / Aggregates]
    end
    subgraph BI[BI Platform]
        AUTH[Authoring<br/>Reports, Dashboards, Models]
        ENG[Query and Rendering Engine]
        SCH[Scheduler, Alerts, Subscriptions]
        API[APIs, SDKs, Embed Tokens]
    end
    subgraph HOST[Consumption Surfaces]
        PORTAL[BI Portal and Mobile]
        ERPUI[ERP Screens and Worklists<br/>Embedded Analytics]
        SUP[Supplier / Customer Portals]
        MSG[Email, Chat, Notifications]
        NLQ[Natural Language / Copilot]
    end
    IDP[Identity Provider<br/>SSO, MFA, Claims] --> API
    IDP --> ERPUI
    DW --> SL
    ODS --> SL
    ERPDB --> SL
    SL --> ENG
    SEC --> ENG
    CACHE --> ENG
    CAT -.-> SL
    AUTH --> ENG
    ENG --> PORTAL
    ENG --> SCH --> MSG
    API --> ERPUI
    API --> SUP
    NLQ --> SL
    ERPUI -->|Action: launch transaction| ERPDB
```

**Layer responsibilities**

| Layer | Responsibility |
| --- | --- |
| Data foundation | Store trusted, modeled data at appropriate latency (warehouse, ODS, ERP-native views) |
| Semantic layer | Define measures, dimensions, hierarchies, and relationships once; expose to all tools |
| Security model | Apply row-level and column-level rules tied to enterprise identity |
| BI platform | Author, render, schedule, and distribute analytical content; expose embed APIs |
| Consumption surfaces | Deliver insight in portals, mobile, ERP screens, and collaboration channels |
| Identity provider | Authenticate users and supply claims for authorization |

---

### Semantic Layer and Data Modeling in BI

The semantic layer converts technical schemas into business terms and centralizes metric logic. It is where consistency between operational, analytical, and embedded views is won or lost.

**Semantic model components**

| Component | Description | MRP/ERP Example |
| --- | --- | --- |
| Entities and relationships | Tables and their join paths, with cardinality | `fact_po_delivery` to `dim_vendor`, `dim_material`, `dim_plant`, `dim_date` |
| Dimensions and hierarchies | Attributes and drill paths | Material group > material; region > plant > storage location; fiscal year > quarter > period |
| Measures | Reusable, aggregatable calculations | On-time-in-full rate, inventory value, days on hand |
| Calculated members and time intelligence | Period-over-period, year-to-date, moving averages, rolling windows | Trailing 12-month turnover, YoY inventory change |
| Row-level security rules | Filters bound to user identity or role | Plant manager sees only assigned plants |
| Formatting and business metadata | Names, descriptions, units, currency formats | "Inventory Value (EUR)" with tooltip definition |
| Certification and versioning | Status and change history | "Certified" flag; effective dates for definition changes |

**Example measure definitions (DAX-style and SQL-style, illustrative)**

```plaintext
-- DAX-style measure logic (illustrative)
OTIF % =
DIVIDE(
    CALCULATE( COUNTROWS( FactPODelivery ),
               FactPODelivery[OnTimeFlag] = 1,
               FactPODelivery[InFullFlag] = 1 ),
    COUNTROWS( FactPODelivery )
)

Inventory Turnover (T12M) =
DIVIDE(
    CALCULATE( [COGS], DATESINPERIOD( DimDate[Date], MAX( DimDate[Date] ), -12, MONTH ) ),
    CALCULATE( AVERAGEX( VALUES( DimDate[MonthEnd] ), [Inventory Value Month End] ),
               DATESINPERIOD( DimDate[Date], MAX( DimDate[Date] ), -12, MONTH ) )
)
```

```sql
-- SQL-style equivalent for a governed view (illustrative; syntax varies by platform)
CREATE VIEW mart.v_supplier_otif AS
SELECT  d.calendar_month,
        v.vendor_key, v.vendor_name,
        p.plant_key,  p.plant_name,
        SUM(CASE WHEN f.on_time_flag = 1 AND f.in_full_flag = 1 THEN 1 ELSE 0 END) AS otif_lines,
        COUNT(*)                                                               AS due_lines,
        SUM(CASE WHEN f.on_time_flag = 1 AND f.in_full_flag = 1 THEN 1 ELSE 0 END) * 1.0
          / NULLIF(COUNT(*), 0)                                                AS otif_rate
FROM    fact_po_delivery f
JOIN    dim_date   d ON d.date_key   = f.delivery_date_key
JOIN    dim_vendor v ON v.vendor_key = f.vendor_key AND v.is_current = 1
JOIN    dim_plant  p ON p.plant_key  = f.plant_key
GROUP BY d.calendar_month, v.vendor_key, v.vendor_name, p.plant_key, p.plant_name;
```

Non-additive measures such as OTIF should always be computed from additive numerators and denominators so that any aggregation level yields a correct ratio:

$$\text{OTIF}_{group} = \frac{\sum_{i \in group} n_i^{\text{on-time and in-full}}}{\sum_{i \in group} n_i^{\text{due}}}$$

**Connection modes**

| Mode | Description | Strengths | Limitations |
| --- | --- | --- | --- |
| Import / in-memory extract | Data copied into the BI engine's optimized store on a refresh schedule | Fast interactive performance, offline resilience | Data latency, refresh windows, duplication, memory and storage limits |
| Live / direct query | BI tool sends queries to the source at view time | Fresh data, no duplication, uses source security | Performance depends on source; risk of load on source; some features restricted |
| Composite / hybrid | Mix of imported aggregates and live detail | Balances speed and freshness | More design complexity |
| Cached live | Live queries with result caching | Reduces repeat load | Cache invalidation and staleness considerations |

---

### Design Principles for BI Content

**Dashboard and report design**

1. **Start from decisions, not data**: identify the decision, the decider, and the action before selecting visuals.
2. **Hierarchy of information**: headline KPIs first, supporting trends next, detail on demand (drill-down).
3. **Right visual for the question**: line charts for trends, bars for comparisons, scatter plots for relationships, tables for lookup, heat maps for pattern density; avoid decorative charts and 3-D effects.
4. **Consistent scales and colors**: use color semantically (for example, red/amber/green thresholds), maintain accessibility (color-blind-safe palettes, sufficient contrast, non-color cues).
5. **Context for every number**: targets, prior period, and variance, since a KPI without comparison is hard to interpret.
6. **Limit density**: a handful of KPIs per view; use bookmarks or navigation for depth.
7. **Interaction with purpose**: filters, drill-through, and tooltips that support the analytical path, not gratuitous controls.
8. **Performance by design**: limit visuals per page, avoid heavy row-level visuals, use aggregates and pre-filtered defaults.
9. **Document definitions in place**: hover text or info panels linked to the metric dictionary.

**Selected chart guidance for MRP and supply chain**

| Question | Suggested Visual |
| --- | --- |
| Is projected stock going to fall below safety stock? | Time-phased line/area chart of projected stock with safety stock and reorder threshold lines |
| Which suppliers drive late deliveries? | Sorted bar (Pareto) with cumulative line |
| How stable is the plan run to run? | Slope or run chart of planned quantities by version; heat map of changes |
| How does forecast error distribute? | Histogram or box plot of error by product family |
| Where is inventory concentrated relative to demand? | Scatter of inventory value vs. turnover with quadrant lines (ABC/XYZ) |
| What is the flow of material and value? | Sankey or waterfall (use sparingly, with clear labeling) |
| Which plants/materials are at risk now? | Heat map or ranked table with conditional formatting and drill-through to actions |

**Statistical presentation cautions**

Control-chart style limits help distinguish signal from noise in operational KPIs. For a metric with mean $\bar{x}$ and standard deviation $\sigma$ estimated from stable history:

$$\text{UCL} = \bar{x} + 3\sigma, \qquad \text{LCL} = \bar{x} - 3\sigma$$

Points outside limits, or runs on one side of the mean, indicate special-cause variation worth investigating. [Inference] The three-sigma convention assumes approximately stable, roughly symmetric data, so validate suitability for skewed or intermittent series.

---

### Embedded Analytics

#### Embedding Models

| Model | Mechanism | Strengths | Limitations |
| --- | --- | --- | --- |
| Iframe / web-component embedding | Host app displays BI-platform content in a frame or component | Fast to implement; BI platform handles rendering | Styling and interaction boundaries; cross-frame security and cookie considerations |
| JavaScript SDK / component embedding | Host app instantiates BI visuals via SDK and passes context (filters, tokens) | Tighter integration, event handling, programmatic control | Requires front-end development and version management |
| API-driven / headless analytics | Host app calls query/semantic APIs, renders its own visuals | Full design control, consistent UX | Highest build effort; must implement interactivity and performance handling |
| ERP-native embedded analytics | Analytical views and visual components delivered by the ERP's own framework | Real-time, inherits ERP context and authorizations | Tied to vendor capabilities and release cycles |
| Embedded reports in documents and email | Static or interactive snapshots generated for distribution | Reaches non-portal users | Static data ages; distribution must respect access controls |
| Customer- or supplier-facing embedding | Analytics exposed to external users in portals | Value-added services, transparency | Multi-tenancy, isolation, branding, and licensing complexity |

#### Contextual Analytics Pattern

The defining value of embedded analytics is **context passing**: the host application supplies the current object and user scope, and the analytic content renders already filtered.

```mermaid
sequenceDiagram
    participant U as User (Planner)
    participant H as Host App (ERP Planning Screen)
    participant T as Token / Embed Service
    participant B as BI Platform
    participant S as Semantic Layer and Data
    U->>H: Open exception for Material M in Plant P
    H->>T: Request embed token (user identity, roles, context)
    T-->>H: Signed, short-lived embed token
    H->>B: Render visual with token + context filters (M, P)
    B->>B: Validate token, apply row-level security for user
    B->>S: Query with security filters and context
    S-->>B: Results (projected stock, supply/demand, supplier history)
    B-->>H: Rendered analytics within the screen
    U->>H: Click "Reschedule PO" from analytic drill-through
    H->>H: Launch ERP transaction with pre-filled context
```

#### Example: Embed Token Generation (illustrative pseudocode)

```python
# Illustrative only: real APIs and claim names differ by BI product.
def create_embed_session(user, material, plant):
    claims = {
        "sub": user.id,
        "roles": user.bi_roles,                       # mapped from ERP/IdP roles
        "rls": {                                       # row-level security parameters
            "plants": user.authorized_plants,
            "purchasing_orgs": user.authorized_purch_orgs
        },
        "context": {"material": material, "plant": plant},
        "exp": now() + minutes(10),                    # short-lived
        "aud": "bi-platform",
        "jti": uuid4()                                 # prevent replay
    }
    token = sign_jwt(claims, private_key=vault.get("embed-signing-key"))
    return {"token": token, "report_id": "projected-stock-cockpit"}
```

```javascript
// Illustrative front-end embed call (SDK names and parameters vary by vendor).
const session = await fetch("/api/embed-session?material=M-4711&plant=1000").then(r => r.json());

const visual = analyticsSdk.embed(document.getElementById("stock-panel"), {
  reportId: session.reportId,
  token: session.token,
  filters: [
    { field: "Material", operator: "equals", value: "M-4711" },
    { field: "Plant",    operator: "equals", value: "1000" }
  ],
  settings: { navigation: false, filterPane: false, theme: "erp-host" }
});

visual.on("dataPointSelected", evt => openTransaction("PO_RESCHEDULE", evt.dataPoint));
```

#### Embedded Analytics Use Cases in ERP and MRP

| Host Screen / Process | Embedded Analytic | User Benefit |
| --- | --- | --- |
| Planner exception worklist | Time-phased projected stock, supply/demand with drill to orders, supplier reliability tile | Decide reschedule vs. expedite with context, without switching tools |
| Purchase requisition / order creation | Price history, vendor OTIF and lead-time trend, spend against contract | Better sourcing decisions at the point of ordering |
| Production order release | Component availability, capacity load, recent scrap trend for the routing | Anticipate constraints before release |
| Warehouse cockpit | Live inventory by zone, inbound backlog, dock utilization | Shift-level operational control |
| Sales order entry | Available-to-promise, customer credit exposure, margin preview | Faster, better-informed commitments |
| Supplier portal | Supplier's own OTIF, quality, and forecast visibility | Collaboration and transparency |
| Executive home page | KPI tiles with drill-through to governed dashboards | Single entry point aligned to certified metrics |
| Finance close cockpit | Reconciliation status, unposted items, variance analysis | Close acceleration and control |
| Quality workspace | Defect Pareto, control charts, nonconformance trends | Faster root-cause work |

#### Embedded vs. Standalone: Decision Guide

| Consideration | Favors Embedded | Favors Standalone BI Portal |
| --- | --- | --- |
| User workflow | Insight needed while executing a task | Dedicated analysis sessions |
| Data scope | Current context for one object or role | Cross-domain, cross-system exploration |
| Latency | Real-time or near-real-time | Periodic acceptable |
| Actionability | Immediate transaction launch | Interpretation and reporting |
| User population | Broad operational users with minimal training | Analysts and managers |
| Customization | Tailored, minimal UI chrome | Full exploratory features |
| Maintenance | Requires app-development lifecycle | Managed by BI team |

Most organizations combine both: embedded analytics for *decisions in flow*, standalone BI for *investigation and management review*, using the same semantic layer.

---

### Security, Identity, and Governance for BI

| Control Area | Practice |
| --- | --- |
| Authentication | Single sign-on via SAML/OIDC with MFA for privileged and remote access; avoid shared BI accounts |
| Authorization model | Role-based content access plus **row-level security (RLS)** and **column-level security / masking** driven by identity claims or governed mapping tables |
| Security parity with source | Reproduce ERP authorization scope (plant, company code, purchasing organization) in the analytical layer and reconcile periodically |
| Embedded token security | Short-lived, signed, audience-restricted tokens; server-side generation only; no long-lived secrets in browsers; replay protection |
| Multi-tenancy isolation | Strict tenant separation for external-facing analytics (separate workspaces or enforced filters), tested for cross-tenant leakage |
| Data exfiltration controls | Limits on export, download, and screen scraping for sensitive datasets; watermarking; audit of large exports |
| Sensitive data protection | Masking of prices, costs, salaries, and personal data; minimum group-size thresholds to avoid re-identification |
| Certification and content lifecycle | Distinguish certified from personal/experimental content; promotion workflow (development, test, production); retirement of unused content |
| Version control and CI/CD | Source control for reports and models where the platform supports it; automated tests for measures and security rules |
| Auditing | Log access, queries, exports, sharing, and administrative changes; feed SIEM |
| Metric governance | Owners, definitions, and change control tied to the semantic layer |
| Compliance | Retention, privacy, and residency requirements applied to BI extracts, caches, and subscriptions |

**Row-level security example (illustrative)**

```sql
-- Mapping table maintained from ERP authorizations (governed, refreshed regularly)
-- user_plant_access(user_principal, plant_key)

CREATE VIEW mart.v_inventory_secure AS
SELECT f.*
FROM   mart.fact_inventory_snapshot f
JOIN   mart.user_plant_access a
       ON a.plant_key = f.plant_key
WHERE  a.user_principal = CURRENT_USER_PRINCIPAL();   -- function name differs by platform
```

A common audit finding is *security drift*: ERP authorization changes (a planner moves plants) that are not propagated to BI mappings. Automating synchronization and reviewing access reports on a schedule reduces this risk.

---

### Performance and Scalability

| Technique | Applies To | Benefit |
| --- | --- | --- |
| Aggregations and pre-computed summary tables | Large fact tables with common roll-ups | Fast dashboards without scanning detail |
| Incremental refresh | Import-mode datasets | Shorter refresh windows, lower load |
| Query folding / pushdown | Live and import connections | Computation done in the source engine |
| Caching (result, semantic, visual) | Repeat access to popular dashboards | Lower latency, reduced source load |
| Limiting visuals and cardinality | Dashboard design | Reduces query count and rendering time |
| Star-schema-shaped models | All semantic models | Simpler, faster joins and measure logic |
| Workload isolation | Shared platforms | Prevents heavy ad hoc queries from degrading executive dashboards |
| Capacity planning and autoscaling | Platform | Handles peak periods such as month-end |
| CDN and edge caching for static assets | Embedded, external-facing | Faster page loads |
| Asynchronous loading and progressive rendering | Embedded panels | Keeps host application responsive |

An interactivity target often used as a design goal is that common interactions (filter, drill) return within a few seconds. Simple concurrency reasoning helps size capacity: if $U$ concurrent users each trigger $q$ queries per minute and each query consumes $t$ seconds of a resource with $c$ parallel slots, the utilization is approximately

$$\rho \approx \frac{U \cdot q \cdot t}{60 \cdot c}$$

with sustained $\rho$ approaching 1 leading to queueing delays. [Inference] Real systems have bursty arrivals and shared caches, so treat this as a first-order sizing aid and confirm with load testing.

**Embedded-specific performance concerns**: initial load of the embed SDK, token acquisition latency, cross-origin requests, and the impact of many embedded panels on a single host screen. Lazy-load panels below the fold, cache tokens within their validity window, and place analytic services close (network-wise) to the host application.

---

### Augmented Analytics, Natural Language, and AI Assistance

| Capability | Description | Considerations |
| --- | --- | --- |
| Natural-language query | Users ask questions in plain language; the system generates queries or visuals | Quality depends on semantic layer richness (synonyms, descriptions, certified measures); ambiguity and hallucination risk require guardrails |
| Automated insights | Detection of anomalies, drivers, correlations, and outliers | Explanation must be traceable to data; avoid presenting correlation as causation |
| Narrative generation | Auto-written summaries of charts and dashboards | Verify figures against source; label as generated |
| Forecasting and what-if in BI | Built-in time-series forecasts, scenario controls | Understand model assumptions and confidence intervals |
| Copilot-style assistants | Conversational assistance to build reports, write measures, or explain results | Human review of generated logic is required; protect sensitive data in prompts and outputs |
| Recommendation and next-best-action | Suggested actions based on analytics | Keep human approval, especially for changes to planning parameters or orders |

Practical guardrails: restrict assistants to certified semantic models, enforce the requesting user's RLS on every generated query, log prompts and generated queries for audit, and display the underlying query or definition on request. [Inference] Answer accuracy on ambiguous business questions varies with model quality and semantic-layer curation, so validate on representative questions before broad rollout.

---

### Data Storytelling and Performance Management Linkage

BI supports performance management when metrics are connected to goals, owners, and actions.

| Element | Description | Example |
| --- | --- | --- |
| KPI hierarchy | Strategy-linked metrics cascaded to operational drivers | Perfect order rate (strategic) drives OTIF, fill rate, and forecast accuracy |
| Targets and thresholds | Explicit goals with tolerance bands | OTIF target 95%, amber below 92%, red below 88% (illustrative) |
| Ownership | A named accountable owner per KPI | Head of Procurement owns supplier OTIF |
| Cadence | Regular review rhythm | Daily shop-floor huddle, weekly planning review, monthly S&OP |
| Variance and driver analysis | Decomposition of change into causes | Price-volume-mix, plan vs. actual, forecast vs. actual |
| Action tracking | Assigned follow-ups linked to insights | Corrective action logged when a threshold is breached |
| Scorecards and balanced views | Multi-perspective performance (financial, customer, process, learning) | Balanced Scorecard aligned to supply chain objectives |

A simple variance decomposition used in analysis is the price/volume split for spend:

$$\Delta \text{Spend} = \underbrace{(P_1 - P_0)\,Q_1}_{\text{price effect}} + \underbrace{(Q_1 - Q_0)\,P_0}_{\text{volume effect}}$$

where $P_0, Q_0$ are baseline price and quantity and $P_1, Q_1$ current values. Presenting such decompositions in dashboards helps users see *why* a number moved, not only that it moved.

---

### Tool Selection Framework

**Evaluation criteria**

| Criterion | Questions to Ask |
| --- | --- |
| Fit to use cases | Enterprise reporting, self-service, embedded, planning, mobile, natural language? |
| Data connectivity | Native connectors to ERP, warehouse, lakehouse, cloud services; live vs. import; delta and volume limits |
| Semantic layer strategy | Built-in modeling vs. external metrics layer; portability of definitions across tools |
| Embedding capabilities | SDKs, APIs, token model, white-labeling, theming, event hooks, multi-tenancy |
| Security integration | SSO, RLS/CLS, alignment with ERP authorizations, audit logging |
| Performance and scale | Concurrency, refresh options, caching, large-model support |
| Governance | Certification, lineage, version control, promotion workflow, usage analytics |
| User experience | Learning curve, accessibility, mobile support, localization |
| Extensibility | Custom visuals, scripting, open APIs, integration with data science tools |
| Total cost of ownership | Licensing model (per user, capacity, per session or embed usage), infrastructure, skills, administration |
| Vendor factors | Roadmap, ecosystem, support, data residency options, exit strategy and data portability |
| Skills availability | Talent supply and existing team expertise |

**Weighted scoring approach**

$$S_{tool} = \sum_{k=1}^{m} w_k \, r_k, \qquad \sum_k w_k = 1$$

where $r_k$ is the rating of the tool on criterion $k$ (validated through hands-on proof of concept) and $w_k$ reflects the organization's priorities. Weights should be agreed *before* scoring to avoid rationalizing a preferred choice, and proof-of-concept scenarios should use real data volumes, real security rules, and at least one embedded scenario.

**Licensing considerations**

| Model | Implication |
| --- | --- |
| Per-user (viewer/creator tiers) | Predictable for stable populations; costly for broad operational or external audiences |
| Capacity-based | Better for wide consumption; requires capacity planning and monitoring |
| Usage or session-based embedding | Scales with external usage; forecast costs for customer/supplier-facing scenarios |
| Bundled with ERP or cloud platform | May reduce marginal cost; may constrain feature set or integration choices |
| Open-source with support | Lower license cost; higher engineering and operations responsibility |

---

### Implementation Roadmap

```plaintext
Phase 1 - Discover and Prioritize
  - Inventory current reports, dashboards, spreadsheets, and shadow BI
  - Interview users by role; map decisions to information needs and latency requirements
  - Classify needs: enterprise reporting, self-service, embedded, planning, alerts
  - Define success measures (adoption, decision speed, report consolidation)

Phase 2 - Foundation
  - Confirm data foundation (warehouse/lakehouse/ODS) and freshness targets
  - Build or adopt the semantic layer with a KPI catalog and named owners
  - Establish identity integration (SSO/MFA) and the security model (RLS/CLS)
  - Set governance: certification, workspace structure, promotion workflow, naming standards

Phase 3 - Select and Prove
  - Shortlist tools using weighted criteria; run a proof of concept with real data and security
  - Include a representative embedded scenario (for example, planner cockpit) and load test
  - Validate licensing and total cost of ownership at target scale

Phase 4 - Build
  - Deliver priority certified dashboards and paginated reports
  - Implement first embedded analytics use cases with context passing and drill-through to transactions
  - Set up alerting and subscriptions with sensible thresholds to limit noise
  - Automate testing for measures, security rules, and refresh reliability

Phase 5 - Enable and Adopt
  - Train by role (consumers, self-service authors, developers, administrators)
  - Publish a data literacy and metric dictionary; establish a community of practice
  - Monitor usage analytics; retire unused content; gather feedback

Phase 6 - Operate and Evolve
  - Monitor performance, refresh success, cost, and security drift
  - Review KPI definitions and dashboards on a regular cadence
  - Introduce augmented analytics and write-back scenarios under governance
  - Revisit tooling and architecture annually against evolving needs
```

**Illustrative adoption and health metrics**

| Metric | Purpose |
| --- | --- |
| Active users by role and repeat usage | Adoption |
| Percentage of reports on certified datasets | Governance and consistency |
| Median dashboard load and interaction time | User experience |
| Refresh success rate and data freshness vs. SLA | Reliability |
| Number of duplicate or conflicting KPI definitions | Semantic layer health |
| Share of content unused for 90 days | Content hygiene |
| Embedded panel error rate and token failures | Embedded reliability |
| Time from request to delivery for new analytics | Delivery agility |
| Cost per active user or per query | Financial efficiency |
| Decisions or actions triggered from analytics | Value realization (measure carefully; attribution is hard) |

---

### Worked Example: Embedded Shortage Cockpit for MRP Planners

**Goal**: Reduce time planners spend diagnosing MRP exception messages by embedding contextual analytics in the planning screen.

**Requirements**

- Show, for the selected material and plant: time-phased supply/demand and projected stock against safety stock, open purchase orders and their confirmed dates, supplier OTIF and lead-time trend for the last 12 months, and recent forecast accuracy for the material family.
- Refresh within minutes for supply/demand; supplier and forecast metrics daily.
- Restrict data to the planner's authorized plants and purchasing organizations.
- Provide one-click drill-through to reschedule or expedite the order in the ERP.

**Design**

| Element | Decision |
| --- | --- |
| Data sources | ERP-native real-time view or ODS for supply/demand; warehouse marts for supplier and forecast history |
| Semantic layer | Shared certified measures (projected stock, OTIF, WAPE) reused by embedded and standalone dashboards |
| Embedding model | SDK-based components in the planning screen; context (material, plant, planner ID) passed programmatically |
| Security | SSO with claims mapped to plant and purchasing-org scope; server-side short-lived embed tokens; RLS in the semantic layer |
| Performance | Lazy loading of supplier and forecast panels; cached tokens; pre-aggregated supplier scorecard tables |
| Actionability | Drill-through actions launch ERP transactions with pre-filled order and item |
| Governance | Metric owners approve definitions; changes go through test and promotion; usage monitored |

**Illustrative KPI targets for the pilot (to be validated against a baseline)**

| Measure | Baseline (hypothetical) | Pilot Target |
| --- | --- | --- |
| Average time to disposition an exception message | 12 minutes | Under 7 minutes |
| Share of exceptions resolved without leaving the planning screen for analysis | 20% | Above 60% |
| Planner satisfaction (survey) | Not measured | Above 4 of 5 |
| Load time of embedded panels | Not applicable | Under 3 seconds at 95th percentile |

**Lessons commonly learned in such projects**: context-passing errors (wrong material or plant filter) undermine trust quickly, so test them thoroughly; embedded panels that duplicate metric logic instead of reusing the semantic layer generate conflicting numbers; and too many panels on one screen slow the host application, so prioritize the few visuals that change decisions. These are patterns, not guarantees.

---

### Common Pitfalls

**Key Points**

- **Tool sprawl and shadow BI**: multiple unmanaged tools and spreadsheets producing conflicting numbers; remedy with a semantic layer, certified content, and a sanctioned self-service path.
- **Metrics defined inside dashboards** rather than in a shared semantic layer, so each report reinvents (and diverges on) definitions.
- **Pointing BI directly at normalized ERP tables** and expecting good performance and correct logic, instead of using modeled marts or ERP-native semantic views.
- **Security drift and parity gaps** between ERP authorizations and BI row-level rules, exposing data or blocking legitimate access.
- **Insecure embedding**: long-lived tokens in front-end code, client-side filters used as a security mechanism, or weak tenant isolation in external-facing analytics.
- **Dashboard overload**: dozens of visuals per page, poor performance, and no clear decision supported.
- **Misleading visuals**: truncated axes, inappropriate chart types, averages of ratios, and missing context (targets, comparisons).
- **No ownership or lifecycle**: abandoned dashboards, unreviewed definitions, and no retirement of unused content.
- **Ignoring data freshness signals**: users unaware that a dashboard reflects yesterday's data; always show the last-refresh time.
- **Over-reliance on import mode** for data that must be current, or live mode for heavy aggregations that overwhelm the source.
- **Embedded analytics without actionability**: charts that inform but cannot lead to the next step in the workflow.
- **Uncontrolled AI features**: natural-language answers that bypass certified definitions or leak restricted data.
- **Licensing surprises**: broad operational or external rollouts triggering unexpected costs under per-user or session-based models.
- **Neglecting change management and literacy**: technically sound dashboards that users do not understand or trust.
- **Alert fatigue**: too many low-value notifications, causing users to ignore the important ones.

---

### Conclusion

BI tools and embedded analytics are the delivery layer of an analytics strategy: they determine whether trustworthy data actually reaches decision-makers in a usable, secure, and timely way. Standalone BI platforms serve reporting, exploration, and management review across domains and systems, while embedded analytics puts contextual, actionable insight directly into ERP and MRP workflows where decisions are made. The durable design principles are consistent across products: define metrics once in a governed semantic layer, match connection mode and latency to the decision, enforce the same identity and authorization model everywhere, design visuals around decisions rather than data, and connect insight to action and ownership. Embedding adds specific engineering concerns (context passing, token security, multi-tenancy, host-application performance) that warrant explicit design and testing. As augmented analytics and natural-language interfaces mature, the quality of the semantic layer and governance becomes even more decisive, since these features amplify whatever definitions and controls already exist. Tool capabilities, licensing models, and thresholds cited here are illustrative and should be validated against current vendor documentation, proof-of-concept results, and organizational requirements.

**Next Steps**

- Semantic layer and governed metric store design
- KPI design and balanced scorecards for supply chain and MRP performance
- Dashboard design principles and data visualization best practices
- Row-level security implementation and ERP authorization synchronization
- Embedded analytics architecture: token models, SDKs, multi-tenancy, and white-labeling
- Performance tuning: aggregations, incremental refresh, caching, and capacity planning
- Natural-language query and copilot governance
- Planning and what-if tooling for S&OP and demand planning
- Data storytelling and executive reporting practices
- Analytics adoption, data literacy, and change management

**Related Topics**

- Data Warehousing and Data Lake Concepts
- Operational vs Analytical Reporting
- Fraud Detection and Continuous Controls Monitoring
- Encryption, Network Security, and Identity Management
- Master Data Management and data governance
- Business Continuity and Cyber Resilience
- Process mining for procure-to-pay and order-to-cash