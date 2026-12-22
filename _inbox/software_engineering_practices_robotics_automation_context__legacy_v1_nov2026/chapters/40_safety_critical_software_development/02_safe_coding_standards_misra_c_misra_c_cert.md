## Safe Coding Standards (MISRA C, MISRA C++, CERT)


### Purpose and Scope

C and C++ give direct control over memory, timing and hardware, which is why they dominate robot controllers, motor drives, safety PLC runtimes, RTOS firmware and real-time perception code. The same freedom allows **undefined behavior** (the language standard places no requirements on what happens), **unspecified behavior** (several outcomes are allowed and the compiler need not document which) and **implementation-defined behavior** (the compiler must document its choice, but it varies between compilers). A **safe coding standard** is a published set of guidelines that restricts the language to a subset whose behavior is predictable, analyzable and reviewable.

This reference covers:

- The three major families: **MISRA C**, **MISRA C++** and **SEI CERT C/C++**.
- How each is structured, what it targets, and how they differ and overlap.
- How compliance is claimed, enforced and documented, including deviations.
- How coding standards relate to functional safety standards and certification.
- How to automate enforcement in a continuous integration (CI) workflow, with worked examples.

> Standard editions, guideline counts, numbering and tool coverage change over time. Guideline texts of MISRA are copyrighted, so this reference paraphrases them rather than reproducing them. Numbers and categories cited reflect knowledge at the time of writing, and sources sometimes disagree on counts. Always confirm against the licensed standard documents and your analysis tool's documented coverage.

---

### Core Terminology

| Term | Meaning |
| --- | --- |
| **Coding standard / coding guideline set** | A documented set of rules restricting how a language is used. |
| **Language subset** | A restricted portion of a language that avoids features with problematic semantics. |
| **Rule** | A guideline for which compliance can be defined completely from the source code and the rule text (MISRA terminology). |
| **Directive** | A guideline whose compliance cannot be fully determined from source alone; it needs design, process or documentation evidence (MISRA terminology). |
| **Recommendation** | In CERT, advisory guidance whose violation does not necessarily cause a vulnerability. |
| **Category** | MISRA's obligation level: Mandatory, Required or Advisory. |
| **Decidable guideline** | A guideline for which a tool can, in principle, always determine compliance. **Undecidable** guidelines can only be approximated by tools. |
| **Deviation** | A formally documented, justified and approved permission to violate a Required guideline. |
| **Static analysis** | Automated examination of source code without executing it. |
| **Adopted code** | Pre-existing or third-party code brought into a project that was not developed under the project's standard (MISRA Compliance terminology). |
| **Essential type model** | MISRA C's stricter classification of expression types (Boolean, character, signed, unsigned, floating, enum) used to restrict implicit conversions and arithmetic. |
| **Functional safety standard** | A standard such as IEC 61508 or ISO 13849-1 that prescribes a lifecycle for safety-related systems and expects a defined coding standard. |

---

### Why Coding Standards Matter in Robotics

| Hazard in C/C++ | Consequence in a robotic system |
| --- | --- |
| Signed integer overflow | A wrapped velocity or position counter produces a command outside the safe envelope. |
| Out-of-bounds array access | Corrupted neighboring variables, including safety parameters. |
| Use of uninitialized variables | Nondeterministic motion on startup or mode change. |
| Dynamic allocation at run time | Fragmentation, allocation failure and unbounded timing in a hard real-time loop. |
| Unchecked return values | A failed sensor read is silently treated as valid data. |
| Unspecified evaluation order | Different compilers or optimization levels produce different behavior. |
| Implicit narrowing and sign conversion | Truncated 32-bit values stored in 16-bit fields. |
| Recursion | Unbounded stack usage and unprovable worst-case stack depth. |
| Race conditions | Inconsistent shared state between control and communication tasks. |

Because software faults are **systematic** (caused by mistakes in specification, design or code, not by random wear), the primary control is **fault avoidance**. A coding standard removes whole classes of defects by construction and makes the remainder easier to find with tools and reviews.

---

### Illustration: Where Each Standard Sits

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="760" height="400" role="img" font-family="Arial, Helvetica, sans-serif" font-size="13">
<title>Coding Standard Layers (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="22" text-anchor="middle" font-weight="bold" fill="#111111">Coding Standard Layers (svg_diagram)</text>
<rect x="60" y="40" width="640" height="60" rx="6" fill="#f3e5f5" stroke="#7b1fa2" />
<text x="380" y="64" text-anchor="middle" fill="#111111" font-weight="bold">Process layer</text>
<text x="380" y="84" text-anchor="middle" fill="#111111" font-size="12">Enforcement plan, compliance summary, deviation register, reviews, CI gates</text>
<rect x="60" y="112" width="310" height="110" rx="6" fill="#e8f5e9" stroke="#2e7d32" />
<text x="215" y="136" text-anchor="middle" fill="#111111" font-weight="bold">MISRA C / MISRA C++</text>
<text x="215" y="158" text-anchor="middle" fill="#111111" font-size="12">Predictability and safety subset</text>
<text x="215" y="176" text-anchor="middle" fill="#111111" font-size="12">Mandatory / Required / Advisory</text>
<text x="215" y="194" text-anchor="middle" fill="#111111" font-size="12">Directives and rules</text>
<rect x="390" y="112" width="310" height="110" rx="6" fill="#fdf1e3" stroke="#b36b00" />
<text x="545" y="136" text-anchor="middle" fill="#111111" font-weight="bold">SEI CERT C / C++</text>
<text x="545" y="158" text-anchor="middle" fill="#111111" font-size="12">Security and exploitable defects</text>
<text x="545" y="176" text-anchor="middle" fill="#111111" font-size="12">Rules and recommendations</text>
<text x="545" y="194" text-anchor="middle" fill="#111111" font-size="12">Priority = Severity x Likelihood x Cost</text>
<rect x="60" y="234" width="640" height="60" rx="6" fill="#eef3fb" stroke="#2f5597" />
<text x="380" y="258" text-anchor="middle" fill="#111111" font-weight="bold">Tooling layer</text>
<text x="380" y="278" text-anchor="middle" fill="#111111" font-size="12">Compiler warnings, static analyzers, sanitizers (host), unit tests, coverage</text>
<rect x="60" y="306" width="640" height="60" rx="6" fill="#eceff1" stroke="#455a64" />
<text x="380" y="330" text-anchor="middle" fill="#111111" font-weight="bold">Language base</text>
<text x="380" y="350" text-anchor="middle" fill="#111111" font-size="12">ISO C90 / C99 / C11 / C18 and ISO C++17 (undefined, unspecified, implementation-defined behavior)</text>
</svg>

---

### The Landscape at a Glance

| Standard | Owner | Language target | Primary goal | Typical users |
| --- | --- | --- | --- | --- |
| **MISRA C** | MISRA Consortium | C90, C99, C11/C18 | Safety, reliability, predictability, with security guidance | Automotive, aerospace, medical, industrial, robotics firmware |
| **MISRA C++:2008** | MISRA Consortium | C++03 | Safety subset of C++ | Legacy C++ safety projects |
| **AUTOSAR C++14 Guidelines** | AUTOSAR consortium | C++14 | Update of MISRA C++:2008 for modern C++, including design and process topics | Adaptive AUTOSAR automotive software |
| **MISRA C++:2023** | MISRA Consortium | C++17 | Merged successor of MISRA C++:2008 and AUTOSAR C++14 | New safety-related C++ projects |
| **SEI CERT C** | CERT Division, Software Engineering Institute (Carnegie Mellon University) | C (C11-era) | Secure coding, eliminating exploitable undefined behavior | Security-sensitive and networked software |
| **SEI CERT C++** | CERT Division, SEI | C++ (C++11/14-era) | Secure coding in C++ | Same as above |
| **ISO/IEC TS 17961** | ISO/IEC | C | Rules for static analyzers to detect security flaws | Tool vendors |
| **JPL "Power of Ten" / JPL C standard** | NASA Jet Propulsion Laboratory | C | Small set of rules for mission-critical code | Flight software |
| **C++ Core Guidelines** | Standard C++ Foundation community | Modern C++ | Broad best practices | General C++ development, not safety certification oriented |
| **High Integrity C++** | Programming Research (now Perforce) | C++11 | Safety-oriented C++ subset | Historical and some defense use |

The standards are complementary. MISRA focuses on determinism and restriction. CERT focuses on avoiding vulnerabilities and on the consequence of each defect. Many robotics projects, especially those with network, wireless or cloud connectivity, combine them.

---

### MISRA C

#### History and Editions

| Edition | Year | Notes |
| --- | --- | --- |
| MISRA C:1998 | 1998 | Origin in the UK automotive industry. |
| MISRA C:2004 | 2004 | Second edition, renumbered rules. |
| MISRA C:2012 | 2013 | Third edition. Added C99 support, the essential type model, and directives. Originally 143 rules and 16 directives. |
| Amendment 1 | 2016 | Additional security guidelines (173 guidelines total). |
| Amendment 2 | 2020 | Coverage of C11/C18 core features (175 total). |
| Amendment 3 | 2022 | Guidance on C11/C18 features previously excluded (200 total). |
| Amendment 4 | 2023 | Multithreading and atomics (221 total). |
| MISRA C:2023 | 2023 | Consolidates the 2012 edition, amendments and corrigenda. Covers C90, C99, C11/C18. |
| MISRA C:2025 | March 2025 | Incremental update. Covers C90, C99, C11/C18. Added 4 new guidelines (for example a rule against tentative definitions in header files), made normative and editorial changes, and introduced a "disapplied" status. Total active guidelines are reported as roughly 224 to 225 depending on the source. |

#### Structure

MISRA C guidelines are split into **directives** (requiring design or process judgement) and **rules** (checkable against source). Each has:

- A **category**: Mandatory, Required or Advisory.
- An **analysis** attribute: decidable or undecidable.
- A **scope**: single translation unit or whole system.
- A list of related undefined, unspecified or implementation-defined behaviors it targets.
- A **rationale**, with compliant and non-compliant examples.

| Category | Meaning | Deviation permitted? |
| --- | --- | --- |
| **Mandatory** | Source code must comply. | No. |
| **Required** | Source code must comply unless a formal deviation is raised. | Yes, with a documented deviation. |
| **Advisory** | Good practice. Compliance is recommended. | Yes, with a lighter process defined by the project. |

```mermaid
flowchart LR
    V["Violation found"] --> C{"Category"}
    C -- "Mandatory" --> F1["Must fix. Deviation not permitted"]
    C -- "Required" --> R{"Fixable?"}
    R -- "Yes" --> F2["Fix the code"]
    R -- "No" --> D1["Formal deviation: justification, risk assessment, approver"]
    C -- "Advisory" --> A{"Fixable?"}
    A -- "Yes" --> F3["Fix the code"]
    A -- "No" --> D2["Record in compliance summary under project policy"]
```

#### The Essential Type Model

C's integer promotions and usual arithmetic conversions convert operands silently. MISRA C layers an **essential type** classification over the language: each expression is categorized as essentially Boolean, character, enum, signed, unsigned or floating. Rules then restrict, for example, using a non-Boolean value as a condition, mixing signed and unsigned operands, assigning a wider essential type to a narrower one, and performing arithmetic on characters. The model catches implicit conversion errors that compilers often accept without warning.

#### Representative Guideline Themes

Numbers follow the MISRA C:2012/2023 scheme. MISRA C:2025 reorganized and renumbered a small number of guidelines, so verify numbers against the edition you adopt. Descriptions are paraphrased.

| Reference | Theme | Category |
| --- | --- | --- |
| Dir 4.1 | Minimize run-time failures (bounds, division by zero, overflow). | Required |
| Dir 4.7 | Test error information returned by functions. | Required |
| Dir 4.12 | Do not use dynamic memory allocation. | Required |
| Rule 1.3 | No occurrence of undefined or critical unspecified behavior. | Required |
| Rule 2.1 | No unreachable code. | Required |
| Rule 9.1 | Never read an automatic object before it is set. | Mandatory |
| Rules 10.x | Essential type model: restrict operand types, assignments and casts. | Required |
| Rule 11.3 | No casts between pointers to differing object types. | Required |
| Rule 11.5 | Avoid conversion from `void *` to object pointers. | Advisory |
| Rule 13.2 | Value and side effects must not depend on evaluation order. | Required |
| Rule 14.2 | `for` loops must be well formed. | Required |
| Rule 15.5 | Single exit point from a function. | Advisory |
| Rule 15.7 | `if ... else if` chains end with `else`. | Required |
| Rule 17.2 | No recursion. | Required |
| Rule 17.3 | No implicit function declarations. | Mandatory |
| Rule 17.4 | Every exit path of a non-void function returns a value. | Mandatory |
| Rule 17.7 | Use the return value of non-void functions. | Required |
| Rule 18.1 | Pointer arithmetic stays within the array of the original pointer. | Required |
| Rule 19.1 | No assignment or copy between overlapping objects. | Mandatory |
| Rule 21.3 | Do not use `malloc`, `calloc`, `realloc`, `free`. | Required |
| Rule 22.1 | Release all dynamically acquired resources. | Required |
| Rule 22.2 | Free only memory that was dynamically allocated. | Mandatory |

#### MISRA Compliance and the Compliance Document Set

The MISRA Compliance publication (the 2020 edition at the time of writing) defines how a project can credibly claim compliance. The key artifacts are:

| Artifact | Purpose |
| --- | --- |
| **Guideline Enforcement Plan (GEP)** | For each guideline, states how it is checked: compiler, static analysis tool, manual review or other. Records tool limitations. |
| **Guideline Compliance Summary (GCS)** | Reports, per guideline, the compliance status (compliant, deviated, not applicable, disapplied) and the evidence. |
| **Guideline Re-categorization Plan (GRP)** | Optionally tightens categories (for example an Advisory guideline becomes Required). Categories may be strengthened but not relaxed, and Mandatory guidelines stay Mandatory. |
| **Deviation records** | Document each approved deviation: guideline, scope, justification, risk and approval. |
| **Deviation permits** | Pre-approved deviations for recurring situations that can be applied without a fresh review. |
| **Adopted code treatment** | Defines how legacy or third-party code is handled, for example by a differential rule that new and changed code must comply. |

A project that only runs a tool and reports a violation count has not demonstrated MISRA compliance. Compliance is a process-backed statement.

---

### MISRA C++

#### Lineage

```mermaid
flowchart LR
    A["MISRA C++:2008 (C++03, 228 rules)"] --> C["AUTOSAR C++14 Guidelines (2017, updated later)"]
    A --> D["MISRA C++:2023 (C++17)"]
    C --> D
    B["Other inputs: C++ Core Guidelines, CERT C++, industry feedback"] -.-> D
```

- **MISRA C++:2008** targeted C++03. It was widely adopted but did not address features introduced in C++11 onward.
- **AUTOSAR C++14 Guidelines** (first released in 2017 for the Adaptive AUTOSAR platform) extended MISRA C++:2008 for C++14. They also contained guidance on design, toolchain and documentation, not only on code.
- **MISRA C++:2023** (published October 2023) merges the two efforts. It targets ISO/IEC 14882:2017 (C++17), integrates AUTOSAR C++14 guidance and reports 179 guidelines. Its focus is implementation-level guidance, not design or process topics.

#### Structure and Themes

MISRA C++:2023 uses a hierarchical numbering scheme (for example Rule 4.1.1, Rule 0.3.2). Guidelines are classified as rules or directives, and carry category, decidability and scope information, similar to MISRA C.

Representative themes (paraphrased):

| Theme | Intent |
| --- | --- |
| **Language conformance** (for example Rule 4.1.1) | The program must conform to C++17. |
| **Deprecated features** (for example Rule 4.1.2) | Avoid features marked deprecated. |
| **Preconditions** (for example Rule 0.3.2) | A call must not violate the callee's preconditions. |
| **Lifetime and object access** | No access to objects outside their lifetime. |
| **Conversions and casts** | Restrict implicit conversions and avoid risky explicit casts. |
| **Special member functions** | Define copy, move and destruction behavior coherently for resource-owning classes. |
| **Resource management** | Prefer automatic, scope-bound management (RAII). Restrict dynamic memory. |
| **Exception handling** | Exceptions are not banned wholesale, but their use is constrained. Throwing and catching must be predictable. |
| **Templates and generic code** | Limit patterns that make behavior hard to analyze. |
| **Undefined and unspecified behavior** | Systematically avoid the behaviors the standard leaves open. |

Differences from MISRA C:2012 worth noting: C++ has no equivalent of MISRA C's essential type model. MISRA C++:2023 restricts standard conversions through its own set of guidelines instead.

#### Migrating Between Editions

| From | To | Practical advice |
| --- | --- | --- |
| MISRA C++:2008 | MISRA C++:2023 | Map old rule IDs to new ones, preserve deviation history where the rule intent matches, and re-run the baseline on a C++17 toolchain. |
| AUTOSAR C++14 | MISRA C++:2023 | Many guidelines carry over. Guidance on design and documentation topics may have no direct counterpart, so retain it as project policy if needed. |
| MISRA C:2012 | MISRA C:2023 or 2025 | Largely continuous. Update tool configuration, re-check renumbered guidelines and review the modified rules. |

---

### SEI CERT C and C++

#### Philosophy

The CERT standards focus on **security**: avoiding undefined and unspecified behavior and unsafe library use that attackers can exploit. They are organized as **rules** (violations are likely to lead to defects or vulnerabilities) and **recommendations** (good practice, lower urgency). Rules are paired with examples of non-compliant and compliant code and with mapping to Common Weakness Enumeration (CWE) entries.

Rule identifiers consist of a three-letter topic prefix, a two-digit number and a language suffix (for example `STR31-C` or `MEM50-CPP`). Recommendations use the same format but with lower numbers by convention (for example `INT01-C`).

#### Topic Prefixes (C)

| Prefix | Area |
| --- | --- |
| PRE | Preprocessor |
| DCL | Declarations and initialization |
| EXP | Expressions |
| INT | Integers |
| FLP | Floating point |
| ARR | Arrays |
| STR | Characters and strings |
| MEM | Memory management |
| FIO | Input and output |
| ENV | Environment |
| SIG | Signals |
| ERR | Error handling |
| API | Application programming interfaces |
| CON | Concurrency |
| MSC | Miscellaneous |
| POS / WIN | POSIX and Windows specific |

C++ uses analogous prefixes (for example DCL, EXP, CTR for containers, STR, MEM, OOP for object-oriented programming, ERR, CON, MSC).

#### Risk Assessment and Priority

CERT assigns each rule three ratings, each from 1 to 3:

| Factor | 1 | 2 | 3 |
| --- | --- | --- | --- |
| **Severity** (consequence if the rule is violated) | Low | Medium | High |
| **Likelihood** (that a violation leads to an exploitable flaw) | Unlikely | Probable | Likely |
| **Remediation cost** | High | Medium | Low |

The priority is the product:

$$P = S \times L \times R$$

Possible values are 1, 2, 3, 4, 6, 8, 9, 12, 18 and 27. These map to levels: **L1** for $P \ge 12$ (highest urgency), **L2** for $6 \le P \le 9$, and **L3** for $P \le 4$. Because a low remediation cost raises the score, cheap fixes of serious defects rank first.

#### Representative Rules

Descriptions are paraphrased.

| Rule | Topic |
| --- | --- |
| EXP33-C | Do not read uninitialized memory. |
| EXP34-C | Do not dereference null pointers. |
| INT30-C | Ensure unsigned integer operations do not wrap. |
| INT32-C | Ensure signed integer operations do not overflow. |
| INT34-C | Do not shift by a negative amount or by at least the operand width. |
| FLP30-C | Do not use floating-point variables as loop counters. |
| ARR30-C | Do not form out-of-bounds pointers or array subscripts. |
| ARR38-C | Ensure library functions do not form invalid pointers. |
| STR31-C | Guarantee that string storage has room for the characters and the terminator. |
| MEM30-C | Do not access freed memory. |
| MEM31-C | Free dynamically allocated memory exactly once. |
| FIO30-C | Exclude user input from format strings. |
| ERR33-C | Detect and handle standard library errors. |
| ENV33-C | Do not call `system()`. |
| SIG30-C | Call only asynchronous-safe functions within signal handlers. |
| CON33-C | Avoid race conditions when using library functions. |
| MSC30-C | Do not use `rand()` where unpredictability is needed. |
| MEM50-CPP | Do not access freed memory (C++). |
| ERR50-CPP | Do not abruptly terminate the program (C++). |
| OOP50-CPP | Do not invoke virtual functions from constructors or destructors. |
| OOP54-CPP | Handle self-copy assignment gracefully. |
| CTR50-CPP | Guarantee container indices and iterators are within valid range. |

[Inference] The CERT wiki is a living document and individual rules may be revised after the last printed edition, so check the wiki for the current state of a rule before relying on its text.

---

### Comparing MISRA and CERT

| Aspect | MISRA C / C++ | SEI CERT C / C++ |
| --- | --- | --- |
| **Main goal** | Predictable, analyzable, reviewable code for safety-related systems | Prevent defects that lead to vulnerabilities |
| **Style** | Restrictive subset. Often forbids constructs that are legal but risky | Targets specific unsafe patterns, often permitting legal use with proper checks |
| **Obligation model** | Mandatory, Required, Advisory | Rules and recommendations, with risk-based priority |
| **Deviation process** | Formal, defined by MISRA Compliance | Not prescribed. Organizations define their own |
| **Compliance claim** | Defined framework (GEP, GCS, deviations) | No formal compliance scheme from the standard itself |
| **Dynamic memory** | Largely discouraged or forbidden in C. Restricted in C++ | Permitted if managed correctly (allocation, free and use rules) |
| **Typical certification role** | Referenced as the coding standard in safety lifecycles | Used as security evidence and for defect prevention |
| **Licensing** | Purchased document, text copyrighted | Freely available online |

Approximate overlaps (the exact correspondence is partial and depends on the edition):

| MISRA C guideline theme | Related CERT rule |
| --- | --- |
| Rule 9.1 (uninitialized read) | EXP33-C |
| Rule 13.2 (evaluation order) | EXP30-C |
| Rule 18.1 (pointer arithmetic bounds) | ARR30-C, ARR38-C |
| Rule 22.2 (free only allocated memory) | MEM34-C |
| Dir 4.7 and Rule 17.7 (check return values) | ERR33-C |
| Rule 1.3 (undefined behavior) | Many rules across EXP, INT, ARR, MEM |

Combining the two is common. MISRA supplies the restricted subset and compliance framework, and CERT adds attack-oriented rules (format strings, string handling, concurrency and library misuse) that MISRA does not emphasize.

---

### Relationship to Functional Safety and Certification

Functional safety standards do not publish their own coding rules. They require that the project **define and enforce** one appropriate to the integrity level.

| Standard | Expectation (summary) |
| --- | --- |
| IEC 61508-3 | Software development uses a coding standard or a defined language subset, with stricter measures at higher SIL. |
| ISO 13849-1 / IEC 62061 | Safety-related application software follows coding guidelines and a defined development process. |
| ISO 26262-6 | Language subsets, enforcement of low complexity, defensive implementation and style guides are recommended, with strength increasing with ASIL. |
| IEC 62304 | Requires software development planning and verification. Coding standards are expected as part of the plan for higher safety classes. |
| DO-178C | Requires software code standards to be defined and complied with. |
| EN 50128 / EN 50716 | Recommends defined coding standards and restricted language subsets, with strength rising with SIL. |

Assessors typically check four things: that the **standard and edition are named** in the safety plan, that the **enforcement method** is documented (the GEP in MISRA terms), that **tool capabilities and limits** are understood, and that **every deviation** has an approved record. A deviation is acceptable evidence. An undocumented violation is a finding.

---

### Adoption Workflow

```mermaid
flowchart TD
    A["Select standard and edition: MISRA C:2025, MISRA C++:2023, CERT"] --> B["Fix language dialect, compiler and flags: C11 or C++17"]
    B --> C["Write the Guideline Enforcement Plan"]
    C --> D["Baseline analysis of existing code"]
    D --> E{"Legacy or third-party code?"}
    E -- "Yes" --> F["Classify as adopted code, apply differential policy"]
    E -- "No" --> G["Fix violations in new code"]
    F --> G
    G --> H["Run analysis in CI on every commit"]
    H --> I{"Violations remaining?"}
    I -- "Mandatory" --> G
    I -- "Required or Advisory" --> J["Fix or raise a deviation request"]
    J --> K["Approve and record in the deviation register"]
    K --> L["Produce Guideline Compliance Summary and archive evidence"]
    I -- "None" --> L
```

**Key Points**

- Choose the standard and edition at project start and record them in the safety plan.
- Pin the compiler, version and flags, because several guidelines depend on implementation-defined behavior.
- Introduce the standard to legacy code differentially: new and modified code must comply, while unchanged legacy code is baselined and burned down over time.
- Treat generated code and third-party libraries explicitly, either by compliance, by exclusion with a documented argument or by an isolation boundary.
- Keep the deviation register under version control next to the code.

---

### Tooling and Automation

| Tool class | Examples | Role |
| --- | --- | --- |
| **Compiler warnings** | GCC and Clang flags such as `-Wall -Wextra -Wconversion -Wshadow` | First line of defense. Cheap and fast. |
| **Commercial static analyzers** | Helix QAC (Perforce), Parasoft C/C++test, LDRA, Polyspace, Coverity, Klocwork, CodeSonar, PC-lint Plus, Axivion | Documented MISRA and CERT coverage, compliance reports. Often the choice for certification evidence. |
| **Open-source analyzers** | Cppcheck (including a MISRA addon that needs user-supplied rule texts because of licensing, and a CERT addon), clang-tidy (`cert-*`, `bugprone-*` checks) | Useful early feedback. Coverage is partial and not equivalent to a full MISRA compliance tool. |
| **Dynamic analysis (host)** | AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, Valgrind, fuzzers | Find defects that static analysis misses. Usually run on host builds, not on the target. |
| **Formal and abstract-interpretation tools** | Polyspace Code Prover, Frama-C, Astrée | Prove absence of certain run-time errors. |
| **Unit testing and coverage** | Unity, CppUTest, GoogleTest with gcov, commercial coverage tools | Requirement-based tests and structural coverage. |

Tool considerations:

- **Decidability limits:** a tool cannot decide every undecidable guideline, so the GEP assigns such guidelines to manual review or to a combination of tools.
- **False positives and false negatives:** both occur. Record how the tool's results are triaged.
- **Tool qualification:** at higher integrity levels, assessors may ask for a tool confidence argument (classification, validation against test suites, or qualification kits).
- **Metric of progress:** track violation density and enforcement coverage:

$$D_v = \frac{N_{viol}}{\text{KLOC}} \qquad\qquad E = \frac{N_{enforced}}{N_{enforceable}}$$

For example, a published rule-enforcement datasheet for one tool reported 125 of 175 statically enforceable MISRA C++:2023 rules as enforced, giving $E = 125/175 \approx 0.71$ (about 70%). Always read a vendor's current coverage statement for your exact edition.

---

### Worked Example 1: Refactoring a Frame Parser

A robot joint controller receives a 4-byte speed frame over a serial link. The first version works in tests but violates several MISRA C and CERT guidelines.

**Example**

Non-compliant version:

```c
#include <stdlib.h>
#include <string.h>

int parse_frame(char *buf, int len)
{
    char *copy = malloc(len);
    memcpy(copy, buf, len);
    int speed = copy[2] << 8 | copy[3];
    if (speed > 1000)
        return -1;
    free(copy);
    return speed;
}
```

Problems (paraphrased guideline themes):

| Defect | Guideline themes |
| --- | --- |
| `malloc` / `free` in a real-time path | MISRA Dir 4.12, Rule 21.3 |
| No NULL check on the allocation result | CERT EXP34-C |
| Signed `len` can be negative, then converted to a large `size_t` | CERT ARR38-C, MISRA Dir 4.1 |
| No check that `len` covers bytes 2 and 3 | CERT ARR30-C |
| Plain `char` arithmetic and left shift of a promoted signed value | MISRA essential type rules (Rules 10.x), shift rule (Rule 12.2), CERT INT34-C |
| Mixed operators without parentheses | MISRA Rule 12.1 (Advisory) |
| `if` without braces | MISRA Rule 15.6 |
| Early return leaks the allocation | CERT MEM31-C, MISRA Rule 22.1 |
| Multiple exits | MISRA Rule 15.5 (Advisory) |

Compliant version:

```c
#include <stddef.h>
#include <stdint.h>

#define FRAME_MIN_LEN  (4U)
#define SPEED_MAX_RPM  (1000U)

typedef enum {
    FRAME_OK = 0,
    FRAME_ERR_NULL,
    FRAME_ERR_LENGTH,
    FRAME_ERR_RANGE
} FrameStatus;

FrameStatus parse_frame(const uint8_t *buf, size_t len, uint16_t *speed_rpm)
{
    FrameStatus status = FRAME_OK;

    if ((buf == NULL) || (speed_rpm == NULL)) {
        status = FRAME_ERR_NULL;
    } else if (len < FRAME_MIN_LEN) {
        status = FRAME_ERR_LENGTH;
    } else {
        const uint16_t raw =
            (uint16_t)(((uint16_t)buf[2] << 8U) | (uint16_t)buf[3]);
        if (raw > SPEED_MAX_RPM) {
            status = FRAME_ERR_RANGE;
        } else {
            *speed_rpm = raw;
        }
    }
    return status;
}
```

What changed:

- No dynamic allocation, the function operates on the caller's buffer through a `const` pointer.
- Fixed-width unsigned types and an explicit `size_t` length. The length is validated before indexing.
- Results are reported through an enumerated status so callers can (and must) check them.
- Unsigned operands in the shift, explicit casts, and parentheses make intent and essential types clear. On platforms where `int` is 16 bits, `uint16_t` promotes to `unsigned int`, so the shift remains well defined. On 32-bit `int` platforms it promotes to `int` and the shifted value fits.
- All `if` and `else` bodies use braces, the chain ends with `else`, and a single `return` exits the function.

**Output**

Typical outcome of running a MISRA-capable analyzer: the first version produces multiple findings across the categories above, and the second produces none for the guidelines listed. Exact findings vary by tool, edition and configuration.

---

### Worked Example 2: Checked Arithmetic (CERT INT32-C Pattern)

Control loops accumulate counters and integrate velocities. Signed overflow is undefined behavior, so the check must happen **before** the operation.

**Example**

```c
#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>

bool add_checked(int32_t a, int32_t b, int32_t *out)
{
    bool ok = false;

    if ((out != NULL) &&
        !(((b > 0) && (a > (INT32_MAX - b))) ||
          ((b < 0) && (a < (INT32_MIN - b))))) {
        *out = a + b;
        ok = true;
    }
    return ok;
}

int main(void)
{
    int32_t r = 0;

    bool ok1 = add_checked(2000000000, 100000000, &r);
    printf("ok=%d r=%d\n", (int)ok1, (int)r);

    bool ok2 = add_checked(2000000000, 200000000, &r);
    printf("ok=%d r=%d\n", (int)ok2, (int)r);

    return 0;
}
```

**Output**

```text
ok=1 r=2100000000
ok=0 r=2100000000
```

The second call is rejected because $2.2 \times 10^9$ exceeds $2^{31}-1 = 2147483647$, and the output variable keeps its previous value. The `printf` calls are for the host demonstration only. MISRA C restricts the standard I/O library in production code, so a deployment build would report the result through the project's own logging interface.

---

### Worked Example 3: C++17 Code in the Style of MISRA C++:2023 and CERT C++

A fixed-capacity sample window for a filter. It uses no dynamic allocation, no raw owning pointers, no C-style casts, explicit sizes, and does not ignore results.

**Example**

```cpp
#include <array>
#include <cstddef>
#include <cstdint>
#include <iostream>
#include <optional>

namespace robot {

class SampleWindow final {
public:
    static constexpr std::size_t kCapacity {8U};

    SampleWindow() noexcept = default;

    [[nodiscard]] bool push(std::int32_t value) noexcept
    {
        bool stored {false};
        if (count_ < kCapacity) {
            data_[count_] = value;
            ++count_;
            stored = true;
        }
        return stored;
    }

    [[nodiscard]] std::optional<std::int32_t> mean() const noexcept
    {
        std::optional<std::int32_t> result {};
        if (count_ > 0U) {
            std::int64_t sum {0};
            for (std::size_t i {0U}; i < count_; ++i) {
                sum += data_[i];
            }
            result = static_cast<std::int32_t>(
                sum / static_cast<std::int64_t>(count_));
        }
        return result;
    }

private:
    std::array<std::int32_t, kCapacity> data_ {};
    std::size_t count_ {0U};
};

}  // namespace robot

int main()
{
    robot::SampleWindow w;
    (void)w.push(10);
    (void)w.push(20);
    (void)w.push(40);

    const auto m = w.mean();
    if (m.has_value()) {
        std::cout << "mean=" << *m << '\n';
    }
    return 0;
}
```

Design points mapped to guideline themes:

| Construct | Theme |
| --- | --- |
| `std::array` and a count instead of heap storage | Restricted dynamic memory, bounded and predictable footprint |
| Guarded indexing (`count_ < kCapacity`) | Container indices within range (CERT CTR50-CPP, MISRA run-time failure themes) |
| `[[nodiscard]]` and explicit `(void)` when a result is intentionally discarded | Results must not be silently ignored |
| `std::optional` for "no mean yet" | No sentinel values and no exceptions needed for a normal condition |
| `static_cast` with wider accumulator type | No C-style casts, explicit and safe narrowing, no overflow in the sum |
| `final`, `noexcept`, default member initializers | Explicit class interface and fully initialized state |
| Uniform brace initialization | Prevents narrowing in initializers |

**Output**

```text
mean=23
```

The mean uses integer division, so $70/3$ truncates to 23. The `std::cout` usage is for the host demonstration. Embedded builds commonly avoid the iostream library for code size, determinism and initialization-order reasons, but that is a project decision and not a universal rule.

---

### Worked Example 4: Tooling Configuration and CI Gate

**Example**

Compiler warnings (host or cross-compiler, adjust flags per toolchain):

```bash
for f in src/*.c; do
  gcc -std=c11 -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion \
      -Wshadow -Wstrict-prototypes -Wmissing-prototypes -Wcast-qual \
      -Wcast-align -Wundef -Wswitch-enum -Werror -Iinclude \
      -c "$f" -o /dev/null || exit 1
done
```

Cppcheck addon configuration, `tools/misra.json`:

```json
{
  "script": "misra.py",
  "args": ["--rule-texts=tools/misra_rule_texts.txt"]
}
```

The rule text file must be supplied by the licensed user, because the guideline text is copyrighted.

Analyzer commands:

```bash
cppcheck --std=c11 --enable=warning,style,portability \
         --inline-suppr --error-exitcode=1 \
         --addon=tools/misra.json --addon=cert \
         -Iinclude src/

clang-tidy -checks='-*,cert-*,bugprone-*' -warnings-as-errors='cert-*' \
           src/*.c -- -std=c11 -Iinclude
```

GitHub Actions workflow:

```yaml
name: coding-standard-gate
on: [push, pull_request]
jobs:
  static-checks:
    runs-on: ubuntu-22.04
    steps:
      - uses: actions/checkout@v4

      - name: Install analyzers
        run: sudo apt-get update && sudo apt-get install -y cppcheck clang-tidy

      - name: Compiler warnings as errors
        run: |
          for f in src/*.c; do
            gcc -std=c11 -Wall -Wextra -Wpedantic -Wconversion -Wsign-conversion \
                -Wshadow -Wstrict-prototypes -Wmissing-prototypes -Werror \
                -Iinclude -c "$f" -o /dev/null || exit 1
          done

      - name: Cppcheck with MISRA and CERT addons
        run: |
          cppcheck --std=c11 --enable=warning,style,portability \
                   --inline-suppr --error-exitcode=1 \
                   --addon=tools/misra.json --addon=cert -Iinclude src/

      - name: clang-tidy CERT checks
        run: clang-tidy -checks='-*,cert-*' -warnings-as-errors='cert-*' src/*.c -- -std=c11 -Iinclude

      - name: Deviation register gate
        run: python3 tools/deviation_gate.py compliance/deviations.csv

      - name: Archive analysis reports
        if: always()
        uses: actions/upload-artifact@v4
        with:
          name: static-analysis-reports
          path: reports/
```

Inline suppression convention linking to the register (the deviation ID is placed in a comment, the suppression comment follows the analyzer's syntax):

```c
/* DEV-001: vendor HAL callback requires void pointer, see compliance/deviations.csv */
/* cppcheck-suppress misra-c2012-11.5 */
Handler *h = (Handler *)ctx;
```

Practical notes:

- Open-source tools provide partial coverage. For a formal MISRA claim, use a tool whose coverage of your edition is documented, and record its limits in the enforcement plan.
- Pin tool versions in a container image so results are reproducible from a release baseline.
- Behavior of flags and checks varies by compiler and tool version, so verify against your toolchain.

---

### Worked Example 5: Deviation Register Gate

A gate script prevents release when a deviation is missing information or targets a guideline that cannot be deviated.

**Example**

`compliance/deviations.csv`:

```csv
id,guideline,category,scope,justification,approver,status
DEV-001,Rule 11.5,Advisory,hal_can.c,"Void pointer conversion required by vendor HAL callback API",J. Rivera,approved
DEV-002,Rule 21.3,Required,legacy_log.c,"",,pending
DEV-003,Rule 9.1,Mandatory,boot.c,"Variable intentionally read before init",A. Chen,approved
DEV-004,Rule 17.2,Required,planner.c,"Bounded recursion depth 4 verified by stack analysis SA-12",A. Chen,approved
```

`tools/deviation_gate.py`:

```python
#!/usr/bin/env python3
"""Release gate for the deviation register."""
import csv
import sys


def check(row):
    issues = []
    category = row["category"].strip().lower()

    if category == "mandatory":
        issues.append("mandatory guideline cannot be deviated")
    if category == "required":
        if not row["justification"].strip():
            issues.append("missing justification")
        if not row["approver"].strip():
            issues.append("missing approver")
    status = row["status"].strip().lower()
    if status != "approved":
        issues.append(f"status is '{row['status'].strip()}', not 'approved'")
    return issues


def main(path):
    total = 0
    with open(path, newline="", encoding="utf-8") as f:
        for row in csv.DictReader(f):
            issues = check(row)
            label = f"{row['id']} ({row['guideline']})"
            if issues:
                print(f"{label}:")
                for issue in issues:
                    print(f"  - {issue}")
                total += len(issues)
            else:
                print(f"{label}: OK")
    verdict = "NOT COMPLIANT" if total else "COMPLIANT"
    print(f"Summary: {total} issue(s) -> {verdict}")
    return 1 if total else 0


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: deviation_gate.py deviations.csv")
        sys.exit(2)
    sys.exit(main(sys.argv[1]))
```

**Output**

```text
DEV-001 (Rule 11.5): OK
DEV-002 (Rule 21.3):
  - missing justification
  - missing approver
  - status is 'pending', not 'approved'
DEV-003 (Rule 9.1):
  - mandatory guideline cannot be deviated
DEV-004 (Rule 17.2): OK
Summary: 4 issue(s) -> NOT COMPLIANT
```

The non-zero exit code fails the CI job. The script checks form, not substance: a human reviewer must still judge whether each justification is sound and whether the residual risk is acceptable.

---

### Worked Example 6: Ranking Findings with the CERT Priority Formula

**Example**

`findings.csv` (illustrative ratings for demonstration, not official CERT ratings):

```csv
rule,location,severity,likelihood,remediation
EXP34-C,motor_if.c:88,3,3,2
INT32-C,pid.c:41,3,2,1
FLP30-C,ramp.c:17,1,1,3
STR31-C,cli.c:120,2,3,3
```

`cert_priority.py`:

```python
#!/usr/bin/env python3
"""Rank findings using P = S x L x R and the CERT level bands."""
import csv
import sys


def level(priority):
    if priority >= 12:
        return "L1"
    if priority >= 6:
        return "L2"
    return "L3"


def main(path):
    rows = []
    with open(path, newline="", encoding="utf-8") as f:
        for r in csv.DictReader(f):
            s = int(r["severity"])
            l = int(r["likelihood"])
            c = int(r["remediation"])
            if not all(1 <= v <= 3 for v in (s, l, c)):
                raise ValueError(f"ratings must be 1..3: {r}")
            p = s * l * c
            rows.append((p, level(p), r["rule"], r["location"]))

    rows.sort(key=lambda x: (-x[0], x[2]))
    for p, lv, rule, loc in rows:
        print(f"{lv}  P{p:<3}{rule:<9}{loc}")


if __name__ == "__main__":
    if len(sys.argv) != 2:
        print("usage: cert_priority.py findings.csv")
        sys.exit(2)
    main(sys.argv[1])
```

**Output**

```text
L1  P18 EXP34-C  motor_if.c:88
L1  P18 STR31-C  cli.c:120
L2  P6  INT32-C  pid.c:41
L3  P3  FLP30-C  ramp.c:17
```

Teams use such a ranking to schedule remediation of a large baseline: fix the L1 items first.

---

### Robotics-Specific Considerations

| Topic | Guidance |
| --- | --- |
| **Certified boundary** | Apply the full standard (and its compliance documentation) to the safety partition: safety monitors, safe-state logic, diagnostics and safety communication. Complex non-safety software (perception, planning, UI) may follow a lighter profile, provided freedom from interference is demonstrated. |
| **ROS 2 and middleware** | The client libraries and many middleware stacks use dynamic allocation, exceptions, templates and threads that conflict with strict safety subsets. Typical practice is to keep them outside the safety function and treat them as untrusted inputs across a validated interface. |
| **Vendor HAL and BSP code** | Often non-compliant. Treat as adopted code, wrap it behind a thin compliant adapter, and document deviations for unavoidable constructs such as register access through casts. |
| **Hardware access** | Memory-mapped I/O needs integer-to-pointer conversions and `volatile`. Confine them to a small, reviewed, deviation-covered module. |
| **Generated code** | Code from model-based tools (for example controller generators) must be configured for the target standard, and the generator needs a tool confidence argument. Some tools offer MISRA-oriented configuration, but confirm coverage and any necessary deviations. |
| **Third-party libraries** | Prefer libraries with documented compliance. Otherwise wrap, isolate or exclude them from the safety boundary. |
| **Compiler and language mode** | Choose an explicit standard mode (C11, C++17), disable language extensions where possible, and pin the version. |
| **Real-time properties** | Combine the standard with worst-case execution time and stack analysis. Bans on recursion and dynamic allocation are enablers for those analyses. |
| **Security linkage** | A network-reachable safety function is only as safe as its input handling. Add CERT rules for parsing, string handling and concurrency. |
| **Alternatives** | Ada/SPARK and Rust offer stronger language-level guarantees. [Inference] Their adoption in certified robotics varies by integrity level, domain, qualified toolchain availability and assessor acceptance, so agree on the approach with the certification body early. |

---

### Common Pitfalls

- **Counting violations instead of managing compliance.** A tool report is not a compliance claim. The enforcement plan, compliance summary and deviation records are required.
- **Unpinned toolchain.** A compiler upgrade can change implementation-defined behavior or analysis results and invalidate earlier evidence.
- **Blanket suppression.** Disabling a guideline globally to silence a tool defeats the purpose. Suppress narrowly, with a recorded justification.
- **Deviating Mandatory guidelines.** Not permitted. Redesign instead.
- **Ignoring undecidable guidelines.** If no tool checks a guideline, assign it to review and record that decision.
- **Style over substance.** Satisfying superficial rules (braces, naming) while ignoring design-level hazards such as shared mutable state and unchecked inputs.
- **Applying the standard to everything uniformly.** Overly strict rules on non-safety code raise cost, while too little rigor on the safety partition invites findings. Define scope deliberately.
- **Mixing editions silently.** Rule numbers and categories differ between editions. Name the edition in every record.
- **Treating CERT and MISRA as interchangeable.** They overlap, but each covers issues the other does not.
- **No treatment of third-party code.** Unclassified libraries become the largest source of unexplained findings.
- **Late adoption.** Retrofitting a standard to a large code base late in the project is expensive. Adopt it from the first commit, or use a differential policy for legacy code.

---

### Practical Checklist

**Key Points**

- Name the standard, edition and language dialect in the safety plan.
- Write a Guideline Enforcement Plan that assigns each guideline to a tool or a review.
- Establish a baseline, then require new and changed code to comply.
- Run compiler warnings, static analysis and (on host) sanitizers in CI on every commit.
- Keep deviations in a version-controlled register with justification, risk and approver, and block release on incomplete records.
- Classify third-party, generated and vendor code explicitly.
- Add CERT rules wherever inputs cross a trust boundary.
- Pin and document tool versions, and keep the evidence for each release baseline.
- Re-assess the standard choice when the language version, platform or integrity level changes.

---

### Emerging Directions

| Topic | Note |
| --- | --- |
| **C++20 and later** | [Inference] MISRA C++:2023 targets C++17, and guidance for later language versions is being discussed in the community. Check the MISRA Consortium's publications for any updates. |
| **Memory-safe languages** | Interest in Rust and similar languages is growing for safety-related and security-sensitive software. The practical questions are qualified toolchains, certification precedent and interoperability with existing C/C++. |
| **AI-assisted code generation** | Generated code must be treated like any other code: subject to the same standard, analysis and review. Compliance cannot be assumed from the generator. |
| **SBOM and supply chain** | Cybersecurity regulation is pushing teams to document third-party components, which interacts with how adopted code is classified. |
| **Continuous compliance** | Automated evidence generation shortens assessment cycles, but independent assessor judgment is still required. |

---

### Conclusion

Safe coding standards turn the permissive semantics of C and C++ into a predictable, analyzable subset. MISRA C and MISRA C++ provide a restrictive, safety-oriented rule set together with a formal compliance framework built on enforcement plans, compliance summaries and controlled deviations. SEI CERT C and C++ add a security-oriented catalog of specific defect patterns ranked by risk. Used together and enforced by automated analysis in CI, they reduce systematic software faults, give assessors concrete evidence, and keep the safety-relevant code small and reviewable. Standards, editions and tool coverage evolve, so confirm requirements against the current licensed documents and your certification body before fixing your compliance strategy.

**Related Topics**

- Static Analysis and Abstract Interpretation Tools
- Undefined, Unspecified and Implementation-Defined Behavior in C and C++
- Tool Qualification and Tool Confidence Levels
- Freedom from Interference and Memory Protection
- Defensive Programming and Run-Time Error Handling
- Structural Coverage and MC/DC
- Worst-Case Execution Time and Stack Analysis
- Secure Coding for Connected Robots (IEC 62443, Cyber Resilience Act)
- Memory-Safe Languages for Safety-Critical Systems (Rust, Ada/SPARK)
- Managing Legacy and Third-Party Code in Certified Projects