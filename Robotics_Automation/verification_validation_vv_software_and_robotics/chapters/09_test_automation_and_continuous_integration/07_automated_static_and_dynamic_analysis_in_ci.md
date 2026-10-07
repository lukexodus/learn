## Automated Static and Dynamic Analysis in CI


### Overview

Static and dynamic analysis are two complementary automated code-examination techniques that extend V&V coverage beyond traditional test-case-based verification. **Static analysis** examines source code, bytecode, or configuration without executing the program, detecting structural defects, style violations, and certain classes of bugs analytically. **Dynamic analysis** examines program behavior *during* execution, instrumenting running code to detect defects that manifest only at runtime (memory errors, concurrency issues, coverage gaps). Embedding both into CI pipelines automates their execution on every commit, making them a continuous verification layer distinct from, but complementary to, functional test suites — static/dynamic analysis verifies *how* code is constructed and *what* it does internally, whereas functional tests verify *whether outputs match requirements*.

### Static vs. Dynamic Analysis: Core Distinction

| Aspect | Static Analysis | Dynamic Analysis |
| --- | --- | --- |
| Execution required | No — examines code/artifacts directly | Yes — requires running the program |
| Coverage | Can theoretically examine all code paths | Limited to paths actually exercised at runtime |
| False positives | More common (flags plausible-but-safe patterns) | Fewer (based on observed actual behavior) |
| False negatives | Can miss runtime-only conditions | Can miss unexercised code paths |
| Typical CI stage | Early (pre-build or immediately post-build) | During/after test execution |
| Example defect classes | Null dereference risk, unused variables, style violations, security anti-patterns | Memory leaks, race conditions, actual coverage gaps, runtime exceptions |

```mermaid
flowchart LR
    A[Source Code Commit] --> B[Static Analysis]
    B --> C{Gate: Critical Issues?}
    C -- Yes --> D[Fail Build]
    C -- No --> E[Build/Compile]
    E --> F[Test Execution with Dynamic Analysis Instrumentation]
    F --> G[Coverage Report]
    F --> H[Memory/Concurrency Analysis Report]
    G --> I{Gate: Coverage Threshold?}
    H --> J{Gate: Critical Runtime Issues?}
    I -- No --> D
    J -- Yes --> D
    I -- Yes --> K[Pass — Publish Reports]
    J -- No --> K
```

### Static Analysis Categories

**Linting / style analysis**

Enforces coding style consistency and flags common error-prone patterns (unused variables, unreachable code). Tools: ESLint/Pylint/Clang-Tidy/RuboCop. Low false-positive tolerance concerns are minimal since violations are objectively defined by configured rules.

**Type checking**

For dynamically-typed languages augmented with optional typing (TypeScript, Python's `mypy`), verifies type consistency without execution, catching a class of defects that would otherwise only surface as runtime `TypeError`s.

**Static Application Security Testing (SAST)**

Analyzes source code for known vulnerability patterns (SQL injection, hardcoded credentials, insecure deserialization) without executing the code. Tools: Semgrep, SonarQube, Checkmarx, CodeQL.

**Software Composition Analysis (SCA)**

Scans declared dependencies (package manifests, lockfiles) against known-vulnerability databases (e.g., CVE feeds) to flag insecure third-party libraries — technically a form of static analysis applied to the dependency graph rather than first-party code.

**Complexity and maintainability analysis**

Computes metrics such as cyclomatic complexity (the number of linearly independent paths through a function, a proxy for how difficult a function is to fully branch-test) and flags functions exceeding configured thresholds as higher-risk, informing where additional test investment is warranted.

**MISRA / safety-critical coding standard compliance**

In embedded and robotics/automotive contexts, static analysis against standards such as MISRA C/C++ verifies adherence to a restricted, safety-oriented coding subset (e.g., disallowing certain pointer arithmetic patterns) — commonly a mandatory gate in ISO 26262-governed automotive software V&V.

### Dynamic Analysis Categories

**Code coverage analysis**

Instruments code during test execution to measure which lines, branches, or conditions were actually exercised. Distinct coverage criteria carry different verification strength:

- **Statement coverage**: Percentage of executable statements run at least once.
- **Branch coverage**: Percentage of decision branches (both true/false outcomes) exercised.
- **MC/DC (Modified Condition/Decision Coverage)**: Verifies each condition within a compound decision independently affects the decision's outcome — required for DO-178C Level A (catastrophic-failure-condition) avionics software, representing a substantially stronger coverage criterion than branch coverage alone.

**Memory analysis**

Detects memory-safety defects during execution: use-after-free, buffer overflows, uninitialized memory reads, memory leaks. Tools: Valgrind (Memcheck), AddressSanitizer (ASan), LeakSanitizer — particularly critical in C/C++ robotics and embedded contexts where manual memory management is common and such defects can cause undefined behavior in safety-relevant control code.

**Concurrency/race condition analysis**

Detects data races and synchronization defects during execution that are difficult to catch via functional tests alone, since races may only manifest under specific timing/interleaving conditions. Tools: ThreadSanitizer (TSan), Helgrind.

**Fuzz testing**

Automatically generates large volumes of randomized or mutation-based inputs to exercise the SUT and surface crashes, hangs, or sanitizer-detected defects that hand-written test cases would not have anticipated. Tools: AFL++, libFuzzer, OSS-Fuzz (Google's continuous fuzzing infrastructure for open-source projects). Fuzzing is dynamic analysis applied adversarially — it seeks inputs that expose defects rather than verifying known expected behavior.

**Runtime performance profiling**

Measures actual execution time, memory footprint, and resource usage during test runs, distinct from load/performance testing in that profiling identifies *where within the code* time/resources are consumed rather than only whether aggregate performance thresholds are met.

### CI Integration Patterns

**Example: Static analysis gate (GitHub Actions, C++ with Clang-Tidy and cppcheck)**

```yaml
static-analysis:
  runs-on: ubuntu-latest
  steps:
    - uses: actions/checkout@v4
    - name: Run Clang-Tidy
      run: |
        clang-tidy src/**/*.cpp -- -Iinclude \
          --checks='-*,bugprone-*,cert-*,misra-c2012-*' \
          2>&1 | tee clang-tidy-report.txt
    - name: Fail on critical findings
      run: |
        if grep -q "error:" clang-tidy-report.txt; then
          echo "Critical static analysis findings detected"
          exit 1
        fi
```

**Example: Dynamic analysis with sanitizers (C++ test build)**

```cmake
# CMakeLists.txt — sanitizer-instrumented test build
if(ENABLE_SANITIZERS)
    add_compile_options(-fsanitize=address,undefined -g -O1)
    add_link_options(-fsanitize=address,undefined)
endif()
```

```bash
# CI stage: build with sanitizers, run test suite, sanitizer aborts on detected defect
cmake -DENABLE_SANITIZERS=ON -B build
cmake --build build
ctest --test-dir build --output-on-failure
```

Running the existing functional test suite against a sanitizer-instrumented build is a common pattern: the *same* tests that verify functional correctness simultaneously serve as the dynamic-analysis execution vehicle, requiring no separate test-writing effort to gain memory/concurrency-safety verification.

### Static and Dynamic Analysis in Robotics/ROS Contexts

- **`ament_lint`**: ROS 2's integrated static analysis suite (via `ament_cpplint`, `ament_flake8`, `ament_uncrustify`) runs as standard `colcon test` targets, applying consistent style/lint checks across the ROS 2 ecosystem's convention.
- **MISRA compliance for safety-critical robotics**: Robotics systems intended for safety-relevant deployment (industrial, automotive-adjacent) often adopt MISRA C/C++ static analysis gates analogous to automotive practice, even without a formal ISO 26262 certification requirement, as a defensive coding discipline.
- **Sanitizer-instrumented `launch_testing` runs**: Building ROS 2 nodes with ASan/TSan and executing `launch_testing` system-level scenarios against the instrumented build extends dynamic analysis coverage into the message-passing/node-graph layer, not just isolated unit-level code.
- [Inference] Fuzz testing is less commonly applied to full ROS node graphs than to individual message-parsing or perception-input-handling functions in isolation, since fuzzing a live distributed system with hardware/simulation dependencies is comparatively costly to set up; the extent of fuzzing adoption varies significantly by project maturity and safety criticality.

### Balancing Static/Dynamic Analysis Gate Strictness

**Key Points**

- Static analysis, especially SAST and style linting, commonly produces false positives; gates calibrated too strictly early in a codebase's life (before triaging a legacy backlog of findings) can block all progress rather than incrementally improving code health — a common practical approach is to gate only *newly introduced* findings against a baseline, not the full historical backlog.
- Dynamic analysis instrumentation (sanitizers, coverage) typically adds runtime overhead, slowing test execution; teams commonly run a lighter, fast test subset uninstrumented per-commit and reserve full sanitizer/fuzzing runs for nightly or merge-gate cadences, mirroring the cost-tiering strategy used for E2E and HIL test stages.

### Common Pitfalls

- Treating a passing static analysis gate as equivalent to functional correctness — static analysis verifies code construction patterns, not requirement satisfaction
- Enabling strict SAST/lint gates on a large legacy codebase without a baseline exception mechanism, generating an unmanageable initial findings backlog that leads teams to disable the gate entirely
- Running dynamic analysis (sanitizers, fuzzing) only in isolated, infrequent audits rather than integrated into regular CI, allowing memory/concurrency defects to accumulate undetected between audits
- Conflating code coverage (a dynamic analysis metric measuring *execution*) with verification adequacy (which requires assertion quality, not just execution), a common category error addressed further in code coverage metric discussions

### Related Topics

- Test Automation Frameworks and Strategy
- Continuous Integration and Continuous Testing Pipelines
- Code Coverage Metrics (Statement, Branch, MC/DC)
- Fuzz Testing and Adversarial Input Generation
- MISRA C/C++ Compliance for Safety-Critical Systems
- ROS and ROS2 Testing Frameworks