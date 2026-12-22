## CE Marking and the Machinery Directive


### Overview

CE marking is the manufacturer's declaration that a product meets all EU legislation that applies to it. For machinery, the central legislation has been the **Machinery Directive 2006/42/EC**. It is being replaced by the **Machinery Regulation (EU) 2023/1230**. Anyone who builds, integrates, modifies, or imports PLC-controlled machinery for the EU market has to know both instruments.

For machinery, CE marking is normally a self-declaration. The manufacturer performs a risk assessment, designs the machine to satisfy the Essential Health and Safety Requirements (EHSRs), compiles technical documentation, issues a Declaration of Conformity, and affixes the mark. Third-party involvement is mandatory only for certain high-risk categories.

PLC engineers are directly affected because the control system implements many of the safety functions the EHSRs demand: stopping, emergency stop, operating modes, restart behaviour, and fault tolerance. The Regulation adds requirements for protection against corruption of safety-related software and for software-intensive and AI-enabled safety functions.

**Key Points**

- CE marking is not a quality mark and not (for most machinery) a third-party certificate. It is a manufacturer's declaration backed by technical documentation.
- At the time of writing (November 2026), the Directive still applies, and the Regulation applies from 20 January 2027.
- Harmonised standards (EN ISO 12100, EN ISO 13849-1, EN 60204-1 and others) are voluntary, but applying them gives a presumption of conformity.
- Several EU laws can apply to the same machine (for example EMC, radio equipment, pressure equipment, explosive atmospheres), and the CE marking covers all of them.
- Integrating machines or modules into a line makes the integrator the manufacturer of the complete assembly.

### Legal Timeline and Status

Until 19 January 2027 inclusive, Directive 2006/42/EC continues to apply. From 20 January 2027 the Regulation applies and the Directive is repealed under Article 50 of the Regulation. The changeover takes place on that cut-off date without a transition period. The Regulation was adopted on 14 June 2023, published in the Official Journal on 29 June 2023, entered into force on 19 July 2023, and its notified body provisions applied from 14 January 2024. [Machinery Regulation (EU) 2023/1230 +2](https://cecheck-com.pages.dev/machinery-regulation/)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 240" role="img" aria-label="Machinery legislation timeline (svg_diagram)">
<title>Machinery Legislation Timeline (svg_diagram)</title>
<rect x="0" y="0" width="760" height="240" fill="#ffffff" />
<text x="20" y="26" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">Machinery Legislation Timeline (svg_diagram)</text>
<rect x="40" y="110" width="440" height="22" fill="#cfe3ff" stroke="#333333" />
<text x="260" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Directive 2006/42/EC applies</text>
<rect x="480" y="110" width="240" height="22" fill="#d9f0d3" stroke="#333333" />
<text x="600" y="126" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Regulation (EU) 2023/1230 applies</text>
<line x1="480" y1="90" x2="480" y2="150" stroke="#b00020" stroke-width="2" />
<text x="480" y="82" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#b00020">20 Jan 2027</text>
<text x="480" y="168" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Directive repealed</text>
<line x1="95" y1="100" x2="95" y2="142" stroke="#333333" stroke-width="1.5" />
<text x="95" y="92" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">29 Jun 2023</text>
<text x="95" y="158" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">OJ publication</text>
<line x1="150" y1="100" x2="150" y2="142" stroke="#333333" stroke-width="1.5" />
<text x="165" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">19 Jul 2023: entry into force</text>
<line x1="235" y1="100" x2="235" y2="142" stroke="#333333" stroke-width="1.5" />
<text x="270" y="216" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">14 Jan 2024: notified body provisions apply</text>
<line x1="400" y1="100" x2="400" y2="142" stroke="#1b5e20" stroke-width="2" stroke-dasharray="5,3" />
<text x="400" y="188" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#1b5e20">Nov 2026 (time of writing)</text>
</svg>

**Placing on the market and transition**

- Machinery placed on the EU market before 20 January 2027 must comply with the Directive, and manufacturers may additionally state conformity with the Regulation on the Declaration of Conformity where applicable. [europa](https://single-market-economy.ec.europa.eu/sectors/mechanical-engineering/machinery_da)
- Products lawfully placed on the market under the Directive before 20 January 2027 are not retroactively subject to the Regulation. [pages](https://cecheck-com.pages.dev/machinery-regulation/)
- A complex project that will not be placed on the market until after 20 January 2027 should already apply the Regulation. [ibf-solutions](https://assets.ibf-solutions.com/en/seminars-and-news/news/new-machinery-regulation)
- "Placing on the market" refers to the first making available of each individual unit, not the machine model. The date of delivery or transfer, rather than the date of design or assembly, usually decides which law applies [verify against the Commission's guidance for borderline cases].

**Harmonised standards status**

- More than 800 harmonised standards are currently listed in the Official Journal under the Directive. [ibf-solutions](https://ibf-solutions.com/en/seminars-and-news/news/new-machinery-regulation-status-of-harmonised-standards)
- One legal-news summary reports that the Commission adopted an implementing decision on 4 September 2026 introducing over 80 new and revised harmonised standards and repealing Decision (EU) 2023/1586 with effect from 20 January 2027. [lovguiden](https://lovguiden.dk/en/det-offentlige/eur-lex-eu-tidende/2026-09-07-eu-opdaterer-harmoniserede-maskinstandarder-og-ophaever-tidligere-afgoerelse)
- The Commission's machinery page lists amendments to Decision 2023/1586 up to 4 September 2026 and notes that a new decision listing standards under the Regulation is being prepared, expected to include most currently cited standards. [europa](https://single-market-economy.ec.europa.eu/single-market/goods/european-standards/harmonised-standards/machinery-md_en)
- Standardisation request M/605 supports the Regulation, with 32 standards developed under that mandate. [iteh](https://standards.iteh.ai/catalog/mandate/clc/45078796-7384-470b-8601-9a7f9f7b6ae4/m-605)

The precise list of cited standards, with their dates of presumption, changes by implementing decision. Always check the current Official Journal entries before relying on a standard for a presumption of conformity.

### Core Concepts and Terminology

| Term | Meaning |
| --- | --- |
| Machinery | An assembly fitted with, or intended for, a drive system other than directly applied human or animal effort, made of linked parts or components of which at least one moves, joined for a specific application. Also includes assemblies of machines arranged and controlled to function as an integral whole |
| Partly completed machinery | An assembly that is almost machinery but cannot perform a specific application on its own (for example a drive system). It is intended to be incorporated into other machinery |
| Safety component | A component placed on the market separately to fulfil a safety function, whose failure endangers persons (for example a light curtain or a safety logic unit) |
| Interchangeable equipment | Equipment that changes the function of a machine after it is put into service, placed on the market by the manufacturer for that purpose |
| EHSRs | Essential Health and Safety Requirements: the mandatory safety objectives. The Directive lists them in Annex I, and the Regulation lists them in Annex III |
| Harmonised standard | A European standard developed for a Commission request and cited in the Official Journal |
| Presumption of conformity | If a machine meets a cited harmonised standard (covering the relevant EHSRs), it is presumed to meet those EHSRs |
| Notified body | A third-party conformity assessment body designated by a Member State |
| Technical file | The technical documentation proving conformity, which the manufacturer retains |
| Declaration of Conformity (DoC) | The manufacturer's formal statement that the machine meets the applicable legislation |
| Declaration of Incorporation (DoI) | The manufacturer's statement accompanying partly completed machinery |

The Regulation makes clear that using harmonised standards is voluntary, but doing so offers the most defensible basis for demonstrating conformity. Following cited harmonised standards or published common specifications gives a presumption of conformity with the corresponding essential requirements. [intertek](https://www.intertek.com/blog/2026/02-09-eu-machinery-regulation-conformity/)[europa](https://eur-lex.europa.eu/EN/legal-content/summary/machinery-safety-requirements.html)

### Scope: What the Directive Covers

The Directive covers:

- Machinery
- Interchangeable equipment
- Safety components
- Lifting accessories
- Chains, ropes, and webbing for lifting
- Removable mechanical transmission devices
- Partly completed machinery

The Directive's exclusions include (among others) safety components intended as spare parts, specialised fairground equipment, nuclear applications, weapons, agricultural and forestry tractors, seagoing vessels, vehicles, and lifts permanently serving buildings. It also excludes certain electrical products covered by other legislation, such as household appliances, audio and video equipment, IT equipment, ordinary office machinery, low-voltage switchgear and controlgear, and electric motors.

**Boundaries that matter to PLC engineers**

- A PLC, power supply, or standard I/O module sold on its own is typically assessed under the Low Voltage Directive (2014/35/EU) and the EMC Directive (2014/30/EU), not as machinery. A wireless module may also fall under the Radio Equipment Directive (2014/53/EU).
- An empty control panel is generally not machinery. A control panel that implements safety functions and is placed on the market on its own as a safety component can fall within the Directive.
- A safety PLC, safety relay, light curtain, or safety interlock switch is a safety component. The Directive lists categories of higher-risk safety components (including logic units that ensure safety functions) for which stricter conformity assessment applies.
- A drive system or robot arm sold to an integrator is typically partly completed machinery.
- Electrical hazards of machinery are addressed by EHSR 1.5.1 of the Directive. EN 60204-1 is the principal harmonised standard for them, and the EMC Directive applies in addition [verify the boundary with the Commission's Guide to Application in borderline cases].

### Directive and Regulation Compared

| Topic | Directive 2006/42/EC | Regulation (EU) 2023/1230 |
| --- | --- | --- |
| Legal form | Directive, transposed into national law | Regulation, directly applicable in all Member States |
| EHSR location | Annex I | Annex III |
| High-risk list | Annex IV | Annex I, replacing Annex IV of the Directive |
| New technologies | Not addressed explicitly | Includes rules on new technologies such as artificial intelligence |
| Cybersecurity and lifecycle | Not addressed explicitly | Adds requirements for cybersecurity, AI, and lifecycle management |
| Digital documents | Paper-oriented | Allows digital assembly instructions and a digital Declaration of Incorporation for partly completed machinery |
| Substantial modification | Handled through guidance | Addressed in the legal text, with a new assessment where a machine is substantially modified [verify article wording] |
| Economic operators | Manufacturer and authorised representative | Detailed obligations for manufacturers, authorised representatives, importers, and distributors |
| Declaration name | EC Declaration of Conformity | EU Declaration of Conformity [Unione EuropeaMacchinariEU: New EN standards for machinery +4](https://www.productcomplianceinstitute.com/it/2025/08/17/eu-new-en-standards-for-machinery/) |

The Regulation also extends the concept of related products and adds specific content on safety functions with self-evolving behaviour using machine learning. The Annex references, article numbers, and exact wording should be verified against the published text.

### The Structure of the Essential Health and Safety Requirements

The Directive's Annex I (and the corresponding Annex III of the Regulation) is organised as follows:

| Part | Topic |
| --- | --- |
| General principles | Risk assessment is mandatory and iterative; safety is integrated into design |
| 1.1 | General remarks: materials, lighting, handling, ergonomics, operating positions |
| 1.2 | Control systems: safety and reliability, control devices, starting, stopping, emergency stop, operating modes, power failure |
| 1.3 | Protection against mechanical hazards |
| 1.4 | Characteristics of guards and protective devices |
| 1.5 | Other hazards: electricity supply, static electricity, energy sources, temperature, fire, explosion, noise, vibration, radiation, emissions, entrapment, slipping and falling, lightning |
| 1.6 | Maintenance: access, isolation of energy sources, operator intervention |
| 1.7 | Information: markings, warnings, residual risks, instructions |
| 2 to 6 | Supplementary requirements for specific machine types (foodstuffs, hand-held machines, mobile machinery, lifting, underground work, lifting persons) |

**Control system requirements most relevant to PLCs**

| Requirement | What the control system must achieve |
| --- | --- |
| 1.2.1 Safety and reliability | Withstand intended stresses and external influences. A fault in hardware or software, or an error in control logic, must not lead to a hazardous situation. Reasonably foreseeable human error must not create hazards. No unexpected start-up, no uncontrolled parameter changes, and no prevention of a stop command already given |
| 1.2.2 Control devices | Clearly visible, identifiable, appropriately marked; positioned for safe operation; designed so that movement corresponds to the effect |
| 1.2.3 Starting | Starting only by deliberate action on a control device; restarting after a stop must also be deliberate where it could create danger |
| 1.2.4 Stopping | Normal stop, operational stop, emergency stop, and the requirement to stop coordinated machinery in an assembly |
| 1.2.5 Operating modes | The selected mode overrides other control functions except emergency stop. Modes must be selectable in a way that prevents unauthorised change, and special modes need extra measures |
| 1.2.6 Power supply failure | Interruption, restoration, or fluctuation of supply must not lead to a hazard |

The Regulation adds requirements on protection against corruption, in which connection to another device (including remotely) must not cause hazards, and safety-related software and data must be protected from unintentional or intentional corruption. Clause numbering and exact wording should be confirmed in the published text.

### Conformity Assessment Routes

Under the Directive, the route depends on whether the machine is on the higher-risk list (Annex IV) and on whether harmonised standards were applied.

| Machine category | Route |
| --- | --- |
| Not in Annex IV | Internal production control (Annex VIII). The manufacturer performs the assessment and compiles the technical file |
| In Annex IV, built to harmonised standards covering all relevant EHSRs | Manufacturer may choose internal control (Annex VIII), EC type-examination by a notified body (Annex IX), or full quality assurance approved by a notified body (Annex X) |
| In Annex IV, not built (or only partly built) to harmonised standards | EC type-examination (Annex IX) or full quality assurance (Annex X) |

Under the Regulation, the Annex I list of high-risk categories drives the route. Annex I lists categories for which third-party conformity assessment is mandatory if harmonised standards are not applied in full. Some categories require a notified body regardless of standards; the list and procedures in the Regulation should be checked for the exact categories. [pages](https://cecheck-com.pages.dev/machinery-regulation/)

```mermaid
flowchart TD
    A["Is the product machinery or a related product?"] --> B{"Excluded or covered by other law only?"}
    B -- "Yes" --> C["Apply the other applicable legislation"]
    B -- "No" --> D{"Machinery or partly completed machinery?"}
    D -- "Partly completed" --> E["Technical documentation, assembly instructions, Declaration of Incorporation"]
    D -- "Machinery" --> F{"On the high-risk list?"}
    F -- "No" --> G["Internal control: risk assessment, technical file, Declaration of Conformity, CE marking"]
    F -- "Yes" --> H{"Harmonised standards applied in full?"}
    H -- "Yes" --> I["Internal control allowed, or notified body route by choice"]
    H -- "No" --> J["Notified body: type examination or full quality assurance"]
    J --> K["Declaration of Conformity and CE marking with notified body number"]
    I --> K
    G --> L["Retain technical documentation"]
    K --> L
```

### CE Marking Process Step by Step

1. **Identify applicable legislation.** Check the Machinery Directive or Regulation and any other EU acts that apply (Low Voltage, EMC, Radio Equipment, ATEX, Pressure Equipment, RoHS, and others).
2. **Define the limits of the machinery.** Determine intended use, reasonably foreseeable misuse, life-cycle phases, space, time, and user limits.
3. **Carry out risk assessment and risk reduction.** Follow EN ISO 12100: identify hazards, estimate and evaluate risks, then reduce them using the three-step method (inherently safe design, safeguarding and complementary measures, information for use).
4. **Design and verify.** Apply harmonised standards or equivalent solutions to meet each relevant EHSR. Validate safety functions.
5. **Choose the conformity assessment route** (see the table above).
6. **Compile the technical documentation.**
7. **Prepare instructions and markings.**
8. **Draw up the Declaration of Conformity.**
9. **Affix the CE marking.**
10. **Maintain the documentation and monitor the product** after it is placed on the market, including handling nonconformities and complaints.

### Risk Assessment and Risk Reduction (EN ISO 12100)

The risk assessment is the foundation of the technical file. The iterative process:

```mermaid
flowchart TD
    A["Determine limits of the machinery"] --> B["Identify hazards and hazardous situations"]
    B --> C["Estimate risk: severity and probability"]
    C --> D["Evaluate risk"]
    D --> E{"Risk adequately reduced?"}
    E -- "No" --> F["Step 1: inherently safe design"]
    F --> G["Step 2: safeguarding and complementary protective measures"]
    G --> H["Step 3: information for use"]
    H --> B
    E -- "Yes" --> I["Document the assessment"]
```

Risk reduction priority:

1. **Inherently safe design:** eliminate hazards or reduce them by design choices (lower speeds, forces, energies).
2. **Safeguarding and complementary measures:** guards, interlocks, light curtains, emergency stop, enabling devices, safety-related control functions.
3. **Information for use:** warnings, markings, instructions, training. This is the least effective step and cannot replace the first two.

### Safety-Related Control Systems

Safety-related parts of control systems (SRP/CS) are designed and validated under EN ISO 13849-1 or IEC 62061.

**Performance Level (EN ISO 13849-1)**

The required performance level (PLr) is determined using a risk graph:

| Severity | Frequency/exposure | Possibility of avoiding hazard | PLr |
| --- | --- | --- | --- |
| S1 (slight, reversible) | F1 (seldom) | P1 (possible) | a |
| S1 | F1 | P2 (scarcely possible) | b |
| S1 | F2 (frequent to continuous) | P1 | b |
| S1 | F2 | P2 | c |
| S2 (serious, irreversible) | F1 | P1 | c |
| S2 | F1 | P2 | d |
| S2 | F2 | P1 | d |
| S2 | F2 | P2 | e |

| Performance Level | Average probability of dangerous failure per hour (PFHd) | Approx. SIL equivalent |
| --- | --- | --- |
| a | ≥ 10⁻⁵ to < 10⁻⁴ | none |
| b | ≥ 3 × 10⁻⁶ to < 10⁻⁵ | 1 |
| c | ≥ 10⁻⁶ to < 3 × 10⁻⁶ | 1 |
| d | ≥ 10⁻⁷ to < 10⁻⁶ | 2 |
| e | ≥ 10⁻⁸ to < 10⁻⁷ | 3 |

Achieving a performance level requires more than the PFHd value. The architecture category (B, 1, 2, 3, 4), mean time to dangerous failure (MTTFd) of channels, diagnostic coverage (DC), and measures against common cause failure (CCF) must also be met. The standard also sets requirements for safety-related software.

**Example**

A robot loading cell has an access door that operators open about once per hour to remove parts. Contact with the robot could cause irreversible injury (S2), the exposure is frequent (F2), and the operator can avoid the hazard only if the robot stops promptly, which is possible through slow-speed behaviour (P1).

- The risk graph gives S2, F2, P1, so PLr = d.
- The safety function ("opening the interlocked door stops hazardous robot motion and prevents restart") is implemented with a dual-channel interlock switch, a safety PLC (or safety relay), and two monitored contactors or a safe torque off function, in Category 3.

For a safety function made of series subsystems (input, logic, output), the subsystem values add:

$$PFH_d = PFH_{d,\text{input}} + PFH_{d,\text{logic}} + PFH_{d,\text{output}}$$

With illustrative values of $3 \times 10^{-8}$, $1 \times 10^{-8}$, and $4 \times 10^{-8}$ per hour:

$$PFH_d = 8 \times 10^{-8}\ \text{per hour}$$

This falls in the PL e band ($10^{-8}$ to $<10^{-7}$). However, PL e additionally requires Category 4 architecture, high MTTFd, high DC, and adequate CCF measures. The required PL d is met with margin on the PFHd value if the Category 3 requirements are satisfied. These figures are illustrative, and real values come from manufacturer data and the standard's calculation methods.

**Output**

| Item | Result |
| --- | --- |
| Required PL | d |
| Architecture | Category 3 |
| Calculated PFHd | $8 \times 10^{-8}$ per hour (illustrative) |
| Conclusion | PFHd supports PL d; category, DC, MTTFd, and CCF still need verification and validation |

**Safety function specification (example excerpt for the technical file)**

| Field | Content |
| --- | --- |
| Function ID | SF-01 |
| Description | Opening interlocked door D1 causes a stop of robot axes and prevents restart until door closed and reset command given |
| Trigger | Door D1 position switches (two channels) |
| Safe state | Safe torque off on all robot axes (stop category 1 or 0 as defined by risk assessment) |
| Response time | Defined maximum, verified by test |
| Required PL | d |
| Achieved PL / architecture | d / Category 3 |
| Reset | Manual, outside the hazard zone, with view of the hazard zone |
| Mode dependency | Active in automatic mode; bypass only in lockable maintenance mode with hold-to-run and reduced speed |
| Validation | Functional test per validation plan, fault injection, evidence recorded |

### Role of Harmonised Standards

Standards are grouped by type:

| Type | Content | Examples |
| --- | --- | --- |
| A | Basic concepts and design principles | EN ISO 12100 |
| B1 | Particular safety aspects | EN ISO 13849-1 and -2, EN ISO 13855 (positioning of safeguards), EN ISO 13857 (safety distances), EN 60204-1 |
| B2 | Safeguards | EN ISO 13850 (emergency stop), EN ISO 14119 (interlocks), EN ISO 14120 (guards), EN IEC 61496 (electro-sensitive protective equipment), EN ISO 13851 (two-hand control) |
| C | Machine-specific safety | Product standards, such as for robots (EN ISO 10218), presses, packaging machines, machine tools |

When a Type C standard exists and is cited, it takes precedence for that machine, and it can prescribe specific safety functions, required performance levels, and verification methods. Related standards frequently used with PLC systems include EN IEC 62061 (functional safety of safety-related control systems), IEC 61508 (functional safety of electrical, electronic, and programmable electronic systems), EN 60204-1 (electrical equipment of machines), and EN IEC 61000-6-2 and 61000-6-4 (EMC for industrial environments).

Whether a standard confers a presumption depends on whether it is cited in the Official Journal for the applicable legal act, on the edition cited, and on which clauses are listed as covering which EHSRs (the standards' Annex Z sections show the mapping). Some standards carry restrictions or partial coverage.

### Technical Documentation

Under the Directive (Annex VII), the technical file for machinery typically contains:

- General description of the machine
- Overall drawing, control circuit diagrams, and detailed drawings
- Calculation notes, test results, and certificates needed to verify conformity
- List of EHSRs that apply
- List of standards and specifications applied
- Description of methods used to eliminate hazards, and the risk assessment
- Technical reports or certificates from a notified body or other body, where used
- Copy of the instructions
- Where relevant, the Declaration of Incorporation and assembly instructions for incorporated partly completed machinery
- Copies of declarations for incorporated machinery or other components
- For series production, internal measures to maintain conformity

The manufacturer retains the technical file for at least 10 years after the last unit is produced and must be able to make it available to the authorities on a reasoned request. The Regulation sets its own documentation requirements and retention provisions, and software-related documentation expectations for safety functions [verify the exact content in the Regulation's technical documentation annex].

**PLC-specific content for the technical file**

| Item | Purpose |
| --- | --- |
| Electrical schematics and I/O list | Trace each safety function to hardware |
| Safety function specifications | Define behaviour, response time, safe state, required PL |
| Safety software documentation | Program structure, version, signature or checksum, change history |
| Parameter lists | Safety-relevant parameters for drives, safety relays, and safety PLCs |
| Verification and validation records | Evidence that safety functions meet requirements |
| Operating mode matrix | Which functions are active or suspended in each mode |
| Access control description | Who can change safety software and parameters, and how this is protected |
| Component certificates | Manufacturer declarations and certificates for safety components |

### Declaration of Conformity and CE Marking

**Declaration of Conformity contents (Directive)**

The declaration contains, in summary:

- Business name and full address of the manufacturer (and the authorised representative, where appointed)
- Name and address of the person authorised to compile the technical file, established in the EU
- Description and identification of the machinery (generic denomination, function, model, type, serial number, commercial name)
- A statement that the machinery fulfils the relevant provisions of the Directive (and any other applicable directives)
- Where applicable, the notified body's name, address, and certificate number
- References to the harmonised standards used and other technical standards or specifications
- Place and date of issue
- Identity and signature of the person empowered to draw up the declaration on the manufacturer's behalf

**Example (illustrative skeleton)**

```text
EC DECLARATION OF CONFORMITY (Directive 2006/42/EC, Annex II 1.A)

Manufacturer:      Example Automation Ltd., 1 Example Street, 00000 Example City
Technical file:    Compiled by the above, address as above
Machinery:         Robotic palletising cell, type PC-200, serial no. 000123
Declaration:       The machinery described above fulfils all relevant provisions of
                   Directive 2006/42/EC and Directive 2014/30/EU.
Standards applied: EN ISO 12100, EN ISO 13849-1, EN 60204-1, EN ISO 10218-2
                   (editions as cited in the Official Journal at the date of issue)
Place and date:    Example City, 15 December 2026
Signed:            [Name, position]
```

Because the Directive is repealed on 20 January 2027, a declaration issued for a machine placed on the market after that date must refer to the Regulation, and the document is then an EU Declaration of Conformity. The document must reference the correct legal instrument and standard editions. Do not copy this skeleton as a template without checking the current annex content.

**CE marking rules**

- The mark is affixed visibly, legibly, and indelibly on the machine, in the vicinity of the manufacturer's name or equivalent.
- The CE logo has a defined form and proportion, with a minimum height of 5 mm, and can be scaled proportionally.
- If a notified body took part in production control, its identification number follows the CE marking.
- No other mark may be affixed that could reduce the visibility or legibility of the CE marking or be confused with it.
- The mark is affixed only after the conformity assessment is complete and the declaration is signed.
- Do not affix the CE marking to partly completed machinery.

**Machine marking (nameplate) example**

| Field | Example |
| --- | --- |
| Business name and address | Example Automation Ltd., address |
| Designation of machinery | Robotic palletising cell |
| Series or type | PC-200 |
| Serial number | 000123 |
| Year of construction | 2026 (the year the machine is completed, never pre- or post-dated) |
| CE marking | CE |
| Electrical data | Supply voltage, phases, frequency, full-load current, short-circuit rating |
| Other | Maximum masses, explosion protection marking, or other marking required by the EHSRs or a product standard |

### Instructions for Use

- Instructions must be provided with the machine in the official language(s) of the Member State where it will be used, and the manufacturer's version is marked as the original instructions.
- Contents include the manufacturer's identification, the declaration (or a copy), a general description, drawings and diagrams needed for use, operating, installation, commissioning, maintenance, and cleaning instructions, information on residual risks, noise and vibration data where relevant, and instructions on safe use and foreseeable misuse.
- For PLC-related content, the instructions should describe operating modes, how to reset safeguards and emergency stops, restart procedures, the effect of power loss, and how safety-related software and parameters are protected and may (or may not) be modified.
- The Regulation allows instructions to be supplied in digital form, with conditions and a paper copy on request for certain users [verify the specifics for professional and non-professional users].

### Partly Completed Machinery and Integration

Suppliers of modules (for example a drive, conveyor, or robot arm) typically deliver partly completed machinery with:

- Technical documentation (relevant parts of the technical file)
- Assembly instructions
- A Declaration of Incorporation (which the Regulation allows to be provided digitally) [drivesandcontrols](https://www.drivesandcontrols.ca/changing-scenes/eu-machinery-regulation-2023-1230/)

The supplier does not affix a CE marking to partly completed machinery, but the item must still comply with the general EHSRs that can be met at that stage, and it may not be put into service until the final machinery is declared conforming.

**System integrators.** An integrator who combines machines and modules into a line or cell, with a common control system, is the manufacturer of the resulting assembly, whether that is machinery in its own right or an assembly of machinery. The integrator then:

- Performs a risk assessment for the whole assembly, including interactions between the parts
- Ensures that emergency stop and other safety functions work across the assembly (EHSR 1.2.4.4)
- Verifies compatibility of the safety-related control systems from different suppliers
- Issues a Declaration of Conformity and affixes the CE marking for the assembly

Modifying existing machinery can make the person who performs the modification a manufacturer. A modification that changes the machine's intended use, performance, or risk profile (for example changing the safety control system or adding a robot) may be treated as a substantial modification requiring a new conformity assessment. The Regulation includes explicit rules on this, and the Commission's guidance helps with borderline cases.

### PLC and Control Panel Checklist for CE Compliance

| Area | Check |
| --- | --- |
| Risk assessment | Safety functions derived from a documented assessment, with required PL or SIL assigned |
| Safety functions | Specified, implemented in suitable hardware or certified safety PLC, and validated |
| Emergency stop | Present at required locations, hardwired or safety-rated, latches, reset does not restart |
| Operating modes | Mode selector protected against unauthorised use, overrides other functions except emergency stop |
| Restart | No unexpected start after power restoration, reset, or mode change |
| Power loss | Safe behaviour on interruption and restoration of supply |
| Safety software | Version controlled, protected against unauthorised or accidental change, change evidence recorded |
| Remote access | Connections do not allow hazardous remote action; cybersecurity measures documented |
| Electrical equipment | Designed to EN 60204-1 (or equivalent) with verification tests recorded |
| EMC | Components and installation meet industrial immunity and emission requirements |
| Documentation | Schematics, I/O list, safety function specifications, validation records, instructions complete |
| Marking | Nameplate and CE marking correct, with warnings and control labels as required |
| Declaration | Correct legal instrument, standards and editions, and signatory |

### Responsibilities of Economic Operators

| Operator | Main obligations |
| --- | --- |
| Manufacturer | Design and build to the requirements, carry out the conformity assessment, compile documentation, issue declaration, affix marking, keep records, take corrective action |
| Authorised representative | Acts for a non-EU manufacturer under a written mandate, typically keeps documentation available to authorities and cooperates with them |
| Importer | Places a product from a third country on the market, verifies that the manufacturer has done the assessment, that the marking and documents are present, and gives its own contact details on the product |
| Distributor | Checks marking, documents, and language of instructions before making the product available |

The Regulation sets out these obligations in more detail than the Directive. Market surveillance authorities in each Member State can request documentation, test products, and require corrective action or withdrawal of non-compliant machinery. Member States set penalties, and the Regulation's penalty provisions have their own application dates.

### Interaction with Other EU Legislation

| Legislation | Relevance to PLC-controlled machinery |
| --- | --- |
| EMC Directive 2014/30/EU | Applies for electromagnetic compatibility |
| Radio Equipment Directive 2014/53/EU | Applies to wireless modules and radio-controlled functions |
| ATEX Directive 2014/34/EU | Applies for equipment in explosive atmospheres |
| Pressure Equipment Directive 2014/68/EU | Applies to pressure equipment within machines |
| RoHS Directive 2011/65/EU | Restricts hazardous substances in electrical and electronic equipment |
| Cyber Resilience Act (Regulation (EU) 2024/2847) | May apply to products with digital elements placed on the EU market, with phased application dates [verify the current scope and dates for your product] |

One CE marking can cover all applicable legislation, and the Declaration of Conformity should list every applicable act. Outside the EU, other regimes apply, for example UKCA marking for Great Britain under the Supply of Machinery (Safety) Regulations 2008 [verify the current acceptance of CE marking in Great Britain].

### Common Mistakes

- Treating CE marking as a certificate that can be bought, instead of a declaration backed by documentation.
- Relying on component CE marks or certificates as proof that the whole machine is compliant.
- Skipping or under-documenting the risk assessment.
- Specifying PL or SIL without tracing it to a documented hazard.
- Implementing emergency stop or safety interlocks through standard (non-safety) PLC logic alone.
- Allowing mode changes, resets, or power restoration to cause a restart.
- Failing to control access to safety software and parameters, or to record changes.
- Using a standard that is not cited, is withdrawn, or has an edition mismatch, and claiming presumption of conformity.
- Issuing a declaration that refers to the wrong legal instrument or omits applicable directives.
- Treating integration of modules as paperwork-free instead of taking manufacturer responsibility for the whole assembly.
- Omitting translations of instructions, or leaving out PLC-related operating information.
- Not retaining the technical file for the required period.
- Applying the Directive to machines that will be placed on the market after 20 January 2027.

**Conclusion**

CE marking for machinery is a structured self-declaration process built around risk assessment, the essential health and safety requirements, harmonised standards, technical documentation, and a signed declaration. For PLC-based systems, the control system carries much of the safety burden, so safety function specification, performance level verification, software protection, and validation records form a central part of the technical file. The legal basis is changing: the Directive applies until 19 January 2027 and the Regulation applies from 20 January 2027, with new emphasis on cybersecurity, digital documentation, and software-intensive safety functions. Always confirm the applicable legal act, the standards cited in the Official Journal, and the edition dates at the time a machine is placed on the market.

**Related Topics**

- EN ISO 12100 risk assessment and risk reduction
- EN ISO 13849-1 and -2 safety-related parts of control systems
- IEC 62061 and IEC 61508 functional safety
- IEC 60204-1 electrical equipment of machines
- EN ISO 13850 emergency stop and EN ISO 14119 interlocking devices
- EN IEC 61496 electro-sensitive protective equipment
- Safety PLC architecture, safe torque off, and safe drive functions
- Notified body procedures: EU type-examination and full quality assurance
- Substantial modification and machinery retrofit
- Cybersecurity for industrial control systems (IEC 62443) and the Cyber Resilience Act
- UKCA marking and other regional machinery regimes