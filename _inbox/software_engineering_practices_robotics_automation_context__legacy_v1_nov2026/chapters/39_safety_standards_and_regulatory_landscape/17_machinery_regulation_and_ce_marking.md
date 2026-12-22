## Machinery Regulation and CE Marking


Regulation (EU) 2023/1230 (the Machinery Regulation, MR) replaces Directive 2006/42/EC (the Machinery Directive, MD). It sets the legal conditions for placing machinery, related products and partly completed machinery on the EU/EEA market. CE marking is the visible outcome of a conformity process in which the manufacturer takes sole legal responsibility for compliance. For robotics and automation engineers, it determines how robot cells, AMRs, safety controllers, safety software and AI-driven functions must be designed, documented and released.

> This material is technical education, not legal advice. Article and annex references, standard listings and application dates should be verified against the current consolidated text on EUR-Lex and the Official Journal (OJEU) before any compliance decision.

### Regulatory Foundation

**New Legislative Framework (NLF) principles**

The MR follows the NLF approach used across EU product law:

- **Essential requirements** are mandatory, outcome-oriented and technology-neutral. For machinery they are the Essential Health and Safety Requirements (EHSRs) in Annex III.
- **Harmonised standards** are voluntary, but applying ones cited in the OJEU gives a **presumption of conformity** with the EHSRs they cover.
- **Conformity assessment modules** are the procedures a manufacturer follows to demonstrate conformity (Annexes VI to X).
- **CE marking** declares conformity. It is not a quality mark or a certification mark.
- **Market surveillance** is carried out by national authorities after placing on the market.

**Directive versus Regulation**

| Aspect | Directive 2006/42/EC | Regulation (EU) 2023/1230 |
| --- | --- | --- |
| Legal instrument | Needs national transposition | Directly applicable in all Member States |
| Essential requirements | Annex I | Annex III |
| High-risk list | Annex IV | Annex I (Part A and Part B) |
| Digital elements | Not explicit | Cybersecurity-related protection against corruption, safety software, self-evolving behaviour |
| Instructions and DoC | Paper by default | Digital formats permitted under conditions |
| Substantial modification | Guidance only | Defined legal concept with manufacturer-level obligations |
| Notified bodies | Directive-level | NLF-aligned notification rules (apply earlier than the rest of the Regulation) |

### Timeline and Transition

- **14 June 2023:** The Regulation was adopted.
- **29 June 2023:** It was published in the Official Journal.
- **19 July 2023:** It entered into force.
- **20 January 2024:** The provisions on notifying authorities and notified bodies (Articles 26 to 42) began to apply.
- **19 January 2027:** This is the last day machinery can be placed on the market under the Directive.
- **20 January 2027:** The Regulation applies generally. Only machinery conforming to it may be placed on the market from this date.

```mermaid
timeline
    title Machinery Regulation Milestones
    2023-06-14 : Regulation adopted
    2023-06-29 : Published in OJEU
    2023-07-19 : Entry into force
    2024-01-20 : Notified body provisions apply
    2027-01-19 : Last day to place machinery under Directive 2006/42/EC
    2027-01-20 : Regulation generally applies
```

**Key transition facts**

- There is no general transitional period. What counts is the date each individual unit is first placed on the EU market.
- Units placed on the market before 20 January 2027 under the Directive can continue to be made available afterward.
- The MR was later amended by Regulation (EU) 2024/2748, which adds provisions on emergency procedures.
- Many existing harmonised standards were listed under the Directive. [Unverified] How and when they are re-listed or replaced for the Regulation has been discussed by industry bodies as uncertain, so check the current OJEU list.

### Scope and Definitions

**Products covered**

- Machinery
- Interchangeable equipment
- Safety components
- Lifting accessories
- Chains, ropes and webbing
- Removable mechanical transmission devices
- Partly completed machinery

**Typical exclusions** (verify the full list in Article 2): machinery specially designed for military or police use, nuclear applications, type-approved road vehicles, seagoing vessels, aircraft, and electrical products covered by other regimes such as household appliances and low-voltage switchgear.

**Mapping robotics products**

| Product | Typical classification | Notes |
| --- | --- | --- |
| Complete robot cell with guarding, controls and tooling | Machinery | The integrator is the manufacturer of the whole cell |
| Robot arm sold without end effector or application | Often partly completed machinery | Needs Declaration of Incorporation, no CE marking under the MR |
| Collaborative robot with defined intended use | Machinery or partly completed machinery | Depends on whether it can perform an application on its own |
| Safety light curtain, safety laser scanner, safety PLC | Safety component | May fall under Annex I categories; also subject to other legislation such as EMC |
| Safety function software placed on the market separately | Safety component | Explicitly addressed in the Regulation |
| Autonomous mobile robot (AMR) | Machinery (mobile) | Remote supervision and driverless operation are explicitly addressed |
| Quick-change end effector with its own function | Interchangeable equipment | Changes or adds a function of the machine |
| Chain, rope or lifting sling used with a robot lifter | Related product | Lifting accessory rules |

### Economic Operators

- **Manufacturer:** designs or builds the product, or has it designed or built, and markets it under its own name. It carries the main obligations.
- **Authorised representative:** a person established in the EU holding a written mandate from a non-EU manufacturer.
- **Importer:** places a non-EU product on the EU market. It checks that the manufacturer has completed the conformity procedure.
- **Distributor:** makes the product available without affecting its conformity.
- **Person making a substantial modification:** treated as the manufacturer (see below).

**Manufacturer obligations**

1. Design and build per Annex III, based on a documented risk assessment.
2. Compile technical documentation (Annex IV).
3. Carry out the applicable conformity assessment procedure.
4. Draw up the EU Declaration of Conformity (or Declaration of Incorporation) per Annex V.
5. Affix the CE marking (not on partly completed machinery).
6. Provide identification marking and traceability (type, batch or serial number, name and address).
7. Supply instructions and safety information in the required language(s).
8. Keep documentation available to authorities for at least 10 years.
9. Ensure series production stays in conformity, including through changes in design or standards.
10. Cooperate with authorities and take corrective action when non-conformity is found.

### Essential Health and Safety Requirements (Annex III)

Annex III keeps the Directive's layered structure and adds digital-era requirements.

- **General principles:** The manufacturer must carry out a risk assessment and apply the hierarchy of protection: inherently safe design, then safeguarding, then information for use.
- **Control systems:** Safety and reliability of control systems, fault tolerance, and behaviour on power failure or restart.
- **Protection against corruption:** Machinery must be protected against corruption, intentional or not, that could lead to a hazardous situation. This is the main safety-driven cybersecurity hook, and Annex III section 1.1.9 is where it sits (verify numbering in the consolidated text).
- **Self-evolving behaviour and AI:** Safety functions that rely on machine learning must stay within defined limits, and the manufacturer must account for changes in behaviour after placing on the market.
- **Human-machine interaction:** This includes psychological stress and the interaction between humans and machinery with autonomous behaviour.
- **Mechanical, thermal, electrical, noise, vibration and radiation hazards:** These are carried over from the Directive in updated form.
- **Mobile machinery:** The Regulation covers autonomous mobile machinery and remote supervision.
- **Lifting, underground and other specific hazards:** These are covered in dedicated parts of Annex III.
- **Instructions for use:** Content requirements are specified, along with permitted digital delivery.

### Risk Assessment and Harmonised Standards

**Risk assessment process (ISO 12100)**

1. Define the limits of the machinery (use, space, time, reasonably foreseeable misuse).
2. Identify hazards and hazardous situations across the lifecycle.
3. Estimate and evaluate the risk for each hazard.
4. Reduce risk using the three-step method.
5. Iterate until the residual risk is acceptable, then document everything.

```mermaid
flowchart TD
    A["Determine limits of machinery"] --> B["Identify hazards"]
    B --> C["Estimate risk"]
    C --> D["Evaluate risk"]
    D --> E{"Risk adequately reduced?"}
    E -- "No" --> F["Apply protective measures: design, safeguarding, information"]
    F --> B
    E -- "Yes" --> G["Document residual risk and instructions"]
```

**Standard types**

- **Type A:** basic safety standards, such as ISO 12100 (design principles and risk assessment).
- **Type B:** generic safety aspects (B1) or safeguard types (B2).
  - B1 examples: ISO 13849-1 and IEC 62061 for safety-related control functions, ISO 13855 for positioning of safeguards, ISO 13857 for safety distances, IEC 60204-1 for electrical equipment.
  - B2 examples: interlocking devices, two-hand controls, light curtains.
- **Type C:** machine-specific standards, such as the ISO 10218 series for industrial robots and ISO 3691-4 for driverless industrial trucks.

Type C standards take precedence over Type A and B where they deviate. Collaborative operation guidance appears in ISO/TS 15066, which is a technical specification and not necessarily a harmonised standard.

**Performance Level (ISO 13849-1)**

Safety functions are assigned a Performance Level based on the average probability of dangerous failure per hour, $PFH_D$:

| PL | $PFH_D$ range (per hour) |
| --- | --- |
| a | $10^{-5} \le PFH_D < 10^{-4}$ |
| b | $3 \times 10^{-6} \le PFH_D < 10^{-5}$ |
| c | $10^{-6} \le PFH_D < 3 \times 10^{-6}$ |
| d | $10^{-7} \le PFH_D < 10^{-6}$ |
| e | $10^{-8} \le PFH_D < 10^{-7}$ |

Achieving a PL also needs adequate architecture (category), diagnostic coverage, mean time to dangerous failure of channels and common cause failure measures. The probability figure alone is not enough.

**Using standards**

- A standard cited in the OJEU gives presumption of conformity only for the requirements it covers.
- If a standard is applied only in part, the EU Declaration of Conformity must identify which parts were used.
- Where no harmonised standard exists or it is not fully applied, the manufacturer demonstrates conformity directly against Annex III with documented reasoning.

### Conformity Assessment Procedures

**Procedure selection**

The route depends on whether the product appears in Annex I.

| Product group | Route |
| --- | --- |
| Not listed in Annex I | Internal production control (Annex VI), self-assessment |
| Annex I Part A (six categories) | Third-party route is mandatory |
| Annex I Part B (nineteen categories) | Self-assessment only if harmonised standards or common specifications covering all relevant EHSRs are fully applied; otherwise third-party route |

**Annex I Part A highlights.** The six categories include removable mechanical transmission devices with their guards and categories related to safety components and machinery embedding machine-learning-based safety functions. [Unverified] The exact six-item enumeration should be confirmed against the consolidated Annex I.

**Annex I Part B highlights.** The nineteen categories include many machine types carried over from the Directive's former high-risk list, plus safety-relevant components. The Commission can amend Annex I through delegated acts based on risk assessment of accident data.

**Modules**

| Annex | Procedure | Notified body involved |
| --- | --- | --- |
| VI | Internal production control | No |
| VII | EU type-examination | Yes |
| VIII | Conformity to type based on internal production control | Used with VII |
| IX | Full quality assurance | Yes |
| X | Unit verification | Yes |
| XI | Assembly instructions for partly completed machinery | No (documentation content) |

```mermaid
flowchart TD
    A["Identify product category"] --> B{"Listed in Annex I?"}
    B -- "No" --> C["Annex VI: internal production control"]
    B -- "Part A" --> D["Notified body route: VII + VIII, or IX, or X"]
    B -- "Part B" --> E{"Harmonised standards fully applied for all EHSRs?"}
    E -- "Yes" --> C
    E -- "No" --> D
    C --> F["Compile technical documentation"]
    D --> F
    F --> G["Draw up EU Declaration of Conformity"]
    G --> H["Affix CE marking"]
    H --> I["Place on market"]
```

### Technical Documentation (Annex IV)

The technical file must be available to market surveillance authorities on a reasoned request. A typical file contains:

1. General description of the machinery and its intended and foreseeable use.
2. Overall drawings and control circuit diagrams, including pneumatic, hydraulic and electrical schematics.
3. Detailed drawings, calculations and test results needed to verify EHSR conformity.
4. Risk assessment documentation: hazards identified, protective measures applied, residual risk.
5. Matrix of applicable EHSRs and how each is met.
6. List of harmonised standards and other specifications applied, with clauses where applied in part.
7. Test and validation reports, including safety function validation (reaction time, stopping distance, PL verification).
8. Copy of the instructions for use.
9. For series production, the internal measures that keep each unit conforming.
10. Copies of the EU Declaration of Conformity and any notified body certificates.
11. Software and AI-related documentation for safety functions. [Inference] The exact extent expected is clarified through guidance and standards, so verify before relying on a minimal set.

**Retention:** at least 10 years from placing on the market (verify the rule for series production in the current text).

### EU Declaration of Conformity and Declaration of Incorporation

**EU Declaration of Conformity (machinery)** contents (Annex V):

- Unique identification of the machinery (model, type, serial or batch).
- Manufacturer's name and address, and a statement that it is issued under the manufacturer's sole responsibility.
- Object description with enough detail for traceability.
- Statement of conformity with Regulation (EU) 2023/1230 and any other applicable Union harmonisation legislation.
- References to harmonised standards or common specifications used, noting which parts if applied in part.
- Notified body name, number and certificate details where applicable.
- Place and date of issue, name and function of signatory, signature.

The declaration can be provided in digital form under conditions in the Regulation (for example, via a machine-readable code or internet address).

**Declaration of Incorporation (partly completed machinery)** states:

- Which EHSRs were applied and fulfilled.
- That the relevant technical documentation was compiled.
- That the partly completed machinery must not be put into service until the final machinery is declared conforming.
- That relevant information will be provided to national authorities on request.

Partly completed machinery is delivered with assembly instructions (Annex XI) and does not bear the CE marking.

### CE Marking Rules

- The CE marking is affixed by the manufacturer (or authorised representative) after the conformity procedure is complete and the declaration is drawn up.
- It must be visible, legible and indelible, and placed on the machinery itself.
- It follows the NLF graphical form with fixed proportions. [Unverified] A minimum height of 5 mm is commonly cited, so check the current rules.
- Where a notified body participates in the production control phase (for example full quality assurance), its identification number follows the CE marking.
- Other markings must not be affixed that could be confused with or reduce the visibility of CE marking.
- Where other Union legislation (such as EMC or Radio Equipment) also requires CE marking, the single marking covers all of it, and the declaration lists each act.
- Partly completed machinery is not CE marked under the MR.

### Instructions, Marking and Digital Delivery

- Instructions must be provided in languages the Member State of use can determine, typically the national language(s).
- Digital instructions are permitted under conditions. [Unverified] These include a requirement to offer a free paper copy on request, so confirm the exact conditions and timing in the current text.
- Machinery marking includes business name and address, designation of machinery, series or type, serial number and year of construction, and the CE marking.
- Safety-relevant warnings should be machine-readable or accessible where a digital interface is used, but must not replace physical warnings where those are needed.

### Notified Bodies

- Notified bodies are conformity assessment bodies designated by Member States and listed in the European Commission's NANDO database.
- Their notification and oversight rules, aligned with the NLF, started to apply in January 2024, before the general application date.
- The manufacturer chooses a notified body that is notified for the relevant procedure and product category.
- The notified body issues certificates, which may be restricted, suspended or withdrawn.

### Market Surveillance and Enforcement

- National market surveillance authorities check products on the market and can request documentation.
- Authorities can require corrective action, restrict or prohibit making available, or order recalls.
- A safeguard procedure lets Member States and the Commission assess national measures against products presenting risk.
- Penalties are set by Member States and must be effective, proportionate and dissuasive.

### Substantial Modification and Software Updates

A **substantial modification** is a physical or digital change made after placing on the market that was not foreseen by the original manufacturer and that affects safety (for example by creating a new hazard or increasing an existing risk). The person making it assumes manufacturer obligations for the modified machinery, which means a new risk assessment, new conformity assessment, new declaration and CE marking where relevant.

**Robotics-relevant consequences**

- Integrators who change a robot cell's safety functions, add new hazards or relocate safeguards in ways the original manufacturer did not foresee may become the manufacturer.
- Software updates foreseen in the original risk assessment are not by themselves substantial modifications. Updates that change safety-relevant behaviour outside those assumptions may be.
- Self-evolving behaviour (such as online learning in a safety function) must stay within manufacturer-defined limits, or it risks becoming a substantial modification at runtime.

### Interplay with Other EU Legislation

| Legislation | Relevance to robotics and automation |
| --- | --- |
| EMC Directive 2014/30/EU | Electromagnetic compatibility of the machine's electrical equipment |
| Radio Equipment Directive 2014/53/EU | Wireless interfaces (Wi-Fi, Bluetooth, 5G modules) |
| Low Voltage and electrical safety | Machinery electrical safety is covered through the Annex III requirements and standards like IEC 60204-1; the Low Voltage Directive generally does not apply to the same hazards |
| RoHS Directive 2011/65/EU | Hazardous substances in electrical equipment |
| Pressure Equipment and ATEX | Pneumatic or hydraulic pressure components and explosive atmospheres |
| AI Act, Regulation (EU) 2024/1689 | AI used as a safety component in machinery can be high-risk. [Unverified] Timing and exact application of high-risk obligations for product-embedded AI should be checked, as amendments have been discussed |
| Cyber Resilience Act, Regulation (EU) 2024/2847 | Horizontal cybersecurity for products with digital elements. Reporting obligations start in September 2026 and main obligations in December 2027. Interaction with the Machinery Regulation's safety-related cybersecurity requirements should be reviewed per product |

A single CE declaration can reference all applicable acts, but each act's conformity procedure must be followed.

### Practical Walkthrough: CE Marking a Collaborative Robot Cell

**Scenario:** An integrator builds a palletising cell with a collaborative robot arm, a safety laser scanner, an AMR docking station and a safety PLC.

**Steps**

1. **Define the product boundary.** Confirm the integrator is the manufacturer of the complete cell, and the robot arm supplier provides a Declaration of Incorporation and integration instructions.
2. **Determine Annex I status.** Check whether any components or functions fall into Part A or Part B. If none, Annex VI (internal production control) applies.
3. **Perform risk assessment** per ISO 12100: task analysis, collaborative modes, pinch and clamp points, speed and force limits, restart behaviour, maintenance tasks, cybersecurity abuse cases affecting safety functions.
4. **Specify safety functions** (for example protective stop on scanner intrusion, speed and separation monitoring, safe torque off) with required PL per ISO 13849-1.
5. **Verify and validate** safety functions through calculation, fault injection and measurement of stopping time and distance.
6. **Assess security-related corruption risks**: authenticated configuration of safety parameters, access control, integrity of safety firmware, change management.
7. **Complete electrical and EMC conformity** for the cell's electrical equipment.
8. **Compile technical documentation** and instructions for use, including residual risks and training needs.
9. **Draw up the EU Declaration of Conformity**, listing the MR and other acts, with standards and clauses applied in part.
10. **Affix the CE marking**, add the identification plate, and release.
11. **Manage changes**: a change control process decides whether later modifications are substantial and re-triggers assessment.

**Example: technical file index (JSON)**

```json
{
  "product": {"name": "PalletCell-200", "serial_scheme": "PC200-YYYY-NNNN"},
  "manufacturer": {"name": "Example Automation GmbH", "address": "Example Str. 1, Berlin"},
  "applicable_legislation": ["2023/1230", "2014/30/EU", "2014/53/EU"],
  "essential_requirements_matrix": "docs/ehsr_matrix.xlsx",
  "risk_assessment": "docs/risk_assessment_v4.pdf",
  "standards_applied": [
    {"id": "EN ISO 12100", "application": "full"},
    {"id": "EN ISO 13849-1", "application": "full"},
    {"id": "EN IEC 60204-1", "application": "partial", "clauses": []}
  ],
  "conformity_assessment": {"annex_i_part": "none", "module": "internal_production_control"},
  "declaration": "docs/eu_doc_v2.pdf",
  "instructions": "docs/instructions_en.pdf"
}
```

**Example: automated completeness check (Python)**

```python
import json

REQUIRED_TOP_LEVEL = [
    "product", "manufacturer", "applicable_legislation",
    "essential_requirements_matrix", "risk_assessment",
    "standards_applied", "conformity_assessment",
    "declaration", "instructions", "retention_until",
]

def validate_technical_file(tf: dict) -> list[str]:
    issues = []
    for key in REQUIRED_TOP_LEVEL:
        if key not in tf:
            issues.append(f"Missing section: {key}")

    standards = tf.get("standards_applied", [])
    for std in standards:
        if std.get("application") == "partial" and not std.get("clauses"):
            issues.append(f"Partial standard {std['id']} lacks list of applied clauses")

    ca = tf.get("conformity_assessment", {})
    if ca.get("annex_i_part") == "A" and not ca.get("notified_body"):
        issues.append("Annex I Part A product requires notified body involvement")
    if ca.get("annex_i_part") == "B" and ca.get("module") == "internal_production_control":
        if any(s.get("application") != "full" for s in standards):
            issues.append("Part B self-assessment requires full application of harmonised standards")
    return issues

if __name__ == "__main__":
    with open("technical_file_index.json") as f:
        tf = json.load(f)
    for issue in validate_technical_file(tf):
        print(issue)
```

**Output**

```text
Missing section: retention_until
Partial standard EN IEC 60204-1 lacks list of applied clauses
```

The script is a documentation hygiene aid. It does not establish legal conformity, and its rules should be adapted to the organisation's own quality system.

### Common Pitfalls

- Treating the robot arm's CE marking or Declaration of Incorporation as covering the whole cell.
- Listing a standard in the declaration without stating partial application where only parts were used.
- Relying on a standard that is not cited in the OJEU for the Regulation and assuming presumption of conformity.
- Ignoring safety-related cybersecurity (corruption protection) for networked safety controllers.
- Treating a later software or configuration change as routine when it alters safety behaviour and may be a substantial modification.
- Forgetting that other Union acts (EMC, radio) still need their own conformity steps.
- Letting documentation lapse before the retention period ends.
- Assuming digital instructions or declarations remove the need to keep the underlying documents available.

### Key Points

- The Machinery Regulation (EU) 2023/1230 applies from 20 January 2027 and replaces the Machinery Directive 2006/42/EC, with no general transitional period.
- It is directly applicable, uses the NLF model, and adds explicit coverage of digital elements, self-evolving behaviour and autonomous mobile machinery.
- Conformity routes depend on Annex I: Part A mandates third-party assessment, Part B allows self-assessment only with full harmonised standard application, and other products use internal production control.
- Technical documentation, the EU Declaration of Conformity and the CE marking together form the manufacturer's compliance evidence.
- Partly completed machinery gets a Declaration of Incorporation and assembly instructions, not CE marking.
- Substantial modification, including digital changes, makes the modifier the manufacturer.
- The Regulation interacts with the AI Act and Cyber Resilience Act, and these should be reviewed per product.

**Sources Consulted**

- European Commission, Internal Market, Industry, Entrepreneurship and SMEs: Machinery page (machinery regulation overview and guidance)
- EUR-Lex: Summary of Regulation (EU) 2023/1230 on machinery safety requirements
- EU-OSHA: Regulation 2023/1230 legislation page (annex structure)
- European Parliament Legislative Observatory: procedure 2021/0105(COD) summary
- BAuA: Machinery Directive Revision page (dates)

### Next Steps

**Related Topics**

- ISO 12100 risk assessment methodology in practice
- ISO 13849-1 and IEC 62061 safety function design and verification
- ISO 10218-1 and ISO 10218-2 industrial robot safety requirements
- ISO/TS 15066 and collaborative robot operation modes
- ISO 3691-4 and safety of driverless industrial trucks and AMRs
- IEC 61508 functional safety and SIL allocation
- Notified body engagement and EU type-examination
- Cybersecurity for industrial control systems (IEC 62443) and the Cyber Resilience Act
- EU AI Act high-risk obligations for AI safety components
- Technical file and change-management automation in CI/CD pipelines
- Non-EU regimes: UKCA marking, North American machinery safety (OSHA, ANSI/RIA R15.06), and other national schemes