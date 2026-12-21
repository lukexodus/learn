## Cloud Service Models (IaaS, PaaS, SaaS, Serverless)


### Definition and Purpose

A **cloud service model** describes how much of the technology stack a cloud provider operates on the customer's behalf, and how much the customer still manages. The widely used reference definition comes from the NIST cloud computing definition (SP 800-145), which names three service models: **Infrastructure as a Service (IaaS)**, **Platform as a Service (PaaS)**, and **Software as a Service (SaaS)**. **Serverless** is not a separate NIST category. It is a widely used operating model that sits in or alongside PaaS, with Function as a Service (FaaS) as its best-known form.

The central idea is the **shared responsibility boundary**: moving from IaaS toward SaaS transfers more operational responsibility to the provider and reduces the customer's control and customization freedom.

**Key Points**

- Service models are a **spectrum of abstraction**, not rigid boxes. Real products often blend them.
- Each step up in abstraction trades **control** for **operational simplicity**.
- The customer is always responsible for its own **data, identities, and access configuration**, regardless of model.
- The right model is chosen **per workload**, not once per organization.

### Why It Matters for Digital Maturity & Sustainability

| Concern | How service model choice affects it |
| --- | --- |
| Digital maturity | Higher-abstraction models let teams spend effort on business capability instead of undifferentiated operations such as patching and capacity management. |
| Modernization sequencing | Service models define the target states for migration strategies (rehost, replatform, refactor, replace). |
| Cost structure | Models shift spending from capital expenditure toward usage-based operating expenditure, with different cost behavior at different utilization levels. |
| Sustainability | Shared, multi-tenant platforms can achieve higher hardware utilization than dedicated on-premises servers. [Inference] This can reduce energy and embodied-carbon impact per unit of work, but results depend on provider efficiency, region energy mix, and workload behavior. |
| Skills and workforce | Operating responsibility moves from infrastructure administration toward architecture, integration, security configuration, and cost governance. |
| Risk and compliance | Provider concentration, data residency, and exit options become governance topics. |

### Core Concepts

#### Essential Cloud Characteristics (NIST)

1. On-demand self-service
2. Broad network access
3. Resource pooling (multi-tenancy)
4. Rapid elasticity
5. Measured service

#### Deployment Models (Context)

Service models are distinct from deployment models. **Deployment** describes where and for whom the cloud runs: public, private, community, or hybrid. A workload can use any service model on any deployment model.

### The Responsibility Stack

The classic way to compare models is by the layers each party manages. Layers from top to bottom: application, data, runtime, middleware, operating system, virtualization, servers, storage, networking, physical facilities.

| Layer | On-premises | IaaS | PaaS | Serverless (FaaS) | SaaS |
| --- | --- | --- | --- | --- | --- |
| Data and access governance | Customer | Customer | Customer | Customer | Customer |
| Application logic / configuration | Customer | Customer | Customer | Customer | Customer (configuration only) |
| Application runtime and scaling | Customer | Customer | Provider (customer tunes) | Provider | Provider |
| Middleware | Customer | Customer | Provider | Provider | Provider |
| Operating system | Customer | Customer | Provider | Provider | Provider |
| Virtualization | Customer | Provider | Provider | Provider | Provider |
| Servers, storage, network | Customer | Provider | Provider | Provider | Provider |
| Physical facilities | Customer | Provider | Provider | Provider | Provider |

The exact split varies by product and provider. Verify each service's documented shared responsibility model before assuming where a duty lies.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 800 420" width="800" height="420" font-family="Arial, Helvetica, sans-serif">
<rect width="800" height="420" fill="#ffffff" />
<text x="400" y="26" font-size="16" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Responsibility Spectrum by Service Model (svg_diagram)</text>
<text x="130" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">On-premises</text>
<text x="270" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">IaaS</text>
<text x="410" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">PaaS</text>
<text x="550" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">Serverless</text>
<text x="690" y="62" font-size="13" font-weight="bold" text-anchor="middle" fill="#1a1a1a">SaaS</text>

<rect x="60" y="75" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="75" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="340" y="75" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="480" y="75" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="620" y="75" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<text x="130" y="100" font-size="12" text-anchor="middle" fill="#1a1a1a">Application</text>
<text x="270" y="100" font-size="12" text-anchor="middle" fill="#1a1a1a">Application</text>
<text x="410" y="100" font-size="12" text-anchor="middle" fill="#1a1a1a">Application</text>
<text x="550" y="100" font-size="12" text-anchor="middle" fill="#1a1a1a">Function code</text>
<text x="690" y="100" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>

<rect x="60" y="120" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="120" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="340" y="120" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="480" y="120" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="620" y="120" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<text x="130" y="145" font-size="12" text-anchor="middle" fill="#1a1a1a">Data</text>
<text x="270" y="145" font-size="12" text-anchor="middle" fill="#1a1a1a">Data</text>
<text x="410" y="145" font-size="12" text-anchor="middle" fill="#1a1a1a">Data</text>
<text x="550" y="145" font-size="12" text-anchor="middle" fill="#1a1a1a">Data</text>
<text x="690" y="145" font-size="12" text-anchor="middle" fill="#1a1a1a">Data + config</text>

<rect x="60" y="165" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="165" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="340" y="165" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="480" y="165" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="620" y="165" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<text x="130" y="190" font-size="12" text-anchor="middle" fill="#1a1a1a">Runtime / Middleware</text>
<text x="270" y="190" font-size="12" text-anchor="middle" fill="#1a1a1a">Runtime / Middleware</text>
<text x="410" y="190" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="550" y="190" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="690" y="190" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>

<rect x="60" y="210" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="210" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="340" y="210" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="480" y="210" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="620" y="210" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<text x="130" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Operating system</text>
<text x="270" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Operating system</text>
<text x="410" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="550" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="690" y="235" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>

<rect x="60" y="255" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="255" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="340" y="255" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="480" y="255" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="620" y="255" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<text x="130" y="280" font-size="12" text-anchor="middle" fill="#1a1a1a">Virtualization</text>
<text x="270" y="280" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="410" y="280" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="550" y="280" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="690" y="280" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>

<rect x="60" y="300" width="140" height="40" fill="#bbdefb" stroke="#1565c0" />
<rect x="200" y="300" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="340" y="300" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="480" y="300" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<rect x="620" y="300" width="140" height="40" fill="#ffe0b2" stroke="#ef6c00" />
<text x="130" y="325" font-size="12" text-anchor="middle" fill="#1a1a1a">Servers / Storage / Net</text>
<text x="270" y="325" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="410" y="325" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="550" y="325" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<text x="690" y="325" font-size="12" text-anchor="middle" fill="#1a1a1a">Provider</text>
<rect x="150" y="372" width="16" height="16" fill="#bbdefb" stroke="#1565c0" />
<text x="174" y="385" font-size="12" fill="#1a1a1a">Customer manages</text>
<rect x="330" y="372" width="16" height="16" fill="#ffe0b2" stroke="#ef6c00" />
<text x="354" y="385" font-size="12" fill="#1a1a1a">Provider manages</text>
</svg>

### Infrastructure as a Service (IaaS)

**Definition.** The provider supplies fundamental compute, storage, and networking resources on demand, usually as virtual machines, block or object storage, and virtual networks. The customer chooses and manages the operating system, middleware, runtime, and applications.

**Typical building blocks**

- Virtual machines and bare-metal instances
- Block, file, and object storage
- Virtual networks, subnets, load balancers, firewalls, and gateways
- Managed identity and key management primitives
- Images, snapshots, and auto-scaling groups

**Strengths**

- Maximum control over operating system, network topology, and software stack
- Closest fit for lift-and-shift of existing applications
- Supports specialized or legacy software that needs specific OS or kernel behavior

**Limitations**

- The customer still patches, hardens, monitors, and backs up the OS and middleware
- Idle capacity is still billed if resources are left running
- Higher operational skill requirements

**Best-fit workloads.** Legacy applications, custom or licensed software with OS dependencies, lift-and-shift migrations, and workloads needing fine-grained network control.

### Platform as a Service (PaaS)

**Definition.** The provider supplies a managed platform on which the customer deploys applications built with supported languages, frameworks, and tools. The customer controls the application and its configuration but does not manage the underlying servers, operating system, or runtime patching.

**Typical building blocks**

- Managed application hosting (web apps, APIs)
- Managed container orchestration platforms
- Managed relational and NoSQL databases
- Managed messaging, caching, and search
- Integrated build, deploy, and observability services

**Strengths**

- Faster delivery because environments, scaling, and patching are handled by the provider
- Built-in deployment, scaling, and monitoring features
- Lower operational burden than IaaS

**Limitations**

- Constrained to supported runtimes, versions, and configuration options
- Greater **vendor coupling** when proprietary features are used
- Less control over low-level performance tuning

**Best-fit workloads.** New web and API applications, containerized microservices on managed platforms, and data services where operating the engine adds no business value.

### Software as a Service (SaaS)

**Definition.** The provider delivers a complete application over the network, typically via a browser or API. The customer configures the application and manages its own users, data, and integrations, but does not manage the application code or infrastructure.

**Typical examples (by category).** Email and collaboration suites, customer relationship management, human resources and payroll, document and records management, service desk, and analytics platforms.

**Strengths**

- Fastest time to value and the lowest operational burden
- Provider handles upgrades, availability, and security of the application stack
- Subscription pricing is often predictable per user or per unit

**Limitations**

- Limited customization beyond configuration, extension points, and APIs
- Data portability and export capability vary and must be verified
- Dependence on vendor roadmap, pricing, and availability
- Data residency and compliance obligations still rest with the customer as data controller

**Best-fit workloads.** Commodity business functions where differentiation is low, such as email, HR, and finance, plus standardized industry applications.

### Serverless

**Definition.** Serverless refers to services where the provider fully manages capacity provisioning and scaling, the customer does not manage servers or instances, and billing follows actual usage (often per request, per execution duration, or per unit of data) with the ability to scale to zero. The name does not mean no servers exist. It means the customer does not manage them.

**Two common forms**

| Form | Description | Examples of the pattern |
| --- | --- | --- |
| **Function as a Service (FaaS)** | Event-triggered functions run in short-lived, provider-managed execution environments. | Functions triggered by HTTP requests, queue messages, file uploads, or schedules |
| **Backend as a Service (BaaS) / managed serverless services** | Fully managed services consumed through APIs with no capacity management. | Managed object storage, serverless databases, managed queues, authentication services |

A third pattern, **serverless containers**, runs customer-supplied container images on provider-managed capacity with scale-to-zero behavior.

**Strengths**

- No capacity planning and no idle server management
- Fine-grained, usage-based billing, which can be economical for spiky or low-volume workloads
- Event-driven integration with other managed services
- [Inference] Scaling to zero can reduce wasted idle compute and therefore energy use, though the net effect depends on invocation patterns and provider infrastructure efficiency.

**Limitations**

- **Cold starts**: the first invocation after idle may incur additional latency. Behavior varies by provider, runtime, and configuration.
- **Execution limits**: maximum duration, memory, payload size, and concurrency limits apply and differ by provider.
- **Statelessness**: functions must externalize state to databases, caches, or storage.
- **Observability and debugging** are harder across many small, distributed functions.
- **Vendor coupling**: event formats, triggers, and deployment descriptors are often provider-specific.
- Costs can exceed always-on alternatives for sustained high-volume workloads.

**Best-fit workloads.** Event processing, scheduled jobs, lightweight APIs, data transformation pipelines, webhooks, and workloads with unpredictable or intermittent traffic.

#### Example: Serverless Function

A minimal HTTP-triggered function in Python. The handler signature and event shape shown here follow a common function-platform convention, and exact signatures vary by provider.

```python
import json


def handler(event, context):
    """Return a greeting. Stateless: no data is kept between invocations."""
    params = event.get("queryStringParameters") or {}
    name = params.get("name", "world")
    body = {"message": f"Hello, {name}"}
    return {
        "statusCode": 200,
        "headers": {"Content-Type": "application/json"},
        "body": json.dumps(body),
    }
```

**Output**

Invoking the function with the query parameter `name=Manila` produces:

```json
{"message": "Hello, Manila"}
```

### Side-by-Side Comparison

| Dimension | IaaS | PaaS | Serverless | SaaS |
| --- | --- | --- | --- | --- |
| Unit of consumption | VM, disk, network | Application / managed service | Function invocation / request | User or subscription |
| Customer control | Highest | Medium | Low–medium | Lowest |
| Operational burden | High | Medium | Low | Lowest |
| Scaling | Customer configures | Platform assisted | Automatic, to zero | Provider managed |
| Billing basis | Provisioned time or capacity | Provisioned or usage-based tiers | Actual usage | Seats or usage tiers |
| Portability | Highest | Medium | Lower | Lowest (data export dependent) |
| Time to value | Slowest | Fast | Fast | Fastest |
| Customization | Full | Within platform limits | Within function limits | Configuration and APIs |
| Typical owner of ops | Infrastructure / DevOps team | Platform / DevOps team | Development team | Business owner plus IT governance |

### Related and Extended Models

The "as a Service" family extends beyond the NIST three. These names are industry conventions, and definitions vary by vendor.

| Model | Meaning |
| --- | --- |
| **CaaS** (Containers as a Service) | Managed container orchestration and runtime |
| **DBaaS** (Database as a Service) | Managed database engines |
| **FaaS** | Event-driven functions (the compute form of serverless) |
| **BaaS** | Managed backend capabilities such as authentication and storage |
| **DaaS** | Desktop as a Service, or Data as a Service, depending on context |
| **XaaS** | Umbrella term for anything delivered as a service |

### Decision Framework

Selecting a service model is a per-workload decision. A practical approach is to ask:

1. **Is the function a commodity?** If yes, prefer SaaS and configure instead of building.
2. **Is the workload differentiating?** If yes, build on PaaS or serverless to focus effort on business logic.
3. **Does it require OS-level or network-level control?** If yes, use IaaS or managed containers.
4. **Is traffic spiky or event-driven?** Favor serverless.
5. **Is traffic steady and high-volume?** Compare always-on PaaS or IaaS cost with serverless cost.
6. **What are the data residency, compliance, and exit requirements?** Verify them before committing.

```mermaid
flowchart TD
    A[New workload] --> B{Commodity business function?}
    B -- Yes --> C[SaaS]
    B -- No --> D{Needs OS or network level control?}
    D -- Yes --> E[IaaS or managed containers]
    D -- No --> F{Event-driven or spiky traffic?}
    F -- Yes --> G[Serverless]
    F -- No --> H[PaaS]
```

### Cost Reasoning

A simplified break-even comparison between an always-on resource and a per-request serverless model helps frame the discussion. Let $C_f$ be the fixed monthly cost of an always-on instance, $c_r$ the serverless cost per request (including compute duration), and $N$ the monthly request count. Serverless is cheaper when:

$$N \cdot c_r < C_f \quad\Longleftrightarrow\quad N < \frac{C_f}{c_r}$$

**Example**

Assume an always-on instance costing $40 per month and a serverless cost of $0.000004 per request, in illustrative figures only. The break-even point is:

$$N^* = \frac{40}{0.000004} = 10{,}000{,}000 \text{ requests per month}$$

Below about 10 million requests per month, the serverless option would be cheaper under these assumptions. Above that, the always-on instance would be cheaper. Real prices differ by provider, region, memory size, and duration, and the model ignores free tiers, data transfer, and operational labor, so recompute using current price lists.

### Security and Shared Responsibility

| Area | IaaS | PaaS | Serverless | SaaS |
| --- | --- | --- | --- | --- |
| OS and runtime patching | Customer | Provider | Provider | Provider |
| Application code security | Customer | Customer | Customer | Provider |
| Identity and access management | Customer | Customer | Customer | Customer |
| Data classification and protection | Customer | Customer | Customer | Customer |
| Network controls | Customer | Shared | Mostly provider, customer configures access | Provider |
| Compliance evidence | Shared | Shared | Shared | Shared (customer remains accountable for its data) |

**Key Points**

- **Misconfiguration** (open storage, over-permissive roles) remains a leading cause of cloud incidents in all models. [Inference] The proportion varies by report and year.
- Enforce **least privilege**, encryption at rest and in transit, and centralized logging in every model.
- Review provider attestations (for example, independent audit reports) as inputs, not as substitutes for customer controls.

### Modernization Path Mapping

Cloud service models connect to common migration strategies:

| Strategy | Typical target model | Notes |
| --- | --- | --- |
| Rehost (lift and shift) | IaaS | Fastest, least change, limited optimization |
| Replatform | PaaS or managed containers | Swap components for managed services with limited code change |
| Refactor / rearchitect | PaaS and serverless | Redesign for cloud-native scaling and event-driven patterns |
| Replace | SaaS | Retire a custom or legacy application in favor of a commodity product |
| Retain / Retire | Not applicable | Keep on-premises or decommission |

Applying this per capability or per application, for example using a portfolio disposition model, keeps decisions explicit and prioritized.

### Sustainability Considerations

- **Utilization**: Multi-tenant platforms can pool demand across customers, which can raise average hardware utilization compared with isolated servers. [Inference] The actual benefit depends on the provider and the baseline being compared.
- **Right-sizing and scale-to-zero**: Avoiding idle over-provisioned instances reduces wasted energy in any model. Serverless and managed scaling make this easier.
- **Region selection**: Regions differ in electricity carbon intensity, and provider tooling for carbon reporting varies. Treat reported figures as estimates and verify methodology.
- **Lifecycle**: Shared infrastructure may reduce the number of physical devices a customer organization needs to procure, but embodied carbon accounting remains complex.
- **Rebound risk**: Easy provisioning can increase total consumption if governance is weak.

A simple intensity estimate for a workload's operational emissions is:

$$\text{Emissions} = E \times \text{PUE} \times CI$$

where $E$ is the IT equipment energy used (kWh), $\text{PUE}$ is the facility's Power Usage Effectiveness, and $CI$ is the grid carbon intensity (kg CO₂e per kWh). Inputs for provider-run infrastructure are often estimated or reported at an aggregate level, so treat the result as approximate.

### Governance and FinOps Practices

- **Tagging and ownership**: Every resource or service has an owner, environment, and cost center tag.
- **Budgets and alerts**: Set spending thresholds and anomaly detection.
- **Policy as code**: Enforce approved regions, services, and configurations through automated guardrails.
- **Exit planning**: Document data export paths, dependencies on proprietary features, and the effort to migrate away.
- **Service catalog**: Maintain approved services per model so teams choose consistently.
- **Review cadence**: [Inference] A quarterly review of cost, utilization, and architecture fit is a reasonable starting point, to be adjusted to workload volatility.

### Common Pitfalls

| Pitfall | Symptom | Remedy |
| --- | --- | --- |
| Lift-and-shift without optimization | Cloud costs exceed on-premises costs | Right-size, schedule shutdowns, and plan a follow-up replatform |
| Assuming the provider secures everything | Exposed data or over-permissive access | Document the shared responsibility split per service |
| Over-customizing SaaS | Upgrades break extensions; vendor lock-in deepens | Prefer configuration and standard APIs |
| Serverless for every workload | Long-running or high-throughput jobs become costly or hit limits | Match the model to traffic and duration patterns |
| Ignoring data egress and exit costs | Surprise charges and migration difficulty | Model data transfer and portability early |
| Shadow SaaS | Unmanaged applications hold organizational data | Discovery, procurement controls, and an approved catalog |
| Single-model thinking | One model forced onto all workloads | Decide per workload using a documented framework |

**Conclusion**

IaaS, PaaS, SaaS, and serverless represent different points on a control-versus-convenience spectrum. IaaS maximizes control and carries the highest operational load. PaaS and serverless move runtime management to the provider so teams can focus on application logic. SaaS delivers complete capability with the least effort and the least customization. For digital maturity, the goal is to choose the highest practical level of abstraction for each workload while retaining clear ownership of data, identity, cost, and exit strategy. For sustainability, higher abstraction can support better utilization and less idle capacity, but the benefits depend on provider efficiency and on disciplined governance rather than being guaranteed by the model itself.

**Related Topics**

- Cloud deployment models (public, private, hybrid, multi-cloud)
- Shared responsibility model and cloud security posture management
- Cloud migration strategies (the "R" frameworks) and application portfolio rationalization
- Containers, Kubernetes, and container-as-a-service platforms
- Event-driven architecture and serverless design patterns
- Microservices and domain-driven design
- FinOps and cloud cost management
- Green software engineering and cloud carbon accounting
- Infrastructure as Code and policy as code
- Vendor lock-in, portability, and exit strategy planning