## Digital Public Infrastructure and Digital Public Goods


### 1. Why This Topic Matters for Digital Maturity and Sustainability

Digital maturity at the level of a nation, a sector, or a multi-stakeholder ecosystem is increasingly judged by whether foundational digital capabilities are **shared, reusable, and interoperable**, rather than rebuilt in silos by every agency or company. **Digital Public Infrastructure (DPI)** and **Digital Public Goods (DPGs)** are the two dominant concepts used by governments, multilateral bodies, and standards communities to describe this shift.

- **Digital Public Infrastructure (DPI)**: a set of shared, secure, and interoperable digital systems, built on open standards and specifications, that enable equitable access to public and private services at societal scale. Typical examples are digital identity, instant payments, and consent-based data exchange.
- **Digital Public Goods (DPGs)**: open-source software, open data, open AI systems, open standards, and open content that adhere to privacy and other applicable laws and best practices, do no harm by design, and help attain the Sustainable Development Goals (SDGs). This is the working definition from the UN Secretary-General's Roadmap for Digital Cooperation and the Digital Public Goods Alliance (DPGA).

The sustainability link has four dimensions:

| Dimension | How DPI/DPG contribute | Typical risk |
| --- | --- | --- |
| Economic | Lower marginal cost per transaction, reduced duplication, competitive markets on shared rails | Vendor or platform lock-in, under-funded maintenance |
| Social | Inclusion in finance, health, education, and social protection | Exclusion through poor access, biometric failure, or digital literacy gaps |
| Environmental | Paper reduction, shared hosting, digital product passports and carbon registries as data infrastructure | Energy use of large national data centers and always-on identity systems |
| Institutional | Reusable capability, transparent governance, sovereignty over critical systems | Function creep, surveillance, single points of failure |

**Key Points**

- DPI is a **layer of capability** (a system); a DPG is an **openly licensed artifact** (software, data, model, standard, or content).
- A DPG can be a building block of DPI, but DPI does not have to be open source. Some DPI is defined by open specifications and operated by a public or non-profit entity.
- DPI is a means to an end: it enables services, markets, and innovation on top of it. It is not itself the end-user service.

---

### 2. Core Concepts and Terminology

#### 2.1 DPI, DPG, Digital Public Service, and GovTech

| Term | Definition | Example |
| --- | --- | --- |
| DPI | Shared, interoperable systems that act as rails for many services | National digital ID, instant payment system, data exchange layer |
| DPG | Open-licensed, do-no-harm artifact that supports the SDGs | MOSIP, DHIS2, Mojaloop, OpenCRVS, X-Road |
| Digital public service | A citizen- or business-facing service built on DPI | Online tax filing, digital driving licence, e-prescription |
| GovTech | Broader practice of modernizing government with technology | E-procurement, case management, citizen portals |
| Digital commons | Collectively governed shared digital resources | Open data portals, open-source communities |

#### 2.2 The Three Foundational DPI Layers

Most reference frameworks (including the G20 and UN discussions) group DPI around three foundational building blocks:

1. **Digital identity**: a trusted way to establish who someone (or something) is. Examples: Aadhaar (India), Singpass (Singapore), Fayda (Ethiopia), Diia (Ukraine), the EU Digital Identity Wallet (eIDAS 2.0 framework).
2. **Payments**: low-cost, interoperable, often instant, account-to-account money movement. Examples: UPI (India), Pix (Brazil), PayNow (Singapore), FedNow (US).
3. **Data exchange**: secure, authenticated, consent-based sharing of data between institutions. Examples: X-Road (Estonia), India's Account Aggregator framework, Data Empowerment and Protection Architecture (DEPA).

Additional components frequently included in extended definitions:

- **Registries** (civil registration, land, business, vehicle)
- **Verifiable credentials and digital wallets**
- **Electronic signature and trust services**
- **Open commerce networks** (for example ONDC, built on the Beckn protocol)
- **Geospatial and address infrastructure**
- **Social protection and beneficiary management systems** (for example OpenSPP)
- **Health information exchanges** (for example DHIS2 as a health data platform, FHIR-based exchanges)

#### 2.3 Design Principles of DPI

| Principle | Meaning in practice |
| --- | --- |
| Interoperability | Open APIs and standards so independent systems can work together |
| Modularity | Small, composable components rather than monolithic platforms |
| Minimalism | The infrastructure does the minimum shared work; services and markets innovate on top |
| Federation | Distributed data holding, with exchange rather than a single central database where possible |
| Privacy and security by design | Data minimization, consent, encryption, audit logs |
| Inclusion | Multiple access channels (mobile, assisted, offline), accessibility, and language support |
| Open governance | Transparent rules, accountability mechanisms, and redress |
| Market-enabling | Public rails with private-sector innovation on top |

---

### 3. Digital Public Goods in Depth

#### 3.1 Categories of DPGs

DPGA recognizes five kinds of digital public goods:

- **Open-source software** (for example DHIS2, MOSIP)
- **Open data** (for example open datasets under CC0 or CC-BY licenses)
- **Open AI systems** (models and related artifacts meeting openness requirements; details of AI criteria are evolving and may vary by version of the DPG Standard)
- **Open standards** (for example open specifications for credentials or payments)
- **Open content** (for example open educational resources)

#### 3.2 The Digital Public Goods Standard

To be listed in the DPG Registry, a solution is assessed against the **DPG Standard**, which comprises nine indicators (wording and sub-requirements may change between versions):

| # | Indicator | What it checks |
| --- | --- | --- |
| 1 | SDG relevance | Demonstrable contribution to one or more SDGs |
| 2 | Use of approved open licenses | OSI-approved licenses for software, Creative Commons or equivalent for content and data |
| 3 | Clear ownership | Identifiable owner of the project and its assets |
| 4 | Platform independence | Does not mandatorily depend on closed or proprietary components, or provides open alternatives |
| 5 | Documentation | Source code, architecture, and usage documentation available |
| 6 | Mechanism for extracting data | Non-personally-identifiable data exportable in non-proprietary formats |
| 7 | Adherence to privacy and applicable laws | Compliance with relevant privacy and data protection laws |
| 8 | Adherence to standards and best practices | Use of relevant open standards and recognized practices |
| 9 | Do no harm by design | Safeguards for data privacy and security, protection from inappropriate or illegal content, and protection from harassment |

#### 3.3 Illustrative DPG Self-Assessment Script

The following Python sketch shows how an organization might track DPG readiness internally. It is a planning aid, not an official DPGA validation tool.

```python
from dataclasses import dataclass, field

INDICATORS = [
    "sdg_relevance",
    "open_license",
    "clear_ownership",
    "platform_independence",
    "documentation",
    "data_extraction",
    "privacy_and_law",
    "standards_and_best_practices",
    "do_no_harm",
]

@dataclass
class DPGAssessment:
    project: str
    evidence: dict = field(default_factory=dict)  # indicator -> list of evidence URLs

    def add(self, indicator: str, url: str) -> None:
        if indicator not in INDICATORS:
            raise ValueError(f"Unknown indicator: {indicator}")
        self.evidence.setdefault(indicator, []).append(url)

    def gaps(self) -> list[str]:
        return [i for i in INDICATORS if not self.evidence.get(i)]

    def ready(self) -> bool:
        return not self.gaps()

a = DPGAssessment("citizen-registry-core")
a.add("open_license", "https://example.org/repo/LICENSE")
a.add("documentation", "https://example.org/docs")
print("Gaps:", a.gaps())
print("Ready for submission:", a.ready())
```

**Output**

```text
Gaps: ['sdg_relevance', 'clear_ownership', 'platform_independence', 'data_extraction', 'privacy_and_law', 'standards_and_best_practices', 'do_no_harm']
Ready for submission: False
```

#### 3.4 Open Licensing Quick Reference

| Artifact | Common approved licenses |
| --- | --- |
| Software | Apache-2.0, MIT, MPL-2.0, GPL-3.0, AGPL-3.0 |
| Data | CC0-1.0, CC-BY-4.0, ODbL-1.0 |
| Content | CC-BY-4.0, CC-BY-SA-4.0 |

An SPDX identifier in source headers makes licensing machine-readable:

```text
// SPDX-License-Identifier: Apache-2.0
```

#### 3.5 Relationship Between DPGs and DPI

DPGs often supply the **reusable software layer** for DPI, which lowers the cost and time of building national systems and reduces lock-in. Representative examples:

| DPG | Domain | Role in DPI |
| --- | --- | --- |
| MOSIP (Modular Open Source Identity Platform) | Digital identity | Core of foundational ID systems in several countries (for example Morocco, the Philippines, Ethiopia) |
| Mojaloop | Payments | Open-source software for interoperable payment switches |
| X-Road | Data exchange | Secure, signed, timestamped data exchange layer originating in Estonia, now used in many countries |
| DHIS2 | Health data | Health information platform used by dozens of countries |
| OpenCRVS | Civil registration | Birth, death, and marriage registration |
| OpenSPP | Social protection | Beneficiary and program management |
| Inji | Credentials | Verifiable credential wallet and tooling |

---

### 4. Reference Architecture

#### 4.1 Layered Model

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 470" role="img" aria-labelledby="dpiTitle">
<title id="dpiTitle">DPI Layered Reference Model (svg_diagram)</title>
<rect x="0" y="0" width="760" height="470" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">DPI Layered Reference Model (svg_diagram)</text>
<rect x="40" y="50" width="680" height="70" rx="8" fill="#e8f4fd" stroke="#1f6fb2" />
<text x="380" y="77" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#0b3d62">Layer 4: Services and Markets</text>
<text x="380" y="100" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#0b3d62">Public services, fintech, health apps, agri platforms, open commerce, climate services</text>
<rect x="40" y="135" width="680" height="70" rx="8" fill="#eaf7ea" stroke="#2e8b3d" />
<text x="380" y="162" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1b5e20">Layer 3: Shared Building Blocks</text>
<text x="380" y="185" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1b5e20">Digital ID | Payments | Data exchange and consent | Credentials and wallets | Registries</text>
<rect x="40" y="220" width="680" height="70" rx="8" fill="#fff6e0" stroke="#c98a00" />
<text x="380" y="247" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#6b4700">Layer 2: Open Standards and Interoperability</text>
<text x="380" y="270" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#6b4700">OpenAPI | OAuth2 and OIDC | W3C VC and DID | ISO 20022 | HL7 FHIR | Trust frameworks</text>
<rect x="40" y="305" width="680" height="70" rx="8" fill="#f3e8fb" stroke="#7a3fb0" />
<text x="380" y="332" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#3f1d63">Layer 1: Secure, Sustainable Hosting</text>
<text x="380" y="355" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#3f1d63">Sovereign or trusted cloud | Network connectivity | Cybersecurity | Energy-efficient operations</text>
<rect x="40" y="390" width="680" height="60" rx="8" fill="#fdecec" stroke="#b03a3a" />
<text x="380" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#5e1b1b">Foundation: Governance, Law, and Safeguards</text>
<text x="380" y="435" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#5e1b1b">Data protection law | Institutional mandates | Oversight and redress | Inclusion policy | Funding</text>
</svg>

#### 4.2 Component Interaction

```mermaid
flowchart TD
    Citizen["Citizen or Business"] --> Wallet["Wallet or App"]
    Wallet --> ID["Digital ID Service"]
    Wallet --> Pay["Payment Rail"]
    Wallet --> Consent["Consent Manager"]
    Consent --> Exchange["Data Exchange Layer"]
    Exchange --> RegA["Registry A"]
    Exchange --> RegB["Registry B"]
    Exchange --> Private["Private Data Provider"]
    ID --> Exchange
    Services["Service Providers"] --> ID
    Services --> Pay
    Services --> Consent
    Gov["Governance and Oversight"] -.-> ID
    Gov -.-> Pay
    Gov -.-> Exchange
    Audit["Audit and Transparency Logs"] -.-> Exchange
```

#### 4.3 Consent-Based Data Sharing Flow

```mermaid
sequenceDiagram
    participant C as Citizen
    participant S as Service Provider
    participant CM as Consent Manager
    participant D as Data Provider
    C->>S: Request service (for example a green loan)
    S->>CM: Create consent request with purpose, data scope, and duration
    CM->>C: Present request for approval
    C->>CM: Approve or deny
    CM-->>S: Signed consent artefact
    S->>D: Data request with consent artefact
    D->>CM: Validate artefact
    CM-->>D: Valid
    D-->>S: Encrypted data within approved scope
    S->>C: Service decision
    CM->>CM: Write audit record
```

**Example**: Illustrative consent artefact (the structure is inspired by consent frameworks such as India's Account Aggregator, but it is a simplified teaching model, not an official schema).

```json
{
  "consentId": "c-8f21b7",
  "status": "ACTIVE",
  "subject": "did:example:farmer-4821",
  "requester": "bank-greenfinance-01",
  "purpose": "CREDIT_ASSESSMENT",
  "dataScope": {
    "provider": "land-registry",
    "fields": ["parcel_id", "area_hectares", "land_use"]
  },
  "validFrom": "2026-10-05T00:00:00+00:00",
  "validTo": "2026-11-05T00:00:00+00:00",
  "frequency": "ONCE",
  "signature": "<detached-signature>"
}
```

A data provider can enforce the artefact before releasing data:

```python
from datetime import datetime, timezone

def is_consent_valid(consent: dict, requester_id: str, requested_fields: list[str],
                     now: datetime | None = None) -> bool:
    now = now or datetime.now(timezone.utc)
    if consent["status"] != "ACTIVE":
        return False
    if consent["requester"] != requester_id:
        return False
    start = datetime.fromisoformat(consent["validFrom"])
    end = datetime.fromisoformat(consent["validTo"])
    if not (start <= now < end):
        return False
    allowed = set(consent["dataScope"]["fields"])
    return set(requested_fields).issubset(allowed)
```

In production, signature verification, replay protection, revocation checks, and audit logging are also required.

---

### 5. Key Technical Standards and Protocols

| Area | Common standards | Purpose |
| --- | --- | --- |
| Authentication and authorization | OAuth 2.0, OpenID Connect, FAPI, mutual TLS | Secure delegated access and identity assertions |
| Credentials | W3C Verifiable Credentials Data Model 2.0, W3C Decentralized Identifiers (DIDs), ISO/IEC 18013-5 (mobile driving licence), OpenID for Verifiable Credentials | Portable, cryptographically verifiable attestations |
| Payments | ISO 20022 messaging, ISO 8583, national instant payment specifications | Interoperable payment messaging |
| Health data | HL7 FHIR, DHIS2 APIs | Clinical and aggregate health data exchange |
| API design | OpenAPI, JSON Schema, REST, gRPC | Machine-readable contracts |
| Biometrics and ID | ISO/IEC 19794 family, ISO/IEC 30107 (presentation attack detection) | Biometric interoperability and anti-spoofing |
| Commerce networks | Beckn protocol | Decentralized discovery and transactions |
| Security management | ISO/IEC 27001, NIST Cybersecurity Framework | Information security governance |
| Data governance | Data protection laws (for example GDPR, India's DPDP Act 2023) | Legal basis for processing, rights of data subjects |

A minimal OpenID Connect authorization request illustrates how a service provider would ask a national ID provider for a limited set of claims:

```text
GET /authorize?
  response_type=code
  &client_id=svc-greenloan
  &redirect_uri=https%3A%2F%2Fgreenloan.example%2Fcb
  &scope=openid%20name%20birthdate
  &state=af0ifjsldkj
  &nonce=n-0S6_WzA2Mj
  &code_challenge=E9Melhoa2OwvFrEMTJguCHaoeK1t8URWbuGJSstw-cM
  &code_challenge_method=S256
Host: id.gov.example
```

---

### 6. Real-World Implementations

| Country or Region | System | Layer | Notes |
| --- | --- | --- | --- |
| India | Aadhaar, UPI, DigiLocker, Account Aggregator, ONDC, CoWIN | ID, payments, credentials, data exchange, commerce, health | Often called "India Stack"; UPI processes on the order of tens of billions of transactions per month in recent years (figures vary by period) |
| Estonia | X-Road, e-ID, e-Residency | Data exchange, ID | Decentralized exchange with signed and timestamped messages; reused by other nations |
| Brazil | Pix, gov.br | Payments, ID and services | Instant payment system run by the central bank, launched in 2020, with very high adoption |
| Singapore | Singpass, PayNow, MyInfo | ID, payments, data | Strong linkage with cross-border payment connectivity pilots |
| EU | eIDAS 2.0 and EU Digital Identity Wallet, Interoperable Europe Act | ID, credentials, public sector interoperability | Member states are required to offer wallets under the revised regulation on a phased timeline |
| Ukraine | Diia | ID, services | Mobile-first citizen services and digital documents |
| Ethiopia, Morocco, Philippines | MOSIP-based national ID | ID | Examples of reuse of an open-source identity platform |
| Cross-border | UPI-PayNow linkage, BIS Project Nexus | Payments | Instant payment system interlinking |

[Unverified] Exact adoption numbers, transaction volumes, and deployment status change frequently; consult primary sources (central banks, national ID authorities, DPGA registry) for current figures.

---

### 7. Policy, Governance, and Global Landscape

#### 7.1 Global Frameworks and Initiatives

- **G20 DPI Framework (2023, India presidency)**: first broad political endorsement of DPI as a development tool; subsequent presidencies continued the agenda.
- **UN Global Digital Compact (adopted in 2024 as part of the Pact for the Future)**: includes commitments on DPI, open data, and digital cooperation.
- **UN 50-in-5 Campaign**: aims to help at least 50 countries design, launch, and scale components of DPI within five years.
- **Universal DPI Safeguards Framework (UN and UNDP-led)**: a set of recommended safeguards, including inclusion, legal and policy protections, security, privacy, and accountability.
- **Digital Public Goods Alliance**: multi-stakeholder initiative that maintains the DPG Standard and registry.
- **Standards and technical communities**: W3C, IETF, OpenID Foundation, Linux Foundation initiatives, and national open-source foundations.

#### 7.2 Governance Models

| Model | Description | Example pattern | Trade-offs |
| --- | --- | --- | --- |
| Government agency | Direct state operation | National ID authority | Strong accountability but risk of slow iteration |
| Public-private non-profit | Not-for-profit entity owned by banks or institutions with regulatory oversight | National payment corporations | Efficient and neutral but needs strong regulation |
| Foundation-governed open source | Community and foundation-led software stewardship | Mojaloop Foundation, NIIS for X-Road | Sustainable community, but funding and roadmap coordination needed |
| Regional or multilateral | Shared infrastructure across jurisdictions | Cross-border payment linkages, EU wallet ecosystem | Scale benefits but complex diplomacy and law harmonization |

#### 7.3 Legal and Institutional Prerequisites

- Data protection law and an independent supervisory authority
- A legal basis for digital identity, e-signature, and electronic records
- Clear mandate and funding for the operating institution
- Competition and market conduct rules for rails with network effects
- Open procurement and open-standards policies
- Mechanisms for redress, grievance handling, and independent audit

---

### 8. Economics and Metrics

#### 8.1 Cost Structure

DPI has high fixed costs (design, integration, security, hosting) and very low marginal costs per additional user or transaction. Average cost per transaction $c$ for $N$ transactions, fixed cost $F$, and variable cost $v$ per transaction is:

$$c(N) = \frac{F}{N} + v$$

As $N$ grows, $c(N)$ approaches $v$, which is why scale and interoperability drive affordability.

#### 8.2 Network Effects

A common heuristic (Metcalfe's law) models network value as proportional to the square of the number of participants:

$$V \propto n^{2}$$

[Speculation] This is a stylized heuristic; real value depends on usage patterns, interoperability, and trust, and is not accurately captured by a pure $n^2$ relationship.

#### 8.3 Environmental Footprint Estimation

The operational emissions of a DPI platform can be approximated as:

$$E_{CO_2e} = \left(N \cdot e_{tx} + P_{idle} \cdot T\right) \cdot EF$$

where $N$ is the number of transactions, $e_{tx}$ is energy per transaction, $P_{idle}$ is baseline power draw, $T$ is time, and $EF$ is the grid emission factor. Embodied emissions of hardware and the avoided emissions from paper and travel reduction should be assessed separately.

#### 8.4 Indicator Set

| Category | Indicator | Interpretation |
| --- | --- | --- |
| Reach | Share of adults with a digital ID | Coverage of identity layer |
| Usage | Monthly active users and transaction volume | Depth of adoption |
| Inclusion | Gender gap in ID and account usage, rural versus urban coverage | Equity of access |
| Efficiency | Cost per transaction, time to onboard | Operational value |
| Interoperability | Number of connected institutions, API uptime | Ecosystem health |
| Trust | Complaint resolution time, security incident count | Safeguards effectiveness |
| Sustainability | Energy per million transactions, share of renewable energy, open-source contribution diversity | Environmental and community durability |

[Unverified] Widely cited macroeconomic estimates of the GDP effect of DPI (for example figures in the low-to-mid single-digit percentages of GDP) come from consultancy and multilateral studies with differing methodologies; treat them as indicative rather than established.

---

### 9. Digital Maturity Model for DPI

The following five-level model is an illustrative synthesis for planning and self-assessment, not a standardized international framework.

| Level | Name | Characteristics | DPI/DPG posture |
| --- | --- | --- | --- |
| 1 | Fragmented | Siloed systems, paper-heavy, duplicate registries | No shared rails |
| 2 | Digitized | Online services exist but each has its own login and data store | Isolated IDs and payment integrations |
| 3 | Interoperable | Common data exchange standards, shared authentication | Foundational ID and an exchange layer emerging |
| 4 | Platformized | Reusable DPI building blocks, open APIs, consent management | Active DPG reuse, regulated private participation |
| 5 | Ecosystem and Sustainable | Open networks, cross-border interoperability, measured environmental and social outcomes | Mature safeguards, funded open-source stewardship, continuous evaluation |

---

### 10. Partnerships and Ecosystem Roles

DPI is inherently a multi-stakeholder undertaking.

| Actor | Typical role |
| --- | --- |
| National government and ministries | Mandate, policy, funding, anchor services |
| Central bank and financial regulators | Payment rail governance, supervision |
| Identity and registry authorities | Source-of-truth registries and credential issuance |
| Private sector (banks, fintechs, telecoms, platforms) | Build services, distribute access, innovate on rails |
| Civil society and academia | Oversight, inclusion research, community feedback, audits |
| Open-source foundations and communities | Maintain DPGs and standards |
| Multilateral and bilateral development partners | Financing, technical assistance, convening |
| Standards bodies | Specifications and certification |
| Citizens and users | Consent, feedback, redress, co-design |

Common partnership patterns:

- **Co-development**: multiple countries contribute to a shared open-source codebase (for example identity or payments DPGs).
- **Marketplaces on public rails**: private firms compete on user experience over a neutral rail (for example third-party apps on instant payment systems).
- **Public-private operating entities**: non-profit companies jointly owned by regulated participants.
- **Regional interoperability agreements**: harmonizing payments, identity trust frameworks, or data exchange across borders.

---

### 11. Implementation Playbook

```mermaid
flowchart LR
    A["1. Diagnose needs and baseline"] --> B["2. Set vision, principles, and safeguards"]
    B --> C["3. Establish legal and institutional basis"]
    C --> D["4. Select architecture and open standards"]
    D --> E["5. Reuse or adapt DPGs and run pilots"]
    E --> F["6. Launch with inclusion channels"]
    F --> G["7. Open to private sector and partners"]
    G --> H["8. Monitor, audit, and iterate"]
    H --> D
```

**Step-by-step**

1. **Diagnose**: map existing registries, ID coverage, payment gaps, and the digital maturity of key sectors.
2. **Principles and safeguards**: adopt written principles (openness, privacy, inclusion) and a safeguards framework before building.
3. **Legal and institutional basis**: pass or update data protection and digital ID legislation, designate an operator, and fund it sustainably.
4. **Architecture and standards**: choose federated or centralized patterns, standards for APIs and credentials, and a trust framework.
5. **Reuse DPGs**: evaluate existing open-source platforms against requirements, run proofs of concept, and plan for local customization and maintenance.
6. **Launch inclusively**: provide assisted channels, offline options, accessibility features, and multilingual support; set exception-handling procedures for failed authentication.
7. **Open to ecosystem**: publish APIs, certification processes, and onboarding guides for third parties.
8. **Monitor and iterate**: track indicators, publish transparency reports, conduct independent audits, and update safeguards.

---

### 12. Sustainability Applications

DPI and DPGs can serve as backbones for sustainability initiatives, not only for traditional public services.

| Use case | DPI/DPG components | Sustainability benefit |
| --- | --- | --- |
| Farmer registries and subsidies | Digital ID, land registry exchange, direct payments | Targeted support, reduced leakage, traceable climate-smart incentives |
| Digital product passports (for example in the EU under ecodesign regulation) | Data exchange standards, identifiers, verifiable credentials | Circular economy transparency and traceability |
| Carbon and environmental registries | Registries, credentials, open data | Reduced double counting, auditable monitoring, reporting, and verification |
| Disaster response and social protection | Beneficiary registries, rapid payments | Faster, more targeted relief |
| Public health information | DHIS2-type platforms, FHIR exchange | Resilient health systems and evidence-based planning |
| Open environmental data | Open data portals and open licenses | Research, civic monitoring, and policy evaluation |

**Example**: A national green-farming incentive.

1. A farmer authenticates with the national digital ID.
2. The program requests the farmer's land parcel data from the land registry through the data exchange layer, using a consent artefact.
3. An agronomy body issues a **verifiable credential** attesting to certified sustainable practices.
4. The incentive payment is made over the instant payment rail.
5. Aggregated, anonymized outcome data is published as open data under a CC-BY license for analysis.

An illustrative credential (W3C Verifiable Credentials Data Model 2.0 style; the issuer, context URL, and proof values are placeholders):

```json
{
  "@context": [
    "https://www.w3.org/ns/credentials/v2",
    "https://example.org/contexts/farm-practices-v1.jsonld"
  ],
  "type": ["VerifiableCredential", "SustainableFarmingCredential"],
  "issuer": "did:web:agri-certification.example.gov",
  "validFrom": "2026-10-05T00:00:00Z",
  "validUntil": "2027-10-05T00:00:00Z",
  "credentialSubject": {
    "id": "did:example:farmer-4821",
    "parcelId": "P-009231",
    "practice": "cover-cropping",
    "certificationLevel": "Tier-2"
  },
  "proof": {
    "type": "DataIntegrityProof",
    "cryptosuite": "eddsa-rdfc-2022",
    "verificationMethod": "did:web:agri-certification.example.gov#key-1",
    "proofPurpose": "assertionMethod",
    "proofValue": "<base58-encoded-signature>"
  }
}
```

---

### 13. Risks, Criticisms, and Mitigations

| Risk | Description | Mitigation |
| --- | --- | --- |
| Exclusion | Biometric failure, lack of connectivity, or documentation gaps can block access to essential services | Alternative authentication methods, assisted channels, mandatory non-digital fallbacks |
| Surveillance and function creep | Centralized identifiers can enable profiling beyond original purposes | Purpose limitation, data minimization, federated design, independent oversight, strong audit trails |
| Security concentration | Large shared systems are attractive targets and can be single points of failure | Defense in depth, redundancy, zero-trust design, incident response, regular independent testing |
| Lock-in | Dependency on a single vendor or a closed component | Open standards, DPG adoption, exit strategies, multi-vendor procurement |
| Sustainability of open source | Underfunded maintenance and low contributor diversity | Long-term funding, foundation governance, contribution programs |
| Digital sovereignty tension | Dependence on foreign cloud or software | Trusted or sovereign hosting options, local capacity building |
| Legal challenges | Courts have in some jurisdictions found ID programs deficient in legal safeguards (for example rulings in Jamaica in 2019 and Kenya in 2020 concerning national ID systems) | Legislate before rollout, perform data protection impact assessments |
| Environmental cost | Energy use of data centers and biometric deduplication | Efficient architectures, renewable-powered hosting, footprint monitoring |
| Overstated claims | "DPI" can be used as a label without meeting openness or interoperability criteria | Use explicit criteria (such as the DPG Standard and safeguards framework) and independent evaluation |

[Unverified] Details of specific court rulings and program status should be confirmed against primary legal sources, as outcomes and later developments vary by jurisdiction.

---

### 14. Evaluation Checklist

Use the following questions when assessing a proposed or existing DPI or DPG initiative:

**Openness and interoperability**

- Are APIs and data formats documented with open specifications?
- Can a third party integrate without a bespoke commercial agreement?
- Is the software, if claimed as a DPG, listed or eligible under the DPG Standard?

**Safeguards**

- Is there a data protection law, supervisory authority, and redress mechanism?
- Are consent, purpose limitation, and data minimization enforced technically?
- Are audit logs available to the user and independent auditors?

**Inclusion**

- Are there non-digital and assisted channels?
- Are gender, rural, disability, and language access measured and reported?

**Sustainability**

- Is there a funded plan for operations and software maintenance over at least five years?
- Are energy use and emissions measured?
- Is the contributor and governance base diverse?

**Governance**

- Is the operator's mandate clear and publicly documented?
- Are procurement and vendor selection transparent?

---

### 15. Common Pitfalls

- Treating DPI as a technology purchase rather than a legal, institutional, and market design effort.
- Building a single monolithic platform instead of modular, replaceable components.
- Assuming "open source" automatically means free, secure, or sustainable; integration, hosting, and maintenance remain significant costs.
- Launching identity systems without fallback processes for people who fail authentication.
- Neglecting the sustainability of maintenance funding for DPGs after initial donor-supported launch.
- Measuring only enrolment numbers and ignoring real service usage and outcomes.
- Over-centralizing data when federated exchange with consent would meet the need.

**Conclusion**

Digital Public Infrastructure provides the shared rails (identity, payments, and data exchange) that let public and private actors deliver services at scale, while Digital Public Goods supply open, reusable, do-no-harm building blocks that reduce cost and lock-in. For organizations assessing digital maturity and sustainability, the most durable approach pairs open standards and DPG reuse with explicit legal safeguards, inclusive access channels, measured environmental impact, and funded long-term governance. The technology is the smaller part of the problem; institutions, trust, and partnerships determine whether DPI delivers lasting value.

**Related Topics**

- Digital identity architectures and verifiable credentials (W3C VC, DID, wallet design)
- Instant payment systems and cross-border payment interlinking
- Consent management and data empowerment frameworks
- Open-source program offices and sustainable DPG maintenance models
- Open commerce networks and the Beckn protocol
- UN DPI Safeguards Framework and DPI impact assessment
- Digital product passports and circular-economy data infrastructure
- Sovereign cloud, data localization, and digital sovereignty
- Green software engineering and energy measurement for public platforms
- Public-private partnership models and interoperability governance
- Digital inclusion metrics and accessibility standards
- Data protection impact assessments for national platforms