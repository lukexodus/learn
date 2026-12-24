## Cloud Security and the Shared Responsibility Model


### Definition and Scope

The shared responsibility model is the framework defining which security obligations belong to the cloud provider and which remain with the customer, for a given cloud service model (IaaS, PaaS, or SaaS). The boundary of responsibility shifts depending on the service model chosen (see SaaS, PaaS, and IaaS Fundamentals): as the provider manages more of the stack, more of the *security* obligation for that stack shifts to the provider as well — but the customer is never fully absolved of security responsibility at any service model tier, including SaaS.

This framework matters for ERP/MRP systems specifically because they hold sensitive operational and often regulated data (financial records, vendor/customer information, and — for a government LGU system — citizen or public records), and a common, consequential misunderstanding is customers assuming "the cloud provider secures everything," which is inaccurate at every service model tier.

### The Responsibility Boundary by Service Model

```mermaid
flowchart TB
    subgraph Always["Always Customer Responsibility (All Models)"]
        AC1[Data Classification & Governance]
        AC2[Identity & Access Management]
        AC3[Client-Side Encryption Where Applicable]
        AC4[Account/Credential Security]
    end

    subgraph IaaSR["IaaS Responsibility Split"]
        I1[Customer: OS patching, network config,<br/>firewall rules, application security]
        I2[Provider: Hypervisor, physical security,<br/>infrastructure availability]
    end

    subgraph PaaSR["PaaS Responsibility Split"]
        P1[Customer: Application code security,<br/>data access configuration]
        P2[Provider: OS patching, runtime security,<br/>managed service hardening]
    end

    subgraph SaaSR["SaaS Responsibility Split"]
        S1[Customer: User access config,<br/>data classification, usage policy]
        S2[Provider: Application security,<br/>infrastructure, platform patching]
    end
```

**Core principle**: The provider is always responsible for the security *of* the cloud (physical infrastructure, hypervisor isolation, and — as the service model moves toward SaaS — increasingly the application layer itself). The customer is always responsible for security *in* the cloud (how they configure access, what data they put where, how they manage identities) regardless of service model. This distinction — "of the cloud" vs. "in the cloud" — is the standard framing used across major cloud providers' security documentation.

### Responsibility Matrix by Layer and Service Model

| Security Layer | IaaS | PaaS | SaaS |
| --- | --- | --- | --- |
| Physical data center security | Provider | Provider | Provider |
| Hypervisor / virtualization security | Provider | Provider | Provider |
| Network infrastructure | Provider | Provider | Provider |
| Operating system patching | Customer | Provider | Provider |
| Runtime/middleware security | Customer | Provider | Provider |
| Application code security | Customer | Customer | Provider |
| Data encryption configuration | Customer | Customer (often) | Shared (provider offers, customer configures) |
| Identity and access management | Customer | Customer | Customer |
| Data classification and handling | Customer | Customer | Customer |
| Endpoint/client device security | Customer | Customer | Customer |
| Configuration of security features (e.g., MFA, RLS) | Customer | Customer | Customer |

The consistent row across every column — identity and access management, data classification, and configuration of available security features — is the part of the model most often underestimated by customers, particularly in SaaS deployments where the vendor's marketing emphasis on "we secure your data" can obscure the customer's remaining, non-transferable obligations.

### Customer-Side Responsibilities That Persist Regardless of Service Model

**1. Identity and Access Management (IAM)**: Regardless of deployment/service model, the customer configures who has access to what — user roles, permission scopes, multi-factor authentication enforcement, and offboarding procedures when personnel leave. A perfectly secured provider infrastructure does not protect against a customer-side failure to revoke a former employee's access, or against weak password policies the customer chose not to enforce.

**2. Data Classification and Handling**: The customer determines what data is sensitive (e.g., which fields in an LGU document management system constitute personally identifiable citizen information) and configures access controls, retention policies, and masking/anonymization accordingly. The provider's platform typically offers the *capability* (encryption, RLS, field-level masking) but does not decide *for* the customer which data requires which protection level.

**3. Configuration of Available Security Controls**: Cloud platforms generally provide security features (network security groups, encryption at rest, audit logging, row-level security) that are disabled or minimally configured by default and require deliberate customer configuration to be effective. A frequently cited source of cloud security incidents is misconfiguration — e.g., an object storage bucket left publicly accessible — which is a customer-responsibility failure, not a provider infrastructure failure. [Inference] The relative prevalence of misconfiguration versus other incident root causes varies by source and year of study; the specific statistic should not be treated as a fixed, universally-agreed figure, though the *category* of misconfiguration as a leading incident source is well-documented across multiple industry security reports.

**4. Application-Layer Security (IaaS/PaaS)**: For custom-built systems (such as a TypeScript/Fastify/Drizzle monorepo), standard application security practices remain entirely the customer's/development team's responsibility regardless of underlying cloud infrastructure: input validation, SQL injection prevention (parameterized queries via the ORM), authentication/session management, dependency vulnerability scanning, and secure API design.

### Provider-Side Responsibilities

**1. Physical and Infrastructure Security**: Data center physical access control, hardware lifecycle security, network infrastructure protection — verified for major providers via third-party audits and compliance certifications (SOC 2, ISO 27001) rather than customer-inspectable directly.

**2. Platform/Service Availability and Isolation**: In multi-tenant environments, the provider is responsible for ensuring tenant isolation is not breachable — that one customer's workload or data cannot be accessed by another tenant sharing the same underlying infrastructure.

**3. Patching of Provider-Managed Layers**: In PaaS and SaaS models, the provider patches the OS, runtime, and (in SaaS) the application itself, removing this burden from the customer — this is a genuine security benefit of higher-abstraction service models, since it reduces the surface area the customer must independently keep current.

### Verifying Provider Security Posture

Since the customer cannot directly audit provider infrastructure, standard practice is to rely on independent compliance certifications and attestations:

- **SOC 2 Type II**: Independent audit of a provider's security controls over a sustained period (not just a point-in-time assessment).
- **ISO/IEC 27001**: International standard for information security management systems.
- **Government-specific certifications**: Some jurisdictions maintain specific accreditation programs for cloud providers serving government/public-sector workloads (e.g., FedRAMP in the United States). [Unverified] Whether an equivalent government cloud accreditation program applies to the specific jurisdiction and provider under consideration should be verified directly, since this varies by country and is not addressed by general shared-responsibility-model literature.

For public-sector systems specifically, verifying that a chosen provider holds relevant certifications applicable to the jurisdiction's public-sector procurement requirements is a necessary due-diligence step distinct from the general shared responsibility model itself.

### Practical Implementation Checklist for the Customer Side

**Identity layer**: Enforce multi-factor authentication for all administrative and, where feasible, end-user accounts; implement least-privilege role design (see role-based access control patterns relevant to any MRP system's user permission model); establish a formal offboarding procedure that promptly revokes access.

**Data layer**: Classify data sensitivity explicitly rather than applying uniform handling to all data; enable encryption at rest and in transit (most providers enable this by default at the infrastructure level, but customer-managed encryption keys, where offered, require explicit configuration); configure row-level security or equivalent for multi-user/multi-role systems (directly relevant to the RLS pattern discussed under Self Service Analytics and Data Democratization).

**Network layer** (primarily IaaS/PaaS): Restrict network access to the minimum necessary (security groups/firewall rules scoped tightly rather than broadly open); use private networking/VPC peering for internal service-to-service communication rather than exposing internal endpoints publicly.

**Application layer** (primarily IaaS/PaaS custom builds): Maintain dependency vulnerability scanning as part of the CI/CD pipeline; apply standard secure coding practices; log and monitor authentication/authorization events for anomaly detection.

**Audit and monitoring**: Enable and regularly review provider-supplied audit logs (e.g., cloud provider activity logs, database query logs) — availability of logging is typically a provider responsibility, but actually reviewing and acting on those logs is a customer responsibility that is easy to neglect once initial setup is complete.

### Common Anti-Patterns

- **Assuming SaaS means "no security work required"**: The most consequential misunderstanding of the shared responsibility model — treating a SaaS vendor's infrastructure security guarantees as covering identity management, data classification, and access configuration, which remain the customer's obligation at every service model tier.
- **Leaving default security configurations unexamined**: Relying on out-of-the-box settings without reviewing whether they match the organization's actual security requirements — default configurations are often permissive for ease of initial setup, not hardened for production sensitive-data use.
- **No offboarding process for departing personnel**: A common, entirely customer-side gap regardless of cloud provider security posture — stale access credentials for former employees/contractors are a persistent and preventable risk.
- **Conflating compliance certification with configuration correctness**: A provider's SOC 2/ISO 27001 certification attests to their *own* control environment, not to whether the customer has correctly configured their specific deployment — customers sometimes treat provider certification as substituting for their own configuration review, which it does not.
- **Underestimating public-sector-specific compliance requirements**: For a government LGU system, general commercial cloud security good practice may be necessary but not sufficient if jurisdiction-specific public-sector data handling regulations impose additional, specific requirements beyond standard commercial cloud security guidance.

**Related Topics**

- Identity and Access Management (IAM) Design for Multi-Role ERP Systems
- Row-Level Security Implementation Across Database and Application Layers
- SOC 2 and ISO 27001 Compliance Verification for Cloud Vendor Selection
- Encryption at Rest and in Transit: Configuration Patterns
- Dependency Vulnerability Scanning and Secure CI/CD Pipeline Design
- Audit Logging and Security Monitoring for Government Data Systems