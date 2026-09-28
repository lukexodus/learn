## SaaS, PaaS, and IaaS Fundamentals


### Definition and Scope

Cloud service models are typically classified by how much of the technology stack the provider manages versus how much the customer manages. This classification is foundational to ERP deployment decisions because it directly determines who is responsible for infrastructure maintenance, patching, scaling, customization capability, and total cost structure — decisions that materially affect an ERP implementation's long-term flexibility and operating cost.

The three canonical layers are Infrastructure as a Service (IaaS), Platform as a Service (PaaS), and Software as a Service (SaaS), distinguished by where the "line" of provider responsibility sits in the stack.

### The Responsibility Stack

```mermaid
flowchart TB
    subgraph OnPrem["On-Premises (customer manages everything)"]
        A1[Application]
        A2[Data]
        A3[Runtime]
        A4[Middleware]
        A5[OS]
        A6[Virtualization]
        A7[Servers/Storage/Network]
        A8[Physical Facility]
    end

    subgraph IaaSStack["IaaS"]
        B1[Application - Customer]
        B2[Data - Customer]
        B3[Runtime - Customer]
        B4[Middleware - Customer]
        B5[OS - Customer]
        B6[Virtualization - Provider]
        B7[Servers/Storage/Network - Provider]
        B8[Physical Facility - Provider]
    end

    subgraph PaaSStack["PaaS"]
        C1[Application - Customer]
        C2[Data - Customer]
        C3[Runtime - Provider]
        C4[Middleware - Provider]
        C5[OS - Provider]
        C6[Virtualization - Provider]
        C7[Servers/Storage/Network - Provider]
        C8[Physical Facility - Provider]
    end

    subgraph SaaSStack["SaaS"]
        D1[Application - Provider]
        D2[Data - Shared]
        D3[Runtime - Provider]
        D4[Middleware - Provider]
        D5[OS - Provider]
        D6[Virtualization - Provider]
        D7[Servers/Storage/Network - Provider]
        D8[Physical Facility - Provider]
    end
```

### Layer-by-Layer Definitions

**IaaS (Infrastructure as a Service)**: The provider supplies virtualized compute, storage, and networking (virtual machines, block storage, VPCs/subnets). The customer installs and manages everything above the hypervisor: operating system, runtime, middleware, and application. Examples: AWS EC2, Azure Virtual Machines, Google Compute Engine.

For ERP, this means the customer (or their implementation partner) installs the ERP application software, the database engine, and all supporting middleware onto provisioned VMs — effectively self-hosting on rented infrastructure rather than owned hardware.

**PaaS (Platform as a Service)**: The provider additionally manages the OS, runtime, and middleware, exposing an application deployment target rather than raw infrastructure. The customer deploys application code/configuration and manages data, but does not patch operating systems or manage database server processes directly. Examples: AWS Elastic Beanstalk, Azure App Service, Google App Engine, Heroku; managed database services (AWS RDS, Azure Database for PostgreSQL) are a PaaS-layer pattern applied specifically to the data tier.

For a custom-built ERP/MRP system (such as a TypeScript/Fastify/PostgreSQL monorepo), PaaS is often the most relevant layer: the application code is custom, but the database engine, runtime environment, and OS patching are offloaded to a managed service.

**SaaS (Software as a Service)**: The provider manages the entire stack, including the application itself. The customer consumes a finished, multi-tenant (usually) software product via a browser or API, configuring it but not deploying custom code to the underlying runtime. Examples: NetSuite, SAP S/4HANA Cloud, Microsoft Dynamics 365, Odoo Online.

### Comparison Table

| Dimension | IaaS | PaaS | SaaS |
| --- | --- | --- | --- |
| Customer manages | OS, runtime, middleware, app, data | App code, configuration, data | Configuration, data only |
| Provider manages | Hardware, virtualization | + OS, runtime, middleware | + Application itself |
| Customization depth | Full (any software stack) | High (custom app code) | Low-to-moderate (config, extensions/scripting within vendor's framework) |
| Time to deploy | Slowest (build everything) | Moderate | Fastest (subscribe and configure) |
| Ops burden on customer | Highest | Moderate | Lowest |
| Typical ERP fit | Custom-built ERP, heavy legacy migration | Custom-built ERP with managed data/runtime layer | Commercial off-the-shelf ERP (NetSuite, Dynamics 365, SAP Cloud) |
| Upgrade responsibility | Customer-driven, customer-scheduled | Shared (platform patches auto; app upgrades customer-driven) | Vendor-driven, often mandatory/scheduled by vendor |
| Cost model | Infrastructure consumption (compute/storage/network) | Platform consumption + app hosting | Per-user/per-module subscription |

### Implications for ERP/MRP Architecture Decisions

**Customization vs. standardization trade-off**: SaaS ERP platforms typically constrain customization to configuration and vendor-sanctioned extension frameworks (e.g., SuiteScript for NetSuite, Power Platform/X++ extensions for Dynamics 365) to preserve the vendor's ability to apply upgrades across all tenants without breaking customer-specific code. A custom-built system on IaaS/PaaS has no such constraint but bears the full engineering cost of features a SaaS vendor would otherwise provide out of the box (multi-currency, tax engines, localization).

**Multi-tenancy**: Most SaaS ERPs are multi-tenant — many customers share the same application instance and underlying infrastructure, with logical (not physical) data isolation enforced by the application layer. This is what enables the vendor's cost efficiency and rapid feature rollout, but also means the customer has no control over upgrade timing and is subject to the vendor's security/isolation architecture. PaaS/IaaS deployments are typically single-tenant, giving the customer full control over both timing and isolation boundary, at the cost of bearing that operational responsibility directly.

**Upgrade cadence and control**: SaaS vendors push updates on their own schedule (often quarterly/continuous), which the customer generally cannot indefinitely defer. This trades control for reduced maintenance burden. Self-hosted (IaaS) or platform-hosted (PaaS) custom systems give the implementing organization full control over when and whether to adopt a new dependency version, framework upgrade, or feature — directly relevant to a system like a government LGU document management/MRP system where change management and testing windows may be constrained by procurement or compliance cycles.

**Data residency and sovereignty**: For government/public-sector systems, the physical and jurisdictional location of data matters for compliance. IaaS/PaaS from a major cloud provider typically allows explicit region selection (e.g., choosing a Southeast Asia region), giving the customer direct control over data residency. SaaS vendors vary in whether they offer region choice at all, or whether it depends on the specific plan/tier purchased. [Unverified] Specific data-residency guarantees and available regions differ by vendor and subscription tier and should be verified against current vendor documentation for any procurement decision, particularly one involving government data-handling requirements.

### Hybrid and Emerging Patterns

**Platform-as-a-Service for the data tier only**: A common practical pattern for custom ERP builds is to run application compute on IaaS (or a container orchestrator) while using a managed database service (PaaS) specifically for PostgreSQL — gaining automated backups, patching, and failover for the highest-risk component (the database) while retaining full control over application deployment.

**Containers and Kubernetes as a boundary case**: Container orchestration platforms (Kubernetes, especially managed variants like AWS EKS, Azure AKS, Google GKE) sit conceptually between IaaS and PaaS — the provider manages the underlying VM fleet and orchestration control plane, while the customer manages containerized application deployment, effectively a PaaS-like experience built on IaaS-level primitives.

**Function-as-a-Service (FaaS/Serverless)**: A further abstraction beyond PaaS, where the customer deploys individual functions (AWS Lambda, Azure Functions) rather than long-running application processes, and the provider handles all scaling and infrastructure. Relevant to specific MRP workloads like event-driven processing (see Real Time Analytics and Event Streaming) rather than the core transactional application.

### Decision Framework for MRP/ERP Deployment Model Selection

| Consideration | Favors SaaS | Favors PaaS/IaaS (custom build) |
| --- | --- | --- |
| Standard industry processes fit well | Yes | Less relevant |
| Deep, org-specific process requirements | Constrained by vendor framework | Fully supported |
| In-house engineering capacity | Not required | Required |
| Compliance/data residency requirements are unusual | May be hard to satisfy | Fully controllable |
| Time-to-value priority | Fast | Slower, but tailored |
| Long-term customization roadmap | Bounded by vendor extensibility | Unbounded |
| Total cost of ownership horizon | Lower short-term, recurring | Higher short-term (build), potentially lower long-term |

For a custom-built government LGU document management/MRP system, the typical rationale for a PaaS-oriented (or IaaS+managed-database) architecture over commercial SaaS ERP is process specificity (LGU workflows rarely map cleanly to commercial ERP templates), data sovereignty requirements, and the absence of per-seat SaaS licensing costs at scale — traded against the engineering investment of building and maintaining the application itself.

### Common Anti-Patterns

- **Treating "cloud" as a single undifferentiated category**: Conflating SaaS, PaaS, and IaaS in procurement or architecture discussions leads to mismatched expectations about who owns patching, uptime, and customization — these are materially different responsibility models, not interchangeable cloud deployment flavors.
- **Choosing IaaS by default without evaluating PaaS for the data tier**: Self-managing a production PostgreSQL instance (backups, failover, patching, replication) on raw IaaS when a managed database service is available often adds operational risk without a corresponding architectural benefit, unless there is a specific reason (cost at extreme scale, unusual configuration requirements) to self-manage.
- **Underestimating SaaS customization ceilings**: Committing to a SaaS ERP without validating that its extension framework can support a genuinely unusual business process, only to discover the constraint after go-live.
- **Ignoring exit costs**: SaaS and even PaaS commitments can create vendor lock-in (proprietary extension languages, data export limitations); this should be evaluated at selection time, not discovered at contract renewal.

**Related Topics**

- Multi-Tenancy Architecture Patterns: Shared Schema vs. Database-per-Tenant
- Managed Database Services: RDS, Cloud SQL, and Azure Database for PostgreSQL
- Kubernetes and Container Orchestration for Custom ERP Deployment
- Data Residency and Sovereignty Requirements in Public-Sector Systems
- Total Cost of Ownership (TCO) Modeling: SaaS Subscription vs. Custom Build
- Vendor Lock-In and Exit Strategy Planning for Cloud ERP