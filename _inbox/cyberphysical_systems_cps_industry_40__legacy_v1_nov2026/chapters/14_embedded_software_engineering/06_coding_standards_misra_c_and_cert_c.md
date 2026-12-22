## Coding Standards: MISRA C and CERT C


A **coding standard** is a documented set of constraints on how a programming language may be used, so that the resulting software is safer, more predictable, and easier to verify. C is the dominant language for firmware, drivers, bootloaders, and real-time control in Cyber-Physical Systems (CPS) and Industry 4.0 devices. It is also a language in which small mistakes (an out-of-range index, an uninitialized variable, a signed overflow) can trigger **undefined behavior**, meaning the language standard places no requirements on what the program does. **MISRA C** and the **SEI CERT C Coding Standard** are the two most widely used C guideline sets in embedded work. MISRA C originated in automotive safety and reliability practice. CERT C originated in security research at the Software Engineering Institute. They overlap substantially but differ in purpose, structure, and compliance model.

> Note: MISRA guideline wording is copyrighted by the MISRA Consortium, so the descriptions below are paraphrased summaries of each guideline's intent. Consult the licensed MISRA documents for the normative text. Guideline numbers, categories, and counts differ between editions, so verify them against the edition your project has adopted. CERT C content is maintained as a living online standard, so check the current rule set as well.

**Key Points**

- C contains undefined, unspecified, and implementation-defined behavior; both standards exist mainly to keep programs out of these areas or to make their use deliberate and documented.
- **MISRA C** defines a restricted, reviewable subset of C with *Directives* and *Rules*, categorized as Mandatory, Required, and Advisory, and a formal **deviation** process. Its emphasis is safety, reliability, and analyzability.
- **CERT C** defines *Rules* and *Recommendations* with a quantitative risk assessment (severity, likelihood, remediation cost) for prioritization. Its emphasis is preventing vulnerabilities, especially those arising from undefined behavior.
- The standards are complementary: MISRA C is often the baseline in safety-related and regulated projects, and CERT C rules are added or mapped where security exposure (network input, parsers, update paths) demands it.
- Compliance requires a process: tool configuration, a deviation register, reviews for rules that tools cannot decide, and continuous-integration gates. Passing a tool run alone is not compliance.
- Coding standards reduce a class of defects but do not replace requirements analysis, architecture, testing, or a safety or security case.

---

### 1. Why Coding Standards Matter in CPS

#### 1.1 Language Behavior Categories (Refresher)

| Category | Meaning | Example in C |
| --- | --- | --- |
| **Undefined behavior (UB)** | The C standard imposes no requirements; compilers may assume it never happens and optimize accordingly | Signed integer overflow, out-of-bounds array access, reading an uninitialized automatic variable, dereferencing a null pointer |
| **Unspecified behavior** | Several outcomes are permitted and the implementation need not document which | Order of evaluation of function arguments |
| **Implementation-defined behavior** | The implementation must choose and document the outcome | Size of `int`, right shift of a negative signed value, whether plain `char` is signed |
| **Locale/environment-specific behavior** | Depends on the execution environment | Character set, locale functions |

UB is especially dangerous because the effect may depend on optimization level, compiler version, or target. A defect can be invisible in a debug build and appear only in a release build, or after a toolchain upgrade.

#### 1.2 CPS-Specific Consequences

| Concern | Why it matters |
| --- | --- |
| Physical harm and equipment damage | A corrupted actuator command or wrapped timer can move machinery unexpectedly |
| Long deployment lifetimes | Code outlives toolchains; reliance on compiler-specific UB behavior breaks on upgrade |
| Attack surface | Fieldbus frames, configuration files, and update packages are attacker-controlled inputs to C parsers |
| Certification and audit | Functional-safety and security standards expect a defined coding guideline and evidence of enforcement |
| Team scale and supply chain | Multiple suppliers contribute code; a shared standard makes review and integration tractable |

#### 1.3 How Standards Appear in Regulatory and Process Frameworks (Verify Current Editions)

| Framework | Relationship to coding standards |
| --- | --- |
| ISO 26262-6 (road vehicles) | Lists topics that modelling and coding guidelines should cover, such as low complexity, language subsets, strong typing, defensive implementation, style guides, and naming conventions |
| IEC 61508-3 (generic functional safety) | Lists use of a coding standard and a suitable language or subset among recommended software techniques |
| DO-178C (airborne software) | Expects software code standards to be defined in the planning process and enforced |
| IEC 62304 (medical device software), EN 50128 (rail) | Expect controlled, verifiable development practices; coding rules are a common means |
| IEC 62443-4-1 (industrial security development lifecycle) | Expects secure implementation practices and verification; secure coding standards such as CERT C support this |

Adopting MISRA C or CERT C does not by itself make a product compliant with any of these frameworks; it supplies one piece of evidence within a broader process.

---

### 2. Landscape of C Guidelines

| Standard/Resource | Focus | Notes |
| --- | --- | --- |
| **MISRA C** | Safety, reliability, portability, analyzability | Subset with categorized guidelines and formal deviation procedure |
| **SEI CERT C** | Security and robustness | Rules and recommendations with risk prioritization; mapped to Common Weakness Enumeration (CWE) entries |
| ISO/IEC TS 17961 | Secure coding rules written to be analyzable by static tools | Specification for C secure coding rules; MISRA publishes coverage mappings to it |
| CWE (Common Weakness Enumeration) | Catalog of weakness types | Not a coding standard; used for classification and reporting |
| JPL Institutional Coding Standard; "Power of Ten" rules | Mission-critical flight software | Influential style of small, strict rule sets |
| Barr Group Embedded C Coding Standard | Embedded maintainability and bug reduction | Commercially published, includes style rules |
| MISRA C++:2023, AUTOSAR C++14 | C++ counterparts | Relevant when the project uses C++ |

---

### 3. MISRA C

#### 3.1 Edition History and Current Status

The following points are drawn from public publications by MISRA and tool vendors. Counts and details differ slightly between secondary sources, so check the official document for exact numbers.

- MISRA's own product page describes MISRA C:2025 as updated in March 2025 and as superseding earlier versions published in 2023, 2019, 2012, 2004, and 1998. [misra](https://misra.org.uk/?p=28616)
- The release was announced at Embedded World in Nuremberg in March 2025. It is an incremental update to MISRA C:2023, which had 221 guidelines, and it covers C90, C99, and C11/C18 with a total of roughly 225 active guidelines; it also follows a rolling-release model rather than separate amendment documents. One vendor summary reports a total of 224 guidelines, which illustrates the variation in published counts. [perforce](https://www.perforce.com/blog/sca/misra-c-2025)
- MISRA C:2023 was the larger change: it consolidated earlier versions into one edition and added support for multithreading and atomic types. [ldra](https://ldra.com/ldra-blog/misra-c-2025-the-whys-and-wherefores-of-whats-new/)
- MISRA C:2025 introduces *deleted* and *disapplied* guideline states for the first time; deleted rule numbers are not reused, and the single-exit-point rule (Rule 15.5) is among those disapplied by default. [perforce](https://www.perforce.com/blog/sca/misra-c-2025)
- The pointer-conversion rules (11.3, 11.4, 11.6) were extended to account for the `intptr_t` family of integer types, and a union-related guideline (Rule 19.3) separates consistent use of one member from unsafe switching of the active member. One vendor summary also reports that Rule 11.4 moved from Advisory to Required, and a new rule against tentative definitions in header files (Rule 8.18) is commonly cited as one of the additions. [Unverified in detail; confirm in the licensed document.] [perforce](https://www.perforce.com/blog/sca/misra-c-2025)

A project must state which edition (and which C language version) it claims compliance against, because guideline numbering, categories, and content change between editions.

#### 3.2 Structure: Directives and Rules

| Element | Meaning | Analysis |
| --- | --- | --- |
| **Directive** (`Dir x.y`) | Guideline whose compliance cannot be fully defined by the source code alone; depends on requirements, design, or process | Needs reviews, tests, or process evidence; tools can only assist |
| **Rule** (`Rule x.y`) | Guideline whose compliance can be determined from the source code alone | Some rules are **decidable** (a tool can always answer), others **undecidable** (tools approximate, which gives false positives or false negatives) |

Rules are further classified by **scope**: whether checking needs one translation unit or the whole program (system-level analysis).

#### 3.3 Categories and Deviation Rules

| Category | Meaning | Deviation |
| --- | --- | --- |
| **Mandatory** | Must always be complied with | Not permitted |
| **Required** | Must be complied with unless formally deviated | Formal, documented deviation needed |
| **Advisory** | Good practice | May be disapplied by project policy, with the decision recorded |
| **Disapplied / Deleted** (added in 2025) | Disapplied guidelines are off by default but can be reintroduced; deleted numbers are retired | Project policy records which are active |

A project may **re-categorize** guidelines toward stricter categories (for example, Required to Mandatory) under a documented recategorization plan, but not toward weaker ones.

#### 3.4 MISRA Compliance Process

MISRA publishes a separate compliance document (MISRA Compliance:2020) that defines what "compliant" means. Its main elements:

| Element | Purpose |
| --- | --- |
| **Guideline Enforcement Plan (GEP)** | Says how each guideline is checked (tool, review, test) |
| **Guideline Recategorization Plan (GRP)** | Records any stricter categories the project applies |
| **Deviation records and permits** | Document justified departures, with scope and risk assessment; permits pre-approve recurring situations |
| **Guideline Compliance Summary (GCS)** | Per-guideline status report (compliant, deviated, disapplied, not applicable) |
| **Adopted code** | Legacy or third-party code brought under a documented, possibly different, compliance statement |
| **Tool and compiler evidence** | Records which analyzers, versions, and configurations were used |

**Example** (deviation record template):

```text
Deviation ID:     DEV-007
Guideline(s):     MISRA C Rule 11.4 / 11.6 (conversion between integer and pointer)
Category:         Required / Advisory (per edition in use)
Scope:            reg_read32(), reg_write32() in hw_regs.h only
Justification:    Memory-mapped peripheral registers reside at fixed addresses defined
                  by the SoC reference manual; no conforming alternative exists.
Risk assessment:  Address constants are defined in a single generated header and verified
                  against the vendor register description; access is volatile-qualified
                  and confined to the two functions above.
Mitigations:      Unit tests on host with a simulated register file; code review; 
                  linker-map check of peripheral address ranges.
Approved by:      <role>, <date>
Review trigger:   Change of SoC, toolchain major version, or edition of the coding standard
```

#### 3.5 Essential Type Model

MISRA C classifies arithmetic expressions by **essential type category** to reduce the risk of implicit conversion surprises. The categories are essentially Boolean, character, signed, unsigned, enumerated, and floating. The Rule 10.x series restricts which operations and assignments may mix categories or narrow values. For example, using a bitwise AND result directly as a condition, or assigning a wider unsigned value to a narrower object without an explicit, justified conversion, is flagged.

#### 3.6 Guideline Themes With Paraphrased Intent

The table lists representative guidelines. The numbers follow MISRA C:2012-lineage numbering; confirm category and wording in the edition in use.

| Theme | Representative guidelines (paraphrased intent) |
| --- | --- |
| Run-time failure minimization | Dir 4.1: run-time failures should be minimized (range checks, defensive code); Dir 4.14: values received from external sources must be validated; Dir 4.7: test error information returned by functions |
| Types | Dir 4.6: use sized typedefs (`uint16_t`) rather than basic numeric types; Rules 10.x: essential type discipline |
| Initialization | Rule 9.1: do not read an automatic object before it has been set (Mandatory) |
| Control flow | Rule 14.4: controlling expressions must be essentially Boolean; Rule 15.6: loop and selection bodies are compound statements (braces); Rule 15.7: `if ... else if` chains end with `else`; Rules 16.3 and 16.4: every switch clause ends with `break`, and every switch has a `default` |
| Side effects and order | Rule 13.2: results must not depend on evaluation order; Rule 13.5: no persistent side effects in the right operand of `&&` or ` |
| Functions | Rule 17.2: no recursion; Rule 17.7: use or explicitly discard return values; Rule 17.4: every exit path of a non-void function returns a value (Mandatory) |
| Pointers and casts | Rules 11.3, 11.4, 11.5, 11.6, 11.8: restrict conversions between pointer types and between pointers and integers; never cast away `const` or `volatile` (Rule 11.8) |
| Arrays and pointer arithmetic | Rule 18.1: pointer arithmetic must stay within the same array object; Rule 18.6: do not let the address of an automatic object escape its lifetime |
| Preprocessor | Dir 4.9: prefer functions over function-like macros; Rule 20.7: parenthesize macro parameters in expansions |
| Standard library | Dir 4.12 and Rule 21.3: no dynamic memory allocation; Rule 21.6: no standard I/O functions; Rule 21.8: no `abort`, `exit`, `getenv`, `system`; Rules 21.17, 21.18: string functions must not access beyond object bounds (Mandatory) |
| Dead code | Rules 2.1 and 2.2: no unreachable code and no dead code |
| Unions and bit-fields | Union guidelines (Section 19); Rules 6.1 and 6.2 restrict bit-field types |
| Language extensions | Rule 1.2: avoid compiler extensions; where unavoidable (interrupt attributes, section placement), isolate and document |
| Concurrency (2023 onward) | Directives on data races, deadlocks, and dynamic thread creation; additional rules for thread and atomic library use |

Why several of these exist:

- **No dynamic memory** removes fragmentation, non-deterministic allocation time, and leak or use-after-free classes of defect, which matters for long-running real-time controllers.
- **No recursion** makes worst-case stack usage statically computable.
- **Essentially Boolean conditions** avoid accidental integer or pointer truthiness and assignment-versus-comparison slips.
- **Default and break discipline** prevents silent fall-through and unhandled enum values after later code changes.

#### 3.7 Example: Non-Compliant and Compliant Styles

**Example**

```c
/* ---------- Style that MISRA C guidelines flag (annotations are illustrative) ---------- */
int scale_reading(int raw, int *out)        /* Dir 4.6: basic types instead of sized types */
{
    int i;                                  /* read before set on some paths: Rule 9.1     */

    if (out)                                /* pointer used as condition: Rule 14.4        */
        *out = raw * 100 / 4095;            /* no range validation: Dir 4.1 / 4.14;        */
                                            /* missing braces: Rule 15.6                   */
    switch (raw & 3) {                      /* no default clause: Rule 16.4                */
    case 0: i = 1;                          /* falls through: Rule 16.3                    */
    case 1: i = 2; break;
    }
    return i;
}
```

```c
/* ---------- Style aligned with MISRA C intent ---------- */
#include <stddef.h>
#include <stdint.h>

#define ADC_FULL_SCALE_U32   (4095U)
#define PERCENT_FULL_U32     (100U)

typedef enum {
    SCALE_OK        = 0,
    SCALE_ERR_NULL  = 1,
    SCALE_ERR_RANGE = 2
} scale_status_t;

scale_status_t scale_reading(uint16_t raw, uint8_t *out_percent)
{
    scale_status_t status = SCALE_OK;           /* initialized at declaration */

    if (out_percent == NULL) {                  /* essentially Boolean condition */
        status = SCALE_ERR_NULL;
    } else if ((uint32_t)raw > ADC_FULL_SCALE_U32) {   /* validate external input */
        status = SCALE_ERR_RANGE;
    } else {
        uint32_t tmp = ((uint32_t)raw * PERCENT_FULL_U32) / ADC_FULL_SCALE_U32;
        *out_percent = (uint8_t)tmp;            /* tmp <= 100 by construction */
    }
    return status;                              /* single exit is a style choice, not required */
}
```

Macro versus inline function and a fully handled `switch`:

```c
/* Non-compliant: unparenthesized parameters, double evaluation of the argument */
#define SQUARE(x)  x * x

/* Preferred */
static inline uint32_t square_u32(uint32_t x)
{
    return x * x;       /* caller is responsible for range; document or saturate as required */
}

typedef enum { MODE_IDLE, MODE_RUN, MODE_FAULT } mode_t_;

state_t next_state(mode_t_ mode)
{
    state_t next;
    switch (mode) {
    case MODE_IDLE:
        next = STATE_WAIT;
        break;
    case MODE_RUN:
        next = STATE_ACTIVE;
        break;
    default:                     /* defensive: also covers corrupted values of the enum object */
        next = STATE_SAFE;
        break;
    }
    return next;
}
```

#### 3.8 Hardware Register Access and Deviations

Memory-mapped I/O requires converting an integer address to a pointer, which the pointer-conversion guidelines restrict. The recommended pattern is to **confine** the conversion to a tiny, reviewed, documented module (typically the lowest layer of a hardware abstraction layer) and cover it with one deviation record.

```c
/* hw_regs.h -- the only place where integer-to-pointer conversion for MMIO occurs */
#include <stdint.h>

/* DEV-007: see deviation register. */
static inline uint32_t reg_read32(uintptr_t addr)
{
    return *(volatile uint32_t *)addr;          /* DEV-007 */
}

static inline void reg_write32(uintptr_t addr, uint32_t value)
{
    *(volatile uint32_t *)addr = value;         /* DEV-007 */
}

/* Bit manipulation with explicit unsigned constants */
#define UART_CR1_UE_MASK   (1UL << 13)
static inline void uart_enable(uintptr_t base)
{
    uint32_t cr1 = reg_read32(base + 0x0CU);
    reg_write32(base + 0x0CU, cr1 | (uint32_t)UART_CR1_UE_MASK);
}
```

Other recurring embedded deviations: compiler extensions for interrupt handlers, `__attribute__((section(...)))` placement, inline assembly for barriers, and vendor headers that define registers with bit-fields or unions. Centralize these in one "compiler and platform abstraction" header and record each in the deviation register.

---

### 4. CERT C

#### 4.1 Overview

The **SEI CERT C Coding Standard** (published by Carnegie Mellon University's Software Engineering Institute) collects **rules** and **recommendations**:

| Element | Meaning |
| --- | --- |
| **Rule** | Normative requirement; violating it is a defect with potential for vulnerability. Identifiers use a three-letter category, a number of 30 or above, and the suffix `-C` (for example `INT30-C`) |
| **Recommendation** | Non-normative advice to improve safety, reliability, or security; identifiers use numbers below 30 (for example `INT00-C`) |

The standard has a printed 2016 edition and a continuously updated online wiki, so consult the wiki for the current rule set and any coverage of newer C language versions.

#### 4.2 Categories (Identifier Prefixes)

| Prefix | Topic |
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
| POS | POSIX (platform-specific) |
| WIN | Windows (platform-specific) |

On bare-metal or RTOS targets, the POSIX, Windows, and signal rules are usually not applicable, although the signal rules' idea (only use async-safe operations in asynchronous handlers) maps well to interrupt service routine discipline.

#### 4.3 Risk Assessment and Priority

Each rule carries three ratings:

| Factor | Scale |
| --- | --- |
| **Severity** $S$ | 1 (low), 2 (medium), 3 (high): consequence if the rule is violated |
| **Likelihood** $L$ | 1 (unlikely), 2 (probable), 3 (likely): chance that a violation leads to an exploitable or harmful defect |
| **Remediation cost** $R$ | 1 (high cost), 2 (medium), 3 (low cost): effort needed to comply |

$$P = S \times L \times R, \qquad 1 \le P \le 27$$

| Priority range | Level | Interpretation |
| --- | --- | --- |
| 12, 18, 27 | **L1** | High priority: likely and serious, and cheap to fix |
| 6, 8, 9 | **L2** | Medium priority |
| 1, 2, 3, 4 | **L3** | Low priority |

**Example** (hypothetical ratings): severity 3, likelihood 2, remediation cost 2 gives $P = 3 \cdot 2 \cdot 2 = 12$, which is Level 1. The value of the scheme is triage: fix cheap, likely, severe issues first, then the rest.

#### 4.4 Representative Rules (Paraphrased)

| ID | Intent |
| --- | --- |
| INT30-C | Do not let unsigned arithmetic wrap unintentionally (for example in size or index computations) |
| INT31-C | Do not let integer conversions lose or reinterpret data |
| INT32-C | Do not let signed integer operations overflow (undefined behavior) |
| INT33-C | Prevent division or remainder by zero |
| INT34-C | Keep shift counts within the valid range for the operand width |
| ARR30-C | Do not form or use out-of-bounds pointers or array subscripts |
| ARR38-C | Guarantee that library functions do not form invalid pointers (size arguments to `memcpy`, `memset`, and similar) |
| STR31-C, STR32-C | Provide enough space for characters plus terminator; never pass non-terminated data to string functions |
| MEM30-C | Do not access freed memory |
| MEM31-C, MEM34-C | Release dynamic memory exactly once, and only release what was dynamically allocated |
| EXP33-C | Do not read uninitialized memory |
| EXP34-C | Do not dereference null pointers |
| EXP32-C | Do not access a `volatile` object through a non-volatile reference |
| EXP36-C, EXP39-C | Avoid casts to more strictly aligned pointer types and access through incompatible types (aliasing) |
| EXP30-C | Do not depend on the order of evaluation of side effects |
| DCL30-C | Do not let pointers outlive the storage duration of the objects they point to |
| FIO30-C | Exclude user-controlled data from format strings |
| ERR33-C | Detect and handle errors from standard library functions |
| CON-series | Prevent data races and deadlocks in threaded code |
| MSC30-C, MSC32-C | Do not use `rand()` for security purposes and seed generators properly |
| MSC41-C | Never hard-code sensitive information such as keys or passwords |
| ENV33-C | Do not call `system()` |
| FLP30-C | Do not use floating-point variables as loop counters |

#### 4.5 Worked Example: Fieldbus Frame Parser

Network and fieldbus frames are attacker-controlled input in an industrial setting. The frame layout below is illustrative: start byte, 16-bit big-endian payload length, payload, 16-bit CRC.

**Example** (vulnerable version):

```c
/* Vulnerable (illustrative) */
int parse_bad(const uint8_t *buf, size_t n, uint8_t *dst)
{
    uint16_t len = (uint16_t)((buf[1] << 8) | buf[2]);   /* buf may be NULL or shorter than 3 bytes      */
                                                         /* (EXP34-C, ARR30-C)                           */
    memcpy(dst, &buf[3], len);                           /* len is attacker-controlled; dst capacity     */
                                                         /* unknown (ARR38-C)                            */
    uint16_t crc = (uint16_t)((buf[3 + len] << 8) | buf[4 + len]);   /* index beyond n (ARR30-C)         */
    return (crc16(&buf[3], len) == crc) ? (int)len : -1;
}
```

Hardened version:

```c
#include <stdint.h>
#include <stddef.h>
#include <string.h>

#define FRAME_SOF          (0xA5U)
#define FRAME_HDR_LEN      (3U)
#define FRAME_CRC_LEN      (2U)
#define FRAME_MAX_PAYLOAD  (256U)

typedef enum {
    PARSE_OK = 0, PARSE_ERR_ARG, PARSE_ERR_SHORT,
    PARSE_ERR_SOF, PARSE_ERR_LEN, PARSE_ERR_CRC
} parse_status_t;

parse_status_t parse_frame(const uint8_t *buf, size_t n,
                           uint8_t *dst, size_t dst_cap, size_t *out_len)
{
    if ((buf == NULL) || (dst == NULL) || (out_len == NULL)) { return PARSE_ERR_ARG; }
    if (n < (FRAME_HDR_LEN + FRAME_CRC_LEN))                 { return PARSE_ERR_SHORT; }
    if (buf[0] != FRAME_SOF)                                 { return PARSE_ERR_SOF; }

    size_t len = ((size_t)buf[1] << 8) | (size_t)buf[2];
    if ((len > FRAME_MAX_PAYLOAD) || (len > dst_cap))        { return PARSE_ERR_LEN; }

    /* n >= HDR + CRC was established above, so this subtraction cannot wrap (INT30-C). */
    if (len != (n - FRAME_HDR_LEN - FRAME_CRC_LEN))          { return PARSE_ERR_LEN; }

    size_t crc_off = FRAME_HDR_LEN + len;                    /* <= n - 2, cannot overflow */
    uint16_t rx_crc = (uint16_t)(((uint16_t)buf[crc_off] << 8) | (uint16_t)buf[crc_off + 1U]);
    if (crc16(&buf[FRAME_HDR_LEN], len) != rx_crc)           { return PARSE_ERR_CRC; }

    (void)memcpy(dst, &buf[FRAME_HDR_LEN], len);
    *out_len = len;
    return PARSE_OK;
}
```

**Key Points**

- Every length that comes from the wire is validated against both a protocol maximum and the destination capacity before use.
- Arithmetic on sizes is ordered so that a previously established invariant makes wrap-around impossible.
- A CRC detects corruption only; it does not authenticate the sender. Security-relevant protocols also need message authentication (for example a MAC or signature), independent of the coding standard.

#### 4.6 Integer Safety Helpers

```c
#include <stdbool.h>
#include <stdint.h>

static inline bool add_u32_checked(uint32_t a, uint32_t b, uint32_t *out)
{
    bool ok = (a <= (UINT32_MAX - b));
    if (ok) { *out = a + b; }
    return ok;
}

static inline bool add_i32_checked(int32_t a, int32_t b, int32_t *out)
{
    bool overflow = ((b > 0) && (a > (INT32_MAX - b))) ||
                    ((b < 0) && (a < (INT32_MIN - b)));
    if (!overflow) { *out = a + b; }       /* check first: signed overflow is undefined behavior */
    return !overflow;
}

static inline bool mul_size_checked(size_t count, size_t elem, size_t *out)
{
    bool ok = ((count == 0U) || (elem <= (SIZE_MAX / count)));
    if (ok) { *out = count * elem; }
    return ok;
}

static inline bool shl_u32_checked(uint32_t v, uint32_t n, uint32_t *out)
{
    bool ok = (n < 32U);                    /* shift count must be below the operand width */
    if (ok) { *out = v << n; }
    return ok;
}
```

The checks happen **before** the operation, because after a signed overflow the compiler is allowed to have removed the check.

#### 4.7 Intentional Wrap-Around: Tick Counters

Unsigned wrap-around is well defined in C and is commonly intended for free-running timers. The key is to make the intent explicit and use a comparison that remains correct across the wrap.

```c
/* True if 'now' has reached or passed 'deadline', valid while the two are less than
 * 2^31 ticks apart. Unsigned subtraction wraps by design here and is documented as such. */
static inline bool time_reached(uint32_t now, uint32_t deadline)
{
    return ((uint32_t)(now - deadline) < 0x80000000UL);
}
```

A naive `now >= deadline` comparison fails when the counter wraps, producing timeouts that never fire or fire early.

#### 4.8 Alignment, Aliasing, and Volatile

Network and fieldbus code often reinterprets byte buffers as wider integers. Casting a `uint8_t *` to `uint32_t *` can violate alignment (faulting or slow on some cores) and strict aliasing rules.

```c
/* Non-compliant: alignment and aliasing problems (EXP36-C, EXP39-C; MISRA Rule 11.3) */
uint32_t v_bad = *(const uint32_t *)p;

/* Compliant and endianness-explicit */
static inline uint32_t load_be32(const uint8_t *p)
{
    return ((uint32_t)p[0] << 24) | ((uint32_t)p[1] << 16) |
           ((uint32_t)p[2] << 8)  |  (uint32_t)p[3];
}
```

Dropping `volatile` through a cast lets the compiler cache or eliminate hardware reads:

```c
volatile uint32_t *const status = (volatile uint32_t *)STATUS_ADDR;   /* DEV-007 */
uint32_t v_bad2 = *(uint32_t *)status;      /* Non-compliant: removes volatile (EXP32-C; MISRA Rule 11.8) */
uint32_t v_ok   = *status;                  /* Compliant */
```

---

### 5. Comparing and Combining MISRA C and CERT C

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 400" width="100%" role="img" aria-labelledby="t4">
<title id="t4">MISRA C and CERT C Overlap (svg_diagram)</title>
<rect x="0" y="0" width="760" height="400" fill="#ffffff" />
<text x="380" y="28" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">MISRA C and CERT C Overlap (svg_diagram)</text>
<circle cx="300" cy="200" r="150" fill="#3b82f6" fill-opacity="0.30" stroke="#1e40af" stroke-width="2" />
<circle cx="460" cy="200" r="150" fill="#f59e0b" fill-opacity="0.30" stroke="#92400e" stroke-width="2" />
<text x="220" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">MISRA C</text>
<text x="225" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Restricted language subset</text>
<text x="225" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Mandatory / Required /</text>
<text x="225" y="186" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Advisory categories</text>
<text x="225" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Formal deviation process</text>
<text x="225" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Essential type model</text>
<text x="225" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">No dynamic memory, no recursion</text>
<text x="540" y="110" text-anchor="middle" font-family="Arial, sans-serif" font-size="15" font-weight="bold" fill="#111111">CERT C</text>
<text x="535" y="150" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Security and exploit focus</text>
<text x="535" y="170" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Rules and recommendations</text>
<text x="535" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Risk priority levels L1-L3</text>
<text x="535" y="210" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Library and I/O depth</text>
<text x="535" y="230" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Guidance when using heap</text>
<text x="535" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">CWE-oriented reporting</text>
<text x="380" y="138" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Shared ground</text>
<text x="380" y="160" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Undefined behavior</text>
<text x="380" y="178" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Bounds and pointers</text>
<text x="380" y="196" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Integer conversions</text>
<text x="380" y="214" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Initialization</text>
<text x="380" y="232" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">const and volatile</text>
<text x="380" y="250" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Error checking</text>
<text x="380" y="386" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Illustrative overlap only; it is not an exact rule-to-rule mapping.</text>
</svg>

| Aspect | MISRA C | CERT C |
| --- | --- | --- |
| Origin and purpose | Automotive-born safety and reliability guidance | Security and robustness guidance from SEI/CERT |
| Philosophy | Restrict the language to an analyzable subset | Identify code patterns that cause vulnerabilities, including UB-based ones |
| Units | Directives and Rules | Rules and Recommendations |
| Prioritization | Category (Mandatory, Required, Advisory) | Severity, likelihood, and remediation cost producing Level 1 to 3 |
| Deviation model | Formal, documented; Mandatory not deviable | Risk-based judgment; exceptions documented per rule |
| Dynamic memory | Restricted (effectively banned in typical configurations) | Permitted, with extensive rules for correct use |
| Recursion | Prohibited | Not prohibited |
| Standard library | Many functions restricted | Rules on correct and safe use rather than bans |
| Licensing | Purchased document, copyrighted rule text | Freely accessible wiki |
| Tool support | Broad commercial support; some open-source tools require user-supplied rule text | Commercial tools plus open-source checks (for example `cert-*` checks in clang-tidy) |

#### 5.1 Practical Combination Strategy

1. **Choose a baseline by product risk.** Safety-related or regulated products commonly adopt MISRA C as the baseline and treat CERT C as an additional security lens.
2. **Use published mappings.** MISRA publishes addenda showing how MISRA guidelines correspond to other standards such as CERT C and ISO/IEC TS 17961. Use them to find CERT rules that the MISRA baseline does not cover.
3. **Add security-specific rules for exposed code.** Network stacks, protocol parsers, update agents, and cryptographic glue deserve the full CERT rule set plus fuzzing, even if the rest of the code only follows the baseline.
4. **Resolve conflicts explicitly.** For example, if MISRA prohibits dynamic allocation, CERT's MEM rules simply do not apply; where rules conflict in style, record the project's choice in the coding standard document.
5. **Keep one deviation register** covering both standards, so each exception has one owner and one review cycle.

---

### 6. Compliance Process and Tooling

#### 6.1 Tool Categories

| Category | Examples (non-exhaustive) | Notes |
| --- | --- | --- |
| Commercial static analyzers with MISRA/CERT checkers | Perforce QAC and Klocwork, Parasoft C/C++test, LDRA, Polyspace, Coverity, CodeSonar, Axivion, PC-lint Plus, IAR C-STAT | Vendors publish coverage per guideline; verify claims and tool versions against the edition you adopt |
| Open-source analyzers | clang-tidy (`cert-*`, `bugprone-*`), Clang Static Analyzer (`clang-analyzer-*`), Cppcheck (MISRA add-on needing user-supplied rule text), GCC `-fanalyzer` | Good for CERT-style defect detection; MISRA coverage varies |
| Compiler diagnostics | GCC, Clang, IAR, Arm Compiler warnings | First and cheapest line of defense |
| Dynamic tools on host builds | AddressSanitizer, UndefinedBehaviorSanitizer, Valgrind, fuzzers (libFuzzer, AFL-family) | Catch UB the static tools miss, especially in parsers |
| Formal and abstract-interpretation tools | Polyspace, Frama-C, and similar | Prove absence of certain run-time errors under stated assumptions |

For safety-related development, tools that verify rules may themselves need qualification or confidence arguments (for example under ISO 26262-8 or IEC 61508 tool-classification schemes).

#### 6.2 Recommended Compiler Flags (GCC/Clang Family, Host and Target Builds)

```text
-std=c11 -pedantic -Wall -Wextra -Wconversion -Wsign-conversion -Wshadow
-Wcast-align -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wundef
-Wdouble-promotion -Wformat=2 -Wnull-dereference -Wswitch-enum -Werror
-fno-common
```

`-fno-common` makes duplicate tentative definitions across translation units fail at link time, which is relevant to the MISRA guideline against tentative definitions in headers. Flags are compiler- and version-dependent, so adapt them to the toolchain in use. Avoid options that change language semantics in ways the code silently depends on (for example `-fwrapv` to "make" signed overflow defined) unless the project explicitly documents that dependency, since it undermines portability and the analysis assumptions of the standards.

#### 6.3 Enforcement Pipeline

```mermaid
flowchart LR
    A["Developer commit"] --> B["Pre-commit: format and compiler warnings"]
    B --> C["CI build with warnings as errors"]
    C --> D["Static analysis: MISRA and CERT rule sets"]
    D --> E{"New violations vs baseline?"}
    E -->|yes| F["Fix, or raise deviation request"]
    F --> D
    E -->|no| G["Unit tests and sanitizers on host"]
    G --> H["Fuzz parsers and protocol handlers"]
    H --> I["Compliance report and deviation register"]
    I --> J["Release gate: no open Mandatory or Required findings without approved deviation"]
```

Practical guidance:

- **Differential analysis:** block merges on *new* findings while a legacy backlog is burned down, so the codebase converges on compliance instead of stalling.
- **Undecidable rules and directives:** assign them to code review checklists or tests in the Guideline Enforcement Plan, because a clean tool report does not prove them.
- **Reports:** emit machine-readable output (for example SARIF) and archive it with the release for audit.

#### 6.4 Deviation Management Workflow

```mermaid
stateDiagram-v2
    [*] --> Detected
    Detected --> Fixed: code change
    Detected --> Proposed: deviation requested
    Proposed --> Approved: review by code owner and safety or security lead
    Proposed --> Rejected: justification insufficient
    Rejected --> Fixed
    Approved --> Recorded: entered in deviation register
    Recorded --> Reviewed: periodic review and on change
    Reviewed --> Recorded: still valid
    Reviewed --> Fixed: no longer justified
    Fixed --> [*]
```

Inline suppression should reference the deviation ID so each suppression is traceable. The syntax is tool-specific (comments or pragmas), so define one project convention:

```c
/* <tool-specific suppression marker> Rule 11.4 -- DEV-007 */
```

#### 6.5 Special Code Sources

| Source | Approach |
| --- | --- |
| Vendor HAL and SDK code | Often not compliant; treat as *adopted code* with a documented status, compile it as a separate library with its own analysis profile, and wrap it behind a compliant interface layer |
| Third-party libraries (RTOS, crypto, TCP/IP stacks) | Record the library's own compliance claims, deviations, and test evidence; avoid patching silently |
| Auto-generated code (model-based tools) | Configure the generator for the target standard and apply the automatically-generated-code policy; MISRA has separated its guidance for generated code into its own document [verify in the current edition] |
| Legacy code | Baseline violations, prioritize Mandatory and security-exposed modules, refactor incrementally when touching files |
| Test code | Usually a relaxed profile, stated in the plan |

#### 6.6 Metrics

$$D = \frac{V}{LOC / 1000}$$

where $D$ is violation density (violations per thousand lines of code) and $V$ is the number of open findings. **Example:** 360 open findings in a 120,000-line module gives $D = 360 / 120 = 3.0$ per KLOC. Track the trend and the breakdown by category (Mandatory and Required should reach zero unless deviated), the number and age of deviations, and the ratio of deviation records per enforced guideline. Low density is a useful signal, but it does not measure the absence of defects.

---

### 7. Designing Code to Comply

Patterns that make compliance natural rather than burdensome:

| Pattern | Benefit |
| --- | --- |
| Sized integer types everywhere and explicit conversions with documented ranges | Satisfies type-discipline guidelines and removes implementation-defined width dependence |
| Status-code return convention with a single enum type and output parameters | Makes error propagation checkable (return values are used) |
| Validate at trust boundaries, then pass validated types inward | Concentrates input checks (external data) where tools and reviewers expect them |
| Static allocation and fixed-size pools | Removes heap-related rule classes; gives bounded memory |
| Iteration instead of recursion; bounded loops with explicit limits | Enables worst-case stack and execution-time analysis |
| Hardware access only through a thin register layer | Confines pointer-integer deviations |
| Compile-time assertions (`_Static_assert`) for struct sizes, buffer relationships, and enum ranges | Turns assumptions into build failures |
| `const` by default, `volatile` only on hardware-visible objects | Matches the const/volatile correctness guidelines and aids optimization |
| Central compiler-extension header (attributes, section placement, packing) | One deviation instead of many |
| Assertions and defensive defaults (`default` branches leading to a safe state) | Handles corrupted state and future enum growth |

**Example** (compile-time invariants):

```c
#include <assert.h>   /* C11 _Static_assert; static_assert macro also available */

#define RX_BUF_SIZE  (256U)

_Static_assert((RX_BUF_SIZE & (RX_BUF_SIZE - 1U)) == 0U, "RX_BUF_SIZE must be a power of two");
_Static_assert(sizeof(frame_header_t) == 3U, "frame_header_t layout changed");
```

---

### 8. Interpreting the Standards Wisely

- **Rules are not performance rules.** Properly written compliant code can be as fast as non-compliant code; use `static inline` functions instead of function-like macros, and let the compiler optimize.
- **Fix the cause, not the warning.** Adding a cast to silence a type-discipline finding can hide a real truncation. Prefer changing types, adding range checks, or restructuring.
- **Avoid blanket suppression.** Disabling a rule globally or suppressing whole files defeats the purpose and is usually unacceptable in an audit.
- **Understand undecidable rules.** A static analyzer may miss violations (false negatives) or over-report (false positives); combine it with review, tests, and dynamic analysis.
- **Stay within the language version.** Guidelines cover specific C language versions; using newer language features or compiler-specific extensions can place code outside the standard's scope.
- **Do not equate compliance with correctness.** Code can follow every rule and still implement the wrong requirement, be vulnerable through protocol design errors, or miss deadlines.

---

### 9. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Adopting a standard with no enforcement plan | Standard is ignored in practice | Define the GEP, automate checks, gate merges |
| Mixing editions or unstated edition | Ambiguous compliance claims | State edition and language version in the coding standard document |
| Silencing with casts | Hidden truncation or sign errors | Fix types and ranges; review casts |
| Too many deviations | Standard loses meaning | Redesign code; use deviation permits for genuine recurring cases |
| Hardware access scattered through the codebase | Many deviations, hard to review | Single register-access layer |
| Trusting tool coverage claims blindly | Gaps in enforcement | Validate with seeded-defect tests and review undecidable rules |
| Third-party code treated as out of scope silently | Unknown weaknesses in the product | Adopted-code records, wrappers, separate analysis profile |
| No input validation because "the bus is internal" | Exploitable parsers once networks connect | Treat every external input as untrusted (Dir 4.14 intent, CERT input rules) |
| Relying on implementation-defined behavior by accident | Breaks on toolchain or target change | Compile with conversion and pedantic warnings; document any dependency |
| Ignoring generated code | Non-compliant code shipped in safety paths | Configure generators and analyze output |
| Coding standard without training | Developers guess at intent | Train on rationale with examples; use review checklists |
| Legacy backlog paralysis | Teams disable checks | Baseline plus differential gates |

---

### 10. Adoption Checklist

- Which standards (and editions) apply, and which C language version is used?
- Is there a written coding standard document that lists category recategorizations, project-specific rules, and naming or style conventions?
- Is there a Guideline Enforcement Plan assigning every directive and rule to a tool, review, or test?
- Are compiler flags, analyzer versions, and rule-set configurations under version control?
- Is a deviation register in place with approval roles and periodic review?
- Are hardware-access, compiler-extension, and platform-specific constructs isolated and covered by deviations?
- Are third-party, generated, and legacy code categories handled with documented policies?
- Do CI gates block new Mandatory and Required violations and report trends?
- Are security-exposed components additionally covered by CERT rules, sanitizers, and fuzzing?
- Is the tool chain's qualification or confidence level addressed where the safety standard requires it?
- Are developers trained and are review checklists aligned with undecidable rules?

**Conclusion**

MISRA C and CERT C address the same underlying problem, namely that C makes it easy to write programs whose behavior is undefined, from two complementary angles: MISRA C restricts the language to a subset that can be analyzed and reviewed consistently, with a formal compliance and deviation process suited to safety-related development, while CERT C catalogues the defect patterns that lead to vulnerabilities and helps teams prioritize them by risk. In CPS and Industry 4.0 products, where firmware both controls physical processes and exposes network interfaces, combining a MISRA-style baseline with CERT-style security scrutiny for exposed code, enforced through automated analysis, documented deviations, reviews, sanitizers, and fuzzing, gives a practical and auditable defense against a large class of defects. The standards are most effective when code is designed to comply from the start (sized types, validated inputs, static allocation, confined hardware access) rather than retrofitted to silence warnings.

**Related Topics**

- Static analysis and abstract interpretation for embedded C
- MISRA C++:2023 and AUTOSAR C++14 for C++ firmware
- Undefined behavior, sanitizers (ASan, UBSan), and fuzzing of protocol parsers
- Defensive programming and run-time error handling in real-time systems
- Functional safety software requirements (ISO 26262, IEC 61508, DO-178C)
- Secure development lifecycle for industrial products (IEC 62443-4-1)
- Hardware abstraction layers and register-access design
- Unit testing, code coverage (statement, branch, MC/DC), and test qualification
- Tool qualification and confidence levels for analyzers and compilers
- Memory-safe language adoption (Rust) and interoperability with C in embedded systems
- Software bill of materials (SBOM) and third-party component risk