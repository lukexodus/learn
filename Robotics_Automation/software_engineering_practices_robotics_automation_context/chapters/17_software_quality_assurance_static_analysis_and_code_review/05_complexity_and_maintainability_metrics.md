## Complexity and Maintainability Metrics


### Conceptual Overview

Complexity and maintainability metrics are quantitative measures derived from source code structure that estimate how difficult code is to understand, test, and safely modify. Unlike linting (which flags discrete rule violations), these metrics produce continuous or ordinal scores intended to be tracked over time, compared across modules, and used as objective gates in code review — particularly valuable in robotics and automation codebases where a single overly complex function in a control loop or state machine can hide subtle logic errors that unit tests fail to exercise.

**Key Points**

- Metrics are proxies, not direct measures of quality: a function can score well numerically while still being poorly designed, and vice versa.
- The primary value is trend detection (is this module getting harder to maintain over successive commits) and outlier detection (which functions deviate sharply from the codebase's norm), rather than absolute pass/fail judgment on a single snapshot.

### Core Metrics

#### Cyclomatic Complexity (McCabe)

Measures the number of linearly independent paths through a function's control flow graph. Formally:

$$M = E - N + 2P$$

where $E$ is the number of edges in the control flow graph, $N$ is the number of nodes, and $P$ is the number of connected components (typically 1 for a single function).

In practice, tools compute it by counting decision points: each `if`, `while`, `for`, `case`, `&&`, `||`, and `catch` adds one to a baseline of 1.

```cpp
// Cyclomatic complexity = 4 (base 1 + if + else-if + for)
int classifyVelocity(double v) {
    if (v < 0.0) {          // +1
        return -1;
    } else if (v > MAX_V) { // +1
        return 1;
    }
    for (int i = 0; i < 3; ++i) { // +1
        log(v, i);
    }
    return 0;
}
```

Conventional thresholds:

| Score | Risk Category |
| --- | --- |
| 1–10 | Simple, low risk |
| 11–20 | Moderate complexity |
| 21–50 | High complexity, high testing burden |
| 50+ | Untestable, refactor candidate |

These thresholds are widely cited conventions rather than universal laws [Unverified] — appropriate ceilings vary by team and domain; safety-critical control code often enforces stricter limits (e.g., MISRA-influenced guidelines commonly cap at 10–15) than general application code.

#### Cognitive Complexity

Introduced by SonarSource specifically to address a known weakness of cyclomatic complexity — it does not distinguish between structures that are easy to read (e.g., a simple sequential `if` chain) and those that are hard to read (e.g., deeply nested conditionals, or logic broken by `break`/`goto`). Cognitive complexity increments for nesting depth and for control-flow interruptions, but not for straightforward boolean sequences in the same way cyclomatic complexity does.

```mermaid
flowchart LR
    A[Same cyclomatic complexity] --> B[Flat if-elif-elif chain]
    A --> C[Deeply nested if inside loop inside try]
    B -->|Low cognitive complexity| D[Easy to read]
    C -->|High cognitive complexity| E[Hard to read]
```

#### Halstead Complexity Measures

Derived from counts of operators and operands in source text, producing estimates of program length, vocabulary, volume, difficulty, and effort:

$$\text{Volume} = N \log_2(n)$$

where $N$ is total operator+operand occurrences and $n$ is the count of distinct operators+operands. Halstead metrics are less commonly used in modern CI gates than cyclomatic/cognitive complexity but remain influential in academic maintainability research and in some legacy static-analysis suites.

#### Maintainability Index

A composite score combining Halstead Volume, Cyclomatic Complexity, and lines of code into a single 0–100 scale, popularized by Microsoft's Visual Studio metrics and the original Coleman-Oman formulation:

$$MI = \max(0, (171 - 5.2\ln(V) - 0.23G - 16.2\ln(L)) \times \frac{100}{171})$$

where $V$ is Halstead Volume, $G$ is cyclomatic complexity, and $L$ is lines of code.

| MI Range | Interpretation |
| --- | --- |
| 85–100 | Highly maintainable |
| 65–84 | Moderately maintainable |
| 0–64 | Difficult to maintain |

[Inference] Because the Maintainability Index compresses multiple signals into one number, it can mask which underlying factor (size, complexity, or verbosity) is actually driving a low score, so most teams treat it as a triage signal rather than a standalone gate.

#### Coupling and Cohesion Metrics

- **Afferent coupling (Ca)**: number of external modules depending on this module.
- **Efferent coupling (Ce)**: number of external modules this module depends on.
- **Instability**: $I = \frac{Ce}{Ca + Ce}$ — a module near 1 is highly dependent on others (likely to be affected by change); near 0 is highly depended-upon (change is riskier for the ecosystem).
- **LCOM (Lack of Cohesion of Methods)**: measures whether a class's methods form a coherent whole or are actually several unrelated responsibilities forced into one class — a high LCOM is a common signal for Single Responsibility Principle violations.

### Tooling by Language

#### C++

**lizard** — lightweight, language-agnostic complexity analyzer:

```bash
lizard src/ --CCN 15 --length 100 --arguments 5
```

Flags any function exceeding cyclomatic complexity 15, length 100 lines, or 5 parameters.

**clang-tidy's `readability-function-cognitive-complexity`** check integrates cognitive complexity directly into the same lint pass covered under static analysis:

```yaml
Checks: 'readability-function-cognitive-complexity'
CheckOptions:
  - key: readability-function-cognitive-complexity.Threshold
    value: '20'
```

#### Python

**radon** computes cyclomatic complexity, maintainability index, and raw metrics (LOC, comments, blank lines):

```bash
radon cc src/ -a -nc      # cyclomatic complexity, average, show only C-and-worse
radon mi src/ -s          # maintainability index with letter grades
```

Sample output interpretation:



```
src/planner.py
    F 45:0 compute_trajectory - D (24)
```

Grade `D` at complexity 24 signals a strong refactor candidate — trajectory-planning functions with heavy branching for edge cases (obstacle avoidance, boundary conditions) are a common real-world source of these scores in robotics codebases.

**Ruff** exposes McCabe complexity as a selectable rule set (`C90`):

```toml
[tool.ruff]
select = ["C90"]
mccabe.max-complexity = 12
```

#### JavaScript/TypeScript

**ESLint's `complexity` rule** and the **`eslint-plugin-sonarjs`** plugin (which implements SonarSource's cognitive complexity):

```json
{
  "rules": {
    "complexity": ["error", 15],
    "sonarjs/cognitive-complexity": ["error", 15]
  }
}
```

#### Multi-language / Dashboard-level

**SonarQube** is the dominant platform for tracking these metrics longitudinally across a codebase, computing a "Quality Gate" that can block CI merges based on complexity thresholds, duplicated code percentage, and maintainability rating deltas on new code specifically (the "new code" scope prevents legacy debt from blocking unrelated PRs).

### Integrating Metrics into CI as a Gate

```yaml
# GitHub Actions example
- name: Check cyclomatic complexity
  run: |
    radon cc src/ -nc --total-average -x 15
    if [ $? -ne 0 ]; then
      echo "::error::Cyclomatic complexity exceeds threshold"
      exit 1
    fi
```

**Key Points**

- Gating on **absolute** thresholds across an entire legacy codebase at once typically fails immediately on introduction; the standard practice is to gate only on *new or modified* code (a delta-based gate), consistent with SonarQube's "Quality Gate on New Code" model.
- Complexity budgets should be domain-aware: a hand-written finite-state machine dispatch function in a robot's behavior tree executor may legitimately have higher branching complexity than application glue code, warranting a documented, reviewed exception rather than blanket suppression.

### Common Pitfalls

- **Gaming the metric**: mechanically splitting a complex function into several trivial private helper functions can lower the reported cyclomatic complexity per function while leaving the actual cognitive burden of following the logic unchanged or worse (now scattered across multiple functions) — cognitive complexity metrics were specifically designed to resist this pattern better than cyclomatic complexity.
- **Treating Maintainability Index as authoritative**: because it's a regression-fitted formula from a specific historical corpus, its absolute values do not transfer perfectly across languages or domains [Unverified]; it's more reliable as a relative, within-codebase trend indicator.
- **Ignoring coupling metrics**: teams often gate only on per-function complexity while ignoring module-level coupling, missing architecture-level maintainability decay (e.g., a "simple" function that nonetheless creates a dependency cycle between a motion-planning module and a hardware-driver module).
- **No refactor budget**: flagging high-complexity legacy functions without allocating engineering time to address them results in permanently suppressed warnings, which erodes trust in the metric over time.

### Diagram: Metric Relationships (svg_diagram)

<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 760 300">
<text x="380" y="24" text-anchor="middle" font-size="16" font-weight="bold" fill="#1a1a1a">Complexity Metric Relationships (svg_diagram)</text>
<rect x="30" y="55" width="200" height="90" rx="8" fill="#e8f0fe" stroke="#4285f4" stroke-width="1.5" />
<text x="130" y="80" text-anchor="middle" font-size="12" font-weight="bold">Cyclomatic Complexity</text>
<text x="130" y="100" text-anchor="middle" font-size="10" fill="#333">Counts decision paths</text>
<text x="130" y="116" text-anchor="middle" font-size="10" fill="#333">Ignores readability</text>
<rect x="280" y="55" width="200" height="90" rx="8" fill="#fef7e0" stroke="#f9ab00" stroke-width="1.5" />
<text x="380" y="80" text-anchor="middle" font-size="12" font-weight="bold">Cognitive Complexity</text>
<text x="380" y="100" text-anchor="middle" font-size="10" fill="#333">Weights nesting depth</text>
<text x="380" y="116" text-anchor="middle" font-size="10" fill="#333">Models human effort</text>
<rect x="530" y="55" width="200" height="90" rx="8" fill="#e6f4ea" stroke="#34a853" stroke-width="1.5" />
<text x="630" y="80" text-anchor="middle" font-size="12" font-weight="bold">Halstead Volume</text>
<text x="630" y="100" text-anchor="middle" font-size="10" fill="#333">Operator/operand count</text>
<text x="630" y="116" text-anchor="middle" font-size="10" fill="#333">Text-based, not structural</text>
<line x1="130" y1="145" x2="330" y2="200" stroke="#5f6368" stroke-width="1.5" />
<line x1="380" y1="145" x2="345" y2="200" stroke="#5f6368" stroke-width="1.5" />
<line x1="630" y1="145" x2="400" y2="200" stroke="#5f6368" stroke-width="1.5" />
<rect x="255" y="205" width="250" height="70" rx="8" fill="#fce8e6" stroke="#ea4335" stroke-width="1.5" />
<text x="380" y="230" text-anchor="middle" font-size="12" font-weight="bold">Maintainability Index</text>
<text x="380" y="250" text-anchor="middle" font-size="10" fill="#333">Composite 0-100 score</text>
<text x="380" y="265" text-anchor="middle" font-size="10" fill="#333">Combines all three + LOC</text>
</svg>

**Related Topics**

- Refactoring patterns for reducing cyclomatic complexity (extract method, replace conditional with polymorphism, state machine extraction)
- SonarQube Quality Gates and "New Code" period configuration
- Test coverage as a complementary metric alongside complexity (complexity-weighted coverage)
- Architectural fitness functions and dependency-cycle detection tools
- Technical debt quantification and tracking over release cycles