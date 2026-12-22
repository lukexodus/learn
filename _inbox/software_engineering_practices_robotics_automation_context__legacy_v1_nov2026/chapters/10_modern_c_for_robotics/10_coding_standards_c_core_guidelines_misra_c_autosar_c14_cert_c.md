## Coding Standards (C++ Core Guidelines, MISRA C++, AUTOSAR C++14, CERT C++)


### Overview

C++ gives the programmer direct control over memory, hardware, and timing, and it leaves many constructs with undefined, unspecified, or implementation-defined behavior. A **coding standard** is a curated set of rules that restricts the language to a subset, or prescribes idioms within it, so that programs are safer, more analyzable, and more consistent across a team. Robotics and automation code is often deployed on machines that can injure people or damage equipment. It is also written by mixed teams (controls engineers, perception researchers, embedded developers) and it interfaces with hardware. That makes a shared, enforceable standard a practical necessity, and in regulated domains a compliance expectation.

Four standards dominate industrial discussion:

- **C++ Core Guidelines**: an open, community-maintained set of design guidelines edited by Bjarne Stroustrup and Herb Sutter. It is philosophy-driven and is not a certification artifact.
- **MISRA C++**: a proprietary, safety-oriented subset originating in the automotive industry. The 2008 edition targets C++03, and the 2023 edition targets C++17.
- **AUTOSAR C++14**: a rule set for C++14 written for the AUTOSAR Adaptive Platform. It extends MISRA C++:2008 and was later folded into MISRA C++:2023.
- **SEI CERT C++**: a security-focused standard from Carnegie Mellon's Software Engineering Institute. It is organized around known vulnerability and defect patterns.

**Key Points**

- A coding standard is not a safety standard. Following MISRA C++ does not by itself make a system compliant with ISO 26262, IEC 61508, or ISO 13849. It is one input (a "language subset" or "coding guideline" measure) among many required process and verification activities.
- The standards differ in purpose: Core Guidelines teach modern C++ design, MISRA and AUTOSAR restrict the language for predictability and analyzability, and CERT prevents exploitable defects.
- Rules are only valuable if they are **enforced by tooling in CI** and if exceptions go through a documented **deviation** process.
- Rule counts, numbering, category assignments, and dates cited here reflect the author's understanding of the published documents. Verify them against the current official versions before citing them in a compliance plan.
- MISRA documents are copyrighted and sold by the MISRA consortium, so this reference paraphrases rules rather than reproducing text. AUTOSAR C++14 guidelines were published openly as a PDF, the Core Guidelines are on GitHub, and CERT is a public wiki.
- No software rule set replaces hardware protections (safe torque off, emergency stops, watchdogs) or a documented fault-management design.

### Why Robotics Needs a Standard

| Robotics risk | How a standard helps |
| --- | --- |
| Undefined behavior corrupting an actuator command | Bans or constrains constructs that trigger it (unchecked casts, uninitialized reads, out-of-range conversions) |
| Non-deterministic latency in a control loop | Restricts dynamic allocation, exceptions, and recursion on real-time paths |
| Parsing untrusted CAN, serial, or network frames | Security rules (bounds, integer safety, string handling) reduce exploitable defects |
| Large teams with inconsistent style and idioms | A single rule set makes review faster and defects easier to spot |
| Safety certification and audits | Evidence of a language subset and enforcement process supports functional-safety arguments |
| Long-lived code and staff turnover | Rules encode institutional knowledge about pitfalls |
| Integrating third-party code (ROS 2, Eigen, Boost) | Standards define how to isolate and treat code you do not control |

### Lineage and Landscape

```mermaid
flowchart LR
    A[MISRA C++:2008<br/>C++03 subset, 228 rules] --> B[AUTOSAR C++14<br/>2018, extends MISRA 2008<br/>for C++11/14]
    A --> C[MISRA C++:2023<br/>C++17]
    B --> C
    D[JSF AV C++ 2005<br/>High Integrity C++] -.influence.-> A
    E[SEI CERT C++<br/>security-focused wiki] -.overlaps.-> C
    F[C++ Core Guidelines<br/>2015 onward, open, evolving] -.overlaps.-> C
    F -.enforced by.-> G[clang-tidy, Core Check, GSL]
```

| Standard | First published | Target language | Owner | Licence and access | Primary goal |
| --- | --- | --- | --- | --- | --- |
| C++ Core Guidelines | 2015 (ongoing) | Modern C++ (tracks recent standards) | Open community, editors Stroustrup and Sutter | Open (GitHub) | Teach and encourage good modern C++ |
| MISRA C++:2008 | 2008 | C++03 | MISRA consortium | Purchase | Safety and predictability |
| AUTOSAR C++14 | 2018 | C++14 | AUTOSAR consortium | Free PDF | Safety and security for automotive adaptive software |
| MISRA C++:2023 | 2023 | C++17 | MISRA consortium | Purchase | Unified, modernized safety subset |
| SEI CERT C++ | Wiki since about 2008, 2016 edition snapshot | Primarily C++11/14 concepts [Unverified for exact scope] | Carnegie Mellon SEI | Free wiki | Secure coding, vulnerability prevention |

Other standards in the same family include JSF AV C++ (Lockheed Martin, aerospace, 2005) and High Integrity C++ (Programming Research). They are older and mostly superseded, but they appear in legacy defense and avionics projects.

### C++ Core Guidelines

#### Philosophy

The Core Guidelines aim to make C++ code type-safe, resource-safe, and free of most undefined behavior by using a "superset of a subset": add a small library of vocabulary types (the **Guidelines Support Library**, GSL) and then ban the unsafe constructs the library replaces. The guidelines emphasize static typing, expressing intent in interfaces, RAII (Resource Acquisition Is Initialization, where a resource's lifetime is tied to an object's scope), immutability by default, and letting the compiler and tools verify invariants.

Rules use a stable ID scheme: a section letter or letters plus a number.

| Section | Topic | Sample rules |
| --- | --- | --- |
| P | Philosophy | P.1 express ideas directly in code, P.5 prefer compile-time checking to run-time checking |
| I | Interfaces | I.4 make interfaces precisely and strongly typed, I.12 declare a pointer that must not be null as `not_null` |
| F | Functions | F.15 prefer simple conventional ways of passing information |
| C | Classes | C.20 rule of zero, C.21 define or delete all special members together, C.46 make single-argument constructors `explicit` |
| R | Resource management | R.1 manage resources automatically using RAII, R.3 a raw pointer is non-owning, R.11 avoid calling `new` and `delete` explicitly |
| ES | Expressions and statements | ES.20 always initialize an object, ES.45 avoid magic constants, ES.46 avoid lossy narrowing conversions, ES.48 avoid casts |
| E | Error handling | E.6 use RAII to prevent leaks, E.12 use `noexcept` when throwing is impossible or unacceptable |
| Con | Constants and immutability | Con.1 by default make objects immutable |
| CP | Concurrency | CP.2 avoid data races, CP.20 use RAII, never plain `lock()`/`unlock()` |
| T | Templates | T.10 specify concepts for all template arguments |
| SL | Standard library | SL.con.1 prefer `std::array` or `std::vector` over C arrays |
| Per | Performance | Per.1 do not optimize without reason |
| Pro | Profiles | Type, bounds, and lifetime safety profiles |

Each rule includes a reason, examples, an enforcement note (how a tool might detect it), and sometimes exceptions.

#### The Guidelines Support Library

The GSL supplies types that make guideline-compliant code practical. A widely used implementation is Microsoft's GSL, and other implementations exist [Unverified for current maintenance status].

| GSL facility | Purpose |
| --- | --- |
| `gsl::not_null<T>` | Pointer that cannot be null, checked at construction |
| `gsl::span<T>` | Bounds-carrying view of contiguous data (the model for `std::span`) |
| `gsl::owner<T*>` | Annotation for an owning raw pointer in legacy code, so analyzers can track ownership |
| `gsl::narrow<T>(x)` | Checked narrowing conversion that throws `gsl::narrowing_error` on value change |
| `gsl::narrow_cast<T>(x)` | Explicit, documented unchecked narrowing |
| `Expects(cond)` / `Ensures(cond)` | Precondition and postcondition checks, with a configurable violation response (terminate by default) |
| `gsl::finally(f)` | Scope guard that runs a callable at scope exit |

```cpp
#include <gsl/gsl>
#include <numeric>

struct Config { double maxSpeed; };

double meanSpeed(gsl::not_null<const Config*> cfg, gsl::span<const double> samples) {
    Expects(!samples.empty());                                   // precondition, part of the interface contract
    const double sum = std::accumulate(samples.begin(), samples.end(), 0.0);
    const double mean = sum / gsl::narrow_cast<double>(samples.size());
    Ensures(mean <= cfg->maxSpeed * 1.001 || mean >= 0.0);       // illustrative postcondition
    return mean;
}
```

#### Profiles

The Core Guidelines define three **profiles**, named groups of rules that together deliver a guarantee.

| Profile | Guarantee | Main mechanisms |
| --- | --- | --- |
| Type | No use of an object as the wrong type | Ban `reinterpret_cast`, unions for punning, C-style casts, uninitialized reads |
| Bounds | No out-of-range access | Replace pointer arithmetic and arrays with `span`, `array`, and `vector` |
| Lifetime | No use of dangling pointers or references | Ownership discipline and static lifetime analysis |

Profiles have been discussed for standardization, and to the author's knowledge they are not a published ISO requirement [Unverified for current committee status]. In practice, profile checking is done by tools (clang-tidy checks and the Visual C++ Core Check analyzer) rather than by the compiler alone.

#### Enforcement Tooling

| Tool | Coverage |
| --- | --- |
| clang-tidy `cppcoreguidelines-*` checks | A subset of the guidelines (for example `cppcoreguidelines-owning-memory`, `-init-variables`, `-pro-type-reinterpret-cast`, `-pro-bounds-pointer-arithmetic`, `-special-member-functions`, `-narrowing-conversions`, `-avoid-goto`) |
| Visual Studio C++ Core Check | Core Guidelines checker for MSVC |
| Commercial analyzers (for example Parasoft, Helix QAC, Polyspace, Coverity, CodeSonar) | Varies by vendor and version |

No tool enforces all guidelines, because many require semantic judgment (for example, whether an interface is "precisely typed").

**Strengths and limits**

- Strengths: open, evolves with the language, explains the reasoning, and the fastest route to modern idioms (RAII, smart pointers, concepts, `span`).
- Limits: it is not a formally auditable rule set with fixed categories, some rules are subjective, and it does not restrict features (such as exceptions or dynamic allocation) that hard real-time projects often prohibit.

### MISRA C++

#### MISRA C++:2008

MISRA C++:2008 defines **228 rules** for the C++03 language. Rules are categorized as Required, Advisory, or Document. It targets safety-critical embedded software, restricts dynamic behavior, and limits the standard library. Representative rules (paraphrased) include a ban on dynamic heap allocation (Rule 18-4-1), a requirement that the final clause of a `switch` be `default` (Rule 6-4-6), a ban on unreachable code (Rule 0-1-1), and a ban on `<cstdio>` (Rule 27-0-1).

The 2008 edition predates C++11, so it says nothing about smart pointers, `constexpr`, `nullptr`, move semantics, lambdas, or `std::thread`. Projects using modern C++ needed AUTOSAR C++14 or the 2023 edition.

#### MISRA C++:2023

MISRA C++:2023 was published in October 2023 for **C++17**. It consolidates the guidance of MISRA C++:2008 and AUTOSAR C++14 into a single modern document. It is reported to contain about **179 guidelines** [Unverified: confirm the count in the current edition].

Notable structural features:

| Feature | Description |
| --- | --- |
| Categories | Mandatory, Required, and Advisory [Unverified for how many guidelines fall in each category] |
| Rules and directives | Rules are checkable from source. Directives require judgment or process evidence |
| Decidability | Guidelines are labeled decidable or undecidable, which tells tool users whether a static analyzer can in principle give exact results |
| Scope | Guidelines are labeled single translation unit or system, indicating whether cross-file analysis is required |
| Rationale and examples | Each guideline includes a rationale, exceptions, and code examples, in the style of the 2012 C guidance |
| Language basis | Written against the C++17 standard, so it covers `constexpr`, `auto`, structured bindings, lambdas, smart pointers, and threads |

Illustrative guideline themes (paraphrased, and numbering should be checked against the document): forbidding undefined and critical unspecified behavior, requiring that a function's preconditions never be violated, constraining dynamic memory to automatic management, and restricting casts and implicit conversions.

#### Compliance Process (MISRA Compliance:2020)

MISRA publishes a companion document, *MISRA Compliance:2020*, which defines what it means to comply with a MISRA guideline set. Key artifacts:

| Artifact | Purpose |
| --- | --- |
| Guideline Enforcement Plan (GEP) | How each guideline will be checked (which tool, review, or test) |
| Guideline Re-categorization Plan (GRP) | Any tightening of category (for example, treating an Advisory as Required), which is permitted, while loosening is not |
| Deviation records | Documented justification for each departure from a Required guideline |
| Guideline Compliance Summary (GCS) | Per-guideline status reported for the project (compliant, deviations, disapplied) |
| Tool qualification and configuration evidence | Show that checking tools are appropriate for use |

The rules of the category system:

- **Mandatory** guidelines cannot be deviated from.
- **Required** guidelines can be deviated from only with a formal, documented deviation.
- **Advisory** guidelines may be disapplied, with the decision recorded.

```mermaid
flowchart TD
    A[Rule violation detected] --> B{Guideline category}
    B -->|Mandatory| C[Fix the code, no deviation allowed]
    B -->|Required| D{Fix practical?}
    B -->|Advisory| E{Fix practical?}
    D -->|Yes| C
    D -->|No| F[Write deviation record: rationale, scope, risk, approval]
    E -->|Yes| C
    E -->|No| G[Record disapplication in compliance summary]
    F --> H[Suppress narrowly with a tagged annotation]
    G --> H
    H --> I[Review deviations periodically and at each release]
```

### AUTOSAR C++14

#### Origin and Scope

The AUTOSAR consortium published the **Guidelines for the use of the C++14 language in critical and safety-related systems** in 2018 (first alongside the AUTOSAR Adaptive Platform release 18-10). The Adaptive Platform is written in modern C++ for high-performance automotive computing such as autonomous driving. Because MISRA C++:2008 was tied to C++03, AUTOSAR extended it to cover C++11 and C++14 features.

The document contains roughly 340 rules [Unverified: check the exact count in the version you use]. It has since been superseded in practice: MISRA C++:2023 was developed jointly to unify the two, and the AUTOSAR guidance is no longer developed separately [Unverified for the formal status]. Many projects still cite AUTOSAR C++14 because their toolchain or customer contracts require it.

#### Rule Identification

| Prefix | Meaning | Example |
| --- | --- | --- |
| `M` + number | Carried over from MISRA C++:2008 (with the MISRA number) | M11-0-1: member data in non-POD classes shall be private |
| `A` + number | New rule added by AUTOSAR | A18-5-2: non-placement `new` and `delete` expressions shall not be used |

Each rule has a category (Required or Advisory) and an **automation level** indicating whether a tool can check it fully, partially, or not at all. Representative rules (paraphrased):

| Rule | Topic |
| --- | --- |
| A5-1-1 | Do not use literal values other than for initialization. Use named constants |
| A5-2-2 | Do not use C-style casts |
| A7-1-1 | Use `const` or `constexpr` for immutable data |
| A12-0-1 | If a class declares any of the five special member functions, it shall declare all of them |
| A12-1-4 | Single-argument constructors of fundamental type shall be `explicit` |
| A15-4-4 | A non-throwing function shall carry a `noexcept` specification |
| A18-1-1 | Do not use C-style arrays |
| A18-5-1 | Do not use `malloc`, `calloc`, `realloc`, or `free` |
| A18-5-5 | Memory management functions must have deterministic behavior (bounded worst-case time, no fragmentation, thread-safe) |
| A4-7-1 | An integer expression shall not lead to data loss |

The dynamic memory stance is the notable difference from MISRA C++:2008. AUTOSAR does not ban dynamic allocation outright. It bans raw `new`/`delete` expressions (use `std::make_unique` and containers) and requires that any allocator used meet determinism criteria, while many projects still restrict allocation to the initialization phase.

### SEI CERT C++

#### Structure

The SEI CERT C++ Coding Standard is a publicly maintained wiki. Its purpose is to eliminate coding practices that lead to security vulnerabilities and undefined behavior.

| Element | Description |
| --- | --- |
| Rules | Mandatory to follow to claim conformance. Numbered 50–99 within each section |
| Recommendations | Advisory guidance, numbered 01–49 |
| Sections | Three-letter prefixes such as DCL (declarations), EXP (expressions), INT (integers), CTR (containers), STR (strings), MEM (memory), ERR (error handling), OOP (classes), CON (concurrency), FIO (I/O), MSC (miscellaneous) |
| ID format | Section, number, and `-CPP`, for example `MEM51-CPP` |
| Risk assessment | Each rule has severity, likelihood, remediation cost, a computed priority, and a level (L1 highest to L3 lowest) |

Representative rules (paraphrased):

| ID | Topic |
| --- | --- |
| DCL50-CPP | Do not define a C-style variadic function |
| EXP53-CPP | Do not read uninitialized memory |
| MEM50-CPP | Do not access freed memory |
| MEM51-CPP | Properly deallocate dynamically allocated resources |
| CTR50-CPP | Guarantee that container indices and iterators are within the valid range |
| ERR50-CPP | Do not abruptly terminate the program |
| ERR57-CPP | Do not leak resources when handling exceptions |
| OOP54-CPP | Gracefully handle self-copy assignment |
| CON50-CPP | Do not destroy a mutex while it is locked |
| STR50-CPP | Guarantee that storage for strings has sufficient space for character data and the null terminator |
| MSC50-CPP | Do not use `std::rand()` for generating pseudorandom numbers |

The priority ranking makes CERT convenient for triage. A team with a large legacy codebase can fix all L1 findings first.

The wiki's coverage of C++17 and later features lags the language, and its update cadence is slow [Unverified for the current state]. The clang-tidy `cert-*` checks implement a subset of both the C++ and C rules.

### Comparison

| Aspect | Core Guidelines | MISRA C++:2008 | AUTOSAR C++14 | MISRA C++:2023 | CERT C++ |
| --- | --- | --- | --- | --- | --- |
| Main aim | Good modern C++ design | Predictability and safety | Safety in modern C++14 for automotive | Unified safety subset | Security and defect prevention |
| Language basis | Current C++ | C++03 | C++14 | C++17 | C++11/14 era |
| Style | Advice with reasons, some subjective | Prescriptive, auditable rules | Prescriptive, auditable rules | Prescriptive, auditable rules | Rules with risk ranking |
| Formal categories | No (only "enforce" notes) | Required, Advisory, Document | Required, Advisory (plus automation level) | Mandatory, Required, Advisory | Rules and recommendations, L1–L3 |
| Deviation process | None defined | Defined by MISRA compliance guidance | Aligned with MISRA practices | MISRA Compliance:2020 | None formal |
| Dynamic memory | Encouraged via RAII and smart pointers | Prohibits heap | Bans raw new/delete, requires deterministic allocators | Constrains to automatic management [Unverified for details] | Rules on correct use and lifetime |
| Exceptions | Preferred error-handling mechanism | Permitted with restrictions | Permitted with restrictions (`noexcept` discipline) | Permitted with restrictions [Unverified for details] | Assumes exceptions, rules on safe use |
| Cost | Free | Paid | Free | Paid | Free |
| Auditability for safety cases | Weak | Strong | Strong | Strong | Moderate |
| Tooling | clang-tidy, Core Check | Commercial analyzers | Commercial analyzers, some clang-tidy overlap | Commercial analyzers | clang-tidy `cert-*`, commercial analyzers |

### Overlap Map: How the Standards Treat Common Constructs

| Construct | Core Guidelines | MISRA C++ / AUTOSAR | CERT C++ |
| --- | --- | --- | --- |
| Raw `new` / `delete` | R.11, R.3: avoid, use RAII types | MISRA 2008 18-4-1 (no heap), AUTOSAR A18-5-2 (no explicit new/delete) | MEM50, MEM51: correct lifetime and deallocation |
| C-style casts | ES.48 avoid casts, ES.49 use named casts | AUTOSAR A5-2-2 bans them, MISRA 2023 restricts casts | Rules on cast validity such as EXP55 |
| Uninitialized variables | ES.20 always initialize | Required initialization rules (AUTOSAR M8-5-1 lineage) | EXP53 |
| Narrowing conversions | ES.46 | AUTOSAR A4-7-1 | INT-section rules |
| Special member functions | C.20, C.21 (rule of zero and five) | AUTOSAR A12-0-1 | OOP54, OOP58 |
| Array and pointer arithmetic | Bounds profile, SL.con.1 | AUTOSAR A18-1-1 bans C arrays, MISRA restricts pointer arithmetic | CTR50 |
| Magic numbers | ES.45 | AUTOSAR A5-1-1 | Recommendation-level guidance |
| Locking | CP.20 RAII locks | Concurrency rules in AUTOSAR and MISRA 2023 | CON50 and related |
| Recursion | Discouraged in some contexts | Restricted in most safety subsets | Not a primary topic |
| `goto`, `continue`, multiple exits | ES.76 avoid `goto` | Restricted or banned in MISRA lineage | Not a primary topic |

Rule identifiers in the table are the author's best understanding of each standard, and they should be confirmed against the official documents before you record them in a traceability matrix.

### Worked Example: One Function Through Four Lenses

**Before**

```cpp
#include <cstdint>

class Motor {
public:
    Motor(int id) {
        regs = (volatile std::uint32_t*)(0x40000000 + id * 0x100);   // C-style cast, magic numbers
        history = new double[64];                                    // raw owning pointer
    }
    ~Motor() { delete[] history; }

    void setVelocity(double v) {
        int counts = v * 1000;                                       // narrowing, UB if out of range or NaN
        regs[0] = counts;
    }

    volatile std::uint32_t* regs;                                    // public data
    double* history;                                                 // copy would double-delete
};
```

| Finding | Core Guidelines | AUTOSAR C++14 | CERT C++ |
| --- | --- | --- | --- |
| C-style cast | ES.48, ES.49 | A5-2-2 | Cast-validity rules |
| Magic numbers | ES.45 | A5-1-1 | Recommendation-level |
| Raw owning pointer and `new[]` | R.3, R.11 | A18-5-2, A18-1-1 | MEM50, MEM51 |
| Missing copy/move (double delete on copy) | C.21 | A12-0-1 | OOP54, OOP58 |
| Non-`explicit` constructor | C.46 | A12-1-4 | (design rule) |
| Lossy float-to-int conversion | ES.46 | A4-7-1 | INT-section rules |
| Public data members | C.9 | M11-0-1 | (design rule) |

**After**

```cpp
#include <algorithm>
#include <array>
#include <cmath>
#include <cstdint>

struct MotorRegs {                                     // register block provided by the hardware abstraction layer
    volatile std::uint32_t command;
    volatile std::uint32_t status;
};

class Motor {
public:
    explicit Motor(MotorRegs& regs) noexcept : regs_(regs) {}

    void setVelocity(double radPerSec) noexcept {
        if (!std::isfinite(radPerSec)) {               // NaN or infinity would make the conversion undefined
            stop();
            return;
        }
        const double scaled = std::clamp(radPerSec * kCountsPerRadPerSec, kMinCounts, kMaxCounts);
        const auto counts = static_cast<std::int32_t>(scaled);            // in range by construction
        regs_.command = static_cast<std::uint32_t>(counts);               // modular conversion, well defined
        history_[next_] = radPerSec;
        next_ = (next_ + 1U) % history_.size();
    }

    void stop() noexcept { regs_.command = 0U; }

private:
    static constexpr double kCountsPerRadPerSec = 1000.0;
    static constexpr double kMinCounts = -2147483648.0;
    static constexpr double kMaxCounts = 2147483647.0;
    static constexpr std::size_t kHistory = 64U;

    MotorRegs& regs_;
    std::array<double, kHistory> history_{};           // owned by value, so the rule of zero applies
    std::size_t next_ = 0U;
};
```

The register block itself is created in one small hardware-access layer (for example by mapping a device address). That is the only place where a `reinterpret_cast` is unavoidable, and it should carry a documented deviation and a narrow suppression:

```cpp
// DEVIATION DEV-0012: reinterpret_cast required to map memory-mapped registers.
// Scope: this function only. Rationale and approval: see deviations/DEV-0012.md.
MotorRegs& mapMotor(std::uintptr_t base) {
    // NOLINTNEXTLINE(cppcoreguidelines-pro-type-reinterpret-cast) DEV-0012
    return *reinterpret_cast<MotorRegs*>(base);
}
```

**Key Points**

- The refactor removes the majority of findings by construction (value semantics, `std::array`, `explicit`, named constants), rather than by suppressing warnings.
- The unavoidable hardware access is isolated, documented, and traceable to a deviation record.
- The `noexcept` specification documents that the control step cannot throw, which supports rules on exception discipline in real-time code.

### Enforcement in a Robotics Toolchain

#### Layered Checking

| Layer | Tooling | What it catches |
| --- | --- | --- |
| Compiler warnings | `-Wall -Wextra -Wpedantic -Wconversion -Wshadow -Wnull-dereference -Wreturn-type` with `-Werror` in CI | Many conversion, initialization, and control-flow issues |
| Open static analysis | clang-tidy (`cppcoreguidelines-*`, `cert-*`, `bugprone-*`, `hicpp-*`), Clang Static Analyzer | Rule subsets and defect patterns |
| Commercial analyzers for MISRA or AUTOSAR | Parasoft C/C++test, Perforce Helix QAC, MathWorks Polyspace, Synopsys Coverity, CodeSecure CodeSonar, LDRA, and others | Certified or vendor-documented coverage of MISRA and AUTOSAR guidelines [Unverified for per-guideline coverage] |
| Cppcheck | Free edition has a MISRA add-on aimed at MISRA C. MISRA C++ coverage is in the commercial Premium edition [Unverified for current status] | Basic defect and some rule checks |
| Dynamic checks | AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, fuzzers | Runtime violations that static rules cannot prove |
| Human review | Checklist tied to the rule set | Judgment rules (interface design, naming, ownership clarity) |

No single tool covers a whole standard, and different tools disagree on borderline findings. Record which tool and version verifies each guideline in the enforcement plan.

#### Example clang-tidy Configuration

```yaml
# .clang-tidy
Checks: >
  -*,
  bugprone-*,
  cert-*,
  cppcoreguidelines-*,
  hicpp-*,
  -cppcoreguidelines-pro-bounds-pointer-arithmetic,
  -hicpp-no-array-decay
WarningsAsErrors: 'cert-*,cppcoreguidelines-owning-memory,cppcoreguidelines-init-variables'
HeaderFilterRegex: '^(src|include)/'
```

Disabling a check (such as the pointer-arithmetic check above) is itself a deviation. Record the reason in the project's enforcement plan rather than silently editing the file. `HeaderFilterRegex` keeps third-party headers out of the report, and vendor code can also be pulled in with `-isystem` so that diagnostics from it are suppressed by default.

#### CMake Integration

```cmake
find_program(CLANG_TIDY_EXE NAMES clang-tidy)
if(CLANG_TIDY_EXE)
  set(CMAKE_CXX_CLANG_TIDY "${CLANG_TIDY_EXE}")   # picks up the .clang-tidy file in the source tree
endif()

target_compile_options(controller PRIVATE
  -Wall -Wextra -Wpedantic -Wconversion -Wshadow -Werror)
```

#### Suppression Discipline

- Suppress the narrowest scope possible, on a single line or block, never for whole files.
- Name the specific check in the annotation, for example `// NOLINT(cppcoreguidelines-owning-memory)`.
- Tag every suppression with a deviation identifier so that a script can cross-check annotations against approved records.
- Fail CI if a suppression has no matching deviation record.

**Example deviation record template**



```
Deviation ID:    DEV-0012
Guideline:       Type-safety rule on reinterpret_cast (category: Required)
Location:        hal/motor_map.cpp, function mapMotor
Rationale:       Memory-mapped I/O requires converting an integer address to a register block pointer.
Alternatives:    OS-provided mapping API returns void*, still needs a cast. No conforming alternative.
Risk analysis:   Address validated against the device tree at startup. Alignment static_assert'd.
Mitigation:      Access confined to one translation unit, covered by hardware-in-the-loop tests.
Approved by:     <role>, <date>
Review date:     <next release>
```

### Adopting a Standard in a Robotics Project

#### Choosing

```mermaid
flowchart TD
    A[New or existing robotics codebase] --> B{Safety certification required?<br/>ISO 26262, IEC 61508, ISO 13849}
    B -->|Yes| C{Customer or standard mandates a specific subset?}
    C -->|MISRA C++:2023| D[Adopt MISRA C++:2023 with compliance plan]
    C -->|AUTOSAR C++14| E[Adopt AUTOSAR C++14, plan migration to MISRA 2023]
    C -->|No mandate| D
    B -->|No| F{Exposed to untrusted input?<br/>network, fieldbus, files}
    F -->|Yes| G[Core Guidelines plus CERT C++ rules]
    F -->|No| H[Core Guidelines as baseline]
    D --> I[Add CERT rules and Core Guidelines idioms as supplementary guidance]
    E --> I
    G --> J[Enforce with clang-tidy and sanitizers in CI]
    H --> J
    I --> J
```

A common pragmatic combination: use the **Core Guidelines** as the design baseline for all code, layer **CERT** rules on modules that parse external input, and apply **MISRA C++:2023** (or AUTOSAR C++14 where mandated) to the safety-related control and monitoring modules. Standards can conflict in detail (for example, on exceptions), so define which standard governs each module and document the precedence.

#### Mixed-Criticality Partitioning

Robots contain code of very different criticality. Apply the strictest rule sets only where they pay off:

| Module class | Example | Suggested rule set |
| --- | --- | --- |
| Safety-related, real-time | Joint control loop, safety monitor, motor driver | MISRA C++:2023 or AUTOSAR C++14, no exceptions or dynamic allocation in the loop |
| Externally exposed | Fieldbus and network parsers, remote command interfaces | Core Guidelines plus CERT, plus fuzzing |
| Application logic | Planning, perception, behavior trees | Core Guidelines |
| Third-party and generated code | ROS 2 message types, protobuf output, Eigen | Excluded with justification, wrapped behind compliant interfaces |
| Prototypes and tooling | Simulation scripts, test utilities | Baseline warnings only |

Isolate non-compliant dependencies behind a thin adapter layer so that violations do not spread into the compliant modules, and record the exclusion in the enforcement plan.

#### Adoption Steps for Legacy Code

1. **Baseline** the current violation counts per rule and per module, using the project's chosen tools.
2. **Freeze** the baseline in CI so new violations fail the build while existing ones are tracked.
3. **Prioritize** by risk: fix CERT L1 and memory or undefined-behavior rules first, then design rules.
4. **Refactor incrementally** when touching a file ("leave it cleaner"), rather than in a single risky rewrite.
5. **Automate** the mechanical fixes (clang-tidy `-fix` for modernization checks) and review the results, since automatic fixes can change behavior.
6. **Track** progress with a violation-density metric:

$$\rho = \frac{V}{\text{KLOC}}$$

where $V$ is the number of open findings and KLOC is thousands of lines of code in scope. Track it per module and per severity, so trend information does not hide a concentrated hotspot.

7. **Train** the team on the reasoning behind the rules, not only the rule IDs.

### Relationship to Functional Safety Standards

| Safety standard | Domain | Connection to coding standards |
| --- | --- | --- |
| ISO 26262 (Part 6) | Automotive | Lists the use of language subsets, enforcement of coding guidelines, and low complexity among recommended methods, with strength depending on the ASIL level |
| IEC 61508 (Part 3) | General industrial functional safety | Recommends coding standards and defensive programming techniques by safety integrity level |
| ISO 13849-1 | Safety of machinery control systems | Includes requirements for safety-related embedded software and recommends structured, analyzable coding practices |
| DO-178C | Avionics | Requires a coding standard as part of the plans and reviews |
| IEC 62304 | Medical device software | Expects documented coding practices, scaled by safety class |

Adopting MISRA C++ or AUTOSAR C++14 supplies evidence toward those requirements, but auditors also expect the surrounding process: requirements traceability, verification, tool qualification where tools replace manual work, configuration management, and independent review. The exact expectations depend on the standard, the integrity level, and the assessor [Unverified for a specific project, so consult the certifying body].

### Common Pitfalls

| Pitfall | Consequence | Fix |
| --- | --- | --- |
| Treating a standard as a checklist without understanding the rationale | Cargo-cult compliance, workarounds that defeat the intent | Teach the reasoning, review deviations critically |
| Adopting several standards with conflicting rules and no precedence | Unresolvable findings, ad hoc suppression | Define which standard governs each module |
| Blanket suppressions or file-level `NOLINT` | Hidden violations, audit failure | Narrow, tagged, recorded deviations |
| Disabling noisy checks without a record | Silent loss of coverage | Treat disabling as a deviation in the enforcement plan |
| Relying on one tool's output as proof of compliance | Missed violations, false confidence | Layer tools, review manually, keep tool versions in the record |
| Applying MISRA C++:2008 to modern C++ code | Rules do not cover C++11 and later features, and some modern idioms appear banned | Use AUTOSAR C++14 or MISRA C++:2023 |
| Ignoring third-party and generated code | Thousands of irrelevant findings, or unchecked risk | Isolate, exclude with justification, wrap with adapters |
| Fixing warnings by casting them away | Introduces new undefined behavior | Fix the underlying type or logic |
| Auto-applying `clang-tidy -fix` without review | Behavior changes, broken ABI | Review diffs and run tests |
| Starting with a huge, unfiltered violation list | Team fatigue and abandonment | Baseline, prioritize, and ratchet |
| Assuming compliance implies correctness | Logic errors and timing errors remain | Combine with testing, analysis, and hardware safety |
| Assuming compliance with a coding standard implies functional-safety compliance | Certification gap | Follow the full safety standard's process requirements |
| Using outdated rule numbers or rule text | Traceability errors in audits | Cite the exact document version and verify IDs |
| Enforcing rules only at release time | Late, costly rework | Enforce on every commit in CI |
| No owner for the standard | Drift, inconsistent decisions | Assign a maintainer and a review cadence for rules and deviations |

### Best Practices Checklist

1. Choose the standard by risk profile: certification needs, exposure to untrusted input, and contractual requirements.
2. Use the Core Guidelines as the design baseline, and add CERT rules for code that handles external data.
3. Apply MISRA C++:2023 or AUTOSAR C++14 to safety-related modules where mandated or where the safety case benefits.
4. Write a guideline enforcement plan that maps each guideline to a tool or review step, with tool versions.
5. Fail the build on new violations, and ratchet down the baseline over time.
6. Isolate non-compliant dependencies and generated code behind adapters, and document the exclusions.
7. Record every deviation with rationale, scope, risk analysis, and approval, and tag the code so a script can cross-check.
8. Suppress diagnostics at the narrowest scope, naming the specific check.
9. Combine static analysis with sanitizers, fuzzing, and code review, because no tool covers a whole standard.
10. Refactor toward RAII, value types, `std::array`, `std::span`, `explicit`, and `noexcept`, so that whole categories of findings disappear.
11. Keep the compliance summary, tool configurations, and deviation records under version control alongside the code.
12. Review the rule set and deviations at each release and when upgrading compilers, standards, or tools.
13. Train the team on why the rules exist and on how to write deviations properly.
14. Treat coding-standard compliance as one part of a broader safety and quality process, backed by hardware protections and system-level safety analysis.

### Conclusion

The four standards address different needs and work best in combination. The C++ Core Guidelines teach modern, resource-safe C++ and are the natural baseline for any robotics codebase. MISRA C++ (especially the 2023 edition, which absorbed AUTOSAR C++14's C++11/14 coverage) offers an auditable, deviation-managed subset suited to safety cases. AUTOSAR C++14 remains relevant where automotive contracts and toolchains still reference it. CERT C++ focuses on preventing exploitable defects and provides useful risk-ranked triage. Success depends less on which document is chosen than on disciplined practice: layered tooling in CI, narrowly scoped and documented deviations, isolation of third-party code, incremental adoption on legacy code, and recognition that a coding standard is one control among many in a system that must remain safe when software fails.

**Related Topics**

- MISRA Compliance:2020 and deviation management
- Guidelines Support Library (GSL) and `std::span`-based interfaces
- clang-tidy configuration and custom checks
- Commercial static analyzers and tool qualification
- ISO 26262 Part 6 software development requirements
- IEC 61508 Part 3 and software safety integrity levels
- Fuzzing and sanitizers as complements to rule-based checking
- Memory safety strategies and language subsets for real-time C++
- Real-time constraints: dynamic allocation, exceptions, and recursion policies
- Wrapping third-party dependencies (ROS 2, Eigen) for compliant code
- JSF AV C++ and High Integrity C++ (legacy standards)
- Traceability from guidelines to tests and verification evidence