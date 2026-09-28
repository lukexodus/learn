## Cloud Service Models and Cost Structures


### Overview

Cloud service models — Infrastructure as a Service (IaaS), Platform as a Service (PaaS), and Software as a Service (SaaS) — define different points along a spectrum of managed responsibility, and each produces a distinct cost structure and Total Cost of Ownership (TCO) profile. Understanding these models and their cost mechanics is the foundational prerequisite for FinOps (Cloud Financial Operations) practice, since cost optimization strategies differ substantially depending on which service model, and which specific pricing mechanism within that model, an organization is consuming.

### The Cloud Service Model Spectrum

**Key Points**

- The three canonical service models differ in how much of the technology stack the cloud provider manages versus how much remains the customer's responsibility, and this responsibility split directly determines where cost is incurred and what levers the customer has to influence it.

| Layer | On-Premises | IaaS | PaaS | SaaS |
| --- | --- | --- | --- | --- |
| Application/Data | Customer | Customer | Customer | Provider |
| Runtime | Customer | Customer | Provider | Provider |
| Middleware | Customer | Customer | Provider | Provider |
| Operating System | Customer | Customer | Provider | Provider |
| Virtualization | Customer | Provider | Provider | Provider |
| Servers/Storage/Networking | Customer | Provider | Provider | Provider |

- Moving from IaaS toward SaaS shifts operational management burden (patching, scaling, availability) to the provider, but correspondingly reduces the customer's cost-optimization control — an IaaS customer can right-size individual virtual machines directly, while a SaaS customer's cost control is typically limited to user count and subscription tier selection.

### IaaS Cost Structure

**Key Points**

- IaaS cost is typically the most granular and controllable of the three models, billed by consumed resource units — compute instance-hours, storage volume, data transfer — giving the customer the most direct cost-optimization levers but also the most operational responsibility for achieving efficient utilization.

$$C_{IaaS} = \sum (C_{compute} + C_{storage} + C_{network/egress} + C_{managed\ services\ add\text{-}ons})$$

- Compute pricing within IaaS itself contains multiple purchasing mechanisms with substantially different unit economics: on-demand (highest per-unit cost, no commitment), reserved/committed-use (lower per-unit cost in exchange for a term commitment), and spot/preemptible (lowest cost, but subject to interruption) — this internal pricing structure is the core subject of the cloud cost optimization strategies covered in dedicated FinOps topics.

### PaaS Cost Structure

**Key Points**

- PaaS abstracts away infrastructure management (server provisioning, OS patching, runtime configuration), typically pricing based on application-level metrics — requests processed, compute/memory allocated to the managed runtime, database transactions, or storage consumed — rather than raw infrastructure units.
- [Inference] PaaS pricing is generally higher per unit of raw compute/storage than equivalent IaaS pricing, reflecting the value of the managed operational layer the provider delivers, but this premium is frequently offset by reduced internal operational labor cost (no need for in-house OS patching, runtime management, or infrastructure scaling engineering) — meaning a fair PaaS-vs-IaaS TCO comparison must include this labor cost differential, not just the raw infrastructure pricing difference.

### SaaS Cost Structure

**Key Points**

- SaaS cost structure was covered in depth under subscription licensing in the software licensing models discussion; within the cloud service model spectrum specifically, SaaS represents the fullest transfer of infrastructure, platform, and application management responsibility to the provider, with the customer's cost essentially reduced to a per-user or per-transaction subscription fee.
- SaaS eliminates nearly all the infrastructure and platform cost categories relevant to IaaS/PaaS (data center costs, hardware ownership, network/connectivity provisioning for the application's backend), but the customer retains responsibility for its own end-user access network connectivity and any integration cost connecting the SaaS application to other internal systems.

### Cost Structure Comparison Across Service Models (Diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 420">
<title>Cost and Control Trade-off Across Cloud Service Models (svg_diagram)</title>
<rect x="0" y="0" width="700" height="420" fill="#ffffff" />
<line x1="80" y1="360" x2="620" y2="360" stroke="#333" stroke-width="2" />
<text x="350" y="395" font-size="13" text-anchor="middle">On-Premises → IaaS → PaaS → SaaS</text>
<line x1="80" y1="360" x2="80" y2="60" stroke="#333" stroke-width="2" />
<text x="30" y="210" font-size="13" text-anchor="middle" transform="rotate(-90 30,210)">Relative Level</text>
<path d="M 80,80 L 620,320" fill="none" stroke="#2166ac" stroke-width="3" />
<text x="450" y="230" font-size="12" fill="#2166ac">Customer Cost Control/Granularity (declines)</text>
<path d="M 80,320 L 620,80" fill="none" stroke="#b2182b" stroke-width="3" />
<text x="450" y="140" font-size="12" fill="#b2182b">Provider-Managed Cost Transparency (rises)</text>
<circle cx="80" cy="80" r="4" fill="#2166ac" />
<circle cx="240" cy="150" r="4" fill="#2166ac" />
<circle cx="400" cy="220" r="4" fill="#2166ac" />
<circle cx="620" cy="320" r="4" fill="#2166ac" />
</svg>

### Consumption-Based Pricing Mechanics

**Key Points**

- Across all three service models, cloud pricing frequently combines multiple simultaneous billing dimensions rather than a single unit price — for example, a managed database service might bill for compute capacity, storage volume, backup storage, and data transfer as four separate line items, each with its own rate and scaling behavior.
- [Inference] This multi-dimensional billing structure means that total cloud cost can be difficult to predict from a single usage metric alone, and organizations frequently need dedicated cost visibility tooling (cloud provider billing consoles, third-party FinOps platforms) to decompose an aggregate bill into its cost-driving dimensions — a foundational capability requirement for effective cloud cost management, addressed further in dedicated FinOps topics.

**Example**

A simplified monthly cost breakdown for a mid-size cloud-hosted document management system component:

| Cost Dimension | Model | Monthly Cost |
| --- | --- | --- |
| Compute (application servers) | IaaS, on-demand instances | $1,850 |
| Managed database service | PaaS | $920 |
| Object storage (documents) | IaaS/PaaS storage service | $340 |
| Data transfer/egress | Consumption-based | $210 |
| Managed authentication service | PaaS/SaaS-like add-on | $95 |
| **Total Monthly Cloud Cost** |  | **$3,415** |

Each line item scales differently as usage grows — compute scales with processing demand, storage scales with document volume, egress scales with download/access frequency — meaning a single "cost per user" or "cost per document" heuristic can misrepresent the underlying cost drivers unless each dimension is modeled separately.

### Multi-Model (Hybrid) Architectures

**Key Points**

- Real-world cloud architectures frequently combine multiple service models simultaneously — an application might use IaaS virtual machines for custom compute workloads, PaaS managed databases for data storage, and SaaS tools for ancillary functions (e-signature, analytics) — meaning a complete cloud TCO estimate must aggregate cost across all service models the architecture actually uses rather than analyzing a single model in isolation.
- This hybrid pattern also means cost-optimization strategy must be applied per-component according to that component's specific service model, since the optimization levers available (reserved instances for IaaS compute vs. subscription tier negotiation for SaaS) differ substantially by model.

### Service Model Selection Flow

```mermaid
flowchart TD
    A[Assess Workload Requirements] --> B{Need for infrastructure-level control?}
    B -->|Yes, custom OS/runtime needs| C[IaaS: Direct infrastructure cost control]
    B -->|No, standard runtime sufficient| D{Need for application-level customization?}
    D -->|Yes, custom application logic| E[PaaS: Managed platform, application-level billing]
    D -->|No, standard business function| F[SaaS: Subscription-based, minimal infrastructure control]
    C --> G[Model Cost: compute, storage, network dimensions separately]
    E --> G
    F --> G
    G --> H[Aggregate Multi-Model Cost if Hybrid Architecture]
    H --> I[Apply Model-Specific Cost Optimization Levers]
```

### Integration with TCO and Make-or-Buy

**Key Points**

- The choice of cloud service model is itself a Make-or-Buy-style decision spectrum: IaaS represents the most "make" (the customer builds and operates most of the stack on provider-managed infrastructure), while SaaS represents the most "buy" (the customer consumes a fully managed application), with PaaS occupying an intermediate position — and the appropriate point on this spectrum depends on how much customization and control the specific workload requires versus how much operational labor cost the organization wants to avoid.
- Cost comparisons across service models must include the labor cost differential (infrastructure/platform management labor avoided by moving up the stack toward SaaS), not just the raw service pricing, consistent with the general IT TCO framework's emphasis on including indirect and labor costs alongside direct vendor pricing.
- For a government document management system project, the service model decision interacts directly with data residency, security, and compliance requirements — a PaaS or SaaS model may offer lower operational cost and labor burden, but the specific compliance posture and data handling terms of that managed service must be verified against government requirements, since these constraints may favor a particular service model regardless of the pure cost-optimization comparison.

**Conclusion**

Cloud service models — IaaS, PaaS, and SaaS — represent points along a spectrum of managed responsibility, and each produces a materially different cost structure: IaaS offers the most granular, controllable, but operationally demanding cost model, while SaaS offers the simplest, most predictable cost model at the expense of direct cost-optimization control. Because real architectures frequently combine multiple service models and multi-dimensional consumption-based billing, comprehensive cloud TCO analysis requires decomposing cost by both service model and billing dimension, and comparing labor cost differentials alongside raw service pricing. This foundational understanding of service model cost structures is the necessary basis for the cost optimization and FinOps governance practices covered in the remainder of this chapter.

**Related Topics**

- Cloud vs On-Premises TCO Modeling
- Cloud Cost Optimization and Reserved Capacity Strategies
- FinOps Governance and Cost Visibility Practices
- Software Licensing Models
- IT TCO Frameworks and Models
- Network and Connectivity Costs
- Multi-Cloud and Hybrid Cloud Cost Management