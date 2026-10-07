## Modular Open Systems Approach (MOSA) Principles

### Overview

The Modular Open Systems Approach (MOSA) is an integrated business and technical strategy for designing affordable, adaptable systems using modular design and consensus-based open standards. Originating in U.S. Department of Defense acquisition policy, MOSA is directly relevant to agile robotics programs because it formalizes, at a legal and programmatic level, many of the same modularity heuristics used informally in commercial robotics design — high cohesion, low coupling, stable interfaces, and third-party replaceability. Understanding MOSA gives agile robotics teams a rigorous vocabulary and compliance framework, particularly relevant for teams working on defense-adjacent or government-funded robotics programs.

### Legal and Policy Foundation

**Key Points**

- MOSA requirements are codified in law under Title 10 United States Code §4401–§4403 for Department of Defense acquisition weapon systems
- MOSA is designed to achieve competitive and affordable acquisition and sustainment over the system life cycle via open system and/or open architecture standards approved by the DoD, combining technical architecture choices with contracting mechanisms and legal considerations [navy](https://www.navair.navy.mil/MOSA)
- MOSA was formally introduced via a memo signed by the Secretaries of the Army, Air Force, and Navy on January 7, 2019, and subsequently codified into U.S. law
- The DoD's Office of Systems Engineering and Architecture has released an implementation guidebook offering best practices for planning, implementing, and evaluating MOSA, including recommendations for developing requests for proposals and assessing planned implementation approaches

### The Five (or Nine) MOSA Pillars

Sources describe MOSA's guiding principles at two levels of granularity: a widely cited **five-pillar** framework, and an expanded **nine-guideline** elaboration used in some practitioner writeups. Both describe the same underlying strategy at different levels of detail.

#### Five Core Pillars

DoD acquisition officers are directed to commit to five MOSA pillars: (1) employing a modular design, (2) designating modular interfaces, (3) leveraging consensus-based open standards, (4) establishing enabling environments, and (5) certifying conformance.

```mermaid
flowchart TD
    A[1. Employ Modular Design] --> F[MOSA Compliant System]
    B[2. Designate Modular Interfaces] --> F
    C[3. Leverage Open Standards] --> F
    D[4. Establish Enabling Environments] --> F
    E[5. Certify Conformance] --> F
```

**Key Points on each pillar:**

1. **Employ modular design** — the DoD adopted MOSA to design systems with highly cohesive, loosely coupled, and severable modules that can be competed separately and acquired from independent vendors
2. **Designate modular interfaces (key interfaces)** — the approach employs a modular design that uses modular system interfaces between major systems, major system components, and modular systems
3. **Leverage consensus-based open standards** — systems are subjected to verification to ensure relevant modular system interfaces comply with widely supported, consensus-based standards where available and suitable
4. **Establish enabling environments** — this means establishing supportive requirements, business practices, technology development, acquisition, test and evaluation, and product support strategies needed for the effective development of open systems
5. **Certify conformance** — systems undergo formal validation and verification, including test and evaluation, to confirm that key interfaces are genuinely open rather than nominally so [Inference — the exact certification procedures vary by program and are detailed in program-specific Systems Engineering Plans rather than a single universal test]

#### Expanded Nine-Guideline View

Some practitioner summaries break MOSA down into nine key guidelines, beginning with modular design: at the heart of MOSA is modular design — creating systems with interchangeable components that can be easily added, modified, or replaced, allowing greater flexibility and scalability as systems evolve with changing requirements, followed by open standards as a second core principle. The remaining seven guidelines in this expanded framing generally decompose the same five pillars into more actionable sub-practices (e.g., separating "designate key interfaces" into interface identification versus interface documentation steps) [Inference — the specific nine-item enumeration varies somewhat between practitioner sources and is not itself a distinct legally codified list separate from the five pillars].

### Governance and Assessment Bodies

**Key Points**

- DoD program sponsors and their associated Milestone Decision Authority need consistent, quantitative, and repeatable measures to assess a program's MOSA compliance, which has led to dedicated working groups
- A Modular Open Systems Working Group (MOSWG) and an Assessing MOSA Tiger Team exist specifically to develop and refine compliance assessment methodologies and criteria categories for evaluating whether a program genuinely satisfies the MOSA pillars, rather than leaving compliance self-assessed by individual program offices
- Each Service Acquisition Executive ensures MOSA is implemented to the extent practical and reviews MOSA compliance with Major Defense Acquisition Programs at Systems Engineering Technical Reviews, Gate Reviews, and Program Reviews; for MDAPs, MOSA may additionally be addressed at Milestone Reviews as part of Independent Technical Risk Assessments
- Within 60 days of the relevant policy memorandum, each Service Acquisition Executive must identify and report on any MOSA architecture currently shared between two or more Services, including operational capabilities being jointly developed or transitioned

### MOSA Enabling Standards

**Key Points**

- MOSA enabling standards are widely accepted, supported, and consensus-based standards set by recognized standards organizations or the marketplace, supporting interoperability, portability, and scalability, and equally available to the public under fair and reasonable license terms
- The DoD Information Technology Standards Registry (DITSR) mandates the minimum set of standards and guidelines for acquisition of all DoD systems that produce, use, or exchange information
- This standards requirement is analogous to a formal, legally-backed version of an Interface Control Document (ICD) regime: rather than an internal engineering team agreeing on an interface convention, MOSA requires the interface to conform to an externally recognized, consensus-based standard wherever one exists

### Stated Benefits of MOSA

DoD seeks to yield significant cost saving or avoidance, schedule reduction enabling rapid deployment of new technology, opportunities for technical upgrades and refresh, interoperability including system-of-systems interoperability and mission integration, and additional benefits during the sustainment phase of a major system.

| Benefit | Mechanism |
| --- | --- |
| Cost saving/avoidance | Competitive, multi-vendor sourcing of modules against open interfaces |
| Schedule reduction | Parallel module development against frozen interfaces |
| Technology refresh | Individual modules upgraded without full system redesign |
| Interoperability | Consensus-based standards enable system-of-systems integration |
| Sustainment benefits | Reduced vendor lock-in over long program lifecycles |

### Applying MOSA Principles to Agile Robotics Programs

**Key Points**

- Even outside formal defense acquisition, the five pillars translate directly to commercial/research robotics modularity practice: modular design maps to the mechanical/electrical/software decomposition heuristics covered under design-for-modularity; designated key interfaces map to ICDs; open standards map to adopting protocols like ROS 2, CAN, or industry message schemas rather than proprietary formats; enabling environments map to organizational processes (interface review boards, RFC processes) supporting modular development; and conformance certification maps to integration testing and, where applicable, third-party certification such as OSHWA
- The emphasis on highly cohesive, loosely coupled, and severable modules acquirable from independent vendors gives agile robotics teams a concrete acceptance criterion for their own module boundaries: could this module realistically be re-sourced from a different vendor or team using only the published interface?
- MOSA's own framing describes its guiding principles as "guardrails to guide things — not hard, level requirements that stifle innovation," a framing directly compatible with agile methodology's preference for lightweight, adaptable process over rigid upfront specification

### Common Anti-Patterns

**Key Points**

- **Treating MOSA compliance as a documentation exercise rather than an architectural discipline**: certifying conformance on paper without genuine interface openness defeats the purpose of the enabling-environment and certification pillars
- **Selecting standards for their availability rather than their consensus-basis**: MOSA explicitly requires widely supported, consensus-based standards, not merely any published specification, to ensure genuine multi-vendor interoperability
- **Applying modular decomposition without designating which interfaces are the "key" interfaces**: not every internal interface needs to be open-standardized; MOSA targets major system and subsystem boundaries, and over-applying the standard to trivial internal interfaces adds overhead without corresponding openness benefit [Inference — the appropriate scope of "key interfaces" is program-specific and determined during systems engineering planning]

**Related Topics**

- Design-for-modularity heuristics and checklists
- Interface Control Documents (ICDs) and formal change management
- Industry standardization efforts: ROS-Industrial and open hardware initiatives
- Systems Engineering Plans and Milestone Decision Reviews
- Open standards selection criteria for robotics interfaces
- Vendor-agnostic architecture and avoiding lock-in in robotics procurement