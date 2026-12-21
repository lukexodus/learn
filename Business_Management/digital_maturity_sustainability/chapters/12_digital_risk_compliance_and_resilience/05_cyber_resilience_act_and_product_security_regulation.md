## Cyber Resilience Act and Product Security Regulation


### Scope and Terminology

No single legal instrument is formally titled "Product Security Regulation." The term is used here for the family of binding rules that impose **cybersecurity requirements on products themselves**, as opposed to rules on the organizations that operate services. Two regimes anchor the topic.

- **EU Cyber Resilience Act (CRA)**, Regulation (EU) 2024/2847: horizontal cybersecurity requirements for "products with digital elements" (PDEs), enforced through CE marking and market surveillance.
- **UK Product Security regime**: Part 1 of the Product Security and Telecommunications Infrastructure Act 2022 (PSTI Act) together with the Product Security and Telecommunications Infrastructure (Security Requirements for Relevant Connectable Products) Regulations 2023, which set baseline security rules for consumer connectable products.

Related instruments (the EU Radio Equipment Directive delegated act, the new EU Product Liability Directive, the General Product Safety Regulation, NIS2) are covered where they interact with these two regimes.

**Key Points**

- Product security regulation shifts security responsibility from end users to manufacturers, importers, and distributors, and from point-in-time compliance to lifecycle obligations.
- The CRA is far broader and deeper than the UK regime. It covers hardware and software, consumer and business products, and adds conformity assessment, vulnerability handling, reporting, and long support periods.
- Regulatory status changes quickly. Facts below reflect public sources available as of early October 2026 and should be verified against EUR-Lex, the European Commission, ENISA, and GOV.UK.

### Regime Comparison

| Dimension | EU Cyber Resilience Act | UK PSTI product security regime | EU RED cybersecurity delegated act |
| --- | --- | --- | --- |
| Instrument | Regulation (EU) 2024/2847 | PSTI Act 2022 plus 2023 Regulations | Delegated Regulation (EU) 2022/30 under Directive 2014/53/EU |
| Products | Almost all hardware and software with a data connection, direct or indirect | Consumer connectable products (internet or network connectable) | Internet-connected radio equipment |
| Core mechanism | Essential requirements, conformity assessment, CE marking, vulnerability reporting | Three baseline security requirements plus statement of compliance | Essential requirements assessed, typically against EN 18031 |
| Lifecycle duty | Minimum five-year support period (unless shorter expected use) | Publish minimum security update period | Limited |
| Enforcement | National market surveillance authorities; Commission for some matters | Office for Product Safety and Standards (OPSS) | National radio-equipment authorities |
| Penalties | Up to EUR 15 million or 2.5% of worldwide turnover (highest tier) | Up to GBP 10 million or 4% of qualifying worldwide revenue | Per national law |

### EU Cyber Resilience Act

#### Legal Basis and Timeline

The CRA entered into force on 10 December 2024 and applies in stages.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 720 230" role="img" aria-label="CRA application timeline (svg_diagram)">
<text x="360" y="22" text-anchor="middle" font-family="sans-serif" font-size="15" font-weight="bold" fill="#111111">CRA application timeline (svg_diagram)</text>
<line x1="50" y1="115" x2="670" y2="115" stroke="#555555" stroke-width="3" />
<circle cx="70" cy="115" r="9" fill="#e8f0fe" stroke="#3b5ba5" stroke-width="2" />
<circle cx="250" cy="115" r="9" fill="#fff4d6" stroke="#b58105" stroke-width="2" />
<circle cx="440" cy="115" r="9" fill="#fde4e1" stroke="#b3382c" stroke-width="2" />
<circle cx="650" cy="115" r="9" fill="#e3f4ea" stroke="#2e7d4f" stroke-width="2" />
<text x="70" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">10 Dec 2024</text>
<text x="70" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Entry into force</text>
<text x="250" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">11 Jun 2026</text>
<text x="250" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Conformity assessment</text>
<text x="250" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">body notification rules</text>
<text x="440" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">11 Sep 2026</text>
<text x="440" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Art. 14 reporting duties</text>
<text x="440" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">(ENISA reporting platform)</text>
<text x="650" y="85" text-anchor="middle" font-family="sans-serif" font-size="12" font-weight="bold" fill="#111111">11 Dec 2027</text>
<text x="650" y="145" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">Full application:</text>
<text x="650" y="160" text-anchor="middle" font-family="sans-serif" font-size="11" fill="#111111">essential requirements, CE marking</text>
</svg>

| Date | Milestone |
| --- | --- |
| 10 Dec 2024 | Regulation enters into force |
| 11 Jun 2026 | Chapter IV applies, so Member States can designate notified bodies for products needing third-party assessment |
| 11 Sep 2026 | Article 14 reporting obligations apply |
| 11 Dec 2027 | Remaining obligations apply, including essential requirements, conformity assessment, and CE marking |

Chapter IV applied from 11 June 2026, the point at which Member States could begin designating the notified bodies that some products will need. From 11 September 2026 manufacturers must report actively exploited vulnerabilities and severe incidents affecting products with digital elements, and they report only once through the CRA Single Reporting Platform (SRP). ENISA launched the SRP on 11 September 2026, the same day the reporting obligations became applicable. [esp32 cra obligations and deadlines +2](https://developer.espressif.com/blog/2026/09/esp32-cra-obligations-and-deadlines/)

**Transitional rule**: products placed on the market before 11 December 2027 are generally subject to the design requirements only if they undergo a substantial modification after that date. The reporting duties, however, apply to all in-scope products available on the EU market. Reporting obligations cover products placed on the market before 11 December 2027 when they are still available to EU customers. [pwc](https://www.pwc.ch/en/insights/regulation/eu-cyber-resilience-act.html)

#### Scope

A **product with digital elements** is a software or hardware product and its remote data processing solutions, including software or hardware components placed on the market separately. It must have a direct or indirect logical or physical data connection to a device or network.

**Included**: consumer IoT, industrial and enterprise hardware, operating systems, firmware, mobile and desktop applications, libraries and components sold separately, and the remote data processing needed for a product's functions.

**Excluded or covered elsewhere** (verify details in Article 2 and the Commission guidance):

- products covered by sector rules: medical devices, in-vitro diagnostics, motor vehicles (type-approval), civil aviation, and marine equipment;
- products developed exclusively for national security or defence;
- pure software-as-a-service websites with no product-related remote data processing role (the remote data processing solution test decides);
- free and open-source software developed or supplied outside a commercial activity (see the open-source section).

#### Economic Operators and Roles

| Role | Core duties |
| --- | --- |
| Manufacturer (Art. 13) | Design, develop, and produce to the essential requirements; vulnerability handling; documentation; conformity assessment; CE marking; reporting |
| Authorised representative (Art. 18) | Acts for a non-EU manufacturer under a written mandate; can be a reporting contact |
| Importer (Art. 19) | Placing only compliant products on the market; check conformity assessment, CE marking, and documentation; inform manufacturer of vulnerabilities |
| Distributor (Art. 20) | Verify CE marking, information to users, and importer or manufacturer compliance; act on known non-conformity |
| Open-source software steward (Art. 24) | Light-touch regime: cybersecurity policy, cooperation with authorities, and vulnerability reporting |
| Substantial modifier (Art. 21) | Treated as a manufacturer for the modified part |

Non-EU manufacturers carry the same duties as EU ones when their products reach the EU market.

#### Product Classification

| Category | Examples | Assessment route |
| --- | --- | --- |
| Default | Most products (for example, simple consumer apps and smart gadgets without security functions) | Self-assessment (Module A) |
| Important, Class I (Annex III) | Identity management and privileged access software; standalone and embedded browsers; password managers; VPNs; network management and SIEM systems; operating systems; routers and modems; smart home products with security functions; connected toys with social interaction or location tracking | Module A only where harmonised standards, common specifications, or a certification scheme covering the requirements are applied; otherwise third-party assessment |
| Important, Class II (Annex III) | Hypervisors and container runtimes; firewalls, intrusion detection and prevention systems; tamper-resistant microprocessors and microcontrollers | Third-party assessment (EU-type examination or full quality assurance) |
| Critical (Annex IV) | Hardware devices with security boxes; smart meter gateways; smartcards and secure elements | European cybersecurity certification at least at "substantial" assurance where required by delegated act; otherwise third-party assessment |

For Class I products, the lighter self-assessment route under Article 32(2) is open only where the manufacturer applies harmonised standards, common specifications, or a European cybersecurity certification scheme covering the essential requirements. [cyberresilienceact](https://www.cyberresilienceact.eu/news/cra-standardisation-deadlines-pushed-back-two-months.html)

**Classification logic as a decision aid**

```mermaid
flowchart TD
    A["Product with digital elements in scope?"] -->|"No"| X["Outside CRA - check sector rules"]
    A -->|"Yes"| B{"Classification"}
    B -->|"Default"| C["Module A internal control"]
    B -->|"Important Class I"| D{"Harmonised standard, common specification or certification scheme applied?"}
    D -->|"Yes"| C
    D -->|"No"| E["Module B+C EU-type examination or Module H quality assurance"]
    B -->|"Important Class II"| E
    B -->|"Critical"| F{"Certification scheme required by delegated act?"}
    F -->|"Yes"| G["European cybersecurity certificate, at least substantial assurance"]
    F -->|"No"| E
    C --> H["Technical documentation, EU declaration of conformity, CE marking"]
    E --> H
    G --> H
```

#### Essential Cybersecurity Requirements (Annex I, Part I)

Products must be designed, developed, and produced to ensure an appropriate level of cybersecurity based on risk, and must be made available without known exploitable vulnerabilities.

| Requirement area | Engineering interpretation |
| --- | --- |
| Secure by default configuration | Hardened defaults, ability to reset to original state, no shared default credentials |
| Security updates | Mechanism for updates, automatic by default with a user opt-out, notice to users |
| Access control | Authentication, identity, and access management; protection against unauthorized access with reporting of possible unauthorized access |
| Confidentiality | Encryption of data at rest and in transit using state-of-the-art mechanisms |
| Integrity | Protect data, commands, programs, and configuration against unauthorized modification |
| Data minimisation | Process only data that is adequate, relevant, and limited to what is necessary |
| Availability and resilience | Protection of essential functions, including resilience against denial-of-service attacks |
| Minimise impact on others | Avoid negatively affecting the availability of services provided by other devices or networks |
| Limit attack surface | Remove unnecessary interfaces, services, and ports |
| Exploitation mitigation | Defence-in-depth, memory protection, sandboxing, and similar mitigations |
| Logging and monitoring | Record relevant security events, with a user opt-out |
| Secure data removal | Users can securely and easily remove data and settings |

#### Vulnerability Handling (Annex I, Part II)

Manufacturers must:

1. Identify and document vulnerabilities and components, including drawing up a **software bill of materials (SBOM)** in a commonly used, machine-readable format covering at least top-level dependencies.
2. Address and remediate vulnerabilities without delay, including through security updates.
3. Apply effective and regular testing and reviews of product security.
4. Once a security update is available, publicly disclose fixed vulnerabilities with a description, affected products, impact, severity, and remediation guidance (with limited delay rules where justified).
5. Put in place and enforce a **coordinated vulnerability disclosure policy** and provide a contact address for reporting.
6. Provide mechanisms for secure distribution of updates.
7. Distribute security patches without delay and, unless otherwise agreed for tailor-made products, free of charge, with advisory messages.

SBOMs do not have to be published, but must be provided to market surveillance authorities on request.

#### Manufacturer Obligations (Article 13)

- Perform and document a **cybersecurity risk assessment** that informs planning, design, development, production, delivery, and maintenance.
- Exercise **due diligence on third-party components**, including open-source components, and report vulnerabilities found in them to the component maintainer.
- Define a **support period** of at least five years, or the expected product use time if shorter. Keep security updates available for at least ten years after placing on the market or for the remainder of the support period, whichever is longer.
- Keep technical documentation and the EU declaration of conformity for at least ten years after placing on the market, or the support period if longer.
- Provide clear user information and instructions (Annex II), including the support end date, the contact for vulnerability reports, and secure setup guidance.

Expressed as inequalities, with $L$ the expected use time in years, $S$ the support period, and $U$ the update availability window after market placement:

$$S \ge \min(5,\ L) \qquad U \ge \max(10,\ S)$$

**Worked example**: a smart thermostat with an expected use time of eight years needs $S \ge 5$ years of support and updates available for $U \ge 10$ years after market placement.

#### Vulnerability and Incident Reporting (Article 14)

Two event categories trigger reporting:

1. **Actively exploited vulnerabilities** contained in the product.
2. **Severe incidents** having an impact on the security of the product. A severe incident is one that negatively affects the ability to protect the availability, authenticity, integrity, or confidentiality of sensitive or important data or functions, or that leads (or can lead) to introduction or execution of malicious code in the product or in users' systems.

| Stage | Actively exploited vulnerability | Severe incident |
| --- | --- | --- |
| Early warning | Within 24 hours of becoming aware | Within 24 hours of becoming aware |
| Notification | Within 72 hours, with product details, the nature of the exploit, and any corrective measures | Within 72 hours, with the nature of the incident, initial assessment, and mitigations |
| Final report | Within 14 days after a corrective or mitigating measure is available | Within one month after the incident notification |

Notifications go **simultaneously** to the coordinator CSIRT (in the Member State of the manufacturer's main establishment or its authorised representative) and to ENISA. Manufacturers must also inform affected users, and where appropriate all users, of the vulnerability or incident and any risk mitigation or corrective measures.

Reporting through the SRP was expected to use web forms rather than an API at launch. Treat any API-based automation as dependent on future ENISA releases. The Commission adopted a delegated act on 11 December 2025 that specifies the conditions under which a CSIRT may delay dissemination of notifications to other CSIRTs on cybersecurity grounds. A separate proposal aims to turn the SRP into a common portal for reporting obligations under several EU rules. [Inference] This is likely to reduce duplicate reporting across NIS2, CRA, and related regimes, but legislative status should be verified. [esp32 cra obligations and deadlines +2](https://developer.espressif.com/blog/2026/09/esp32-cra-obligations-and-deadlines/)

```mermaid
flowchart LR
    A["Manufacturer becomes aware"] --> B["Early warning within 24 hours via SRP"]
    B --> C["Notification within 72 hours"]
    C --> D{"Event type"}
    D -->|"Actively exploited vulnerability"| E["Final report 14 days after corrective measure available"]
    D -->|"Severe incident"| F["Final report 1 month after notification"]
    C --> G["Inform impacted users"]
    E --> H["Public advisory and security update"]
    F --> H
```

**Example**: a Python helper that calculates Article 14 deadlines from event timestamps. It is an illustration for planning and does not replace legal interpretation of "becoming aware."

```python
import calendar
import json
from datetime import datetime, timedelta, timezone

def add_one_month(dt: datetime) -> datetime:
    year = dt.year + (dt.month // 12)
    month = dt.month % 12 + 1
    day = min(dt.day, calendar.monthrange(year, month)[1])
    return dt.replace(year=year, month=month, day=day)

def cra_deadlines(event_type: str, aware_at: datetime,
                  corrective_at: datetime | None = None,
                  notified_at: datetime | None = None) -> dict:
    out = {
        "event_type": event_type,
        "early_warning_due": aware_at + timedelta(hours=24),
        "notification_due": aware_at + timedelta(hours=72),
    }
    if event_type == "actively_exploited_vulnerability" and corrective_at:
        out["final_report_due"] = corrective_at + timedelta(days=14)
    elif event_type == "severe_incident" and notified_at:
        out["final_report_due"] = add_one_month(notified_at)
    return {k: (v.isoformat() if isinstance(v, datetime) else v) for k, v in out.items()}

utc = timezone.utc
vuln = cra_deadlines("actively_exploited_vulnerability",
                     aware_at=datetime(2026, 10, 5, 8, 0, tzinfo=utc),
                     corrective_at=datetime(2026, 10, 12, 12, 0, tzinfo=utc))
inc = cra_deadlines("severe_incident",
                    aware_at=datetime(2026, 10, 5, 8, 0, tzinfo=utc),
                    notified_at=datetime(2026, 10, 8, 7, 30, tzinfo=utc))
print(json.dumps(vuln, indent=2))
print(json.dumps(inc, indent=2))
```

**Output**

```json
{
  "event_type": "actively_exploited_vulnerability",
  "early_warning_due": "2026-10-06T08:00:00+00:00",
  "notification_due": "2026-10-08T08:00:00+00:00",
  "final_report_due": "2026-10-26T12:00:00+00:00"
}
{
  "event_type": "severe_incident",
  "early_warning_due": "2026-10-06T08:00:00+00:00",
  "notification_due": "2026-10-08T08:00:00+00:00",
  "final_report_due": "2026-11-08T07:30:00+00:00"
}
```

#### Conformity Assessment, Documentation, and CE Marking

1. Classify the product and select the module (Annex VIII).
2. Prepare **technical documentation** (Annex VII): product description, design and development processes, vulnerability handling process, risk assessment, support period rationale, list of harmonised standards applied, test reports, and the SBOM.
3. Complete the assessment: self-assessment for Default products, or involvement of a notified body for Class II and many Class I and Critical cases.
4. Draw up the **EU declaration of conformity** (Annex V) and affix the **CE marking**.
5. Keep the documentation available for market surveillance authorities for the required retention period.

#### Open-Source Software

- Free and open-source software supplied outside a commercial activity is out of scope. The Commission guidance addresses how to judge commercial activity, for instance monetization models tied to the product.
- Manufacturers who integrate open-source components carry the full compliance duty for the final product, including due diligence on components.
- **Open-source stewards** (legal persons systematically providing support for products intended for commercial activities) have a lighter regime: a documented cybersecurity policy, cooperation with market surveillance authorities, and reporting of actively exploited vulnerabilities and severe incidents where they are involved in development.

#### Market Surveillance and Penalties

National market surveillance authorities check compliance, run sweeps, and can order corrective action, restriction, withdrawal, or recall. Administrative fines apply in three tiers (the higher of the amount and the turnover percentage):

| Breach category | Maximum fine |
| --- | --- |
| Essential requirements (Art. 13, Annex I) and reporting duties (Art. 14) | EUR 15 million or 2.5% of total worldwide annual turnover |
| Other operator obligations | EUR 10 million or 2% |
| Incorrect, incomplete, or misleading information to authorities | EUR 5 million or 1% |

$$F_{max,1} = \max\left(15\times10^{6},\ 0.025\,T\right)$$

where $T$ is the undertaking's worldwide annual turnover in euros. **Example**: for $T = 2\times10^{9}$, $0.025\,T = 50\times10^{6}$, so the ceiling is EUR 50 million. Actual fines are set according to the circumstances of each case.

#### Harmonised Standards Landscape

Harmonised standards give a **presumption of conformity** and are central to simplifying compliance.

- In April 2025, CEN, CENELEC, and ETSI accepted standardisation request M/606 to develop 41 harmonised standards. [complianceandrisks](https://www.complianceandrisks.com/?p=35186)
- As of March 2026, three horizontal drafts had completed public enquiry: prEN 40000-1-1 (vocabulary), prEN 40000-1-2 (cyber resilience principles), and prEN 40000-1-3 (vulnerability handling). [complianceandrisks](https://www.complianceandrisks.com/?p=35186)
- A July 2026 Commission draft amendment would move the drafting deadline for the horizontal and vulnerability-management standards from 30 August to 31 October 2026, and for product-specific standards from 30 October to 31 December 2026. As of 30 July 2026 these dates were proposed and not yet legally fixed, and the CRA's own application dates do not change. [cyberresilienceact](https://www.cyberresilienceact.eu/news/cra-standardisation-deadlines-pushed-back-two-months.html)
- ETSI opened formal approval on 17 vertical final draft standards (the EN 304 series covering Annex III products from routers to connected toys), with comment windows closing between mid-September and mid-November 2026. [cyberresilienceact](https://www.cyberresilienceact.eu/current-state-of-play/)
- The Commission approved the content of its Article 26 application guidance in July 2026, alongside a living FAQ. [cyberresilienceact](https://www.cyberresilienceact.eu/current-state-of-play/)

Practical implication: build to the Annex I requirements and the draft standards now, and track the Official Journal for citation of the final standards.

#### Interplay With Other EU Law

| Instrument | Interaction |
| --- | --- |
| NIS2 Directive | Governs entity-level security; CRA governs the product. Supply-chain obligations of essential and important entities make CRA-compliant products a procurement criterion |
| Radio Equipment Directive delegated act | Existing cybersecurity requirements for radio equipment, often assessed using EN 18031. Plan the transition and overlap with CRA conformity |
| AI Act | High-risk AI systems that are also PDEs and meet CRA essential requirements can benefit from presumed fulfilment of relevant AI Act cybersecurity requirements |
| GDPR | Security of processing (Art. 32) and data protection by design overlap with confidentiality, integrity, and data minimisation requirements |
| New Product Liability Directive (EU) 2024/2853 | Treats software as a product and recognizes cybersecurity-related defects; Member State transposition is due by December 2026 [verify national transposition status] |
| General Product Safety Regulation (EU) 2023/988 | Residual safety framework for consumer products not covered by sector rules |

### UK Product Security Regime

#### Legal Structure

The regime consists of Part 1 of the PSTI Act 2022 and the 2023 Security Requirements Regulations. The regulations came into effect on 29 April 2024 and apply to manufacturers of consumer connectable products sold to UK consumers, with importers and distributors also holding duties. Amendment regulations that took effect on 25 February 2025 excluded certain categories of vehicles. [www](https://www.gov.uk/guidance/regulations-consumer-connectable-product-security)[www](https://www.gov.uk/guidance/regulations-consumer-connectable-product-security)

#### Baseline Security Requirements

| Requirement | Meaning |
| --- | --- |
| Passwords | No universal default passwords; passwords must be unique per product or defined by the user |
| Vulnerability reporting | Publish at least one contact for reporting security issues, with the acknowledgment time and status update expectations |
| Update transparency | Publish the minimum period for which security updates will be provided, in a clear, accessible form |

The requirements are aligned with provisions 5.1-1, 5.2-1, and 5.3-13 of ETSI EN 303 645 and ETSI TS 103 645. Manufacturers must supply a **statement of compliance** (or summary) with the product. OPSS guidance confirms that the statement can accompany the product in digital form. [mondaq](https://webiis10.mondaq.com/uk/product-liability-safety/1510544/the-uk-has-introduced-new-safety-rules-for-connected-products)

#### Role-Based Duties

- **Manufacturers** must comply with the security requirements, investigate and act on compliance failures, keep records, and notify the enforcing authority and relevant supply-chain actors.
- **Importers** must not supply non-compliant products and must check the statement of compliance.
- **Distributors and retailers** must verify that products comply and carry the required statement.

#### Scope Limits

Typical exclusions include desktop and laptop computers, tablets without cellular connectivity, medical devices, smart meters, EV charge points, and specified vehicle categories. Check the current GOV.UK guidance for the authoritative list.

#### Enforcement

The OPSS can use compliance notices, stop notices, recall notices, monetary penalty notices, and forfeiture orders, alone or together. OPSS publishes details of enforcement action in line with its Enforcement Policy and considers compliance with the duties to act on compliance failures and to notify when deciding on action. The statutory maximum penalty is the greater of GBP 10 million or 4% of qualifying worldwide revenue, with daily penalties for continuing breaches. [stephensonharwood](https://www.stephensonharwood.com/insights/guidance-on-enforcement-of-uk-connected-products-regime-product-security-and-telecoms-infrastructure-act/)[www](https://www.gov.uk/government/publications/opss-enforcement-enforcement-actions/consumer-connectable-product-security-regulations)

$$F_{UK,max} = \max\left(10^{7},\ 0.04\,R\right) \text{ (GBP)}$$

where $R$ is qualifying worldwide revenue.

#### CRA and PSTI Side by Side

| Topic | CRA | PSTI |
| --- | --- | --- |
| Passwords | Part of access control and secure-by-default requirements | Explicit ban on universal default passwords |
| Disclosure contact | Coordinated vulnerability disclosure policy and contact | Published contact with response expectations |
| Update period | Support period of at least five years (unless shorter expected use) plus update availability for ten years | Published minimum period, no fixed minimum length |
| Conformity | Declaration, technical file, CE marking, notified bodies for higher risk | Statement of compliance, no third-party certification |
| Regulatory reporting | 24-hour, 72-hour, and final reports to CSIRT and ENISA | Notify OPSS of compliance failures |

[Inference] A manufacturer meeting CRA Annex I and the disclosure policy elements will generally satisfy the PSTI baseline in substance. The documents and publication formats still need to be produced separately.

### Implementation Guide

#### Secure Product Lifecycle Mapped to CRA

| Lifecycle phase | Activities | CRA evidence |
| --- | --- | --- |
| Planning | Scope and classify the product; set the support period; define security requirements from risk assessment | Cybersecurity risk assessment, classification record, support period rationale |
| Design | Threat modelling, secure architecture, attack surface minimisation, update architecture | Design reviews, threat models |
| Build | Secure coding, dependency management, SBOM generation, signed builds | SBOM, build provenance, dependency due diligence records |
| Verify | SAST, DAST, fuzzing, penetration tests, configuration hardening checks | Test reports referenced in technical documentation |
| Release | Conformity assessment, declaration of conformity, user information | Technical file, EU declaration of conformity, CE marking |
| Operate and maintain | Vulnerability monitoring, patch release, advisories, reporting | Vulnerability register, advisories, Art. 14 reports |
| End of support | Communicate end date, keep updates available, retain documentation | Retention records |

#### SBOM Example (CycloneDX, abbreviated)

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "version": 1,
  "metadata": {
    "component": {
      "type": "firmware",
      "name": "smart-thermostat-fw",
      "version": "3.2.1"
    }
  },
  "components": [
    {
      "type": "library",
      "name": "mbedtls",
      "version": "3.6.0",
      "purl": "pkg:github/Mbed-TLS/mbedtls@3.6.0",
      "licenses": [{ "license": { "id": "Apache-2.0" } }]
    },
    {
      "type": "library",
      "name": "cJSON",
      "version": "1.7.18",
      "purl": "pkg:github/DaveGamble/cJSON@1.7.18"
    }
  ]
}
```

Package versions are illustrative. Automate SBOM generation in CI and map each component to vulnerability feeds so remediation and reporting decisions can be made quickly.

#### Vulnerability Disclosure Contact (security.txt, RFC 9116)

```text
Contact: mailto:psirt@example.com
Contact: https://example.com/security/report
Expires: 2027-06-30T00:00:00.000Z
Encryption: https://example.com/.well-known/pgp-key.txt
Preferred-Languages: en
Policy: https://example.com/security/disclosure-policy
Canonical: https://example.com/.well-known/security.txt
```

Pair the file with a published disclosure policy that states acknowledgment time, status update cadence, scope, safe-harbour language, and the product support periods. The same contact serves the CRA's coordinated disclosure requirement and the PSTI reporting contact requirement.

#### Gap Assessment Checklist

| Area | Question | Evidence |
| --- | --- | --- |
| Classification | Is each product mapped to Default, Class I, Class II, or Critical, and has the mapping been reviewed against the implementing technical descriptions? | Classification register |
| Risk assessment | Is there a documented cybersecurity risk assessment per product, updated at each major change? | Risk files |
| Support period | Is the support end date defined, justified, and communicated to users? | Product information, website |
| SBOM | Is an SBOM produced per release and stored with the technical file? | SBOM repository |
| Vulnerability handling | Are intake, triage, remediation targets, and advisory workflows defined and tested? | PSIRT runbooks, drills |
| Reporting | Are Art. 14 triggers, roles, and SRP registration complete, with a CSIRT contact identified? | Reporting playbook, SRP account records |
| Third-party components | Is there due diligence and a process to report upstream vulnerabilities to maintainers? | Supplier and open-source policies |
| Documentation | Is the technical file complete and retention set for at least ten years? | Document management records |
| Authorised representative and importers | Are roles and contracts in place for non-EU supply chains? | Mandates, agreements |

#### Capability Maturity Model

| Level | Description |
| --- | --- |
| 1. Ad hoc | Security handled per project; no product-level vulnerability process |
| 2. Defined | Disclosure policy and contact published; basic SBOMs; classification started |
| 3. Managed | PSIRT operating with SLAs; SBOMs in CI; support periods defined; technical file templates |
| 4. Measured | Metrics on time to remediate and exploitability; reporting drills; supplier assurance |
| 5. Optimized | Security requirements automated in pipelines; continuous compliance evidence; standards-based presumption of conformity |

### Digital Maturity, Sustainability, and Resilience Perspective

- **Resilience**: lifecycle obligations (support periods, patch availability, reporting) convert product security from a launch milestone into a continuous operational capability. Reporting to national CSIRTs and ENISA creates earlier collective awareness of actively exploited flaws across the EU.
- **Supply-chain risk**: SBOMs, due diligence on components, and upstream reporting increase transparency of software dependencies. Organizations buying products can use CE-marked CRA compliance, declared support periods, and SBOM availability as procurement criteria.
- **Sustainability**: minimum support periods and long update availability discourage premature obsolescence of connected devices. [Inference] Longer, predictable software support can extend hardware lifetimes and reduce e-waste, though the CRA does not set environmental targets itself.
- **Digital maturity**: organizations at lower maturity levels tend to struggle most with asset inventories, component provenance, and cross-functional coordination between engineering, legal, and security teams. A single product-security governance owner reduces duplication across CRA, PSTI, NIS2, and sector rules.

### Common Pitfalls

- Assuming the CRA only applies to consumer IoT: enterprise software, firmware, and components sold separately are in scope.
- Believing that the 11 December 2027 date postpones all duties: reporting applied from 11 September 2026 to products already on the market.
- Treating the SBOM as a one-time export rather than a living artefact tied to each release and vulnerability feed.
- Mixing up "support period" (minimum five years in most cases) and "update availability" (ten years or support period if longer).
- Underestimating classification: embedded browsers, password managers, routers, and smart home security products fall into Class I.
- Ignoring the role of importers, distributors, and authorised representatives in non-EU supply chains.
- Relying on UK PSTI compliance as evidence for CRA compliance. The UK regime covers a small fraction of CRA requirements.

**Key Points**

- The CRA introduces horizontal cybersecurity requirements for PDEs with staged application: conformity body rules from June 2026, reporting from September 2026, and the remainder from December 2027.
- Reporting follows a 24-hour early warning, 72-hour notification, and final report chain through ENISA's Single Reporting Platform to the coordinator CSIRT.
- Conformity routes depend on classification, with harmonised standards and certification schemes enabling lighter routes for some products.
- The UK regime sets three baseline rules (no default passwords, a disclosure contact, and a published update period), enforced by OPSS.
- Harmonised standards are still being finalized, so evidence should be built on the Annex I requirements and updated as standards are cited.

**Related Topics**

- Harmonised standards under mandate M/606 (EN 40000 series, EN 304 vertical standards)
- CRA Annex III and IV technical descriptions and product classification guidance
- European cybersecurity certification schemes (EUCC) and notified body assessment
- Coordinated vulnerability disclosure and PSIRT operating models
- SBOM, VEX, and software supply-chain security formats
- NIS2 supply-chain security obligations and procurement requirements
- EU Product Liability Directive and software liability
- ETSI EN 303 645 and EN 18031 for consumer and radio equipment security
- AI Act cybersecurity and robustness requirements for high-risk systems
- Open-source stewardship and commercial activity boundaries under the CRA