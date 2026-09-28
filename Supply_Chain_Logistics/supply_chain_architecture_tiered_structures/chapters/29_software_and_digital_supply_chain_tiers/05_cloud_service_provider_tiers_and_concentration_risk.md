## Cloud Service Provider Tiers and Concentration Risk


### Definition and Scope

Cloud service provider tiers and concentration risk describes the layered structure of dependency an organization accumulates when building on cloud infrastructure, and the systemic risk that arises when critical functions become concentrated on a small number of providers, regions, or even individual services. Unlike open source dependency risk, which centers on code provenance and integrity, cloud concentration risk centers on availability, operational control, and blast radius: what happens to an organization's systems when a provider it depends on — directly or several layers removed — experiences an outage, policy change, security incident, or geopolitical disruption.

This risk category is increasingly treated as a systemic concern by financial regulators (e.g., under the EU's Digital Operational Resilience Act, DORA) because a small number of hyperscale providers now underpin a disproportionate share of global digital infrastructure, meaning a single provider's failure can cascade across seemingly unrelated industries simultaneously.

### The Cloud Dependency Tier Model

```mermaid
flowchart TD
    A[Organization's Application] --> B[Tier 0: Direct Cloud Provider - IaaS/PaaS]
    B --> C[Tier 1: Provider's Managed Services - DBaaS, Queues, CDN]
    C --> D[Tier 2: Provider's Underlying Infrastructure - Regions, AZs]
    D --> E[Tier 3: Provider's Own Vendor Dependencies - Chip suppliers, undersea cables, DNS root operators]
    B --> F[Tier 0.5: Third-Party SaaS Built on Same Cloud Provider]
    F --> B
```

A critical, frequently underestimated pattern is the convergence shown at Tier 0.5: an organization may deliberately multi-source between two SaaS vendors for redundancy, only to discover both vendors are themselves built on the same underlying hyperscaler, meaning a single provider outage silently defeats the intended redundancy.

### Core Risk Categories

**Single-Provider Concentration Risk**

Reliance on one cloud provider for all critical workloads, where any provider-wide incident (region failure, control-plane bug, billing/account suspension, policy enforcement action) can halt all dependent operations simultaneously.

**Regional Concentration Risk**

Even within a multi-region deployment, an organization may depend on the provider's global control plane (e.g., IAM, DNS, billing systems) which is often not truly regionally isolated, meaning a control-plane incident in one region can degrade services globally regardless of the application's own regional distribution.

**Hidden Sub-Dependency Risk**

Reliance on managed services (databases, message queues, authentication services) whose own internal architecture and failure modes are opaque to the consumer, making it difficult to reason about failure correlation across seemingly independent services that share the same underlying managed infrastructure.

**Vendor Lock-In Risk**

Deep integration with provider-proprietary APIs and services (rather than open standards) that increases switching cost and time, reducing an organization's practical ability to exit or diversify even when concentration risk is recognized.

**Systemic/Sector-Wide Risk**

The macro-level risk that an entire industry sector's collective concentration on the same 2-3 hyperscale providers creates correlated failure risk across ostensibly competing or unrelated organizations, a concern explicitly named in financial sector regulation such as DORA's "critical third-party provider" designation.

### Key Points

- **Redundancy claims require sub-dependency verification.** Multi-cloud or multi-vendor strategies only reduce concentration risk if the redundant paths do not converge on a shared underlying dependency; verifying this requires auditing not just the direct vendor but that vendor's own infrastructure choices.
- **Blast radius scales with integration depth, not just provider count.** An organization using a single cloud provider but with well-isolated regions, exportable data formats, and infrastructure-as-code that could be redeployed elsewhere may have lower effective concentration risk than an organization nominally using two providers but with incompatible, deeply-coupled proprietary service integrations on each.
- **Control-plane outages differ from data-plane outages.** A region's compute/storage (data plane) can be functioning normally while the provider's account management, IAM, or billing systems (control plane) suffer an incident, and control-plane dependencies are often global even in an otherwise regionalized architecture. [Note: the specific isolation boundary between control-plane and data-plane services varies by provider and by service, so this should be verified against the specific provider's documented architecture rather than assumed uniform.]
- **Concentration risk is a business continuity and contractual concern, not purely a technical one**, encompassing exit clauses, data portability guarantees, and service-level agreement (SLA) financial remedies as much as architectural design.

### Mitigation Architecture

**Multi-Region, Single-Provider Resilience**

Distributing workloads across multiple regions and availability zones within one provider mitigates regional failures but not provider-wide control-plane or account-level incidents; this is the baseline resilience pattern for most organizations given its comparatively low implementation complexity.

**Multi-Cloud Active-Active or Active-Passive**

Running workloads across two or more independent cloud providers, either simultaneously serving traffic (active-active) or with one as a warm/cold standby (active-passive). This substantially increases architectural complexity and often requires abstraction layers (e.g., Kubernetes, Terraform, or cloud-agnostic service meshes) to avoid deep coupling to any single provider's proprietary APIs.

**Data and Workload Portability**

Prioritizing open formats, standard protocols, and containerization to minimize the migration cost of relocating workloads, treating portability as a continuously-tested capability rather than a theoretical option exercised only during an actual crisis.

**Exit Strategy and Contractual Provisions**

Contractually negotiated data export guarantees, defined transition-assistance periods, and explicit SLAs covering the consuming organization's right to extract data and configuration in a usable format within a bounded timeframe.

**Dependency Mapping and Concentration Audits**

Systematically mapping which of an organization's third-party SaaS and infrastructure vendors are themselves hosted on which underlying cloud providers, to reveal hidden convergence points that undermine intended redundancy.

### Example: Hidden Concentration in a "Multi-Vendor" Stack

```mermaid
flowchart TD
    App[Organization's Application]
    App --> CDN[CDN Vendor A]
    App --> Auth[Auth Vendor B]
    App --> Analytics[Analytics Vendor C]
    App --> DB[Primary Database - Cloud Provider X]

    CDN -.->|Hosted on| X[Cloud Provider X - us-east-1]
    Auth -.->|Hosted on| X
    Analytics -.->|Hosted on| X
    DB -.->|Hosted on| X

    style X fill:#333,stroke:#f00,stroke-width:2px
```

In this pattern, an organization believes it has diversified risk by contracting with four independent vendors, but each vendor independently chose to host its own service on the same underlying cloud provider and, in the worst case, the same region. A regional or provider-wide incident at Provider X therefore simultaneously degrades the CDN, authentication, analytics, and primary database layers despite no direct architectural coupling between them from the organization's perspective. This pattern is discoverable primarily through vendor security questionnaires and vendor-published subprocessor/sub-dependency disclosures, not through the organization's own infrastructure diagrams.

### Governance Practices

- **Vendor sub-dependency disclosure requirements**: Contractually requiring critical vendors to disclose their own underlying infrastructure providers (subprocessor lists), reviewed periodically for changes.
- **Concentration risk registers**: A maintained inventory mapping business-critical functions to their full dependency chain, including Tier 0.5 convergence points, with a designated risk owner and review cadence.
- **Regular resilience/failover testing**: Scheduled chaos-engineering or game-day exercises that simulate provider-level failures (not just individual service failures) to validate that claimed redundancy actually functions under real conditions.
- **Regulatory alignment tracking**: For regulated sectors, active monitoring of frameworks such as DORA (EU financial sector), which formally designates certain cloud providers as "critical third-party providers" subject to direct regulatory oversight, since designation criteria and compliance obligations evolve. [Inference: specific regulatory thresholds and enforcement timelines are jurisdiction-dependent and subject to change, so current regulatory text should be consulted directly rather than relying on a static summary.]

### Related Topics

- Multi-cloud architecture patterns and abstraction layers (Terraform, Kubernetes, Crossplane)
- Digital Operational Resilience Act (DORA) and critical third-party provider designation
- Chaos engineering and failover testing methodologies
- Vendor risk management and subprocessor disclosure practices
- Data portability standards and cloud-agnostic storage formats
- Control-plane vs. data-plane architecture in hyperscale clouds
- Business continuity planning (BCP) for third-party infrastructure failure
- Historical case studies: major cloud outages and their cross-industry cascading effects