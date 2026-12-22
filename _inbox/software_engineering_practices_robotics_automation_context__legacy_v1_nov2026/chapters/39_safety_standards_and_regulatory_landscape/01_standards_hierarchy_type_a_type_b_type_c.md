## Standards Hierarchy (Type A, Type B, Type C)


### Overview

Machinery and robotics safety standards are organized in a three-tier hierarchy so that general safety principles are written once and reused, while machine-specific requirements are written only for the machine families that need them. The tiers are:

- **Type A (basic safety standards):** concepts, terminology, and design principles applicable to all machinery.
- **Type B (generic safety standards):** requirements on one safety aspect or one type of safeguard that can be used across a wide range of machinery. Type B splits into **B1** (safety aspects) and **B2** (safeguards).
- **Type C (machine safety standards):** detailed requirements for a specific machine or machine family.

This structure is defined in ISO 12100 and followed by ISO and CEN standards for machinery safety, and it underpins how manufacturers and integrators select standards, how conformity is demonstrated under machinery legislation, and how conflicts between standards are resolved. For robotics, the hierarchy determines how a cobot cell, an autonomous mobile robot (AMR), or a mobile manipulator is mapped onto standards such as ISO 12100 (A), ISO 13849-1 (B1), ISO 14119 (B2), and ISO 10218 or ISO 3691-4 (C).

This topic covers the definition and purpose of each type, precedence rules, the legal role of harmonised standards, example standards and their typical classification, robotics-specific stacks, functional safety interplay, a selection workflow with code, documentation practice, and common pitfalls.

### Terminology

**Key Points**

- **Machinery safety standard:** a consensus document (ISO, IEC, CEN, CENELEC, or national bodies) giving technical requirements and verification methods for machinery safety.
- **Risk assessment:** the process of combining hazard identification, risk estimation, and risk evaluation. Risk is a function of the severity of harm and the probability of its occurrence:

$$Risk = f(S, P)$$

where $P$ comprises exposure of persons to the hazard, occurrence of the hazardous event, and the possibility to avoid or limit harm.

- **Risk reduction (three-step method in ISO 12100):** (1) inherently safe design measures, (2) safeguarding and complementary protective measures, (3) information for use. Each step is applied in that order of priority.
- **Safeguard:** a guard or protective device that reduces risk (for example, a fixed guard, interlocked guard, light curtain, or laser scanner).
- **Harmonised standard:** a European standard developed by CEN or CENELEC on the basis of a Commission standardisation request and cited in the Official Journal of the European Union. Applying it gives a presumption of conformity with the corresponding legal requirements.
- **Presumption of conformity:** a legal mechanism under which a product built to a harmonised standard is presumed to meet the essential requirements that the standard covers. It is not a mandate, and manufacturers may demonstrate conformity by other means.
- **Essential Health and Safety Requirements (EHSRs):** the legally binding safety objectives in the EU machinery legislation. They state goals, not technical solutions.
- **Normative reference:** a document cited in a standard in such a way that its content forms part of the requirements. Normative references create dependency chains between tiers.
- **Technical Specification (TS) / Technical Report (TR):** ISO and IEC deliverables with lower normative status than an International Standard. A TS may provide requirements where consensus for a full standard is not yet reached, and a TR provides guidance or data.

### The Three Types

#### Type A: basic safety standards

Type A standards give basic concepts, terminology, and design principles that apply to all machinery.

| Aspect | Detail |
| --- | --- |
| Principal example | ISO 12100 (EN ISO 12100): general principles for design, risk assessment, and risk reduction |
| Supporting documents | ISO/TR 14121-2 (practical guidance and examples of risk assessment methods), a technical report that supports ISO 12100; ISO/IEC Guide 51 (guidelines for including safety aspects in standards) |
| Content | Terminology, hazard categories, risk assessment process, the three-step risk reduction method, residual risk and information for use |
| Audience | Machine designers, integrators, and standards writers |
| Use in practice | Provides the method for the risk assessment that justifies every later design choice, and the vocabulary that Type B and Type C standards use |

Type A standards do not prescribe specific safeguards or numerical limits for a particular machine. They tell the user how to think about risk and how to organize the reduction of it.

#### Type B: generic safety standards

Type B standards address either one safety aspect or one type of safeguard that can be used across many types of machinery.

**Type B1: particular safety aspects**

| Example standard | Aspect covered (typical classification; confirm in the standard's own introduction) |
| --- | --- |
| ISO 13849-1 / ISO 13849-2 | Safety-related parts of control systems: design principles (Performance Level, categories) and validation |
| IEC 62061 | Functional safety of safety-related control systems (Safety Integrity Level based approach) |
| IEC 60204-1 | Electrical equipment of machines |
| ISO 13857 | Safety distances to prevent hazard zones being reached by upper and lower limbs |
| ISO 13855 | Positioning of safeguards with respect to approach speeds of parts of the human body |
| ISO 13854 | Minimum gaps to avoid crushing of parts of the human body |
| ISO 14118 | Prevention of unexpected start-up |
| ISO 11200 series, ISO 4871 | Noise emission measurement and declaration |

**Type B2: safeguards**

| Example standard | Safeguard covered (typical classification; confirm in the standard's own introduction) |
| --- | --- |
| ISO 14119 | Interlocking devices associated with guards: principles for design and selection |
| ISO 14120 | Guards: general requirements for design and construction |
| ISO 13851 | Two-hand control devices |
| IEC 61496 series | Electro-sensitive protective equipment (light curtains, and in part 3 laser scanners) |
| ISO 13856 series | Pressure-sensitive protective devices (mats, edges, bumpers) |
| ISO 13850 | Emergency stop function: principles for design |

[Unverified] The B1 versus B2 sub-classification of an individual standard is occasionally stated differently in secondary sources, so the type declared in the standard's introduction is the authoritative reference.

#### Type C: machine safety standards

Type C standards deal with detailed safety requirements for a particular machine or group of machines. They are written by technical committees that know the specific hazards, operating modes, and practical safeguards for that machine family, and they build on Type A and Type B content by reference.

| Example standard | Machine family |
| --- | --- |
| ISO 10218-1 | Industrial robots: requirements for the robot |
| ISO 10218-2 | Industrial robots: requirements for robot systems, integration, and installation |
| ISO/TS 15066 | Collaborative robot systems (technical specification supplementing ISO 10218) |
| ISO 3691-4 | Driverless industrial trucks and their systems |
| ISO 13482 | Personal care robots (mobile servant, physical assistant, person carrier) |
| ISO 17757 | Autonomous machine systems for earth-moving and mining machinery |
| ISO 16092 series | Machine tools: presses |
| EN 415 series | Packaging machines |
| ANSI/A3 R15.06 | US national adoption of ISO 10218 with national additions |
| ANSI/A3 R15.08 series | US standard for industrial mobile robots |

[Unverified] ISO 10218-1 and ISO 10218-2 were published in revised 2025 editions, replacing the 2011 editions. The 2025 editions are reported to restructure requirements and to absorb the collaborative operation content that was previously in ISO/TS 15066, but the exact content, transition arrangements, and harmonisation status should be confirmed against the current editions and the current list of harmonised standards.

### Hierarchy Diagram

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 740 360" width="740" height="360" font-family="sans-serif" font-size="12">

<text x="20" y="22" font-size="15" font-weight="bold" fill="currentColor">Machinery Safety Standards Hierarchy (svg_diagram)</text>

<rect x="220" y="45" width="300" height="70" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="370" y="68" text-anchor="middle" font-weight="bold" fill="currentColor">Type A: basic safety standards</text>

<text x="370" y="86" text-anchor="middle" fill="currentColor">ISO 12100 (risk assessment and reduction)</text>

<text x="370" y="103" text-anchor="middle" fill="currentColor">Applies to all machinery</text>

<text x="370" y="140" text-anchor="middle" font-weight="bold" fill="currentColor">Type B: generic safety standards</text>

<rect x="135" y="150" width="230" height="75" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="250" y="172" text-anchor="middle" font-weight="bold" fill="currentColor">B1: safety aspects</text>

<text x="250" y="190" text-anchor="middle" fill="currentColor">ISO 13849-1, IEC 62061,</text>

<text x="250" y="207" text-anchor="middle" fill="currentColor">ISO 13857, IEC 60204-1</text>

<rect x="375" y="150" width="230" height="75" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="490" y="172" text-anchor="middle" font-weight="bold" fill="currentColor">B2: safeguards</text>

<text x="490" y="190" text-anchor="middle" fill="currentColor">ISO 14119, ISO 14120,</text>

<text x="490" y="207" text-anchor="middle" fill="currentColor">ISO 13851, IEC 61496</text>

<rect x="70" y="245" width="600" height="75" fill="none" stroke="currentColor" stroke-width="1.5" />

<text x="370" y="268" text-anchor="middle" font-weight="bold" fill="currentColor">Type C: machine safety standards</text>

<text x="370" y="286" text-anchor="middle" fill="currentColor">ISO 10218-1/-2 (industrial robots), ISO 3691-4 (driverless trucks)</text>

<text x="370" y="303" text-anchor="middle" fill="currentColor">ISO 13482 (personal care robots)</text>

<line x1="35" y1="320" x2="35" y2="45" stroke="currentColor" stroke-width="1.5" marker-end="url(#sh-arr)" />

<text x="10" y="345" fill="currentColor">More general</text>

<line x1="705" y1="45" x2="705" y2="320" stroke="currentColor" stroke-width="1.5" marker-end="url(#sh-arr)" />

<text x="730" y="345" text-anchor="end" fill="currentColor">Higher precedence on conflict</text>

</svg>

**Reading the diagram:** content flows from general (Type A) to specific (Type C). Type C standards cite Type B and Type A content, add machine-specific requirements, and take precedence where they deliberately differ.

### Precedence and Application Rules

The precedence rule is stated in the introduction of ISO 12100 and in Type B and Type C standards. In paraphrase:

- Where a Type C standard exists and covers the machine and its hazards, the machine should be designed according to that Type C standard.
- If a provision of a Type C standard differs from a provision in a Type A or Type B standard, the Type C provision takes precedence, provided the Type C standard was produced taking the relevant hazards into account.
- Where no Type C standard exists, or the Type C standard does not cover a hazard, the designer uses Type A (the risk assessment method) to identify and evaluate the hazards and selects applicable Type B standards to reduce them.
- Type B standards are not mandatory in themselves. They are used where a Type C standard references them, or where the designer chooses them to implement a risk reduction measure.

```mermaid
flowchart TD
    S["Define machine, intended use, and foreseeable misuse"] --> Q1{"Type C standard exists for this machine type?"}
    Q1 -->|"Yes"| C1["Apply Type C and its normative references"]
    Q1 -->|"No"| R1["Perform risk assessment per Type A and select Type B standards"]
    C1 --> Q2{"Hazards or modes outside the Type C scope?"}
    Q2 -->|"Yes"| R1
    Q2 -->|"No"| V["Verify and validate against selected standards"]
    R1 --> V
    V --> D["Record in technical file and declaration of conformity"]
```

**Practical consequences**

- **Scope matching matters.** A Type C standard applies only to the machine family within its scope clause. A mobile manipulator (an arm on a mobile base) may fall partly within the scope of an industrial robot standard and partly within a mobile platform standard, with neither fully covering the combination.
- **Risk assessment is still required.** Applying a Type C standard does not remove the need to assess hazards not addressed by it, such as site-specific hazards, unusual tools, or novel combinations.
- **Deviation needs justification.** When a design departs from a Type C requirement, the departure is documented with an equivalent-safety argument, and for harmonised standards the presumption of conformity for the affected requirement may be lost.
- **Edition control.** Standards cite other documents with dated or undated references. The edition combination used must be recorded, because requirements and numerical values change between editions.

### Legal Context: Presumption of Conformity

#### European Union

| Item | Detail |
| --- | --- |
| Current law | Machinery Directive 2006/42/EC |
| Successor | Regulation (EU) 2023/1230 on machinery, which repeals the Directive and applies from 20 January 2027 |
| Safety objectives | Essential Health and Safety Requirements in Annex I of the Directive; the Regulation has an equivalent annex with expanded content (for example, requirements relating to protection against corruption and to machinery with self-evolving behaviour) |
| Standards role | Harmonised standards cited in the Official Journal give presumption of conformity for the requirements they address |
| Annex ZA | Each harmonised European standard (EN or EN ISO) includes an informative annex linking its clauses to the legal requirements it covers |
| Conformity assessment | Self-assessment (internal production control) is available for most machinery. [Inference] For the categories of machinery listed as higher risk in the legislation, third-party involvement is required unless harmonised standards covering all relevant requirements are fully applied, and the list and its conditions changed in the Regulation, so confirm the current annex and conditions |

```mermaid
flowchart TD
    L["Legislation: Machinery Directive 2006/42/EC, Regulation (EU) 2023/1230"] --> E["Essential Health and Safety Requirements"]
    E --> H["Harmonised standards cited in the Official Journal"]
    H --> TC["Type C standards"]
    H --> TB["Type B standards"]
    H --> TA["Type A standard: EN ISO 12100"]
    TC --> P["Presumption of conformity for the requirements covered"]
    TB --> P
    TA --> P
    P --> DoC["EU declaration of conformity and technical file"]
```

**Important limits of the presumption**

- It applies only to the requirements that the standard's Annex ZA lists as covered. Clauses or topics outside that coverage give no presumption.
- It applies only to standards, and editions, that are cited in the Official Journal. A newer edition may be better technically but not yet cited, and an older cited edition may be superseded. Consult the current list at the time of conformity assessment.
- A Type A or Type B standard that is cited provides presumption for the requirements it covers, even when no Type C standard exists.
- Using a non-harmonised standard, a technical specification, or the state of the art is allowed, but the manufacturer must then demonstrate conformity with the legal requirements directly.

#### Other jurisdictions (indicative)

| Region | Typical mechanism | Notes |
| --- | --- | --- |
| United Kingdom | Supply of Machinery (Safety) Regulations 2008, with designated standards | [Inference] Parallels the EU Directive approach, and the designated standards list is maintained separately from the EU list, so check the UK list |
| United States | OSHA workplace requirements, consensus standards such as ANSI/A3 R15.06 and R15.08 series, ANSI B11 series | Standards are generally voluntary unless incorporated by reference or adopted by an employer or contract; the Type A/B/C labels are not used in the same way |
| Canada | CSA standards such as CSA Z434 (industrial robots) | Z434 is aligned with ISO 10218 with national content |
| Japan, China, Korea | National standards such as JIS B 8433 and GB 11291 for industrial robots | Often adopt or align with ISO 10218 with national differences |

[Inference] The details of legal force in non-EU jurisdictions vary and change, so the regulator or competent authority for the target market should be consulted.

### Equivalent Terminology in Other Standards Families

| Concept | Machinery (ISO/CEN) | IEC (per IEC Guide 104) | Notes |
| --- | --- | --- | --- |
| Fundamental, cross-sector principles | Type A | Basic safety publication | IEC 61508 is a basic safety publication on functional safety of electrical, electronic, and programmable electronic systems |
| Group or aspect level | Type B | Group safety publication | IEC 60204-1 and IEC 62061 are electrotechnical examples used in machinery |
| Product-specific | Type C | Product safety publication | For example, IEC 60335-2 parts for household appliances, including robotic lawnmowers and vacuum cleaners |

The mapping is a rough analogy, not an exact equivalence. The IEC approach is defined by IEC Guide 104, and the machinery A/B/C labels are used mainly by ISO and CEN committees and in the EU harmonisation context.

### Robotics Standard Stacks

The following illustrative stacks show how the tiers combine. Specific editions, harmonisation status, and scope boundaries should be confirmed.

| Application | Type A | Type B (examples) | Type C | Other relevant standards outside the A/B/C scheme |
| --- | --- | --- | --- | --- |
| Industrial robot cell (fenced or collaborative) | ISO 12100 | ISO 13849-1, IEC 62061, IEC 60204-1, ISO 13855, ISO 13857, ISO 14119, ISO 13850, IEC 61496 | ISO 10218-1, ISO 10218-2, ISO/TS 15066 (or its successor content) | ISO 11593 for end-effector exchange, vendor safety manuals |
| Cobot (power and force limiting, speed and separation monitoring) | ISO 12100 | ISO 13849-1, ISO 13855, IEC 61496-3 for scanners | ISO 10218-2 and collaborative operation content | Biomechanical limit data and pressure and force measurement guidance |
| Driverless industrial truck / AMR with load handling | ISO 12100 | ISO 13849-1, IEC 61496-3, ISO 13850 | ISO 3691-4 | ANSI/A3 R15.08 series (US) |
| Mobile manipulator | ISO 12100 | ISO 13849-1, IEC 61496-3, ISO 13855 | ISO 10218 for the arm and ISO 3691-4 for the mobile base, combined by risk assessment | Application-specific guidance; no single Type C may cover the combination |
| Personal care robot | ISO 12100 as a general reference | ISO 13849-1 | ISO 13482 | IEC 60335-2 parts and battery standards for specific products |
| Autonomous earth-moving machine | ISO 12100 | ISO 13849-1, IEC 61496 | ISO 17757 | Machine-specific ISO 20474 series |

**Gaps and hybrid systems**

- A mobile manipulator is a standard example of a gap: each Type C covers one part, and the integrator must perform a combined risk assessment (Type A method) that handles interactions such as arm motion while the base moves, stability, and shared safety functions.
- **Software and machine learning:** the A/B/C hierarchy for machinery says little about learning-enabled perception or planning components. These are typically handled with functional safety standards (for example, IEC 61508 principles) and assurance guidance, and the risk assessment must address them explicitly.
- **Cybersecurity:** safety-related control functions can be affected by security failures. Machinery standards increasingly reference security, and the EU Regulation 2023/1230 includes requirements on protection against corruption. [Unverified] Exact clause numbers and the relationship to the IEC 62443 series depend on the edition and should be checked.
- **Medical, automotive, and aerospace robots** fall under their own standards families (for example, IEC 60601-1 and IEC 80601-2-77 for robotically assisted surgical equipment), and the machinery hierarchy applies only if the product is machinery within the legal scope.

### Interplay with Functional Safety Standards

Safety functions in robotics, such as safe torque off, safety-rated monitored stop, speed and separation monitoring, and safe limited speed, are implemented by safety-related control systems. Two Type B1 standards give the design and verification methods:

- **ISO 13849-1:** expresses required integrity as **Performance Level** (PL a to e), determined by the category (architecture), mean time to dangerous failure of each channel ($MTTF_d$), average diagnostic coverage ($DC_{avg}$), and common cause failure measures.
- **IEC 62061:** expresses required integrity as **Safety Integrity Level** (SIL 1 to 3 in this standard) and builds on the generic IEC 61508 approach.

Type C standards frequently state the required integrity for named safety functions. For example, ISO 10218-1 (2011 edition) specified PL d with Category 3 architecture for robot safety-related control functions, unless risk assessment justified otherwise. [Unverified] The 2025 editions revise how requirements are stated, including how ISO 13849-1 and IEC 62061 are referenced, so the current text should be consulted.

This is the hierarchy working as intended: the Type C standard sets the target (for example, "emergency stop function to PL d"), the Type B1 standard provides the method to design and verify that target (the category, diagnostics, and probability of dangerous failure calculation), and the Type A standard provides the risk assessment that justifies the target.

IEC 61508 itself is a generic functional safety standard and is not a Type A, B, or C machinery standard in the ISO/CEN sense. It underlies IEC 62061 and is used directly for complex programmable subsystems in robotics.

### Standards Selection Workflow

1. **Establish legal and market scope:** identify the jurisdictions and the applicable machinery or product legislation (for example, the Directive or Regulation in the EU, workplace rules in the US).
2. **Classify the product:** decide whether it is machinery, partly completed machinery, a safety component, or a product under another regime (medical, household, automotive).
3. **Search for Type C:** identify any machine-specific standard whose scope covers the product, and note whether it is harmonised or has national equivalents.
4. **Read the Type C scope and normative references:** note the Type A and Type B documents it requires, with edition dates.
5. **Run the Type A risk assessment:** cover the whole machine life cycle (transport, commissioning, operation, setting and teaching, maintenance, fault finding, decommissioning), including foreseeable misuse.
6. **Identify gaps:** list hazards, modes, and components that no selected Type C covers, and select Type B standards, other Type C standards, or other standards families for them.
7. **Specify safety functions and required integrity:** with required PL or SIL, derived from the risk assessment or from the Type C standard.
8. **Design, verify, and validate:** against each selected standard, recording evidence.
9. **Document:** the standards applied (with editions), the scope of each, any deviations, and the residual risk.
10. **Maintain:** monitor standard revisions, changes in harmonisation status, and design changes that alter the applicable set.

### Worked Example: Resolving a Standards Stack and Finding Coverage Gaps

**Scenario (illustrative):** a team integrates a robot arm on a mobile base. The tooling below models a small, simplified registry of standards with their type, normative references, and the topics they cover, resolves the transitive stack for a chosen Type C root, and reports required topics that nothing in the stack covers. The registry is a teaching model and is not an authoritative list of normative references or coverage.

**Example**

```python
from __future__ import annotations

from dataclasses import dataclass
from enum import Enum
from typing import Iterable


class StdType(Enum):
    A = "A"
    B1 = "B1"
    B2 = "B2"
    C = "C"


# Sort order: machine-specific standards first, basic standards last.
RANK = {StdType.C: 0, StdType.B1: 1, StdType.B2: 2, StdType.A: 3}


@dataclass(frozen=True)
class Standard:
    ident: str
    title: str
    std_type: StdType
    refs: tuple[str, ...] = ()               # simplified normative references
    covers: frozenset[str] = frozenset()     # simplified topic tags


def _s(ident: str, title: str, t: StdType,
       refs: Iterable[str] = (), covers: Iterable[str] = ()) -> Standard:
    return Standard(ident, title, t, tuple(refs), frozenset(covers))


REGISTRY: dict[str, Standard] = {s.ident: s for s in [
    _s("ISO 12100", "Risk assessment and risk reduction", StdType.A,
       covers={"risk_assessment"}),
    _s("ISO 13849-1", "Safety-related parts of control systems", StdType.B1,
       refs=("ISO 12100",), covers={"control_reliability"}),
    _s("IEC 62061", "Functional safety of control systems", StdType.B1,
       refs=("ISO 12100",), covers={"control_reliability"}),
    _s("IEC 60204-1", "Electrical equipment of machines", StdType.B1,
       covers={"electrical"}),
    _s("ISO 13855", "Positioning of safeguards", StdType.B1,
       refs=("ISO 12100",), covers={"safeguard_positioning"}),
    _s("ISO 13850", "Emergency stop function", StdType.B2,
       covers={"emergency_stop"}),
    _s("ISO 14119", "Interlocking devices", StdType.B2,
       refs=("ISO 12100", "ISO 13849-1"), covers={"interlocking"}),
    _s("ISO 10218-1", "Industrial robots - robots", StdType.C,
       refs=("ISO 12100", "ISO 13849-1", "IEC 62061", "IEC 60204-1", "ISO 13850"),
       covers={"robot_design", "collaborative_limits"}),
    _s("ISO 10218-2", "Industrial robots - systems and integration", StdType.C,
       refs=("ISO 10218-1", "ISO 12100", "ISO 13849-1", "ISO 13855", "ISO 14119"),
       covers={"cell_integration"}),
]}


def resolve(root_id: str) -> list[Standard]:
    """Transitive closure of normative references, ordered C, B1, B2, A."""
    seen: dict[str, Standard] = {}
    pending = [root_id]
    while pending:
        cur = REGISTRY[pending.pop()]
        if cur.ident in seen:
            continue
        seen[cur.ident] = cur
        pending.extend(cur.refs)
    return sorted(seen.values(), key=lambda s: (RANK[s.std_type], s.ident))


def coverage_gaps(stack: list[Standard], required: Iterable[str]) -> list[str]:
    covered: set[str] = set().union(*(s.covers for s in stack))
    return sorted(set(required) - covered)


if __name__ == "__main__":
    stack = resolve("ISO 10218-2")
    print("Applicable standards stack for ISO 10218-2:")
    for s in stack:
        print(f"{s.std_type.value:<3}{s.ident:<13}{s.title}")

    required = {
        "risk_assessment", "control_reliability", "interlocking",
        "cell_integration", "mobile_base_safety", "battery_charging",
    }
    print("Uncovered topics:", coverage_gaps(stack, required))
```

**Output**

```text
Applicable standards stack for ISO 10218-2:
C  ISO 10218-1  Industrial robots - robots
C  ISO 10218-2  Industrial robots - systems and integration
B1 IEC 60204-1  Electrical equipment of machines
B1 IEC 62061    Functional safety of control systems
B1 ISO 13849-1  Safety-related parts of control systems
B1 ISO 13855    Positioning of safeguards
B2 ISO 13850    Emergency stop function
B2 ISO 14119    Interlocking devices
A  ISO 12100    Risk assessment and risk reduction
Uncovered topics: ['battery_charging', 'mobile_base_safety']
```

**Interpretation**

- Starting from one Type C root, the resolver pulls in the Type C document it references, the Type B1 and B2 documents, and the Type A document, ordered from most specific to most general.
- The two uncovered topics (`mobile_base_safety`, `battery_charging`) represent the gap described for mobile manipulators: the arm-focused stack does not address the mobile base or the energy storage hazards, so the integrator must add another Type C standard (such as one for driverless trucks), other Type B or product standards, and extend the risk assessment.
- The tool detects missing coverage in a model only. It cannot judge whether a standard's actual scope applies to a product, which requires reading the scope clause and applying engineering judgment.

### Documentation and Traceability

| Document | Hierarchy-related content |
| --- | --- |
| Risk assessment report | Method (ISO 12100 or equivalent), hazard list, risk estimates, chosen risk reduction measures and the standard clauses they implement |
| Standards applicability matrix | Each standard, edition, type (A, B1, B2, C), harmonisation status, scope statement, and why it applies |
| Compliance matrix | Clause-by-clause or requirement-by-requirement evidence for each Type C standard, and for chosen Type B standards |
| Deviation register | Each departure from a Type C requirement, with justification, equivalent safety argument, and approval |
| Safety requirements specification | Safety functions with required PL or SIL, tied to the risk assessment and the governing standard |
| Technical file / declaration of conformity | List of applied standards (harmonised and others), conformity route, and manufacturer identification |
| Information for use | Residual risks, intended use limits, required operator training, and maintenance requirements that the standards require to be communicated |

**Good practice**

- Store the standards matrix in version control, and re-review it at every design change, software release that touches safety functions, and standard revision.
- Record the exact edition and amendment of each standard. Many conformity findings arise from editions that were silently superseded.
- Trace each safety requirement to its source (risk assessment item, Type C clause, or Type B clause) so that a reviewer can see why it exists.

### Common Pitfalls

- **Applying the wrong tier:** treating a Type B standard as if it conferred machine-level compliance, or assuming a Type A standard gives technical limits.
- **Ignoring scope clauses:** applying a Type C standard to a machine outside its scope (for example, using an industrial robot standard for a personal care robot or a mobile base).
- **Assuming a Type C removes the need for risk assessment:** hazards from the application, tooling, layout, or users still need assessment.
- **Mixing editions:** combining a new Type C edition with an older Type B edition that it no longer references, or citing a standard edition that is not the one covered by the presumption of conformity.
- **Assuming presumption of conformity is automatic:** it depends on harmonised status, the edition cited, and the clauses covered according to the standard's Annex ZA.
- **Cherry-picking:** applying only the easiest clauses of a standard and claiming conformity to it.
- **Unjustified deviation from Type C:** departing from a Type C requirement without an equivalent-safety argument and review.
- **Forgetting the standards for components:** a certified laser scanner or safety controller conforms to its own standards (for example, IEC 61496 and IEC 61508 or ISO 13849-1), but integrating it correctly (positioning per ISO 13855, mounting, configuration, validation) remains the integrator's responsibility.
- **Treating the hierarchy as a legal ranking:** the A, B, C labels describe scope and generality. Legal force comes from legislation, contracts, or regulator expectations, not from the label.
- **Neglecting gaps in novel systems:** mobile manipulators, learning-enabled perception, and new human-robot interaction modes often fall between existing Type C standards.
- **Overlooking regional differences:** US, EU, UK, and Asian markets use related but not identical documents and legal mechanisms.
- **Static compliance mindset:** failing to monitor revisions (for example, the transition from the 2011 to the 2025 editions of ISO 10218 and the application date of the new EU Machinery Regulation).

### Verification and Validation Checklist

- The product's legal classification and target markets are recorded.
- A search for applicable Type C standards was performed, and the result (including "none found") is documented.
- Each Type C standard's scope clause was read and compared with the product's configuration, modes, and environment.
- The normative reference chain of each Type C standard is listed with editions.
- The risk assessment follows a recognized method (for example, ISO 12100) and covers all life cycle phases and foreseeable misuse.
- Hazards not covered by a Type C standard are identified, and Type B or other standards are selected for them.
- Safety functions have required integrity (PL or SIL) traced to the risk assessment or the Type C standard.
- Harmonisation status and cited editions were checked at the time of assessment against the official list for each target market.
- Deviations from Type C or Type B requirements are registered with justification and approval.
- Evidence (test reports, calculations, validation records) is linked to the requirements.
- Declaration or compliance statement lists the standards applied accurately.
- A process exists to re-evaluate the standards set when designs, software, or standards change.

**Key Points**

- Standards for machinery safety are organized in three tiers: Type A (basic concepts and risk assessment, for example ISO 12100), Type B (generic aspects in B1 and safeguards in B2, for example ISO 13849-1 and ISO 14119), and Type C (machine-specific, for example ISO 10218 and ISO 3691-4).
- A Type C standard takes precedence over Type A and Type B content where it deliberately differs, and it should be applied first when one exists for the machine.
- Where no Type C exists, or hazards fall outside its scope, the designer applies the Type A risk assessment method and selects Type B standards.
- In the EU, harmonised standards cited in the Official Journal give presumption of conformity for the legal requirements they cover. The presumption is limited by clause coverage and by the cited edition.
- The hierarchy links to functional safety: Type C standards set the required integrity of safety functions, and Type B1 standards (ISO 13849-1, IEC 62061) provide the design and verification methods.
- Robotics often falls into gaps, such as mobile manipulators, learning-enabled components, and novel collaborative modes, so combined risk assessment and gap analysis are essential.
- Edition control, scope checks, deviation justification, and traceability are what make a standards-based conformity claim defensible.

**Conclusion**

The Type A, Type B, and Type C hierarchy lets the machinery safety community share common methods while still capturing the specific hazards of particular machines. For robotics and automation engineers, it provides a practical map: begin with the Type C standard that fits the machine (for example, an industrial robot or driverless truck standard), follow its references into the Type B standards that define control system integrity, safeguards, and safety distances, and rely on the Type A risk assessment to justify decisions and to fill gaps the machine-specific standards do not cover. Because legal presumption of conformity, edition status, and scope boundaries change over time, the standards selection must be documented, version-controlled, and revisited whenever the design, the markets, or the standards change.

**Related Topics**

- ISO 12100 risk assessment and the three-step risk reduction method
- Harmonised standards, Annex ZA, and presumption of conformity
- EU Machinery Directive 2006/42/EC and Regulation (EU) 2023/1230
- ISO 10218-1 and ISO 10218-2 revisions and collaborative operation requirements
- ISO/TS 15066 and biomechanical limits for human-robot contact
- ISO 3691-4 and mobile robot safety standards
- ISO 13849-1 Performance Level and IEC 62061 Safety Integrity Level
- Safeguard standards: ISO 14119, ISO 14120, IEC 61496, ISO 13855
- IEC 61508 and the IEC basic, group, and product safety publication scheme
- Machinery safety for mobile manipulators and hybrid systems
- Cybersecurity requirements for safety-related control systems
- Technical file, declaration of conformity, and standards applicability matrices