## Static Analysis Tools (clang tidy, cppcheck, Coverity, Polyspace, SonarQube)


### Purpose and Scope

**Static analysis** examines source code, intermediate representations, or binaries without executing them, to detect defects, enforce coding rules, and compute quality metrics. In robotics and automation it is applied to C and C++ firmware, real-time controllers, ROS 2 nodes, drivers, and code generated from models (for example Embedded Coder output), where a latent defect can mean an unsafe motion, a missed deadline, or a corrupted actuator command.

Static analysis complements dynamic testing. It reaches code paths that tests rarely exercise (error handlers, fault branches, rare interleavings) and needs no hardware or simulator, but it cannot observe timing, physical effects, or emergent integration behavior.

| Tool | Origin and licensing | Nature | Typical role |
| --- | --- | --- | --- |
| clang-tidy (with Clang Static Analyzer) | LLVM project, open source | AST-based checks plus symbolic execution | Developer-time linting, modernization, bug patterns, CI gate |
| cppcheck | Open source, with commercial Premium edition | Own parser, data-flow, configurable addons | Lightweight checks that tolerate incomplete builds, MISRA addon, custom addons |
| Coverity | Commercial (vendor branding has changed over time) | Deep interprocedural, path-sensitive defect analysis | Nightly or release deep analysis, security and concurrency defects, enterprise triage |
| Polyspace | Commercial (MathWorks) | Bug Finder (defect checkers) and Code Prover (abstract interpretation) | Run-time error proof for safety-related code, MISRA and CERT compliance, model-based workflows |
| SonarQube | Commercial platform with a free community build | Rule engine plus quality-management server | Quality gates, trend tracking, aggregation of results across a portfolio |

**Key Points**

- The tools sit on a spectrum from fast and shallow (pattern checks) to slow and deep (whole-program dataflow and formal proof). Mature pipelines combine tiers instead of choosing one tool.
- Every analyzer trades precision (few false positives) against recall (few missed defects). No analyzer is both complete and exact for non-trivial properties.
- Static analysis output is only as good as the build information supplied: compiler flags, macros, target data model, and include paths. Wrong configuration is the leading cause of noise and missed findings.
- Findings need triage, suppression governance, and tracking to closure. Without these, adoption collapses under alert fatigue.
- Compliance claims against MISRA, CERT, or AUTOSAR guidelines require configured rule sets, documented deviations, and (for safety standards) tool confidence evidence. A clean run is not by itself a compliance statement.
- Tool features, check names, option spellings, and edition matrices change between releases. Pin versions and verify against the documentation of the release in use.

### Theoretical Foundations

#### Why Perfect Analysis Is Impossible

By Rice's theorem, any non-trivial semantic property of programs (for example "this pointer is never null here") is undecidable in general. Practical analyzers therefore approximate, and every tool makes a choice between:

- **Over-approximation (sound for the property):** report or prove every possible violation, accepting false alarms
- **Under-approximation (bug finding):** report only defects found along explored paths, accepting missed defects

#### Precision and Recall

Let $D$ be the set of real defects and $R$ the set of reported findings.

$$\text{precision} = \frac{|R \cap D|}{|R|}, \qquad \text{recall} = \frac{|R \cap D|}{|D|}$$

A *sound* analyzer for a defect class (relative to its stated assumptions) has recall of 1 for that class, at the cost of lower precision. Bug finders typically have high precision on what they report and recall below 1. Vendor-published false-positive rates exist but depend heavily on code style, configuration, and benchmark, so [Inference] they should not be extrapolated to a specific code base without a pilot.

#### Analysis Techniques

| Technique | Idea | Strengths | Limits | Typical tools |
| --- | --- | --- | --- | --- |
| Lexical / token matching | Pattern search on tokens | Very fast, no build needed | Cannot see types or semantics | cppcheck simple checks, regex rules |
| AST pattern matching | Match syntax-tree shapes with type information | Precise for style and API-misuse rules | Local, no path reasoning | clang-tidy checks, Sonar rule engine |
| Control-flow and data-flow analysis | Propagate facts along the control-flow graph | Finds uninitialized use, dead stores, unreachable code | Needs sound modeling of aliasing and calls | cppcheck, Clang analyzer, Coverity |
| Symbolic execution | Explore paths with symbolic values and path constraints | Path-specific defects with witness paths | Path explosion, bounded depth | Clang Static Analyzer, Coverity (path-sensitive) |
| Abstract interpretation | Compute over-approximating abstract states (for example value intervals) | Can prove absence of run-time errors | Orange (unproven) results from over-approximation | Polyspace Code Prover |
| Interprocedural summaries | Summarize each function's effects and reuse at call sites | Scales to large code bases | Summary precision limits | Coverity, Polyspace |
| Taint analysis | Track untrusted data to sensitive sinks | Security flaws in input handling | Requires source/sink models | Coverity, Sonar security rules, Clang taint checkers |
| Metrics and clone detection | Count and compare structures | Maintainability tracking | Indicators, not defects | SonarQube, Polyspace |

**Abstract interpretation example.** Suppose analysis infers $x \in [0, 100]$ and $y \in [1, 10]$ at a division site. The interval domain proves $y \neq 0$, so `x / y` is classified as safe. If $y \in [0, 10]$, the analyzer cannot prove safety and flags the operation as unproven. This is a possible defect, not a confirmed one.

#### Engine Pipeline

```mermaid
flowchart LR
    SRC["Source files and build commands"] --> PRE["Preprocess and parse"]
    PRE --> IR["AST / intermediate representation"]
    IR --> CFG["Control-flow graph and call graph"]
    CFG --> ANA["Analysis: dataflow, symbolic, abstract interpretation"]
    ANA --> RAW["Raw findings with paths and evidence"]
    RAW --> FLT["Filtering: suppressions, severity, baselines"]
    FLT --> OUT["Reports: console, SARIF, XML, dashboard"]
    OUT --> TRI["Triage and fix"]
    TRI --> SRC
```

#### Static Metrics Often Reported

Cyclomatic complexity of a function with control-flow graph of $E$ edges, $N$ nodes, and $P$ connected components is

$$M = E - N + 2P$$

Commonly cited guidance suggests limiting $M$ per function (values around 10 to 15 appear in many coding standards), but thresholds are conventions and should be set per project, and tool-specific measures such as cognitive complexity are defined differently.

### Defect Classes and Tool Fit in Robotics and Automation

| Defect class | Robotics example | Detection approach | Tool strengths |
| --- | --- | --- | --- |
| Null or invalid pointer dereference | Unchecked result of a sensor-driver lookup | Path-sensitive dataflow | Coverity, Clang analyzer, Polyspace, cppcheck |
| Uninitialized variable | Control state read before first assignment | Dataflow | All five (Sonar for C/C++ in supporting editions) |
| Buffer and array overflow | Joint table indexed with `<=` instead of `<` | Value-range analysis | Polyspace (proof), Coverity, cppcheck, Clang analyzer |
| Integer overflow and conversion | Encoder count wraparound, signed shift | Range analysis, rule checks | Polyspace Code Prover (strong), clang-tidy `bugprone-*`, MISRA rule checkers |
| Division by zero | Gain computed from a zero span | Range analysis | Polyspace, Clang analyzer, Coverity |
| Resource leaks | Unclosed file descriptors, unreleased handles | Path analysis with resource models | Coverity, Clang analyzer, cppcheck |
| Use after free / move | Dangling pointer to a message buffer | Lifetime tracking | Clang analyzer, clang-tidy `bugprone-use-after-move`, Coverity |
| Data races and lock misuse | ISR and control loop sharing state | Lock-set and concurrency models | Coverity, Polyspace (with task/interrupt configuration), Clang thread-safety analysis with annotations |
| Dead and unreachable code | Fault branch that can never execute | Reachability | Polyspace (gray code), cppcheck, Sonar |
| Standards violations | Unions, casts between pointer types | Rule checkers | Polyspace, Coverity, cppcheck Premium, Sonar (partial), clang-tidy (no MISRA rule set) |
| Security flaws | Unvalidated network input to a command parser | Taint analysis | Coverity, Sonar security rules |
| Real-time hazards | Dynamic allocation or blocking call in a control loop | Rules, custom checks, function-effect analysis | Custom clang-tidy or cppcheck checks; Clang function effects (version-dependent) |
| Unit and frame mismatches | Degrees passed where radians expected | Type-level enforcement | Mostly beyond generic analyzers. Strong types (for example a units library) make the compiler enforce it |

Static analyzers catch language-level faults. Domain-level faults such as wrong frame conventions, wrong physical constants, or incorrect control laws need design review, simulation, and testing.

### Tool Landscape at a Glance

| Dimension | clang-tidy | cppcheck | Coverity | Polyspace | SonarQube |
| --- | --- | --- | --- | --- | --- |
| Languages (C/C++ focus) | C, C++, Objective-C | C, C++ | Many languages including C and C++ | C and C++ | Many languages. C/C++ analysis availability depends on edition [Unverified: verify the current matrix] |
| Parser | Real Clang front end | Own parser, tolerant of unresolved includes | Compiler-emulating capture | Own front end with compiler emulation settings | CFamily analyzer using compile commands |
| Needs successful build info | Yes (compilation database) | Optional | Yes (build capture) | Source, includes, target settings | Yes (compilation database) |
| Interprocedural depth | Within translation unit by default. Cross-translation-unit is experimental or via wrappers | Whole-program checks for some rules | Whole-program summaries | Whole-program, sound in Code Prover | Per rule, mostly within translation unit |
| Soundness goal | Bug finding | Bug finding | Bug finding with high precision targets | Code Prover aims at soundness for run-time errors under its assumptions | Rule matching and bug finding |
| Standards coverage | Core Guidelines, CERT, partial others. No MISRA rule set | MISRA addon (limited), CERT addon. Premium extends coverage | MISRA, CERT, AUTOSAR, CWE and others via configuration | MISRA C and C++, AUTOSAR C++14, CERT C/C++, ISO/IEC TS 17961, CWE | Partial coverage of several standards |
| Safety qualification material | None from the project | Premium offers vendor materials [Unverified: check scope] | Vendor-published materials. Verify scope and version | Qualification kits available. Verify scope and version | Not positioned as a safety-qualified tool |
| Result management | Text, YAML fixes, wrappers (CodeChecker) | Text, XML, templates | Coverity Connect server, triage workflow | Desktop review, web access server | Web dashboard, quality gates |
| Cost model | Free | Free core, paid Premium | Licensed | Licensed | Free community build, paid editions |
| Typical runtime | Seconds to minutes | Seconds to minutes | Minutes to hours | Minutes to many hours for Code Prover | Scanner time plus server processing |

The comparison reflects general characteristics. Vendor offerings, edition boundaries, and certification scope change, so confirm against current vendor documentation before procurement or compliance reliance.

### clang-tidy and the Clang Static Analyzer

#### How It Works

clang-tidy is a Clang-based linter. Its checks are implemented as AST matchers or preprocessor callbacks and run against a real parse of each translation unit with exact types and macros. The **Clang Static Analyzer (CSA)** is a separate symbolic-execution engine whose checkers are exposed in clang-tidy under the `clang-analyzer-*` prefix. Many checks provide automatic fix-its.

Check families (non-exhaustive): `bugprone-*`, `cert-*`, `clang-analyzer-*`, `concurrency-*`, `cppcoreguidelines-*`, `google-*`, `hicpp-*`, `misc-*`, `modernize-*`, `performance-*`, `portability-*`, `readability-*`, and checks for specific libraries or platforms. The set varies by LLVM version, so list the checks of the installed binary with `clang-tidy --list-checks`.

#### Setup

clang-tidy needs a **compilation database** (`compile_commands.json`) so each file is analyzed with its real flags.

```bash
cmake -S . -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
clang-tidy -p build src/joint_limiter.cpp
clang-tidy -p build --list-checks
clang-tidy -p build --export-fixes=fixes.yaml src/*.cpp
```

CMake can also invoke it during the build, at the cost of slower builds:

```cmake
set(CMAKE_CXX_CLANG_TIDY clang-tidy;--warnings-as-errors=bugprone-*,clang-analyzer-*)
```

#### Configuration

Place a `.clang-tidy` file at the repository root. Configuration is inherited from parent directories, so subdirectories (for example third-party or generated code) can relax or disable checks.

```yaml
---
Checks: >
  -*,
  bugprone-*,
  cert-*,
  clang-analyzer-*,
  concurrency-*,
  cppcoreguidelines-init-variables,
  cppcoreguidelines-pro-type-cstyle-cast,
  misc-*,
  performance-*,
  readability-function-cognitive-complexity,
  -bugprone-easily-swappable-parameters,
  -misc-non-private-member-variables-in-classes
WarningsAsErrors: 'bugprone-*,cert-*,clang-analyzer-*'
HeaderFilterRegex: '^(src|include)/.*'
CheckOptions:
  - key: readability-function-cognitive-complexity.Threshold
    value: '15'
```

Starting from `-*` and enabling named groups makes the active set explicit and reviewable. `HeaderFilterRegex` limits diagnostics to project headers, which keeps system and third-party headers out of reports.

#### Example

```cpp
// joint_limiter.cpp
#include <cstdint>

struct JointState { double position; double velocity; };

int select_mode(int mode) {
    int status;
    if (mode == 1) {
        status = 0;
    } else if (mode == 2) {
        status = 1;
    }
    return status;
}

double scale(const JointState* js, int32_t counts) {
    return js->position * counts;
}

void run_cycle() {
    scale(nullptr, 5);
}
```

**Output**

Illustrative output. Exact message text, columns, and check names vary by version.

```text
joint_limiter.cpp:7:9: warning: variable 'status' is not initialized [cppcoreguidelines-init-variables]
    int status;
        ^
                = 0
joint_limiter.cpp:13:5: warning: Undefined or garbage value returned to caller [clang-analyzer-core.uninitialized.UndefReturn]
    return status;
    ^~~~~~~~~~~~~
joint_limiter.cpp:17:12: warning: Access to field 'position' results in a dereference of a null pointer (loaded from variable 'js') [clang-analyzer-core.NullDereference]
    return js->position * counts;
           ^~
```

The first finding is a local AST rule. The second and third come from the symbolic-execution engine, which follows paths (for the third, the path in which `nullptr` is passed to `scale`).

#### Suppression

```cpp
int value = legacy_call();  // NOLINT(bugprone-narrowing-conversions)

// NOLINTNEXTLINE(cppcoreguidelines-pro-type-cstyle-cast)
auto* reg = (volatile uint32_t*)0x40021000u;

// NOLINTBEGIN(bugprone-*)
// ... block with justified deviations ...
// NOLINTEND(bugprone-*)
```

A bare `// NOLINT` silences every check on the line, so require named checks plus a justification comment. `NOLINTBEGIN` and `NOLINTEND` are available in newer releases only.

#### Cross-Compilation Caveats

A compilation database produced for `arm-none-eabi-gcc` contains GCC-specific flags that Clang may reject. Typical remedies:

- Pass the target explicitly: `--extra-arg=--target=<triple>`
- Point to the sysroot or system include paths: `--extra-arg=--sysroot=<path>` or `-isystem` entries
- Suppress unknown-flag errors: `--extra-arg=-Wno-unknown-warning-option`
- Strip unsupported flags from a copy of the database with a small script
- Keep the data model consistent with the real target (pointer size, `long` width), since analysis conclusions depend on it

#### Custom Checks and Prototyping

`clang-query` evaluates AST matchers interactively, which is a fast way to prototype project-specific rules (for example, "no `new` expression inside the control step"):

```bash
clang-query -p build src/controller.cpp \
  -c 'match cxxNewExpr(hasAncestor(functionDecl(hasName("control_step"))))'
```

Production-grade custom checks are written in C++ against the LLVM version in use as out-of-tree clang-tidy checks, and need rebuilding when LLVM changes. For teams without LLVM expertise, cppcheck Python addons (below) are a lower-effort route.

#### Related Clang Facilities

| Facility | Purpose | Note |
| --- | --- | --- |
| Thread-safety analysis (`-Wthread-safety`) | Compile-time checking of lock discipline using annotations such as `GUARDED_BY` and `REQUIRES` | Requires annotating the code |
| Function effect analysis (`[[clang::nonblocking]]`, `[[clang::nonallocating]]`) | Statically flags blocking or allocating calls reachable from marked functions | Available in newer Clang releases only, and relevant to real-time control loops [Unverified: verify availability and diagnostics in the installed version] |
| CodeChecker (open source, separate project) | Wraps CSA and clang-tidy with a database, web triage UI, and cross-translation-unit analysis support | Adds result management that clang-tidy lacks |

### cppcheck

#### How It Works

cppcheck uses its own parser and simplified preprocessing, and enumerates preprocessor configurations (combinations of `#ifdef` branches) automatically. It therefore works on code that does not fully compile, which is useful for legacy or vendor-SDK-heavy code, at the price of less exact type information than Clang. It performs value-flow analysis, so its array-bounds, null-pointer, and uninitialized-variable checks are usually its strongest. It targets low false-positive rates and deliberately avoids reporting uncertain findings unless `--inconclusive` is given.

#### Invocation

```bash
cppcheck --project=build/compile_commands.json \
         --enable=warning,performance,portability \
         --inline-suppr \
         --error-exitcode=1 \
         --cppcheck-build-dir=build/cppcheck \
         --suppress=missingIncludeSystem \
         --xml --xml-version=2 \
         -j 4 2> cppcheck.xml
```

| Option | Purpose |
| --- | --- |
| `--project=` | Use a compilation database or project file for exact defines and includes |
| `--enable=` | Enable categories beyond errors: `warning`, `style`, `performance`, `portability`, `information`, `unusedFunction`, `all` |
| `--check-level=` | Select analysis depth (for example `exhaustive`) in newer releases |
| `--std=`, `--platform=` | Language standard and target data model (for example `unix32`, `unix64`, or a custom platform file) |
| `-D`, `-U`, `--max-configs=` | Control preprocessor configuration enumeration |
| `--library=` | Load library configuration files describing external functions (allocation, noreturn, ranges) |
| `--cppcheck-build-dir=` | Cache and enable incremental and whole-program analysis such as `unusedFunction` |
| `--inline-suppr` | Allow suppression comments in source |
| `--suppressions-list=` | Central suppression file |
| `--addon=` | Run Python addons (MISRA, CERT, naming, custom) |
| `--error-exitcode=` | Non-zero exit when findings exist, for CI |

#### Example

```c
// scan_table.c
#include <stdint.h>
#include <stdlib.h>

#define N_AXES 8

static int32_t offsets[N_AXES];

void clear_offsets(void) {
    for (int i = 0; i <= N_AXES; i++) {
        offsets[i] = 0;
    }
}

int32_t* make_log(size_t n) {
    int32_t* p = malloc(n * sizeof(int32_t));
    p[0] = 0;
    return p;
}
```

**Output**

Illustrative output. Message text and columns vary by version.

```text
scan_table.c:11:16: error: Array 'offsets[8]' accessed at index 8, which is out of bounds. [arrayIndexOutOfBounds]
        offsets[i] = 0;
               ^
scan_table.c:17:5: warning: If memory allocation fails, then there is a possible null pointer dereference: p [nullPointerOutOfMemory]
    p[0] = 0;
    ^
```

#### Suppression

```c
// cppcheck-suppress arrayIndexOutOfBounds
offsets[i] = 0;
```

```text
# suppressions.txt (central list)
missingIncludeSystem
unusedFunction:src/plugin_api.c
*:third_party/*
```

#### MISRA and Other Addons

Addons are Python scripts operating on cppcheck's dump files. The bundled `misra.py` addon requires the user to supply the licensed MISRA rule text file separately, and the open-source addon covers only a subset of rules, so it supports development-time checking but is not by itself evidence of full compliance. The commercial Premium edition expands standards coverage [Unverified: confirm covered standards and versions with the vendor].

```json
{
  "script": "misra.py",
  "args": ["--rule-texts=misra_rules.txt"]
}
```

```bash
cppcheck --addon=misra.json --project=build/compile_commands.json
```

Other bundled addons include CERT checks, thread-safety, and naming-convention checks. Availability varies by release.

#### Custom Addon Example: Forbid Heap and I/O Calls in Interrupt Handlers

```python
#!/usr/bin/env python3
# isr_check.py -- run with: cppcheck --addon=isr_check.py src/
import sys
import cppcheckdata

FORBIDDEN = {"malloc", "calloc", "realloc", "free", "printf"}


def check(cfg):
    for scope in cfg.scopes:
        if scope.type != "Function" or scope.function is None:
            continue
        name = scope.function.name or ""
        if not name.endswith("_isr"):
            continue
        tok = scope.bodyStart
        while tok is not None and tok != scope.bodyEnd:
            if tok.str in FORBIDDEN and tok.next is not None and tok.next.str == "(":
                cppcheckdata.reportError(
                    tok, "error",
                    f"'{tok.str}' called inside interrupt handler '{name}'",
                    "isr_check", "isrForbiddenCall")
            tok = tok.next


for dumpfile in sys.argv[1:]:
    data = cppcheckdata.parsedump(dumpfile)
    for cfg in data.iterconfigurations():
        check(cfg)
```

This is a name-based token check, not a call-graph analysis, so it misses forbidden calls reached indirectly through helper functions. The `cppcheckdata` API can differ between releases, so verify against the installed version.

### Coverity

#### How It Works

Coverity performs whole-program, interprocedural, path-sensitive analysis. It captures the build to obtain exact compiler invocations, builds an internal representation, computes function summaries, and applies checkers. Its design emphasizes low false-positive rates through path feasibility reasoning, and a server component (Coverity Connect) manages findings across snapshots. It also supports developer-time analysis against a central stream and analysis of non-C languages in the same project. Product names and deployment options (on-premises server versus platform services) have evolved, so verify the current offering.

#### Typical Command-Line Workflow

```bash
# 1. Teach the tool about the compiler (once per toolchain)
cov-configure --compiler arm-none-eabi-gcc --comptype gcc --template

# 2. Capture the build
cov-build --dir idir cmake --build build --clean-first

# 3. Analyze
cov-analyze --dir idir --strip-path "$PWD/" --all --security --concurrency

# 4. Upload to the central server
cov-commit-defects --dir idir \
    --url https://coverity.example.com:8443 \
    --stream robot-controller-main \
    --auth-key-file "$HOME/.coverity/authkey"

# 5. Optional local HTML report
cov-format-errors --dir idir --html-output html
```

Option sets and checker enablement flags differ by release and by license. Consult the installed documentation.

#### Concepts

| Concept | Meaning |
| --- | --- |
| Stream | A named line of analyzed code (for example `robot-controller-main`) that receives snapshots |
| Snapshot | One committed analysis result |
| CID | A persistent defect identifier that follows a defect across snapshots |
| Checker | A detector for a defect type, for example `NULL_RETURNS`, `FORWARD_NULL`, `RESOURCE_LEAK`, `USE_AFTER_FREE`, `UNINIT`, `OVERRUN`, `TAINTED_DATA`, `DEADCODE`, `DATA_RACE` |
| Impact | Vendor-assigned likelihood and consequence category (high, medium, low) |
| Triage state | Classification such as Unclassified, Pending, Bug, Intentional, False Positive, with action tracking and ownership |
| Modeling | User-supplied models of library functions so the analyzer understands allocation, noreturn behavior, and ranges |
| Coding standard configuration | Checker sets for MISRA, CERT, AUTOSAR and similar, enabled through configuration files |

#### Path Evidence

Each finding includes an event trace showing the path: where a value became null, which branch was assumed, and where it was dereferenced. Reviewing the trace is the main triage step. A finding is a false positive when a trace step relies on an infeasible assumption (for example an invariant the analyzer cannot see) and that assumption should be recorded in a model or an annotation, not only suppressed.

#### Suppression

```c
// coverity[forward_null]
use(p->field);
```

Inline comments can silence a checker on the next line, but triage state in the server is the preferred mechanism for review and audit. Inline annotations are invisible to server-side reporting unless the process requires them.

#### Open-Source Option

The vendor has operated a free scan service for open-source projects (Coverity Scan), with its own submission workflow and terms. Check the service's current availability and conditions.

### Polyspace

#### Products

| Product | Method | Purpose |
| --- | --- | --- |
| Polyspace Bug Finder | Defect checkers (dataflow and symbolic-style) plus coding rules | Fast defect detection, MISRA, CERT, AUTOSAR checks, usable in the IDE and CI |
| Polyspace Code Prover | Abstract interpretation | Proves or flags run-time errors per operation: overflow, division by zero, out-of-bounds, null dereference, uninitialized read, non-terminating constructs |
| Polyspace Access | Web-based results sharing and review | Team triage, metrics, ownership |
| Polyspace integration with model-based workflows | Analysis of generated code with link-back to models | Relevant for controllers designed in block-diagram tools |

Product names and bundle compositions change over time.

#### Code Prover Result Classification

Code Prover colors each potentially failing operation in the source:

| Color | Meaning |
| --- | --- |
| Green | Proven free of the checked run-time error under the analysis assumptions |
| Red | The operation fails on every execution that reaches it (a definite defect on reachable paths) |
| Gray | Unreachable code |
| Orange | Unproven: the analysis cannot show absence or presence of the error |

A common summary metric is **selectivity** (also called proven percentage):

$$\text{selectivity} = \frac{N_{\text{green}} + N_{\text{red}} + N_{\text{gray}}}{N_{\text{total checks}}} \times 100\%$$

Higher selectivity means fewer items to review manually. Orange items are neither bugs nor proofs. Each needs review, a code change that lets the analyzer prove safety (for example an explicit range check), or a justified annotation.

**Example**

```c
#include <stdint.h>

int32_t compute_gain(int32_t counts, int32_t span) {
    return counts / span;
}
```

- If the analysis cannot bound `span` away from zero (library code analyzed without callers), the division is orange.
- If all analyzed callers pass `span` within $[1, 100]$, the division becomes green for that context.
- If a reachable call passes `0`, the division is red.

A guard such as `if (span == 0) { return 0; }` makes the operation provably safe and also forces the code to define what happens in the fault case.

#### Assumptions Matter

Code Prover proofs hold relative to its stated assumptions. For library or partial code, it generates a `main` that calls functions with inputs constrained by configuration, and the environment (hardware registers, volatile reads, interrupts) must be modeled with constraints. Proofs inherit the correctness of those constraints, so document them and review them as part of the safety case. Over-wide input assumptions yield many orange results. Over-narrow assumptions yield false greens.

#### Typical Command-Line Usage

Executable names and option spellings vary by release. This is a shape, not a literal template.

```bash
polyspace-code-prover-nodesktop \
  -prog robot_ctrl \
  -lang C \
  -target <target-from-documentation> \
  -I include \
  -D NDEBUG \
  -sources src/gain.c,src/limiter.c \
  -main-generator \
  -misra3 mandatory-required \
  -results-dir results/robot_ctrl
```

Bug Finder is invoked analogously with its own executable. Target, compiler, and OS settings must match the real processor and toolchain (data model, alignment, endianness), or findings will not transfer to the deployed binary.

#### Concurrency and Interrupts

Configuring tasks, interrupts, and critical sections lets the analysis check shared-data access and lock behavior across them. Configuration options exist in both products and differ by release. Incorrect or missing task and interrupt configuration leads to missed or spurious data-race findings.

#### Annotations

```c
/* polyspace <family>:<checker> [<status>:<severity>] "<justification>" */
```

The family and checker identifiers, and accepted status values, are defined in the product documentation for the installed release. A justification string is part of the annotation and should state the reason and reference an approved deviation where applicable.

### SonarQube

#### What It Is

SonarQube is a server-based **code quality management platform**. Analyzers (scanner plus language plugins) send results to a server that stores issues, computes metrics, evaluates quality gates, and tracks history. It is less a single analysis engine than a workflow and governance layer, and it can also import results from external analyzers.

#### Architecture

```mermaid
flowchart LR
    DEV["Developer / CI"] --> SC["sonar-scanner + CFamily analyzer"]
    CDB["compile_commands.json"] --> SC
    COV["Coverage reports"] --> SC
    EXT["External issue reports"] --> SC
    SC --> CE["Server: compute engine"]
    CE --> DB["Database"]
    CE --> IDX["Search index"]
    DB --> WEB["Web UI and API"]
    IDX --> WEB
    WEB --> QG["Quality gate result"]
    QG --> CI["CI pass / fail"]
```

#### Key Concepts

| Concept | Meaning |
| --- | --- |
| Rule and quality profile | A rule is a check. A quality profile is the activated rule set for a language |
| Issue | A rule violation, categorized by software quality (security, reliability, maintainability) and severity. Terminology (bug, vulnerability, code smell versus newer quality and attribute labels) has changed across versions |
| Security hotspot | Security-sensitive code needing human review rather than an automatic verdict |
| New code period | Reference point (version, date, or branch) defining which code counts as new |
| Quality gate | A pass/fail set of conditions, typically evaluated on new code, for example no new issues above a severity, minimum coverage on new code, duplication limit |
| Technical debt | Estimated remediation effort derived from rule remediation functions |
| Branch and pull request analysis | Per-branch results and PR decoration, available in some editions |

Default quality gate conditions and metric names differ between versions. Check the installed version.

#### C and C++ Scanning

C and C++ analysis availability depends on edition and version [Unverified: confirm the current edition matrix before planning]. The CFamily analyzer needs exact compile commands, typically from a compilation database.

```properties
# sonar-project.properties
sonar.projectKey=robot-controller
sonar.sources=src
sonar.tests=test
sonar.cfamily.compile-commands=build/compile_commands.json
sonar.cfamily.threads=4
sonar.qualitygate.wait=true
```

```bash
sonar-scanner \
  -Dsonar.host.url="${SONAR_HOST_URL}" \
  -Dsonar.token="${SONAR_TOKEN}"
```

Older releases used `sonar.login` instead of `sonar.token`, and older C/C++ workflows used a build wrapper in place of a compilation database. `sonar.qualitygate.wait=true` makes the scanner block until the gate is evaluated and return a failure exit code if it fails.

#### Coverage and External Issues

SonarQube does not run tests. It imports coverage reports in supported formats (generic coverage XML, or gcov-based inputs for C and C++ with version-specific property names). It can import issues from other analyzers via a generic external-issue format, which lets clang-tidy, cppcheck, or Polyspace results appear in the same dashboard. External issues are reported as produced and are not re-analyzed by Sonar.

```properties
sonar.externalIssuesReportPaths=reports/clang-tidy-sonar.json,reports/cppcheck-sonar.json
```

Converting tool output into the generic format typically needs a small script or an existing community converter. A community-maintained C++ plugin that ingests several analyzers' reports exists as an alternative to commercial C++ analysis [Unverified: verify compatibility with the target server version].

#### Strengths and Limits

| Strengths | Limits |
| --- | --- |
| Quality gates on new code encourage "clean as you code" adoption without fixing legacy backlog first | Deep defect detection for C/C++ is narrower than dedicated deep analyzers |
| Trend history, ownership, and portfolio-level views | Standards coverage is partial, so it is not a substitute for a dedicated compliance checker when claiming conformance |
| Unified view of multiple languages (C++ firmware, Python tooling, JavaScript UIs) | Requires server operation and maintenance |
| Imports external analyzer results | Imported findings depend on the quality of conversion |

### Coding Standards and Compliance

| Standard | Scope | Notes |
| --- | --- | --- |
| MISRA C (2012 and later editions and amendments) | C for critical systems | Guidelines classified mandatory, required, advisory, and as decidable or undecidable |
| MISRA C++ (2008, and the 2023 edition) | C++ for critical systems | The 2023 edition consolidates earlier C++ guidance. Verify which edition a tool supports |
| AUTOSAR C++14 guidelines | C++14 in automotive | Superseded in practice by the later MISRA C++ edition for new work |
| CERT C and CERT C++ | Secure coding rules | Orientation toward security and undefined behavior |
| CWE | Weakness taxonomy | Used to label findings, not a coding standard |
| C++ Core Guidelines | Modern C++ best practices | Partly enforced by clang-tidy |
| Power of Ten (JPL) | Ten simple rules for safety-critical C | Easily enforced by simple checks |

**Rule text and licensing.** Standard documents are copyrighted. Tools reference rule identifiers and generally require the user to hold a license for the full text.

**Decidability.** A rule is *decidable* if a tool can determine compliance for every program, and *undecidable* otherwise. Tools approximate undecidable rules, so reports for those rules can contain both false positives and missed violations.

#### Compliance Process

A defensible compliance statement involves more than a clean report:

1. Declare the standard, edition, and the guideline categories claimed.
2. Define a **guideline enforcement plan**: which tool checks which rule, and which rules are covered by review or other means because no tool checks them completely.
3. Configure the tools accordingly and record the configuration with the results.
4. Handle violations through a **deviation process**: justification, risk assessment, scope, approver, and review date.
5. Produce a **compliance summary** listing rule status, deviations, and the tool versions used.

MISRA publishes a dedicated document on compliance procedures. Follow its edition and terminology if claiming MISRA compliance.

**Example: deviation record**

```yaml
- id: DEV-0042
  guideline: "MISRA C:2012 Rule 11.3"
  location: "src/drivers/can_regs.c: can_rx_isr"
  description: "Cast from integer address constant to pointer to volatile register struct"
  justification: "Memory-mapped peripheral access defined by the device reference manual"
  risk_assessment: "Address constants reviewed against the device memory map. Alignment guaranteed by linker script"
  scope: "Single occurrence, register access wrapper only"
  approver: "software-safety-lead"
  review_date: "2026-12-31"
  tool_suppression: "/* polyspace MISRA2012:11.3 [Justified:Low] \"DEV-0042\" */"
```

Referencing the deviation ID inside the suppression comment links the code to the record and makes both directions auditable.

### Embedded and Robotics-Specific Configuration

#### Target and Toolchain Fidelity

| Concern | Practice |
| --- | --- |
| Data model | Set pointer size, `int` and `long` widths, endianness, and `char` signedness to match the target in every tool |
| Compiler extensions | Provide definitions or stubs for attributes, inline assembly, and pragmas the analyzer does not understand |
| Vendor SDKs and HALs | Include real headers, and exclude vendor sources from defect reporting while still analyzing calls into them |
| Library semantics | Describe allocation, noreturn, and range behavior of external functions (cppcheck library files, Coverity models, Polyspace stubs) |
| Preprocessor configurations | Analyze the configurations that ship (release flags such as `NDEBUG`), not only debug builds. Behavior of `assert` differs between them |
| Generated code | Analyze it if it ships, but apply a distinct rule profile and fix the generator or model where possible |
| Third-party code | Exclude from reporting with path filters, but keep it in scope for analysis that needs its definitions |

#### Interrupts, Tasks, and Shared State

Embedded control software mixes interrupt handlers, periodic tasks, and background loops. Defects such as unprotected shared variables and priority inversion do not appear in single-threaded analysis. Where a tool supports it, describe tasks, interrupts, and critical-section primitives so the analyzer can reason about interleavings. Otherwise combine static checks of lock discipline (annotations plus compiler analysis) with review and dynamic tools.

#### Real-Time Constraints

Generic analyzers do not know your deadline budget, but they can enforce structural properties that support it:

- No dynamic allocation after initialization (custom check, allocator wrappers, or function-effect annotations)
- No blocking calls or unbounded loops in control-loop functions (custom rules, review of call graphs)
- No recursion, and bounded loop iteration where the safety standard demands it (rule checkers, Polyspace non-termination checks)
- Static worst-case stack usage as a separate analysis (compiler or linker tooling and dedicated timing and stack tools)

Static analysis can reduce the risk of missed deadlines but does not establish timing, which needs measurement and, where required, worst-case execution time analysis.

#### ROS 2 Projects

ROS 2 packages commonly run linters through the ament lint packages as part of `colcon test`:

```xml
<!-- package.xml -->
<test_depend>ament_lint_auto</test_depend>
<test_depend>ament_lint_common</test_depend>
```

```cmake
# CMakeLists.txt
if(BUILD_TESTING)
  find_package(ament_lint_auto REQUIRED)
  ament_lint_auto_find_test_dependencies()
endif()
```

The common lint set typically includes cppcheck, cpplint, and format and copyright checkers. `ament_clang_tidy` is a separate package that must be added explicitly. Defaults and package contents vary by ROS 2 distribution, so check the documentation for the distribution in use.

Useful clang-tidy checks for ROS 2 code include those targeting use-after-move (`bugprone-use-after-move`), dangling handles, unnecessary value parameters in callbacks, mutable globals, and thread-unsafe library calls (`concurrency-mt-unsafe`).

### Integration into Development Pipelines

#### Tiered Strategy

```mermaid
flowchart TD
    A["Editor / pre-commit: clang-tidy subset, format"] --> B["Pull request: fast tier (clang-tidy, cppcheck) on changed code"]
    B --> C{"New findings above threshold?"}
    C -->|"yes"| D["Block merge, fix or justify"]
    C -->|"no"| E["Merge"]
    E --> F["Nightly: deep tier (Coverity or Polyspace, full code base)"]
    F --> G["Dashboard and triage queue (SonarQube, Connect, Access)"]
    G --> H["Release gate: compliance report, open findings, deviations"]
    D --> B
    H --> I["Release"]
```

| Tier | Trigger | Content | Target duration |
| --- | --- | --- | --- |
| Local | Editor, pre-commit | Fast subset, auto-fixes | Seconds |
| PR gate | Every pull request | clang-tidy and cppcheck on changed files or modules, new-findings gate | Minutes |
| Deep nightly | Scheduled | Interprocedural analyzers on the whole code base | Hours |
| Release gate | Release candidate | Full analysis, compliance checks, deviation review, evidence archive | Hours |

#### Example CI Job (Fast Tier)

```yaml
name: static-analysis
on: [pull_request]
jobs:
  fast-tier:
    runs-on: ubuntu-latest
    steps:
      - uses: actions/checkout@v4
      - name: Install tools (pin versions in real pipelines)
        run: sudo apt-get update && sudo apt-get install -y clang-tidy cppcheck cmake ninja-build
      - name: Configure
        run: cmake -S . -B build -G Ninja -DCMAKE_EXPORT_COMPILE_COMMANDS=ON
      - name: clang-tidy
        run: |
          find src -name '*.cpp' -print0 | \
            xargs -0 -n1 -P4 clang-tidy -p build --warnings-as-errors='bugprone-*,clang-analyzer-*'
      - name: cppcheck
        run: |
          mkdir -p build/cppcheck
          cppcheck --project=build/compile_commands.json \
                   --enable=warning,performance,portability \
                   --inline-suppr --error-exitcode=1 \
                   --cppcheck-build-dir=build/cppcheck \
                   --xml --xml-version=2 -j 4 2> cppcheck.xml
      - uses: actions/upload-artifact@v4
        if: always()
        with:
          name: analysis-reports
          path: cppcheck.xml
```

Pin tool versions in real pipelines (container image digest or exact package version). A new analyzer release can add checks that suddenly fail the build for reasons unrelated to the change.

#### Baselines and Ratcheting

Legacy code often contains hundreds or thousands of findings. Requiring zero immediately stalls adoption. A **baseline ratchet** accepts existing findings and fails only on new ones, while a separate backlog burns down known findings.

```python
#!/usr/bin/env python3
"""Fail CI on cppcheck findings that are not in a committed baseline.

Usage:
  baseline_gate.py cppcheck.xml baseline.json            # check
  baseline_gate.py cppcheck.xml baseline.json --update   # rewrite baseline
"""
import hashlib
import json
import sys
import xml.etree.ElementTree as ET
from pathlib import Path


def fingerprint(err_id: str, file: str, msg: str) -> str:
    # Line numbers are omitted so unrelated edits above a finding do not make it "new".
    key = f"{err_id}|{Path(file).as_posix()}|{msg}"
    return hashlib.sha256(key.encode()).hexdigest()[:16]


def load_findings(xml_path: str) -> dict[str, dict]:
    findings = {}
    for err in ET.parse(xml_path).getroot().iter("error"):
        loc = err.find("location")  # first location element is treated as the primary one
        if loc is None:
            continue
        rec = {"id": err.get("id"), "severity": err.get("severity"),
               "file": loc.get("file"), "line": loc.get("line"), "msg": err.get("msg")}
        findings[fingerprint(rec["id"], rec["file"], rec["msg"])] = rec
    return findings


def main() -> int:
    xml_path, base_path = sys.argv[1], Path(sys.argv[2])
    current = load_findings(xml_path)
    if "--update" in sys.argv:
        base_path.write_text(json.dumps(sorted(current), indent=2))
        print(f"baseline updated: {len(current)} findings")
        return 0
    baseline = set(json.loads(base_path.read_text())) if base_path.exists() else set()
    new = {k: v for k, v in current.items() if k not in baseline}
    resolved = baseline - set(current)
    for rec in new.values():
        print(f"NEW {rec['severity']}: {rec['file']}:{rec['line']} [{rec['id']}] {rec['msg']}")
    print(f"total={len(current)} new={len(new)} resolved_since_baseline={len(resolved)}")
    return 1 if new else 0


if __name__ == "__main__":
    sys.exit(main())
```

The XML element ordering and message text are tool details that can change between cppcheck versions, so [Inference] a message change can make an old finding look new. Re-baseline deliberately when upgrading, and review the diff. Updating the baseline should itself be a reviewed change.

#### Interchange Format

**SARIF** (Static Analysis Results Interchange Format, an OASIS standard) is a JSON format for analyzer results, supported natively or via converters by many tools and by code-hosting platforms for annotation. Native support varies per tool and version, so check what each tool emits, and use converters where needed.

### Triage, Suppression, and Governance

#### Triage Workflow

| Step | Question | Outcome |
| --- | --- | --- |
| 1. Reproduce | Is the finding real on the shipping configuration? | Confirmed or configuration artifact |
| 2. Classify | True positive, false positive, or intentional deviation? | Classification recorded |
| 3. Rate | Safety, reliability, security, or maintainability impact? | Severity and priority |
| 4. Act | Fix, annotate, model, reconfigure, or deviate | Change or recorded decision |
| 5. Verify | Does the next analysis confirm closure? | Closed or reopened |

True false positives often indicate a missing model of an external function, an incorrect assumption about the environment, or a code structure that a small refactor would make explicit. Fixing the cause removes the finding for good, while a suppression only hides it.

#### Suppression Mechanisms by Tool

| Tool | Inline form | Central form |
| --- | --- | --- |
| clang-tidy | `// NOLINT(check)`, `// NOLINTNEXTLINE(check)`, `NOLINTBEGIN` / `NOLINTEND` | `.clang-tidy` check lists, directory-level configuration |
| cppcheck | `// cppcheck-suppress id` | Suppressions file, `--suppress=` |
| Coverity | `// coverity[checker]` | Triage state and rules in the server |
| Polyspace | `/* polyspace <family>:<checker> [<status>:<severity>] "<comment>" */` | Review status in results database, checker configuration files |
| SonarQube | `// NOSONAR` (line-wide, discouraged), marking issues Accepted or False Positive in the UI | Quality profile rule activation, exclusion patterns |

#### Suppression Policy

| Requirement | Reason |
| --- | --- |
| Name the specific check or rule | Avoid silencing future, unrelated findings on the same line |
| Include a justification and a deviation or ticket reference | Auditability |
| Record the owner and a review date for broad or risky suppressions | Prevent permanent drift |
| Limit scope to the smallest region | Reduce blind spots |
| Review suppression additions in code review | Treat them as code changes |
| Count suppressions as a tracked metric | Detect suppression creep |
| Prohibit wholesale directory-level disabling without approval | Prevent silent loss of coverage |

#### Metrics

| Metric | Purpose | Caution |
| --- | --- | --- |
| New findings per change | Gate and feedback | Set thresholds per severity |
| Open findings by severity and age | Backlog health | Compare against fix rate |
| Fix rate and mean time to remediate | Process effectiveness | Depends on triage staffing |
| False-positive rate (from triage outcomes) | Tool tuning | Requires consistent classification |
| Suppression count and growth | Governance | Rising counts need review |
| Selectivity (Polyspace) | Proof effort remaining | Depends on assumptions and configuration |
| Rule compliance status per guideline | Standards conformance | Includes rules covered by other means |
| Analysis time and cache effectiveness | Pipeline feasibility | Affects tier placement |
| Escaped defects found later by test or field | Recall estimate | Each should trigger a rule or model change |

Do not rank individual developers by findings counts. It encourages suppression and discourages honest reporting.

### Tool Qualification and Evidence in Safety Contexts

When static analysis results are used as verification evidence for safety-related software, standards ask for confidence that the tool does not mask defects.

| Standard family | Tool confidence concept |
| --- | --- |
| IEC 61508-3 | Software tool classes: T1 (no direct impact on the output), T2 (supports verification and could fail to detect errors), T3 (could introduce errors into the output). Static analyzers used for verification typically fall under T2 |
| ISO 26262-8 | Tool classification from tool impact and tool error detection, giving a tool confidence level that determines the qualification methods required |
| EN 50128 and DO-330 | Analogous tool classification and qualification concepts in rail and airborne software |

Typical ways to build confidence include:

- Vendor-supplied qualification kits and certificates, whose scope (tool version, configuration, use cases) must match the actual usage
- Validation against a suite of seeded defects with known outcomes
- Evidence from long, documented use in similar contexts
- Redundancy: a second, independent analyzer or review covers the same defect classes

**Example: scoring an analyzer against a seeded-defect suite**

```python
def score(expected: set[tuple[str, int, str]],
          reported: set[tuple[str, int, str]]) -> dict:
    """Items are (file, line, defect_class). Valid only if the suite labels
    defects exhaustively, as suites with paired 'good' and 'bad' functions do."""
    tp = len(expected & reported)
    fp = len(reported - expected)
    fn = len(expected - reported)
    return {
        "true_positives": tp,
        "false_positives": fp,
        "false_negatives": fn,
        "precision": tp / (tp + fp) if tp + fp else 1.0,
        "recall": tp / (tp + fn) if tp + fn else 1.0,
    }
```

Public benchmark suites such as the NIST Juliet test suites for C and C++ provide labeled good and bad cases. Results on synthetic benchmarks do not directly predict performance on production code, and recall on classes the suite covers says nothing about classes it omits. A qualification argument should therefore tie the suite to the defect classes actually relied upon.

Because qualification scope is tied to specific tool versions and configurations, upgrading an analyzer in a safety project is a controlled change that may require re-validation. Applicable requirements depend on the standard, edition, and integrity level, so confirm with the project's safety assessor.

### Selecting and Combining Tools

| Situation | Suggested approach |
| --- | --- |
| Small team, general C++ code base, no formal standard | clang-tidy with a curated check set plus cppcheck in CI |
| Legacy code that does not build cleanly | cppcheck first for tolerance, then establish a compilation database for clang-tidy |
| ROS 2 packages | ament lint tooling plus clang-tidy, with project-specific checks |
| MISRA or CERT conformance claim | A tool with full rule coverage for the declared standard (Polyspace, Coverity, or cppcheck Premium, as verified for the edition), a deviation process, and evidence archive |
| Need to prove absence of run-time errors in critical modules | Polyspace Code Prover with documented assumptions, plus review of orange results |
| Large organization, many languages and teams | SonarQube for dashboards and quality gates, with deeper analyzers feeding results into it or running alongside |
| Security-sensitive networked components | Deep analyzer with taint analysis (Coverity or Sonar security rules) plus secure-coding rule checks |
| Safety-related software | Combine a deep or sound analyzer, a rules checker, review, and dynamic testing |

Overlap between tools is useful. Different engines find different defects, and cross-tool agreement raises confidence in a finding. Overlap also multiplies triage cost, so assign each tool a defined role and deduplicate by location and defect class in the dashboard.

### Common Pitfalls

| Pitfall | Consequence | Mitigation |
| --- | --- | --- |
| Analyzing with wrong flags, defines, or data model | Noise and missed defects | Drive analysis from the real compilation database and target settings |
| Enabling every check | Alert fatigue, ignored output | Start from a curated set and expand deliberately |
| Not pinning tool versions | Surprise build failures, unreproducible evidence | Pin versions and upgrade through a controlled change |
| Gate on total findings in legacy code | Blocked adoption | Baseline ratchet and new-code gates |
| Blanket suppressions | Hidden defects | Named, justified, reviewed suppressions with metrics |
| Treating orange or unproven results as noise | Real defects ignored | Resolve each by code change, assumption refinement, or justified review |
| Trusting a clean run as proof of absence of bugs | False assurance | State what the tool can and cannot detect |
| Ignoring environment modeling | Wrong proofs or spurious findings | Document and review volatile reads, interrupts, and input ranges |
| Analyzing only changed files for interprocedural defects | Missed cross-module defects | Pair PR-tier analysis with periodic whole-program runs |
| Excluding generated code silently | Defects ship unchecked | Analyze shipped generated code with an appropriate profile |
| Debug-only analysis | Release-only paths (for example without assertions) unchecked | Analyze the configuration that ships |
| No owner for findings | Backlog grows | Assign ownership and review cadence |
| Treating tool output as compliance evidence without a process | Audit failure | Enforcement plan, deviations, and compliance summary |
| Duplicated findings across tools | Triage overhead | Deduplicate and define tool roles |
| Using metrics to rank people | Gaming and concealment | Use metrics for process and code health only |

### Adoption Checklist

1. Define goals: defect detection, standards conformance, quality trend, or all three.
2. Produce a reliable compilation database and target configuration for every shipped binary.
3. Pick a tier layout and assign each tool a role.
4. Start with a curated rule set, record it in version control, and pin tool versions.
5. Establish a baseline for legacy code and a new-findings gate for changes.
6. Define triage ownership, severity classification, and response times.
7. Write the suppression and deviation policy, and enforce it in code review.
8. Model external functions, environments, interrupts, and tasks where the tool supports it.
9. Configure result management (dashboard, SARIF export, issue tracker links).
10. For standards claims, write the enforcement plan, track deviations, and archive tool versions and configurations with each release.
11. For safety projects, document tool classification and confidence evidence, and treat tool upgrades as controlled changes.
12. Review metrics periodically and feed escaped defects back into rules, models, and tests.

**Conclusion**

Static analysis tools find different classes of defects at different depths. clang-tidy provides precise, fast, extensible checks with a real compiler front end, cppcheck offers tolerant, low-noise analysis and easy customization, Coverity adds deep interprocedural path analysis with managed triage, Polyspace Code Prover can prove the absence of certain run-time errors under explicit assumptions, and SonarQube provides governance, quality gates, and trend visibility. Their value depends on accurate build configuration, tiered placement in the pipeline, disciplined triage and suppression, and honest statements about what each tool can and cannot establish. In safety-related robotics and automation software, they serve as one component of a verification argument alongside reviews, testing, and tool-confidence evidence.

**Related Topics**

- Abstract interpretation and sound static analysis
- MISRA C and MISRA C++ compliance processes and deviation management
- CERT secure coding standards and CWE mapping
- Writing custom clang-tidy checks and AST matchers
- Cppcheck addons and library configuration files
- CodeChecker and cross-translation-unit analysis
- SARIF and code-scanning integration
- Software tool qualification (IEC 61508, ISO 26262, DO-330)
- Dynamic analysis and sanitizers (AddressSanitizer, UndefinedBehaviorSanitizer, ThreadSanitizer, RealtimeSanitizer)
- Formal verification tools (model checking, deductive verification)
- Worst-case execution time and stack usage analysis
- Reviews, walkthroughs, and inspections
- Quality gates and continuous-integration policy design