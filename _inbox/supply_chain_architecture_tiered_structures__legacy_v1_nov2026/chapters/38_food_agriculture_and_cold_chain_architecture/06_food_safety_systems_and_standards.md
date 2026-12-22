## Food Safety Systems and Standards


### Learning Progression

This topic is built in layers. Each layer depends on the one before it:

1. We need **hazards and basic terms** first, because every control in a food safety system is defined against a specific hazard.
2. We need **prerequisite programs and HACCP** next, because the standards and regulations are built around these two technical mechanisms.
3. We need **laws, ISO standards and GFSI-benchmarked schemes** after that, because they define who requires what and how compliance is proven.
4. We need **tiered supplier assurance, traceability and cold chain controls** last, because they apply the earlier layers across multi-company supply chains.

### Prerequisite Concepts

**Core terms**

| Term | Definition | Concrete example |
| --- | --- | --- |
| Food safety | Preventing food from causing illness or injury to the consumer | *Listeria monocytogenes* in a ready-to-eat salad |
| Food quality | Characteristics affecting acceptability (taste, appearance, shelf life) but not necessarily health | A soggy lettuce leaf |
| Food defense | Protection against *intentional* contamination with intent to cause harm | Deliberate tampering at a processing line |
| Food fraud | Intentional deception for economic gain | Diluting olive oil with cheaper oil |
| Hazard | A biological, chemical or physical agent (or condition) that can cause an adverse health effect | Salmonella on raw chicken |
| Risk | Combination of the likelihood of a hazard causing harm and the severity of that harm | Low likelihood but high severity for botulism |
| Control measure | An action or condition that prevents, eliminates or reduces a hazard to an acceptable level | Cooking to a validated temperature |
| Supply chain tier | A level of suppliers counted outward from the focal company (see the Tier Mapping table below) | Farm → processor → brand owner → retailer |

**Logarithms (needed for pathogen reduction math):** $\log_{10}(1{,}000) = 3$ because $10^3 = 1{,}000$. Each additional "log" is a tenfold change. Reducing $1{,}000{,}000$ cells to $10$ cells is a $5$-log reduction. Microbiologists use logs because bacterial populations change by multiplication, not addition.

**Why hazards need *systems*:** Final-product testing cannot guarantee safety. A contaminated lot may be present at a concentration too low or too patchy for a sample to detect. Modern food safety is therefore *preventive*: it controls the process and verifies that the controls work, rather than trying to inspect safety into the finished product.

### Hazard Taxonomy

**Hazard classes**

| Class | Examples | Typical control |
| --- | --- | --- |
| Biological | *Salmonella*, *Listeria monocytogenes*, *E. coli* O157:H7 and other STEC, *Campylobacter*, *Clostridium botulinum*, *Bacillus cereus*, norovirus, hepatitis A, *Cyclospora* | Thermal kill step, temperature control, hygiene, sanitation, environmental monitoring |
| Chemical | Pesticide residues, mycotoxins (e.g., aflatoxin), veterinary drug residues, heavy metals, histamine in some fish, cleaning chemical residues | Supplier approval, residue testing, storage controls, chemical handling programs |
| Physical | Metal, glass, hard plastic, bone, stones | Metal detection, X-ray, sieving, glass and brittle plastic control |
| Allergen | Milk, egg, peanut, tree nuts, wheat, soy, fish, shellfish, sesame | Segregation, scheduling, cleaning validation, label control |
| Radiological | Radionuclide contamination after environmental events | Origin controls, regulatory screening |

**Risk estimation (basic form)**

$$\text{Risk score} = \text{Severity} \times \text{Likelihood}$$

**Example (illustrative scoring, scale 1 to 3 each):**

| Hazard at a process step | Severity | Likelihood | Score | Significant? |
| --- | --- | --- | --- | --- |
| Salmonella in raw poultry before cooking | 3 | 3 | 9 | Yes |
| Glass from overhead light fitting | 2 | 1 | 2 | Likely managed by prerequisite program |
| Listeria on post-cook slicing surfaces | 3 | 2 | 6 | Yes |

The scoring scale and the cut-off for "significant" are defined by each company's documented methodology. They are not set by a universal standard.

### Architecture of Food Safety Governance

Food safety requirements come from several sources that stack on one another. Law is mandatory. Private schemes are voluntary in law but often mandatory in commerce, because buyers require them.

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 430" width="760" height="430" role="img" aria-labelledby="t1 d1">
<title id="t1">Layered Food Safety Architecture (svg_diagram)</title>
<desc id="d1">Six stacked layers from law and regulation at the top to verification and evidence at the bottom.</desc>
<rect width="760" height="430" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="18" font-weight="bold" fill="#1a1a1a">Layered Food Safety Architecture (svg_diagram)</text>
<rect x="40" y="48" width="680" height="50" rx="6" fill="#dbeafe" stroke="#1e3a8a" />
<text x="56" y="68" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">1. Law and Regulation</text>
<text x="56" y="87" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">FSMA (US), Regulations 178/2002 and 852/2004 (EU), national food acts. Mandatory.</text>
<rect x="40" y="106" width="680" height="50" rx="6" fill="#e0e7ff" stroke="#3730a3" />
<text x="56" y="126" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">2. International Reference</text>
<text x="56" y="145" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Codex Alimentarius general principles of food hygiene and HACCP. Basis for trade under the WTO SPS Agreement.</text>
<rect x="40" y="164" width="680" height="50" rx="6" fill="#ede9fe" stroke="#5b21b6" />
<text x="56" y="184" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">3. Benchmarking and Private Schemes</text>
<text x="56" y="203" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">GFSI benchmarks schemes such as BRCGS, FSSC 22000, IFS, SQF and GLOBALG.A.P. Voluntary, commercially required.</text>
<rect x="40" y="222" width="680" height="50" rx="6" fill="#fce7f3" stroke="#9d174d" />
<text x="56" y="242" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">4. Company Food Safety Management System</text>
<text x="56" y="261" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Policy, responsibilities, document control, ISO 22000 structure, food safety culture.</text>
<rect x="40" y="280" width="680" height="50" rx="6" fill="#fef3c7" stroke="#92400e" />
<text x="56" y="300" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">5. Operational Controls</text>
<text x="56" y="319" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Prerequisite programs, HACCP, allergen control, sanitation, cold chain control, supplier approval.</text>
<rect x="40" y="338" width="680" height="50" rx="6" fill="#dcfce7" stroke="#166534" />
<text x="56" y="358" font-family="Arial, sans-serif" font-size="14" font-weight="bold" fill="#1a1a1a">6. Verification and Evidence</text>
<text x="56" y="377" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Monitoring records, testing, internal and third-party audits, traceability, mock recalls.</text>
<text x="380" y="415" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#1a1a1a">Requirements flow downward. Evidence flows upward.</text>
</svg>

**Key Points**

- Law sets the minimum. A company can be compliant with law and still fail a buyer's scheme requirement.
- A certificate is evidence about a system at audit time. It is not a guarantee about every lot.
- Each layer exists because the layer above cannot be checked directly by every buyer in every supply chain.

### Prerequisite Programs (PRPs)

A **prerequisite program** is a basic hygiene and operating condition that must exist *before* HACCP can work. Related names are GMP (Good Manufacturing Practice), GHP (Good Hygiene Practice), GAP (Good Agricultural Practice) and GDP (Good Distribution Practice). If a plant is dirty or the workers are untrained, no HACCP plan can compensate.

**Typical PRP elements**

| PRP | What it covers | Example |
| --- | --- | --- |
| Premises and equipment design | Hygienic zoning, drainage, airflow | Separate raw and ready-to-eat areas |
| Cleaning and sanitation | Methods, chemicals, frequency, verification | Clean-in-place with ATP swab verification |
| Pest control | Prevention, monitoring, treatment | Rodent bait stations mapped and inspected |
| Personnel hygiene | Handwashing, illness reporting, protective clothing | Exclusion of workers with vomiting or diarrhea |
| Water, air and utilities | Potable water, compressed air quality | Water tested against a drinking water specification |
| Supplier control | Approval and monitoring of inputs | Approved supplier list |
| Storage and transport | Temperature, segregation, vehicle hygiene | Reefer trailer pre-cooled and cleaned |
| Waste management | Segregation and removal | Waste bins outside production zones |
| Foreign body control | Glass, brittle plastic, knife and tool control | Broken glass procedure |
| Traceability and recall | Lot identification, retrieval | Mock recall every 6 to 12 months |
| Training | Role-based competency | Hygiene induction before work |

**Checkpoint:** Why can a company with a flawless HACCP plan still produce unsafe food? *Answer: HACCP depends on PRPs. If basic hygiene, sanitation or supplier control fails, hazards enter the process in ways the plan does not control.*

### HACCP

**HACCP** (Hazard Analysis and Critical Control Points) is a systematic, preventive method for identifying hazards and controlling them at specific points in a process. It is described in the Codex *General Principles of Food Hygiene* (CXC 1-1969, revised 2020) and is incorporated into many national laws (for example USDA FSIS meat and poultry rules, EU Regulation 852/2004 Article 5, and the FSMA preventive controls framework).

**Preliminary steps**

1. Assemble the HACCP team.
2. Describe the product.
3. Identify the intended use and consumers.
4. Construct the process flow diagram.
5. Confirm the flow diagram on site.

**Seven principles**

| # | Principle | Plain meaning |
| --- | --- | --- |
| 1 | Conduct a hazard analysis | List hazards at each step and decide which are significant |
| 2 | Determine critical control points (CCPs) | Find steps where control is essential and cannot be recovered later |
| 3 | Establish validated critical limits | Set measurable pass/fail boundaries backed by scientific evidence |
| 4 | Establish a monitoring system | Measure the limit regularly |
| 5 | Establish corrective actions | Define what happens when a limit is missed |
| 6 | Establish verification procedures | Confirm the whole system works (includes validation) |
| 7 | Establish documentation and records | Prove it |

**Three terms that are often confused**

| Term | Question answered | Example |
| --- | --- | --- |
| Validation | Is this control capable of achieving the intended result? | A lab study shows 70 °C for a defined time gives a 6-log reduction |
| Monitoring | Is the control being met right now? | A probe reading on each batch |
| Verification | Is the whole system working as designed? | Calibration checks, record review, product testing |

**CCP versus OPRP (ISO 22000 vocabulary):** A **CCP** has a measurable critical limit and immediate correction. An **OPRP** (Operational Prerequisite Program) is a control with *action criteria* rather than a critical limit, used for significant hazards that cannot be handled by a CCP. The ISO 22000 FSMS standard treats these as separate categories.

**Worked Example: Cooked, chilled chicken strips (ready-to-eat sandwich filling)**

Process flow: receive chilled raw chicken → store chilled → marinate → cook → chill → slice → pack → metal detect → store chilled → dispatch.

| Step | Hazard | Control | Critical limit (illustrative) | Monitoring | Corrective action | Verification |
| --- | --- | --- | --- | --- | --- | --- |
| Cooking (CCP 1) | Survival of *Salmonella*, *Campylobacter*, *Listeria* | Thermal process | Core ≥ 75 °C instantaneous, or a validated time-temperature equivalent | Calibrated probe on each batch, multiple pieces | Continue cooking; hold and assess the batch | Weekly probe calibration, daily record review, validation study |
| Chilling (CCP 2) | Growth of spore-formers and survivors | Time-limited cooling | 57 °C to 21 °C within 2 h, then to 5 °C within a further 4 h | Data logger on cooling chiller | Move to blast chiller, evaluate product, discard if limit exceeded | Logger calibration, trend review |
| Metal detection (CCP 3) | Metal fragments | Detector with reject mechanism | Detect Fe 2.0 mm, non-Fe 2.5 mm, stainless 3.0 mm test pieces | Test wands at start, hourly and end of run | Hold product since last good check and re-inspect | Annual detector service |

The numeric limits are illustrative teaching values. Actual critical limits must be validated for the specific product, process and applicable law. [Unverified: 70 °C for 2 minutes is often cited in UK guidance as equivalent to a 6-log *Listeria* reduction; confirm against current guidance and your validation data.] The chilling limit follows the FDA Food Code convention (135 °F to 70 °F within 2 hours, to 41 °F within 6 hours total), and requirements vary by jurisdiction.

### Pathogen Kinetics Math

**Concrete before abstract:** Suppose a cooked product starts with $1{,}000{,}000$ cells of a pathogen and the kill step leaves $10$. That is a $5$-log reduction.

**Log reduction**

$$LR = \log_{10}\left(\frac{N_0}{N}\right)$$

For $N_0 = 10^6$ and $N = 10$, $LR = 5$.

**D-value:** The time at a fixed temperature needed to reduce a population by $1$ log (90%).

$$t = D \times LR$$

**z-value:** The temperature increase needed to reduce the D-value by a factor of $10$.

$$D_T = D_{T_{ref}} \times 10^{(T_{ref} - T)/z}$$

**Worked example (hypothetical values for teaching):** Let $D_{60} = 4$ min and $z = 5$ °C. At $65$ °C:

$$D_{65} = 4 \times 10^{(60-65)/5} = 4 \times 10^{-1} = 0.4 \text{ min}$$

A $6$-log reduction at $65$ °C needs $t = 0.4 \times 6 = 2.4$ min.

**Growth during temperature abuse**

$$N_t = N_0 \times 2^{t/g}$$

where $g$ is the generation time at the holding temperature. Hypothetical: $N_0 = 10$ CFU/g and $g = 40$ min. After $4$ h ($240$ min), $N_t = 10 \times 2^{6} = 640$ CFU/g. Real growth also includes a lag phase and depends on the organism, food matrix and temperature, so this simple model only illustrates compounding.

### Regulatory Frameworks

**Codex Alimentarius and trade:** Codex Alimentarius is a joint FAO/WHO body that publishes international food standards and codes of practice. Under the WTO Sanitary and Phytosanitary (SPS) Agreement, Codex standards are a reference point in trade disputes, which is why many national laws echo Codex HACCP.

**United States**

| Instrument | Scope |
| --- | --- |
| Food Safety Modernization Act (FSMA, signed 2011) | Shifted FDA's approach from reacting to contamination toward prevention |
| Preventive Controls for Human Food (21 CFR Part 117) | Written food safety plan, hazard analysis, preventive controls (process, allergen, sanitation, supply-chain), recall plan, run by a Preventive Controls Qualified Individual (PCQI) |
| Produce Safety Rule (21 CFR Part 112) | On-farm standards for water, soil amendments, worker hygiene, equipment |
| Foreign Supplier Verification Programs (21 CFR Part 1, Subpart L) | Importers verify foreign suppliers meet US safety standards |
| Sanitary Transportation (21 CFR Part 1, Subpart O) | Vehicle and equipment hygiene, temperature control, training, records |
| Intentional Adulteration (21 CFR Part 121) | Vulnerability assessment and mitigation at actionable process steps |
| Preventive Controls for Animal Food (21 CFR Part 507) | Equivalent for animal food |
| Food Traceability Rule (FSMA Section 204) | Additional traceability records for foods on the Food Traceability List |
| USDA FSIS (e.g., 9 CFR Part 417) | HACCP for meat, poultry and egg products |

**FSMA 204 compliance timeline (web-verified):** The original compliance date was January 20, 2026. The compliance date was extended by 30 months to **July 20, 2028**, and Congress directed FDA not to enforce the rule before that date through the Continuing Appropriations Act of 2026. Some large buyers have written the requirements into supplier contracts with earlier deadlines, according to industry commentary. [Inference: the commercial timing varies by buyer.]

**European Union**

| Instrument | Scope |
| --- | --- |
| Regulation (EC) 178/2002 (General Food Law) | Safety requirements (Art. 14), traceability one step back and one step forward (Art. 18), withdrawal and recall duties (Art. 19), RASFF rapid alert system |
| Regulation (EC) 852/2004 | General hygiene for all food business operators, HACCP-based procedures (Art. 5) |
| Regulation (EC) 853/2004 | Additional hygiene rules for products of animal origin |
| Regulation (EC) 2073/2005 | Microbiological criteria (e.g., *Listeria* in ready-to-eat foods) |
| Regulation (EU) 2017/625 | Official controls |
| Regulation (EU) 1169/2011 | Food information, including 14 allergens |

**Other jurisdictions (examples):** Canada's Safe Food for Canadians Regulations (SFCR), Japan's mandatory HACCP-based hygiene management under the Food Sanitation Act amendments, China's Food Safety Law, and Australia and New Zealand's Food Standards Code. National details differ, and exporters must follow both the origin and the destination country's rules.

**Checkpoint:** A Canadian exporter fully complies with SFCR traceability. Does that satisfy FSMA 204? *Answer: No. Canadian regulators have stated that SFCR traceability is not equivalent to FSMA 204, so exporters of Food Traceability List foods to the US need to meet FSMA 204 separately.*

### Management System Standards and GFSI Schemes

**ISO 22000:2018**

- An international food safety management system (FSMS) standard that uses the ISO High Level Structure (clauses 4 to 10), so it integrates with ISO 9001 or ISO 14001.
- Uses two Plan-Do-Check-Act cycles, one for the management system and one for operations.
- Incorporates HACCP principles and PRPs, and distinguishes CCPs from OPRPs.
- An amendment adding climate change considerations was issued in 2024, in line with other ISO management system standards. [Unverified: confirm the amendment reference with ISO.]

**Related ISO documents**

| Document | Purpose |
| --- | --- |
| ISO 22002 series | Sector-specific PRP requirements (food manufacturing, catering, farming, packaging manufacturing, transport and storage, feed, and a retail/wholesale part [Unverified: publication status]) |
| ISO/TS 22003-1 | Requirements for certification bodies auditing FSMSs |
| ISO 22005 | Traceability in the feed and food chain |

**GFSI (Global Food Safety Initiative)**

- Run under the Consumer Goods Forum.
- It **benchmarks** certification schemes against a set of Benchmarking Requirements. It does not itself certify companies.
- A GFSI-recognized scheme is accepted by many buyers, which reduces repeated customer audits ("one audit, accepted everywhere").
- Benchmarking Requirements include unannounced audits at some interval. [Unverified: GFSI has required an unannounced audit at least once every three years; confirm the current requirement.]
- Scope categories separate sectors such as farming of animals (A), farming of plants (B), processing of perishable animal products (C), processing of perishable plant products (D), mixed products (E) and ambient-stable products (F), with further categories for packaging, storage and distribution and others. Always check that a supplier's certificate scope covers the product being bought.

**Major schemes compared**

| Scheme | Owner | Basis and character | Scoring or grading |
| --- | --- | --- | --- |
| BRCGS Food Safety | BRCGS | Own standard built on HACCP, quality management and culture; strong with UK/EU retail and global brands | Grades AA to D, with an unannounced option |
| FSSC 22000 | FSSC Foundation | ISO 22000 plus ISO 22002 sector PRPs plus additional requirements; common with multinational manufacturers | Certification decision, with nonconformity grading |
| IFS Food | IFS Management | Developed by European retailers, widely used in Germany, France and Italy | Percentage score with Higher and Foundation levels; "KO" requirements that fail a site if not met |
| SQF | SQFI (a division of FMI) | Sector-specific codes with strong North American retail use | Audit ratings and certificate decisions |
| GLOBALG.A.P. IFA | GLOBALG.A.P. | Farm-level assurance (Tier 3) | Pass/fail on control points |
| PrimusGFS | Azzule Systems | Produce-focused assurance | Module-based audit scoring |

Market-fit descriptions in the table are general industry observations. [Inference: individual buyers may prefer different schemes.]

**Version status (as of November 2026, from web sources)**

| Scheme | Status |
| --- | --- |
| SQF Food Safety Code | Edition 10 was published in March 2026. SQFI states Edition 10 audits are expected from January 2, 2027, pending GFSI benchmarking. Edition 9 applies until then. |
| FSSC 22000 | Version 7 was reported published in May 2026, with Version 6 audits reported permitted until April 30, 2027. [Unverified: dates come from consultancy sources; confirm with the FSSC Foundation.] |
| BRCGS Food Safety | Issue 9 (published August 2022) was reported as current, with Issue 10 not yet released as of a September 2026 consultancy source. [Unverified: confirm with BRCGS.] |
| IFS Food | Version 8 in use since 2024. |

### Certification Mechanics

**Three audit types**

| Type | Performed by | Purpose |
| --- | --- | --- |
| First-party (internal) | The company's own staff | Self-verification of the FSMS |
| Second-party | A customer or its auditor | Supplier approval and verification |
| Third-party | An independent certification body (CB) | Certification against a scheme |

**Roles**

- **Scheme owner** writes the standard and rules.
- **Accreditation body** assesses whether certification bodies are competent. BRCGS, SQF and IFS typically use ISO/IEC 17065 while FSSC 22000 uses ISO/IEC 17021 with ISO/TS 22003-1.
- **Certification body** carries out audits and issues certificates.
- **Site** is the audited business.

**Nonconformity levels (common pattern):** Critical, Major and Minor. A critical nonconformity typically blocks certification. Closure evidence usually has a time limit, with 28 days commonly cited for some schemes. [Unverified: timeframes are scheme and version dependent.]

**Pitfalls an auditor will test**

- HACCP plans that exist on paper but are not followed.
- Monitoring records filled out in advance.
- Validation missing for critical limits.
- Training records without competence checks.
- Certificate scope that excludes the product actually supplied.

### Tiered Supply Chain Assurance

**Tier convention used here:** The *focal company* is the brand owner, retailer or main manufacturer. **Tier 1** suppliers sell directly to the focal company. Tier 2 suppliers sell to Tier 1, and so on. Other organizations number tiers differently, so state the convention whenever communicating requirements.

**Tier mapping**

| Tier | Typical actors | Dominant hazards | Typical assurance |
| --- | --- | --- | --- |
| Tier 3 and beyond | Farms, fisheries, orchards, seed, feed and water suppliers | Pesticide residues, pathogens in water and soil, mycotoxins, veterinary residues | GLOBALG.A.P., PrimusGFS, Produce Safety Rule compliance |
| Tier 2 | Slaughterhouses, mills, dairies, spice processors, ingredient makers, cold stores | Pathogen survival or introduction, cross-contact, adulteration | BRCGS, FSSC 22000, IFS, SQF, HACCP |
| Tier 1 | Finished product manufacturers, co-packers | Process failures, allergen cross-contact, foreign bodies | GFSI scheme certificate, customer audits, FSMA preventive controls |
| Logistics | Cold storage, 3PL, cross-docks, refrigerated carriers | Temperature abuse, contamination, mixed-load cross-contact | Storage and distribution standards, Sanitary Transportation Rule |
| Customer tier | Retail distribution centers, stores, foodservice | Temperature abuse, handling errors | Retailer standards, local food hygiene law |

**Flow-down of requirements:** The focal company passes requirements down in specifications, supplier codes of conduct and contract terms. For example, it may require a GFSI-certified scheme, allergen declarations, notification of formula or sub-supplier changes, and rights to audit. Evidence flows up as certificates, certificates of analysis (CoA), test results, audit reports and corrective action closure.

**Visibility gap:** The focal company contracts with Tier 1 but food safety failures often begin at Tier 2 or Tier 3. Effective programs therefore require suppliers to disclose critical sub-suppliers and to apply the same approval discipline to their own suppliers.

```mermaid
flowchart TD
    A["New supplier candidate"] --> B["Risk classification"]
    B --> C{"High inherent risk?"}
    C -- Yes --> D["Require GFSI certificate in scope plus audit report review"]
    C -- No --> E["Questionnaire and declarations"]
    D --> F{"Evidence acceptable?"}
    E --> F
    F -- No --> G["Corrective plan or reject"]
    F -- Yes --> H["Approve and add to Approved Supplier List"]
    H --> I["Ongoing monitoring: CoAs, complaints, audits, testing"]
    I --> J{"Performance change?"}
    J -- Yes --> B
    J -- No --> I
```

**FSMA supply-chain program (US):** Where a hazard in a raw material is controlled by the supplier, the receiving facility must approve the supplier and conduct documented verification, such as an onsite audit, sampling and testing, or record review. For hazards with a reasonable probability of serious adverse health consequences or death, an onsite audit is the default verification unless another activity is determined appropriate and documented.

**Worked example: risk-based supplier approval (illustrative model, not a published standard)**

$$RR = IR \times (6 - CC)$$

- $IR$ (inherent risk, 1 to 5) rates the hazard associated with the ingredient.
- $CC$ (control confidence, 1 to 5) rates evidence of supplier control, where 5 is strong.
- $RR$ is the residual risk score.

| Supplier | Ingredient | IR | CC | RR | Action under a hypothetical policy |
| --- | --- | --- | --- | --- | --- |
| A | Sesame seed from a cooperative | 4 | 2 | $4 \times 4 = 16$ | High: onsite audit, lot testing |
| B | Packaging film | 1 | 4 | $1 \times 2 = 2$ | Low: annual declaration |
| C | Spice blender | 4 | 5 | $4 \times 1 = 4$ | Low-to-medium: certificate and CoA review |

Hypothetical thresholds: $RR \geq 15$ high, $6$ to $14$ medium, $\leq 5$ low.

### Traceability and Recall

**Traceability** is the ability to follow a food through specified stages of production, processing and distribution. **Trace back** moves from a product toward its sources. **Trace forward** moves from an input toward the customers who received it.

**One step back, one step forward:** Every operator must be able to identify the immediate supplier and the immediate customer of each product. This is the minimum model in EU Regulation 178/2002 Article 18.

**FSMA 204 vocabulary**

| Term | Meaning |
| --- | --- |
| Food Traceability List (FTL) | FDA list of foods for which extra records are required, e.g., leafy greens, fresh herbs, cucumbers, peppers, tomatoes, melons, tropical tree fruits, fresh-cut fruits and vegetables, sprouts, shell eggs, nut butters, certain soft cheeses, certain finfish, crustaceans, molluscan shellfish, ready-to-eat deli salads |
| Traceability Lot Code (TLC) | Identifier assigned when a food is initially packed, received first on land (seafood) or transformed |
| Critical Tracking Event (CTE) | A point where the food moves or changes: harvesting, cooling, initial packing, first land-based receiving, shipping, receiving, transformation |
| Key Data Element (KDE) | Data that must be recorded at each CTE |
| Traceability plan | Document describing record procedures and lot code assignment |
| 24-hour requirement | Records to be provided to FDA within 24 hours of request, in an electronic sortable format |

**Example record at a Shipping CTE**

| KDE | Example value |
| --- | --- |
| Traceability Lot Code | `TLC-2026-1103-A` |
| Product description | Fresh-cut romaine, 5 lb case |
| Quantity and unit | 800 cases |
| Location description of shipper | Packer DC, Site 12 |
| Location description of recipient | Regional retailer DC 4 |
| Ship date | 2026-11-03 |
| TLC source reference | Packer Site 12 location identifier |
| Reference document | Bill of lading 55821 |

**GS1 identification standards:** The **GTIN** identifies the product, the **GLN** identifies a location, and lot or batch and date data are encoded with Application Identifiers in GS1-128 or GS1 DataMatrix barcodes. **EPCIS** (Electronic Product Code Information Services, version 2.0 ratified in 2022) is a standard for capturing and sharing supply chain event data, and is commonly used to carry CTE and KDE information between trading partners.

**Mass balance:** A control used in mock recalls to confirm that the quantity of product can be reconciled.

$$\text{Mass balance} = \frac{\text{Quantity accounted for}}{\text{Quantity produced}} \times 100\%$$

Hypothetical: 10,000 kg produced; 9,200 kg shipped, 600 kg in stock, 150 kg wasted. Accounted for $= 9{,}950$ kg, so mass balance $= 99.5\%$. The acceptable range is set by scheme, buyer and company procedure.

**Trace exercise timing:** Many schemes and buyers expect a trace exercise to complete within a defined short time, with 4 hours commonly cited. [Unverified: timing depends on scheme version and customer requirements.]

**Recall classification (US FDA):** Class I (reasonable probability of serious adverse health consequences or death), Class II (temporary or medically reversible effects, or remote probability of serious consequences), Class III (not likely to cause adverse health consequences). In the EU, *withdrawal* removes product from the supply chain and *recall* retrieves it from consumers (Regulation 178/2002 Article 19).

```mermaid
flowchart LR
    A["Signal - complaint, test failure, outbreak link"] --> B["Convene recall team"]
    B --> C["Hazard evaluation and scope"]
    C --> D["Trace back to inputs and tier suppliers"]
    C --> E["Trace forward to customers and distribution"]
    D --> F["Contain - quarantine and hold"]
    E --> F
    F --> G["Notify regulators and customers"]
    G --> H["Retrieve and dispose"]
    H --> I["Effectiveness check"]
    I --> J["Root cause and corrective action"]
```

**Whole-genome sequencing (WGS):** Public health networks such as CDC PulseNet and FDA GenomeTrakr use WGS of pathogen isolates to link illnesses to a common source. It increases the importance of tier-level traceability, because linked cases can point to an ingredient several tiers upstream.

### Cold Chain Food Safety Controls

**Temperature danger zone:** The range in which pathogens grow fastest. It is commonly cited as roughly 5 °C to 60 °C, but jurisdictions differ (the FDA Food Code uses 41 °F to 135 °F; USDA consumer guidance uses 40 °F to 140 °F).

**Why refrigeration alone is not enough:** *Listeria monocytogenes* can grow slowly at refrigeration temperatures. Chilling slows growth but does not stop it, so shelf life, initial contamination and temperature history all matter for ready-to-eat foods.

**Reference temperature conventions**

| Condition | Common reference |
| --- | --- |
| Chilled food | At or below about 5 °C in many frameworks (some jurisdictions allow slightly higher limits for specific products) |
| Frozen food | At or below −18 °C in widely used conventions, including international carriage agreements |
| Hot holding | At or above about 57 °C to 63 °C depending on jurisdiction |

**Control points through the chain**

| Stage | Control | Evidence |
| --- | --- | --- |
| Harvest and slaughter | Rapid pre-cooling, hygiene | Time-to-chill records |
| Receiving | Check product core or surface temperature, vehicle condition, seals | Receiving log, rejection record |
| Storage | Zone mapping, calibrated sensors, defrost cycles, allergen and raw/RTE segregation | Continuous logger data |
| Transport | Pre-cooled reefer unit, trailer cleanliness, loading pattern, door-open time, load segregation | Trip logger, pre-trip checklist |
| Cross-dock and last mile | Minimal dwell time, no ambient staging | Dock timing records |
| Retail and foodservice | Display case temperature, cooling and reheating rules | Daily temperature checks |

**Sanitary Transportation Rule (US):** Requires shippers, loaders, carriers and receivers to take responsibility for vehicle hygiene, temperature specifications, training and records.

**Worked example: handling a temperature excursion**

*Scenario:* A trailer carries chilled raw poultry. The data logger shows 8 °C for 45 minutes during a door-open delay at a cross-dock.

1. **Contain:** Hold the load. Do not release, and do not discard yet.
2. **Collect facts:** Logger trace, product probe temperatures, product type, intended use, remaining shelf life.
3. **Evaluate against the written excursion procedure:** Compare time and temperature with the validated allowance and the product's risk. A cooked ready-to-eat product is generally treated more strictly than raw product that will be cooked.
4. **Decide disposition:** Release, release with restrictions (e.g., shorter life), or reject. A documented, qualified person makes the decision.
5. **Correct and prevent:** Retrain dock staff, add door-open alarms, change dwell time targets.

**Technology in cold chain:** IoT temperature and location sensors, cloud dashboards, and alarms provide continuous data. Their value depends on sensor calibration, placement and the response process. [Inference: continuous data does not by itself prevent excursions without a defined response workflow.]

### Allergen Management

**Priority allergens**

- **United States:** milk, egg, fish, crustacean shellfish, tree nuts, peanuts, wheat, soybeans and sesame (sesame added by the FASTER Act, effective January 1, 2023).
- **European Union:** 14 allergens, covering cereals containing gluten, crustaceans, eggs, fish, peanuts, soybeans, milk, nuts, celery, mustard, sesame, sulphur dioxide and sulphites, lupin and molluscs.

**Controls**

| Control | Purpose |
| --- | --- |
| Ingredient and specification control | Know the allergen status of every input and sub-ingredient |
| Segregation and scheduling | Run allergen-free products before allergen-containing products where practical |
| Changeover cleaning with validation | Show cleaning removes allergen residues to an acceptable level |
| Rework control | Prevent allergen-containing rework entering other products |
| Label verification | Ensure label matches formulation (a leading cause of allergen recalls, according to commonly reported recall analyses) |
| Training | Prevent mix-ups and cross-contact |

**Example:** A plant runs a chocolate bar with hazelnut, then a plain bar. The changeover requires dry clean, wet clean, allergen swab test, and release by a qualified person before the plain bar is started.

### Food Defense and Food Fraud

| Concept | Motive | Approach | Example |
| --- | --- | --- | --- |
| Food defense | Harm (sabotage, terrorism, disgruntled employee) | Vulnerability assessment, access control, **TACCP** (Threat Assessment Critical Control Points) | Restricted access to bulk liquid receiving |
| Food fraud | Economic gain | Vulnerability assessment, **VACCP** (Vulnerability Assessment Critical Control Points), supplier verification, authenticity testing | Honey adulteration, species substitution |

**Notable cases**

- The 2008 melamine adulteration of milk in China, where nitrogen-based adulteration inflated apparent protein, affected hundreds of thousands of infants.
- The 2013 European horse meat incident, where undeclared horse meat was found in beef products across a multi-country, multi-tier chain.

GFSI-benchmarked schemes expect a documented food fraud vulnerability assessment and mitigation plan. The FSMA Intentional Adulteration rule applies a similar approach to deliberate contamination at actionable process steps.

### Environmental Monitoring

An **Environmental Monitoring Program (EMP)** checks whether pathogens (especially *Listeria*) are established in the plant environment before they contaminate product.

**Zone model (common)**

| Zone | Description | Example sites |
| --- | --- | --- |
| Zone 1 | Direct food contact | Slicer blade, conveyor |
| Zone 2 | Adjacent to food contact | Equipment frames, control panels |
| Zone 3 | Elsewhere in the processing room | Floors, drains nearby |
| Zone 4 | Outside the processing area | Corridors, locker rooms |

**Approach ("seek and destroy"):** Sample more where harborage is likely, treat a positive in a higher zone with greater urgency, investigate the root cause, re-clean, and re-sample to confirm the fix. Trending positives over time is as important as responding to a single positive.

### Food Safety Culture

**Food safety culture** is the shared values, beliefs and norms that shape attitudes and behavior toward food safety across an organization. The Codex 2020 hygiene text emphasizes management commitment, and GFSI-benchmarked schemes now require a documented culture plan.

**Typical elements:** visible management commitment, clear communication, training and competence, employee feedback channels, and measurement (for example, surveys, observed behaviors, near-miss reporting).

**Example:** A line operator stops a conveyor to report a missing guard piece. Whether the operator is thanked or blamed is a direct indicator of culture.

### Performance Metrics

| Metric | Formula or definition |
| --- | --- |
| Customer complaints per million units | $\text{CPMU} = \dfrac{\text{complaints}}{\text{units sold}} \times 10^6$ |
| Corrective action closure time | Average days from nonconformity to verified closure |
| Supplier audit pass rate | Approved audits ÷ audits conducted |
| EMP positive rate | Positive swabs ÷ swabs taken, trended by zone |
| Temperature excursion rate | Excursions ÷ monitored shipments |
| Mock recall time and mass balance | Time to complete trace; reconciled percentage |

### Technology and Emerging Practice

- **Digital HACCP and records:** Replace paper logs with tablet and sensor capture to reduce transcription errors and enable trending.
- **GS1 EPCIS 2.0:** Event-level traceability data exchange between supply chain partners.
- **FDA New Era of Smarter Food Safety:** FDA's 2020 blueprint promoting tech-enabled traceability, smarter tools, and food safety culture.
- **Blockchain traceability:** Provides tamper-evident shared ledgers. [Speculation: its practical value depends on data integrity at the point of entry, since a ledger cannot verify whether the original data are accurate.]
- **AI and predictive analytics:** Used for risk-based inspection targeting and anomaly detection. [Unverified: performance claims vary by vendor and are rarely benchmarked independently.]

### Case Patterns and Lessons

| Case | What it illustrates |
| --- | --- |
| 2008–2009 US peanut products *Salmonella* outbreak (Peanut Corporation of America) | The processor had passed third-party audits before the outbreak, which is widely cited as a reminder that audits are snapshots. [Inference: this contributed to wider adoption of unannounced audits.] |
| 2011 German *E. coli* O104:H4 outbreak | Investigators traced sprouts to a farm and then to imported seeds, showing how a Tier 3 input can propagate through a distribution network |
| 2013 horse meat incident | Intermediary-heavy, multi-country chains and weak authenticity verification enable fraud |
| 2008 melamine in milk | Test methods can be defeated by adulterants designed to pass them |

### Common Pitfalls

- Treating certification as proof of safety for every lot.
- Accepting a certificate without checking that its scope covers the product and site.
- Writing critical limits without validation evidence.
- Monitoring records completed but never reviewed.
- Ignoring Tier 2 and Tier 3 suppliers because they have no direct contract.
- Running mock recalls with only one lot, or only forward tracing.
- Responding to temperature excursions without a written decision procedure.
- Using outdated scheme versions or compliance dates in supplier requirements.

### Checkpoints

1. **What is the difference between validation and verification?**

   *Validation shows a control can achieve the intended hazard reduction. Verification confirms the system is operating as designed on an ongoing basis.*
2. **A $5$-log reduction takes a population from $10^7$ cells to what number?**

   *$10^2 = 100$ cells.*
3. **Using $D_{60} = 4$ min and $z = 5$ °C (hypothetical), what is $D_{70}$?**

   *$D_{70} = 4 \times 10^{(60-70)/5} = 4 \times 10^{-2} = 0.04$ min.*
4. **Why must a buyer check certificate scope?**

   *A certificate covers only named sites, products and processes. A supplier may be certified for one product line while the purchased product is made elsewhere.*
5. **What does FSMA 204 require when a Critical Tracking Event occurs for a Food Traceability List food?**

   *Record the Key Data Elements tied to the Traceability Lot Code, keep a traceability plan, and provide records within 24 hours of an FDA request. The compliance date is July 20, 2028.*
6. **A supplier scores IR = 5 and CC = 1. What is RR in the illustrative model?**

   *$RR = 5 \times (6 - 1) = 25$, which is high under the hypothetical thresholds.*

**Conclusion**

Food safety architecture is a stack of laws, international references, benchmarked private schemes, management systems and operational controls. It depends on evidence passed up through the supply chain tiers. Strong programs combine PRPs, validated HACCP controls, risk-based supplier approval, cold chain temperature management and tested traceability, and they keep the version and date requirements of schemes and regulations up to date.

**Related Topics**

- Preventive Controls Qualified Individual (PCQI) training and food safety plan authoring
- Cold chain monitoring technologies and sensor placement
- Supplier audit program design and audit sampling
- Food Traceability List and EPCIS implementation for FSMA 204
- Allergen cleaning validation protocols
- Food fraud vulnerability assessment methods (TACCP and VACCP)
- Environmental monitoring program design for *Listeria*
- Third-party logistics and storage and distribution standards
- Crisis management and recall communication