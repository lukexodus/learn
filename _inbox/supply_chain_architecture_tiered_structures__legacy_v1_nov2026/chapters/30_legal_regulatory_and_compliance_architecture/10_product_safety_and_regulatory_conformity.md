## Product Safety and Regulatory Conformity


Product safety law sets the baseline duty that goods placed on a market must not endanger people. Regulatory conformity is the broader discipline of proving, through standards, testing, documentation, marking, and filings, that a product meets every requirement that applies to it in each market. In supply chain architecture the topic is decisive because conformity is built (or lost) across tiers: components, materials, and software come from suppliers, while legal responsibility lands on the manufacturer, importer, authorised representative, fulfilment provider, or marketplace in the destination market. This reference reflects the landscape as of **10 November 2026**. EU, UK, and US product rules have moved quickly in 2026, and some sources disagree on exact dates. Legal behavior varies by product category and jurisdiction, so verify against official texts before relying on any date or obligation. This is technical reference material, not legal advice.

---

### Core Concepts

#### Safety vs. Conformity

| Concept | Meaning | Typical evidence |
| --- | --- | --- |
| **General safety duty** | Only safe products may be placed on the market, judged against all relevant factors (design, labeling, foreseeable use, vulnerable users) | Risk analysis, incident data |
| **Specific conformity** | Compliance with product- or hazard-specific rules (electrical, toys, machinery, radio, chemicals, batteries) | Standards, test reports, certificates |
| **Presumption of conformity** | Meeting a harmonised standard (EU) is presumed to satisfy the related legal requirements | Standards references, test reports |
| **Conformity assessment** | The procedure demonstrating compliance (self-declaration or third-party involvement, depending on risk) | Declaration of conformity, notified body certificate |
| **Post-market duties** | Monitoring, complaint handling, incident reporting, corrective action, recall | Records, reports to authorities |

#### Roles in the Chain of Responsibility

- **Manufacturer**: designs or has the product made and markets it under its name or brand. Holds the primary duty for design, conformity assessment, technical documentation, marking, and corrective action.
- **Authorised representative / responsible person**: an operator established in the destination market that holds documentation and cooperates with authorities.
- **Importer**: places products from third countries on the market. Verifies the manufacturer completed assessments, checks marking and documents, and keeps documentation available.
- **Distributor**: verifies required marking, documents, and instructions are present, and does not supply products it knows or should suspect are non-compliant.
- **Fulfilment service provider**: handles warehousing, packaging, and shipping. Can carry obligations in some regimes.
- **Online marketplace**: now regulated in its own right in the EU and proposed to be in the UK.

#### Key Terms

- **CE marking** (EU): the manufacturer's declaration that a product meets applicable EU harmonisation legislation.
- **UKCA marking** (Great Britain): the equivalent for GB. CE is still accepted for many products. [Unverified: check the current product-by-product acceptance rules.]
- **Technical documentation / technical file**: design, risk assessment, test reports, bill of materials, and instructions proving conformity.
- **Declaration of conformity (DoC)**: the manufacturer's signed statement that the product complies.
- **Children's Product Certificate (CPC) / General Certificate of Conformity (GCC)** (US): importer or domestic manufacturer certificates for CPSC-regulated products.
- **Notified body**: an independent assessor designated by an EU Member State for higher-risk conformity assessment procedures.

**Key Points**

- Conformity is evidence-based. A product that is safe but cannot be documented as compliant can still be detained or delisted.
- Responsibility for the product moves with the placing-on-market event, but evidence originates upstream, so supplier data quality is a legal issue, not only a quality issue.
- 2026 is an enforcement-and-digitalisation year: the rules are not all new, but data, traceability, and marketplace gatekeeping have tightened sharply.

---

### European Union

#### General Product Safety Regulation (GPSR), Regulation (EU) 2023/988

- The GPSR took effect on 13 December 2024, and 2026 commentary describes the shift from a documentation exercise to an actively enforced regime.
- Article 16(1) bars placing a product on the EU market unless an economic operator established in the Union is responsible for it.
- Compared with the directive it replaced, the GPSR added a documented risk analysis and technical documentation for all products, a mandatory EU responsible person, detailed rules for online sales and marketplaces, accident reporting through the Safety Business Gateway, and consumer remedy rights in recalls.
- Online offers must display manufacturer details, the EU responsible person where the manufacturer is outside the EU, product identification (including an image), and safety information and warnings. Marketplaces carry their own Article 22 obligations separate from those of sellers, including registering in the Safety Gate portal.
- Authorities can order listing removal, with a two-working-day compliance window for marketplaces.

**Enforcement snapshot**

- The Commission's Safety Gate report of 5 March 2026 recorded 4,671 alerts for 2025, the highest since 2003, with 5,794 follow-up actions (up 35 percent), and more than 1,200 online marketplaces registered in the Safety Gate portal.
- A 2026 coordinated review examined almost 1,700 online listings across 35 marketplaces between May and July 2026, focusing on children's articles and gym equipment. Only 58 percent of listings displayed the manufacturer, the EU responsible person, and product identification together, and authorities issued 560 orders to marketplaces. Marketplace registration in Safety Gate rose to 91 percent from 53 percent in the first review.
- Market surveillance authorities increasingly demand the underlying risk assessments and technical files directly, so a complete-looking marketplace dashboard entry does not prove the file behind it would pass scrutiny.

#### Customs Reform and E-Commerce Product Safety

- The EU abolished its duty relief for low-value consignments on 1 July 2026 and introduced a temporary flat duty of EUR 3 per item (adopted under Council Regulation (EU) 2026/382), applying until 1 July 2028 when the EU Customs Data Hub is due to be deployed.
- **Product Identifiers (PIDs)** are mandatory for distance sale imports from 1 November 2026 (voluntary from 1 July 2026), intended to improve traceability and let customs detect and block unsafe or non-compliant goods. As of the date of this snapshot, the PID obligation is therefore already applicable.
- The policy rationale: an EU-wide analysis found more than half of e-commerce products shipped from third countries were non-compliant with EU product safety and other regulatory requirements, and the Commission estimated 5.9 billion low-value items entered the EU in 2025, with more than 90 percent originating from China.

#### Product Liability Directive (EU) 2024/2853

- The new directive repeals Directive 85/374/EEC and applies to products placed on the market or put into service after **9 December 2026**, the same date as the Member State transposition deadline. (A corrigendum was published on 7 May 2026.)
- Its definition of product expressly includes software and digital manufacturing files, and commentators describe it as covering cybersecurity-related defects and failure to supply updates.
- **Disclosure of evidence (Article 9)**: courts must be able to order disclosure of relevant evidence once a claimant shows a plausible claim, limited to what is necessary and proportionate and with trade secret protections.
- **Presumptions (Article 10)**: defectiveness and causation can be presumed in defined circumstances, including failure to disclose evidence, breach of mandatory safety requirements, and cases of technical or scientific complexity.
- Transposition is in progress. For example, Germany's Bundestag adopted its act on 8 October 2026 and the Bundesrat did not request mediation on 16 October 2026. [Unverified: confirm entry into force and status in other Member States.]
- The liability regime reaches beyond producers to other economic operators in defined cases, and the old EUR 500 damage threshold is removed. [Unverified: confirm the exact operator cascade and caps in each national transposition.]
- **Design implication**: engineering and release records (bill of materials, test and release records, vulnerability handling, decision logs) are now potential disclosure material. Supplier contracts should address recourse and information flows.

#### Cyber Resilience Act (CRA), Regulation (EU) 2024/2847

- Mandatory vulnerability and incident reporting under Article 14 applies from **11 September 2026**, more than fifteen months before the full application date of 11 December 2027.
- Manufacturers must report actively exploited vulnerabilities and severe incidents affecting product security, with a 24-hour initial notification. The duty extends to in-scope products already on the market before 11 September 2026, and the Commission's guidance (published 27 July 2026) clarifies there is no retroactive reporting of vulnerabilities whose exploitation the manufacturer already knew about before that date.
- Reporting runs through a Single Reporting Platform. Reported fine levels reach EUR 15 million or 2.5 percent of global turnover, though one source notes the formal penalty framework applies from December 2027.
- **Supply chain effect**: component and firmware suppliers, open-source dependencies, and update mechanisms become part of the manufacturer's detectability and reporting obligation, so software bills of materials and supplier vulnerability notification clauses are practical necessities.

#### Machinery Regulation (EU) 2023/1230

- Becomes mandatory on 20 January 2027, covering machinery placed on the EU market from that date, including cybersecurity-related safety requirements. It will sit alongside the CRA, which asks a different question (digital integrity of the product) from the physical safety question the Machinery Regulation asks.

#### Ecodesign and Digital Product Passports (ESPR) and the Battery Regulation

- The EU Digital Product Passport (DPP) registry went live on 20 July 2026 (a checklist-style source cites 19 July as the setup date), and every DPP must be registered before the product is placed on the market.
- The first mandatory passport is the **battery passport from 18 February 2027** under Regulation (EU) 2023/1542, covering electric vehicle batteries, light means of transport batteries, and industrial batteries above 2 kWh, accessible through a QR code and unique product identifier.
- For other products, the ESPR obligation starts only when a product-specific delegated act is adopted, with a transition period of at least 18 months. The first working plan (16 April 2025) puts iron and steel first, with a delegated act indicatively expected around late 2026. Without a delegated act covering a product, the ESPR imposes no passport obligation on it.
- The ESPR also contains a destruction ban on unsold goods for large enterprises applying from 19 July 2026.

---

### United States

#### CPSC eFiling of Certificates of Compliance

- Mandatory electronic filing of Certificate of Compliance data through CBP's ACE applies to entries filed on or after **8 July 2026**, with a later date of 8 January 2027 for Foreign Trade Zone entries. The rule was approved on 18 December 2024 and published 8 January 2025.
- It changes how certification data is submitted, not which products require certification, and it creates no new testing or certification obligations. It applies to imported finished consumer products, not to domestic manufacturers.
- Importers must transmit seven key data elements regardless of shipment size or value, including a product identifier and the applicable CPSC rules, bans, or standards. About 600 HTS codes are flagged for possible eFiling, and entries flagged for the requirement cannot be processed without certificate data or an applicable disclaimer.
- Children's products require a CPC and regulated general-use products a GCC. The finished product certifier stays legally responsible for accuracy, completeness, and availability, with certificates and related records retained for five years.
- If an exporter, seller, or platform acts as importer of record, it assumes full responsibility for CPSC compliance and eFiling.
- **Supply chain effect**: suppliers must provide complete, current test and certification data on time, and certificates that predate the 2025 rule may lack required fields and need an audit.

---

### United Kingdom

- The Product Regulation and Metrology Act 2025 is enabling legislation that gives the government powers to make secondary legislation, with online marketplaces as the first priority.
- On 31 March 2026 the Department for Business and Trade and the OPSS launched two consultations (21 proposals, closing 23 June 2026) on a new product safety framework. They would make online marketplaces a distinct regulated actor with tailored statutory duties (including verifying seller contact details), apply safety obligations to second-hand goods sold in the course of business, and permit digital product labeling.
- The consultations contemplate a UK-based responsible person for overseas sellers of higher-risk products only, unlike the EU's requirement for all products. Northern Ireland remains under the EU GPSR, which does not currently permit digital labeling.
- [Inference: UK and EU requirements will diverge in scope, so dual-market sellers will need a market-by-market requirements matrix rather than a single "Europe" file.]

---

### Regulatory Timeline Snapshot

| Date | Event | Market |
| --- | --- | --- |
| 13 Dec 2024 | GPSR applies | EU |
| 1 Jul 2026 | Low-value duty relief abolished; temporary EUR 3 duty | EU |
| 8 Jul 2026 | CPSC eFiling mandatory (standard entries) | US |
| 19/20 Jul 2026 | DPP registry live; destruction ban for unsold goods (large enterprises) | EU |
| 11 Sep 2026 | CRA vulnerability and incident reporting | EU |
| 1 Nov 2026 | Product Identifiers mandatory for distance-sale imports | EU |
| 9 Dec 2026 | New Product Liability Directive applies to newly placed products | EU |
| 8 Jan 2027 | CPSC eFiling for FTZ entries | US |
| 20 Jan 2027 | Machinery Regulation mandatory | EU |
| 18 Feb 2027 | Battery passport mandatory | EU |
| 11 Dec 2027 | CRA full application | EU |
| 1 Jul 2028 | EU Customs Data Hub deployment | EU |

---

### Chain of Responsibility

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 380" width="100%" role="img" aria-label="Chain of responsibility for product conformity (svg_diagram)">
<title>Chain of responsibility for product conformity (svg_diagram)</title>
<rect x="0" y="0" width="760" height="380" fill="#ffffff" />
<text x="380" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Chain of responsibility for product conformity (svg_diagram)</text>
<g font-family="Arial, sans-serif" font-size="12" fill="#111111" text-anchor="middle">
<rect x="20" y="60" width="110" height="50" rx="6" fill="#ecfccb" stroke="#4d7c0f" />
<text x="75" y="82">Component</text><text x="75" y="98">suppliers</text>
<rect x="160" y="60" width="110" height="50" rx="6" fill="#dbeafe" stroke="#1d4ed8" />
<text x="215" y="82">Manufacturer</text><text x="215" y="98">(brand owner)</text>
<rect x="300" y="60" width="110" height="50" rx="6" fill="#fef9c3" stroke="#a16207" />
<text x="355" y="82">EU responsible</text><text x="355" y="98">person / importer</text>
<rect x="440" y="60" width="110" height="50" rx="6" fill="#fee2e2" stroke="#b91c1c" />
<text x="495" y="82">Distributor /</text><text x="495" y="98">fulfilment provider</text>
<rect x="580" y="60" width="150" height="50" rx="6" fill="#e0f2fe" stroke="#0369a1" />
<text x="655" y="82">Online marketplace</text><text x="655" y="98">and consumer</text>
</g>
<g stroke="#444444" stroke-width="2" fill="none" marker-end="url(#arw)">
<line x1="130" y1="85" x2="158" y2="85" /><line x1="270" y1="85" x2="298" y2="85" />
<line x1="410" y1="85" x2="438" y2="85" /><line x1="550" y1="85" x2="578" y2="85" />
</g>
<g font-family="Arial, sans-serif" font-size="11" fill="#111111">
<text x="20" y="150" font-weight="bold">Primary evidence duty at each link:</text>
<text x="20" y="176">Components: material and substance declarations, component test reports, change notices</text>
<text x="20" y="198">Manufacturer: risk analysis, conformity assessment, technical file, DoC, marking, corrective action</text>
<text x="20" y="220">Responsible person / importer: verify DoC and marking, keep documents available, cooperate with authorities</text>
<text x="20" y="242">Distributor / fulfilment: check marking, instructions, traceability; stop supply of suspected non-compliant goods</text>
<text x="20" y="264">Marketplace: seller and manufacturer data, Safety Gate registration, notice handling, listing removal</text>
<text x="20" y="300" font-weight="bold">Typical failure points:</text>
<text x="20" y="322">Undocumented supplier substitutions; stale test reports; listings without responsible-person data; missing recall traceability</text>
<text x="20" y="352" font-style="italic">Conceptual illustration only. Obligations differ by product category and legal regime.</text>
</g>
</svg>

---

### Product Compliance Architecture

#### Conformity Gating Flow

```mermaid
flowchart TD
    A[Product concept and target markets] --> B[Requirements matrix<br/>laws, standards, labels, filings by market]
    B --> C[Design and risk analysis<br/>hazards, vulnerable users, foreseeable misuse]
    C --> D[Supplier qualification<br/>declarations, test reports, change control]
    D --> E[Testing at accredited labs]
    E --> F{Meets requirements?}
    F -- No --> G[Redesign or supplier corrective action]
    G --> C
    F -- Yes --> H[Technical file and declaration of conformity]
    H --> I[Marking, labeling, listing data<br/>responsible person, identifiers]
    I --> J{Market entry gate<br/>documents complete?}
    J -- No --> K[Hold shipment or listing]
    J -- Yes --> L[Import filings and release<br/>eFiling, PID, customs data]
    L --> M[Post-market monitoring<br/>complaints, incidents, vulnerabilities]
    M --> N{Hazard or non-compliance found?}
    N -- Yes --> O[Corrective action, authority report, recall]
    N -- No --> P[Periodic review and re-test on change]
    O --> P
```

#### Layered Reference Architecture

1. **Requirements layer**: a product-by-market matrix mapping each product to applicable legislation, standards, labeling, filing, and economic-operator requirements. It must be versioned because laws and standards change.
2. **Product master data layer**: SKU, bill of materials, material and substance data, software and firmware versions, variants, and suppliers, linked to certificates and test reports. Compliance status is stored per SKU and per market.
3. **Supplier compliance layer**: declarations of conformity, test reports with expiry and scope, factory and process audits, and supplier obligations to notify design, material, or process changes.
4. **Testing and evidence layer**: test plans based on risk, accredited laboratories, report acceptance criteria, and a technical file assembled and retained per product. Retention periods vary by regime. For example, certificates and related records in the US CPSC context are kept five years.
5. **Market entry gates**: system-enforced "no-ship, no-list" controls tied to ERP, warehouse, and listing systems. A SKU cannot be released to a market without a valid DoC, responsible person, labeling data, and, where applicable, certificate data for customs filings.
6. **Customs and listing data layer**: importer-of-record data, certificate fields for eFiling, EU product identifiers, responsible-person details, and listing disclosures kept consistent across channels.
7. **Post-market layer**: complaint intake, incident classification, authority notification workflows, vulnerability handling and reporting (CRA), and recall readiness with batch or serial traceability.
8. **Governance layer**: named compliance owners per product line, change-control authority, and periodic audits of the file, not only the dashboard.

#### Change Control Triggers

Re-assess conformity when any of the following changes: a material or component supplier, a manufacturing site or process, a safety-relevant design element, firmware or software affecting safety or security, packaging or labeling, or the intended or foreseeable use. A supplier substitution that is invisible to the manufacturer is a common root cause of recalls.

---

### Risk-Based Testing and Sampling

#### Risk Assessment

A common qualitative approach scores each hazard by severity and probability and prioritizes controls:

$$R = S \times P$$

where $S$ is severity of harm and $P$ is probability of occurrence, each rated on a defined scale. Design measures that eliminate or reduce the hazard come before warnings and instructions.

#### Acceptance Sampling

Sampling is a statistical tool for incoming or outgoing inspection, not proof of safety. For a sample of $n$ units with an acceptance number $c$ and a true defect rate $p$, the probability of accepting the lot is:

$$P_a = \sum_{k=0}^{c} \binom{n}{k} p^{k} (1-p)^{n-k}$$

**Example**

```python
from math import comb

n = 20

def p_accept(p, c):
    return sum(comb(n, k) * p**k * (1 - p)**(n - k) for k in range(c + 1))

print(f'{"defect_rate":>12}{"accept_c0":>12}{"accept_c1":>12}')
for p in (0.01, 0.02, 0.05, 0.10):
    print(f'{p:>12.2f}{p_accept(p, 0):>12.3f}{p_accept(p, 1):>12.3f}')
```

**Output**



```
 defect_rate   accept_c0   accept_c1
        0.01       0.818       0.983
        0.02       0.668       0.940
        0.05       0.358       0.736
        0.10       0.122       0.392
```

A zero-defect plan on 20 units still accepts a lot with a 5% defect rate about 36% of the time, and the plan accepting one defect accepts it about 74% of the time. For safety-critical hazards this is a strong reason to rely on design controls, process controls at the source, and, where feasible, full functional testing, rather than inspection sampling alone. Defect rate, sample size, and acceptance criteria must be set against the severity of harm.

---

### Evidence Readiness for Liability and Enforcement

- **Single evidence record per release**: bill of materials, risk assessment, test reports, supplier declarations, software bill of materials, vulnerability handling records, and design-decision logs, findable by SKU and version. This serves authority requests under market surveillance law, supports the disclosure of evidence under the new Product Liability Directive, and answers customs queries.
- **Retention**: define retention by the longest applicable period in any market where the product is sold. [Unverified: confirm per-regime periods, for example technical documentation retention under EU law and certificate retention under CPSC rules.]
- **Contracts**: supply agreements should require change notification, test report access, cooperation in recalls, vulnerability notification for software components, and recourse and indemnity terms aligned to the liability allocation.
- **Authority interaction**: designate a single point of contact and a procedure for producing documents quickly. Authorities in the EU can ask the responsible person for technical documentation, which means the manufacturer must be able to supply it on short notice.

---

### Common Implementation Pitfalls

- **Treating the EU responsible person as a mailbox.** The person must be able to produce technical documentation, and authorities increasingly request it.
- **Listing data drift.** Marketplace entries for manufacturer, responsible person, and identifiers fall out of sync with labels and files.
- **Stale or out-of-scope test reports.** Reports that predate a design, material, or standard change, or that cover a different variant, do not support the current product.
- **Certificates without required fields.** CPSC eFiling exposes certificates that omit applicable standards or required data elements.
- **Ignoring software and security as safety.** Under the new liability regime and the CRA, software defects, missing updates, and unreported exploited vulnerabilities become product conformity and liability issues.
- **No supplier change visibility.** Silent substitutions undermine every downstream document.
- **Treating the UK and EU as one market.** Requirements, responsible-person scope, and labeling rules are diverging.
- **Late recall preparation.** Without batch or serial traceability and customer contact data, corrective action becomes slow and broad.
- **Relying on sampling or certification as proof.** Neither replaces risk analysis, process control, and documented conformity assessment.

---

**Conclusion**

Product safety and conformity law has shifted from paper compliance toward continuous, data-driven enforcement. In the EU, the GPSR, customs reform with mandatory product identifiers, new cyber reporting, an expanded liability regime that covers software, and digital product passports all depend on traceable product data. The US now requires electronic submission of certificate data at entry, and the UK is preparing to regulate online marketplaces directly. For tiered supply chains the durable response is an evidence-centered architecture: a market-by-product requirements matrix, supplier change control, accredited testing, system-enforced market entry gates, consistent customs and listing data, and post-market processes that can detect, report, and act on problems quickly.

**Related Topics**

- EU New Legislative Framework, CE marking, and conformity assessment modules
- Technical documentation and declaration of conformity preparation
- GPSR responsible person roles and online listing requirements
- Safety Gate, Safety Business Gateway, and accident reporting
- Product Liability Directive evidence disclosure and presumptions
- Cyber Resilience Act vulnerability handling and software bills of materials
- Digital Product Passport data models and battery passport requirements
- CPSIA children's product testing and CPSC eFiling operations
- UK product safety reform, UKCA marking, and OPSS enforcement
- Supplier change control, material declarations, and substance restrictions
- Recall readiness, batch traceability, and corrective action procedures
- E-commerce customs data, product identifiers, and market surveillance cooperation