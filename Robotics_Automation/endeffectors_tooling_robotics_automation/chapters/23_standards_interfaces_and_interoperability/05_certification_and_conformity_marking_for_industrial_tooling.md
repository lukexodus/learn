## Certification and Conformity Marking for Industrial Tooling


### Overview

Certification and conformity marking establish the formal, auditable evidence that an end-effector or tooling component meets applicable safety, quality, and regulatory requirements before it enters service. This differs from the vocabulary and mechanical/electrical interoperability standards covered elsewhere in this chapter: those establish what things are called and how they physically/electrically connect, while certification and marking establish the documented proof that a specific product or installation actually satisfies the substantive requirements (many of which are drawn from the standards discussed throughout this curriculum, such as ISO 10218 and ISO/TS 15066 requirements for tooling) applicable to its market and application.

### The CE Marking Framework (European Union)

**Scope and Legal Basis**

CE marking is the manufacturer's declaration that a product meets the applicable European Union directives and regulations, most centrally for robotic tooling the EU Machinery Directive (and its successor Machinery Regulation), alongside other potentially applicable directives (Electromagnetic Compatibility, Low Voltage, RoHS) depending on the specific product's characteristics. For robot systems specifically, the ISO 10218 series and ISO/TS 15066 (now integrated into ISO 10218-2:2025 as discussed under ISO 10218 and ISO/TS 15066 requirements for tooling) function as harmonized standards that provide a presumption of conformity with relevant Machinery Directive/Regulation essential health and safety requirements when properly applied — meaning demonstrating compliance with the ISO 10218 series is a standard, well-established pathway toward supporting a CE declaration, though it is the directive/regulation itself, not the ISO standard, that carries the actual legal force.

**Division of Responsibility Between Parts 1 and 2**

Reflecting the structure discussed earlier in this curriculum, ISO 10218-1:2025 addresses requirements for industrial robots as manufactured components (partly completed machinery), while ISO 10218-2:2025 addresses requirements for the integrated robot application/cell — this split matters directly for certification responsibility: a robot manufacturer typically certifies the bare robot against Part 1 as partly completed machinery (which cannot itself bear full CE marking until integrated into a complete machine), while the system integrator who assembles the robot, end-effector, and workcell into a complete, functioning application bears responsibility for the Part 2-based conformity assessment and final CE marking of the complete machinery/robot cell.

**Implication for End-Effector Suppliers**

An end-effector or tooling component sold as a standalone item is frequently supplied as partly completed machinery or a component, not as a CE-markable complete machine in its own right, since its safety characteristics only become fully assessable once integrated into a specific robot application per the whole-application risk assessment principle discussed under risk assessment methodology for collaborative tooling. Practically, this means:

- End-effector suppliers typically provide a **Declaration of Incorporation** (rather than a Declaration of Conformity) along with technical documentation supporting the integrator's eventual complete-machine conformity assessment, rather than independently CE-marking the gripper itself as a finished machine.
- The technical documentation an end-effector supplier provides — dimensional data, mass and inertia properties, contact geometry, any biomechanical-relevant data — becomes a direct input to the integrator's own risk assessment and eventual CE declaration for the complete application, reinforcing why accurate, standardized documentation (see gripper and tooling terminology and reference guidelines) from the tooling supplier matters well beyond the tool's own datasheet.

```mermaid
flowchart TD
    A[Robot manufacturer] -->|Declaration of Incorporation + technical file| B[System integrator]
    C[End-effector/tooling supplier] -->|Declaration of Incorporation + technical file| B
    B --> D[Integrate robot + end-effector + workcell]
    D --> E[Perform application-level risk assessment per ISO 10218-2]
    E --> F[Compile complete technical construction file]
    F --> G[Affix CE marking + issue Declaration of Conformity]
    G --> H[Complete robot cell placed on EU market]
```

### North American Frameworks

**ANSI/RIA R15.06 and CSA Z434**

In North America, ISO 10218 had been previously adopted as ANSI R15.06 in the United States and CSA Z434 in Canada, and work is underway to adopt the new 10218 in both jurisdictions with new versions of R15.06 and Z434 expected. [Unverified: the exact publication and adoption timeline for updated R15.06/Z434 aligned with ISO 10218:2025 should be checked against current status, since this was still described as in-progress in available source material.] These regional standards historically closely mirror ISO 10218's structure and content while being the specifically citable standards for U.S./Canadian regulatory and insurance/liability contexts, distinct from the internationally-oriented ISO documents.

**NRTL Certification**

For electrical safety specifically, components sold into U.S. industrial markets are commonly expected to bear certification from a Nationally Recognized Testing Laboratory (NRTL) — UL being the most widely recognized — verifying compliance with applicable electrical safety standards. This is a distinct certification pathway from machinery-safety compliance (R15.06/ISO 10218) and specifically addresses electrical hazard aspects of tooling with integrated electronics, motors, or power electronics, relevant to the smart/networked tooling discussed under electrical and communication interface standards for tooling.

### Food-Contact and Hygienic Certification

As discussed under food-grade and hygienic tooling design requirements, tooling intended for direct or indirect food contact carries its own certification pathway largely separate from machine-safety CE/R15.06 frameworks:

- **NSF International certification** (e.g., NSF/ANSI 51 for food equipment materials) provides third-party-verified evidence that a material or component meets food-contact safety and cleanability criteria.
- **Material-level regulatory compliance documentation** (FDA 21 CFR provisions in the U.S., EU Regulation 1935/2004 and related material-specific measures in the EU) is typically supplied by the material/component manufacturer as a certificate of compliance for the specific material formulation used, which the tooling integrator then incorporates into the overall food-contact equipment documentation package.

This certification pathway operates in parallel with, not as a substitute for, machinery safety certification — a food-grade gripper intended for a collaborative application still requires the full ISO 10218-2-based risk assessment and CE/R15.06 conformity process in addition to its food-contact material certification.

### Functional Safety Certification

Where an end-effector incorporates safety-relevant control functions (grip-loss detection feeding an e-stop function, safety-rated force/pressure sensing, or any sensing that a risk assessment relies upon as a documented mitigation), those functions are subject to functional safety certification against IEC 62061 and/or ISO 13849-1, as referenced under ISO 10218 and ISO/TS 15066 requirements for tooling. This typically involves:

- **Performance Level (PL) or Safety Integrity Level (SIL) determination** — a quantified rating of the safety function's reliability, derived from the specific architecture, component reliability data, and diagnostic coverage of the safety-relevant circuit.
- **Third-party or accredited assessment** — for safety functions carrying significant risk reduction responsibility in the overall risk assessment, third-party certification (from bodies such as TÜV) is common practice to provide independently verified evidence of the achieved PL/SIL rating, rather than relying solely on the manufacturer's internal assessment.
- **Documentation feeding the whole-application risk assessment** — the certified PL/SIL rating of any safety-relevant tooling function becomes a specific, quantified input to the overall collaborative application risk assessment discussed under risk assessment methodology for collaborative tooling, rather than existing as a standalone certification disconnected from the broader safety case.

### Cybersecurity Certification Considerations

The 2025 ISO 10218 revision's introduction of cybersecurity requirements pertaining to industrial robot safety extends certification scope for networked or smart tooling (discussed under electrical and communication interface standards for tooling) into cybersecurity assessment territory that is comparatively new for this product category. [Inference: the specific certification schemes, testing bodies, and documentation expectations for robot/tooling cybersecurity compliance are still maturing as an industry practice following this recent standards change, and current guidance should be checked directly against the latest ISO 10218-2:2025 cybersecurity clauses and any emerging certification scheme developments rather than assumed settled.]

### Conformity Assessment Documentation Package

A complete conformity assessment for a collaborative tooling application typically compiles documentation across all the certification pathways above into a unified technical construction file:

```plaintext
FUNCTION assemble_conformity_documentation(application):
    technical_file = {}
    technical_file["robot_declaration"] = obtain_declaration_of_incorporation(application.robot)
    technical_file["end_effector_declaration"] = obtain_declaration_of_incorporation(application.end_effector)
    technical_file["risk_assessment"] = compile_iso_10218_2_risk_assessment(application)
    technical_file["biomechanical_validation"] = compile_pfl_validation_data(application)
    IF application.involves_food_contact:
        technical_file["food_contact_certification"] = compile_material_certificates(application)
    IF application.has_safety_rated_functions:
        technical_file["functional_safety_certification"] = compile_pl_sil_documentation(application)
    IF application.has_networked_tooling:
        technical_file["cybersecurity_documentation"] = compile_cybersecurity_assessment(application)
    technical_file["instruction_handbook"] = compile_information_for_use(application)

    IF all_required_sections_complete(technical_file):
        issue_declaration_of_conformity(application)
        affix_ce_marking(application)  # or applicable regional equivalent
    RETURN technical_file
```

### Common Certification and Marking Failure Modes

- **Assuming a purchased end-effector is independently CE-marked as a complete machine** — mistaking a component supplier's Declaration of Incorporation for a full Declaration of Conformity, and failing to recognize that the integrator retains responsibility for the complete-application conformity assessment and marking.
- **Treating standard-conformance (ISO 10218) as automatically satisfying all applicable certification needs** — overlooking that food-contact certification, functional safety PL/SIL certification, and electrical NRTL certification are separate pathways that machinery-safety standard conformance alone does not cover.
- **Incomplete technical file when a tool or application changes** — given the reassessment triggers discussed under risk assessment methodology for collaborative tooling, failing to update the conformity documentation package (and, where the change is material, the CE declaration itself) after a tooling, part, or layout change that invalidates the prior assessment basis.
- **Outdated regional standard citation** — continuing to reference the superseded 2011-edition ISO 10218 or pre-update R15.06/Z434 in new certification documentation after the 2025 revision and its pending regional adoptions, creating a mismatch between cited standard and actual current requirements.
- **Underestimating documentation needs for safety-relevant tooling sensing** — treating an integrated grip-loss sensor or force-limiting feature as a simple functional component without recognizing it may require formal PL/SIL certification if the risk assessment relies on it as a documented risk-reduction measure.

### Selection and Compliance Strategy Criteria

- **Sourcing end-effectors for a CE-marked or R15.06-compliant collaborative application** → prioritize suppliers providing complete, standards-referenced technical documentation (Declaration of Incorporation, dimensional/mass/contact-geometry data) over suppliers offering only informal datasheets, since this documentation is a direct input to the integrator's own conformity assessment.
- **Food-contact collaborative applications** → plan for both machinery-safety certification and food-contact material certification as parallel, independently required tracks, not a single combined process.
- **Tooling with safety-relevant sensing/control functions** → budget for formal functional safety (PL/SIL) certification, including potential third-party assessment, as part of the tooling's development and procurement timeline rather than treating it as an afterthought.
- **Networked/smart tooling in a post-2025-revision compliance context** → verify current guidance on cybersecurity assessment expectations specifically, given this is a comparatively new and still-maturing certification dimension introduced by the recent standards revision.
- **Multi-region deployment (EU and North America)** → maintain awareness that CE marking and R15.06/Z434-based U.S./Canadian compliance are related but administratively distinct processes, each with its own documentation and marking requirements, even where both draw on largely aligned underlying ISO 10218 technical content.

**Related Topics**

- ISO 10218 and ISO/TS 15066 requirements for tooling (technical basis underlying most certification pathways)
- Risk assessment methodology for collaborative tooling (documentation feeding the conformity assessment file)
- Food-grade and hygienic tooling design requirements (parallel food-contact certification track)
- Gripper and tooling terminology and reference guidelines (standardized documentation supporting conformity files)
- Functional safety standards (IEC 62061, ISO 13849-1) and Performance Level/SIL determination
- Electrical and communication interface standards for tooling (NRTL and cybersecurity certification relevance)