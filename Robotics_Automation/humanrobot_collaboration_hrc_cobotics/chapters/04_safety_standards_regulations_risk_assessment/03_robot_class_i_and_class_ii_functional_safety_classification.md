## Robot Class I and Class II Functional Safety Classification

### Overview

ISO 10218-1:2025 introduces a formal two-tier classification system for industrial robots — Class I and Class II — that did not exist in the 2011 edition. This classification determines the baseline functional safety requirements a robot manufacturer must satisfy, based on measurable physical parameters rather than marketing category or intended application. It sits structurally "upstream" of the application-level collaborative safety requirements found in ISO 10218-2:2025: a robot's class informs which manufacturer-level safety architecture is required, but does not by itself determine whether a given deployed application qualifies as collaborative.

### Classification Thresholds

**Key Points**

- Class I covers robots with a maximum total manipulator mass of 10 kg, a maximum achievable force per manipulator (FMPM) of 50 N or less, and a tool center point speed of 250 mm/s or less.
- All robots exceeding any of these three threshold values fall under Class II by default — meaning Class II is effectively the catch-all category, not a separately defined positive criterion.
- Because the classification is defined by three independent parameters (mass, force, speed) rather than a single composite score, a robot need only exceed one of the three thresholds to fall into Class II, even if the other two parameters would independently qualify it for Class I.

$$\text{Class I} \iff \left(m_{manipulator} \leq 10\ \text{kg}\right) \land \left(F_{MPM} \leq 50\ \text{N}\right) \land \left(v_{TCP} \leq 250\ \text{mm/s}\right)$$

Failure of any single conjunct places the robot in Class II.

### Rationale for the Classification System

**Key Points**

- The classification exists to align required functional safety rigor with actual hazard potential: Class I robots, by virtue of their low mass, force, and speed ceilings, are expected to pose a lower inherent hazard to operators even before any application-specific safeguarding is considered.
- Class II robots — described as covering the vast majority of industrial robots in the market — are subject to the stricter requirements historically associated with industrial robot safety, reflecting their wider capability envelope and correspondingly greater potential for harm.
- This is a shift from the 2011 edition's largely uniform treatment of all industrial robots under a single safety architecture; the 2025 classification allows manufacturers of genuinely low-hazard robots to satisfy a reduced set of control requirements, typically Performance Level b rather than the higher levels expected of Class II robots.

### Test Methodology for Class I Qualification

**Key Points**

- ISO 10218-1:2025 does not permit a manufacturer to simply assert Class I status based on design intent — it specifies an explicit test methodology, described in Annex E of the standard, to determine and verify the maximum achievable force per manipulator for candidate Class I robots.
- This represents one of the standard's stated main changes: a formal, testable procedure for the force parameter specifically, since force output under fault or worst-case control conditions is not always self-evident from a robot's nominal operating specifications alone.
- The existence of a dedicated test methodology means Class I classification is an empirically validated, documented manufacturer claim rather than a qualitative design assessment — integrators and auditors evaluating a robot's classification should expect to see this test data as supporting documentation rather than relying on datasheet claims alone. [Inference: this documentation expectation is a reasonable practical consequence of the test methodology's existence, though the exact form of the required test report was not detailed in the material reviewed.]

### Relationship to Functional Safety Requirements

**Key Points**

- Class I robots are subject to much lower requirements than Class II robots, consistent with their reduced hazard profile — this includes the associated safety-related control function performance levels, typically Performance Level b for Class I versus the higher levels expected for Class II.
- This class-driven baseline is distinct from, and sits alongside, the more granular Annex C safety function classification in ISO 10218-2:2025 (Required/Conditional/Optional per function), which governs application-level integration decisions. A robot's class affects which manufacturer-provided functional safety architecture is available and expected, while Annex C governs which of those functions must actually be deployed and validated in a specific application.
- The standard also allows deviation from default performance levels through a comprehensive risk assessment — meaning class assignment establishes a default expectation rather than an absolutely fixed, non-negotiable requirement, provided the deviation is justified through the risk assessment procedures described in ISO 10218-2:2025.

### Interaction with Collaborative Application Status

**Key Points**

- Robot classification (Class I/II) and collaborative application status are distinct, non-interchangeable concepts under the 2025 framework: ISO 10218-1:2025 deliberately does not use the terms "collaborative operation" or "collaborative robot" — only the application, not the robot alone, can be validated as collaborative.
- A Class I robot's low mass/force/speed profile may make it easier to qualify a downstream application as collaborative under ISO 10218-2:2025's power and force limiting provisions, but Class I status alone does not constitute collaborative certification — the application-level risk assessment and validation under ISO 10218-2 must still be performed independently.
- Conversely, many robots previously marketed simply as "cobots" prior to 2025 may, once tested against the Class I thresholds, be found to actually fall under Class II — since the 10 kg / 50 N / 250 mm/s thresholds are restrictive relative to the mass and speed capabilities of many commercially available collaborative-marketed arms, particularly at their rated payload and speed extremes rather than at reduced-speed operating points.

### Illustration: Class I / Class II Decision Boundary (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 340">
<text x="350" y="25" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Class I / Class II Decision Boundary (svg_diagram)</text>
<rect x="60" y="60" width="580" height="90" fill="#e5e7eb" stroke="#1f2937" stroke-width="1.5" />
<text x="350" y="80" text-anchor="middle" font-size="12" font-weight="bold" fill="#1f2937">Three Independent Threshold Checks</text>
<rect x="80" y="95" width="160" height="40" fill="#3b82f6" stroke="#1f2937" stroke-width="1.5" />
<text x="160" y="112" text-anchor="middle" font-size="10" fill="white">Manipulator Mass</text>
<text x="160" y="126" text-anchor="middle" font-size="10" fill="white">≤ 10 kg</text>
<rect x="270" y="95" width="160" height="40" fill="#3b82f6" stroke="#1f2937" stroke-width="1.5" />
<text x="350" y="112" text-anchor="middle" font-size="10" fill="white">Max Force (FMPM)</text>
<text x="350" y="126" text-anchor="middle" font-size="10" fill="white">≤ 50 N</text>
<rect x="460" y="95" width="160" height="40" fill="#3b82f6" stroke="#1f2937" stroke-width="1.5" />
<text x="540" y="112" text-anchor="middle" font-size="10" fill="white">TCP Speed</text>
<text x="540" y="126" text-anchor="middle" font-size="10" fill="white">≤ 250 mm/s</text>
<path d="M 160 135 L 300 190" stroke="#1f2937" stroke-width="1.5" marker-end="url(#a8)" />
<path d="M 350 135 L 320 190" stroke="#1f2937" stroke-width="1.5" marker-end="url(#a8)" />
<path d="M 540 135 L 340 190" stroke="#1f2937" stroke-width="1.5" marker-end="url(#a8)" />
<path d="M 320 190 L 200 220 L 200 260" fill="none" stroke="#1f2937" stroke-width="1.5" />
<path d="M 320 190 L 500 220 L 500 260" fill="none" stroke="#1f2937" stroke-width="1.5" />
<text x="320" y="200" text-anchor="middle" font-size="10" fill="black">ALL pass?</text>
<rect x="120" y="260" width="160" height="50" fill="#10b981" stroke="#1f2937" stroke-width="2" />
<text x="200" y="282" text-anchor="middle" font-size="11" fill="white">Class I</text>
<text x="200" y="297" text-anchor="middle" font-size="9" fill="white">reduced requirements, typ. PL b</text>
<rect x="420" y="260" width="160" height="50" fill="#ef4444" stroke="#1f2937" stroke-width="2" />
<text x="500" y="282" text-anchor="middle" font-size="11" fill="white">Class II</text>
<text x="500" y="297" text-anchor="middle" font-size="9" fill="white">stricter requirements</text>

<text x="200" y="245" text-anchor="middle" font-size="9" fill="`#065f46`">Yes (all 3 pass)</text>

<text x="500" y="245" text-anchor="middle" font-size="9" fill="`#991b1b`">No (any 1 fails)</text>

</svg>

### Classification and Validation Process Flow

```mermaid
flowchart TD
    A[Manufacturer Defines Candidate Robot Design] --> B[Measure Total Manipulator Mass]
    A --> C[Run Annex E Test Methodology for Max Force per Manipulator]
    A --> D[Measure Maximum Tool Center Point Speed]
    B --> E{Mass <= 10 kg?}
    C --> F{FMPM <= 50 N?}
    D --> G{TCP Speed <= 250 mm/s?}
    E --> H{All Three Conditions Met?}
    F --> H
    G --> H
    H -- Yes --> I[Classify as Class I]
    H -- No --> J[Classify as Class II]
    I --> K[Apply Reduced Control Requirements, typ. PL b]
    J --> L[Apply Standard Class II Requirements]
    K --> M[Document Classification with Annex E Test Data]
    L --> M
    M --> N[Provide Classification to Integrator for ISO 10218-2:2025 Application Design]
```

### Practical Example: Evaluating a Candidate Robot Against Class I Thresholds

Consider a small collaborative-marketed arm with the following manufacturer-published specifications: 8 kg total manipulator mass, rated maximum TCP speed of 1000 mm/s (full speed), and a measured maximum achievable force per manipulator (per Annex E methodology) of 65 N under worst-case control fault conditions.

Checking against the three Class I thresholds:

| Parameter | Value | Threshold | Pass? |
| --- | --- | --- | --- |
| Manipulator mass | 8 kg | ≤ 10 kg | Yes |
| Max force per manipulator | 65 N | ≤ 50 N | No |
| TCP speed (rated) | 1000 mm/s | ≤ 250 mm/s | No |

Because two of the three conditions fail (force and speed both exceed the Class I thresholds at the robot's rated operating envelope), this robot is classified as Class II despite passing the mass criterion and despite being marketed with "collaborative" capability. This illustrates the earlier point that formal Class I status is considerably more restrictive than general "cobot" marketing has historically implied — many cobots operating at their full rated speed will fail the 250 mm/s threshold specifically, even if their force output at reduced speed might separately satisfy application-level power and force limiting under ISO 10218-2:2025. [Inference: the specific numeric values used in this worked example are illustrative and constructed for the calculation, not sourced from a real named robot's actual certified test data.]

### Trade-offs and Constraints

**Key Points**

- **Restrictiveness vs. clarity:** The three-parameter, all-must-pass structure of Class I gives a clear, testable boundary but is restrictive enough that many robots informally considered "small and safe" will still land in Class II once measured against all three criteria simultaneously.
- **Reduced requirements vs. still-mandatory risk assessment:** Class I status reduces the default control performance level requirement but does not eliminate the need for risk assessment; deviation from default performance levels (in either direction) is still permitted only through the comprehensive risk assessment process described in ISO 10218-2:2025.
- **Manufacturer test burden vs. market differentiation:** Performing and documenting the Annex E test methodology adds a validation cost for manufacturers seeking Class I designation, but the resulting classification can be a meaningful market differentiator for genuinely low-hazard robot products.
- **Static thresholds vs. evolving robot capability:** Because the Class I thresholds are fixed numeric values, they create a durable target that will not automatically expand as robot technology advances, meaning the proportion of the market qualifying for Class I is determined by the standard's fixed criteria rather than by relative technological progress at any given time.

### Related Topics / Next Steps

- ISO 10218-1:2025 and ISO 10218-2:2025 Overview (parent standard structure)
- Transition from ISO/TS 15066:2016 to Integrated Collaborative Requirements
- ISO 10218-2:2025 Annex C: Required, Conditional, and Optional Safety Functions
- Performance Level and Category Assignment per ISO 13849-1
- Comprehensive Risk Assessment Procedures for Deviating from Default Performance Levels
- Power and Force Limiting as an Application-Level Safety Function
- Cybersecurity Requirements for Class I vs. Class II Robot Controllers