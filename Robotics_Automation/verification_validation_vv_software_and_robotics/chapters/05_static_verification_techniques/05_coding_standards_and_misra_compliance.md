## Coding Standards and MISRA Compliance

### Position Relative to Prior Static Verification Coverage

MISRA was introduced under Static Code Analysis Tools and Techniques as one example of a static-analysis-checkable coding standard. This item treats coding standards broadly, and MISRA specifically, as a subject in their own right — what a coding standard is trying to achieve as a V&V mechanism, MISRA's specific rule structure and rationale, the compliance and deviation process, and how coding standards relate to and complement the other static verification techniques covered earlier in this chapter (code review, static analysis, complexity metrics).

### What a Coding Standard Is, as a V&V Mechanism

A coding standard is a defined set of rules constraining how code may be written — restricting language constructs, mandating naming and formatting conventions, and prohibiting specific patterns associated with defect risk or undefined behavior. As a V&V mechanism, a coding standard's distinctive value is **preventive rather than detective**: unlike code review or static analysis, which find defects after code is written, a well-designed coding standard aims to make certain defect classes structurally impossible or immediately detectable by construction, by removing the language constructs most associated with those defects from the set of constructs developers are permitted to use in the first place.

```mermaid
flowchart LR
    A["Full Language<br/>(all constructs available)"] -->|Coding Standard<br/>restricts subset| B["Restricted, Analyzable Subset"]
    B --> C["Fewer Undefined-Behavior<br/>and High-Risk Constructs Available"]
    C --> D["Defects from Excluded Constructs<br/>Structurally Prevented"]
    C --> E["Remaining Constructs More<br/>Amenable to Static Analysis"]
```

This preventive framing distinguishes coding standards from every other static technique covered in this chapter: code review and static analysis both operate on code as written, searching for defects within the full space of what the language permits; a coding standard instead narrows that space in advance, which is why coding standard compliance and static analysis are typically deployed together rather than as alternatives — the standard shrinks the space of possible defects, and static analysis (plus review) searches the remaining, smaller space more effectively as a result.

### MISRA: Origin and Scope

MISRA (originally the Motor Industry Software Reliability Association, now MISRA as an independent organization) originated in automotive embedded software but has become broadly adopted across safety-critical and embedded domains generally, including robotics, aerospace, medical devices, and rail — reflecting that the underlying problem MISRA addresses (C and C++'s permissive, historically defined-with-many-undefined-behaviors design, unsuitable as-is for high-assurance software) is not automotive-specific. **MISRA C** targets the C language; **MISRA C++** targets C++; both define a restricted, more analyzable and less defect-prone subset of their respective languages.

### MISRA Rule Categories

**Key Points**

MISRA rules are classified by enforceability and severity, a structure directly relevant to how compliance is verified and how deviations are managed:

- **Mandatory rules**: Must be complied with in all cases; MISRA explicitly does not permit a formal deviation process for mandatory rules — a mandatory rule violation is a non-negotiable defect requiring code correction, not justification.
- **Required rules**: Must be complied with unless a formal, documented deviation is recorded with an engineering justification — the deviation process (discussed below) exists specifically for this category, acknowledging that in some specific, justified circumstances a required rule's underlying rationale does not apply and violating it is the better engineering choice.
- **Advisory rules**: Recommended but not mandatory; deviation does not require the same formal deviation record as required rules, though good practice typically still documents the rationale for consistency and future maintainer clarity.

**Rule categories by defect-prevention target** (illustrative, not exhaustive):

- **Undefined and unspecified behavior avoidance**: Prohibiting or restricting constructs where the C/C++ standard leaves behavior unspecified or undefined (e.g., certain forms of pointer arithmetic, signed integer overflow, order-of-evaluation-dependent expressions) — these are constructs where different compilers, or even the same compiler under different optimization settings, may produce different runtime behavior, making them a direct threat to the reproducibility that Requirements-Based Test Case Derivation and structural coverage analysis both implicitly assume.
- **Type safety and implicit conversion restrictions**: Mandating explicit type conversions rather than permitting silent implicit conversions that can lose precision or change signedness unexpectedly — directly targeting a common source of the boundary and off-by-one defects discussed under Code Reviews, Walkthroughs, and Inspections' checklist categories.
- **Control-flow restrictions**: Restricting or prohibiting constructs that complicate control-flow analysis (per Control Flow and Data Flow Analysis) — for example, restricting `goto` usage, mandating single-entry/single-exit function structure, or restricting fallthrough behavior in switch statements (directly relevant to the switch-statement fallthrough logic error illustrated in the formal inspection example under Code Reviews, Walkthroughs, and Inspections).
- **Dynamic memory and resource management restrictions**: Restricting or prohibiting dynamic memory allocation in certain contexts — directly connecting to the real-time/embedded-specific static analysis concerns raised under Static Code Analysis Tools and Techniques, since non-deterministic allocation timing threatens hard-real-time control-loop guarantees.
- **Preprocessor and macro restrictions**: Limiting complex or unsafe preprocessor macro usage, since macros can obscure actual executed code from both human reviewers and some static analysis tools, undermining both the review techniques from Code Reviews, Walkthroughs, and Inspections and the analysis techniques from Static Code Analysis Tools and Techniques by making the code that is actually compiled different from the code visibly presented to either.

### The MISRA Deviation Process

Because required-category rules permit formal deviation, MISRA compliance is not simply "zero violations" but rather "zero violations, or a documented, justified, and approved deviation for each required-rule violation that remains" — a process directly parallel in structure to the static analysis suppression-with-justification discipline introduced under Static Code Analysis Tools and Techniques:

```mermaid
flowchart TD
    A["Rule Violation Detected<br/>(via static analysis tool)"] --> B{"Rule Category"}
    B -->|Mandatory| C["Must Fix — No Deviation Permitted"]
    B -->|Required| D["Deviation Request Submitted<br/>with Engineering Justification"]
    B -->|Advisory| E["Fix Recommended,<br/>Informal Justification Sufficient"]
    D --> F{"Deviation Review<br/>(technical authority)"}
    F -->|Approved| G["Documented Deviation Record<br/>(auditable)"]
    F -->|Rejected| C
```

**Deviation record content** typically includes the specific rule violated, the specific code location, a technical justification for why the violation does not introduce the risk the rule is designed to prevent in this specific instance, and often a compensating control (e.g., an additional test case, an additional review step, a runtime assertion) — producing an auditable artifact suitable for certification or compliance review, directly analogous to the certification-evidence framing discussed under NASA and Defense V&V Guidance and DO-178C throughout this curriculum.

**Deviation permit vs. deviation record**: Mature MISRA compliance processes frequently distinguish a **deviation permit** (a pre-approved, reusable justification for a specific, recurring, well-understood pattern — e.g., a specific hardware-register-access idiom that necessarily violates a strict-aliasing rule for legitimate embedded-systems reasons) from a **deviation record** (a one-off, specific-instance justification) — the permit mechanism avoids requiring a fresh justification for every occurrence of a well-understood, organizationally-accepted pattern, while still requiring the pattern itself to have been formally reviewed and approved at the permit level.

### MISRA Compliance Verification: Tooling and Process

MISRA compliance is predominantly verified through static analysis tooling (as introduced under Static Code Analysis Tools and Techniques), since manual verification of hundreds of rules across a large codebase is impractical at scale — but tooling alone is insufficient for full compliance verification for a specific, important reason: **not every MISRA rule is fully, automatically decidable by static analysis**. Some rules require human judgment to assess (e.g., rules concerning whether a function's naming or comments are "sufficiently clear," or rules whose violation depends on runtime context a static tool cannot fully determine) — this is why mature MISRA compliance programs combine automated tool-based checking (catching the large majority of mechanically-decidable rule violations efficiently and consistently) with human review (per Code Reviews, Walkthroughs, and Inspections) specifically for the subset of rules requiring judgment, rather than treating "the static analysis tool reports zero violations" as equivalent to full, complete compliance.

### Coding Standards Beyond MISRA

**Key Points**

- **CERT C/C++ Secure Coding Standards**: Developed by the CERT Coordination Center, focused specifically on security-relevant defect prevention (buffer overflows, integer overflows exploitable for security purposes) rather than MISRA's broader safety/reliability focus — often used alongside or in addition to MISRA on programs where both safety and security are concerns, directly connecting to the SAST/security-focused static analysis discussed under DevOps, DevSecOps, and Continuous V&V.
- **AUTOSAR C++14 Guidelines**: A coding standard specifically targeting modern C++ usage within the AUTOSAR automotive software architecture context, addressing C++-specific risk patterns (template misuse, exception-handling-related resource-management risk) not covered by MISRA C++'s more conservative constraints — illustrating that coding standards are frequently domain- and language-version-specific rather than universally applicable across every C++ codebase regardless of context.
- **Organization-specific/project-specific coding standards**: Many programs supplement or tailor a base industry standard (MISRA, CERT) with project-specific additional rules addressing codebase-specific conventions, prior defect patterns observed in that specific project's defect history, or domain-specific concerns (e.g., a robotics-specific rule set addressing real-time and concurrency conventions particular to that project's control architecture) not fully covered by any general-purpose industry standard.

### Coding Standards and Integrity-Level Rigor Allocation

Consistent with the rigor-allocation principle established under Integrity Levels and Rigor Allocation, coding standard compliance strictness — and specifically the tolerance for deviations — typically scales with integrity level:

- **Highest integrity levels**: Mandatory rule compliance is non-negotiable (as it is at every level, per MISRA's own category definition), and required-rule deviations are subject to the most stringent justification and approval process, often requiring independent technical authority sign-off (connecting to the task-level independence principle discussed under Integrity Levels and Rigor Allocation) rather than self-approval by the code's own author.
- **Lower integrity levels**: Required-rule deviations may be approved through a lighter-weight process (e.g., peer sign-off rather than a dedicated independent technical authority), and advisory-rule compliance may be tracked more loosely as a quality metric rather than a hard gate.

### Coding Standards for Robotics: Domain-Specific Emphasis

**Key Points**

- **Real-time determinism rules**: Robotics control software's hard-real-time requirements (as discussed under Functional versus Non-Functional Requirements and Control Flow and Data Flow Analysis's WCET-analysis discussion) make dynamic-memory and unbounded-loop restrictions particularly high-priority MISRA/coding-standard categories for this domain specifically, more so than in general-purpose embedded software without hard-real-time constraints.
- **Concurrency-specific rule sets**: Given robotics control software's typically concurrent architecture (noted repeatedly across this chapter's items), coding standards addressing safe concurrent-access patterns (mandating specific synchronization idioms, restricting certain shared-state access patterns) are frequently a significant, sometimes project-specific supplement to general-purpose MISRA rules, which were not originally designed with heavily concurrent embedded architectures as their primary focus.
- **Hardware-interaction idioms**: Robotics code frequently requires direct hardware register access, memory-mapped I/O, and similar low-level patterns that inherently conflict with some general-purpose MISRA rules (e.g., strict-aliasing or pointer-casting restrictions) — this is a common, legitimate source of the deviation-permit pattern discussed above, where a specific, well-understood hardware-access idiom is pre-approved as an organizational deviation permit rather than requiring fresh justification at every occurrence throughout the codebase.

### Example: MISRA Deviation Record for a Robotics Hardware Interface

**Scenario**: A robot's motor-controller interface code directly accesses a memory-mapped hardware register via a pointer cast, violating MISRA C Rule 11.3 (a required rule restricting casts between pointer types with different underlying types) in the strict sense the rule targets.

**Deviation record**:

- **Rule violated**: MISRA C 11.3 (required)
- **Location**: `motor_register_interface.c`, line 47
- **Justification**: The cast maps a raw memory address (defined by the microcontroller's hardware reference manual) to a structured register-layout type, a standard and necessary embedded-systems idiom for memory-mapped I/O access; the underlying hardware address and register layout are fixed by the microcontroller's documented specification and do not vary at runtime, eliminating the type-punning risk the rule is designed to guard against in the general case.
- **Compensating control**: A static_assert verifying the register-layout struct's size exactly matches the hardware-documented register block size, providing a compile-time check that would catch a struct-layout/hardware mismatch that could otherwise silently produce the exact undefined-behavior risk the original MISRA rule exists to prevent.
- **Approval**: Reviewed and approved by the project's designated independent technical authority per the highest-integrity-level deviation process, with the deviation registered as a reusable deviation permit given the pattern's expected recurrence across the codebase's other hardware-register interfaces — avoiding the need for a fresh, separately-justified deviation record at each of the (numerous) other similar register-access locations, while still ensuring the underlying pattern itself received the appropriate level of independent scrutiny exactly once.

### Related Topics

- Static Code Analysis Tools and Techniques
- Code Reviews, Walkthroughs, and Inspections — Human Judgment for Non-Automatable Rules
- Control Flow and Data Flow Analysis — Constructs MISRA Restricts
- Integrity Levels and Rigor Allocation — Deviation Process Rigor Scaling
- DevOps, DevSecOps, and Continuous V&V — CERT and Security-Focused Standards
- IV&V Principles — Independent Technical Authority for Deviation Approval
- Cyclomatic Complexity and Code Metrics