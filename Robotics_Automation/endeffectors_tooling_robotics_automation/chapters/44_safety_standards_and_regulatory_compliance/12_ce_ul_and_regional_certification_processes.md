## CE, UL, and Regional Certification Processes


### Scope and Context

End-effectors and tooling are sold, integrated, and operated across many jurisdictions, and each market sets its own conditions for placing equipment on the market or putting it into service. Typical products affected:

- Pneumatic, electric, and hydraulic grippers
- Vacuum generators, cups, and manifolds
- Tool changers and utility couplers
- Force/torque sensors, vision and proximity sensing on the tool
- Process tools (welding torches, laser heads, dispensers, deburring spindles)
- Tool-mounted control electronics, wireless modules, and power supplies
- Complete robot cells that incorporate the above

Certification is the set of conformity assessment activities by which a manufacturer, integrator, or third party demonstrates that a product meets the legal and technical requirements of a target market. Two broad models exist:

| Model | Description | Examples |
| --- | --- | --- |
| Self-declaration (manufacturer-led) | The manufacturer assesses conformity, compiles a technical file, and declares compliance; third-party involvement is optional or limited to specific cases | CE marking (most products), UKCA, FCC supplier's declaration for some devices |
| Third-party certification (approval-led) | An accredited body tests and certifies the product, and the mark is granted or authorized by that body | UL/CSA listing, TÜV marks, notified body type examination, CCC, KC |

Another distinction matters throughout: a **legal requirement** (such as CE marking in the EU) is mandatory by law for in-scope products, whereas many marks (such as UL Listing in the US) are **market or regulatory-acceptance requirements** that arise from codes, authorities having jurisdiction (AHJ), insurers, or customer specifications rather than from a single federal statute. Requirements change over time, so confirm the current rules for each target market before relying on any clause or deadline in this reference.

**Refresher: Conformity assessment.** Conformity assessment is the process of demonstrating that specified requirements for a product, process, or system are fulfilled, using activities such as testing, inspection, and certification.

### Key Terminology

| Term | Meaning |
| --- | --- |
| Manufacturer | Person who designs or manufactures a product, or has it designed or manufactured, and markets it under their own name or trademark; carries the legal responsibility for conformity |
| Authorized representative | Entity established in the market (for example the EU) that is mandated in writing by a non-local manufacturer to carry out specific tasks |
| Importer / distributor | Economic operators with their own obligations (verification of marking, documentation, traceability) |
| Notified body | Third-party organization designated by an EU member state to perform conformity assessment tasks when required by a directive or regulation |
| NRTL | Nationally Recognized Testing Laboratory (US), recognized by OSHA to test and certify products to US consumer and workplace safety standards |
| SCC | Standards Council of Canada accredited certification body (Canada) |
| AHJ | Authority having jurisdiction: the inspector, fire marshal, or other body that approves installations |
| Technical file / technical documentation | The compiled evidence of conformity |
| Declaration of Conformity (DoC) | Formal statement by the manufacturer that the product satisfies the relevant requirements |
| Harmonized standard | A European standard whose reference is published in the Official Journal of the EU, giving a presumption of conformity with the covered requirements |
| Listed / Recognized / Certified | UL-style product categories: **Listed** (complete end-product evaluated), **Recognized** (component intended for use inside a listed product, with conditions of acceptability), **Classified** (evaluated for specific properties or hazards only) |

### The European Union: CE Marking

#### What CE Marking Is

The CE mark is the manufacturer's declaration that a product complies with all applicable EU harmonization legislation and that the relevant conformity assessment procedures have been completed. It is **not** a quality mark and not a third-party approval mark in itself, although a notified body may be involved for certain product types.

#### Principal Legislation Relevant to Tooling

| Legislation | Typical Relevance to End-Effectors and Tooling |
| --- | --- |
| Machinery Directive 2006/42/EC, replaced by Machinery Regulation (EU) 2023/1230, applicable from 20 January 2027 | Complete machines, partly completed machinery, interchangeable equipment, safety components, lifting accessories |
| Low Voltage Directive (LVD) 2014/35/EU | Electrical equipment from 50 to 1000 V AC and 75 to 1500 V DC (when not covered more specifically by the Machinery legislation for machine-integrated risks) |
| EMC Directive 2014/30/EU | Electromagnetic compatibility of electrical and electronic apparatus |
| Radio Equipment Directive (RED) 2014/53/EU | Wireless modules (Wi-Fi, Bluetooth, RFID, other radio) on tooling |
| RoHS Directive 2011/65/EU | Restriction of hazardous substances in electrical and electronic equipment |
| REACH Regulation (EC) 1907/2006 | Chemicals in articles (substances of very high concern reporting, restrictions) |
| Pressure Equipment Directive (PED) 2014/68/EU | Pressure vessels, piping, and accessories above 0.5 bar (see pressure equipment safety) |
| ATEX Directive 2014/34/EU | Equipment for potentially explosive atmospheres |
| WEEE Directive 2012/19/EU | End-of-life obligations for electrical and electronic equipment |
| Batteries Regulation (EU) 2023/1542 | Batteries in battery-powered tooling and wireless sensors |
| General Product Safety Regulation (EU) 2023/988 | Residual coverage for consumer products where no sector law applies |
| Cyber Resilience Act (EU) 2024/2847 | Cybersecurity requirements for products with digital elements; phased application with reporting obligations beginning before the full application date [Inference: check current phase-in dates] |
| AI Act (EU) 2024/1689 | Possible relevance where AI components act as safety functions in machinery; interacts with the Machinery Regulation |

Which instruments apply depends on the product's design, intended use, and degree of integration, and several usually apply simultaneously.

#### Machinery Classification for Tooling

Under the Machinery Directive and Regulation, tooling can fall into different legal categories, and each has a different compliance route:

| Category | Definition (summary) | Typical Tooling Example | Marking and Documents |
| --- | --- | --- | --- |
| Machinery (complete) | Assembly with drive system and movable parts joined for a specific application | A powered, self-contained deburring unit with its own controls | CE mark, DoC, instructions |
| Partly completed machinery | Almost machinery but cannot perform a specific application on its own | A gripper or tool changer intended for incorporation into a robot system | Declaration of Incorporation, assembly instructions, **no CE mark under the Machinery legislation** (although CE marking under other directives, such as EMC or LVD, may still be needed) |
| Interchangeable equipment | Device that changes the function of a machine after it is put into service, assembled by the operator | Exchangeable end-effector marketed separately to modify a robot's function | CE mark and DoC under the Machinery legislation |
| Safety component | Component placed on the market to fulfill a safety function whose failure endangers safety | Safety-rated tool changer lock monitor, enabling device, safety light curtain | CE mark, DoC; often involves higher conformity assessment |
| Lifting accessory | Component not attached to the machine that allows gripping the load | Vacuum lifters and magnetic lifting grippers used as lifting accessories | CE mark, DoC, specific load markings |
| Annex IV machinery | Listed higher-risk categories that require specific assessment routes | Certain safety components with fully automated monitoring, certain press-related protective devices | Third-party involvement or full quality assurance routes may apply |

The Machinery Regulation (EU) 2023/1230 retains this structure but changes several items, among them the treatment of digital instructions, cybersecurity and software-based safety functions, and a revised list of high-risk categories (Annex I Part A). It applies from 20 January 2027, so projects straddling that date need to plan for the transition.

**Important point for robot cells:** a robot, a gripper, and a process tool do not individually make a safe application. The integrator who assembles them into a functioning system is the **manufacturer of the complete machine** and must perform the overall risk assessment, apply the CE mark, and issue the DoC for the assembly, even when each component has its own declaration.

#### Conformity Assessment Procedure (Machinery)

The typical self-assessment path for non-Annex IV machinery follows these steps:

1. **Identify applicable legislation and harmonized standards.**
2. **Perform risk assessment** per EN ISO 12100 and document hazards, risk estimation, and risk reduction.
3. **Design for safety**: inherently safe design, safeguarding, and information for use.
4. **Verify and validate**: calculations, testing, and validation of safety functions (for example EN ISO 13849-1/-2).
5. **Compile the technical file** (see below).
6. **Write instructions** in the official language(s) of the country of use.
7. **Issue the EU Declaration of Conformity** (or Declaration of Incorporation for partly completed machinery).
8. **Affix the CE mark** (and any other marks required), with the identification number of a notified body only where that body was involved in production control.
9. **Retain the technical file** for the required period (ten years after the last unit is placed on the market under the Machinery Directive, to be confirmed against the Regulation's text) and make it available to authorities on request.

For Annex IV machinery, the manufacturer chooses among routes depending on whether the product conforms to harmonized standards covering all relevant requirements: internal checks with technical file deposit, EU-type examination by a notified body, or full quality assurance. Exact module requirements are in the legislation and should be consulted per product.

#### Technical File Contents

| Element | Content |
| --- | --- |
| General description | Product identification, intended use, reasonably foreseeable misuse, variants |
| Design drawings | Overall and detail drawings, circuit diagrams (electrical, pneumatic, hydraulic), control system descriptions |
| Risk assessment | Hazard list, risk estimation, risk reduction measures, residual risk, standards applied |
| Calculations and test reports | Strength, thermal, holding force, functional safety (PL or SIL), EMC, electrical safety |
| List of standards and requirements | Harmonized and other standards applied, with the clauses used and deviations justified |
| Component certificates | Certificates and declarations of purchased safety components, Ex certificates, radio test reports |
| Instructions | The full instructions for use, in the original language and translations |
| Declaration of Conformity | The signed declaration |
| Production control | Measures ensuring series products conform (internal production control, quality system) |

#### Content of an EU Declaration of Conformity

An EU DoC for machinery typically includes:

- Manufacturer name and address, and the authorized representative where applicable
- Person authorized to compile the technical file, established in the EU
- Product identification (name, type, serial or batch number)
- Statement that the DoC is issued under the sole responsibility of the manufacturer
- List of all applicable legislation (with references, for example 2006/42/EC, 2014/30/EU)
- Harmonized standards applied (with edition or amendment where relevant)
- Notified body details, where one was involved
- Place and date of issue, and the name and signature of the person empowered to sign

#### Harmonized Standards Used for Tooling (Examples)

| Standard | Subject |
| --- | --- |
| EN ISO 12100 | Risk assessment and risk reduction |
| EN ISO 10218-1 / -2 | Industrial robots and robot systems (revised editions exist, so check the harmonization status of each) |
| EN ISO 13849-1 / -2 | Safety-related parts of control systems |
| EN IEC 62061 | Functional safety of electrical control systems |
| EN 60204-1 | Electrical equipment of machines |
| EN ISO 4414 / EN ISO 4413 | Pneumatic and hydraulic fluid power safety |
| EN ISO 14120, EN ISO 13857, EN ISO 14119 | Guards, safety distances, interlocking devices |
| EN 61000-6-2 / -6-4 | EMC immunity and emission for industrial environments |
| EN 61000-6-7 | Immunity for equipment intended to perform safety-related functions |
| EN ISO 11202, EN ISO 3744 | Noise measurement methods |
| EN IEC 63000 | Technical documentation for RoHS assessment |

Whether a given standard gives a presumption of conformity depends on its listing in the Official Journal under the specific legislation, and harmonization status changes over time. Verify the current listing for each project.

#### Marking Rules

- The CE mark consists of the letters "CE" in the prescribed proportions, with a minimum height of 5 mm unless the legislation allows otherwise.
- It must be visible, legible, and indelible, affixed on the product or its data plate (or on the packaging or documents where the product's nature does not allow).
- No other marking may reduce the visibility or legibility of the CE mark or be confused with it.
- Machinery also requires the manufacturer's business name and address, designation of the machinery, series or type, serial number, and year of construction (a "year of construction" should reflect the year the manufacturing process was completed, with no pre- or post-dating).

#### Economic Operators and Market Surveillance

Manufacturers, authorized representatives, importers, and distributors each carry defined obligations. Importers must verify that the manufacturer completed conformity assessment, that the technical documentation exists, and that marking and traceability are in place. Market surveillance authorities may request documentation, test products, and require corrective actions, withdrawal, or recall. Non-conformity can lead to fines and sales bans, and the specific penalties are set nationally.

### The United Kingdom: UKCA and UKNI

After Brexit, Great Britain (England, Scotland, Wales) has its own conformity marking, UKCA, under regulations such as the Supply of Machinery (Safety) Regulations 2008, the Electrical Equipment (Safety) Regulations 2016, and the Electromagnetic Compatibility Regulations 2016.

| Aspect | Position (verify current status) |
| --- | --- |
| Marking | UKCA mark for Great Britain; CE marking continues to be accepted for many products for an extended period, with the government extending recognition of CE marking and announcing further arrangements [Inference: dates and scope have been revised several times, so confirm the current position on the government website] |
| Northern Ireland | Follows EU rules for goods under the Windsor Framework; UKNI marking may be used with a notified body, but not for products placed in the EU |
| Approved bodies | UK Approved Bodies replace EU notified bodies for UKCA; EU notified bodies are not recognized for UKCA purposes without arrangements |
| Standards | Designated standards (the UK counterpart to harmonized standards) |
| Documents | UK Declaration of Conformity, with importer and UK-based responsible person information |

Manufacturers who sell into both the EU and Great Britain often keep dual documentation, with separate DoCs listing EU and UK legislation.

### The United States

#### Regulatory Structure

The US has no single federal conformity mark equivalent to CE. Safety requirements for tooling arise from several layers:

| Layer | Source | Example |
| --- | --- | --- |
| Federal workplace law | OSHA (29 CFR 1910 and 1926) | Employer must ensure that equipment is safe and that electrical equipment used in the workplace is approved by an NRTL where required (29 CFR 1910 Subpart S, and 29 CFR 1910.7 on NRTL recognition) |
| Electrical codes | NFPA 70 (National Electrical Code), NFPA 79 (Electrical Standard for Industrial Machinery) | Installation and machine electrical requirements adopted by states and local authorities |
| State and local authorities | AHJ, building and fire codes | Field inspections, permits, acceptance |
| Consumer and trade requirements | FCC (radio and unintentional radiators), EPA, DOT where applicable | Wireless modules and electronic emissions |
| Robot-specific standards | ANSI/RIA R15.06 (adoption of ISO 10218), ANSI/RIA TR R15.306, ANSI B11 series for machine tools, ANSI/UL 1740 for robots and robotic equipment | Voluntary but widely required by customers and insurers |
| Customer and insurer specifications | Automotive OEM and industrial insurer requirements | Often demand NRTL listing and standards compliance beyond the legal minimum |

In practice, an end user or integrator typically needs NRTL certification (or a field evaluation) so that the AHJ and OSHA requirements are met for electrical equipment.

#### NRTL and the UL Marks

An NRTL is a laboratory recognized by OSHA for specific standards. UL Solutions is the best known, though other NRTLs exist (for example Intertek (ETL), CSA Group, TÜV SÜD America, and others), each recognized for a defined scope listed on OSHA's NRTL program pages.

| UL / NRTL Category | Meaning | Typical Tooling Use |
| --- | --- | --- |
| Listed (UL Listing) | Complete product evaluated to the applicable standard, with ongoing follow-up surveillance | Power supplies, controllers, complete tool systems |
| Recognized Component | Component evaluated for use inside other listed products, with conditions of acceptability | Internal relays, connectors, PCBs, wireless modules |
| Classified | Evaluated for limited properties, or to specific standards | Specific hazard or performance attributes |
| Field Evaluation / Field Labeling | On-site evaluation of equipment that lacks a listing, typically for one-off or custom installations | Custom robot cells, one-of-a-kind tooling stations |
| Certification (UL certification marks) | Broader umbrella that includes the above, and also environmental and other claims | Variable |

Marks from different NRTLs are equivalent for the purpose of OSHA acceptance when the NRTL is recognized for the relevant standard, although customers sometimes specify a particular lab by name.

#### Standards Used for Tooling and Robot Cells (Examples)

| Standard | Subject |
| --- | --- |
| UL 1740 / ANSI/RIA R15.06 | Robots and robotic equipment; robot system safety |
| UL 508A | Industrial control panels |
| UL 61010-1 | Electrical equipment for measurement, control, and laboratory use |
| UL 61800-5-1 | Adjustable speed electrical power drive systems: safety |
| UL 61800-5-2 | Functional safety of drive systems |
| UL 698A / UL 913 | Intrinsic safety related equipment for hazardous locations |
| UL 60079 series | Explosive atmospheres (adoption of IEC 60079) |
| UL 121201 / UL 1203 | Class I/II/III Division 2 equipment, and explosion-proof/dust-ignition-proof equipment |
| UL 1778 | Uninterruptible power supplies |
| UL 62368-1 | Audio/video, information, and communication technology equipment |
| UL 1642 / UL 2054 / UL 62133-2 | Lithium batteries and cells in portable equipment |
| UL 991 / UL 1998 | Safety-related solid-state controls and software (software in programmable components; check for current status) |
| NFPA 79 | Electrical standard for industrial machinery |
| FCC 47 CFR Part 15 | Intentional and unintentional radio-frequency emissions (certification or supplier's declaration depending on device type) |

The software and functional safety standards listed above have changed over time, and some are withdrawn or superseded, so confirm the current designation with the certification body.

#### UL Certification Process (Typical)

1. **Application and scoping**: submit product description, intended use, ratings, and list of applicable standards to the NRTL; the lab confirms the applicable requirements and issues a quote.
2. **Sample and documentation submission**: samples, schematics, bills of materials, critical component lists, user instructions, and marking drawings.
3. **Evaluation and testing**: construction review, component checks (use of recognized or listed components), electrical, thermal, mechanical, and abnormal-operation tests, and for functional safety, review of the safety concept and software documentation.
4. **Report and corrections**: the lab issues a test report and notes non-conformities for the manufacturer to correct.
5. **Authorization to Mark**: after successful completion, the lab issues the certification and the authorization to apply the mark.
6. **Follow-up services**: periodic factory inspections, product sampling, and surveillance to confirm continued conformity, with a Follow-Up Services procedure documenting the manufacturing control points and critical components.
7. **Change management**: product or component changes must be reported to the lab, and a re-evaluation may be needed.

Timelines vary widely, depending on complexity, test queue, and the quality of the submission, so budgeting from the outset avoids schedule shock.

**Field evaluation** applies when a finished installation (for example a unique robot cell) is not already certified. A field engineer inspects the installation against applicable standards, and applies a field label if it passes. Because it occurs at the user's site and reflects the specific installation, it is common for custom automation.

### Canada

| Item | Detail |
| --- | --- |
| Electrical code | Canadian Electrical Code (CSA C22.1); industrial machinery electrical requirements under CSA C22.2 No. 301 and related standards |
| Certification | Required for most electrical equipment by provincial authorities; performed by an SCC-accredited certification body (CSA Group, UL, Intertek, and others) |
| Marks | CSA mark, cUL / cULus (UL marks for Canada), and other accredited body marks |
| Robot standard | CAN/CSA-Z434 (adoption of ISO 10218 with Canadian deviations) |
| Hazardous locations | CSA C22.2 series, with Class/Division and Zone classifications under Section 18 of the Canadian Electrical Code |
| Language | Bilingual (English and French) labelling and documentation requirements apply in some cases, particularly for Quebec and for federally regulated consumer-related labelling |
| Field approvals | Provincial regulators or accredited bodies can field-approve equipment without a listing |

A combined mark such as **cULus** indicates evaluation against both US and Canadian requirements by the same lab, simplifying dual-market certification.

### Mexico

- NOM (Normas Oficiales Mexicanas) govern product safety; NOM-001-SEDE (electrical installations) and NOM-003-SCFI (electrical product safety) are examples, and workplace safety requirements for machinery fall under STPS regulations such as NOM-004-STPS (machinery guarding).
- A NOM certificate is typically issued by an accredited certification body (for example NYCE, ANCE) for in-scope products, with a NOM mark and Spanish-language labelling.
- Applicability depends on product category, and requirements, scope, and deadlines should be confirmed with a local certification body.

### Asia-Pacific and Other Regions

#### China

| Item | Detail |
| --- | --- |
| Mark | CCC (China Compulsory Certification) |
| Scope | Applies to products listed in the CCC catalogue; much industrial machinery and many tooling items fall outside the catalogue, but certain electrical components, cables, switches, power supplies, and low-voltage devices are in scope |
| Process | Application to a designated certification body (such as CQC), type testing in a designated lab, factory inspection, certificate issuance, and annual surveillance |
| Other requirements | Radio type approval (SRRC) for wireless modules; China RoHS labelling; GB standards (including GB 11291 for industrial robot safety, an adaptation of ISO 10218) [Inference: confirm the current GB designation and applicability] |
| Language | Chinese labelling and instructions |

#### Japan

| Item | Detail |
| --- | --- |
| Electrical Appliance and Material Safety Law | PSE mark for specified electrical products (diamond for specified products, circle for non-specified) |
| Radio | MIC certification (technical conformity, often shown as the "giteki" mark) for wireless modules |
| Industrial standards | JIS standards, including JIS B 8433 for industrial robot safety (aligned with ISO 10218) |
| Workplace | Industrial Safety and Health Act, with specific machinery requirements and risk assessment duties |

#### South Korea

| Item | Detail |
| --- | --- |
| Mark | KC (Korea Certification), covering electrical, EMC, and other product safety; K-Safety and Safety Confirmation categories apply to specific products |
| Industrial machinery | Certain machinery and safety components fall under the Occupational Safety and Health Act safety certification scheme (S mark) [Inference: scope depends on product type] |
| Radio | KC radio equipment certification (via KCC successor authority) |

#### India

| Item | Detail |
| --- | --- |
| Schemes | BIS (Bureau of Indian Standards) Compulsory Registration Scheme for listed electronics (ISI or R-number mark); Quality Control Orders for machinery and electrical equipment |
| Radio | WPC equipment type approval for wireless devices, with ETA (Equipment Type Approval) |
| Scope | Fast-changing; machinery and electrical safety QCOs have been introduced progressively, so confirm applicability for each product |

#### Australia and New Zealand

| Item | Detail |
| --- | --- |
| Mark | RCM (Regulatory Compliance Mark) covering electrical safety and EMC, plus radio compliance where relevant |
| Process | Suppliers register in the relevant electrical equipment safety databases (for example EESS in Australia for in-scope items) and keep a compliance folder; the manufacturer or importer is responsible |
| Standards | AS/NZS 3000 (wiring), AS 4024 series (safety of machinery), AS/NZS standards for electrical products |
| Work health and safety | State and federal WHS law places duties on designers, manufacturers, importers, and suppliers of plant |

#### Eurasian Economic Union

- The EAC mark applies for goods placed on the market in member states of the Eurasian Economic Union, with technical regulations such as TR CU 010/2011 (machinery safety), TR CU 004/2011 (low voltage), and TR CU 020/2011 (EMC).
- Certification or declaration by a body accredited in the Union is required, and the political and trade situation can affect availability and recognition, so verify the current position before planning market entry.

#### Brazil, Middle East, and Others

- **Brazil**: INMETRO certification for regulated electrical equipment, ANATEL approval for radio equipment, and NR-12 (workplace safety for machinery) as a key operating requirement.
- **Gulf states**: GCC conformity marking (G Mark) for many regulated products, with country-specific schemes (for example SASO in Saudi Arabia and ECAS in the UAE), and ESMA/MoIAT schemes.
- **Others**: Many countries adopt or reference IEC or ISO standards, with a local mark, import registration, or radio approval. Expect an in-country representative, local language marking, and a requirement for testing in a local or accredited laboratory.

### Cross-Cutting Certification Topics

#### Functional Safety Certification

Safety components in end-effectors (for example a safe tool-changer lock monitor, safety-rated sensors, or enabling devices) often carry third-party functional safety certificates, such as TÜV or other accredited-body certificates stating a Performance Level, Safety Integrity Level, and conditions of use. Such a certificate reduces the integrator's calculation burden but does not replace the integrator's validation of the complete safety function.

Key points to check on a functional safety certificate:

- Standard and edition used (ISO 13849-1, IEC 61508, IEC 62061)
- PL or SIL claimed, and the architecture category
- Failure data (PFH$_d$ and B10$_d$ or MTTF$_d$), diagnostic coverage, and proof-test interval
- Mission time and conditions of use (temperature, load cycle, wiring)
- Scope: which versions, firmware, and configurations are covered

For a safety function built from subsystems, the total average probability of dangerous failure per hour is approximated by summing the subsystem contributions:

$$PFH_{d,total} \approx \sum_{i=1}^{n} PFH_{d,i}$$

**Example: Subsystem Summation**

A tool-changer unlock-prevention function comprises a locked-state sensor, a safety controller input, and a valve-block output channel.

- Sensor subsystem: $PFH_d = 2.0 \times 10^{-8}$ per hour
- Logic subsystem: $PFH_d = 1.5 \times 10^{-8}$ per hour
- Output subsystem: $PFH_d = 3.0 \times 10^{-8}$ per hour

$$PFH_{d,total} \approx (2.0 + 1.5 + 3.0) \times 10^{-8} = 6.5 \times 10^{-8}\ \text{per hour}$$

**Output**

The total of $6.5 \times 10^{-8}$ per hour falls in the PL e band ($\ge 10^{-8}$ to $< 10^{-7}$) in terms of PFH$_d$ alone. Achieving PL e also requires meeting the category, diagnostic coverage, and common-cause failure requirements of ISO 13849-1, so the PFH$_d$ value is necessary but not sufficient. The numbers are illustrative.

#### Electromagnetic Compatibility and Radio

- EMC testing covers emissions and immunity, performed in an accredited lab against the generic or product-family standards for the intended environment (industrial in most tooling cases).
- Tool-mounted electronics near welding, servo drives, and high-current cables face harsh EMC environments, so test setups should represent real installation, including cable lengths and shielding.
- Wireless modules (Wi-Fi, Bluetooth, RFID, 5G, short-range radio) require radio approvals per country. Using a **pre-certified radio module** can simplify matters, but integration into the product still triggers EMC and RF exposure checks, and some regions require a new approval when the antenna or enclosure changes. Modular approvals have conditions that must be met.

#### Cybersecurity and Software

Certification regimes increasingly address digital security. Tooling with networked interfaces (EtherNet/IP, PROFINET, IO-Link, OPC UA, cloud connectivity) may need:

- Product security evaluation (for example IEC 62443-4-1 for the secure development lifecycle and IEC 62443-4-2 for component security requirements)
- Vulnerability handling and update processes
- Compliance with legislation such as the EU Cyber Resilience Act, once applicable

#### Environmental and Substance Compliance

- RoHS (EU, UK, China, and similar regimes elsewhere): restricted substances in electrical and electronic products, with a technical file demonstrating compliance (often supported by supplier declarations).
- REACH: communication and notification duties for substances of very high concern in articles.
- Conflict minerals and supply chain due diligence: customer-driven and legislative in some regions (for example US Dodd-Frank Section 1502).
- WEEE and battery rules: take-back, marking, and registration obligations in the relevant markets.
- Packaging regulations: extended producer responsibility in several countries.

#### Hazardous Location Certifications

For tooling in explosive atmospheres, ATEX and IECEx certificates (EU and international) and NRTL listings to UL 60079 or Class/Division standards (North America) apply. Certificates are specific to the certified configuration, so adding or substituting components can invalidate them.

#### Mutual Recognition and Certification Schemes

| Scheme | Purpose |
| --- | --- |
| IECEE CB Scheme | Multilateral agreement where a CB Test Certificate and report issued by one National Certification Body can be used to obtain national certificates in other member countries, reducing repeated testing |
| IECEx | International certification for equipment in explosive atmospheres |
| Mutual recognition agreements (MRAs) | Bilateral arrangements between economies for recognition of conformity assessment results, with a scope limited to specific sectors |
| Accredited test reports (ISO/IEC 17025 labs) | Lab accreditation underpins acceptance of test data across schemes |

The CB Scheme is frequently valuable for tooling electronics, since a single CB certificate can support national approvals in several markets, but national deviations (differences) still need to be addressed.

### Planning a Multi-Market Certification Program

#### Strategy

1. **Define target markets and sales timeline** early, because they drive design choices (voltage, plugs, labelling, language, components).
2. **Choose a base standards set** that covers as many markets as possible (for example IEC/EN/UL harmonized electrical safety plus ISO 12100 and ISO 13849), then add national differences.
3. **Select components with existing approvals**: UL Recognized or Listed parts, CE-conformant modules, pre-certified radios, and certified safety components. This reduces test scope and risk.
4. **Engage certification bodies early**: pre-assessment or design review before the build is frozen avoids costly redesign.
5. **Control documentation**: keep a single source of truth for schematics, bills of materials, critical components, and risk assessment, with versioning.
6. **Plan the quality system**: ISO 9001-based production control supports follow-up inspections and the manufacturer's obligation to keep series products conforming.
7. **Manage change**: assign responsibility for evaluating the certification impact of design changes, component substitutions, and supplier changes.

#### Typical Certification Roadmap

| Phase | Activities | Output |
| --- | --- | --- |
| Concept | Identify markets, applicable laws and standards, intended use, product category (for example partly completed machinery vs machinery) | Compliance plan |
| Design | Risk assessment, component selection, safety function allocation, design for testability | Design file, preliminary technical file |
| Pre-compliance | Internal or lab pre-scans (EMC, electrical safety), design reviews with the certifier | Issues list, corrective actions |
| Formal testing | Accredited lab tests, notified body or NRTL evaluation | Test reports, certificates |
| Documentation | Technical file, DoC, manual, labels, translations | Complete conformity package |
| Market entry | CE/UKCA/UL/other marking, importer and registration formalities | Product on the market |
| Surveillance | Factory follow-up, sample checks, complaint handling, change control | Maintained certification |
| End of life | Retention of documents, take-back and recycling obligations | Archive, WEEE compliance |

#### Integrator Perspective: Robot Cells

An integrator delivering a complete cell typically handles these items together:

- Cell-level risk assessment per ISO 12100 and ISO 10218-2, including the end-effector hazards
- Verification that each component's declarations (Declaration of Incorporation for the robot and gripper, certificates for safety components) match the intended use and the cell design
- Overall CE marking and DoC for the complete machine (EU), with UKCA equivalent where needed
- Electrical panel conformity (EN 60204-1 / NFPA 79 / UL 508A) and NRTL listing or field evaluation (US and Canada)
- Safety function validation (stopping times, safe distances, interlock tests) and the records
- Instructions for the whole system, including those for the end-effector, process tool, and fixtures
- Site acceptance and local authority approvals where required

### Common Pitfalls

| Pitfall | Consequence | Better Practice |
| --- | --- | --- |
| Believing the CE mark is a third-party approval | Wrong expectations, missing documentation | Understand the self-declaration model and the manufacturer's responsibility |
| Applying CE to partly completed machinery under the Machinery legislation | Incorrect conformity route | Issue a Declaration of Incorporation and assembly instructions (while still marking under other applicable directives) |
| Assuming component certificates make the assembled cell compliant | Integrator liability for the whole system | Perform the cell-level risk assessment and validate integrated safety functions |
| Using non-recognized components in a listed product | Listing delay or failure | Select Recognized or Listed components and record them in the critical component list |
| Changing a component after certification without notice | Voided certification, audit findings | Establish change control and notify the lab |
| Overlooking radio approvals for a wireless sensor | Illegal sale or import hold | Check each target country's radio rules, and use pre-certified modules wisely |
| Assuming UL marks apply in Canada automatically | Non-acceptance in Canada | Use cUL/cULus or CSA-recognized evaluation |
| Using outdated standards editions | Failure at audit or in the field | Track edition changes and harmonization/recognition status |
| Late planning of translations and labelling | Launch delays | Plan documentation languages and label content early |
| Ignoring cybersecurity and software update obligations | Gaps under new laws | Build a secure development and vulnerability handling process |
| Treating certification as one-off | Lapse during surveillance | Maintain follow-up services, records, and production control |

### Certification Workflow

```mermaid
flowchart TD
    A[Define product, intended use, and target markets] --> B[Classify product: machinery, partly completed machinery, safety component, electrical device]
    B --> C[Identify laws, standards, and certification schemes per market]
    C --> D[Risk assessment and design for compliance]
    D --> E[Select components with existing approvals]
    E --> F{Third-party involvement required?}
    F -- Yes --> G[Notified body, NRTL, or national certification body evaluation]
    F -- No --> H[Internal conformity assessment and testing]
    G --> I[Test reports and certificates]
    H --> I
    I --> J[Compile technical file, instructions, and labels]
    J --> K[Issue DoC or Declaration of Incorporation, apply marks]
    K --> L[Register or notify where required: radio, importer, local authority]
    L --> M[Production control, follow-up inspections, and change management]
    M --> N{Design, component, or law change?}
    N -- Yes --> D
    N -- No --> M
```

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 880 330" width="880" height="330" font-family="Arial, sans-serif" font-size="12">
<rect width="880" height="330" fill="#ffffff" />
<text x="440" y="22" text-anchor="middle" font-size="14" font-weight="bold" fill="#111111">Regional Certification Routes for Tooling (svg_diagram)</text>
<rect x="340" y="40" width="200" height="50" rx="8" fill="#fff4d6" stroke="#333333" />
<text x="440" y="62" text-anchor="middle" font-weight="bold" fill="#111111">Tooling product</text>
<text x="440" y="80" text-anchor="middle" fill="#111111">Risk assessment + technical file</text>
<rect x="20" y="140" width="190" height="110" rx="8" fill="#e8f0fe" stroke="#333333" />
<text x="115" y="162" text-anchor="middle" font-weight="bold" fill="#111111">European Union</text>
<text x="115" y="182" text-anchor="middle" fill="#111111">CE marking</text>
<text x="115" y="198" text-anchor="middle" fill="#111111">Machinery, LVD, EMC, RED</text>
<text x="115" y="214" text-anchor="middle" fill="#111111">DoC or Declaration</text>
<text x="115" y="230" text-anchor="middle" fill="#111111">of Incorporation</text>
<rect x="230" y="140" width="190" height="110" rx="8" fill="#e6f4ea" stroke="#333333" />
<text x="325" y="162" text-anchor="middle" font-weight="bold" fill="#111111">United Kingdom</text>
<text x="325" y="182" text-anchor="middle" fill="#111111">UKCA marking (GB)</text>
<text x="325" y="198" text-anchor="middle" fill="#111111">Approved bodies</text>
<text x="325" y="214" text-anchor="middle" fill="#111111">UK DoC, designated</text>
<text x="325" y="230" text-anchor="middle" fill="#111111">standards</text>
<rect x="440" y="140" width="190" height="110" rx="8" fill="#fde8e8" stroke="#333333" />
<text x="535" y="162" text-anchor="middle" font-weight="bold" fill="#111111">North America</text>
<text x="535" y="182" text-anchor="middle" fill="#111111">NRTL listing (UL, ETL, CSA)</text>
<text x="535" y="198" text-anchor="middle" fill="#111111">NFPA 79, UL 508A, UL 1740</text>
<text x="535" y="214" text-anchor="middle" fill="#111111">cULus for Canada,</text>
<text x="535" y="230" text-anchor="middle" fill="#111111">NOM for Mexico</text>
<rect x="650" y="140" width="210" height="110" rx="8" fill="#f3f3f3" stroke="#333333" />
<text x="755" y="162" text-anchor="middle" font-weight="bold" fill="#111111">Asia-Pacific and others</text>
<text x="755" y="182" text-anchor="middle" fill="#111111">CCC, PSE, KC, BIS, RCM</text>
<text x="755" y="198" text-anchor="middle" fill="#111111">EAC, INMETRO, G Mark</text>
<text x="755" y="214" text-anchor="middle" fill="#111111">Local labelling, radio</text>
<text x="755" y="230" text-anchor="middle" fill="#111111">approvals, registration</text>
<line x1="440" y1="90" x2="115" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<line x1="440" y1="90" x2="325" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<line x1="440" y1="90" x2="535" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<line x1="440" y1="90" x2="755" y2="140" stroke="#333333" stroke-width="2" marker-end="url(#arr4)" />
<rect x="20" y="270" width="840" height="46" rx="8" fill="#f7f7f7" stroke="#333333" />
<text x="440" y="290" text-anchor="middle" font-weight="bold" fill="#111111">Cross-cutting enablers</text>
<text x="440" y="307" text-anchor="middle" fill="#111111">IECEE CB Scheme, IECEx, ISO/IEC 17025 labs, recognized components, functional safety certificates</text>
</svg>

### Compliance Checklist

- Target markets, intended use, and product legal category (machinery, partly completed machinery, interchangeable equipment, safety component, electrical device) are defined and documented.
- Applicable laws and standards, with edition and harmonization or recognition status, are listed per market.
- A risk assessment per ISO 12100 exists, and cell-level assessment covers the end-effector and process tool.
- Safety functions have validated PL or SIL values, and third-party safety certificates are checked for scope, conditions, and validity.
- Components in the critical component list hold the required approvals (Recognized, Listed, CE-conformant, pre-certified radio).
- EMC, electrical safety, radio, and hazardous-location approvals are in place for each market where required.
- The technical file is complete, versioned, and retained for the required period.
- The correct declaration (DoC or Declaration of Incorporation) is issued, signed, and consistent with the product configuration.
- Marks and labels (CE, UKCA, NRTL, CCC, and others) are applied per rules for size, legibility, and placement, with required language versions.
- Instructions and warnings are translated into the languages of the target markets.
- Importer, authorized representative, and registration obligations are fulfilled.
- Follow-up inspections, production control, and surveillance activities are scheduled, and change control triggers reassessment.

**Key Points**

- CE marking is a manufacturer's declaration of conformity with all applicable EU legislation, whereas UL and other NRTL marks are third-party certifications that satisfy workplace and installation authorities in North America.
- Product classification (machinery, partly completed machinery, interchangeable equipment, safety component, lifting accessory) determines the conformity route, documents, and marking for tooling.
- The integrator of a robot cell becomes the manufacturer of the complete machine and carries responsibility for cell-level risk assessment, marking, and declaration.
- UL Listing, Recognition, Classification, and Field Evaluation serve different purposes, and recognized components reduce testing scope for finished products.
- Regional regimes (UKCA, cULus, NOM, CCC, PSE, KC, BIS, RCM, EAC, INMETRO, GCC) differ in marking, documentation, language, and radio approvals, so each target market needs its own plan.
- Functional safety certificates support, but do not replace, validation of the complete safety function.
- The CB Scheme, IECEx, and accredited laboratories reduce repeated testing across markets.
- Certification is ongoing: production control, surveillance, and change management maintain validity over the product life.
- Laws, standards, deadlines, and recognition status change over time (for example the Machinery Regulation from 20 January 2027), so confirm current requirements for every project.

**Conclusion**

Effective certification planning starts at concept stage: classify the product correctly, choose a standards base that serves most target markets, build with pre-approved components, and involve certification bodies before the design freezes. CE marking places the burden of proof on the manufacturer or integrator, while NRTL and other national schemes add independent verification that authorities, insurers, and customers expect. Because certifications attach to a specific configuration, disciplined documentation, production control, and change management keep them valid as products, suppliers, and laws evolve. Specific values, dates, and scope statements in this reference are indicative, and the current legal texts, standards, and certification bodies determine the actual requirements for each project.

**Related Topics**

- Machinery Regulation (EU) 2023/1230 transition planning and changes from the Machinery Directive
- Technical file and Declaration of Conformity preparation
- NRTL field evaluation and UL 1740 / ANSI/RIA R15.06 compliance for robot cells
- Functional safety certification (ISO 13849-1, IEC 62061, IEC 61508) and certificate interpretation
- Wireless and radio approvals for tool-mounted electronics
- EMC design and testing for tooling in industrial environments
- Cybersecurity compliance for connected tooling (IEC 62443, Cyber Resilience Act)
- IECEE CB Scheme and multi-market certification strategy
- RoHS, REACH, WEEE, and battery regulation compliance
- Change management and surveillance for certified products