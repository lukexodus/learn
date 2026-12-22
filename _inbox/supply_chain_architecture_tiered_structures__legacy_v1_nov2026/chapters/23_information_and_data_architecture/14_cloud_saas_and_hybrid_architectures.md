## Cloud, SaaS and Hybrid Architectures


### Introduction and Scope

A **tiered supply chain structure** is a network in which an original equipment manufacturer (OEM) or brand owner buys from Tier-1 suppliers, who buy from Tier-2 suppliers, who in turn buy from Tier-3 suppliers and raw-material producers. Each tier is usually a separate legal entity with its own systems, budgets, and IT maturity. A global OEM may run a large ERP estate and a platform engineering team, while a Tier-3 material producer may run on spreadsheets and email.

**Cloud computing** is a model for on-demand network access to a shared pool of configurable computing resources. **Software as a Service (SaaS)** is the service model in which the provider runs the entire application stack and the customer consumes the application. A **hybrid architecture** combines two or more environments (for example on-premises or private infrastructure, public cloud, SaaS, and edge systems at plants and warehouses) and integrates them so that they operate as one logical system.

In a tiered supply chain these architectures decide four things:

1. **Where each tier's systems run**, and who is responsible for operating and securing them.
2. **How tiers connect**, since every integration crosses a legal and organizational boundary.
3. **Where data lives and who can reach it**, which carries residency, sovereignty, and confidentiality consequences.
4. **How the network behaves under failure, peak load, and change**, since dependence on shared platforms creates correlated risk.

This topic covers service and deployment models, shared responsibility, a hybrid reference architecture, multi-enterprise integration patterns by supplier maturity, multi-tenancy, data architecture, security, resilience mathematics, cost modeling, portability and regulation, migration, governance, and a worked example.

> This material is educational and not legal advice. Provider features, regulatory dates, and certification schemes change. Verify them against current official sources. Behavior of code and configuration examples may vary by environment.

**Key Points**

- Supply chains rarely fit a single deployment model. **Hybrid is the normal state**, because plants need local operation, regulated data may need local residency, and partner-facing collaboration benefits from elastic, multi-tenant services.
- The cloud is not one decision. It is a set of **placement decisions per workload**, driven by latency, data class, partner exposure, demand variability, and coupling to legacy systems.
- Integration across tiers must be **graded by supplier maturity**. A single required integration method excludes the smallest suppliers and degrades data coverage.
- Cloud and SaaS shift operational responsibility but **never shift accountability** for data, identity, or access configuration.
- Availability, cost, and risk compose across chained services. Many independent-looking SaaS products share a small number of underlying infrastructure providers, so failures can be correlated.

### Core Terminology

| Term | Definition | Supply Chain Example |
| --- | --- | --- |
| Cloud computing | On-demand, self-service, network-accessible, pooled, elastic, metered computing (the five essential characteristics in NIST SP 800-145) | Elastic compute for peak-season demand planning |
| IaaS | Provider supplies virtualized compute, storage, and network. Customer manages OS and above | Hosting a custom routing engine on rented virtual machines |
| PaaS | Provider supplies the runtime and managed services. Customer manages application and data | Managed database and event streaming for a visibility platform |
| SaaS | Provider supplies the complete application. Customer configures and uses it | Cloud transportation management or supplier portal |
| Multi-tenancy | Multiple customers share one platform instance with logical isolation | Many suppliers sharing one visibility network |
| Public cloud | Infrastructure open to many customers and operated by a provider | Hyperscale cloud region |
| Private cloud | Cloud infrastructure dedicated to one organization | OEM-run virtualized platform in its own data center |
| Community cloud | Infrastructure shared by organizations with common concerns | Industry consortium platform |
| Hybrid cloud | Composition of distinct cloud or on-premises environments bound by technology that enables portability of data and applications | ERP on-premises, analytics in public cloud |
| Multi-cloud | Use of more than one public cloud provider | Visibility on one provider, supplier portal on another |
| Edge computing | Processing close to where data is produced | Gateway at a plant buffering machine events |
| iPaaS | Cloud platform for building and running integrations | Managed flows between supplier systems and OEM ERP |
| B2B network | Multi-tenant platform connecting many trading partners with one-to-many onboarding | EDI and API exchange network |
| Control tower | Platform that unifies multi-source supply chain events into one view | Inbound visibility across carriers and suppliers |
| Data residency | Physical or geographic location where data is stored and processed | Personal data kept in-country |
| Data sovereignty | Legal jurisdiction and operational control over data | Provider access restricted to jurisdiction-resident staff |
| Landing zone | Pre-configured, governed cloud environment baseline | Standard account structure with network, identity, and logging controls |
| BYOK / HYOK | Bring your own key or hold your own key. Customer controls encryption keys | Keys in a customer-operated hardware security module |
| RPO / RTO | Recovery point objective (tolerable data loss) and recovery time objective (tolerable downtime) | RPO 5 minutes, RTO 1 hour for order orchestration |
| Exit plan | Documented, tested approach to leave a provider | Export format, migration path, and transition support |

### Service Models Mapped to Supply Chain Functions

| Model | What the Customer Manages | Typical Supply Chain Use | Strengths | Limitations |
| --- | --- | --- | --- | --- |
| IaaS | OS, middleware, runtime, application, data | Custom optimization engines, legacy ERP re-hosting, specialized workloads | Control, lift-and-shift friendly | Customer carries patching, scaling, and security of the stack |
| PaaS | Application, data, configuration | Visibility platforms, partner APIs, event streaming, analytics | Fast build, managed scaling | Platform coupling, service-specific skills |
| SaaS | Configuration, users, data | Planning, TMS, WMS, procurement, supplier collaboration, quality | Fast deployment, provider-run operations, continuous updates | Limited customization, vendor release cadence, data portability dependence |
| Function as a Service / serverless | Function code and triggers | Event handlers, webhook processors, lightweight transformations | Pay per use, elastic | Cold starts, execution limits, debugging complexity |
| Business Process as a Service | Process inputs and governance | Managed freight audit, managed supplier onboarding | Outsources process operation | Process opacity, switching cost |
| Data as a Service | Consumption | Market, risk, and location data feeds | No data collection burden | Licensing limits and quality dependence |

#### Shared Responsibility

Operational responsibility shifts toward the provider as the model moves from IaaS to SaaS. Accountability for **data**, **user identity**, and **access configuration** stays with the customer in every model.

| Layer | On-Premises | IaaS | PaaS | SaaS |
| --- | --- | --- | --- | --- |
| Facilities, hardware, hypervisor | Customer | Provider | Provider | Provider |
| Network infrastructure | Customer | Provider (virtual network config by customer) | Provider | Provider |
| Operating system | Customer | Customer | Provider | Provider |
| Runtime and middleware | Customer | Customer | Provider | Provider |
| Application code | Customer | Customer | Customer | Provider |
| Application configuration | Customer | Customer | Customer | Customer |
| User identities and access policy | Customer | Customer | Customer | Customer |
| Data classification and protection choices | Customer | Customer | Customer | Customer |
| Legal accountability for data | Customer | Customer | Customer | Customer |

**Key Points**

- Most SaaS incidents that involve customer data trace to **configuration and identity** (over-permissive sharing, weak authentication, orphaned supplier accounts), which sit on the customer side of the line.
- In multi-tier networks, each tier's choice of model affects the others, because a weakly configured supplier SaaS tenant can expose shared data.

### Deployment Models and Fit

| Deployment | Description | Fit in Supply Chains | Watch-outs |
| --- | --- | --- | --- |
| On-premises | Customer-owned infrastructure | Plant systems, latency-critical control, legacy ERP | Capital cost, scaling limits, ageing hardware |
| Private cloud | Dedicated cloud-style platform | Regulated data, sensitive intellectual property | Operations burden, may lack hyperscale services |
| Public cloud | Provider-operated shared infrastructure | Analytics, partner collaboration, elastic workloads | Residency, sovereignty, concentration risk |
| Community cloud | Shared by an industry group | Sector platforms and data ecosystems | Governance complexity |
| Hybrid cloud | Integrated mix of the above | Typical end state for large enterprises and their suppliers | Integration complexity, security perimeter blur |
| Multi-cloud | More than one public provider | Avoiding single-provider dependency, best-of-breed services | Skill spread, duplicated tooling, egress costs |
| Edge | Local processing close to the source | Plants, warehouses, vehicles, ports | Fleet management, security of distributed devices |
| Sovereign cloud | Cloud with jurisdictional and operational control assurances | Regulated or public-sector-linked supply chains | Cost, reduced service breadth. Assurance claims vary by offering |

### The Supply Chain Application Landscape

| Application Domain | Typical Home | Why |
| --- | --- | --- |
| ERP core (finance, inventory, orders) | On-premises, private cloud, or cloud ERP | Heavy customization and regulatory data |
| Demand and supply planning | SaaS or public cloud | Compute-intensive, bursty, multi-source data |
| Procurement and supplier collaboration | SaaS | External users, one-to-many onboarding |
| Transportation management | SaaS or hybrid | Carrier connectivity, variable demand |
| Warehouse management | Hybrid (edge plus cloud) | Local scanning latency with central coordination |
| Manufacturing execution and control | On-premises or edge | Real-time operation and OT constraints |
| Supply chain visibility and control tower | SaaS or public cloud | Many-source event aggregation |
| Quality and traceability | Hybrid | Plant data capture with central genealogy |
| EDI and B2B gateway | Managed B2B network or iPaaS | Partner connectivity at scale |
| IoT and telemetry | Edge plus cloud | Local buffering with central analytics |
| Analytics and AI | Public cloud data platform | Elastic storage and compute |

### Hybrid Reference Architecture

A practical hybrid supply chain architecture has five layers:

1. **Edge and plant layer.** Operational technology (OT) systems, scanners, gateways, and local compute that must keep working when the network is down.
2. **Private core.** ERP core, regulated or restricted data, legacy and heavily customized systems, and key management.
3. **Cloud and SaaS layer.** Planning, visibility, collaboration, analytics, and the shared data platform.
4. **Integration and data fabric layer.** API management, event streaming, iPaaS, master data, and metadata catalog that tie the other layers together.
5. **Partner access layer.** Portal, APIs, EDI, file transfer, B2B network connectivity, and identity federation for suppliers and customers.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 860 565" width="860" height="565" role="img" aria-labelledby="hybtitle hybdesc">
<title id="hybtitle">Hybrid Supply Chain Reference Architecture (svg_diagram)</title>
<desc id="hybdesc">Trading partners connect through a B2B gateway to a hybrid core made of public cloud and SaaS, an integration and data fabric layer, and a private on-premises core. Secure connectivity links the core to edge and plant systems.</desc>
<rect width="860" height="565" fill="#ffffff" />
<text x="430" y="24" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Hybrid Supply Chain Reference Architecture (svg_diagram)</text>
<rect x="40" y="40" width="780" height="46" rx="8" fill="#eaf1fb" stroke="#3b5b92" stroke-width="1.5" />
<text x="430" y="68" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#1d2f52">Trading partners: OEM, Tier-1, Tier-2, Tier-3, carriers, customers</text>
<line x1="430" y1="88" x2="430" y2="108" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<rect x="40" y="110" width="780" height="54" rx="8" fill="#f2f2f2" stroke="#666666" stroke-width="1.5" />
<text x="430" y="134" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#222222">Partner access and B2B gateway</text>
<text x="430" y="152" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222">Portal, APIs, EDI over AS2, SFTP, B2B network connection, identity federation</text>
<line x1="160" y1="166" x2="160" y2="186" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="430" y1="166" x2="430" y2="186" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="700" y1="166" x2="700" y2="186" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<rect x="40" y="188" width="240" height="130" rx="8" fill="#e8f6ec" stroke="#2c7a43" stroke-width="1.5" />
<text x="160" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#164a27">Public cloud and SaaS</text>
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="160" y="236">SaaS: planning, visibility, SRM, TMS</tspan><tspan x="160" y="256">Cloud data platform (lakehouse)</tspan><tspan x="160" y="276">Analytics and AI services</tspan><tspan x="160" y="296">Elastic, multi-tenant, external users</tspan></text>
<rect x="310" y="188" width="240" height="130" rx="8" fill="#f1ebfa" stroke="#6a45a8" stroke-width="1.5" />
<text x="430" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#3a2366">Integration and data fabric</text>
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="430" y="236">iPaaS and API management</tspan><tspan x="430" y="256">Event streaming and queues</tspan><tspan x="430" y="276">Master data and data catalog</tspan><tspan x="430" y="296">Policy, monitoring, audit logs</tspan></text>
<rect x="580" y="188" width="240" height="130" rx="8" fill="#fdf2e0" stroke="#b36b00" stroke-width="1.5" />
<text x="700" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#5a3600">Private core (on-premises)</text>
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="700" y="236">ERP core and regulated data</tspan><tspan x="700" y="256">Legacy and customized systems</tspan><tspan x="700" y="276">Key management (HSM)</tspan><tspan x="700" y="296">Residency-restricted workloads</tspan></text>
<line x1="282" y1="253" x2="308" y2="253" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="552" y1="253" x2="578" y2="253" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="160" y1="320" x2="160" y2="342" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="430" y1="320" x2="430" y2="342" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<line x1="700" y1="320" x2="700" y2="342" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<rect x="40" y="344" width="780" height="54" rx="8" fill="#fff8e1" stroke="#a07800" stroke-width="1.5" />
<text x="430" y="368" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" font-weight="bold" fill="#4d3b00">Secure connectivity and trust boundary</text>
<text x="430" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#4d3b00">Private links, VPN, zero-trust access, IT and OT segmentation, centralized logging</text>
<line x1="430" y1="400" x2="430" y2="420" stroke="#333333" stroke-width="1.5" marker-start="url(#hybarr)" marker-end="url(#hybarr)" />
<rect x="40" y="422" width="780" height="104" rx="8" fill="#ffffff" stroke="#666666" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="430" y="441" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#222222">Edge and plant layer: keeps operating if the cloud link fails</text>
<rect x="60" y="456" width="230" height="56" rx="8" fill="#fdf2e0" stroke="#b36b00" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="175" y="478" font-weight="bold" font-size="12">Plant MES and SCADA (OT)</tspan><tspan x="175" y="496">production and quality events</tspan></text>
<rect x="315" y="456" width="230" height="56" rx="8" fill="#fdf2e0" stroke="#b36b00" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="430" y="478" font-weight="bold" font-size="12">Warehouse edge</tspan><tspan x="430" y="496">scanners, local WMS services</tspan></text>
<rect x="570" y="456" width="230" height="56" rx="8" fill="#fdf2e0" stroke="#b36b00" />
<text text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#222222"><tspan x="685" y="478" font-weight="bold" font-size="12">Gateways and IoT</tspan><tspan x="685" y="496">store-and-forward buffering</tspan></text>
<text x="40" y="552" font-family="Arial, sans-serif" font-size="11" fill="#444444">Bidirectional arrows: data and control flow. OT networks reach the cloud only through segmented gateways.</text>
</svg>

#### Workload Placement Policy

Placement should be expressed as rules that can be reviewed and automated, not as one-off decisions. The policy below is illustrative.

```yaml
placement_policy:
  version: 1.0.0
  rules:
    - workload_class: plant-control
      conditions: { latency_ms_max: 20, ot_dependency: true }
      placement: edge-or-onprem
      sync_to_cloud: store-and-forward
    - workload_class: regulated-data
      conditions: { data_residency: [PH, EU], classification: restricted }
      placement: regional-private-or-sovereign
      key_control: customer-managed-hsm
    - workload_class: partner-collaboration
      conditions: { external_users: true, demand_variability: high }
      placement: public-cloud-saas
      identity: federated-with-partner-idps
    - workload_class: legacy-erp-core
      conditions: { refactor_cost: high, coupling: tight }
      placement: onprem-with-api-facade
  default: public-cloud-managed-service
  review_cycle_months: 12
```

```mermaid
flowchart TD
    A["New or migrating workload"] --> B{"Hard real-time or plant-floor dependency?"}
    B -- Yes --> C["Edge or on-premises with cloud sync"]
    B -- No --> D{"Data residency or sovereignty restriction?"}
    D -- Yes --> E["Regional private or sovereign cloud"]
    D -- No --> F{"Many external partners and variable demand?"}
    F -- Yes --> G["SaaS or multi-tenant public cloud"]
    F -- No --> H{"Heavy customization or legacy coupling?"}
    H -- Yes --> I["Hybrid: keep core and expose APIs"]
    H -- No --> J["Public cloud managed service"]
```

### Multi-Enterprise Integration Across Tiers

#### Integration Styles

| Style | Description | Strengths | Weaknesses | Typical Use |
| --- | --- | --- | --- | --- |
| Point-to-point | Direct bilateral connections | Simple for one pair | Combinatorial growth, inconsistent semantics | Small networks |
| Hub-and-spoke / enterprise service bus | Central broker mediates | Central control | Bottleneck, single owner of the hub | Within one enterprise |
| API-led connectivity | Layered system, process, and experience APIs | Reuse, clear contracts | Needs API governance | Enterprise and partner APIs |
| Event-driven | Producers publish events, consumers subscribe | Decoupling, near-real-time visibility | Ordering, duplicates, schema evolution | Shipment and inventory events |
| B2B network | Multi-tenant platform with one-to-many onboarding | Fast partner onboarding, shared standards | Network operator dependence, fees | EDI and API exchange across many partners |
| File transfer (SFTP, AS2) | Batch files over secure channels | Universal and low-tech | Latency, error handling by convention | Low-maturity partners, legacy EDI |
| Data space or federated exchange | Policy-controlled exchange at source | Sovereignty, reusable trust | Higher initial complexity | Sensitive and regulated data sharing |

For the number of bilateral integrations in a full mesh of $n$ participants:

$$B(n) = \frac{n(n-1)}{2}$$

For $n = 150$:

$$B(150) = \frac{150 \times 149}{2} = 11{,}175$$

A hub or network replaces most of these with roughly $n$ connections, one per participant. [Inference] Real savings depend on how much message and semantic standardization the network achieves.

#### Tier-Graded Integration Ladder

| Participant Profile | Typical Tier | Digital Capacity | Integration Option | Quality Controls |
| --- | --- | --- | --- | --- |
| Large, mature | OEM, large Tier-1 | ERP, integration team | APIs and events, EDI via B2B network, data space connector | Schema validation, SLA monitoring, automated alerts |
| Mid-size | Tier-1, Tier-2 | ERP, small IT team | Managed iPaaS flows, B2B network, EDI | Mapping validation, partner scorecards |
| Small | Tier-2, Tier-3 | Spreadsheets, email, basic accounting software | Web portal, templated file drop, mobile app | Validation at entry, mandatory field checks |
| Micro or informal | Tier-3, raw materials, recyclers | Minimal | Assisted onboarding, simple forms, attestations | Buyer or third-party verification |

**Key Points**

- Mandating one integration method (for example full API integration) typically stalls onboarding at the lower tiers. Offering a ladder keeps the data flowing while providing a path upward.
- Normalization into a **canonical data model** at the integration layer means downstream consumers see one format regardless of how the data arrived.
- "Portal fatigue" is real: a mid-size supplier serving several OEMs may face many separate portals. Standard APIs and shared networks reduce this load.

#### Event Contract Example

```json
{
  "messageId": "m-7f3a91",
  "schemaVersion": "2.1.0",
  "eventType": "shipment.dispatched",
  "occurredAt": "2026-11-07T08:15:00Z",
  "producer": "did:web:tier2.example.com",
  "payload": {
    "shipmentId": "S-100045",
    "consigneeId": "urn:org:oem-plant-02",
    "lines": [ { "partNumber": "PART-1", "quantity": 100, "lot": "L10" } ]
  }
}
```

#### Idempotent Consumption

Message brokers and webhooks commonly deliver **at least once**, so consumers must tolerate duplicates. The sketch below deduplicates by message identifier.

```python
processed = set()
inventory = {"PART-1": 0}

def handle(event):
    key = event["message_id"]
    if key in processed:
        return "duplicate-ignored"
    inventory[event["part"]] += event["qty"]
    processed.add(key)
    return "applied"

events = [
    {"message_id": "m1", "part": "PART-1", "qty": 100},
    {"message_id": "m1", "part": "PART-1", "qty": 100},  # redelivery
    {"message_id": "m2", "part": "PART-1", "qty": 50},
]
print([handle(e) for e in events])
print(inventory)
```

**Output**



```
['applied', 'duplicate-ignored', 'applied']
{'PART-1': 150}
```

In production the deduplication record must be durable and updated atomically with the state change (for example with an inbox or outbox table), otherwise a crash between the two steps can lose or double-apply an event.

### Multi-Tenancy and Isolation

SaaS and network platforms serve many organizations. In supply chains the tenants are often **competitors** or parties with conflicting commercial interests, so isolation design matters.

| Model | Description | Isolation | Cost and Operations | Fit |
| --- | --- | --- | --- | --- |
| Silo | Separate stack per tenant | Strongest | Highest cost, per-tenant operations | Large or highly regulated tenants |
| Bridge | Shared application, separate data stores or schemas | Strong | Moderate | Mid-tier enterprise tenants |
| Pool | Shared application and shared data store with logical separation | Depends on enforcement quality | Lowest cost, best scale | Many small tenants |
| Hybrid tenancy | Mix of models by tenant tier | Per policy | Operationally complex | Platforms with diverse customers |

Key isolation controls include tenant identifiers enforced in the data layer (not only in application code), row-level security or per-tenant schemas, per-tenant encryption keys, rate limiting to prevent noisy-neighbour effects, and per-tenant audit logs.

The sketch below shows partner-scoped visibility: an organization sees only shipments it owns or receives, and prices are visible only to the owner.

```python
from dataclasses import dataclass

@dataclass(frozen=True)
class Shipment:
    shipment_id: str
    owner_org: str
    consignee_org: str
    status: str
    unit_price: float

SHIPMENTS = [
    Shipment("S1", "T1-A", "OEM", "IN_TRANSIT", 12.5),
    Shipment("S2", "T1-B", "OEM", "DELIVERED", 11.0),
    Shipment("S3", "T1-A", "OEM-2", "IN_TRANSIT", 13.0),
]

def visible_to(org, rows):
    out = []
    for r in rows:
        if org in (r.owner_org, r.consignee_org):
            d = {"shipment_id": r.shipment_id, "status": r.status}
            if org == r.owner_org:
                d["unit_price"] = r.unit_price  # price visible only to the owner
            out.append(d)
    return out

print(visible_to("OEM", SHIPMENTS))
print(visible_to("T1-A", SHIPMENTS))
```

**Output**



```
[{'shipment_id': 'S1', 'status': 'IN_TRANSIT'}, {'shipment_id': 'S2', 'status': 'DELIVERED'}]
[{'shipment_id': 'S1', 'status': 'IN_TRANSIT', 'unit_price': 12.5}, {'shipment_id': 'S3', 'status': 'IN_TRANSIT', 'unit_price': 13.0}]
```

This logic illustrates the rule only. Production systems enforce it in the data layer or a policy engine so that a bug in one application path cannot bypass it.

### Data Architecture in Cloud and Hybrid Environments

#### Core Concerns

| Concern | Description | Typical Approach |
| --- | --- | --- |
| Data gravity | Large datasets attract compute, so moving them is costly | Place analytics near the data, replicate selectively |
| Egress and transfer cost | Providers may charge for outbound data | Design flows to minimize cross-boundary movement, negotiate terms |
| Consistency | Distributed systems trade consistency, availability, and latency | Strong consistency for ledgers and inventory commits, eventual consistency for visibility views |
| Replication and change data capture | Keep cloud copies aligned with on-premises systems of record | Log-based change data capture streams into the cloud platform |
| Master data | Shared identifiers and reference data across environments | Single source of record per entity with synchronized distribution |
| Lineage and cataloging | Know where data came from and who owns it | Central catalog with ownership and classification metadata |
| Data products | Domain-owned, documented datasets | Federated ownership with common standards |
| Retention and deletion | Different rules per data class and jurisdiction | Policy-driven lifecycle with evidence of deletion |

#### Data Platform Layers

1. **Ingestion.** Batch files, streaming events, APIs, and change data capture feeds.
2. **Raw storage.** Immutable landing zone preserving source fidelity.
3. **Standardization.** Validation, deduplication, and mapping to the canonical model.
4. **Curated and serving.** Business-ready views for planning, visibility, and reporting.
5. **Governance.** Catalog, access policy, lineage, quality monitoring.

#### Data Residency, Sovereignty, and Key Control

| Control | What It Addresses | Example Measure |
| --- | --- | --- |
| Residency | Where data is stored and processed | Region pinning, in-country storage |
| Sovereignty | Which legal systems and operators can compel or access data | Jurisdiction-resident operations, contractual access limits |
| Key control | Who can decrypt | Customer-managed keys or customer-held keys in a hardware security module |
| Confidential computing | Protecting data in use | Hardware-isolated execution environments |
| Transfer mechanism | Lawful basis for cross-border personal data flows | Contractual clauses or equivalent mechanisms where required |

**Key Points**

- Residency alone does not settle sovereignty. A provider headquartered in another jurisdiction may be subject to that jurisdiction's access laws, even for data stored locally. [Inference] The practical effect depends on the provider, the contract, and the applicable laws.
- Customer-held keys narrow, but do not eliminate, provider-side exposure.

### Security and Trust

#### Control Domains

| Domain | Controls | Supply Chain Consideration |
| --- | --- | --- |
| Identity and access | SSO with SAML or OpenID Connect, SCIM provisioning, multi-factor authentication, least privilege | Supplier users change jobs and employers. Provisioning and de-provisioning must be timely |
| Federation | Trust relationships with partner identity providers | Avoid creating thousands of local supplier passwords |
| Network | Private connectivity, VPN, segmentation, zero-trust access | Never expose OT networks directly to the internet or partners |
| Data protection | Encryption in transit and at rest, key management, tokenization | Field-level protection for prices and formulations |
| Logging and monitoring | Central log aggregation, anomaly detection, immutable audit trails | Needed for incident response across organizational boundaries |
| Configuration posture | Cloud security posture management, SaaS security posture management | Misconfiguration is a leading cause of exposure |
| Vulnerability and patch management | Patch SLAs, software bills of materials | Applies to customer-managed layers and to third-party components |
| Resilience | Backups, tested recovery, multi-region design | See resilience section |
| Third-party risk | Provider assessments, fourth-party mapping, contractual security requirements | Cloud providers underlie many SaaS tools |
| Incident response | Joint playbooks, notification windows, contact paths | Define who tells whom, and how fast |

#### IT and OT Boundary

Plant networks follow the layered approach of the Purdue reference model and the security guidance of IEC 62443: separate enterprise, DMZ, supervisory, control, and field levels, with controlled conduits between them. A common cloud-connected design places an **industrial DMZ** and an **edge gateway** between plant systems and the cloud, with outbound-only publishing where possible. For highly sensitive environments, unidirectional gateways can enforce one-way flow.

#### Assurance Frameworks

| Framework | Relevance |
| --- | --- |
| ISO/IEC 27001 | Information security management system certification |
| ISO/IEC 27017 and 27018 | Cloud security controls and protection of personal data in public cloud |
| SOC 2 | Attestation on security, availability, confidentiality, and related criteria |
| CSA Cloud Controls Matrix | Cloud-specific control catalog |
| NIST SP 800-53 and 800-171 | Control catalogs used in regulated and government-linked supply chains |
| IEC 62443 | Industrial automation and control system security |

Certification evidence helps, but its scope (which services, regions, and time period) must be checked against the services you actually use.

### Resilience, Availability, and SLAs

#### Availability Composition

When a business process depends on services in series, availabilities multiply:

$$A_{serial} = \prod_{i=1}^{n} A_i$$

When redundant instances run in parallel and any one suffices:

$$A_{parallel} = 1 - \prod_{i=1}^{n} (1 - A_i)$$

Both formulas assume **independent** failures. [Inference] Services that share an infrastructure provider, region, identity system, or network path can fail together, so independence is optimistic.

```python
from math import prod

def serial(avail):
    return prod(avail)

def parallel(avail):
    return 1 - prod(1 - a for a in avail)

HOURS = 8760
chain = serial([0.999, 0.999, 0.999])
pair = parallel([0.999, 0.999])
print(round(chain * 100, 4), round((1 - chain) * HOURS, 2))
print(round(pair * 100, 4), round((1 - pair) * HOURS * 3600, 1))
```

**Output**



```
99.7003 26.25
99.9999 31.5
```

Three SaaS services each at 99.9 percent availability chained in series give about 99.70 percent end to end, roughly 26 hours of expected unavailability per year, compared with 8.76 hours for a single service. Two independent regions in parallel give about 99.9999 percent, roughly 31.5 seconds per year, under the independence assumption.

Contractual SLAs usually cap remedies at service credits, which rarely cover business losses from a stalled supply chain. Architecture must provide resilience, not just contractual compensation.

#### Disaster Recovery Patterns

| Pattern | RPO | RTO | Cost | Description |
| --- | --- | --- | --- | --- |
| Backup and restore | Hours | Hours to days | Lowest | Periodic backups restored after failure |
| Pilot light | Minutes to hours | Hours | Low | Minimal core running, scaled up on failover |
| Warm standby | Minutes | Minutes to an hour | Medium | Scaled-down full copy running continuously |
| Active-active multi-region | Near zero | Near zero | Highest | Multiple regions serving traffic |
| Degraded-mode operation | Depends | Depends | Varies | Core functions continue with reduced features (for example manual or offline processing) |

#### Operating Through Outages

1. **Edge autonomy.** Plant and warehouse systems continue locally with store-and-forward buffering to the cloud.
2. **Graceful degradation.** Define which functions stop, which continue, and which switch to manual fallbacks.
3. **Backpressure and replay.** Event streams must buffer and replay after recovery without duplication.
4. **Dependency mapping.** Identify shared underlying providers behind seemingly separate SaaS products.
5. **Tested runbooks.** Rehearse failover, including partner communication paths.

### Cost and Economics

#### Cost Drivers

| Driver | Description |
| --- | --- |
| Compute and storage | Metered usage of resources |
| Licensing and subscriptions | Per-user, per-transaction, or per-site fees |
| Data transfer | Charges for movement across regions, providers, or out of the platform |
| Integration | Connectors, mapping, partner onboarding, support |
| Operations | People, tooling, monitoring, security |
| Migration | One-time transition cost and parallel running |
| Exit | Cost of leaving a provider, including data conversion |
| Idle capacity | Paying for provisioned but unused resources |

#### Utilization and Break-Even

Provisioned peak capacity $P$ against average load $A$ gives utilization:

$$U = \frac{A}{P}$$

If peak demand is ten times the average (for example seasonal logistics), then $U = 0.10$. On-premises capacity must be sized near $P$, while elastic services follow demand, which favors cloud when $U$ is low. [Inference] Real savings also depend on pricing commitments, reserved capacity, and operational overhead.

For a simple fixed-versus-variable comparison, let $F$ be the amortized monthly fixed on-premises cost, $c_{onprem}$ the on-premises variable cost per transaction, and $c_{cloud}$ the cloud cost per transaction with no fixed cost. The break-even volume is:

$$n^{*} = \frac{F}{c_{cloud} - c_{onprem}}$$

With $F = 12{,}000$ currency units (CU) per month, $c_{onprem} = 0.002$ CU, and $c_{cloud} = 0.010$ CU:

$$n^{*} = \frac{12{,}000}{0.010 - 0.002} = 1{,}500{,}000 \text{ transactions per month}$$

| Monthly Transactions | On-Premises Cost (CU) | Cloud Cost (CU) | Cheaper Option |
| --- | --- | --- | --- |
| 1,000,000 | 14,000 | 10,000 | Cloud |
| 1,500,000 | 15,000 | 15,000 | Break-even |
| 2,000,000 | 16,000 | 20,000 | On-premises |

The model is deliberately simple. It omits migration cost, staffing, risk, elasticity benefits, and non-linear price tiers. Real decisions use a full total-cost-of-ownership analysis.

#### FinOps Practices

1. Tag every resource with owner, environment, and cost center.
2. Review utilization and right-size regularly.
3. Use commitments only for stable baselines.
4. Set budgets and anomaly alerts.
5. Track unit cost (cost per shipment, per order line, per partner) rather than only total spend.

### Portability, Lock-In, and Regulation

#### Lock-In Dimensions

| Dimension | Example | Mitigation |
| --- | --- | --- |
| Data format | Proprietary export format | Require open, documented export formats |
| API | Provider-specific integration | Abstract behind an internal API layer |
| Process configuration | Workflow built in vendor tooling | Document processes independent of the tool |
| Skills | Team expertise tied to one platform | Cross-training, standard tooling where practical |
| Commercial | Long contracts, switching fees | Negotiate exit terms and transition assistance |
| Network | Partners connected only through one network | Retain direct connection options for critical partners |

#### Contract Checklist for Cloud and SaaS in Supply Chains

1. Data ownership and license-back, including derived and aggregated data.
2. Export formats, bulk export APIs, and export during and after the term.
3. Exit assistance, transition period, and deletion with evidence.
4. Sub-processors and data locations, with change notification.
5. Security certifications, audit rights, and incident notification windows.
6. SLA, credits, RPO, and RTO.
7. Release and change management, including notice of breaking changes.
8. API rate limits and fair-use terms.
9. Personal data terms and cross-border transfer mechanisms.
10. Pricing change limits and renewal terms.
11. Liability and indemnity provisions.
12. Business continuity commitments and provider insolvency arrangements.

#### Regulatory Context

Verify scope, dates, and amendments in current official sources.

| Regime | Relevance |
| --- | --- |
| EU Data Act (Regulation 2023/2854) | Includes rules on switching between cloud and other data processing services, covering notice periods, transition support, and the phasing out of switching charges. Applicable since 12 September 2025, with switching charges scheduled to be fully removed in January 2027 |
| GDPR (Regulation 2016/679) | Applies when personal data is processed in cloud or SaaS services. Requires processor terms and transfer safeguards |
| NIS2 Directive (2022/2555) | Imposes cybersecurity and supply chain security obligations on covered entities, and covers certain digital infrastructure providers |
| Philippine Data Privacy Act (RA 10173) | Governs personal data processing and transfer in the Philippines |
| Data localization and sector rules | Some jurisdictions and sectors require local storage or processing |
| Export control and sanctions | Restrict sharing of controlled technical data regardless of hosting |
| Competition law | Constrains exchange of competitively sensitive information on shared platforms |

### Migration and Modernization

#### Migration Strategies

| Strategy | Description | Supply Chain Example |
| --- | --- | --- |
| Rehost | Move as-is to infrastructure services | Move a legacy reporting server to cloud virtual machines |
| Replatform | Minor changes to use managed services | Move a database to a managed service |
| Refactor | Redesign to cloud-native patterns | Rebuild a visibility engine as event-driven services |
| Repurchase | Replace with SaaS | Replace a custom supplier portal with a SaaS product |
| Retire | Decommission | Remove duplicate reporting tools |
| Retain | Keep in place | Keep a plant control system on-premises |

#### Strangler Fig Pattern

For a large legacy core, introduce an **API facade** in front of it, route new capabilities to modern services, and gradually move functions behind the facade until the legacy component can be retired. This allows incremental migration without a single risky cutover.

#### Roadmap

| Phase | Focus | Key Activities | Exit Criteria |
| --- | --- | --- | --- |
| 1. Assess | Portfolio and dependencies | Inventory applications, data classes, partner interfaces, and OT dependencies | Prioritized workload list |
| 2. Foundation | Landing zone and security | Identity, network, logging, key management, policy baseline | Approved baseline environment |
| 3. Integrate | Connectivity and data fabric | API management, event streaming, canonical model, master data sync | Integration backbone live |
| 4. Pilot | One domain, limited partners | Move or deploy one workload, test failure modes and cutover | Pilot meets availability and quality targets |
| 5. Onboard partners | Tier-graded rollout | Portal, templates, managed flows, support desk | Target tier coverage |
| 6. Scale | Expand portfolio | Migrate further workloads, decommission legacy | Planned retirements completed |
| 7. Operate | Continuous improvement | FinOps, resilience testing, security posture reviews | Stable operating cadence |

### Governance and Operating Model

| Area | Key Decisions |
| --- | --- |
| Architecture board | Placement policy, approved patterns, exception handling |
| Cloud center of excellence | Standards, landing zone, shared services, enablement |
| Security governance | Control baseline, posture monitoring, incident response ownership |
| Data governance | Ownership, classification, residency rules, retention |
| Vendor management | Provider selection, assessments, concentration risk, exit plans |
| Financial management | Budgets, unit economics, chargeback or showback |
| Partner enablement | Onboarding standards, support, scorecards |
| Change management | Release calendars, regression testing for SaaS updates |
| Business continuity | Dependency maps, recovery testing, degraded-mode procedures |

**Key Points**

- SaaS vendors release changes continuously. Customers need regression testing for integrations and a sandbox, because a vendor update can break a partner interface.
- Concentration risk should be assessed across the **whole** portfolio. A single underlying provider may support many SaaS tools and the partners who depend on them.

### Worked Example: Hybrid Architecture for an Automotive Chain

**Scenario.** An automotive OEM wants near-real-time visibility of inbound parts from Tier-1, Tier-2, and Tier-3 suppliers while keeping its ERP core and regulated data on-premises. Plants must keep running if the network fails. The suppliers range from a large Tier-1 with APIs to a small Tier-3 foundry that uses spreadsheets.

**Step 1: Classify workloads and place them.**

| Workload | Placement | Reason |
| --- | --- | --- |
| Plant MES and line control | Edge and on-premises | Real-time and OT constraints |
| ERP core and financial data | Private core | Customization and regulated data |
| Inbound visibility and control tower | SaaS on public cloud | Many external sources, elasticity |
| Supplier collaboration portal | SaaS | External users, fast onboarding |
| Analytics and demand planning | Public cloud data platform | Elastic compute |
| Key management | Customer-operated hardware security module | Key control |

**Step 2: Build the integration backbone.** The OEM deploys API management, an event streaming service, and a canonical shipment and inventory model. An API facade exposes ERP functions to cloud services without opening direct database access.

**Step 3: Apply the tier-graded ladder.**

| Supplier | Method | Controls |
| --- | --- | --- |
| Large Tier-1 | Event and API integration over a B2B network | Schema validation, SLA monitoring |
| Mid-size Tier-2 | Managed integration flows and EDI | Mapping validation, alerts |
| Small Tier-3 foundry | Web portal and templated SFTP drop | Mandatory fields, entry validation, buyer review |

**Step 4: Secure the flow.** Supplier users sign in through federation with their own identity providers. Private connectivity links the plants and private core to the cloud. Prices and sensitive attributes are filtered by owner. Logs are centralized.

```mermaid
sequenceDiagram
    participant P as Plant MES, OT side
    participant G as Edge gateway
    participant C as Cloud ingestion
    participant N as Normalization service
    participant T as Control tower SaaS
    participant E as OEM ERP, on-premises
    P->>G: Production event
    G->>G: Buffer if link is down
    G->>C: Publish event, authenticated and encrypted
    C->>N: Raw event
    N->>N: Validate schema and map to canonical model
    N->>T: Canonical event
    T->>E: Update expected supply via API facade
    E-->>T: Acknowledge
```

**Step 5: Quantify availability and plan degraded mode.** The inbound-visibility process depends on three chained services (ingestion, normalization, control tower), each contracted at 99.9 percent. The expected serial availability is about 99.70 percent, or roughly 26 hours per year of unavailability. The OEM adds a second ingestion region (parallel redundancy) and a degraded mode in which plants continue from locally cached schedules and process the buffered events after recovery. The OEM then maps which services share an underlying provider, since shared dependencies reduce the benefit of the independence assumption.

**Step 6: Operate and govern.** The architecture board reviews the placement policy annually. FinOps tracks cost per shipment event. Regression tests run before each SaaS release. Each SaaS contract includes export formats, exit assistance, and incident notification terms.

**Output**

- The OEM obtains near-real-time inbound visibility across all tiers, including suppliers with minimal IT.
- Plants continue operating during cloud outages and reconcile afterward.
- Sensitive data stays in the private core or under customer-held keys, and partners see only the slices they are entitled to.

### Metrics and KPIs

| KPI | Definition |
| --- | --- |
| Partner onboarding time | Median days from invitation to first valid data delivery |
| Supplier coverage by tier | Share of targeted suppliers integrated at each tier |
| Data quality index | Weighted score of completeness, validity, and timeliness for integrated feeds |
| Event latency | Median time from source event to availability in the control tower |
| End-to-end availability | Measured availability of critical processes, not just component SLAs |
| RPO and RTO attainment | Result of recovery tests against targets |
| Integration failure rate | Share of messages rejected or failing per period |
| Cost per transaction | Total platform cost divided by processed transactions |
| Unused capacity | Share of provisioned resources idle |
| Security posture score | Share of resources and tenants meeting baseline controls |
| Orphaned account rate | Share of partner accounts not tied to an active user |
| Exit readiness | Result of the latest tested export and migration exercise |

### Maturity Model

| Level | Description |
| --- | --- |
| 1. Ad hoc | Isolated SaaS and cloud adoption, spreadsheets and email for partners, no placement policy |
| 2. Defined | Cloud policy and landing zone exist, partner integration via mixed point-to-point methods |
| 3. Managed | Placement rules, API and event backbone, tier-graded onboarding, central monitoring |
| 4. Integrated | Canonical model, automated policy enforcement, tested multi-region resilience, FinOps in place |
| 5. Optimized | Federated data exchange with partners, continuous resilience testing, portable architecture, unit-economics-driven decisions |

### Common Challenges and Anti-Patterns

| Anti-Pattern | Consequence | Mitigation |
| --- | --- | --- |
| Lift-and-shift without redesign | Higher cost, no resilience gain | Choose migration strategy per workload |
| Exposing OT directly to cloud or partners | Safety and security risk | Industrial DMZ, segmented gateways, outbound-only flows |
| Single required integration method | Low supplier coverage | Tier-graded ladder and portals |
| SaaS sprawl | Duplicated data, unmanaged access, hidden cost | Central catalog of approved services, SSO, discovery |
| Ignoring shared underlying providers | Correlated outages | Dependency mapping, multi-region or multi-provider design for critical paths |
| Relying on SLA credits for resilience | Business losses uncompensated | Architect for failure, test recovery |
| Application-only tenant isolation | One bug exposes other tenants | Enforce isolation in the data layer, per-tenant keys |
| No exit plan | Lock-in and weak negotiating position | Document and test export and migration |
| Treating residency as sovereignty | Unexpected legal exposure | Assess jurisdiction, operator access, and key control |
| Unmanaged SaaS releases | Broken integrations | Sandboxes, regression tests, release notices |
| Cost tracked only in total | Waste hidden | Unit cost and tagging |
| Partner accounts never removed | Persistent unauthorized access | Federation, lifecycle automation, periodic recertification |

### Best Practices

1. Decide placement **per workload** with explicit, reviewable rules, and revisit them periodically.
2. Keep **plant and warehouse operations resilient** with edge autonomy and store-and-forward buffering.
3. Build an **integration backbone** (API management, event streaming, canonical model) so that partners and systems connect to a stable contract instead of to each other.
4. Offer a **tier-graded onboarding ladder** and invest in enablement for lower tiers.
5. Enforce **tenant isolation and partner visibility in the data layer**, and use customer-controlled keys for sensitive data.
6. Use **federated identity** for partners and automate account lifecycle.
7. Design for **failure**: map dependencies, set RPO and RTO per process, test recovery and degraded modes.
8. Negotiate **portability and exit terms** up front, and test exports before they are needed.
9. Track **unit economics** and use FinOps practices to control cost.
10. Treat **security configuration and identity** as customer responsibilities in every model, including SaaS.
11. Align the architecture with **data governance** (ownership, classification, residency, retention) before scaling partner connections.

**Conclusion**

Cloud, SaaS, and hybrid architectures determine how a tiered supply chain computes, connects, and recovers. No single model fits every workload: plants need local operation, regulated data may need local residency and customer-held keys, and partner-facing collaboration benefits from elastic, multi-tenant services. Effective designs place each workload by explicit rules, connect environments through an integration backbone with a canonical model, offer suppliers a graded way to join according to their maturity, and enforce isolation and access in the data layer. Because services chain and often share infrastructure, availability must be engineered with dependency mapping, redundancy, edge autonomy, and tested degraded modes, instead of relying on contractual credits. Organizations that also plan for portability, govern cost and security as continuous disciplines, and keep accountability for data and identity regardless of service model can capture the speed and scale of the cloud without losing control of their supply chain data.

**Related Topics**

- Multi-Tenant Platform Design and Isolation Patterns
- API-Led Connectivity and API Management
- Event-Driven Architecture and Streaming for Supply Chain Visibility
- B2B Integration: EDI, AS2, and Network Platforms
- Edge Computing and IT/OT Convergence in Manufacturing
- Zero-Trust Architecture and Federated Partner Identity
- Data Residency, Sovereignty, and Sovereign Cloud Models
- Cloud Resilience Engineering and Disaster Recovery Design
- FinOps and Cloud Total Cost of Ownership Modeling
- Cloud Exit Strategies and Data Portability under the EU Data Act
- Data Lakehouse and Data Mesh Architectures
- Federated Data Spaces and Data Sharing Agreements
- Third-Party and Fourth-Party Risk Management for Cloud Providers