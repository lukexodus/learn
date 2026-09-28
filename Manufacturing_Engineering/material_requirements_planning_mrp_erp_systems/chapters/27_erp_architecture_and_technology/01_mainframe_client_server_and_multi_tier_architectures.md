## Mainframe, Client Server, and Multi Tier Architectures


### Overview

ERP systems have been built on three broad architectural generations, each addressing scalability, maintainability, and accessibility limitations of the previous one. This progression directly parallels the functional evolution traced in Evolution from MRP and MRP II to ERP — as ERP scope broadened from single-department to enterprise-wide to inter-enterprise, the underlying computing architecture had to evolve correspondingly to support broader access and more complex integration.

```mermaid
timeline
    title Architectural Generations in ERP Computing (svg_diagram)
    1960s-1970s : Mainframe / Centralized Computing
    1980s-1990s : Client-Server (Two-Tier)
    1990s-2000s : Multi-Tier / N-Tier Architecture
    2000s-present : Web-based / Service-Oriented / Cloud-Native
```

### Mainframe Architecture

**Definition**: A centralized computing model in which all processing occurs on a single, powerful central computer (the mainframe), with users accessing it via "dumb terminals" that have no independent processing capability — they merely display output and transmit keystrokes.

```mermaid
flowchart TD
    MF[Mainframe - Central Processing + Database (svg_diagram)]
    T1[Terminal 1]
    T2[Terminal 2]
    T3[Terminal 3]
    T1 <-->|Keystrokes/Display only| MF
    T2 <-->|Keystrokes/Display only| MF
    T3 <-->|Keystrokes/Display only| MF
```

**Key Points**

- **Centralized processing and data**: All business logic, application processing, and data storage reside on the single mainframe; terminals have no local computation.
- **High reliability and security**: A single, tightly controlled environment simplifies security management and backup/recovery, historically a major strength of mainframe deployments.
- **Batch-oriented processing**: Early mainframe-based MRP/MRP II systems (as discussed in the MRP/MRP II evolution) typically ran material and capacity planning as overnight or scheduled batch jobs rather than real-time transactions, given limited processing throughput relative to data volume.
- **Limitations**: High hardware cost, limited scalability (adding capacity meant upgrading the single central machine), poor flexibility for distributed or remote access, and a rigid, often text-based user interface.

[Inference] Some mainframe-based ERP predecessor systems remain in production today in specific industries (banking, government) due to extremely high migration risk and cost, even though mainframe architecture is no longer used for new ERP development.

### Client-Server Architecture (Two-Tier)

**Definition**: A model that distributes processing between a **client** (a full computer running application logic and presentation) and a **server** (typically hosting the database and/or core business logic), communicating over a network — most commonly a local area network (LAN) in early deployments.

```mermaid
flowchart TD
    subgraph Clients [Client Tier (svg_diagram)]
        C1[Client PC - App Logic + UI]
        C2[Client PC - App Logic + UI]
    end
    Server[(Server - Database)]
    C1 <-->|Network Requests| Server
    C2 <-->|Network Requests| Server
```

**Two Common Sub-Patterns**

1. **Fat client / thin server**: Most application logic runs on the client PC; the server primarily handles data storage and retrieval (SQL queries). Common in early 1990s ERP client-server deployments.
2. **Thin client / fat server**: More business logic is centralized on the server, with the client handling primarily presentation — a transitional step toward multi-tier architecture.

**Key Points**

- **Distributed processing**: Unlike mainframe architecture, client PCs perform meaningful local computation, reducing load on the central server relative to pure mainframe designs.
- **Improved interactivity and UI**: Client-server enabled graphical user interfaces (GUIs) rather than mainframe's text-based terminal screens, a major usability improvement for ERP adoption in the 1990s.
- **Scalability challenges**: As user counts grew, the "fat client" pattern in particular created significant deployment and maintenance burden — every client PC needed the application software installed and kept updated (a problem often called the "fat client problem").
- **Limited tiering**: Business logic was frequently duplicated or entangled between client and server layers, making it harder to change business rules without redeploying software to every client machine.

### Multi-Tier (N-Tier) Architecture

**Definition**: An architecture that separates an application into three or more distinct logical layers — typically **presentation**, **application/business logic**, and **data** — each of which can be deployed, scaled, and maintained independently.

```mermaid
flowchart TD
    subgraph Presentation [Presentation Tier (svg_diagram)]
        UI[Web Browser / Thin Client UI]
    end
    subgraph Application [Application Tier]
        AppServer[Application Server - Business Logic]
        AppServer2[Application Server - Load Balanced Instance]
    end
    subgraph Data [Data Tier]
        DB[(Database Server)]
    end
    UI -->|HTTP/HTTPS Requests| Application
    Application -->|SQL Queries| DB
```

**The Three Canonical Tiers**

| Tier | Responsibility | Typical Technology |
| --- | --- | --- |
| Presentation | Rendering UI, capturing user input | Web browser, mobile app, thin client |
| Application / Business Logic | Processing business rules, workflow, calculations (e.g., MRP netting logic) | Application servers, middleware |
| Data | Persistent storage and retrieval | Relational database management system (RDBMS) |

**Key Points**

- **Independent scalability**: Each tier can be scaled independently based on its specific load characteristics — e.g., adding more application server instances behind a load balancer during peak usage, without needing to scale the database tier proportionally.
- **Centralized business logic**: Unlike the fat-client problem in two-tier architecture, business rules reside centrally in the application tier, so updating a business rule (e.g., a change to MRP netting logic) requires deployment only to application servers, not to every end-user client — a major maintainability improvement directly relevant to ERP's frequent regulatory/process rule changes.
- **Thin client benefit**: Presentation tier can be a standard web browser requiring no local installation, dramatically simplifying deployment and enabling remote/distributed access — foundational to the web-enabled ERP II extensions discussed in Evolution from MRP and MRP II to ERP.
- **Additional tiers in practice**: Real-world enterprise deployments frequently add further separation — e.g., a dedicated integration/middleware tier (as discussed in Enterprise Systems Landscape), a caching tier, or a separate reporting/analytics tier (feeding BI systems) — making "N-tier" a more accurate general term than strictly "three-tier."

```mermaid
flowchart LR
    subgraph Extended [Extended N-Tier Example (svg_diagram)]
        UI[Presentation]
        MW[Integration/Middleware Tier]
        APP[Application/Business Logic Tier]
        Cache[Caching Tier]
        DB[(Data Tier)]
        Analytics[(Reporting/Analytics Tier)]
    end
    UI --> APP
    APP --> Cache
    Cache --> DB
    APP --> MW
    DB -.ETL feed.-> Analytics
```

### Comparative Summary

| Dimension | Mainframe | Client-Server (Two-Tier) | Multi-Tier (N-Tier) |
| --- | --- | --- | --- |
| Processing distribution | Fully centralized | Split between client and server | Distributed across independent tiers |
| Scalability approach | Vertical only (upgrade the single machine) | Limited; fat-client deployment burden | Horizontal scaling per tier (e.g., add app servers) |
| Business logic location | Central mainframe | Often duplicated/entangled between client and server | Centralized in application tier |
| Client requirement | Dumb terminal | Full PC with installed application software | Thin client (browser) possible |
| Maintainability of business rule changes | Requires central mainframe update | Requires redeployment to every client (fat client) | Update application tier only |
| Typical era in ERP history | 1960s–1970s (pre-MRP/MRP II) | 1980s–1990s (early ERP) | 1990s–present (modern ERP, cloud-native) |

### Relevance to Modern Cloud ERP

[Inference] Contemporary cloud-native, multi-tenant SaaS ERP (discussed in Evolution from MRP and MRP II to ERP as "Intelligent ERP") is best understood as a further evolution of multi-tier architecture rather than a wholly distinct category — the same presentation/application/data separation persists, but is implemented using cloud infrastructure (elastic compute, managed database services), containerization/microservices for the application tier, and API gateways replacing simpler middleware, enabling the elastic scalability and continuous deployment characteristic of modern SaaS ERP.

**Conclusion**

The mainframe → client-server → multi-tier progression reflects a consistent underlying driver: the need to decouple processing, presentation, and data so that each can scale, deploy, and be maintained independently as user populations and business logic complexity grow. Multi-tier architecture's separation of concerns — particularly centralizing business logic away from end-user clients — remains the foundational pattern underlying virtually all modern ERP systems, including cloud-native SaaS deployments, even as the specific implementation technologies have continued to evolve.

**Related Topics**

- Cloud-Native and Microservices Architecture for Modern ERP
- Load Balancing and Horizontal Scaling in Application Tiers
- API Gateway Patterns and Middleware Tier Design
- Database Design for Multi-Tenant SaaS ERP
- Legacy Mainframe Migration Strategies and Risk Management