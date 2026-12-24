## Static Analysis and Code Quality


**Static analysis** is the examination of source code, intermediate representations, or compiled binaries *without executing them*, in order to find defects, verify properties, or measure attributes. **Code quality** is the degree to which software exhibits desirable attributes such as correctness, reliability, security, maintainability, testability, portability, and efficiency. In Cyber-Physical Systems (CPS) and Industry 4.0 products, firmware runs on constrained targets with limited debug visibility, interacts with physical processes, and remains deployed for years. Defects that depend on timing, interrupts, rare inputs, or hardware states are expensive to reproduce in testing, which makes static analysis and systematic quality control a first-line defense rather than an optional extra.

> Note: tool names, option names, and diagnostic messages in the examples are illustrative and differ between tools and versions. Verify options, checker names, and licensing against the tool release you use. Thresholds quoted for metrics are commonly used defaults, not universal requirements.

**Key Points**

- Static analysis techniques form a spectrum: compiler warnings, linters, pattern matching, data-flow and path-sensitive analysis, abstract interpretation, model checking, and deductive proof. Moving along the spectrum generally increases guarantee strength and also cost, annotation effort, and required expertise.
- No single analyzer is both sound (finds all defects of a class) and precise (reports no false alarms) on real programs; the practical goal is to choose techniques whose trade-offs match the risk of each component.
- Analysis must reflect the **real build**: target compiler, preprocessor definitions, type sizes, language standard, and compiler extensions. Mismatches produce wrong results.
- Static analysis is complementary to testing, code review, sanitizers, and fuzzing; it finds classes of defects that tests rarely reach, and tests find defects (requirements errors, timing, hardware interaction) that static analysis cannot.
- Quality needs measurable, automated **gates** in continuous integration, with a triage process for findings, baselines for legacy code, and archived evidence for audits.
- Quality extends beyond defect detection: complexity limits, architecture conformance, duplication control, test coverage, and dependency hygiene all contribute.

---

### 1. Why Static Analysis Matters in CPS

| Characteristic of CPS firmware | Consequence |
| --- | --- |
| Hard-to-reproduce failures (interrupts, races, rare sensor values) | Testing alone misses path and timing combinations; static analysis reasons over all paths it can model |
| Limited on-target observability (no OS, few debug channels) | Defects are costly to diagnose in the field; earlier detection pays off |
| Hardware-in-the-loop test capacity is scarce | Static analysis scales on servers and runs on every commit |
| Physical consequences and regulation | Safety and security standards expect analysis evidence |
| Long lifetimes and supplier-heavy code | Consistent automated checks keep quality from eroding over years and across teams |
| Language risk (C and C++ dominate) | Memory safety, undefined behavior, and integer issues are common root causes of serious defects |

The relative cost of fixing a defect is widely reported to rise as it moves later in the lifecycle, although the magnitude varies by organization and study. The principle that detecting defects at commit time is cheaper than detecting them in the field is broadly accepted.

**Limits to keep in mind:** static analysis cannot validate requirements, cannot fully model hardware behavior or real-time timing unless specifically built to, and cannot decide all semantic properties of programs (see Section 3).

---

### 2. What "Quality" Means: A Model

The ISO/IEC 25010 product quality model (2023 edition; verify the edition you use) organizes software quality into characteristics:

| Characteristic | Meaning | Typical CPS evidence |
| --- | --- | --- |
| Functional suitability | Functions meet stated needs | Requirements-based tests, traceability |
| Performance efficiency | Time behavior and resource use | WCET, stack and RAM budgets, CPU load |
| Compatibility | Coexistence and interoperability | Protocol conformance tests |
| Interaction capability | Usability of interfaces | HMI reviews |
| Reliability | Maturity, fault tolerance, recoverability | Fault injection, watchdog and rollback tests |
| Security | Confidentiality, integrity, authenticity | Secure coding analysis, penetration tests |
| Maintainability | Modularity, analyzability, modifiability, testability | Metrics, architecture checks, review |
| Flexibility | Adaptability and portability | HAL separation, multi-target builds |
| Safety | Avoidance of harm in defined conditions | Safety analyses, diagnostics, verification |

Static analysis contributes mainly to reliability, security, maintainability, flexibility, and safety evidence.

---

### 3. Theory Essentials

#### 3.1 Why Approximation Is Unavoidable

By Rice's theorem, any non-trivial semantic property of programs (for example "this pointer is never null here") is undecidable in general. Static analyzers therefore **approximate**:

| Term | Definition |
| --- | --- |
| **Sound** analysis | Never misses a defect of the class it covers (no false negatives), at the price of possible false positives |
| **Complete** analysis | Reports only real defects (no false positives), at the price of possible misses |
| **False positive (FP)** | Alarm reported but the defect cannot occur |
| **False negative (FN)** | Real defect not reported |
| **Precision** | $\frac{TP}{TP + FP}$: fraction of alarms that are real |
| **Recall** | $\frac{TP}{TP + FN}$: fraction of real defects found |

Bug-finding tools typically favor low false-positive rates and accept false negatives (unsound but useful). Sound analyzers (abstract interpretation, some model checkers) aim for proofs of absence of specific defect classes and accept more false alarms or require more tuning.

#### 3.2 Data-Flow Analysis

**Data-flow analysis** computes facts at each program point by solving equations over the control-flow graph (CFG) until a fixed point is reached. Two classic analyses:

Reaching definitions (forward, may analysis):

$$IN[n] = \bigcup_{p \in pred(n)} OUT[p], \qquad OUT[n] = gen[n] \cup (IN[n] \setminus kill[n])$$

Live variables (backward, may analysis), which powers dead-store detection:

$$OUT[n] = \bigcup_{s \in succ(n)} IN[s], \qquad IN[n] = use[n] \cup (OUT[n] \setminus def[n])$$

An assignment to a variable that is not live immediately afterwards is a **dead store**, often a sign of a logic error (for example an overwritten error status).

#### 3.3 Abstract Interpretation

**Abstract interpretation** executes the program on an *abstract domain* that over-approximates all concrete behaviors. In the **interval domain**, each integer variable is tracked as a range:

$$[a,b] \sqcup [c,d] = [\min(a,c),\ \max(b,d)]$$

**Example 1 (array index proof):** an ADC delivers a 12-bit value, used to index a 16-entry table.

```c
#define LUT_SIZE  (16U)
static const int16_t lut[LUT_SIZE] = { /* ... */ };

int16_t lookup_ok(uint16_t adc12)      /* contract: adc12 in [0, 4095] */
{
    uint16_t idx = (uint16_t)(adc12 >> 8);   /* [0, 4095] >> 8  ->  [0, 15]  */
    return lut[idx];                          /* 15 < 16: proven in range       */
}

int16_t lookup_bad(uint16_t adc12)
{
    uint16_t idx = (uint16_t)(adc12 >> 7);   /* [0, 4095] >> 7  ->  [0, 31]  */
    return lut[idx];                          /* 31 >= 16: possible out-of-bounds read */
}
```

A sound analyzer proves the first access safe and flags the second, *provided the input range is known* (from a contract, a sensor specification, or a preceding range check). Without the range, the analyzer must assume the full `uint16_t` range and report both.

**Example 2 (loops and widening):** loops could require infinitely many iterations to reach a fixed point in the interval domain, so analyzers apply **widening** (jump to infinity when a bound keeps growing) followed by **narrowing** (recover precision using the loop guard).

```c
uint32_t sum_samples(const uint16_t *x, uint32_t n)   /* contract: n <= 64 */
{
    uint32_t sum = 0U;
    for (uint32_t i = 0U; i < n; i++) {
        sum += x[i];
    }
    return sum;
}
```

| Iteration | Interval of `i` at loop head | Interval of `sum` |
| --- | --- | --- |
| 0 | [0, 0] | [0, 0] |
| 1 | [0, 1] | [0, 65535] |
| 2 | [0, 2] grows again, so widen to [0, +inf) | widen to [0, +inf) |
| After narrowing with guard `i < n` and `n <= 64` | [0, 63] inside the body | still unbounded: intervals cannot relate `sum` to `i` |

The analyzer proves `x[i]` is accessed with $i \le 63$ (valid if the caller provides 64 elements), but with plain intervals it cannot prove `sum` stays below $2^{32}$. The true bound is $64 \cdot 65535 = 4{,}194{,}240 < 2^{32}$, which a **relational domain** (octagons, polyhedra) that tracks `sum <= 65535 * i`, or loop unrolling, can prove. This illustrates the general **precision versus cost** trade-off: richer domains are more precise and slower.

#### 3.4 Model Checking and Deductive Verification

- **Bounded model checking (BMC)** unrolls loops up to a bound and asks a solver whether any input violates an assertion. It gives counterexample traces and proofs *within the bound* (and full proofs if the bound is shown sufficient).
- **Deductive verification** proves code against a formal specification using contracts, loop invariants, and automated theorem provers; it offers the strongest guarantees and needs the most effort.

---

### 4. The Spectrum of Static Analysis Techniques

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 840 330" width="100%" role="img" aria-labelledby="t5">
<title id="t5">Spectrum of Static Analysis Techniques (svg_diagram)</title>
<rect x="0" y="0" width="840" height="330" fill="#ffffff" />
<text x="420" y="26" text-anchor="middle" font-family="Arial, sans-serif" font-size="16" font-weight="bold" fill="#111111">Spectrum of Static Analysis Techniques (svg_diagram)</text>
<rect x="12" y="50" width="105" height="84" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="64" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Compiler</text>
<text x="64" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">warnings</text>
<rect x="127" y="50" width="105" height="84" rx="6" fill="#dcfce7" stroke="#166534" stroke-width="1.5" />
<text x="179" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Linters and</text>
<text x="179" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">style checks</text>
<rect x="242" y="50" width="105" height="84" rx="6" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="294" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Pattern and</text>
<text x="294" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">AST matching</text>
<rect x="357" y="50" width="105" height="84" rx="6" fill="#fef9c3" stroke="#854d0e" stroke-width="1.5" />
<text x="409" y="78" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Path-sensitive</text>
<text x="409" y="96" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">symbolic</text>
<text x="409" y="114" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">execution</text>
<rect x="472" y="50" width="105" height="84" rx="6" fill="#ffedd5" stroke="#9a3412" stroke-width="1.5" />
<text x="524" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Abstract</text>
<text x="524" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">interpretation</text>
<rect x="587" y="50" width="105" height="84" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="639" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Bounded model</text>
<text x="639" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">checking</text>
<rect x="702" y="50" width="105" height="84" rx="6" fill="#fee2e2" stroke="#991b1b" stroke-width="1.5" />
<text x="754" y="84" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">Deductive</text>
<text x="754" y="102" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" font-weight="bold" fill="#111111">proof</text>
<text x="64" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Every build</text>
<text x="179" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Every commit</text>
<text x="294" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Every commit</text>
<text x="409" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">CI / nightly</text>
<text x="524" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Nightly / release</text>
<text x="639" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Critical modules</text>
<text x="754" y="156" text-anchor="middle" font-family="Arial, sans-serif" font-size="10" fill="#111111">Critical modules</text>
<line x1="20" y1="200" x2="800" y2="200" stroke="#1e40af" stroke-width="3" />
<polygon points="810,200 796,193 796,207" fill="#1e40af" />
<text x="420" y="190" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Cost, expertise, and annotation effort increase</text>
<line x1="20" y1="255" x2="800" y2="255" stroke="#166534" stroke-width="3" />
<polygon points="810,255 796,248 796,262" fill="#166534" />
<text x="420" y="245" text-anchor="middle" font-family="Arial, sans-serif" font-size="12" fill="#111111">Strength of guarantee increases (heuristic findings to proofs)</text>
<text x="420" y="300" text-anchor="middle" font-family="Arial, sans-serif" font-size="11" fill="#111111">Techniques are complementary: a mature project layers several of them, matching depth to component criticality.</text>
</svg>

| Technique | How it works | Strengths | Limits |
| --- | --- | --- | --- |
| Compiler warnings | Front-end diagnostics during compilation | Free, instant, always on | Shallow; mostly local reasoning |
| Linters / style checkers | Token or AST rules (naming, formatting, simple misuse) | Fast, consistent codebase | Not semantic verification |
| Pattern/AST matching | Queries over the syntax tree or a code database (clang-tidy checks, Semgrep, CodeQL queries, Coccinelle semantic patches) | Easy to add project-specific rules | Limited data-flow depth unless the engine provides it |
| Data-flow and taint analysis | Fixed-point analysis on CFG; taint tracks untrusted data to sensitive sinks | Finds uninitialized use, leaks, injection paths | Approximations; interprocedural cost |
| Path-sensitive symbolic execution | Explores paths with symbolic values and constraint solving (for example Clang Static Analyzer, GCC `-fanalyzer`) | Precise, low false positives, concrete path explanations | Path explosion; usually unsound |
| Abstract interpretation | Sound over-approximation with numeric domains (for example Polyspace Code Prover, Astrée, Frama-C Eva) | Proves absence of run-time errors (overflow, division by zero, out-of-bounds, invalid pointers) | Needs tuning and input ranges; false alarms |
| Bounded model checking | Unrolls loops and solves with SAT/SMT (for example CBMC) | Counterexamples and bounded proofs on small components | State explosion on large code |
| Deductive verification | Contract-based proof (for example Frama-C WP with ACSL) | Strongest guarantees, functional correctness | High effort, specialist skills |
| Language-level analysis | Type and ownership systems (Rust borrow checker, `const`, `nonnull` annotations) | Compile-time prevention of whole error classes | Requires language or API adoption |
| Binary/stack/timing analysis | Analyzes compiled code for stack depth, control-flow, worst-case execution time | Targets resource constraints directly | Needs accurate hardware models |

---

### 5. Defect Classes Static Analysis Targets in Embedded Code

| Defect class | Examples | Typical detection technique |
| --- | --- | --- |
| Memory safety | Buffer overflow, out-of-bounds index, null dereference, use-after-free, double free, leak | Symbolic execution, abstract interpretation, BMC |
| Uninitialized data | Read of uninitialized local or struct member | Data-flow analysis |
| Integer problems | Overflow, unintended wrap, sign conversion, shift by invalid amount, division by zero | Abstract interpretation, compiler warnings, pattern checks |
| Undefined and unspecified behavior | Evaluation-order dependence, aliasing violations, misaligned access | Pattern checks, sound analyzers |
| Concurrency and interrupts | Data races on ISR-shared state, lock-order inversion, missing `volatile`, non-atomic multi-word access | Annotation-based analysis, specialized race detectors |
| API misuse | Ignored return values, format-string mismatch, wrong `sizeof`, missing resource release | Pattern and data-flow checks |
| Logic and quality | Dead code, unreachable code, always-true or always-false conditions, duplicated branches, copy-paste errors, fallthrough | Data-flow, pattern checks |
| Resource limits | Stack overflow, recursion, unbounded loops | Call-graph, stack analysis, WCET analysis |
| Security | Tainted data reaching format strings or length arguments, hard-coded credentials, weak randomness | Taint analysis, secret scanners |
| Portability | Endianness, alignment, implementation-defined type sizes | Pattern checks, multi-target builds |

#### 5.1 Illustrative Defects

**Example** (each snippet is a defect a typical analyzer is designed to report):

```c
/* 1. Null dereference on a path where the lookup fails */
sensor_t *s = find_sensor(id);          /* may return NULL */
s->last_value = v;                      /* dereference without a check */

/* 2. Use after release in a message pool */
msg_t *m = pool_alloc();
pool_free(m);
m->len = 0U;                            /* use after free */

/* 3. Uninitialized value on the failure path */
uint8_t status;
if (hal_read_status(&status) == HAL_OK) { process(status); }
return status;                          /* read of indeterminate value when the call failed */

/* 4. Off-by-one loop bound */
uint8_t buf[8];
for (uint32_t i = 0U; i <= 8U; i++) { buf[i] = 0U; }     /* writes buf[8] */

/* 5. sizeof applied to a pointer parameter */
void clear_buffer(uint8_t *p) { (void)memset(p, 0, sizeof(p)); }  /* clears only pointer-size bytes */

/* 6. Ignored error return from a hardware write */
hal_i2c_mem_write(bus, addr, REG_CTRL, &cfg, 1U, 10U);   /* failure silently ignored */

/* 7. Unbounded formatted write */
char name[8];
(void)sprintf(name, "%d", value);       /* may overflow name; use a bounded alternative */
```

**Output** (illustrative diagnostics; wording differs by tool and version):

```text
sensor.c:42: warning: Access to field 'last_value' results in a dereference of a null pointer [core.NullDereference]
pool.c:17: warning: Use of memory after it is freed [unix.Malloc]
io.c:88: warning: Undefined or garbage value returned to caller [core.uninitialized.UndefReturn]
clear.c:9: warning: 'memset' used with size of a pointer; probably the buffer size was intended [bugprone-sizeof-expression]
i2c_cfg.c:31: warning: the value returned by this function should not be disregarded [cert-err33-c]
fmt.c:12: error: Buffer is accessed out of bounds: name [bufferAccessOutOfBounds]
```

#### 5.2 Interrupt-Shared State

A classic embedded defect is a flag shared between an interrupt service routine (ISR, a handler triggered asynchronously by hardware) and the main loop:

```c
static bool g_done;                      /* missing volatile */

void DMA_IRQHandler(void) { g_done = true; }

void wait_for_dma(void)
{
    while (!g_done) { }                  /* the compiler may load g_done once and loop forever */
}
```

`volatile` forces each access to be performed, which fixes the hoisting problem on a single core for single-word flags. It does **not** provide atomicity for multi-word data or synchronization on multi-core systems; those need critical sections, atomic types, or RTOS primitives. Many static tools report such patterns only partially, so combine tool checks with project rules and review.

#### 5.3 Thread-Safety Annotations (Clang)

Clang's thread-safety analysis checks locking discipline at compile time from annotations. It works on C via GNU attributes, and RTOS mutex wrappers can be annotated so the compiler verifies that protected data is accessed only with the lock held.

```c
#define CAPABILITY(x)   __attribute__((capability(x)))
#define GUARDED_BY(x)   __attribute__((guarded_by(x)))
#define ACQUIRE(...)    __attribute__((acquire_capability(__VA_ARGS__)))
#define RELEASE(...)    __attribute__((release_capability(__VA_ARGS__)))
#define REQUIRES(...)   __attribute__((requires_capability(__VA_ARGS__)))

struct CAPABILITY("mutex") bus_lock { rtos_mutex_t m; };
typedef struct bus_lock bus_lock_t;

void bus_lock_take(bus_lock_t *l)    ACQUIRE(*l);
void bus_lock_give(bus_lock_t *l)    RELEASE(*l);

static bus_lock_t g_i2c_lock;
static uint8_t    g_i2c_state GUARDED_BY(g_i2c_lock);

static void set_state(uint8_t v) REQUIRES(g_i2c_lock)
{
    g_i2c_state = v;                     /* OK: caller must hold g_i2c_lock */
}

void update(void)
{
    bus_lock_take(&g_i2c_lock);
    set_state(1U);
    bus_lock_give(&g_i2c_lock);
    /* set_state(2U);   <- would be reported with -Wthread-safety: lock not held */
}
```

Compile with `clang -Wthread-safety`. The wrappers' definitions need attribute-free internals (for example by marking them to skip analysis) because the analyzer trusts the annotations on the wrapper declarations.

---

### 6. Tool Landscape

The list is non-exhaustive; verify current capabilities, licensing, and supported language versions before selecting tools.

| Category | Examples | Notes |
| --- | --- | --- |
| Compilers | GCC, Clang, IAR, Arm Compiler | Enable strict warning sets and treat warnings as errors |
| Built-in analyzers | GCC `-fanalyzer` (`-Wanalyzer-*` warnings; C focus, C++ coverage depends on version), Clang Static Analyzer (`scan-build`, `clang --analyze`) | Path-sensitive checks for memory and logic errors |
| Linters and pattern tools | clang-tidy (`bugprone-*`, `cert-*`, `misc-*`, `readability-*`, `performance-*`, `portability-*`, `concurrency-*`), Cppcheck, Semgrep, Coccinelle, PC-lint Plus | Fast, configurable, project-specific rules possible |
| Query-based analysis | CodeQL | Code treated as a queryable database; taint and data-flow queries; licensing conditions apply for commercial use |
| Memory-safety oriented | Infer (separation-logic based, supports C/C++) | Compositional, scales to large code |
| Commercial bug finders and compliance checkers | Coverity, Klocwork, Perforce QAC, Parasoft C/C++test, LDRA, CodeSonar, IAR C-STAT, Axivion, SonarQube (C/C++ support depends on edition) | Rule-set packs for MISRA, CERT, CWE; dashboards, workflows |
| Sound analyzers | Polyspace Code Prover, Astrée, Frama-C (Eva plugin), TrustInSoft Analyzer | Prove absence of run-time errors under assumptions |
| Model checkers and provers | CBMC/ESBMC (BMC), Frama-C WP (deductive, ACSL), Kani (Rust BMC) | For critical modules; verification harnesses required |
| Dynamic companions | AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, MemorySanitizer, Valgrind, fuzzers (libFuzzer, AFL-family) | Complement static findings with runtime evidence |
| Rust | `rustc` lints, Clippy, `cargo-audit` (advisory database), Miri (undefined-behavior interpreter), Kani | `#![forbid(unsafe_code)]` where feasible; audit `unsafe` blocks |
| Industrial languages | Static analysis options in PLC IDEs for IEC 61131-3 (for example TwinCAT and CODESYS analysis add-ons), PLCverif (model checking for PLC programs) | Verify current availability in your vendor tool chain |
| Model-based design | Simulink Model Advisor, Simulink Design Verifier, Polyspace on generated code | Analyze both model and generated C |
| Infrastructure code | ShellCheck, hadolint (Dockerfiles), yamllint, `dtc` and devicetree schema validation, CMake linters | Configuration errors cause field failures too |
| Supply chain and secrets | Software composition analysis (OSV-based scanners, Dependency-Track), SBOM formats (CycloneDX, SPDX), secret scanners (gitleaks, trufflehog) | Detect vulnerable dependencies and hard-coded credentials |

#### 6.1 Tool Selection Criteria

| Criterion | Questions to ask |
| --- | --- |
| Language and standard coverage | Supports your C/C++ standard version, compiler extensions, inline assembly, intrinsics? |
| Target fidelity | Can it model your cross-compiler, type sizes, endianness, and sysroot? |
| Rule sets | MISRA, CERT, CWE, project-specific rules? Which editions? |
| Soundness and precision | Does the vendor state what is sound? Measured false-positive rate on *your* code? |
| Scalability | Incremental and cross-translation-unit analysis; run time on the whole codebase |
| Integration | IDE, CI, pull-request annotation, SARIF export |
| Triage and reporting | Baselines, suppression tracking, audit-ready reports |
| Qualification | Qualification kit or evidence for safety standards if required |
| Cost and support | Licensing model, vendor support and roadmap |

Run a **pilot** on a representative module with known or seeded defects and record precision, recall, analysis time, and triage effort before committing.

---

### 7. Configuring Analysis for a Real Embedded Build

#### 7.1 Make the Analyzer See the Real Build

Static analyzers parse code like a compiler. They need the same include paths, macros, language standard, and target settings. The usual mechanism is a **compilation database** (`compile_commands.json`).

```bash
# CMake generates a compilation database with the exact flags of each translation unit
cmake -S . -B build -DCMAKE_TOOLCHAIN_FILE=toolchains/arm-none-eabi.cmake \
      -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
cmake --build build
```

Pitfalls specific to cross-compilation:

- Clang-based tools may need the target and sysroot passed explicitly (for example `--extra-arg=--target=arm-none-eabi` and include paths of the embedded C library), or they parse against host headers and type sizes.
- Compiler-specific keywords, attributes, and intrinsics from a proprietary toolchain may be unknown to the analyzer; provide compatibility headers or macros for analysis builds.
- Preprocessor configuration variants (feature flags, board variants) each produce different code; analyze each configuration that ships.
- Generated files (register headers, protocol stubs, configuration code) must exist before analysis.

#### 7.2 Compiler Warnings as the First Layer

```text
-std=c11 -pedantic -Wall -Wextra -Wconversion -Wsign-conversion -Wshadow
-Wcast-align -Wcast-qual -Wstrict-prototypes -Wmissing-prototypes -Wundef
-Wdouble-promotion -Wformat=2 -Wnull-dereference -Wswitch-enum
-Wstack-usage=1024 -fstack-usage -Werror
```

`-fstack-usage` makes GCC emit per-function stack sizes, and `-Wstack-usage=N` warns when a function exceeds a budget. Flag availability and behavior are compiler- and version-dependent.

#### 7.3 clang-tidy Configuration

```yaml
# .clang-tidy
Checks: >
  -*,
  bugprone-*,
  cert-*,
  clang-analyzer-*,
  misc-*,
  performance-*,
  portability-*,
  readability-braces-around-statements,
  readability-implicit-bool-conversion,
  readability-function-size,
  readability-function-cognitive-complexity,
  -bugprone-easily-swappable-parameters
WarningsAsErrors: 'bugprone-*,cert-*,clang-analyzer-*'
HeaderFilterRegex: '^(src|include)/'
CheckOptions:
  - key: readability-function-cognitive-complexity.Threshold
    value: '15'
  - key: readability-function-size.StatementThreshold
    value: '50'
  - key: readability-function-size.BranchThreshold
    value: '10'
  - key: readability-function-size.NestingThreshold
    value: '4'
```

```bash
clang-tidy -p build src/*.c --extra-arg=--target=arm-none-eabi
```

#### 7.4 Cppcheck

```bash
cppcheck --project=build/compile_commands.json \
         --enable=warning,style,performance,portability --inconclusive \
         --std=c11 --inline-suppr --error-exitcode=1 \
         --xml --output-file=cppcheck.xml
```

Use a platform definition (`--platform=`, including a custom platform file) that matches the target's type sizes.

#### 7.5 Clang Static Analyzer and GCC Analyzer

```bash
# Clang Static Analyzer wrapper around the normal build
scan-build --status-bugs make

# GCC analyzer enabled in an analysis build (diagnostics are -Wanalyzer-* warnings)
gcc -fanalyzer -O1 -c src/parser.c
```

Cross-translation-unit (CTU) analysis, available in some configurations and through front-ends such as CodeChecker, lets the analyzer follow calls across source files and improves precision at higher cost.

#### 7.6 CodeQL

```bash
codeql database create db --language=cpp --command="cmake --build build"
codeql database analyze db codeql/cpp-queries --format=sarif-latest --output=codeql.sarif
```

The build is observed so the database reflects real compilation; cross-compiler setups may need extra configuration.

#### 7.7 Project-Specific Rules With Semgrep

Pattern tools make it cheap to encode local conventions, such as banning dynamic allocation or requiring that HAL calls be checked.

```yaml
rules:
  - id: no-dynamic-allocation
    languages: [c, cpp]
    severity: ERROR
    message: Dynamic allocation is not allowed in this project; use static pools.
    pattern-either:
      - pattern: malloc(...)
      - pattern: calloc(...)
      - pattern: realloc(...)
      - pattern: free(...)
```

#### 7.8 Annotating APIs to Help Analyzers and Compilers

Attributes document contracts in a form tools can use.

```c
#define WARN_UNUSED        __attribute__((warn_unused_result))
#define NONNULL(...)       __attribute__((nonnull(__VA_ARGS__)))
#define NORETURN           __attribute__((noreturn))
#define PRINTF_FMT(f, a)   __attribute__((format(printf, f, a)))

hal_status_t hal_i2c_mem_read(hal_i2c_t *bus, uint8_t addr7, uint8_t reg,
                              uint8_t *buf, size_t len, uint32_t timeout_ms)
    WARN_UNUSED NONNULL(1, 4);

void fatal_error(uint32_t code) NORETURN;
void log_msg(int level, const char *fmt, ...) PRINTF_FMT(2, 3);
```

**Caution:** with `nonnull`, the compiler is allowed to assume the argument is never null, so a defensive `if (p == NULL)` check *inside* the function may be optimized away. Use such annotations only where callers are verified to comply, and avoid mixing them with runtime null checks that you rely on. Also avoid constructs such as `__builtin_unreachable()` as "assumptions" in safety-related code, because violating them yields undefined behavior. `assert()` is removed when `NDEBUG` is defined, so do not rely on it for release behavior or for analyzer visibility in release builds; use explicit checks and compile-time `_Static_assert` where possible.

---

### 8. Verification-Oriented Examples

#### 8.1 Deductive Proof With ACSL (Frama-C WP)

A function contract plus loop annotations lets a prover show memory safety and a functional bound without executing the code.

```c
#include <stdint.h>
#include <stddef.h>

/*@ requires len <= 256;
    requires \valid_read(buf + (0 .. len - 1));
    assigns \nothing;
    ensures \result <= 255 * len;
*/
uint32_t checksum_sum(const uint8_t *buf, size_t len)
{
    uint32_t sum = 0U;
    /*@ loop invariant 0 <= i <= len;
        loop invariant sum <= 255 * i;
        loop assigns i, sum;
        loop variant len - i;
    */
    for (size_t i = 0U; i < len; i++) {
        sum += buf[i];
    }
    return sum;
}
```

The bound `len <= 256` guarantees $255 \cdot 256 = 65280 < 2^{32}$, so the unsigned addition never wraps; the prover checks this together with absence of out-of-bounds reads. Invocation and the set of proof obligations depend on the Frama-C version and plugin configuration.

#### 8.2 Bounded Model Checking With CBMC

A *harness* constrains inputs and calls the code under analysis. CBMC treats undefined `nondet_*` functions as nondeterministic values.

```c
#include <stdint.h>
#include <stddef.h>

size_t  nondet_size(void);
uint8_t nondet_u8(void);

parse_status_t parse_frame(const uint8_t *buf, size_t n,
                           uint8_t *dst, size_t dst_cap, size_t *out_len);

void harness(void)
{
    uint8_t frame[64];
    uint8_t out[32];
    size_t  n = nondet_size();
    size_t  out_len = 0U;

    __CPROVER_assume(n <= sizeof frame);
    for (size_t i = 0U; i < n; i++) { frame[i] = nondet_u8(); }

    (void)parse_frame(frame, n, out, sizeof out, &out_len);
}
```

```bash
cbmc parser.c harness.c --function harness \
     --bounds-check --pointer-check --signed-overflow-check \
     --unsigned-overflow-check --conversion-check \
     --unwind 70 --unwinding-assertions
```

**Output** (conceptual): `VERIFICATION SUCCESSFUL` means no violation of the enabled checks exists for any input within the unwinding bound (and the unwinding assertions confirm the bound suffices); `VERIFICATION FAILED` is accompanied by a counterexample trace with concrete input values, which can be turned into a regression test.

#### 8.3 Stack Depth Analysis

Worst-case stack use must be bounded statically, which is one reason safety guidelines forbid recursion. For a call graph without recursion, the worst-case depth of function $f$ is

$$S_{wc}(f) = S_f + \max_{g \in callees(f)} S_{wc}(g)$$

On a bare-metal system with nested interrupts at priority levels $1, \dots, k$, the total stack requirement of the main context is approximately

$$S_{total} = S_{wc}(main) + \sum_{j=1}^{k} S_{wc}(ISR_j)$$

assuming each priority level can preempt once. For an RTOS, each task has its own stack, sized by $S_{wc}(task)$ plus the context-switch frame, and interrupts add their requirement to the stack in use at the time of preemption.

**Example:** `main` needs 120 bytes, its deepest call chain adds 300 bytes (so $S_{wc}(main) = 420$ bytes), and two nested ISR levels need 96 and 64 bytes. Then $S_{total} \approx 420 + 96 + 64 = 580$ bytes, and a stack allocation with a safety margin (for example, rounding up with a documented percentage) is chosen above that. Tools combine compiler-emitted stack usage data with a call graph (for example, from `-fstack-usage` and call-graph information) to compute such bounds; function pointers and assembly routines need manual annotations.

#### 8.4 Worst-Case Execution Time (WCET) Analysis

Static WCET tools combine **control-flow (path) analysis** with a **micro-architectural model** (pipeline, caches, memory wait states). A common formulation is **implicit path enumeration (IPET)**, an integer linear program:

$$\text{maximize} \sum_{b \in B} c_b \, x_b$$

subject to flow conservation at each basic block $b$ (the execution count $x_b$ equals the sum of incoming edge counts and the sum of outgoing edge counts), entry executed once, and loop-bound constraints such as $x_{body} \le N \cdot x_{loop\_entry}$. Here $c_b$ is the worst-case time of block $b$ from the hardware model. The quality of the result depends on correct loop bounds and a faithful hardware model; measurement-based and hybrid approaches exist as alternatives when a precise model is unavailable.

---

### 9. Code Quality Metrics

#### 9.1 Common Metrics

| Metric | Definition | Common guidance |
| --- | --- | --- |
| Lines of code (LOC), function length | Size indicators | Keep functions short; limits such as 50 statements are commonly cited |
| **Cyclomatic complexity** $M$ | Number of linearly independent paths; $M = E - N + 2P$ for a CFG with $E$ edges, $N$ nodes, $P$ connected components | Often capped at 10 per function; some projects allow up to 15 or 20 with justification |
| Cognitive complexity | Weighted measure of how hard code is to understand (nesting increases weight) | Tool-defined threshold (for example 15) |
| Nesting depth | Maximum depth of control structures | Commonly at most 4 |
| Parameter count | Arguments per function | Commonly at most 5 |
| Call depth / fan-out | Calls per function and depth of call chain | Low values ease analysis and stack bounds |
| Fan-in / fan-out (modules) | Incoming and outgoing dependencies | Monitor stability and coupling |
| **Instability** $I = \frac{C_e}{C_a + C_e}$ | $C_e$: efferent (outgoing) couplings; $C_a$: afferent (incoming) couplings | Stable, widely used modules (for example a HAL) should have $I$ near 0 |
| Duplication | Percentage of duplicated blocks | Tool gates often around 3 to 5% on new code |
| Comment density and documentation coverage | Ratio or presence of API docs | Quality of comments matters more than ratio |
| Test coverage | Statement, branch, MC/DC | See below |
| Technical debt ratio | $\frac{\text{remediation cost}}{\text{development cost}} \times 100\%$ | Tool-estimated; treat as a trend |
| Defect density | Defects per KLOC (thousand lines of code) | Track by release and severity |

The "HIS" metric set used in parts of the automotive industry (for example, limits on statements per function, cyclomatic complexity, call levels, and number of return points) is an example of a published threshold set; calibrate any threshold set to your domain and verify it against your applicable guidelines.

#### 9.2 Cyclomatic Complexity Example

For structured code with binary decisions, $M$ equals the number of decision points plus one.

```c
int classify(int temp, bool fault, bool override_en)
{
    int state = 0;
    if (fault) {                                   /* +1 */
        state = 3;
    } else if ((temp > 90) && !override_en) {      /* +1 for else-if, +1 for && (if counted) */
        state = 2;
    } else if (temp > 70) {                        /* +1 */
        state = 1;
    }
    for (int i = 0; i < 3; i++) {                  /* +1 */
        update_channel(i, state);
    }
    return state;
}
```

Counting short-circuit operators, $M = 1 + 1 + 1 + 1 + 1 + 1 = 6$; counting only branch statements, $M = 5$. Tools differ in whether `&&` and `||` are counted, so compare values only within one tool and configuration.

#### 9.3 Coverage Criteria and MC/DC

| Criterion | What it requires |
| --- | --- |
| Statement coverage | Every statement executed |
| Branch (decision) coverage | Every decision evaluated to true and false |
| **MC/DC** (Modified Condition/Decision Coverage) | Every condition shown to independently affect the decision outcome; needs at least $n + 1$ tests for $n$ conditions |

**Example:** for the decision $D = (a \land b) \lor c$ (three conditions), four tests suffice:

| Test | a | b | c | D | Independence demonstrated |
| --- | --- | --- | --- | --- | --- |
| 1 | 1 | 1 | 0 | 1 | pair (1, 2) for $a$; pair (1, 3) for $b$ |
| 2 | 0 | 1 | 0 | 0 | $a$ changes, D changes |
| 3 | 1 | 0 | 0 | 0 | $b$ changes, D changes |
| 4 | 0 | 1 | 1 | 1 | pair (2, 4) for $c$ |

Coverage measurement is dynamic, but it is part of quality gating and interacts with static analysis: unreachable or dead code reported statically explains coverage gaps. Safety standards tie coverage criteria to integrity levels (for example MC/DC for the highest levels in some standards); verify the criteria for your standard and level.

#### 9.4 Maintainability Index

A widely cited formula combines Halstead volume $HV$, cyclomatic complexity $CC$, and lines of code $LOC$:

$$MI = 171 - 5.2\ln(HV) - 0.23\,CC - 16.2\ln(LOC)$$

Some tools rescale it to a 0 to 100 range. It has known weaknesses (sensitivity to size, lack of validation for modern code), so use it as a coarse trend indicator, not as a gate on its own.

---

### 10. Architecture and Design Quality

Code-level analysis does not guarantee good structure. Architecture conformance checks protect layering and dependency rules, which matters for portability and for the hardware abstraction boundary.

| Check | Purpose | Tooling |
| --- | --- | --- |
| Layering rules | Lower layers must not depend on upper layers (for example `hal` must not include `app`) | Architecture tools (Axivion, Sonargraph, Structure101), include-graph scripts |
| Dependency cycles | Cycles hinder testing and reuse | Static dependency analysis |
| Include hygiene | Avoid unnecessary includes and transitive coupling | `include-what-you-use` |
| Public API stability | Detect breaking API or ABI changes | Header diff tools, API review |
| Build reproducibility | Same inputs yield the same binary | Pinned toolchains, deterministic flags |

**Example** (layering check as a small script):

```python
#!/usr/bin/env python3
"""Fail if a lower layer includes a header from a higher layer (layout: src/<layer>/...)."""
import pathlib
import re
import sys

LAYER_LEVEL = {"hal": 1, "drivers": 2, "middleware": 3, "app": 4}   # higher layers may use lower ones
INCLUDE_RE = re.compile(r'^\s*#\s*include\s*"([^"]+)"')

def layer_of(path: str):
    top = pathlib.PurePosixPath(path).parts[0]
    return top if top in LAYER_LEVEL else None

violations = []
for src in pathlib.Path("src").rglob("*.[ch]"):
    own = layer_of(src.relative_to("src").as_posix())
    if own is None:
        continue
    text = src.read_text(errors="ignore").splitlines()
    for lineno, line in enumerate(text, 1):
        m = INCLUDE_RE.match(line)
        if not m:
            continue
        dep = layer_of(m.group(1))
        if dep and LAYER_LEVEL[dep] > LAYER_LEVEL[own]:
            violations.append(
                f"{src}:{lineno}: layer '{own}' must not include '{m.group(1)}' (layer '{dep}')")

print("\n".join(violations) if violations else "layering OK")
sys.exit(1 if violations else 0)
```

---

### 11. Integrating Analysis Into the Development Process

#### 11.1 Tiered Pipeline

Run cheap, fast checks often and expensive, deep checks less often, so feedback stays quick without sacrificing depth.

```mermaid
flowchart TD
    A["Edit in IDE: live linting"] --> B["Pre-commit: format, compiler warnings, fast lint (seconds)"]
    B --> C["Pull request CI: warnings as errors, clang-tidy and cppcheck on changed code (minutes)"]
    C --> D{"Quality gate: new findings or threshold breach?"}
    D -->|yes| E["Block merge: fix or triage"]
    E --> C
    D -->|no| F["Merge"]
    F --> G["Nightly: whole-program analysis, deep path-sensitive checks, sanitizers, fuzzing (hours)"]
    G --> H["Release candidate: abstract interpretation, proofs for critical modules, coverage and metrics report"]
    H --> I["Archive evidence: SARIF results, tool versions, configurations, suppression register"]
```

#### 11.2 Finding Lifecycle

```mermaid
stateDiagram-v2
    [*] --> New
    New --> Triaged: reviewed by owner
    Triaged --> TruePositive: defect confirmed
    Triaged --> FalsePositive: analyzer imprecision
    Triaged --> Intentional: accepted with justification
    TruePositive --> Fixed: code change
    FalsePositive --> Suppressed: annotation or model with rationale
    Intentional --> Suppressed
    Fixed --> Verified: re-analysis clean and regression test added
    Suppressed --> Reviewed: periodic review
    Reviewed --> Suppressed: still valid
    Reviewed --> TruePositive: no longer valid
    Verified --> [*]
```

#### 11.3 Quality Gates and Baselines

- **New-code focus:** gate on findings introduced by the change (for example, no new high-severity issues, minimum coverage on new code, no new duplication), so legacy debt does not block progress but cannot grow.
- **Baseline and ratchet:** record existing findings; allow only reduction over time. With $A_t$ the number of allowed findings at time $t$, enforce $A_{t+1} \le A_t$, and lower the baseline when fixes land.
- **Incremental analysis and caching:** analyze changed files and dependents in pull requests; run whole-program analyses nightly.
- **Result interchange:** export findings in **SARIF** (Static Analysis Results Interchange Format, an OASIS standard) so different tools feed one dashboard, pull-request annotations, and audit archive.
- **Suppression policy:** every suppression carries a reason, an owner, and a review date; blanket or file-wide suppressions need explicit approval.
- **Reproducibility:** pin analyzer versions and configurations in version control, because upgrades change results.

#### 11.4 Managing False Positives and False Negatives

**Example:** a pilot seeds 50 known defects into a module. The tool reports 50 alarms of which 40 correspond to seeded defects. Then $TP = 40$, $FP = 10$, and $FN = 10$, giving precision $= 40/50 = 0.8$ and recall $= 40/50 = 0.8$. Public benchmark suites such as the NIST Software Assurance Reference Dataset (including the Juliet test cases) can supplement such pilots, but they may not reflect your code style, so seeded defects from your own codebase are more representative.

Triage cost matters: $T_{triage} = N_{alarms} \cdot t_{avg}$. With 500 alarms at 10 minutes each, $T_{triage} = 5000$ minutes, about 83 hours. Alarm fatigue (reviewers ignoring reports) is a practical failure mode, so tune rule sets to the defect classes that matter and suppress or fix noise promptly.

Techniques to reduce false positives without hiding real defects:

- Provide accurate **input ranges** and contracts for sound analyzers (sensor ranges, protocol limits).
- Add **models or stubs** for library, HAL, and assembly functions the analyzer cannot see.
- Use **annotations** (Section 7.8) and explicit checks instead of comments.
- Refactor code patterns that confuse analyzers when it also improves readability (for example, replace pointer arithmetic with indexed access).
- Apply **path-specific suppression** with justification, not global disabling.

Techniques to reduce false negatives: combine tools with different techniques, add project-specific rules for known local hazards, use sanitizers and fuzzing on host builds, and review code for properties tools cannot decide.

---

### 12. Static Analysis Across CPS Artifacts

| Artifact | Analysis |
| --- | --- |
| Embedded C/C++ firmware | As described above; target-accurate configuration; MISRA C and CERT C rule sets where adopted |
| Rust firmware | Compiler lints, Clippy, `unsafe` audits, `cargo-audit`, Miri and Kani for critical code |
| PLC programs (IEC 61131-3) | IDE static analysis for unused variables, type misuse, division by zero, array bounds, loop constructs; model checking of control logic with tools such as PLCverif |
| Model-based design | Model-level checks (modeling guideline conformance, design-error detection) plus abstract interpretation of generated code |
| Devicetree, linker scripts, memory maps | Schema validation, overlap and alignment checks, region-size budgets in the build |
| Build and CI scripts | ShellCheck, CMake linting, reproducible-build checks |
| Container images and OS packages (edge gateways) | Image scanners, Dockerfile linters, SBOM generation and vulnerability matching |
| Third-party binaries and blobs | Composition analysis, symbol and strings inspection, SBOM entries, contract requirements for supplier evidence |
| Secrets in repositories | Secret scanners to catch keys and passwords before release |

#### 12.1 Dynamic Complements on Host Builds

Sanitizers require runtime support that bare-metal targets lack, so a common approach builds portable code (parsers, state machines, control algorithms) against **mocked hardware abstraction interfaces** on a host machine and runs unit tests and fuzzers with sanitizers:

```bash
cc -std=c11 -O1 -g -fsanitize=address,undefined -fno-omit-frame-pointer \
   tests/parser_test.c src/parser.c -o parser_test && ./parser_test
```

For target builds, undefined-behavior checks in trap mode (for example `-fsanitize=undefined` with trap-on-error options, whose exact spelling varies by compiler version) can convert some undefined behavior into immediate faults in test builds; consider code size and timing effects before using them on the target.

---

### 13. Standards and Regulatory Context (Verify Current Editions)

| Framework | Relevance |
| --- | --- |
| ISO 26262 (road vehicles) | Software unit verification methods include static code analysis and, at higher integrity levels, analyses based on abstract interpretation; tool use is subject to tool confidence requirements |
| IEC 61508 (functional safety) | Recommends static analysis and verification techniques scaled by safety integrity level; tools are classified by their potential to introduce or miss errors |
| DO-178C with DO-333 and DO-330 | Code review and analysis objectives; formal methods supplement allows formal analysis to satisfy some verification objectives; tool qualification guidance |
| IEC 62304 (medical) and EN 50128 (rail) | Verification activities where static analysis is a typical means |
| IEC 62443-4-1 (industrial security lifecycle) and NIST SP 800-218 (SSDF) | Secure implementation and code review or analysis practices |
| MISRA C, CERT C | Rule sets enforced largely through static analyzers (a safety-oriented and a security-oriented C guideline set, respectively) |

Two process points apply broadly: **tool qualification** (establishing confidence that the analyzer does not miss defects it is relied on to find, or introduce errors) and **traceability of evidence** (tool version, configuration, result archive, dispositions for each finding). Static analysis results are evidence within a safety or security argument, not a certificate by themselves.

---

### 14. Adoption Roadmap

| Level | Practices |
| --- | --- |
| 0 - Ad hoc | No automated checks; reliance on testing and review |
| 1 - Baseline hygiene | Strict compiler warnings as errors; automatic formatter; version-controlled build flags |
| 2 - Automated linting | clang-tidy/Cppcheck in CI; compilation database; suppression policy; pull-request feedback |
| 3 - Managed quality | Deeper analyzers (path-sensitive, commercial rule packs); quality gates on new code; metrics dashboards; SARIF archive; triage workflow; host-side tests with sanitizers and fuzzing for parsers |
| 4 - Assurance-grade | Sound analysis or formal proof for critical modules; qualified tools; architecture conformance checks; WCET and stack analysis; audit-ready evidence pipeline |

Step-by-step introduction on an existing codebase:

1. Establish a reproducible build and compilation database.
2. Turn on warnings, fix or baseline the existing ones.
3. Add one analyzer, configure it for the real target, and record a baseline.
4. Gate *new* findings, then ratchet the baseline down.
5. Add rule packs for the adopted guideline standards and project-specific rules.
6. Add deeper analyses on a nightly schedule and on critical modules.
7. Review thresholds, suppressions, and tool versions periodically.

---

### 15. Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Analyzing with host headers or wrong type sizes | Wrong or missing findings | Compilation database, target and sysroot settings, compatibility headers |
| Running the tool once and ignoring results | No quality improvement | Gates, ownership, triage SLAs |
| Enabling every checker at once | Alarm flood, loss of trust | Start with high-value checks; expand gradually |
| Global suppression of noisy rules | Real defects hidden | Fix root causes; scoped, justified suppressions |
| Treating "no warnings" as "no defects" | False confidence | Combine techniques; remember unsound tools miss defects |
| Silencing warnings with casts | Hidden truncation and sign bugs | Fix types and ranges |
| Relying on `assert` for release-mode checks | Checks vanish under `NDEBUG` | Explicit error handling |
| Over-annotating with `nonnull`/unreachable hints | Optimizer deletes defensive code | Use annotations only with verified callers |
| Metrics used as targets (Goodhart's law) | Code golfed to satisfy the metric | Use metrics as indicators; review holistically |
| Ignoring vendor and generated code | Unanalyzed attack surface | Separate analysis profile, wrappers, supplier evidence |
| Unpinned tool versions | Results change unexpectedly | Pin versions; upgrade deliberately with re-baselining |
| No link between findings and tests | Regressions reappear | Add a regression test for each fixed true positive |
| Skipping configuration variants | Defects in shipped variants missed | Analyze every shipped build configuration |
| Analysis excluded from safety case planning | Late tool qualification problems | Plan tool classification and evidence early |

---

### 16. Checklist

- Is there a reproducible build that produces a compilation database for every shipped configuration?
- Do compiler warnings run at a strict level and fail the build?
- Are analyzers configured for the target compiler, language standard, and type sizes?
- Are rule sets aligned with the adopted coding standards and the project's threat and safety analysis?
- Do quality gates apply to new code, with a baseline and ratchet for legacy code?
- Are suppressions justified, owned, reviewed, and traceable?
- Do critical modules receive deeper analysis (sound analysis, bounded model checking, or proof) and stack/WCET analysis?
- Are sanitizers, unit tests, and fuzzing applied to portable code on host builds?
- Are architecture rules, dependency cycles, and API changes checked automatically?
- Are tool versions, configurations, and results archived (for example as SARIF) with each release?
- Are tool qualification or confidence arguments prepared where a safety standard requires them?
- Is there a regular review of metrics, thresholds, and false-positive rates?

**Conclusion**

Static analysis and code quality management turn ad hoc defect hunting into a systematic, automated discipline. The essential ideas are to choose techniques from the spectrum (warnings, linters, symbolic execution, abstract interpretation, model checking, proof) according to component criticality; to configure analyzers faithfully for the real target build; to combine them with host-side tests, sanitizers, and fuzzing; and to embed results in a pipeline with gates, baselines, triage, and archived evidence. Metrics and architecture checks keep the codebase maintainable across years of change and multiple suppliers. The main trade-offs to manage are soundness versus false positives, depth versus run time, and annotation effort versus guarantee strength, and they are best settled by piloting tools on representative code and measuring their precision, recall, and triage cost.

**Related Topics**

- Coding standards and guideline enforcement (MISRA C, CERT C) with deviation management
- Abstract interpretation tools and proving absence of run-time errors
- Formal verification with contracts (ACSL, SPARK) and bounded model checking
- Sanitizers, fuzzing, and hybrid (concolic) testing of protocol parsers
- Code coverage criteria (statement, branch, MC/DC) and test qualification
- Worst-case execution time analysis and schedulability analysis
- Stack and memory budget analysis, linker map verification
- Tool qualification and confidence levels in functional-safety standards
- Software composition analysis, SBOM, and vulnerability management
- Architecture conformance, modularity metrics, and technical-debt management
- Rust for embedded systems: safety guarantees and `unsafe` auditing
- Continuous integration and hardware-in-the-loop pipelines for firmware