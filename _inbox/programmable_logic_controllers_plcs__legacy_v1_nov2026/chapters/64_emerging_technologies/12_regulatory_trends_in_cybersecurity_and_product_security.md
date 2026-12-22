## Regulatory Trends in Cybersecurity and Product Security


Statuses and dates below reflect sources reviewed in mid-to-late November 2026. Regulatory timelines and harmonised-standard citations change often, so confirm anything you rely on against the current legal text and official pages.

### Prerequisites

We need these concepts first because every regulation below regulates one of three things: the *product* a vendor ships, the *machine or system* built from products, or the *organization* that operates them.

| Prerequisite | Refresher | Why it comes first |
| --- | --- | --- |
| Product security vs. organizational security | Product security is the security of a device or software over its lifetime. Organizational security is the risk management, processes and incident handling of an operator. | The EU treats these in separate laws with different responsible parties. |
| CE marking and conformity assessment | A manufacturer declares that a product meets legal requirements, either by self-assessment or with a third-party body, then affixes the CE mark. | Several laws now add cybersecurity to this procedure. |
| Vulnerability, exploit, patch | A vulnerability is a weakness. "Actively exploited" means attackers are already using it. A patch is a corrective update. | Reporting clocks start from awareness of these events. |
| Software Bill of Materials (SBOM) | A machine-readable inventory of software components in a product. | Vulnerability handling depends on knowing what is inside a product. |
| IEC 62443 | The international series for industrial automation and control system (IACS) security: general concepts, security programs, system requirements, and component and development requirements. | It is the main technical reference for automation vendors and is repeatedly linked to the regulations below. |
| Zones and conduits | A model that groups assets into security zones, with controlled communication paths between them. | Operators use it to scope risk assessments. |
| PLC attack surface | Ethernet services, web servers, OPC UA, engineering protocols, firmware update paths, USB and memory-card slots, and remote access. | These are the features that regulators now expect to be secured. |

**Checkpoint 1** (answer before continuing):

1. Who is normally the "manufacturer" for a PLC, and who is the "operator" in a food plant that uses it?
2. Why is knowing a product's software components relevant to a 24-hour reporting deadline?

*Answers:* (1) The PLC vendor is the manufacturer, and the food company is the operator. (2) You cannot decide quickly whether a newly exploited vulnerability affects your product without an inventory of its components.

### A Concrete Scenario First

A controller vendor sells a PLC with Ethernet, a web server, OPC UA and remote firmware update.

- A machine builder integrates the PLC into a packaging machine.
- A food manufacturer buys the machine and runs it in a plant that falls under a national NIS2 law.
- A vulnerability in the PLC's web server is found to be actively exploited in the wild.

Three different legal questions arise at the same moment:

1. **The vendor:** must it report the exploited vulnerability, to whom, and how fast? (Cyber Resilience Act)
2. **The machine builder:** must the machine's safety-related control functions be protected against corruption? (Machinery Regulation)
3. **The plant operator:** must it manage supplier risk and report significant incidents? (NIS2)

Each party has its own obligations, and each depends on the others for information. The rest of this topic explains why that arrangement is the main regulatory trend.

### The Big Picture: Four Shifts

1. **From voluntary to mandatory at product level.** Security properties become conditions for selling a product, not a marketing feature.
2. **From "at shipment" to "over the lifetime".** Vulnerability handling, security updates and support periods become legal duties.
3. **From organization-only to supply chain.** Operators must manage supplier security, which pushes requirements down to vendors through contracts.
4. **From fragmented national rules to harmonised EU rules, with a push to simplify reporting.** The Commission has proposed consolidating overlapping rules and reporting channels.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 390" width="780" height="390" font-family="Arial, Helvetica, sans-serif">
<rect x="0" y="0" width="780" height="390" fill="#FFFFFF" />
<text x="390" y="28" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Regulatory Map by Role (svg_diagram)</text>
<rect x="20" y="50" width="220" height="215" rx="8" fill="#E8F0FE" stroke="#3B6BC4" stroke-width="2" />
<text x="130" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Component manufacturer</text>
<text x="130" y="104" text-anchor="middle" font-size="12" fill="#1a1a1a">PLC, drives, I/O, network gear</text>
<text x="130" y="132" text-anchor="middle" font-size="12" fill="#1a1a1a">EU Cyber Resilience Act</text>
<text x="130" y="152" text-anchor="middle" font-size="12" fill="#1a1a1a">IEC 62443-4-1 and 4-2</text>
<text x="130" y="180" text-anchor="middle" font-size="12" fill="#1a1a1a">Vulnerability handling, SBOM,</text>
<text x="130" y="198" text-anchor="middle" font-size="12" fill="#1a1a1a">security updates, reporting</text>
<rect x="280" y="50" width="220" height="215" rx="8" fill="#E6F4EA" stroke="#2E7D4F" stroke-width="2" />
<text x="390" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Machine builder / integrator</text>
<text x="390" y="104" text-anchor="middle" font-size="12" fill="#1a1a1a">Machinery Regulation 2023/1230</text>
<text x="390" y="132" text-anchor="middle" font-size="12" fill="#1a1a1a">Annex III 1.1.9 and 1.2.1</text>
<text x="390" y="160" text-anchor="middle" font-size="12" fill="#1a1a1a">CRA for own digital products</text>
<text x="390" y="188" text-anchor="middle" font-size="12" fill="#1a1a1a">IEC 62443-3-3 system view</text>
<rect x="540" y="50" width="220" height="215" rx="8" fill="#FFF4E0" stroke="#C77700" stroke-width="2" />
<text x="650" y="76" text-anchor="middle" font-size="14" font-weight="bold" fill="#1a1a1a">Operator / asset owner</text>
<text x="650" y="104" text-anchor="middle" font-size="12" fill="#1a1a1a">NIS2 national laws, CER</text>
<text x="650" y="132" text-anchor="middle" font-size="12" fill="#1a1a1a">Risk management measures</text>
<text x="650" y="160" text-anchor="middle" font-size="12" fill="#1a1a1a">Supply chain security</text>
<text x="650" y="188" text-anchor="middle" font-size="12" fill="#1a1a1a">Incident reporting</text>
<text x="650" y="216" text-anchor="middle" font-size="12" fill="#1a1a1a">IEC 62443-2-1 and 3-2</text>
<line x1="130" y1="305" x2="650" y2="305" stroke="#1a1a1a" stroke-width="2" marker-end="url(#arrowReg)" />
<text x="390" y="297" text-anchor="middle" font-size="12" fill="#1a1a1a">Products and documentation flow toward the operator</text>
<line x1="650" y1="355" x2="130" y2="355" stroke="#1a1a1a" stroke-width="2" stroke-dasharray="6,4" marker-end="url(#arrowReg)" />
<text x="390" y="347" text-anchor="middle" font-size="12" fill="#1a1a1a">Requirements, vulnerability and incident information flow back</text>
</svg>

```mermaid
flowchart LR
    A[17 Oct 2024 NIS2 transposition deadline] --> B[10 Dec 2024 CRA in force]
    B --> C[11 Jun 2026 CRA conformity body provisions]
    C --> D[11 Sep 2026 CRA reporting applies]
    D --> E[20 Jan 2027 Machinery Regulation applies]
    E --> F[11 Dec 2027 CRA main obligations apply]
```

### EU Cyber Resilience Act (CRA)

#### What It Is

The Cyber Resilience Act is Regulation (EU) 2024/2847. It sets horizontal cybersecurity requirements for products with digital elements, meaning hardware and software placed on the EU market that has a data connection. It has been legally in force since 10 December 2024, with obligations phased in. A PLC, its firmware and its engineering software are typical examples. [deloitte](https://www.deloitte.com/be/en/services/consulting/research/cyber-resilience-act.html)

#### Timeline

The key dates are 10 December 2024 (entry into force), 11 June 2026 (provisions on notifying conformity assessment bodies), 11 September 2026 (reporting obligations) and 11 December 2027 (essential cybersecurity requirements and remaining obligations). Under the staged application, the main manufacturer obligations, Annex I and conformity assessment wait until 11 December 2027. [cloudsecurityalliance](https://labs.cloudsecurityalliance.org/research/csa-research-note-eu-cra-reporting-deadline-20260903-csa-sty/)[linkedin](https://ee.linkedin.com/in/sabuhi-safarov-5958a5a2)

#### Reporting Obligations (Already Applying)

As of 11 September 2026, manufacturers must report actively exploited vulnerabilities and severe incidents impacting the security of products with digital elements, and they report only once through the CRA Single Reporting Platform. The ENISA-operated platform became operational on 11 September 2026, the same day the Article 14 obligations started to apply. Manufacturers, including OEMs, must report to the EU Agency for Cybersecurity (ENISA) and their designated national CSIRT. [Cyber Resilience Act - Reporting obligations +2](https://digital-strategy.ec.europa.eu/en/policies/cra-reporting)

For an actively exploited vulnerability, an early warning is due within 24 hours, a detailed notification within 72 hours, and a final report within 14 days after a corrective measure is available. For a severe incident, the early warning and 72-hour notification are the same, and the final report is due within one month of the 72-hour notification. The Commission published guidance to support implementation on 27 July 2026. [pinsentmasons](https://www.pinsentmasons.com/out-law/analysis/cyber-resilience-act-major-shift-eu-cybersecurity-compliance)[europa](https://www.enisa.europa.eu/topics/product-security/single-reporting-platform-srp/frequently-asked-questions)

```mermaid
flowchart TD
    A[Vulnerability report or detection] --> B{Actively exploited or severe incident?}
    B -->|No| C[Normal PSIRT triage and fix]
    B -->|Yes| D[Early warning within 24 h via SRP]
    D --> E[Notification within 72 h]
    E --> F{Event type}
    F -->|Vulnerability| G[Final report 14 days after fix available]
    F -->|Severe incident| H[Final report one month after 72 h notification]
    C --> I[Publish advisory and release update]
    G --> I
    H --> I
```

[Inference] Legacy products already on the market may still be relevant to reporting duties. One practitioner checklist advises inventorying CRA-relevant products including legacy ones still in use. That advice covers legacy products still in use. Confirm the exact transitional rules in the regulation's final articles. [techtarget](https://www.techtarget.com/cybersecurity/feature/EU-Cyber-Resilience-Act-reporting-What-CISOs-need-to-know)

#### Product Requirements (Application from 11 December 2027)

The regulation splits requirements into two parts:

- **Annex I Part I: product properties.** Examples include secure-by-default configuration, protection against unauthorized access, integrity and confidentiality protections, limited attack surface, and logging.
- **Annex I Part II: vulnerability handling.** This part requires an SBOM, coordinated vulnerability disclosure and free security updates over a support period. [nhimg](https://nhimg.org/eu-cyber-resilience-act-guide)

The support period must match the expected product lifetime and, as a general rule, last at least five years. Security updates and technical documentation must remain available for at least ten years after placing on the market, or for the support period if longer. [pinsentmasons](https://www.pinsentmasons.com/out-law/analysis/cyber-resilience-act-major-shift-eu-cybersecurity-compliance)

#### Product Categories and Conformity Assessment

The CRA distinguishes default products, important Class I products, important Class II products and critical products, in increasing order of risk. Manufacturers can self-declare conformity for default and Class I products, while external notified bodies are only required from Class II upward, and Class I and above must conform to a relevant cybersecurity standard. A more precise statement from another source: for Class I, if a harmonised standard is available the product must comply with it, and if such standards are not fully available a third-party assessment is required. [Oficina central México +2](https://www.beckhoff.com/es-mx/cybersecurity/regulations-and-standards/)

For automation products, the Annex III listing matters. Class I includes industrial automation and control systems not covered by Class II, such as PLCs, DCS, CNC and SCADA, while Class II includes such systems intended for use by NIS2 essential entities. [Inference] This means two otherwise identical PLCs may fall into different classes depending on their intended use as stated by the manufacturer. Commission Implementing Regulation (EU) 2025/2392 provides technical descriptions of the important and critical categories. Advisers recommend using those technical descriptions as the matching exercise and expecting grey areas for multi-function products. The Implementing Regulation was adopted on 28 November 2025. [Graylog GO logo +3](https://graylog.org/?p=25948)

#### Penalties

The highest fine tier, for breaching Annex I requirements or the manufacturer obligations in Articles 13 and 14, is up to 15 million euros or 2.5% of global annual turnover, whichever is higher. As a formula, with turnover $T$ in euros: [mend](https://www.mend.io/blog/eu-cyber-resilience-act-compliance-guide/)

$$F_{max} = \max\left(15{,}000{,}000,\ 0.025 \times T\right)$$

The two terms are equal at $T = 15{,}000{,}000 / 0.025 = 600{,}000{,}000$ euros. For $T = 1{,}200{,}000{,}000$ euros the second term gives 30,000,000 euros, so that is the maximum. Lower tiers cover other duties, up to 10 million euros or 2% and up to 5 million euros or 1% for providing false or misleading information. [mend](https://www.mend.io/blog/eu-cyber-resilience-act-compliance-guide/)

### NIS2 Directive

#### What It Is

NIS2 is Directive (EU) 2022/2555. It regulates organizations, not products, by requiring risk management measures and incident reporting from "essential" and "important" entities across many sectors. Important entities include sectors such as chemicals, food production and manufacturing. [sentinelone](https://sentinelone.com/cybersecurity-101/cybersecurity/what-is-nis2/)

#### Transposition Status

Member States had to adopt the national measures by 17 October 2024, and the local transposition process has continued since. The Commission opened infringement procedures by sending letters of formal notice to 23 Member States. Transposition has progressed very unevenly among Member States. One tracker reported that 23 of 27 Member States had transposed the directive at its last update. Because the situation varies by country, check each country where you operate. [Understanding key EU cybersecurity legislative acts: NIS2, CER, and CRA +2](https://www.twobirds.com/en/insights/2025/understanding-key-eu-cybersecurity-legislative-acts-nis2,-cer,-and-cra)

#### Why It Matters for Product Security

NIS2 requires supply chain security measures, including security requirements in supplier contracts, and organizations outside the covered sectors can face indirect obligations through contractual flow-down. Article 21 requires in-scope entities to manage cybersecurity risk across their supply chains, and customers are building NIS2-aligned requirements into contracts and vendor assessments. In practice, an automation vendor may be asked for evidence of secure development, vulnerability handling and certification even where the vendor is not itself regulated by NIS2. [kaseya](https://www.kaseya.com/?p=26819)[business-standard](https://www.business-standard.com/amp/content/press-releases-ani/opsio-sees-rising-demand-from-indian-enterprises-for-nis2-compliance-services-as-eu-cybersecurity-enforcement-gathers-pace-126100700365_1.html)

One summary lists financial penalties of up to 10 million euros or 2% of annual turnover and stricter oversight. [swedishmedtech](https://www.swedishmedtech.se/upl/files/256632.pdf)

#### Related and Proposed Changes

- The Critical Entities Resilience (CER) Directive required Member States to identify critical entities by 17 July 2026. [twobirds](https://www.twobirds.com/en/insights/2025/understanding-key-eu-cybersecurity-legislative-acts-nis2,-cer,-and-cra)
- On 20 January 2026 the Commission proposed amendments to NIS2 as part of a wider package to streamline the EU cybersecurity framework. [globalpolicywatch](https://www.globalpolicywatch.com/tag/digital-omnibus/)
- The Digital Omnibus proposal introduces a single EU reporting portal for incident notifications under NIS2. [kennedyslaw](https://www.kennedyslaw.com/en/thought-leadership/article/2026/the-2025-european-commission-eu-digital-omnibus-package-the-nis2-directive)

### EU Machinery Regulation

#### Why It Is a Cybersecurity Law

The Machinery Regulation (EU) 2023/1230 replaces the Machinery Directive and adds cybersecurity-related essential health and safety requirements. It replaces the Directive on 20 January 2027, and machinery placed on the market from that date must meet the new requirements. The most important cyber-relevant sections are Annex III 1.1.9, "Protection against corruption", and 1.2.1, "Safety and reliability of control systems". [tuev-nord](https://www.tuev-nord.de/en/services/audit-and-expertise/product-certification/machinery-regulation/)[global](https://services.global.ntt/de-de/insights/blog/gear-up-for-change-the-eu-machinery-regulation-is-coming)

In practice, cybersecurity threats must not be allowed to compromise a machine's safety functions. An official guide on these provisions in its final version dated 18 October 2026 interprets the corruption-protection requirements. [pilz](https://www.pilz.com/en-MK/support/law-standards-norms/manufacturer-machine-operators/machinery-regulation)[dguv](https://dguv.de/medien/ifa/en/fac/industrial-security/protection_against_corruption_119_121.pdf)

#### Status

Industry associations asked the Commission to postpone these cybersecurity requirements and align the date with the CRA's 11 December 2027. According to one source checked on 1 November 2026, the Commission told its expert group in April 2026 that no delay was foreseen. It was unclear whether the relevant standards would be harmonised by the application date. Treat the date as fixed unless an official amendment is published. [Joint industry Position on cybersecurity provisions in the Machinery Regulation 1 +2](https://www.cecimo.eu/wp-content/uploads/2026/01/Joint-industry-Position-on-cybersecurity-provisions-in-the-Machinery-Regulation-1.pdf)

The regulation only applies to machinery placed on the market from 20 January 2027, but substantial modifications after that date trigger it. [abb](https://new.abb.com/low-voltage/products/safety-products/mr)

#### Interplay with the CRA

Recital 53 of the CRA clarifies that its essential cybersecurity requirements may coexist with the Machinery Regulation requirements on protection against corruption and reliability of control systems. One conference presentation states that conformity under the Machinery Regulation does not implicitly show CRA conformity. [Inference] A machine builder may therefore need to address both: Machinery Regulation obligations for the machine's safety functions, and CRA obligations for any digital product it places on the market in its own right. [ul](https://www.ul.com/resources/navigating-new-eu-machinery-regulation-eu-20231230)[soumu](https://www.tele.soumu.go.jp/resource/j/equ/mra/pdf/05/e/15.pdf)

### Other Jurisdictions

**United States: incident reporting (CIRCIA).** CISA submitted the final rule implementing the Cyber Incident Reporting for Critical Infrastructure Act to OIRA on 1 October 2026. The proposal would require covered entities to report covered cyber incidents within 72 hours and ransom payments within 24 hours, and it estimated about 316,000 entities across 16 critical infrastructure sectors. The rule had missed a September 2026 publication target. The final text may differ from the proposal. [cisa submits final circia rule for omb review +2](https://www.insideprivacy.com/critical-infrastructure/cisa-submits-final-circia-rule-for-omb-review/)

**United Kingdom: NIS reform.** The Cyber Security and Resilience Bill was introduced in November 2025 and would bring managed service providers and large data centres into scope, with stronger incident reporting. It would introduce two-tier reporting, with an initial notification within 24 hours and a detailed report within 72 hours. The bill was at Lords report stage according to one 2026 commentary. [the uks cyber security and resilience nis bill five key takeaways from lords report stage +2](https://www.isaca.org/resources/news-and-trends/isaca-now-blog/2026/the-uks-cyber-security-and-resilience-nis-bill-five-key-takeaways-from-lords-report-stage)

[Unverified] Other regimes relevant to automation vendors include sector-specific US rules (for example for pipelines, the bulk electric system and medical devices), the UK's product security regime for consumer connectable products, and radio-equipment cybersecurity rules in the EU. These were not checked in this research pass, so confirm them if they apply to you.

### Standards: How Compliance Is Demonstrated

#### IEC 62443 Refresher

The IEC 62443 series is organized by audience:

| Part | Focus | Main audience |
| --- | --- | --- |
| 62443-2-x | Security programs and service provider requirements | Asset owners, service providers |
| 62443-3-2 | Security risk assessment, zones and conduits | System integrators, asset owners |
| 62443-3-3 | System security requirements and security levels | System integrators |
| 62443-4-1 | Secure product development lifecycle | Product manufacturers |
| 62443-4-2 | Technical security requirements for components (embedded devices, PLCs, network devices) | Product manufacturers |

The series defines security levels (SL 1 to SL 4) and seven foundational requirements such as identification and authentication control, system integrity, restricted data flow and resource availability.

#### Relationship to the CRA

A CEN and CENELEC webinar series summary identifies IEC 62443-4-1 (secure development lifecycle), 4-2 (component requirements) and 3-3 (system requirements) as the three parts of main focus for CRA compliance, noting that the regulatory status of 3-3 is unclear. It describes 4-1 as the basis of the model: security by design, secure coding, threat modelling, security testing, vulnerability handling and patch management. [ibf-solutions](https://www.ibf-solutions.com/en/news-and-knowledge/technical-papers-and-news-on-ce-marking/current-status-of-standardisation-for-the-cyber-resilience-act)[ibf-solutions](https://www.ibf-solutions.com/en/news-and-knowledge/technical-papers-and-news-on-ce-marking/current-status-of-standardisation-for-the-cyber-resilience-act)

One industry briefing states that IEC 62443 is not harmonised under the CRA and that none of the well-known standards satisfy all CRA requirements. Based on statements made so far, it appears unlikely that Parts 4-1, 4-2 and 3-3 will be referenced in the Official Journal. Instead, presumption of conformity is expected through harmonised standards written for the CRA, including the vertical prEN 50770 series for operational technology products. The IEC 62443 series is nonetheless expected to remain a central technical basis, and the 4-1 risk analysis methodology is meant to be used across the EN 50770 parts. [webinar cra update 2026 09 29 +2](https://www.we-online.com/files/pdf1/webinar-cra_update-2026-09-29.pdf)

**Amendments and timing.** EN IEC 62443-4-1:2018 is being amended to strengthen alignment with the horizontal standard under development in CEN-CLC/JTC 13 WG 9. The CRA harmonisation amendments for 4-1 and 4-2 were at public draft stage at the time of that source. [Inference] One consultancy's timeline expects a harmonised EN IEC 62443 release around Q4 2026 or Q1 2027, but such dates have slipped repeatedly, so plan for uncertainty. That timeline also expects a later second edition of 4-1 and 4-2 reflecting the harmonised version. [2025 09 09 en iec 62443 to cra +2](https://www.cencenelec.eu/news-events/events/2025/2025-09-09-en-iec-62443-to-cra)

#### The EN 40000 Series and Vertical Standards

Horizontal standards in the EN 40000 series give product-independent guidance. In early October 2026, EN 40000-1-1 (vocabulary) and EN 40000-1-2 (principles for cyber resilience) completed the formal approval process, with ratification scheduled for 2 November 2026. EN 40000-1-4 is planned to provide the technical security controls, and EN 40000-1-3 covers lifecycle and vulnerability management. Many requirements derive from the EN 18031 series originally written for radio equipment. [ibf-solutions](https://www.ibf-solutions.com/en/news-and-knowledge/technical-papers-and-news-on-ce-marking/current-status-of-standardisation-for-the-cyber-resilience-act)[ibf-solutions](https://www.ibf-solutions.com/en/news-and-knowledge/technical-papers-and-news-on-ce-marking/current-status-of-standardisation-for-the-cyber-resilience-act)

Vertical standards in preparation include the prEN 50770 parts for firewalls, network management systems, network interfaces, VPN products, routers and switches, and SIEM, and ETSI published 17 final draft European standards in August 2026. An Implementing Decision of 10 November 2026 extended certain horizontal and all product-specific standard deadlines by a total of three months. Only the vulnerability handling standard prEN 40000-1-3 is currently expected to be cited in the Official Journal among the horizontal standards. [Fachbeitrag Marktüberwachung +2](https://www.ibf-solutions.com/en/news-and-knowledge/technical-papers-and-news-on-ce-marking/current-status-of-standardisation-for-the-cyber-resilience-act)

[Inference] The standards picture is still in flux, and a specific PLC category may rely on generic requirements rather than a dedicated vertical standard. Track the standardisation requests and the Official Journal.

The Commission's implementation page also lists a Q4 2026 delegated act on the presumption of conformity for the EUCC certification scheme. [europa](https://digital-strategy.ec.europa.eu/en/factpages/cyber-resilience-act-implementation)

### What It Means for PLC Engineers

#### Illustrative Mapping: Regulatory Expectations to PLC Features

[Inference] This mapping is my own interpretation for illustration. The legal text and the final harmonised standards decide what is required.

| Expectation (summarized) | Typical PLC or controller measure |
| --- | --- |
| Secure by default | Unused services disabled, no default passwords, secure initial commissioning |
| Protection against unauthorized access | Role-based access, authenticated engineering sessions, brute-force protection |
| Integrity of software and configuration | Signed firmware, secure boot, program integrity checks |
| Confidentiality of data in transit | TLS-protected OPC UA, web and engineering protocols |
| Reduced attack surface | Port and protocol hardening, service whitelisting, physical port control |
| Vulnerability handling | PSIRT process, SBOM, advisory publication, update channel |
| Logging and monitoring | Security event log, time sync, export to monitoring |
| Secure update | Authenticated updates, rollback protection, tested compatibility |
| Protection of safety functions | Separation of safety logic, controlled write access to safety parameters |

#### Example: Controlled Write Access to Safety-Relevant Parameters

[Inference] This function block shows a design pattern, not a certified safety function and not a complete security solution. Real authentication belongs in the controller's security layer, which supplies the session role to the application. Behavior varies across runtimes.

```iecst
TYPE E_WriteResult :
(
    IDLE         := 0,
    GRANTED      := 1,
    DENIED_KEY   := 10,
    DENIED_ROLE  := 11,
    DENIED_STATE := 12
);
END_TYPE

FUNCTION_BLOCK FB_SafetyParamWriteGate
VAR_INPUT
    xWriteRequest     : BOOL;     // request from an authenticated engineering session
    xKeySwitchService : BOOL;     // physical key switch in service position
    iSessionRole      : INT;      // 0 none, 1 operator, 2 maintenance, 3 engineer
    xMachineSafeState : BOOL;     // machine stopped, safe state confirmed
    iRequiredRole     : INT := 3;
END_VAR
VAR_OUTPUT
    xWriteEnable      : BOOL;     // one-scan pulse to the parameter write service
    xEventPulse       : BOOL;     // one-scan pulse to the event logger
    eResult           : E_WriteResult := E_WriteResult.IDLE;
    udiDeniedCount    : UDINT;
END_VAR
VAR
    fbReq : R_TRIG;
END_VAR

xWriteEnable := FALSE;
xEventPulse  := FALSE;
fbReq(CLK := xWriteRequest);

IF fbReq.Q THEN
    IF NOT xKeySwitchService THEN
        eResult := E_WriteResult.DENIED_KEY;
    ELSIF iSessionRole < iRequiredRole THEN
        eResult := E_WriteResult.DENIED_ROLE;
    ELSIF NOT xMachineSafeState THEN
        eResult := E_WriteResult.DENIED_STATE;
    ELSE
        eResult      := E_WriteResult.GRANTED;
        xWriteEnable := TRUE;
    END_IF

    IF eResult <> E_WriteResult.GRANTED THEN
        udiDeniedCount := udiDeniedCount + 1;
    END_IF
    xEventPulse := TRUE;   // every attempt is logged, granted or denied
END_IF
```

**Output** (test cases):

| Case | Key switch | Session role | Safe state | `eResult` | `xWriteEnable` |
| --- | --- | --- | --- | --- | --- |
| 1 | Operate | 3 | TRUE | `DENIED_KEY` | no |
| 2 | Service | 2 | TRUE | `DENIED_ROLE` | no |
| 3 | Service | 3 | FALSE | `DENIED_STATE` | no |
| 4 | Service | 3 | TRUE | `GRANTED` | one-scan pulse |

All four cases also raise `xEventPulse` for the event log.

### Example: Machine-Readable Vulnerability Handling

#### Illustrative SBOM Fragment (CycloneDX JSON)

All names and versions below are placeholders for illustration, not real findings.

```json
{
  "bomFormat": "CycloneDX",
  "specVersion": "1.5",
  "version": 1,
  "metadata": {
    "component": {
      "type": "firmware",
      "name": "acme-plc-firmware",
      "version": "4.2.1"
    }
  },
  "components": [
    { "type": "library", "name": "tls-library",     "version": "1.0.0", "purl": "pkg:generic/tls-library@1.0.0" },
    { "type": "library", "name": "opcua-stack",     "version": "2.3.0", "purl": "pkg:generic/opcua-stack@2.3.0" },
    { "type": "library", "name": "tcpip-stack",     "version": "3.1.0", "purl": "pkg:generic/tcpip-stack@3.1.0" }
  ]
}
```

#### Reporting Deadline Helper

[Inference] This script computes the nominal deadlines from the cadence above. The exact legal start of "awareness", the handling of time zones and the treatment of month arithmetic should be confirmed against the regulation and ENISA guidance.

```python
from datetime import datetime, timedelta, timezone
import calendar

def add_months(dt, months):
    m = dt.month - 1 + months
    y = dt.year + m // 12
    m = m % 12 + 1
    d = min(dt.day, calendar.monthrange(y, m)[1])
    return dt.replace(year=y, month=m, day=d)

def cra_deadlines(aware_at, fix_available_at=None, notification_sent_at=None):
    out = {
        "early_warning_due": aware_at + timedelta(hours=24),
        "notification_due":  aware_at + timedelta(hours=72),
    }
    if fix_available_at:
        out["final_report_vulnerability_due"] = fix_available_at + timedelta(days=14)
    if notification_sent_at:
        out["final_report_incident_due"] = add_months(notification_sent_at, 1)
    return out

aware = datetime(2026, 12, 7, 9, 0, tzinfo=timezone.utc)
fix   = datetime(2026, 12, 18, 9, 0, tzinfo=timezone.utc)
sent  = datetime(2026, 12, 10, 9, 0, tzinfo=timezone.utc)
for k, v in cra_deadlines(aware, fix, sent).items():
    print(k, v.isoformat())
```

**Output** (worked example, all times UTC):

| Milestone | Due |
| --- | --- |
| Early warning | 2026-12-08 09:00 |
| 72-hour notification | 2026-12-10 09:00 |
| Final report (exploited vulnerability, fix available 2026-12-18) | 2027-01-01 09:00 |
| Final report (severe incident, notification sent 2026-12-10) | 2027-01-10 09:00 |

### Compliance Roadmap by Role

**Component manufacturers (PLC, drive, I/O vendors)**

1. Inventory products, versions and components, and decide each product's CRA category.
2. Set up a product security incident response team (PSIRT) able to meet a 24-hour clock, including registration on the reporting platform.
3. Build SBOM generation into the release pipeline.
4. Define the support period per product and the update mechanism.
5. Adopt a secure development lifecycle aligned with IEC 62443-4-1 and component requirements aligned with 4-2.
6. Prepare technical documentation and the conformity route (self-assessment, standard, or third party).
7. Track harmonised standards and the Official Journal.

**Machine builders and integrators**

1. Perform a cybersecurity analysis for the machine's safety-related control functions (Annex III 1.1.9 and 1.2.1).
2. Decide whether any component or software you place on the market in its own right is itself a CRA product.
3. Require security evidence and update commitments from component suppliers.
4. Document security architecture and user instructions for operators.

**Operators and asset owners**

1. Determine NIS2 and CER status in each country of operation.
2. Run risk assessments (zones and conduits) and keep an asset inventory.
3. Write security requirements into procurement, including vulnerability notification, SBOM access, support periods and secure remote access.
4. Prepare incident response with reporting playbooks for the applicable jurisdictions.

### Emerging Directions

[Speculation] These are plausible directions, not settled rules.

- **Reporting consolidation.** The Digital Omnibus proposes a single entry point for incident reporting under the CRA, NIS2, DORA and CER. If adopted, product and organizational reporting could converge on one channel. [akingump](https://www.akingump.com/en/insights/alerts/navigating-the-eus-digital-omnibus-on-privacy-cyber-data-and-ai-and-next-steps)
- **Simplification and dates.** The Digital Omnibus proposal was a first step to be discussed by the co-legislators. I could not verify that any adopted change affects CRA application dates, so rely on the dates in the official sources. [europa](https://digital-strategy.ec.europa.eu/en/policies/digital-rulebook)
- **Safety-security convergence.** Technical reports exist that bridge functional safety and IT/OT security for corruption protection. Expect machine safety and cybersecurity assessments to be done together. [phoenixcontact](https://www.phoenixcontact.com/nl-be/events-en-nieuws/machineveiligheid/safety-meets-cybersecurity)
- **Machine-readable assurance.** SBOMs, vulnerability exploitability statements and advisories in standard formats may become expected by customers and authorities.
- **Cryptographic agility.** Post-quantum cryptography is becoming a priority for several EU Member States. Long-lived controllers may need update paths for cryptographic algorithms. [ripe](https://labs.ripe.net/author/romain-bosc/simplification-proposals-cybersecurity-post-quantum-and-more-eu-regulation-update-november-2025/)

### Common Pitfalls

- **Treating IEC 62443 certification as automatic CRA compliance.** The standard is a strong basis, but it is not itself harmonised under the CRA.
- **Misclassifying the product.** Intended use can move an industrial controller between categories.
- **Treating reporting as an IT task.** The 24-hour clock needs a PSIRT, decision authority and a tested submission process.
- **Ignoring open-source components.** Vulnerabilities in third-party code are part of your product's exposure and need tracking.
- **Assuming deadlines are stable.** Standards deadlines have already been extended once more, so keep contingency in plans.
- **Overlooking the operator side.** Customers will pass NIS2 duties to you through contracts even if you are not directly regulated.
- **Security changes that break availability or safety.** Patching or hardening a PLC must be tested against process and safety behavior.
- **Weak retention.** Documentation and updates must remain available for years, so plan archival.

**Checkpoint 2** (verify understanding):

1. What are the three CRA reporting steps and deadlines for an actively exploited vulnerability?
2. Which law regulates the machine's safety functions against corruption, and from what date?
3. Why might two identical PLCs have different CRA classes?
4. Does NIS2 regulate the PLC vendor directly?

*Answers:* (1) An early warning within 24 hours, a notification within 72 hours, and a final report within 14 days after a corrective measure is available. (2) The Machinery Regulation (EU) 2023/1230, Annex III sections 1.1.9 and 1.2.1, from 20 January 2027. (3) Class assignment can depend on intended use, such as use by essential entities. (4) Not necessarily. NIS2 regulates in-scope organizations, but its supply chain provisions put contractual security demands on vendors.

**Conclusion**

Regulation is moving security from a voluntary quality attribute to a legal condition of selling and operating industrial products. The Cyber Resilience Act covers the product lifecycle, including vulnerability reporting that has applied since 11 September 2026. The Machinery Regulation, applying from 20 January 2027, covers protection of machine safety functions against corruption. NIS2 and similar regimes push supply chain security onto operators and, through contracts, onto vendors. IEC 62443 remains the central technical reference, but harmonised standards and their citation are still in flux. For PLC engineers, the practical consequences are secure-by-default controllers, signed and updatable firmware, a working vulnerability-handling and reporting process, SBOM discipline, and clear separation between safety functions and remotely accessible functions.

**Related Topics**

- Cyber Resilience Act conformity assessment modules and technical documentation
- IEC 62443 security levels and foundational requirements
- IEC 62443-3-2 zones, conduits and security risk assessment
- Product Security Incident Response Team (PSIRT) design
- SBOM and vulnerability exploitability exchange formats
- Coordinated vulnerability disclosure and machine-readable advisories
- NIS2 supply chain security and procurement clauses
- Machinery Regulation protection against corruption and functional safety integration
- Secure boot, signed firmware and secure update mechanisms for controllers
- Cryptographic agility and post-quantum migration