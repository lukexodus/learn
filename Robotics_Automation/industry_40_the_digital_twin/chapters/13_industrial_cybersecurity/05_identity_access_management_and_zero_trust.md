## Identity, Access Management, and Zero Trust


### Overview

Identity and Access Management (IAM) in industrial environments governs which humans, devices, and software processes may authenticate, what they are authorized to do, and how those decisions are continuously verified. Zero Trust (ZT) is an architectural model built on the premise "never trust, always verify" — every access request is authenticated, authorized, and encrypted regardless of whether it originates inside or outside a traditionally trusted network perimeter. In Industry 4.0 environments this extends beyond human users to machine identities: PLCs, IIoT sensors, edge gateways, and Digital Twin services, all of which must be individually identifiable and continuously authorized rather than implicitly trusted because they sit on the "trusted" OT network.

### Core IAM Concepts

**Key Points**

- **Identity**: A uniquely provable representation of a subject (person, device, service, or software agent), typically anchored to a credential (password, certificate, biometric, hardware token).
- **Authentication (AuthN)**: Verifying that a subject is who it claims to be.
- **Authorization (AuthZ)**: Determining what an authenticated subject is permitted to do, typically evaluated per-request rather than once at login.
- **Accounting / Auditing**: Logging authentication and authorization events for forensic traceability — collectively with AuthN/AuthZ, this triad is referred to as **AAA**.
- **Principle of Least Privilege**: Subjects are granted the minimum permission set required for their function, no more.
- **Separation of Duties**: Critical actions (e.g., firmware deployment to a safety PLC) require multiple distinct identities to authorize, preventing a single compromised or malicious identity from acting unilaterally.

### Access Control Models

| Model | Mechanism | Typical Use in OT/IIoT |
| --- | --- | --- |
| **DAC** (Discretionary Access Control) | Resource owner sets permissions | Rare in OT; common in engineering workstation file shares |
| **MAC** (Mandatory Access Control) | System-enforced labels (e.g., classification levels) | High-assurance government/defense ICS |
| **RBAC** (Role-Based Access Control) | Permissions bound to roles, roles assigned to subjects | Dominant model for HMI/SCADA operator, engineer, and admin roles |
| **ABAC** (Attribute-Based Access Control) | Policy evaluates subject, resource, and environmental attributes (time, location, device health) | Zero Trust policy engines; conditional access to Digital Twin APIs |
| **PBAC** (Policy-Based Access Control) | Centralized policy-as-code evaluated at the point of access | Modern Zero Trust Architecture (ZTA) implementations, often ABAC-derived |

RBAC remains the baseline for IEC 62443-3-3's **SR 2.1 (Authorization Enforcement)** requirement, while ABAC/PBAC is increasingly layered on top to support the contextual, continuous evaluation that Zero Trust requires.

### Zero Trust Architecture (ZTA)

**Foundational Tenets** (per **NIST SP 800-207**, the primary ZTA reference architecture):

1. All data sources and computing services are considered resources.
2. All communication is secured regardless of network location.
3. Access to individual resources is granted per-session, not per-network-segment.
4. Access is determined by dynamic policy, including observable state of client identity, application, and the requesting asset — and may include behavioral and environmental attributes.
5. The organization monitors and measures the integrity and security posture of all owned and associated assets.
6. All resource authentication and authorization are dynamic and strictly enforced before access is allowed.
7. The organization collects as much information as possible about the current state of assets, network infrastructure, and communications, and uses it to improve its security posture.

**Core ZTA Components (NIST SP 800-207)**

- **Policy Engine (PE)**: Makes the final access decision, computing trust algorithm output from available signals.
- **Policy Administrator (PA)**: Establishes or severs the communication path between subject and resource by issuing credentials/session tokens per the PE's decision.
- **Policy Enforcement Point (PEP)**: Enables, monitors, and terminates connections between subject and resource; this is the component actually gating access.

```mermaid
flowchart LR
    subgraph Untrusted["Subject (implicit trust zone eliminated)"]
        S[Human User / Device / Service]
    end
    subgraph ControlPlane["Zero Trust Control Plane"]
        PE[Policy Engine]
        PA[Policy Administrator]
        CDM[Continuous Diagnostics & Mitigation]
        Threat[Threat Intelligence Feed]
    end
    subgraph DataPlane["Data Plane"]
        PEP[Policy Enforcement Point]
        R[Resource: PLC / HMI / Digital Twin API]
    end

    S -->|Access request + credentials| PEP
    PEP -->|Query| PE
    CDM -->|Device posture signals| PE
    Threat -->|Risk signals| PE
    PE -->|Decision| PA
    PA -->|Session token / policy update| PEP
    PEP -->|Allow/Deny, per-session| R
```

### Machine and Device Identity

Connected assets require identity that is provisioned, rotated, and revocable independent of human oversight:

- **X.509 certificates** issued via an industrial Public Key Infrastructure (PKI), often rooted in a hardware Trusted Platform Module (TPM) or Secure Element, giving each device a unique, non-transferable cryptographic identity.
- **SPIFFE/SPIRE** (Secure Production Identity Framework for Everyone): an increasingly adopted open-source standard for workload identity issuance in distributed and edge-computing environments, including OT edge gateways and containerized Digital Twin microservices. It issues short-lived SVIDs (SPIFFE Verifiable Identity Documents) rather than long-lived static credentials, reducing the blast radius of credential theft.
- **Certificate lifecycle management**: automated enrollment (e.g., via **EST** — Enrollment over Secure Transport, or **SCEP** — Simple Certificate Enrollment Protocol), scheduled rotation, and immediate revocation on decommissioning, which addresses the "zombie identity" risk of a retired device retaining valid credentials.
- **Device attestation**: proving not just identity but current integrity state (e.g., verified boot chain, unmodified firmware hash) before granting network or application access — a precondition increasingly required by ZTA's continuous-verification tenet.

### Applying Zero Trust to OT/Industrial Environments

Direct translation of enterprise IT Zero Trust models to OT is discouraged; OT introduces constraints IT-native ZTA does not fully account for:

- **Latency sensitivity**: A PLC issuing a safety interlock command cannot tolerate the round-trip latency of a cloud-hosted policy engine; PEPs for time-critical control loops are typically deployed at the edge, close to or co-located with the asset, evaluating cached or locally-replicated policy.
- **Legacy asset constraints**: Many OT devices cannot run a modern authentication agent (no compute headroom, no update path). Zero Trust segmentation for these is frequently implemented at the network layer instead — a dedicated PEP (e.g., an industrial firewall or software-defined perimeter gateway) mediates access on the legacy device's behalf, since identity cannot be embedded in the device itself.
- **Availability over confidentiality**: In IT, the classic CIA priority is often Confidentiality > Integrity > Availability. In OT, this is frequently inverted to Availability > Integrity > Confidentiality, since a policy engine outage that blocks a legitimate safety-critical command can itself cause a hazardous condition. ZTA implementations in OT require fail-operational or fail-safe fallback modes for the PEP, not just fail-closed defaults.
- **Purdue Model integration**: Zero Trust segmentation is applied within and across Purdue levels, replacing the older "trust the OT network because it's air-gapped" assumption — an assumption increasingly false given IIoT and Digital Twin connectivity requirements.

### Identity and Access for the Digital Twin

- **Bidirectional trust boundary**: A Digital Twin platform is both a subject (queries telemetry, authenticates to source devices) and a resource (engineers, analysts, and downstream ML pipelines authenticate to it). Both directions require independent policy evaluation.
- **Least-privilege telemetry scoping**: A twin instance modeling a specific production line should hold credentials scoped only to that line's asset telemetry topics/endpoints, not fleet-wide read access, limiting blast radius if the twin service is compromised.
- **Write-path authorization is high-risk**: If the twin can push setpoint recommendations or configuration changes back to physical assets, that write path requires its own elevated authorization policy, typically requiring separate approval (human-in-the-loop) distinct from the read/telemetry-ingestion identity, per separation-of-duties principles.
- **Federated identity for cross-organizational twins**: In supply-chain or multi-tenant Digital Twin scenarios (e.g., an equipment vendor's twin service consuming a customer's asset telemetry), federated identity protocols (SAML 2.0, OpenID Connect/OAuth 2.0) allow cross-domain authentication without provisioning duplicate credential stores, though this introduces the identity provider itself as a critical trust anchor requiring its own hardening.

### Protocols and Standards Reference

| Protocol / Standard | Purpose |
| --- | --- |
| **OAuth 2.0 / OIDC** | Delegated authorization and federated authentication, common in Digital Twin API access |
| **SAML 2.0** | Enterprise SSO federation, legacy but still prevalent |
| **RADIUS / TACACS+** | Centralized AAA for network device administrative access |
| **LDAP / Active Directory** | Centralized identity directory, often bridged into OT via a one-way replica to avoid IT-OT coupling |
| **SPIFFE/SPIRE** | Workload/machine identity issuance for distributed and edge systems |
| **IEC 62443-3-3 SR 1.x / SR 2.x** | Identification & Authentication Control, Use Control foundational requirements |
| **NIST SP 800-207** | Zero Trust Architecture reference model |
| **NIST SP 800-63** | Digital Identity Guidelines (authentication assurance levels) |

### Example: Layered Access Policy for a Digital Twin Write-Back Path



```
Subject: engineer@plant-ops (human), via corporate IdP (OIDC)
Resource: Digital Twin Setpoint API → Line 3 Extruder Zone Controller
Policy evaluation (ABAC):
  - subject.role == "process_engineer"          → required
  - subject.mfa_verified == true                 → required
  - subject.device.compliance == "managed"       → required
  - resource.zone.SL-T <= subject.clearance_level → required
  - request.time within approved_maintenance_window → required OR
  - request.change_ticket.status == "approved"    → required
  - subject.location.network_segment == "engineering_vlan" → required
Enforcement:
  - PEP: OT-side reverse proxy at IDMZ boundary
  - Session: short-lived (15 min), re-evaluated per request, not per session
  - Fallback: on PE unavailability, PEP defaults to DENY for write-path; ALLOW for read-only telemetry (fail-safe asymmetry)
```

### Common Anti-Patterns

- **Shared service accounts** for HMI operator login, eliminating individual accountability and violating separation-of-duties.
- **Perimeter-only trust**: Treating "inside the OT VLAN" as sufficient authorization, the precise assumption Zero Trust is designed to eliminate.
- **Static, long-lived machine credentials** embedded in firmware images or configuration files, never rotated over the asset's operational lifetime.
- **No de-provisioning process**: Departed employees or decommissioned devices retaining valid credentials indefinitely.
- **Coarse-grained RBAC** where "Engineer" role grants blanket access to all zones and all assets rather than being scoped per zone/conduit per IEC 62443-3-2.

**Next Steps**

- IEC 62443-3-3 System Requirements (SR 1.1–1.13, Identification and Authentication Control in depth)
- PKI architecture for industrial environments: root CA, intermediate CA, and certificate lifecycle automation
- SPIFFE/SPIRE deployment patterns for containerized edge and Digital Twin microservices
- Continuous Diagnostics and Mitigation (CDM) and device posture assessment integration with policy engines
- Privileged Access Management (PAM) for OT engineering workstations and jump hosts
- Federated identity architectures for multi-tenant and supply-chain Digital Twin platforms