## Integration Security: OAuth, SAML, and Certificates


### Overview

Securing integrations between MRP/ERP systems and external applications (MES, WMS, TMS, PLM, CRM, e-commerce, banking) requires robust authentication, authorization, and encryption mechanisms. Three foundational technologies underpin most modern enterprise integration security: **OAuth 2.0** for API authorization, **SAML** for federated identity/single sign-on, and **X.509 certificates** for transport encryption and mutual authentication.

### Integration Security Landscape

```mermaid
flowchart TB
    A[User/System Identity] -->|SAML: Federated SSO| B[Identity Provider]
    B -->|Authenticated Session| C[ERP/MRP System]
    D[External System/App] -->|OAuth 2.0: API Authorization| E[Authorization Server]
    E -->|Access Token| F[ERP/MRP API]
    G[TLS/mTLS<br/>Certificate-Based Transport] -.->|Encrypts All Traffic| C
    G -.-> F
```

### OAuth 2.0 for API Authorization

#### Purpose and Core Concepts

OAuth 2.0 is an **authorization framework** (not authentication) that allows a client application to obtain limited access to a resource (e.g., an ERP API) on behalf of a resource owner, without sharing credentials directly with the client.

**Key Points**

- **Resource Owner**: the entity (user or system) that owns the data being accessed
- **Client**: the application requesting access (e.g., a WMS system calling the ERP API)
- **Authorization Server**: issues access tokens after authenticating the client/resource owner and verifying granted permissions
- **Resource Server**: the API being protected (e.g., the ERP's REST API endpoint)
- **Access Token**: a credential (typically a JWT or opaque string) presented with each API request, proving authorization was granted

#### OAuth 2.0 Grant Types Relevant to ERP Integration

**Client Credentials Grant** — the most common pattern for system-to-system (machine-to-machine) integration, where no human user is involved in the transaction:

```mermaid
flowchart LR
    A[Client System<br/>e.g., WMS] -->|Client ID + Secret| B[Authorization Server]
    B -->|Access Token| A
    A -->|API Request + Bearer Token| C[ERP Resource Server]
    C -->|Validates Token| D[Response Data]
```

- Suited for **backend integrations** (MES-to-ERP, WMS-to-ERP) where the integration itself is the authenticated entity, not an individual user
- The client authenticates directly with the authorization server using a client ID and client secret (or, more securely, a client certificate — see mTLS below)

**Authorization Code Grant** — used when a human user must explicitly authorize access, such as a sales rep's CRM session accessing ERP data on their behalf:

```mermaid
flowchart LR
    A[User] -->|1. Initiates Login| B[Client App e.g., CRM]
    B -->|2. Redirect to Login| C[Authorization Server]
    C -->|3. User Authenticates<br/>& Grants Consent| C
    C -->|4. Authorization Code| B
    B -->|5. Exchange Code for Token| C
    C -->|6. Access Token| B
    B -->|7. API Call + Token| D[ERP Resource Server]
```

- Should always be used with **PKCE (Proof Key for Code Exchange)** for public/native clients, mitigating authorization code interception attacks

#### Token Management Best Practices

**Key Points**

- **Short-lived access tokens** (typically minutes to an hour) paired with longer-lived **refresh tokens** limit the exposure window if a token is compromised
- **Scopes**: access tokens should be scoped to the minimum necessary permissions (e.g., `inventory:read` rather than full administrative access), following the principle of least privilege
- **Token revocation**: the authorization server must support immediate revocation of compromised tokens/credentials, and integration architecture should check revocation status appropriately rather than relying solely on token expiry
- **Secure credential storage**: client secrets and refresh tokens must be stored in secure credential vaults (e.g., HashiCorp Vault, Azure Key Vault, AWS Secrets Manager), never hardcoded in integration code or configuration files committed to version control

### SAML for Federated Identity and SSO

#### Purpose and Core Concepts

SAML (Security Assertion Markup Language) is an XML-based standard primarily used for **federated authentication** — enabling Single Sign-On (SSO) across systems, so users (and in some architectures, administrators configuring integrations) authenticate once with a central Identity Provider (IdP) rather than maintaining separate credentials per system.

**Key Points**

- **Identity Provider (IdP)**: the system that authenticates the user and issues SAML assertions (e.g., Okta, Azure AD/Entra ID, PingFederate)
- **Service Provider (SP)**: the application relying on the IdP's assertion to grant access (e.g., the ERP portal, CRM, or an integration management console)
- **SAML Assertion**: a signed XML document containing authentication statements and attributes about the user, transmitted from IdP to SP following successful authentication

#### Typical SAML SSO Flow

```mermaid
flowchart LR
    A[User Accesses<br/>ERP Portal] -->|1. Not Authenticated| B[SP: ERP Redirects<br/>to IdP]
    B -->|2. Login Request| C[Identity Provider]
    C -->|3. User Authenticates<br/>MFA, Credentials| C
    C -->|4. Signed SAML Assertion| D[SP: ERP Validates<br/>Signature & Attributes]
    D -->|5. Session Established| E[User Granted Access]
```

#### SAML vs OAuth: Complementary Roles

| Dimension | SAML | OAuth 2.0 |
| --- | --- | --- |
| Primary purpose | Authentication (who are you) / SSO | Authorization (what can you access) |
| Format | XML | JSON (typically, with JWT) |
| Typical use case | Human user SSO into ERP/portal applications | API access delegation, system-to-system integration |
| Common pairing | Often paired with OIDC (OpenID Connect) for modern API-centric auth | Frequently combined with OIDC for identity layer |

**Key Points**

- Many modern architectures use **SAML for user-facing SSO** into ERP/portal interfaces while using **OAuth 2.0 (often with OpenID Connect as the identity layer)** for API-level integration between systems — the two are frequently deployed together rather than as alternatives
- SAML assertions must have their **digital signature validated** by the Service Provider on every login to prevent assertion tampering or replay

### X.509 Certificates and Transport Security

#### TLS (Transport Layer Security)

**Key Points**

- All integration traffic — REST API calls, SOAP web services, file transfers — should be encrypted in transit using **TLS 1.2 or higher** (TLS 1.3 preferred where supported), preventing eavesdropping and man-in-the-middle attacks
- Certificates are issued by a **Certificate Authority (CA)**, either a public CA (for externally-facing endpoints) or an internal/private CA (common for internal system-to-system traffic within a corporate network)
- **Certificate expiration monitoring** is a frequently overlooked operational requirement; an expired certificate can abruptly break an integration that had been functioning reliably for months or years

#### Mutual TLS (mTLS)

For high-security system-to-system integrations (particularly banking/payment integrations discussed elsewhere in this chapter), **mutual TLS** requires both the client and server to present and validate certificates, providing stronger authentication than a bearer token alone.

```mermaid
flowchart LR
    A[Client System] -->|1. Presents Client Certificate| B[Server: ERP API Gateway]
    B -->|2. Validates Client Cert<br/>Against Trusted CA| B
    B -->|3. Presents Server Certificate| A
    A -->|4. Validates Server Cert| A
    A <-->|5. Encrypted Session<br/>Both Parties Authenticated| B
```

- Common in **Host-to-Host (H2H) banking integrations**, high-value B2B EDI connections, and zero-trust network architectures where identity verification of both endpoints is required, not just the server
- Requires certificate lifecycle management on both ends: issuance, renewal, revocation checking (via CRL or OCSP), and secure private key storage (often in a Hardware Security Module, or HSM, for the highest-security use cases)

#### Certificate Lifecycle Management

**Key Points**

- **Certificate Revocation Lists (CRL) / Online Certificate Status Protocol (OCSP)**: mechanisms for checking whether a certificate has been revoked before its natural expiration, important for detecting compromised certificates promptly
- **Automated renewal**: manual certificate renewal processes are a common source of integration outages; automated renewal (e.g., via ACME protocol, or enterprise certificate management platforms) reduces this operational risk significantly
- **Private key protection**: private keys corresponding to integration certificates must be stored securely (HSM, secure key vault) and never transmitted or embedded in application code

### Combined Security Architecture Example

```mermaid
flowchart TB
    subgraph "User-Facing Access"
    U[User] -->|SAML SSO| IDP[Identity Provider]
    IDP -->|Assertion| PORTAL[ERP Portal]
    end
    subgraph "System-to-System Integration"
    SYS[External System<br/>e.g., WMS] -->|OAuth Client Credentials| AUTH[Authorization Server]
    AUTH -->|Access Token| SYS
    SYS -->|API Call + Bearer Token<br/>over mTLS| API[ERP API Gateway]
    end
    API -->|Token Validated,<br/>mTLS Cert Validated| ERP[ERP Core System]
    PORTAL --> ERP
```

### Additional Security Considerations

**Key Points**

- **API rate limiting and throttling**: beyond authentication/authorization, API gateways should enforce rate limits per client to prevent abuse (intentional or accidental, e.g., a misconfigured integration in a retry loop) from degrading service for other consumers
- **Least privilege access**: both OAuth scopes and any service-account-based access should be scoped as narrowly as possible to the specific integration's functional needs
- **Audit logging**: all authentication events, token issuance, and API access should be logged with sufficient detail to support security investigations and compliance audits
- **Secrets rotation**: client secrets, certificates, and API keys should be rotated on a defined schedule (not left static indefinitely), with rotation processes tested to avoid integration disruption during rotation events
- **Network-level controls**: IP allowlisting, VPN/private connectivity (e.g., AWS PrivateLink, Azure Private Link), or dedicated network circuits provide defense-in-depth beyond application-layer authentication, particularly for the highest-sensitivity integrations (banking, PLM intellectual property)

### Comparative Summary

| Technology | Primary Function | Typical Use in MRP/ERP Integration |
| --- | --- | --- |
| OAuth 2.0 | API authorization | System-to-system API access (MES, WMS, CRM integrations) |
| SAML | Federated authentication/SSO | Human user login to ERP portals and admin consoles |
| OpenID Connect (OIDC) | Identity layer atop OAuth | Modern combined authentication + API authorization |
| TLS | Transport encryption | All integration traffic in transit |
| mTLS | Mutual authentication + encryption | High-security system-to-system links (banking, EDI) |

### Common Pitfalls

- **Using long-lived, unscoped API keys instead of OAuth**: static API keys with broad access are a common legacy pattern that lacks the expiration, scoping, and revocation capabilities OAuth provides — a significant security regression in modern architectures
- **Neglecting certificate expiration monitoring**: certificate-related outages are a frequent, avoidable cause of integration downtime; proactive expiration alerting (well before the expiry date) is essential
- **Confusing authentication and authorization**: treating OAuth as sufficient for verifying "who" is calling (authentication) when it is fundamentally an authorization framework — pairing it with OpenID Connect (which adds an identity token) addresses this gap
- **Hardcoding credentials or embedding private keys in code/configuration files**: a persistent and serious security risk, particularly when such code repositories may not be adequately access-controlled
- **Overly broad OAuth scopes**: granting integrations full read/write access to the entire ERP API surface when only a narrow subset of endpoints is actually needed, unnecessarily expanding the blast radius of any credential compromise

**Related Topics**

- OpenID Connect (OIDC) and Identity Token Design
- API Gateway Architecture and Rate Limiting
- Secrets Management and Credential Vaulting
- Zero-Trust Network Architecture for Enterprise Integration
- Certificate Lifecycle Automation (ACME, Enterprise CA)
- Role-Based Access Control (RBAC) vs Attribute-Based Access Control (ABAC)
- Security Audit Logging and SIEM Integration