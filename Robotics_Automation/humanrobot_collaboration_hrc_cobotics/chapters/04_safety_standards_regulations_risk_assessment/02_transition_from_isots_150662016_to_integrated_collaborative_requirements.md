## Transition from ISO/TS 15066:2016 to Integrated Collaborative Requirements

### Overview

ISO/TS 15066:2016 was, until 2025, the standalone technical specification supplementing ISO 10218-1/-2:2011 with detailed biomechanical limits and operational guidance specifically for collaborative robot applications. With the publication of ISO 10218-1:2025 and ISO 10218-2:2025 in February 2025, most of the former ISO/TS 15066 content has been normatively absorbed directly into ISO 10218-2:2025, eliminating the need for a separate technical specification and consolidating collaborative safety requirements into the primary standard text. This item covers the structural and practical implications of that transition for anyone whose existing compliance documentation, risk assessments, or engineering practice still references ISO/TS 15066 as a standalone document.

### Why the Transition Occurred

**Key Points**

- ISO/TS 15066 was originally published as a technical specification (TS) rather than a full international standard (IS), a status typically used for guidance material that supplements an existing standard while the underlying technical consensus is still maturing — its content was understood from the outset as a candidate for eventual full normative integration.
- Because human-robot collaboration relates to the application rather than to the robot in isolation, the ISO technical committee determined that most of ISO/TS 15066's requirements belonged structurally within ISO 10218-2 (the integrator-facing, application-level document) rather than remaining a separate cross-referenced specification.
- The broader 2025 revision cycle was driven by the need to reflect over a decade of technological and market developments since 2011 — including far more widespread deployment of collaborative applications — making it a natural point to fold the by-then well-established ISO/TS 15066 content into the core standard rather than continuing to maintain it as a satellite document.

### What Changed Structurally

#### Absorption Into ISO 10218-2:2025

**Key Points**

- Where appropriate, ISO/TS 15066:2016 content on the safety of collaborative robot applications has been incorporated into the ISO 10218 series, with the bulk of it now sitting within ISO 10218-2:2025 rather than ISO 10218-1.
- This absorption is reflected in ISO 10218-2:2025's substantial size increase — the document now runs roughly three times as many pages as its 2011 predecessor, with new sections such as risk assessment for contacts between moving parts of the robot application and operators representing material that previously lived in ISO/TS 15066's biomechanical and contact-force guidance.
- The formal ISO 10218-1:2025 document text explicitly states that safety functions enabling a collaborative task can be part of the robot, provided by a protective device, or a combination of both — language that generalizes the collaborative operation modes ISO/TS 15066 had previously described (safety-rated monitored stop, hand guiding, speed and separation monitoring, power and force limiting) into a more flexible, architecture-agnostic framework.

#### Terminology Shift: "Collaborative Robot" No Longer a Defined Hardware Category

**Key Points**

- A specific and consequential change: the terms "collaborative operation" and "collaborative robot" are deliberately not used in ISO 10218-1:2025 — only the application, not the robot alone, can be developed, verified, and validated as a collaborative application.
- This reframes what "cobot" means in a compliance context: under the prior ISO/TS 15066-supplemented framework, certain robots were often marketed and treated as inherently "collaborative" by design; under the 2025 framework, collaboration is a property that must be established and validated at the application level, regardless of how the underlying robot hardware is marketed.
- Practically, this means engineering and procurement documentation that previously referred to purchasing "a cobot" to satisfy collaborative safety requirements should now distinguish between the robot's manufacturer-assigned classification (Class I or Class II, a new ISO 10218-1:2025 concept) and the separate, application-specific collaborative validation performed under ISO 10218-2:2025.

#### Robot Classification as a New Prerequisite Layer

**Key Points**

- ISO 10218-1:2025 introduces a robot classification system, splitting industrial robots into Class I (very weak robots posing no significant hazard by reasonable assessment, subject to reduced control requirements, typically Performance Level b) and Class II (all other industrial robots, subject to stricter requirements) based on total mass per manipulator, maximum force per manipulator, and maximum speed.
- This classification did not exist under the 2011/ISO-TS-15066 framework and now sits logically "upstream" of the collaborative application requirements — a robot's class informs, but does not by itself satisfy, the collaborative safety functions still required at the application level under ISO 10218-2:2025.
- Many applications previously marketed simply as "cobots" may now fall under the stricter Class II category and require additional safety measures beyond what informal "cobot" branding had implied, meaning the classification step is a necessary addition to the transition, not merely a renaming of prior collaborative-mode distinctions.

#### Explicit Safety Function Classification Replacing Blanket Requirements

**Key Points**

- Under the 2011-era framework (with ISO/TS 15066 as a supplement), safety-related control functions were generally required to meet a blanket Performance Level d and Category 3 per ISO 13849-1; this blanket regulation has largely been abandoned in the 2025 editions.
- ISO 10218-2:2025 Annex C now lists nearly all conceivable safety functions of an industrial robot application and classifies each as Required (mandatory), Conditional (required if certain conditions are met), or Optional, assigning each a corresponding safety performance level individually rather than applying one uniform level across the board.
- For collaborative applications specifically, this means the operational modes historically described in ISO/TS 15066 (power and force limiting, speed and separation monitoring, hand guiding, and safety-rated monitored stop) now map onto specific entries within this Annex C classification structure rather than being described in a separate document's own section headings.

### Illustration: Document Structure Before and After the Transition (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Document Structure Before and After the Transition (svg_diagram)</text>

<text x="175" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">Before (2011 + TS)</text>

<rect x="60" y="70" width="230" height="45" fill="#9ca3af" stroke="#1f2937" stroke-width="2" />
<text x="175" y="97" text-anchor="middle" font-size="10" fill="black">ISO 10218-1:2011 (robot design)</text>
<rect x="60" y="125" width="230" height="45" fill="#9ca3af" stroke="#1f2937" stroke-width="2" />
<text x="175" y="152" text-anchor="middle" font-size="10" fill="black">ISO 10218-2:2011 (integration)</text>
<rect x="60" y="180" width="230" height="55" fill="#f59e0b" stroke="#1f2937" stroke-width="2" />
<text x="175" y="205" text-anchor="middle" font-size="10" fill="black">ISO/TS 15066:2016</text>
<text x="175" y="220" text-anchor="middle" font-size="9" fill="black">(separate collaborative TS)</text>

<text x="525" y="55" text-anchor="middle" font-size="12" font-weight="bold" fill="`#1f2937`">After (2025)</text>

<rect x="410" y="70" width="230" height="45" fill="#3b82f6" stroke="#1f2937" stroke-width="2" />
<text x="525" y="90" text-anchor="middle" font-size="10" fill="white">ISO 10218-1:2025</text>
<text x="525" y="103" text-anchor="middle" font-size="9" fill="white">robot design + Class I/II</text>
<rect x="410" y="125" width="230" height="110" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="525" y="150" text-anchor="middle" font-size="10" fill="white">ISO 10218-2:2025</text>
<text x="525" y="165" text-anchor="middle" font-size="9" fill="white">integration requirements</text>
<text x="525" y="180" text-anchor="middle" font-size="9" fill="white">+ Annex C safety functions</text>
<text x="525" y="195" text-anchor="middle" font-size="9" fill="white">+ absorbed collaborative</text>
<text x="525" y="208" text-anchor="middle" font-size="9" fill="white">force/pressure/contact reqs</text>
<text x="525" y="223" text-anchor="middle" font-size="9" fill="white">(formerly ISO/TS 15066)</text>
<path d="M 300 202 L 400 180" stroke="#1f2937" stroke-width="2" stroke-dasharray="5,3" marker-end="url(#a7)" />
<text x="350" y="270" text-anchor="middle" font-size="10" fill="#374151">Content merges into Part 2; TS retired as a separate reference</text>
</svg>

### Migration Process for Existing Compliance Documentation

```mermaid
flowchart TD
    A[Locate Existing Risk Assessments Citing ISO/TS 15066] --> B[Identify Specific TS 15066 Clauses Referenced]
    B --> C[Map Each Clause to Corresponding ISO 10218-2:2025 Section]
    C --> D{Robot Already Classified Under ISO 10218-1:2025?}
    D -- No --> E[Request Manufacturer Class I/II Documentation]
    D -- Yes --> F[Confirm Applicable Safety Functions via Annex C]
    E --> F
    F --> G{Application Still Meets Required Performance Levels?}
    G -- No --> H[Redesign Safety Functions to Meet New Annex C Assignment]
    G -- Yes --> I[Update Documentation to Cite ISO 10218-2:2025 Clauses]
    H --> I
    I --> J[Re-validate Application-Level Collaborative Status]
    J --> K[Retire Standalone ISO/TS 15066 References]
```

### Practical Example: Reframing a Legacy Collaborative Risk Assessment

Consider an integrator with an existing risk assessment for a pick-and-place cell, originally documented as compliant via "ISO 10218-1/-2:2011 with ISO/TS 15066:2016 power and force limiting," using a robot marketed by its manufacturer as a "cobot."

Under the transitioned framework, the same cell's documentation must now address three distinct, separately verifiable elements rather than one combined reference:

1. **Robot classification** — the manufacturer must supply the robot's Class I or Class II designation under ISO 10218-1:2025, determined via the standard's specified test methodology for maximum force per manipulator (for Class I candidates), rather than relying on the robot having previously been marketed as collaborative-capable.
2. **Application-level collaborative validation** — the specific power/force-limiting behavior at the tool center point, previously justified against ISO/TS 15066's biomechanical contact tables, must now be justified against the corresponding clauses within ISO 10218-2:2025, which has absorbed this content alongside expanded risk assessment requirements for contact between moving parts and operators.
3. **Annex C safety function check** — each individual safety function used in the cell (e.g., power and force limiting itself, plus any supplementary functions like Safely-Limited Speed) must be checked against its Required/Conditional/Optional status and assigned performance level in Annex C, rather than assumed to collectively satisfy a single blanket Performance Level d, Category 3 requirement.

The net effect is that a cell previously "compliant by robot selection" now requires the integrator to demonstrate compliance through a more granular, application-specific validation chain, even if the underlying robot hardware and physical safety behavior have not changed at all. [Inference: this procedural sequencing is a reasonable synthesis of how the classification, absorption, and Annex C changes interact for an existing installation, since search results describe each change individually rather than providing an official step-by-step migration procedure.]

### Trade-offs and Constraints

**Key Points**

- **Documentation currency vs. continuity:** Existing risk assessments citing ISO/TS 15066 directly are not automatically invalidated by the standard's retirement as a separate document, but they represent an increasing documentation-hygiene gap as auditors and customers increasingly expect citations to the current ISO 10218-2:2025 clauses instead.
- **Robot reclassification effort vs. hardware continuity:** A physically unchanged robot may require new classification paperwork from its manufacturer to be usable in a newly compliant application, even though no hardware modification has occurred — this administrative burden falls partly on manufacturers (to produce classification test data) and partly on integrators (to obtain and file it).
- **Granularity vs. simplicity:** The move from a single blanket performance level to a function-by-function Annex C classification improves precision and clarity but requires integrators to evaluate more individual safety functions per application than the prior simpler (if less precise) blanket requirement.
- **Terminology precision vs. established practice:** Dropping "collaborative robot" as a defined term in favor of "collaborative application" is a more accurate reflection of where collaborative safety actually resides, but requires retraining internal teams and updating vendor communication that has used "cobot" as shorthand for a hardware category for over a decade.

### Related Topics / Next Steps

- ISO 10218-1:2025 and ISO 10218-2:2025 Overview (parent standard structure)
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Robot Classification (Class I / Class II) Test Methodology for Maximum Force
- Power and Force Limiting as an Application-Level Safety Function
- Speed and Separation Monitoring and Safety-Rated Monitored Stop Under the New Framework
- Migrating Legacy Risk Assessments to Current Standard Citations
- Cybersecurity Requirements as a New Addition to Industrial Robot Safety Standards