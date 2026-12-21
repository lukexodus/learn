## Open Banking and Open Data Initiatives


### Introduction and Scope

Open banking is a model in which customers can direct their banks and other account providers to share their data, or to initiate payments, with authorised third parties through standardised, secured Application Programming Interfaces (APIs). Open data initiatives publish datasets under open licences so that anyone can access, reuse, and redistribute them without individual permission.

Both practices turn closed data silos into interoperable platforms, which makes them core mechanisms of digital ecosystems. Their link to digital maturity and sustainability has four parts:

- **Digital maturity:** an organisation must expose capabilities as managed products, govern consent, and partner with outside parties at scale.
- **Economic sustainability:** the ecosystem needs a viable funding and incentive model.
- **Resource efficiency:** shared standards and controlled API usage reduce duplicated integration effort and unnecessary compute.
- **Social and environmental sustainability:** financial inclusion, transparent public data, and environmental data reuse.

**Key Points**

- Open banking is customer-permissioned data sharing and payment initiation. Open data is unrestricted publication under an open licence.
- Open finance extends open banking beyond payment accounts to savings, investments, pensions, insurance, and credit data.
- Regulation, standards, trust frameworks, and liability rules matter as much as the APIs.
- Regulatory status is changing in several jurisdictions (US, EU, UK, Philippines). This reference includes a dated snapshot as of early October 2026 that should be verified against primary sources.
- Maturity is measured by ecosystem outcomes (adoption, reliability, trust, inclusion), not by the number of APIs published.

### Core Definitions and Terminology

| Term | Meaning |
| --- | --- |
| Open banking | Regulated or industry-led sharing of bank account data and payment initiation with authorised third parties via APIs, with customer consent |
| Open finance | Open banking generalised to a wider range of financial products and data (investments, pensions, insurance, mortgages, credit) |
| Open data | Data anyone can freely use, modify, and share, subject at most to attribution and share-alike requirements |
| Open government data | Open data published by public bodies (budgets, statistics, procurement, geospatial, transport) |
| Data portability | A person's right or ability to obtain their data in a reusable form and move it between services |
| Screen scraping | Accessing account data by replaying customer credentials in a bank's web interface. It is fragile and widely considered less secure than API access |
| Pay by bank / account-to-account (A2A) | Payments initiated through bank APIs and settled over bank payment rails instead of card networks |
| Variable Recurring Payments (VRP) | Open banking mandates that let a customer authorise a provider to make repeated payments of variable amounts within agreed limits |
| TPP | Third-Party Provider: a regulated firm that accesses account data or initiates payments on a customer's behalf |
| AISP / PISP | Account Information Service Provider / Payment Initiation Service Provider (PSD2 terminology) |
| ASPSP | Account Servicing Payment Service Provider: the bank or institution holding the account |
| SCA | Strong Customer Authentication: authentication using at least two independent factors from knowledge, possession, and inherence |
| FAPI | Financial-grade API: a security profile of OAuth 2.0 and OpenID Connect hardened for high-risk APIs |
| CDR | Consumer Data Right: Australia's economy-wide data-sharing framework |
| FiDA | Financial Data Access: the EU's proposed open finance regulation |
| DCAT | Data Catalog Vocabulary: a W3C standard for describing datasets and distributions |

### The Data Sharing Spectrum

Data access is a spectrum, not a binary. The Open Data Institute's "data spectrum" frames it as closed, shared, and open. Open banking sits in the shared zone because access is restricted to authorised parties and gated by customer consent. It is not "open data" in the licensing sense.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300" width="760" height="300" role="img">
<title>Data Sharing Spectrum (svg_diagram)</title>
<rect width="760" height="300" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Data Sharing Spectrum (svg_diagram)</text>
<rect x="20" y="50" width="220" height="150" rx="10" fill="#fde8e8" stroke="#c0392b" stroke-width="2" />
<text x="130" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Closed</text>
<text x="130" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Internal records</text>
<text x="130" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Confidential data</text>
<text x="130" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Staff-only access</text>
<rect x="270" y="50" width="220" height="150" rx="10" fill="#fff4d6" stroke="#d68910" stroke-width="2" />
<text x="380" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Shared</text>
<text x="380" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Consent-based APIs</text>
<text x="380" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Open banking / open finance</text>
<text x="380" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Authorised third parties only</text>
<rect x="520" y="50" width="220" height="150" rx="10" fill="#e3f6e8" stroke="#1e8449" stroke-width="2" />
<text x="630" y="80" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#1a1a1a">Open</text>
<text x="630" y="112" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Public datasets</text>
<text x="630" y="136" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Open licence, free reuse</text>
<text x="630" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">e.g. branch, ATM, product data</text>
<line x1="20" y1="228" x2="740" y2="228" stroke="#333333" stroke-width="2" marker-end="url(#arrowhead)" />
<text x="380" y="252" text-anchor="middle" font-family="Arial, sans-serif" font-size="13" fill="#1a1a1a">Increasing accessibility and reuse</text>
<text x="380" y="282" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Open banking operates in the shared zone: access is gated by authorisation and customer consent</text>
</svg>

### Why These Initiatives Exist

#### Economic Rationale

- **Switching costs and lock-in:** when a customer's transaction history is only usable inside one institution, moving providers is costly. Portability lowers that cost and increases competitive pressure.
- **Data as a non-rival good:** sharing a copy of data does not deplete it, so the value created by recombining datasets can exceed the value of any single holder's use.
- **Multi-sided markets:** the ecosystem links customers, data holders, and data users, and each side's participation raises the value for the others.
- **Integration economics:** without a common standard, every data user must build and maintain a bespoke integration with every data holder. With $m$ data holders and $k$ data users:

$$I_{bilateral} = m \cdot k \qquad I_{standard} = m + k$$

For $m = 30$ banks and $k = 50$ third parties, bilateral integration needs $1500$ connections, while a shared standard needs $80$. Fewer bespoke integrations also means lower maintenance effort and infrastructure overhead, which is a sustainability benefit.

- **Network effects (stylised):** the number of possible pairwise connections among $n$ participants is $\frac{n(n-1)}{2}$. Metcalfe-style reasoning treats ecosystem value as growing faster than linearly in $n$. This is a stylised heuristic, and its empirical validity is debated.

#### Policy Objectives

- Competition and innovation in financial services.
- Consumer control over personal financial data.
- Financial inclusion, for example credit access for people with thin credit files but visible cash flow.
- Payment efficiency, by offering alternatives to card-network payments.
- Public transparency and accountability, through open government data.

### Ecosystem Roles and Architecture

```mermaid
flowchart LR
    C["Customer / Data Subject"]
    DH["Data Holder (Bank, Insurer, Utility)"]
    API["Standardised APIs and Consent Layer"]
    TPP["Authorised Third Parties (AISP, PISP, FISP)"]
    AGG["Data Aggregators / Consent Managers"]
    REG["Regulators and Oversight Bodies"]
    STD["Standards Body, Directory, Trust Framework"]
    SVC["Value-Added Services (PFM, lending, payments, ESG)"]
    C -->|"grants / revokes consent"| API
    DH -->|"exposes data and functions"| API
    API --> AGG
    API --> TPP
    AGG --> TPP
    TPP --> SVC
    SVC --> C
    REG -.->|"supervises"| DH
    REG -.->|"authorises"| TPP
    STD -.->|"specifications, certificates, registry"| API
```

| Role | Description | Regulatory / framework terms |
| --- | --- | --- |
| Customer | The individual or business whose data is shared and who grants consent | PSU (Payment Service User), consumer, data subject |
| Data holder | Institution that holds the data and exposes APIs | ASPSP (EU/UK), data holder (CDR), FIP (India) |
| Data user | Regulated or accredited entity consuming data or initiating payments | TPP/AISP/PISP, accredited data recipient, FIU (India) |
| Intermediary | Provider that connects many data holders to many data users or manages consent | Aggregator, Account Aggregator (India, data-blind consent manager) |
| Regulator | Authorises participants, supervises conduct, enforces rules | FCA, BSP, ACCC/OAIC, CFPB, national competent authorities |
| Standards body / scheme operator | Defines technical specifications and, where applicable, commercial rules | Open Banking Limited (UK, transitioning), OFOC (Philippines), FDX (US), Berlin Group (EU) |
| Trust directory | Registry of authorised participants and their certificates or keys | Open Banking Directory, eIDAS-based certificate infrastructure |

### Global Models and Regulatory Landscape

| Jurisdiction | Primary model | Key instruments | Notable features |
| --- | --- | --- | --- |
| United Kingdom | Regulator-mandated for the largest banks, then industry-led evolution | Competition and Markets Authority retail banking order (2017), UK payment services regulations | Common API standard, variable recurring payments, transition to a permanent standards body |
| EU/EEA | Directive-driven | PSD2 (Directive (EU) 2015/2366) and its regulatory technical standards on SCA and secure communication | Dedicated interface requirement, fallback rules, fragmented API standards across market initiatives |
| United States | Historically market-led, with a statutory basis | Dodd-Frank Section 1033, CFPB Personal Financial Data Rights rule (2024) | FDX API standard, aggregator-centric ecosystem |
| Australia | Economy-wide statutory right | Consumer Data Right legislation (2019) | Sector rollouts (banking, then energy and others), central Data Standards Body |
| Brazil | Central bank-led phased programme | Banco Central do Brasil Open Finance regulation (phased from 2021) | Expanded beyond banking to investments, insurance, pensions |
| India | Consent-manager architecture | RBI Account Aggregator framework | Aggregators are data-blind consent managers, with FIP/FIU roles and an industry alliance (Sahamati) |
| Singapore | Guidelines and public-private data exchange | MAS and industry API Playbook, SGFinDex (2020) | Links public-sector and financial data via national digital identity |
| Philippines | Industry-led with central bank oversight | BSP Circular No. 1122 (Open Finance Framework) | Tiered implementation, industry-led oversight committee, regulatory sandbox approach |

#### Status Snapshot (as of early October 2026)

This area is moving quickly. Treat the entries below as dated observations and verify them against primary sources before relying on them.

**United States**

- The CFPB finalized its Personal Financial Data Rights rule under Section 1033 in October 2024, with staggered compliance dates from April 2026 to April 2030 and a prohibition on fees for access. [orrick](https://infobytes.orrick.com/2024-10-25/cfpb-finalizes-personal-financial-data-rights-under-section-1033/)
- A federal district court in Kentucky enjoined the CFPB from enforcing the rule until the agency completes its reconsideration. [bankerscompliance](https://blog.bankerscompliance.com/en/section-1033-compliance-date-further-delayed)
- In August 2025 the CFPB opened an advance notice of proposed rulemaking asking who qualifies as a representative of the consumer, whether providers may charge access fees, and how to handle data security and privacy. [cooley](https://www.cooley.com/news/insight/2025/2025-08-27-cfpb-reconsiders-section-1033-rule-signaling-potential-overhaul-of-personal-financial-data-rights-framework)[sheppard](https://www.sheppard.com/insights/blogs/cfpb-reopens-data-rights-debate-with-new-1033-rulemaking)
- One tracker lists the rule as enjoined and under reconsideration, and notes that FDX was recognised as the first standard-setting body under Section 1033. [openbankingtracker](https://openbankingtracker.com/regulation/usa-1033)

**European Union**

- The Council and Parliament reached provisional agreement on PSD3 and the Payment Services Regulation (PSR) on 27 November 2025, replacing PSD2. Authorised open banking providers must be able to access payment account data, and banks must give payment institutions non-discriminatory access. [taylorwessing](https://www.taylorwessing.com/fr/insights-and-events/insights/2025/11/eu-lawmakers-strike-a-deal-on-payments-reforms)
- The Parliament's ECON Committee approved the agreed texts on 5 May 2026, formal adoption was expected later in 2026, and banks remain barred from charging third-party providers for statutory account access. [thepaypers](https://thepaypers.com/regulations/interviews/beyond-compliance-the-strategic-impact-of-psd3-and-psr)
- The new framework adds more prescriptive requirements for API performance and uptime. [jdsupra](https://www.jdsupra.com/legalnews/psd3-and-the-payment-services-4770204/)
- One practitioner summary expects Official Journal publication in the second half of 2026, entry into force 20 days later, and general application 21 months after that. [Unverified] This timeline comes from a single secondary source and should be treated as a planning estimate. [finologee](https://finologee.com/2026/03/26/)
- **FiDA (open finance):** As of 10 September 2026, an Austrian Chamber of Commerce briefing reports no scheduled trilogue sessions and no active negotiation under the Irish Council Presidency. That leaves it uncertain whether the file proceeds in the current Commission term, while the Commission continues to back the open finance concept. In April 2026 the Commission circulated a non-paper on options for finalising the trilogue negotiations. [wko](https://www.wko.at/information-consulting/finanzdienstleister/fida-financial-data-access)[europa](https://data.consilium.europa.eu/doc/document/WK-5041-2026-INIT/en/pdf)

**United Kingdom**

- The FCA expects the Future Entity, successor to Open Banking Limited, to become the primary standard-setting body for UK open banking APIs, subject to legislation. It is to be industry-funded, will not be a public body, and may later expand into open finance. [fca](https://www.fca.org.uk/publications/feedback-statements/fs25-4-design-future-entity-open-banking)[openbankingexpo](https://www.openbankingexpo.com/news/fca-outlines-future-entity-design-for-uk-open-banking/)
- An FCA letter published in January 2026 describes 2026 as a landmark year, with live variable recurring payments expected in Q1 and HM Treasury legislation under the Data (Use and Access) Act to give the FCA new rule-making powers over open banking. [Unverified] Whether commercial VRP is live at scale should be checked against current FCA and scheme-operator sources. [regulationtomorrow](https://www.regulationtomorrow.com/2026/01/open-banking-process-to-establish-a-future-entity/)
- One industry source expects the related statutory instrument to be laid in Q4 2026. [Unverified] [token](https://stg.token.io/blog/uk-payments-forward-plan-2026-what-it-means-for-a2a-payments-and-open-banking)

**Philippines**

- BSP Circular No. 1122, issued 17 June 2021, set out the Open Finance Framework as part of the Digital Payments Transformation Roadmap. BSP-supervised institutions above a supervisory rating threshold may participate automatically, while others need BSP approval or OFOC registration. [conventuslaw](https://conventuslaw.com/report/philippines-open-finance-a-case-study-for-the/)
- Implementation is tiered by data sensitivity, data type, and data holder type, and an industry-led Open Finance Oversight Committee is to set standards. [bworldonline](https://www.bworldonline.com/?p=387196)
- The BSP launched the Open Finance PH Pilot in June 2023 with IFC support, under a Revised Open Finance Roadmap covering 2023 to 2027. [ifc](https://www.ifc.org/en/pressroom/2023/ifc-and-philippine-central-bank-pave-the-way-for-banking-transformation-with-launch-of-open-finance-ph-pilot)
- A third-party tracker describes the technical API standards as still in development and implementation as being at an early stage. [Unverified] [fiskil](https://www.fiskil.com/open-finance-tracker/philippines)

### Technical Foundations

#### Protocol Stack

- **OAuth 2.0 (RFC 6749)** is the authorisation framework in which a client obtains a scoped access token from an authorisation server after the resource owner consents.
- **OpenID Connect** adds an identity layer (ID tokens) on top of OAuth 2.0.
- **FAPI (Financial-grade API)** is an OpenID Foundation security profile that tightens OAuth 2.0 and OpenID Connect for high-risk APIs. FAPI 1.0 Advanced and the successor FAPI 2.0 profile are the common references.
- **PKCE (RFC 7636)** binds an authorisation code to the client instance that requested it, which prevents code interception and injection.
- **PAR, Pushed Authorization Requests (RFC 9126)**, has the client send authorisation parameters directly to the server over a back channel and receive a short-lived `request_uri`. This protects parameters from tampering in the browser.
- **RAR, Rich Authorization Requests (RFC 9396)** expresses fine-grained permissions as structured `authorization_details`, such as which data types and actions are consented to.
- **Sender-constrained tokens** bind an access token to a client key so a stolen token cannot be replayed. Mutual TLS (RFC 8705) and DPoP (RFC 9449) are the two main mechanisms.
- **Issuer identification (RFC 9207)** helps clients detect mix-up attacks when they work with multiple authorisation servers.
- **Client authentication** commonly uses `private_key_jwt` (RFC 7523) or mutual TLS, with client identity anchored in a directory or certificate infrastructure. In the EU this is typically eIDAS qualified certificates.

#### Consent Journey

```mermaid
sequenceDiagram
    autonumber
    actor C as Customer
    participant T as TPP App
    participant A as Bank Authorisation Server
    participant R as Bank Resource API
    C->>T: Choose to link bank account
    T->>A: POST /par with PKCE challenge, authorization_details, client assertion
    A-->>T: request_uri and expires_in
    T->>C: Redirect to authorize endpoint with request_uri
    C->>A: Authenticate with SCA and review consent
    A-->>C: Redirect back with authorisation code
    C->>T: Callback with code, state, and issuer
    T->>A: POST /token with code, code_verifier, client assertion
    A-->>T: Sender-constrained access token and refresh token
    T->>R: GET /accounts/ID/transactions with token
    R-->>T: Transactions JSON
    T-->>C: Display insights
```

#### Consent Lifecycle

```mermaid
stateDiagram-v2
    [*] --> AwaitingAuthorisation: Consent created
    AwaitingAuthorisation --> Authorised: Customer approves with SCA
    AwaitingAuthorisation --> Rejected: Customer declines
    Authorised --> Revoked: Customer or TPP revokes
    Authorised --> Expired: Expiry or re-consent deadline passes
    Authorised --> Consumed: Single-use consent fulfilled
    Rejected --> [*]
    Revoked --> [*]
    Expired --> [*]
    Consumed --> [*]
```

Status names vary by standard. The pattern of created, authorised, and then revoked, expired, or consumed is common across implementations. Re-authentication intervals for account information access are set by regulation and have been adjusted over time (for example, the EU and UK moved from 90-day to 180-day cycles).

#### Strong Customer Authentication

SCA requires at least two independent elements from knowledge (something you know), possession (something you have), and inherence (something you are). For payments, regulation typically also requires dynamic linking, meaning the authentication code is bound to the amount and payee. Redirect and decoupled flows are the common patterns, with app-to-app redirection to reduce friction on mobile.

#### API Design and Data Models

Typical resource families are accounts, balances, transactions, standing orders, direct debits, beneficiaries, parties, and statements. Payment initiation adds payment consents, payment orders, and status resources.

**Example** (illustrative OpenAPI fragment)

```yaml
openapi: 3.0.3
info:
  title: Account Information API
  version: 1.0.0
paths:
  /accounts/{AccountId}/transactions:
    get:
      summary: Retrieve transactions for an account covered by an active consent
      parameters:
        - name: AccountId
          in: path
          required: true
          schema: { type: string }
        - name: fromBookingDateTime
          in: query
          schema: { type: string, format: date-time }
        - name: toBookingDateTime
          in: query
          schema: { type: string, format: date-time }
        - name: x-fapi-interaction-id
          in: header
          schema: { type: string, format: uuid }
      responses:
        "200":
          description: Transactions returned
        "401":
          description: Missing or invalid token
        "403":
          description: Consent does not cover this account or permission
        "429":
          description: Rate limit exceeded
      security:
        - oauth2: [accounts]
```

**Output** (illustrative response, simplified)

```json
{
  "Data": {
    "Transaction": [
      {
        "AccountId": "acc-001",
        "TransactionId": "tx-9001",
        "Amount": { "Amount": "1250.00", "Currency": "PHP" },
        "CreditDebitIndicator": "Debit",
        "Status": "Booked",
        "BookingDateTime": "2026-09-14T09:12:00+08:00",
        "TransactionInformation": "Electricity bill",
        "MerchantDetails": {
          "MerchantName": "Example Utility Co",
          "MerchantCategoryCode": "4900"
        }
      }
    ]
  },
  "Links": { "Self": "https://api.bank.example/v1/accounts/acc-001/transactions" },
  "Meta": { "TotalPages": 1 }
}
```

Behaviour, field names, and error semantics differ across standards (Berlin Group, UK Read/Write, FDX, CDR) and across provider implementations. Always verify against the specification version in use.

#### Threats and Mitigations

| Threat | Description | Typical mitigation |
| --- | --- | --- |
| Authorisation code interception or injection | An attacker obtains or substitutes the code | PKCE, PAR, `state` and `nonce` validation |
| Mix-up attacks | A client is tricked into sending a code or token to the wrong server | Issuer identification (RFC 9207), per-issuer redirect handling |
| Token theft and replay | A stolen bearer token is used by another party | Sender-constrained tokens (mTLS or DPoP), short token lifetimes |
| TPP impersonation | A rogue app poses as a legitimate provider | Directory-backed certificates, registered redirect URIs, signed software statements |
| Consent phishing and dark patterns | Customers are misled into granting broad access | Clear consent screens, SCA, notifications, a permission dashboard for revocation |
| Broken object-level authorisation | One consent used to read another customer's or account's data | Authorisation checks tied to the consent's account list on every request (OWASP API Security Top 10 category) |
| Excessive data exposure | Responses include fields beyond the consented permissions | Permission-based field filtering, data minimisation |
| Abuse and resource exhaustion | Unbounded polling or scraping degrades service | Per-TPP quotas, rate limiting, caching guidance |
| TPP-side data breach | Downstream leakage of retrieved data | Supervision of TPPs, encryption, retention limits, contractual controls |
| Authorised push payment fraud | Customers are manipulated into paying fraudsters | Payee verification, risk signals, fraud-data sharing, clear liability rules |

#### Performance and Operational Metrics

Availability and error budgets are the core service-level indicators:

$$A = \frac{T_{up}}{T_{total}} \times 100\%$$



$$D_{max} = (1 - A_{target}) \times T_{total}$$

For a 30-day month ($T_{total} = 43200$ minutes), a target of $99.5\%$ allows $216$ minutes of downtime, $99.9\%$ allows $43.2$ minutes, and $99.99\%$ allows about $4.3$ minutes.

Consent journey health is tracked with a conversion ratio:

$$C_{conv} = \frac{N_{authorised}}{N_{initiated}}$$

Resource consumption scales with polling behaviour. For $N$ active consents, $p$ polls per day per consent, and $d$ days:

$$C = N \cdot p \cdot d$$

At $N = 100000$, $p = 4$, and $d = 30$, the load is $12{,}000{,}000$ calls per month. Hourly polling ($p = 24$) multiplies that sixfold to $72{,}000{,}000$. This is why regulatory limits on unattended access (PSD2 technical standards limit account information access without the customer present to roughly four times per 24 hours, with variations by jurisdiction), caching, and event-driven notification patterns matter for both cost and energy use.

### Worked Example: Initiating Account Linking with PAR and a Signed Client Assertion

**Example** (TypeScript, illustrative; uses the `jose` library and Node's built-in `fetch`)

```ts
import { SignJWT, importPKCS8 } from "jose";
import { createHash, randomBytes, randomUUID } from "node:crypto";

const ISSUER = "https://auth.bank.example";            // authorisation server identifier
const CLIENT_ID = "tpp-budget-app";                     // issued at onboarding
const REDIRECT_URI = "https://app.example/callback";    // pre-registered

const b64url = (buf: Buffer) => buf.toString("base64url");

async function buildClientAssertion(pem: string, kid: string): Promise<string> {
  const key = await importPKCS8(pem, "PS256");
  return new SignJWT({})
    .setProtectedHeader({ alg: "PS256", kid })
    .setIssuer(CLIENT_ID)
    .setSubject(CLIENT_ID)
    .setAudience(ISSUER)
    .setJti(randomUUID())
    .setIssuedAt()
    .setExpirationTime("60s")
    .sign(key);
}

export async function startAccountLinking(pem: string, kid: string) {
  const codeVerifier = b64url(randomBytes(32));
  const codeChallenge = b64url(createHash("sha256").update(codeVerifier).digest());
  const state = b64url(randomBytes(16));

  // Profile-specific structured permissions (RAR); field names vary by scheme
  const authorizationDetails = [
    {
      type: "account_information",
      actions: ["read"],
      datatypes: ["accounts", "balances", "transactions"],
      expires_at: "2027-03-31T00:00:00Z",
    },
  ];

  const parRes = await fetch(`${ISSUER}/par`, {
    method: "POST",
    headers: { "content-type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      client_id: CLIENT_ID,
      response_type: "code",
      redirect_uri: REDIRECT_URI,
      code_challenge: codeChallenge,
      code_challenge_method: "S256",
      state,
      authorization_details: JSON.stringify(authorizationDetails),
      client_assertion_type: "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
      client_assertion: await buildClientAssertion(pem, kid),
    }),
  });
  if (!parRes.ok) throw new Error(`PAR failed: ${parRes.status}`);
  const { request_uri } = (await parRes.json()) as { request_uri: string; expires_in: number };

  const authorizeUrl = new URL(`${ISSUER}/authorize`);
  authorizeUrl.searchParams.set("client_id", CLIENT_ID);
  authorizeUrl.searchParams.set("request_uri", request_uri);

  return { authorizeUrl: authorizeUrl.toString(), codeVerifier, state };
}

export async function exchangeCode(code: string, codeVerifier: string, pem: string, kid: string) {
  const res = await fetch(`${ISSUER}/token`, {
    method: "POST",
    headers: { "content-type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "authorization_code",
      code,
      redirect_uri: REDIRECT_URI,
      code_verifier: codeVerifier,
      client_id: CLIENT_ID,
      client_assertion_type: "urn:ietf:params:oauth:client-assertion-type:jwt-bearer",
      client_assertion: await buildClientAssertion(pem, kid),
    }),
  });
  if (!res.ok) throw new Error(`Token exchange failed: ${res.status}`);
  return res.json();
}
```

**Output** (typical PAR response shape)

```json
{
  "request_uri": "urn:ietf:params:oauth:request_uri:6esc_11ACC5bwc014ltc14eY22c",
  "expires_in": 60
}
```

The `request_uri` is single-use and short-lived, and the customer is redirected to `/authorize` with it. A production client must also validate `state` and the `iss` callback parameter, use sender-constrained tokens (DPoP or mutual TLS), register through the scheme's directory, and handle token refresh, consent revocation, and error retry policies. Exact endpoint paths, algorithms, and parameter names depend on the provider and the profile it implements.

### Worked Example: Cash-Flow Affordability Assessment

Open banking transaction data lets a lender assess affordability from observed cash flow instead of relying only on credit bureau files. With monthly inflows $I$, essential outflows $E$, existing debt payments $D$, and a proposed loan payment $L$:

$$AR = \frac{L}{I - E - D}$$

**Example**

| Input | Value (PHP) |
| --- | --- |
| Average monthly inflows $I$ | 45,000 |
| Essential outflows $E$ | 28,000 |
| Existing debt payments $D$ | 6,000 |
| Proposed loan payment $L$ | 5,000 |

Disposable income is $45000 - 28000 - 6000 = 11000$, so $AR = \frac{5000}{11000} \approx 0.4545$.

**Output:** with an illustrative policy threshold of $AR \le 0.5$, the applicant passes. Real lending models use many more features and must be validated for fairness, explainability, and data-quality issues such as irregular income, transfers between a customer's own accounts, and miscategorised transactions.

### Worked Example: Spend-Based Carbon Footprint from Transaction Data

Consented transaction data can feed spend-based carbon accounting, where emissions are estimated by multiplying spend in each category by an emission factor:

$$E = \sum_{i=1}^{k} S_i \cdot EF_i$$

Here $S_i$ is spend in category $i$ and $EF_i$ is the emission factor for that category. Real factors come from environmentally extended input-output databases or other published sources, subject to their licence terms. The values below are placeholders for demonstration only.

**Example** (Python)

```python
from collections import defaultdict

# Placeholder factors in kgCO2e per 1,000 PHP spent -- demonstration values only
EMISSION_FACTORS = {
    "groceries": 1.8,
    "fuel": 4.5,
    "utilities_electricity": 3.2,
    "public_transport": 1.1,
    "dining": 1.5,
}
DEFAULT_FACTOR = 1.0

transactions = [
    {"category": "groceries", "amount_php": 8500},
    {"category": "fuel", "amount_php": 3200},
    {"category": "utilities_electricity", "amount_php": 4100},
    {"category": "public_transport", "amount_php": 1200},
    {"category": "dining", "amount_php": 2600},
]

totals = defaultdict(float)
for tx in transactions:
    factor = EMISSION_FACTORS.get(tx["category"], DEFAULT_FACTOR)
    totals[tx["category"]] += (tx["amount_php"] / 1000) * factor

total_kg = sum(totals.values())
spend = sum(tx["amount_php"] for tx in transactions)

for category, kg in sorted(totals.items(), key=lambda item: item[1], reverse=True):
    print(f"{category}: {kg:.2f} kgCO2e")
print(f"TOTAL: {total_kg:.2f} kgCO2e")
print(f"Intensity: {total_kg / (spend / 1000):.2f} kgCO2e per 1,000 PHP")
```

**Output**



```
groceries: 15.30 kgCO2e
fuel: 14.40 kgCO2e
utilities_electricity: 13.12 kgCO2e
dining: 3.90 kgCO2e
public_transport: 1.32 kgCO2e
TOTAL: 48.04 kgCO2e
Intensity: 2.45 kgCO2e per 1,000 PHP
```

Spend-based estimates are coarse. Price changes distort them, merchant category codes may not reflect what was purchased, and factors vary by region and year. They suit awareness and prioritisation, not audited reporting.

### Open Data Initiatives

#### Principles and Standards

- **Open Definition (Open Knowledge Foundation):** open data can be freely accessed, used, modified, and shared, subject at most to attribution and share-alike.
- **Eight Open Government Data Principles (2007):** complete, primary, timely, accessible, machine processable, non-discriminatory, non-proprietary, and license-free.
- **International Open Data Charter (2015) principles:**
  - Open by default
  - Timely and comprehensive
  - Accessible and usable
  - Comparable and interoperable
  - For improved governance and citizen engagement
  - For inclusive development and innovation
- **Five-star open data scheme (Tim Berners-Lee, 2010):**
  1. Available online under an open licence
  2. Structured, machine-readable
  3. Non-proprietary format such as CSV
  4. Uses URIs to identify things
  5. Linked to other data
- **FAIR principles (2016):** Findable, Accessible, Interoperable, Reusable. FAIR concerns the data's reusability and does not by itself imply it is open.
- **Common licences:** CC0, CC BY 4.0, and the Open Data Commons Open Database License (ODbL), plus national government licences.
- **Common technologies:** CKAN and similar catalog platforms, DCAT and DCAT-AP metadata, schema.org `Dataset`, CSV on the Web, JSON-LD, and OpenAPI for API-based access.

#### Publishing Pipeline

```mermaid
flowchart TD
    A["Identify and prioritise datasets"] --> B["Assess privacy, security, and licensing"]
    B --> C["Clean, validate, and standardise"]
    C --> D["Describe with DCAT metadata"]
    D --> E["Apply open licence"]
    E --> F["Publish in catalog and via API"]
    F --> G["Monitor usage and data quality"]
    G --> H["Collect feedback and iterate"]
    H --> A
```

**Example** (DCAT metadata in JSON-LD for a local government dataset)

```json
{
  "@context": {
    "dcat": "http://www.w3.org/ns/dcat#",
    "dct": "http://purl.org/dc/terms/",
    "xsd": "http://www.w3.org/2001/XMLSchema#"
  },
  "@type": "dcat:Dataset",
  "dct:title": "Municipal Budget Execution, FY 2025",
  "dct:description": "Quarterly appropriations, obligations, and disbursements by department.",
  "dct:issued": { "@value": "2026-03-31", "@type": "xsd:date" },
  "dct:publisher": "Example City Government",
  "dct:license": { "@id": "https://creativecommons.org/licenses/by/4.0/" },
  "dcat:keyword": ["budget", "local government", "open data"],
  "dcat:distribution": {
    "@type": "dcat:Distribution",
    "dcat:mediaType": "text/csv",
    "dcat:downloadURL": { "@id": "https://data.example.gov/budget-2025.csv" }
  }
}
```

#### Policy and Legal Anchors

- **EU Open Data Directive (Directive (EU) 2019/1024)** governs reuse of public-sector information and introduces "high-value datasets" in thematic categories such as geospatial, environment, meteorological, statistics, company ownership, and mobility data. These are specified by an implementing regulation applicable from June 2024.
- **EU Data Governance Act (Regulation (EU) 2022/868)** creates mechanisms for reusing protected public-sector data and for data intermediaries.
- **EU Data Act (Regulation (EU) 2023/2854)** sets rules on access to and sharing of data generated by connected products and related services, and has applied since September 2025.
- **US OPEN Government Data Act (2019)** requires federal agencies to publish data in open, machine-readable formats by default.
- **Philippines:** Executive Order No. 2 (2016) operationalises freedom of information in the executive branch, and public-sector open data portals such as data.gov.ph and the PSA's OpenSTAT support statistical and administrative data reuse.

#### Where Open Banking and Open Data Meet

- **Bank open data APIs:** some regimes require institutions to publish non-personal data (product features and pricing, branch and ATM locations) through public APIs, with no consent flow. The UK's Open Banking programme included such "open data" APIs alongside its consent-based APIs.
- **Open data as input to shared-data services:** reference data (merchant category codes, bank identifier registries, emission-factor datasets, geospatial layers) enriches consented financial data.
- **Public-sector data in consent frameworks:** Singapore's SGFinDex lets individuals consent to a combined view of financial and government-held data, an example of shared data operating alongside open government data.

### Business Models and Partnership Patterns

| Archetype | Description | Example use cases | Key risk |
| --- | --- | --- | --- |
| Regulated third-party provider | Licensed AISP/PISP using bank APIs under a regulatory regime | Budgeting apps, account aggregation, pay by bank | Dependence on bank API quality and consent rates |
| Data aggregator / connectivity hub | Intermediary maintaining connections to many data holders and offering one API to clients | Lenders, accountants, fintechs needing broad coverage | Concentration risk, data-handling liability |
| Bank as platform | Institution exposes products via API and builds partner marketplaces | Embedded lending and payments, partner distribution | Governance of partner risk and customer ownership |
| Banking-as-a-Service | Licensed entity provides regulated services through APIs to non-bank brands | Embedded accounts and cards | Compliance responsibility sits with the licensed entity |
| Multilateral commercial scheme | Participants agree rules, fees, liability, and dispute processes for premium services | Commercial VRP, merchant payments | Scheme governance and fair participation |
| Public-sector open data platform | Government publishes datasets and APIs for reuse | Transparency apps, planning tools, ESG analysis | Data quality, maintenance funding, licensing clarity |
| Cross-sector data space | Governed sharing across sectors using common trust rules | Finance plus energy plus mobility use cases | Governance complexity, interoperability across sectors |

#### Funding and Incentives

A recurring design question is who pays for the infrastructure. Several regimes prohibit charging third parties for baseline regulated access, as under PSD2 and, per sources reviewed for this reference, the PSD3/PSR text. Premium or commercial services are often handled through multilateral schemes with agreed fees, and FiDA's proposal contemplated reasonable compensation between data holders and users. The US debate over whether providers may charge access fees is part of the Section 1033 reconsideration. Analyses of the EU experience point to inconsistent enforcement of API standards, which produced uneven quality and performance for users across Member States. [Inference] Under-investment by data holders where there is no revenue incentive is a plausible contributor, though the causes are debated. [mofo](https://www.mofo.com/pdf/resources/insights/260430-psd3-and-the-payment-services-regulation-key-developments)

### Governance, Privacy, and Risk

| Concern | Key considerations |
| --- | --- |
| Data protection law | In the EU, payment services rules and GDPR apply together. The explicit consent concept under payment services law differs from GDPR consent, and European Data Protection Board guidance addresses the interplay. In the Philippines, the Data Privacy Act of 2012 (RA 10173) and the National Privacy Commission apply. |
| Purpose limitation and minimisation | Request only the permissions and history needed. Prohibit unrelated secondary use. Rule-making debates (for example in the US) have asked about restrictions on licensing or selling consumer financial data. |
| Consent quality | Granular, specific, informed, and revocable, with a visible dashboard. Avoid dark patterns and consent fatigue. |
| Liability and redress | Clear allocation between data holder, TPP, and customer for unauthorised access, payment errors, and fraud. |
| Operational resilience | API outages affect downstream services. In the EU, the Digital Operational Resilience Act (applicable from January 2025) imposes ICT risk and third-party risk requirements on financial entities. |
| Concentration and third-party risk | Heavy reliance on a few aggregators or cloud providers creates systemic dependencies. |
| Fairness and inclusion | Models using transaction data may encode bias or disadvantage people with irregular income. They need explainability, testing, and human review paths. |
| Auditability | Immutable audit logs of consents, token issuance, and data access, retained per regulation. |

### Sustainability and Digital Maturity Lens

#### Sustainability Dimensions

- **Ecosystem sustainability:** funding models, shared governance, and standards stewardship must persist beyond initial mandates. The UK's move to a permanent, industry-funded Future Entity illustrates the issue.
- **Resource efficiency:** shared standards avoid duplicated bespoke integrations, caching and polling limits cap load, and event-driven notifications reduce wasteful requests.
- **Social sustainability:** financial inclusion through alternative credit data, consumer control, and trust.
- **Environmental sustainability:** open environmental datasets and consented transaction data can support footprint awareness and green finance products. Data quality limits apply.
- **Institutional sustainability:** for public bodies, open data programmes need staffing, data stewardship roles, and maintenance budgets, not one-off releases.

#### Illustrative Maturity Model

This framework is synthesised for this reference as a teaching tool. It is not an official standard.

| Level | Stage | Characteristics | Indicative evidence |
| --- | --- | --- | --- |
| 1 | Compliance-only | Minimal APIs built to meet a mandate, manual onboarding of third parties, heavy reliance on fallback access | Mandate deadlines met, limited API usage |
| 2 | Reliable | APIs meet availability and performance targets, consent management and audit logging exist, sandbox available | Published SLOs, incident process, consent logs |
| 3 | Productised | Developer portal, versioning policy, documentation, partner analytics, value-added APIs | Time-to-onboard falls, active third-party count grows |
| 4 | Ecosystem partner | Co-developed services, participation in multilateral schemes, shared outcome KPIs, data-sharing agreements | Joint products, scheme participation, partner satisfaction |
| 5 | Orchestrator | Cross-sector data sharing, policy-as-code governance, sustainability and inclusion metrics embedded in operations | Cross-sector use cases, automated compliance, public impact reporting |

#### Key Performance Indicators

| KPI | Definition | Notes |
| --- | --- | --- |
| API availability | $A = \frac{T_{up}}{T_{total}}$ | Track per endpoint and per consumer segment |
| Latency | 95th and 99th percentile response time | Include token and consent endpoints |
| Error rate | Failed requests divided by total requests | Separate client errors from server errors |
| Consent conversion | $C_{conv} = \frac{N_{authorised}}{N_{initiated}}$ | Drop-offs point to journey design issues |
| Active consents | Consents currently authorised | Pair with revocation and expiry rates |
| Third-party onboarding time | Days from application to production access | Reflects process maturity |
| Data quality score | Share of records passing validation rules | Applies to both open data and API data |
| Dataset reuse | Downloads, API calls, and cited uses of open datasets | Pair with qualitative user feedback |

### Philippine Context

The Philippine approach is industry-led with central bank oversight, as set out in the snapshot of regulatory status. Related building blocks include:

- **Payment rails:** InstaPay (real-time) and PESONet (batch) are the retail payment rails that account-to-account services can build on, and QR Ph supports interoperable QR payments.
- **Privacy:** the Data Privacy Act of 2012 and National Privacy Commission rules govern consent, security, and breach handling for personal data.
- **Open government data:** EO 2 (2016), data.gov.ph, and PSA OpenSTAT, with local government transparency practices such as the Full Disclosure Policy for local government units.
- **Public procurement transparency:** PhilGEPS publishes procurement notices and awards, a foundation for open contracting analysis.
- **Digital identity:** national ID infrastructure (PhilSys) is a potential trust anchor for consent and authentication flows [Speculation: the extent to which it will be used for open finance consent depends on future BSP and agency decisions].

### Implementation Roadmap

**For a data holder or data user in an open banking scheme**

1. **Scope and map regulation:** identify mandated data sets, deadlines, and participants, and decide on regulated or voluntary participation.
2. **Inventory and classify data:** map source systems, sensitivity levels, and data quality for each exposed resource.
3. **Design APIs and a versioning policy:** follow the relevant standard, publish OpenAPI definitions, and define deprecation rules.
4. **Implement the security profile:** authorisation server with PAR, PKCE, sender-constrained tokens, and client authentication tied to the scheme's directory.
5. **Build consent management:** consent objects, a customer-facing dashboard, revocation propagation, audit logs, and notifications.
6. **Provide a developer experience:** sandbox with realistic test data, documentation, onboarding workflow, and support channels.
7. **Instrument and operate:** SLOs, monitoring, alerting, incident process, and published performance statistics where required.
8. **Govern:** assign roles (product owner, data steward, security, compliance), change management, and third-party risk oversight.
9. **Iterate:** use consent conversion, error analysis, and partner feedback to improve journeys and add value-added APIs.

**For an open data programme**

1. Adopt a policy with an open-by-default principle and clear exemptions (privacy, security, commercial confidentiality).
2. Prioritise datasets by demand and public value.
3. Anonymise or aggregate personal data and assess re-identification risk before release.
4. Publish with machine-readable formats, DCAT metadata, persistent URLs, and an open licence.
5. Provide APIs for frequently updated or large datasets.
6. Assign data stewards, define update schedules, and monitor usage and quality.

### Common Pitfalls and Best Practices

- **Treating compliance as the finish line:** minimum viable APIs with poor reliability depress adoption. Measure outcomes, not just deadlines.
- **Complex consent journeys:** every extra redirect or unclear screen lowers conversion and raises abandonment.
- **Over-broad permissions:** request the narrowest scope and shortest duration that works.
- **Unbounded polling:** use caching, webhooks or push notifications where available, and respect access limits.
- **Weak object-level authorisation:** enforce that a token's consent actually covers the requested account and fields.
- **Neglecting the sandbox:** realistic test data and stable sandboxes shorten partner onboarding.
- **Ignoring data quality:** inconsistent merchant data and categorisation undermine analytics and lending models.
- **Publishing open data without maintenance:** stale or poorly described datasets reduce trust. Assign owners and schedules.
- **Re-identification risk:** combining open datasets with other sources can expose individuals, so test for it before release.
- **Assuming one jurisdiction's model transfers:** regulatory scope, liability, fee rules, and standards differ, and several are in flux.

**Conclusion**

Open banking and open data initiatives convert siloed data into governed, reusable ecosystem infrastructure. Open banking relies on consent, security profiles, regulation, and commercial rules. Open data relies on licensing, metadata, and stewardship. For digitally mature organisations, success is shown by reliable APIs, high-quality consent journeys, sustainable funding and governance, and measurable inclusion and efficiency outcomes. Because regulation in the United States, the European Union, the United Kingdom, and the Philippines is still evolving, practitioners should design for modularity and verify the current legal position before committing to implementation timelines.

**Related Topics**

- Open finance and open insurance data models
- Consumer Data Right architecture and data standards
- FAPI 2.0, OAuth 2.0 PAR, RAR, and DPoP in depth
- Consent management platforms and permission dashboards
- Account-to-account payments, pay by bank, and variable recurring payments
- Instant payment systems and ISO 20022 messaging
- Digital public infrastructure and national digital identity
- EU data spaces, the Data Governance Act, and the Data Act
- API management, versioning, and developer portals
- Fraud prevention and liability allocation in open banking
- Privacy-enhancing technologies for data sharing
- Carbon accounting and ESG data from financial and open datasets
- Open data portals, DCAT-AP, and open contracting standards
- Banking-as-a-Service and embedded finance partnerships