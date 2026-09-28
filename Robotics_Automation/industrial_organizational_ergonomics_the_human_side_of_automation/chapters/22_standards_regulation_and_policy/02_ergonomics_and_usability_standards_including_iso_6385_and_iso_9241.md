## Ergonomics and Usability Standards Including ISO 6385 and ISO 9241


### Overview

Ergonomics and usability standards provide internationally recognized technical specifications and guidance documents governing the design of work systems, products, and human-computer interfaces to align with documented human physical, cognitive, and perceptual capabilities. Within industrial and organizational ergonomics, these standards serve a distinct function from occupational safety and health regulation: while OSH regulation establishes legally enforceable minimum protections, ergonomics and usability standards (predominantly published by the International Organization for Standardization, ISO) typically function as voluntary technical consensus documents that establish design good-practice benchmarks, which may or may not be legally referenced or incorporated into binding regulation depending on jurisdiction and context.

Two standards families are particularly foundational to this domain: **ISO 6385**, which establishes overarching ergonomic principles for the design of work systems, and **ISO 9241**, a multi-part standard series addressing ergonomics of human-system interaction, most widely known for its foundational usability definition. Understanding both the content and the legal/practical status of these standards is essential for practitioners translating ergonomic science into applied design and organizational practice.

### Key Points

- **ISO 6385 — "Ergonomics principles in the design of work systems"**: This standard provides a general framework and set of principles for applying ergonomics to the design of entire work systems (not just individual products or interfaces), covering the interaction between workers, work equipment, and the work environment, and is frequently treated as a foundational reference standard that other more specific ergonomics standards build upon.
- **ISO 9241 as a multi-part standard series**: Rather than a single document, ISO 9241 is organized as a series of parts addressing different aspects of ergonomics of human-system interaction — including general principles, interaction principles, and specific guidance for particular interface types — with different parts published and revised on independent timelines.
- **ISO 9241-11 and the foundational usability definition**: Part 11 of the ISO 9241 series is widely cited as the standard source for the formal definition of usability as the *effectiveness*, *efficiency*, and *satisfaction* with which specified users achieve specified goals in a specified context of use — this three-component definition underlies much subsequent usability research, testing methodology, and product design practice across the human factors and UX fields.
- **Standards as voluntary consensus documents, not automatically binding law**: Unlike OSH regulation, ISO ergonomics/usability standards generally derive their authority from industry consensus and professional recognition rather than direct statutory force; however, they frequently become practically binding through contractual reference (procurement specifications), incorporation into other binding regulations, or use as an evidentiary benchmark in legal/regulatory contexts (e.g., informing general-duty-type determinations).
- **Complementary rather than overlapping scope**: ISO 6385 addresses the broader work-system level (organizational, environmental, task-design factors), while ISO 9241's usability-focused parts address the more specific human-computer/human-system interaction level — the two standards families are commonly applied together, with ISO 6385 informing overall work-system design and ISO 9241 informing the specific interfaces and interaction elements within that system.
- **Relevance to automation and digital interface design**: As automation, AI decision-support, and human-machine interfaces have proliferated (directly connecting to earlier syllabus material on cyber-physical systems, smart factory architectures, and AR/XR applications), ISO 9241's usability and human-system interaction principles have become increasingly applied to the design of supervisory control interfaces, dashboards, and automation status displays, extending usability standards' traditional software/product-design origins into industrial automation interface contexts.
- **Standards evolution and revision cycles**: Both ISO 6385 and the ISO 9241 series undergo periodic review and revision (following ISO's standard maintenance cycle), meaning practitioners should verify they are referencing the current edition of any specific part, since substantive content, terminology, and even the usability definition's precise wording have been refined across revisions over time. [Unverified — specific current edition years, revision status, and exact wording of individual ISO 9241 parts should be verified directly against current ISO publications, as this changes over time and specific part numbering/scope has evolved across the series' history.]

### Comparative Overview: ISO 6385 vs. ISO 9241

| Dimension | ISO 6385 | ISO 9241 (series) |
| --- | --- | --- |
| **Full scope title focus** | Ergonomics principles in the design of work systems | Ergonomics of human-system interaction |
| **Level of analysis** | Whole work system (tasks, equipment, environment, organization) | Human-system/human-computer interaction specifically |
| **Structure** | Single foundational standard | Multi-part series covering general principles through specific interface guidance |
| **Best-known contribution** | General work-system design principles | Part 11's effectiveness/efficiency/satisfaction usability definition |
| **Typical application context** | Overall workplace, task, and job design | Software, digital interfaces, dashboards, human-machine interaction design |

### Relationship Between Work-System and Interaction-Level Standards

```mermaid
flowchart TD
    A[Overall Work System Design] --> B[ISO 6385 Principles Applied]
    B --> B1[Task Design and Allocation]
    B --> B2[Work Environment Factors]
    B --> B3[Organizational and Job Design Factors]
    B --> B4[Worker-Equipment-Environment Interaction]

    B4 --> C[Specific Human-System Interfaces Within That Work System]
    C --> D[ISO 9241 Series Applied]
    D --> D1[General Ergonomic Principles - Interaction Design]
    D --> D2[Part 11: Usability Definition - Effectiveness/Efficiency/Satisfaction]
    D --> D3[Interface-Specific Guidance - Displays, Controls, Dialogue Principles]

    D2 --> E[Usability Testing and Evaluation Methodology]
    D3 --> F[Interface/Dashboard/Control Design Practice]

    E --> G[Applied to Automation Interfaces - Supervisory Control, Dashboards]
    F --> G

    G --> H{Standards Referenced in Procurement/Contract or Regulatory Context?}
    H -->|Yes| I[Practically Binding via Contractual/Regulatory Incorporation]
    H -->|No| J[Voluntary Consensus Guidance - Good Practice Benchmark]
```

### The Usability Triad (ISO 9241-11)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 700 360">
<text x="350" y="30" text-anchor="middle" font-size="17" font-weight="bold" fill="#1a1a1a">ISO 9241-11 Usability Definition (svg_diagram)</text>
<circle cx="230" cy="180" r="90" fill="#e3f2fd" opacity="0.6" stroke="#1565c0" stroke-width="2" />
<text x="230" y="160" text-anchor="middle" font-size="13" font-weight="bold" fill="#1565c0">Effectiveness</text>
<text x="230" y="180" text-anchor="middle" font-size="9" fill="#1565c0">Accuracy and completeness</text>
<text x="230" y="195" text-anchor="middle" font-size="9" fill="#1565c0">of goal achievement</text>
<circle cx="470" cy="180" r="90" fill="#fff3e0" opacity="0.6" stroke="#e65100" stroke-width="2" />
<text x="470" y="160" text-anchor="middle" font-size="13" font-weight="bold" fill="#e65100">Efficiency</text>
<text x="470" y="180" text-anchor="middle" font-size="9" fill="#e65100">Resources expended relative</text>
<text x="470" y="195" text-anchor="middle" font-size="9" fill="#e65100">to accuracy/completeness</text>
<circle cx="350" cy="290" r="90" fill="#e8f5e9" opacity="0.6" stroke="#2e7d32" stroke-width="2" />
<text x="350" y="315" text-anchor="middle" font-size="13" font-weight="bold" fill="#2e7d32">Satisfaction</text>
<text x="350" y="335" text-anchor="middle" font-size="9" fill="#2e7d32">Freedom from discomfort,</text>
<text x="350" y="350" text-anchor="middle" font-size="9" fill="#2e7d32">positive attitude toward use</text>

<text x="350" y="100" text-anchor="middle" font-size="12" font-weight="bold" fill="#333">Usability</text>

<text x="350" y="118" text-anchor="middle" font-size="10" fill="#555">achieved jointly, for specified users,</text>

<text x="350" y="132" text-anchor="middle" font-size="10" fill="#555">goals, and context of use</text>

</svg>

### Example: Applying ISO 6385 and ISO 9241 to a Smart Factory Supervisory Dashboard

**Scenario**: An organization designing a supervisory control dashboard for a smart factory cell (connecting to earlier syllabus material on smart factory architectures and CPS) seeks to ground the design in recognized ergonomics and usability standards rather than ad hoc design conventions.

**Work-system level application (ISO 6385)**: Before designing the dashboard interface itself, the design team applies ISO 6385-informed work-system analysis — examining how the dashboard fits within the broader task structure (what decisions the operator must make, what other equipment and information sources exist in the work environment, how the dashboard interacts with physical workstation layout) rather than treating interface design as an isolated software problem.

**Interaction-level application (ISO 9241)**: Within that work-system context, the specific dashboard interface is then designed and evaluated against ISO 9241 principles, with usability testing structured around the Part 11 triad — effectiveness (do operators correctly identify anomalies using the dashboard), efficiency (how much time/effort is required to reach correct decisions), and satisfaction (operator-reported comfort and confidence using the interface).

**Context-of-use specification**: Consistent with the Part 11 definition's emphasis on *specified* users, goals, and context, the design team explicitly documents the intended user population (experienced line supervisors, not novice operators), the specific goals the dashboard must support (anomaly detection, not full process control), and the context of use (control room environment, not mobile field use) — recognizing that usability is not an absolute interface property but is defined relative to this specified combination.

**Standards status clarification**: The organization notes internally that neither standard is automatically legally binding in their jurisdiction absent specific regulatory incorporation, but references both as the recognized professional consensus benchmark for their design documentation and quality assurance process, and to support a defensible design-adequacy position should the interface later be scrutinized in an incident investigation.

**Iterative evaluation**: Usability testing results are fed back into interface refinement, explicitly tied to the three Part 11 usability components rather than a generic "user feedback" process, allowing the team to distinguish whether observed problems stem from effectiveness failures (wrong decisions made), efficiency failures (correct decisions taking too long), or satisfaction failures (correct, timely decisions but high reported discomfort or distrust).

### Common Pitfalls

- **Treating "usability" as a vague, purely subjective quality**: Using the term informally to mean generic "user-friendliness" without grounding evaluation in the formal effectiveness/efficiency/satisfaction structure the standard provides, which weakens both design rigor and the ability to diagnose specific interface problems.
- **Applying ISO 9241 in isolation from work-system context**: Optimizing an interface's usability in isolation without ISO 6385-informed consideration of the broader work system it operates within can produce a locally usable interface that nonetheless fails within its actual operational context (e.g., poor fit with physical workstation layout or task sequencing).
- **Assuming standard reference automatically confers legal compliance**: Treating adherence to a voluntary consensus standard as automatically satisfying all applicable legal/regulatory obligations, when the standard's legal status depends on jurisdiction-specific regulatory incorporation or contractual reference rather than being inherently binding.
- **Neglecting the "specified" qualifier in the usability definition**: Evaluating or claiming usability without clearly specifying the actual user population, goals, and context of use, when the standard's definition is explicitly relative to those specified parameters rather than an absolute interface property.
- **Referencing outdated standard editions**: Citing standard content or definitions from an older edition without verifying against the current published version, given that both standards families undergo periodic revision that can meaningfully change specific content or terminology.

### Related Topics

- Occupational safety and health regulations
- Digital human models and postural risk assessment tools
- Extended reality applications in industrial ergonomics
- Smart factory architectures
- Cognitive load in digital communication tools
- Human-in-the-loop vs. human-on-the-loop supervisory configurations
- Standards bodies and technical safety standards (ISO, ANSI, ASTM)