## Regulatory Frameworks by Region


### Overview

No jurisdiction has a single "AMR law". An Autonomous Mobile Robot (AMR) is regulated through several channels at once:

- **Machinery and product-safety law** governs the robot as a product.
- **Workplace-safety law** governs how employers deploy it.
- **Horizontal laws** cover radio, batteries, cybersecurity, artificial intelligence (AI), data protection, and product liability.

Voluntary consensus standards such as ISO 3691-4 and ANSI/A3 R15.08 are the practical way to show compliance with these laws.

The engineering work is mostly portable, but marking, listing, registration, and documentation differ by region. A sound compliance program keeps one certified technical core and adds thin regional overlays on top of it.

> Status is as of 30 September 2026. Regulatory dates, edition numbers, and harmonization listings change often, and several regions have moving timelines. Confirm current texts with the issuing authority, a notified body, or qualified counsel before relying on any item. This is a technical reference, not legal advice.

**Key Points**

- The **EU** has the most prescriptive regime: mandatory CE conformity, with the Machinery Regulation (EU) 2023/1230 replacing the Machinery Directive from 20 January 2027.
- The **United States** has no premarket approval for AMRs. Compliance is driven by the employer's workplace-safety duty, third-party listing, consensus standards, and tort liability.
- **China, South Korea, India, and Brazil** rely more on mandatory certification catalogues, where coverage depends on the product category.
- **Horizontal laws now matter as much as machinery law.** EU Cyber Resilience Act (CRA) reporting duties have applied since 11 September 2026.
- **Machine-learning (ML) safety functions** are the hardest case, because they attract the strictest EU conformity routes and the least settled standards.

### How AMR Regulation Is Structured

**Instruments and their legal weight**

| Instrument | Legal weight | Example |
| --- | --- | --- |
| Statute or regulation | Mandatory | EU Regulation 2023/1230, US OSH Act, UK Supply of Machinery (Safety) Regulations 2008 |
| Directive | Mandatory once transposed into national law | EU Directive 2014/53/EU (Radio Equipment) |
| Harmonised standard (EU and UK "designated" equivalent) | Voluntary, but gives a presumption of conformity | EN ISO 3691-4, EN ISO 13849-1 |
| Consensus standard (US and others) | Voluntary, but used as evidence of recognised good practice by regulators, insurers, and courts | ANSI/A3 R15.08, ANSI/CAN/UL 3100 |
| Third-party certification or listing | Required by law in some regions, by customers or insurers in others | Notified body certificate, NRTL listing, CCC, KC |
| Contract or insurer requirement | Commercial | Customer specifications, insurance underwriting criteria |

**Four regulatory approaches**

| Approach | Mechanism | Typical jurisdictions |
| --- | --- | --- |
| Self-declaration under mandatory essential requirements | Law sets essential health and safety requirements. The manufacturer declares conformity and marks the product. A third party is mandatory only for defined higher-risk categories. | EU (CE), UK (UKCA, or CE where recognised) |
| Employer-duty plus consensus standards | No premarket approval. Workplace law binds the employer. Standards, listing, insurers, and customers drive product compliance. | United States, largely Canada |
| Mandatory certification catalogue | Products on a legally defined list need third-party certification and a mark before sale. | China (CCC), South Korea (KC), India (BIS schemes), Brazil (INMETRO) |
| Risk-assessment duty plus adopted international standards | Statute requires risk management. National standards mirror ISO and IEC. | Japan, Australia, New Zealand, Singapore |

Whether a specific AMR falls inside a certification catalogue depends on the exact product classification and current catalogue text [Unverified per jurisdiction; confirm with a local certification body].

### Regulatory Domains Relevant to an AMR

| Domain | Why it applies | Typical instruments |
| --- | --- | --- |
| Machinery and product safety | Moving mass, stored energy, personnel interaction | Machinery legislation, ISO 3691-4, ANSI/A3 R15.08 |
| Workplace safety (user side) | Employer duty to provide safe work equipment and procedures | OSH Act (US), Work Equipment Directive 2009/104/EC (EU), PUWER 1998 (UK) |
| Electrical safety and EMC | Battery-powered electrical equipment with motor drives and radios | IEC 60204-1, EMC rules, NRTL listing (US) |
| Radio | Wi-Fi, cellular, wireless emergency stop, UWB | RED (EU), FCC Part 15 (US), national type approval |
| Batteries | Lithium-ion packs, charging, transport, end-of-life | Batteries Regulation (EU), UN 38.3, IEC 62619, UL 1973 |
| Cybersecurity | Connected robots and fleet software can defeat safety functions if compromised | CRA (EU), Machinery Regulation, sector rules, contracts |
| AI | ML perception, planning, worker-related analytics | EU AI Act and the Machinery Regulation's AI route, national AI laws |
| Data protection | LiDAR and cameras capture people, and telemetry reveals worker behaviour | GDPR, PIPL, state privacy laws, APPI |
| Product liability | Injury and property damage claims | EU Product Liability Directive, US state tort law |
| Environmental and end-of-life | Hazardous substances, e-waste, battery recycling | RoHS, WEEE, battery regulations |

### European Union

#### Machinery Legislation

The Machinery Regulation (EU) 2023/1230 replaces Directive 2006/42/EC and applies from 20 January 2027. Machinery placed on the market under the Directive before that date can generally continue to be made available [Verify transitional provisions in the Regulation's final articles]. [Wikipedia](https://en.wikipedia.org/wiki/Machinery_Directive)

The Regulation's main differences for AMRs, drawn from the published text [Verify article and annex numbering before citing]:

- **Cybersecurity of safety-related control systems.** Safety-related control systems must resist corruption, whether accidental or from malicious third parties.
- **Software and evolving behaviour.** Risk assessment must account for behaviour that changes after placement on the market, and for interactions with people and other machines.
- **Third-party conformity assessment for defined categories.** These include safety components and machinery using fully or partially self-evolving ML behaviour to ensure safety functions. Other categories may use internal production control (Module A) only if applicable harmonised standards are fully applied.
- **Digital instructions** are allowed under conditions, with paper available on request.
- **Substantial modification** makes the person who modifies a machine responsible as its manufacturer.

**Standards.** EN ISO 3691-4 is the primary Type C standard for driverless industrial trucks. The EN version has been harmonised under the Machinery Directive, which gives a presumption of conformity for the requirements it covers. Some secondary sources report it as also harmonised under the Regulation (one vendor documentation page states this). Confirm the current citation in the Official Journal [Unverified from secondary sources]. [fabrico](https://www.fabrico.io/blog/iso-3691-4-driverless-industrial-trucks/)[roboticks](https://docs.roboticks.io/standards/iso-3691-4)

ISO 3691-4:2023 is the current second edition, and a third edition is at Draft International Standard stage. Voting closed on 10 September 2026. [Inference: a revised edition may be published in 2027 or later. Plan a transition review rather than assuming the 2023 text is final.] [iso](https://www.iso.org/standard/83545.html)[iso](https://www.iso.org/standard/88615.html)

#### Radio, EMC, and Electrical

- **Radio Equipment Directive 2014/53/EU (RED)** applies to any AMR radio (Wi-Fi, cellular, wireless emergency stop). A delegated act adding cybersecurity, privacy, and fraud-protection requirements for internet-connected radio equipment has applied since 1 August 2025.
- **EMC Directive 2014/30/EU** applies to emissions and immunity. Safety functions must also tolerate the specified disturbances.
- **Low Voltage Directive 2014/35/EU** overlaps with machinery legislation for electrical hazards, so check applicability per product.

#### Cybersecurity: Cyber Resilience Act

The CRA is Regulation (EU) 2024/2847. It applies to products with digital elements, which includes AMR firmware and fleet software distributed as products. Key dates:

- Its notified-body chapter applied from 11 June 2026, and its reporting obligations apply from 11 September 2026. The bulk of the obligations apply from 11 December 2027. [cyberresilienceact](https://www.cyberresilienceact.eu/explained.html)
- Since 11 September 2026, manufacturers must report actively exploited vulnerabilities and severe incidents through the ENISA Single Reporting Platform. [europa](https://digital-strategy.ec.europa.eu/en/policies/cra-reporting)
- The reporting clock is a 24-hour early warning, a 72-hour notification, and a final report 14 days after a fix for an exploited vulnerability or one month after the 72-hour notification for a severe incident. [exterro](https://www.exterro.com/resources/eu-cyber-resilience-act-reporting-obligations-begin-september-2026)
- The reporting duty extends to in-scope products already on the EU market before full application. [hoganlovells](https://www.hoganlovells.com/en/publications/eu-cyber-resilience-act-preparing-for-vulnerability-and-incident-reporting)

Whether specific robot controllers or components fall into an "important product" class, which requires stricter assessment than self-assessment, depends on the CRA annexes and implementing acts [Unverified; confirm classification]. The Machinery Regulation and the CRA can both apply to the same robot, and evidence may be reusable across them [Inference; watch for official guidance on overlap].

**Example: maximum administrative fine ceiling.** For breaches of the CRA's essential requirements and reporting obligations, the fine ceiling is the higher of a fixed sum and a turnover percentage [Verify the Article 64 text]:

$$F_{max}=\max\left(15\times10^{6},\ 0.025\,T\right)\ \text{EUR}$$

where $T$ is total worldwide annual turnover. At $T=400\times10^{6}$ EUR the ceiling is 15 million EUR. At $T=10^{9}$ EUR it is 25 million EUR.

#### AI Act and the 2026 Omnibus

The AI Act is Regulation (EU) 2024/1689. The Digital Omnibus on AI amended it as Regulation (EU) 2026/1744 (published in the Official Journal). Current position: [euaiact](https://www.euaiact.com/digital-omnibus-ai/sectoral-amendments)

- The Omnibus entered into force on 27 July 2026. [usercentrics](https://usercentrics.com/knowledge-hub/eu-ai-act-high-risk-delay-article-50-transparency-consent/)
- Stand-alone high-risk obligations under Annex III now apply from 2 December 2027. High-risk systems in products under existing EU harmonisation legislation (Annex I) follow on 2 August 2028. [orrick](https://www.orrick.com/en/Insights/2026/07/EU-AI-Act-Update-Digital-Omnibus-Finalizes-8-Compliance-Changes)
- The Omnibus moves the Machinery Regulation from Section A to Section B of Annex I, which removes AI-enabled machinery from the AI Act's direct high-risk regime. The Commission must instead adopt delegated acts under the Machinery Regulation that carry the AI Act's high-risk requirements, applicable by 2 August 2028. In the meantime, manufacturers may rely on harmonised standards adopted under the AI Act for a presumption of conformity under the Machinery Regulation. [dlapiper](https://www.dlapiper.com/en/insights/publications/law-in-tech/2026/digital-omnibus-on-ai)[euaiact](https://www.euaiact.com/digital-omnibus-ai/sectoral-amendments)
- Article 50 transparency obligations were not part of the deferral. These matter for AMRs with voice or chat interfaces that interact with people. Check applicability [Inference]. [certivo](https://www.certivo.com/blog-details/eu-ai-act-august-2026-what-applies-after-the-digital-omnibus)

Two AMR-relevant AI Act issues sit outside the machinery route:

- **Prohibited practices** (Article 5) have applied since 2 February 2025. They include inferring the emotions of workers, with narrow exceptions for medical and safety reasons. A robot that uses camera-based emotion inference on staff is a compliance risk.
- **Worker-management analytics.** Fleet software that allocates tasks to human workers or monitors their performance could be a stand-alone Annex III employment use case, with duties from 2 December 2027 [Inference: depends on a case-by-case classification analysis].

#### Data and Privacy

- **GDPR** applies when sensors capture identifiable people. Typical obligations are a lawful basis, data minimisation, retention limits, signage, and a data protection impact assessment for systematic monitoring. Some Member States (for example Germany) also require works-council involvement for workplace monitoring tools [Verify per country].
- **Data Act (Regulation (EU) 2023/2854)** covers access to data generated by connected products. It has applied since 12 September 2025, and design-for-access obligations reportedly apply to products placed on the market after 12 September 2026 [Verify scope for industrial robots].

#### Batteries, Substances, Liability

- **Batteries Regulation (EU) 2023/1542** applies in phases, and dates vary by obligation, so track the schedule for the pack type.
- **RoHS 2011/65/EU and WEEE 2012/19/EU** apply to electrical equipment. Scope exemptions for large-scale fixed installations and industrial tools should be checked per product.
- **Product Liability Directive (EU) 2024/2853** covers software and AI as products, including defects arising after updates and failure to supply security updates. Member States must transpose it by 9 December 2026, and it applies to products placed on the market after that date [Verify national transposition].

#### Workplace Obligations for Users

Employers deploying AMRs remain bound by Framework Directive 89/391/EEC and Work Equipment Directive 2009/104/EC, as transposed nationally. That means a workplace risk assessment, training, and maintenance regardless of the manufacturer's CE marking.

#### Conformity Route

```mermaid
flowchart TD
    A["Identify product scope: complete machinery, partly completed machinery, safety components"] --> B["Risk assessment per ISO 12100"]
    B --> C["Design safety functions, verify PL or SIL with harmonised standards"]
    C --> D{"Self-evolving ML ensures a safety function, or other Annex I category requiring a notified body?"}
    D -- "Yes" --> E["Third-party conformity assessment by notified body"]
    D -- "No" --> F["Internal production control, if applicable harmonised standards are fully applied"]
    E --> G["Technical documentation and instructions"]
    F --> G
    G --> H["Parallel regimes: RED, EMC, CRA, batteries, RoHS, GDPR"]
    H --> I["EU declaration of conformity"]
    I --> J["CE marking, placing on the market"]
    J --> K["Post-market: vulnerability handling, incident reporting, corrective action"]
```

#### EU Milestones

```mermaid
timeline
    title EU milestones relevant to AMRs
    section 2025
        Aug 2025 : RED cybersecurity delegated act applies
        Sep 2025 : Data Act applies
    section 2026
        Jun 2026 : CRA notified body chapter applies
        Jul 2026 : AI Omnibus in force
        Sep 2026 : CRA reporting duties apply
        Dec 2026 : Product Liability Directive transposition deadline
    section 2027
        Jan 2027 : Machinery Regulation applies
        Dec 2027 : AI Act Annex III duties and CRA main duties
    section 2028
        Aug 2028 : AI Act Annex I duties and machinery AI delegated act
```

### United Kingdom

- **Machinery:** the Supply of Machinery (Safety) Regulations 2008 apply in Great Britain, with designated standards (for example BS EN ISO 3691-4) giving a presumption of conformity. Recognition of CE marking in Great Britain has been extended for many product categories. Confirm current status for machinery before choosing between UKCA and CE-only [Verify]. Northern Ireland generally follows EU rules for goods.
- **Users:** the Health and Safety at Work etc. Act 1974, PUWER 1998 (work equipment), and RIDDOR 2013 (injury reporting).
- **Radio and EMC:** Radio Equipment Regulations 2017 and Electromagnetic Compatibility Regulations 2016.
- **Data:** UK GDPR and the Data Protection Act 2018.
- **Direction of travel:** the Product Regulation and Metrology Act 2025 gives ministers powers to update product regulation [Verify how it will be used for machinery]. Divergence from the EU is possible over time.

### United States

**Federal framework**

- **No premarket approval.** The OSH Act of 1970 puts a general duty on employers (Section 5(a)(1)). OSHA has no AMR-specific standard. Relevant general rules include lockout/tagout (29 CFR 1910.147) and machine guarding (29 CFR 1910.212). The powered-industrial-truck rule (29 CFR 1910.178) is written around operated trucks, so how it applies to driverless vehicles is fact-specific [Unverified]. Roughly two dozen states and territories run OSHA State Plans, which may be stricter.
- **NRTL listing.** A Nationally Recognized Testing Laboratory (NRTL) is an OSHA-recognised third-party lab. OSHA requires certain electrical equipment in workplaces to be NRTL-approved, which is why listing to standards such as UL 3100 is commercially decisive.
- **Injury reporting** (29 CFR 1904.39): employers report a fatality within 8 hours, and an in-patient hospitalisation, amputation, or loss of an eye within 24 hours.
- **Radio:** FCC 47 CFR Part 15 governs intentional and unintentional radiators. The FCC Covered List restricts authorisation of certain equipment and components, so check modules and vendors [Verify current list].

**Consensus standards**

- ANSI/A3 R15.08 Part 1 (2020) was reaffirmed as R2026 with no technical changes. Part 1 covers the robot, Part 2 covers integration, and Part 3 covers use. [automate](https://www.automate.org/store/categories/industrial-robot-standards)
- Part 3 (ANSI/A3 R15.08-3-2026) covers user responsibilities: safe use, risk assessment, and management of change over the lifecycle. The publisher's announcement of its availability is dated 29 September 2026. [automate](https://www.automate.org/store/products/ansi-a3-r15-08-3-2026-american-national-standard-for-industrial-mobile-robots-safety-requirements-part-3-use-of-imr-applications-pdf-download)[financialcontent](https://www.financialcontent.com/article/bizwire-2026-9-29-new-r1508-part-3-safety-standard-for-industrial-mobile-robot-users-now-available)
- ANSI/CAN/UL 3100 covers Automated Mobile Platforms. [automatedwarehouseonline](https://www.automatedwarehouseonline.com/mobile-robot-standards/)
- ANSI/ITSDF B56.5 covers guided industrial vehicles. A 2024 revision is reported by secondary sources [Verify edition].
- NFPA 70 and NFPA 79 cover installation and industrial-machinery wiring.

**Other layers**

- **Cybersecurity:** there is no horizontal product-cybersecurity mandate comparable to the EU CRA. Obligations arise from contracts, sector rules, state laws, and litigation exposure [Inference].
- **AI:** there is no federal AI-safety statute specific to AMRs. The NIST AI Risk Management Framework is voluntary, and state AI laws target consequential decisions such as employment. Check applicability and effective dates [Verify].
- **Privacy:** state comprehensive privacy laws and biometric laws (for example Illinois BIPA) can apply to cameras and worker monitoring.
- **Liability:** state tort law (negligence and strict product liability). Compliance with consensus standards is commonly used as evidence of due care but is not a complete defence.
- **Trade:** some sensors, compute, and encryption features may be subject to export-control classification [Verify per product].

### Canada, Mexico, and Brazil

| Jurisdiction | Workplace and machinery basis | Product approvals and notes |
| --- | --- | --- |
| Canada | Provincial and federal occupational health and safety statutes | CSA adopts the ANSI/CAN/UL 3100 standard. CSA Z434 covers industrial robots. ISED handles radio approval. Certification bodies are accredited by the Standards Council of Canada [Verify current scheme]. |
| Mexico | Federal labour authority (STPS) issues NOM occupational-safety standards | NOM product and radio certification apply by category [Unverified specifics; consult a local body] |
| Brazil | NR-12 machinery safety regulation is mandatory for workplaces | INMETRO certification applies to some product categories, and Anatel handles radio [Verify AMR applicability] |

### China

- **Standards system.** The national system separates mandatory GB standards from recommended GB/T standards. CCC certification is required only where a corresponding mandatory national standard exists. Industry, local, and association standards also exist. [Wikipedia](https://en.wikipedia.org/wiki/National_Standards_of_China)
- **AGV and AMR standards.** GB/T 30029 (AGV design general rules) and GB/T 20721 (AGV general technical conditions) are commonly cited [Unverified numbering and editions; confirm on the national standards platform]. The China Mobile Robot and Robot Equipment Industry Alliance has been advancing standards on AMR safety, fleet management system interfaces, navigation performance testing, and human-robot coexistence safety. Alliance standards are not national law. [faxiangongchang](https://faxiangongchang.com/en/reports/china-mobile-robot-agv-amr-2026)
- **Information security.** GB/T 45502-2025, general information security requirements for service robots, was issued 28 March 2025 and took effect 1 October 2025. It targets service robots, so confirm whether an industrial AMR falls in scope [Unverified]. [chinesestandard](https://www.chinesestandard.net/PDF/English.aspx/GBT45502-2025)
- **Horizontal laws:** the Cybersecurity Law (amended, with the amendments reported to take effect on 1 January 2026), the Data Security Law, and the Personal Information Protection Law (PIPL), which also governs cross-border data transfers [Verify current status]. SRRC (radio type approval) applies to radio modules.

### Japan and South Korea

| Topic | Japan | South Korea |
| --- | --- | --- |
| Workplace law | Industrial Safety and Health Act and ordinances, with a risk-assessment duty for hazardous machinery | Occupational Safety and Health Act, plus the Serious Accidents Punishment Act, which places responsibility on management for serious workplace accidents |
| Standards | JIS standards mirror ISO and IEC (for example JIS B 8433 for industrial robots) [Verify AGV-specific JIS] | KS standards mirror ISO and IEC |
| Product certification | Radio: technical conformity certification (Giteki). Certain lithium-ion batteries fall under PSE electrical-product rules [Verify scope]. | KC safety certification for electrical equipment. Radio conformity assessment [Verify AMR scope]. |
| Data protection | Act on the Protection of Personal Information (APPI) | Personal Information Protection Act |
| AI | 2025 AI promotion law (a soft, promotional framework) [Verify content] | AI Basic Act reported to take effect January 2026 [Verify enforcement decrees and grace periods] |

### Other Regions

| Region | Workplace and safety basis | Product approvals and notes |
| --- | --- | --- |
| India | Labour codes, including the Occupational Safety, Health and Working Conditions Code, reported implemented in late 2025 [Verify] | BIS quality-control orders and compulsory schemes apply by category. Their status has shifted over time, so verify. Radio: WPC equipment type approval. Data: Digital Personal Data Protection Act 2023. |
| Australia and New Zealand | Model Work Health and Safety laws (Australia, by state and territory). Health and Safety at Work Act 2015 (New Zealand). | Australian Standards mirror ISO and IEC. RCM marking covers EMC and radio. Privacy Act 1988. |
| Singapore | Workplace Safety and Health Act 2006 and regulations | IMDA registration for radio equipment, Enterprise Singapore national standards, Personal Data Protection Act 2012 |
| Philippines | RA 11058 (occupational safety and health law) and DOLE Department Order 198-18 | NTC type approval for radio, Bureau of Philippine Standards product schemes, Data Privacy Act (RA 10173) [Verify AMR-specific applicability] |
| Malaysia | Occupational Safety and Health Act 1994, with 2022 amendments | Radio and product approvals through national bodies (SIRIM, MCMC) [Verify current scheme] |
| Gulf states | National labour and safety regulations | Conformity schemes such as SABER (Saudi Arabia) and ECAS (UAE) [Verify AMR applicability] |

Entries in this table are orientation only. Most of these jurisdictions have no AMR-specific law, and the practical route is adopted ISO and IEC standards plus local radio, electrical, and data-protection approvals.

### Cross-Region Comparison

| Region | Product-safety legal basis | Primary AMR standards | Conformity and marking | Cyber and AI overlay |
| --- | --- | --- | --- | --- |
| EU | Machinery Directive, then Regulation 2023/1230 | EN ISO 3691-4, EN ISO 13849-1 | Declaration of conformity and CE mark, notified body for defined categories | CRA, RED cyber act, machinery AI route |
| UK | Supply of Machinery (Safety) Regulations 2008 | BS EN ISO 3691-4 | UKCA, or recognised CE mark [Verify] | UK data law, sector guidance |
| US | Employer duty under the OSH Act | ANSI/A3 R15.08, ANSI/CAN/UL 3100 | NRTL listing, FCC authorisation | No horizontal product mandate, state laws vary |
| China | Standardization Law, mandatory GB where applicable | GB and GB/T, plus ISO and IEC equivalents | CCC where listed, SRRC for radio | Cybersecurity Law, PIPL, service-robot security standard |
| Japan | Industrial Safety and Health Act | JIS and ISO and IEC equivalents | Giteki, PSE where applicable | APPI, AI promotion law |
| South Korea | OSH Act, product-safety acts | KS and ISO and IEC equivalents | KC mark, radio conformity | AI Basic Act, personal-information law |

### Building a Multi-Region Strategy

The working principle is a **common engineering core with regional deltas**. The core covers risk assessment, safety architecture, and evidence. The deltas cover marking, listing, radio approvals, documentation language, and data-protection controls.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 780 470" width="780" height="470" role="img" font-family="sans-serif" font-size="11">
<title>Common Core with Regional Overlays (svg_diagram)</title>
<text x="390" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="currentColor">Common Core with Regional Overlays (svg_diagram)</text>
<rect x="20" y="50" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="130" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">European Union</text>
<text x="130" y="94" text-anchor="middle" fill="currentColor">CE mark, Machinery Reg. 2023/1230</text>
<text x="130" y="114" text-anchor="middle" fill="currentColor">RED, CRA, GDPR, AI Act route</text>
<rect x="280" y="50" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">United States</text>
<text x="390" y="94" text-anchor="middle" fill="currentColor">OSHA duties, NRTL listing</text>
<text x="390" y="114" text-anchor="middle" fill="currentColor">FCC Part 15, state privacy law</text>
<rect x="540" y="50" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="650" y="72" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">United Kingdom</text>
<text x="650" y="94" text-anchor="middle" fill="currentColor">UKCA or recognised CE mark</text>
<text x="650" y="114" text-anchor="middle" fill="currentColor">Machinery Regs 2008, UK GDPR</text>
<rect x="250" y="170" width="280" height="130" rx="8" fill="none" stroke="currentColor" stroke-width="2" />
<text x="390" y="192" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Common engineering core</text>
<text x="390" y="214" text-anchor="middle" fill="currentColor">ISO 12100 risk assessment</text>
<text x="390" y="232" text-anchor="middle" fill="currentColor">ISO 13849-1 / IEC 62061 functional safety</text>
<text x="390" y="250" text-anchor="middle" fill="currentColor">ISO 3691-4 / ANSI R15.08 product safety</text>
<text x="390" y="268" text-anchor="middle" fill="currentColor">IEC 61496-3 scanners, IEC 60204-1 electrical</text>
<text x="390" y="286" text-anchor="middle" fill="currentColor">ISA/IEC 62443 security</text>
<rect x="20" y="336" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="130" y="358" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">China</text>
<text x="130" y="380" text-anchor="middle" fill="currentColor">GB and GB/T, CCC where listed</text>
<text x="130" y="400" text-anchor="middle" fill="currentColor">SRRC radio approval, PIPL</text>
<rect x="280" y="336" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="390" y="358" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">Japan</text>
<text x="390" y="380" text-anchor="middle" fill="currentColor">ISHA duties, JIS standards</text>
<text x="390" y="400" text-anchor="middle" fill="currentColor">Giteki radio, PSE, APPI</text>
<rect x="540" y="336" width="220" height="84" rx="6" fill="none" stroke="currentColor" stroke-width="1.5" />
<text x="650" y="358" text-anchor="middle" font-size="13" font-weight="bold" fill="currentColor">South Korea</text>
<text x="650" y="380" text-anchor="middle" fill="currentColor">OSH Act, Serious Accidents Act</text>
<text x="650" y="400" text-anchor="middle" fill="currentColor">KC mark, radio conformity</text>
<line x1="130" y1="134" x2="300" y2="170" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="390" y1="134" x2="390" y2="170" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="650" y1="134" x2="480" y2="170" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="130" y1="336" x2="300" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="390" y1="336" x2="390" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<line x1="650" y1="336" x2="480" y2="300" stroke="currentColor" stroke-width="1.5" stroke-dasharray="6,4" />
<text x="390" y="452" text-anchor="middle" fill="currentColor">Regional overlays add marking, listing, and registration; the technical core is largely reusable</text>
</svg>

**Design practices that reduce per-region cost**

- **Certify the safety layer once.** Use safety components that carry recognised certificates. These are safety laser scanners certified to IEC 61496-3, drives with IEC 61800-5-2 safe functions, and a safety controller with a documented Performance Level (PL, a five-level scale from a to e for the reliability of a safety function under ISO 13849-1) or Safety Integrity Level (SIL, IEC 61508 and IEC 62061).
- **Lock radio configuration by region.** Permitted channels, power levels, and DFS (dynamic frequency selection) rules differ by country, so tie the radio configuration to the country of sale.
- **Keep safety parameters under configuration control.** Field sets and speed limits are safety data, and changing them affects validation evidence in every region.
- **Maintain a software bill of materials (SBOM)** and a vulnerability-handling process. These support EU CRA obligations and are useful contract evidence elsewhere.
- **Separate personal-data handling from navigation.** Configurable retention, blurring, and on-device processing make GDPR, PIPL, and state-law compliance easier.
- **Keep ML out of credited safety functions** unless the project is prepared for the stricter EU conformity route [Inference: reflects current practice and may change as standards mature].

### Regional Compliance Register

A structured register keeps market-specific obligations traceable to a single product record:

```yaml
product: AMR-X200
core_evidence:
  risk_assessment: RA-2026-014
  safety_function_pl: d
  safety_architecture: dual-channel controller, certified scanners, STO on both drives
regions:
  EU:
    safety_basis: Directive 2006/42/EC until 2027-01-19, Regulation (EU) 2023/1230 from 2027-01-20
    conformity_route: internal production control (no self-evolving ML safety function)
    marking: CE
    parallel_regimes: [RED, EMC, CRA, Batteries Regulation, RoHS, GDPR]
    open_items: [confirm harmonised-standard citation under the Regulation, CRA reporting runbook]
  US:
    safety_basis: OSH Act duty; ANSI/A3 R15.08 Parts 1-3
    listing: NRTL to ANSI/CAN/UL 3100
    radio: FCC Part 15
    open_items: [customer site risk assessment, state privacy review]
  UK:
    safety_basis: Supply of Machinery (Safety) Regulations 2008
    marking: recognised CE or UKCA (confirm)
review_cadence: quarterly
owner: regulatory-affairs
```

### Applicability Matrix Tool

The following script encodes an illustrative registry of instruments, filters them by robot features, prints countdowns to key EU milestones, and evaluates the CRA fine ceiling. It requires Python 3.8 or later. The registry is teaching data and must be maintained against current legal texts.

```python
"""amr_reg_matrix.py - illustrative regulatory applicability matrix for AMR programs."""
from __future__ import annotations

from dataclasses import dataclass
from datetime import date

AS_OF = date(2026, 9, 30)


@dataclass(frozen=True)
class Instrument:
    market: str
    layer: str
    name: str
    needs: str | None = None  # robot feature flag that triggers this instrument


REGISTRY = [
    Instrument("EU", "safety", "Machinery Directive 2006/42/EC; Regulation (EU) 2023/1230 from 2027-01-20"),
    Instrument("EU", "standard", "EN ISO 3691-4:2023, EN ISO 13849-1"),
    Instrument("EU", "radio", "RED 2014/53/EU incl. cybersecurity delegated act", "wireless"),
    Instrument("EU", "cyber", "Cyber Resilience Act (EU) 2024/2847: reporting live, main duties 2027-12-11"),
    Instrument("EU", "ai", "Machinery Regulation AI route; delegated act due by 2028-08-02", "ml_safety"),
    Instrument("EU", "privacy", "GDPR (EU) 2016/679", "camera"),
    Instrument("US", "safety", "OSHA general duty clause; 29 CFR 1910.147, 1910.212"),
    Instrument("US", "standard", "ANSI/A3 R15.08 Parts 1-3; ANSI/CAN/UL 3100"),
    Instrument("US", "radio", "FCC 47 CFR Part 15", "wireless"),
    Instrument("US", "privacy", "State privacy and biometric laws", "camera"),
    Instrument("UK", "safety", "Supply of Machinery (Safety) Regulations 2008"),
    Instrument("UK", "radio", "Radio Equipment Regulations 2017", "wireless"),
    Instrument("UK", "privacy", "UK GDPR; Data Protection Act 2018", "camera"),
]

MILESTONES = [
    ("EU Machinery Regulation 2023/1230 applies", date(2027, 1, 20)),
    ("EU AI Act Annex III high-risk duties", date(2027, 12, 2)),
    ("EU CRA main obligations", date(2027, 12, 11)),
    ("EU machinery AI delegated act / AI Act Annex I", date(2028, 8, 2)),
]


def applicable(markets, profile):
    for market in markets:
        rows = [
            i for i in REGISTRY
            if i.market == market and (i.needs is None or profile.get(i.needs))
        ]
        yield market, rows


def cra_max_fine(turnover_eur: float) -> float:
    """Fine ceiling: higher of 15 million EUR and 2.5% of worldwide turnover."""
    return max(15_000_000, 0.025 * turnover_eur)


if __name__ == "__main__":
    profile = {"wireless": True, "camera": True, "ml_safety": False}
    print("Profile: " + " ".join(f"{k}={v}" for k, v in profile.items()))
    for market, rows in applicable(["EU", "US", "UK"], profile):
        print(f"[{market}]")
        for i in rows:
            print(f"  {i.layer:<8} {i.name}")

    print()
    print(f"Milestone countdown as of {AS_OF.isoformat()}")
    for label, d in MILESTONES:
        print(f"  {(d - AS_OF).days:>3} d  {d.isoformat()}  {label}")

    print()
    print("CRA maximum administrative fine (illustrative turnover values)")
    for t in (400_000_000, 1_000_000_000):
        print(f"  turnover {t:,} EUR -> max fine {cra_max_fine(t):,.0f} EUR")
```

**Output**



```
Profile: wireless=True camera=True ml_safety=False
[EU]
  safety   Machinery Directive 2006/42/EC; Regulation (EU) 2023/1230 from 2027-01-20
  standard EN ISO 3691-4:2023, EN ISO 13849-1
  radio    RED 2014/53/EU incl. cybersecurity delegated act
  cyber    Cyber Resilience Act (EU) 2024/2847: reporting live, main duties 2027-12-11
  privacy  GDPR (EU) 2016/679
[US]
  safety   OSHA general duty clause; 29 CFR 1910.147, 1910.212
  standard ANSI/A3 R15.08 Parts 1-3; ANSI/CAN/UL 3100
  radio    FCC 47 CFR Part 15
  privacy  State privacy and biometric laws
[UK]
  safety   Supply of Machinery (Safety) Regulations 2008
  radio    Radio Equipment Regulations 2017
  privacy  UK GDPR; Data Protection Act 2018

Milestone countdown as of 2026-09-30
  112 d  2027-01-20  EU Machinery Regulation 2023/1230 applies
  428 d  2027-12-02  EU AI Act Annex III high-risk duties
  437 d  2027-12-11  EU CRA main obligations
  672 d  2028-08-02  EU machinery AI delegated act / AI Act Annex I

CRA maximum administrative fine (illustrative turnover values)
  turnover 400,000,000 EUR -> max fine 15,000,000 EUR
  turnover 1,000,000,000 EUR -> max fine 25,000,000 EUR
```

Setting `ml_safety` to `True` adds the EU AI-route line, which shows how a single design decision (moving ML into a credited safety function) widens the regulatory footprint. The countdown shows that the Machinery Regulation is the nearest hard date, about four months away, while the AI-related machinery obligations sit further out.

### Post-Market Duties and Change Management

Regulatory obligations continue after shipment. Software updates and hardware substitutions can invalidate earlier conformity evidence.

| Change or event | Possible regulatory effect | Typical action |
| --- | --- | --- |
| Navigation or planner update that leaves the safety layer untouched | Usually no new conformity assessment, but vulnerability handling still applies | Regression test safety functions, update the SBOM, keep release notes |
| Edit to safety parameters (field sets, speed limits) | Alters validated safety performance | Re-validate detection and stopping distance, update the technical file |
| New payload, top module, or manipulator | New hazards. In the EU, the party making a substantial modification may take on manufacturer duties. | New risk assessment, check the conformity route |
| Substitute safety scanner, drive, or controller | Changes the failure-rate budget and certificates | Recompute PL or SIL, update the file |
| New wireless module or new sales country | Country-specific radio approval | Obtain approvals, apply region lock |
| ML added to a safety function | Possible notified-body route (EU) and AI-related requirements | Re-determine the conformity route before development |
| Actively exploited vulnerability or severe security incident (EU) | CRA 24-hour early warning, 72-hour notification, final report | Activate the reporting runbook |
| Workplace fatality or serious injury (US) | OSHA report within 8 hours (fatality) or 24 hours (hospitalisation, amputation, eye loss) | Employer reports, manufacturer supports investigation |

### Common Pitfalls

- **Assuming CE marking is a global passport.** Other regions have their own marks, listings, and registrations.
- **Treating a component certificate as system compliance.** A certified scanner does not certify the AMR or the installation. Integrator and user duties remain.
- **Confusing voluntary standards with law.** ISO 3691-4 and ANSI/A3 R15.08 are not statutes. Their legal effect comes from harmonisation (EU), OSHA's general duty (US), customer contracts, and court practice.
- **Working from stale dates.** The AI Act timeline moved in 2026, and the CRA reporting duty began on 11 September 2026. Keep a dated regulatory register.
- **Ignoring product classification.** Certification catalogues and CRA classes depend on exact product definition.
- **Treating cybersecurity as separate from safety.** A compromised fleet manager can defeat safeguards, and EU law now links both.
- **Overlooking worker-monitoring uses.** Fleet analytics on human productivity can trigger employment-related AI rules and works-council requirements.
- **Skipping local counsel or a local certification body** for China, Korea, India, Brazil, and Gulf markets, where scheme details change frequently.
- **Ignoring software changes as regulatory events.** Updates can change safety behaviour, security posture, or the applicable conformity route.

### Where to Verify

- EUR-Lex and the Official Journal (regulations, harmonised-standard citations)
- ENISA and the European Commission's pages (CRA reporting, AI Act guidance)
- OSHA, ANSI Webstore, and Association for Advancing Automation (A3) publications (US standards)
- UK Office for Product Safety and Standards and the Health and Safety Executive
- National standards bodies and accredited certification bodies for China, Japan, Korea, India, and other markets

**Conclusion**

Regional compliance for AMRs is best treated as a layered problem. A reusable engineering core (risk assessment, certified safety architecture, verification evidence, security process) sits underneath regional overlays for marking, listing, radio approval, data protection, and reporting. The EU has the most prescriptive and fastest-moving regime, with the Machinery Regulation applying from 20 January 2027, CRA reporting already live, and AI-related machinery duties following by 2 August 2028. The US relies on employer duty, NRTL listing, and the three-part ANSI/A3 R15.08 series. Several Asian markets combine adopted international standards with local certification. Because dates, editions, and classifications change, a maintained regional register and a defined change-management process matter as much as the initial certification.

**Related Topics**

- EU Machinery Regulation conformity assessment and notified-body procedures
- Harmonised standards, presumption of conformity, and standardisation requests
- Cyber Resilience Act vulnerability handling and coordinated disclosure
- AI Act obligations for worker-management analytics in warehouses
- OSHA workplace risk assessment and incident reporting for robotic systems
- NRTL listing, ANSI/CAN/UL 3100, and the ANSI/A3 R15.08 series
- Radio approvals and region locking for global robot fleets
- Data protection impact assessments for sensor-equipped robots
- Product liability for software updates and AI-enabled machines
- Safety of mobile manipulators across regulatory regimes
- Export controls and supply-chain due diligence for robotics components
- Ethics of workplace monitoring and human-robot interaction