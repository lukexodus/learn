## Architecture Evaluation Methods


### Overview

Architecture evaluation is the systematic assessment of an architecture, or a candidate architecture, against the quality attribute requirements and business goals it must satisfy. Its purpose is to find problems while they are still cheap to fix, to expose tradeoffs and risks to stakeholders, and to build justified confidence that the system can meet its requirements before large investments in implementation, hardware procurement, and certification are made.

In robotics and automation, evaluation is especially valuable because architectural mistakes are expensive to reverse. A wrong choice of real-time platform, safety architecture, communication topology, or hardware abstraction can force re-certification, mechanical rework, or a rewrite of the control stack. Physical prototypes are slow and costly, so much of the evidence must come from analysis, models, and simulation, with targeted prototypes and hardware testing for the assumptions that matter most.

Evaluation methods differ in what they examine, how much they rely on stakeholders versus measurement, how much effort they require, and when in the lifecycle they apply. No single method suffices. Practical evaluation combines scenario-based review (to find what matters), quantitative analysis (to check whether it holds), and empirical evidence (to validate the assumptions behind the analysis). Method names, steps, and durations described here follow common published descriptions (notably from the Software Engineering Institute) and vary between sources and organizations, so teams should define the process they adopt.

**Key Points**

- Evaluation asks whether the architecture is **suitable** for its drivers, not whether it is elegant or complete.
- Methods fall into **qualitative** (scenario-based reviews, questioning), **quantitative** (analysis, metrics, simulation), and **empirical** (prototypes, measurement, fault injection) families, and are most effective in combination.
- Evaluation can be performed **early** (design stage, on documentation and models), **during development** (conformance and fitness checks), and **after delivery** (recovery of actual architecture, audits, field evidence).
- The inputs are **prioritized quality attribute scenarios, business goals, constraints, and an architecture description** with sufficient views and rationale.
- The outputs are **risks, non-risks, sensitivity points, tradeoff points, risk themes**, and recommendations, not a pass or fail grade.
- An evaluation is only as good as its **scenarios, stakeholder participation, and evidence quality**.
- Safety-relevant claims require evidence appropriate to the applicable standards and, where required, independent assessment.
- Numerical values in examples are illustrative and must be derived from the actual project.

### Purpose and Timing of Evaluation

| Lifecycle Stage | Typical Evaluation Goal | Typical Methods |
| --- | --- | --- |
| **Concept and early design** | Choose between candidate architectures; expose infeasible drivers | Scenario-based review, tradeoff analysis, feasibility prototypes, back-of-envelope budgets |
| **Detailed design** | Verify that decisions satisfy critical scenarios | ATAM-style review, timing and reliability analysis, simulation, formal analysis |
| **Implementation** | Ensure the built system conforms to the intended architecture | Conformance checking, dependency analysis, fitness functions, code reviews |
| **Integration and test** | Confirm quality attribute measures on target hardware | Performance testing, fault injection, hardware-in-the-loop, security testing |
| **Operation and evolution** | Detect erosion; guide modernization and retirement decisions | Architecture recovery, debt assessment, field data analysis, periodic reviews |
| **Acquisition or audit** | Assess a third-party system or component | Lightweight scenario reviews, documentation review, supplier audits |

The cost of correcting a defect generally rises as development proceeds, so early evaluation of the highest-risk decisions has the greatest leverage. Early evaluation, however, relies on assumptions that later measurement may contradict, so evaluation should be repeated as evidence accumulates.

```mermaid
flowchart LR
    A[Concept: compare candidates] --> B[Design: scenario review and analysis]
    B --> C[Build: conformance and fitness checks]
    C --> D[Test: measurement and fault injection]
    D --> E[Operate: monitoring and audits]
    E -. new evidence and change .-> B
```

### Taxonomy of Evaluation Approaches

| Family | Basis | Strengths | Limits |
| --- | --- | --- | --- |
| **Scenario-based review** | Stakeholder-defined scenarios traced through the architecture | Focuses on what matters; surfaces tradeoffs and disagreement | Depends on facilitator skill and participant knowledge; mostly qualitative |
| **Questionnaire, checklist, and interview** | Structured questions about decisions and practices | Cheap, repeatable, broad | Shallow; can miss system-specific issues |
| **Metrics-based assessment** | Structural and process measures (coupling, cycles, complexity) | Objective, automatable, trendable | Proxies; can be gamed; weak on runtime attributes |
| **Analytical models** | Formal or mathematical models (schedulability, queueing, reliability) | Rigorous where assumptions hold | Idealized assumptions; needs credible parameters |
| **Simulation** | Executable models of behavior, environment, or timing | Explores scale, rare events, and alternatives safely | Fidelity limits; sim-to-real gap |
| **Prototyping and experiments** | Building and measuring partial systems | Strong empirical evidence | Cost, time, representativeness |
| **Formal verification and model checking** | Mathematical proof or exhaustive exploration of models | Strong guarantees for modeled properties | Model fidelity, state explosion, expertise |
| **Testing and fault injection** | Running the system under stress and fault conditions | Direct evidence on the real system | Late in lifecycle; cannot prove absence of faults |
| **Conformance and recovery analysis** | Compare implemented structure with intended architecture | Finds erosion and drift | Requires tooling and an intended-architecture baseline |
| **Economic analysis** | Cost and benefit of architectural strategies | Connects to business decisions | Uncertain estimates |

### Scenario-Based Evaluation Methods

#### Architecture Tradeoff Analysis Method (ATAM)

ATAM is a structured, stakeholder-based method for evaluating an architecture against quality attribute goals, developed at the Software Engineering Institute. Its distinguishing feature is that it treats quality attributes as interacting, and explicitly seeks sensitivity points, tradeoff points, and risks.

**Participants** commonly include an evaluation team, the architecture team, and a broader set of stakeholders (project management, operators, maintainers, safety engineers, customers).

**Typical phases and steps** (following common published descriptions):

| Step | Activity |
| --- | --- |
| 1 | Present ATAM: explain the method to participants |
| 2 | Present business drivers: goals, constraints, key stakeholders |
| 3 | Present the architecture: views, key decisions, rationale |
| 4 | Identify architectural approaches: name the patterns and tactics used |
| 5 | Generate the quality attribute utility tree: prioritize scenarios by importance and difficulty |
| 6 | Analyze architectural approaches: trace high-priority scenarios; record risks, non-risks, sensitivity points, tradeoff points |
| 7 | Brainstorm and prioritize scenarios: broaden input from all stakeholders |
| 8 | Re-analyze approaches against the newly prioritized scenarios |
| 9 | Present results: risks, risk themes, sensitivity and tradeoff points, recommendations |

The method is often run in two phases, an initial phase with the evaluation team and architects, and a second phase that adds a wider stakeholder group, over several days. Actual duration and effort scale with system size and are organization-dependent.

**Outputs**

| Output | Description |
| --- | --- |
| **Utility tree** | Prioritized hierarchy of quality attribute scenarios |
| **Risks and non-risks** | Decisions that may or may not jeopardize requirements |
| **Sensitivity points** | Decisions to which one attribute response is highly sensitive |
| **Tradeoff points** | Decisions affecting multiple attributes in opposition |
| **Risk themes** | Recurring weaknesses across risks |
| **Catalog of approaches and scenarios** | Documented evaluation record |

```mermaid
flowchart TD
    A[Business drivers and constraints] --> B[Architecture presentation]
    B --> C[Identify approaches: patterns and tactics]
    A --> D[Utility tree: prioritized scenarios]
    C --> E[Analyze approaches against top scenarios]
    D --> E
    E --> F[Findings: risks, non-risks, sensitivity and tradeoff points]
    F --> G[Broaden scenarios with all stakeholders]
    G --> H[Re-analyze]
    H --> I[Results: risk themes and recommendations]
```

**Example: ATAM analysis record fragment (illustrative)**

```markdown
Scenario S-1 (Safety, H/H): Person enters protective zone while robot moves
at up to 1.5 m/s; protective stop achieved within 125 ms.

Architectural approach: Independent safety controller; safety scanner wired
directly to safety domain; safe torque off at the drive.

Analysis:
- Timing chain: detect 30 ms + process 10 ms + command 5 ms +
  electromechanical stop 80 ms = 125 ms (zero margin)   [RISK R-3]
- Planner treated as untrusted with respect to the stop function [NON-RISK N-2]
- Safety scanner scan time is a SENSITIVITY POINT for stop time
- Protective field size is a TRADEOFF POINT: safety vs. throughput

Recommendations:
- Re-derive timing budget with margin; measure brake response over wear life
- Record field-size decision in an ADR with revisit triggers
```

**Strengths and limits.** ATAM surfaces disagreement about priorities and exposes hidden coupling between attributes. It is largely qualitative, so its findings should be supplemented with quantitative analysis and prototypes for the highest-risk items. Its effectiveness depends on a well-documented architecture and on stakeholders who are willing to challenge assumptions.

#### Quality Attribute Workshop (QAW)

A quality attribute workshop is used before an architecture exists, or early in its development, to elicit and prioritize scenarios from stakeholders. It feeds architecture design and later evaluation rather than evaluating an architecture directly. Typical activities include presenting business goals, brainstorming scenarios, consolidating them, prioritizing by voting, and refining the top scenarios into six-part form (source, stimulus, artifact, environment, response, response measure).

#### Lightweight and Mini-Evaluations

Full ATAM can be heavy for small teams or frequent decisions. Lighter variants include:

| Variant | Description | Typical Use |
| --- | --- | --- |
| **Lightweight ATAM or mini-ATAM** | Shortened review with a small stakeholder group and a limited set of scenarios | Agile projects, subsystem-level review |
| **Decision-focused review** | Evaluate a single significant decision against relevant scenarios | Before adopting a middleware, RTOS, or safety architecture |
| **Architecture review board** | Periodic review of significant proposals by senior engineers | Governance in larger organizations |
| **Peer review of ADRs** | Review of decision records with rationale and alternatives | Continuous, low-cost evaluation |
| **Pre-mortem** | Assume the project has failed and enumerate architectural causes | Early risk discovery |

#### Scenario-Based Change Analysis (SAAM)

The Software Architecture Analysis Method (SAAM) predates ATAM and focuses mainly on modifiability. Stakeholders define change scenarios, and the evaluators determine, for each scenario, which components would require modification and how much effort is implied. Scenarios that affect many components or that the architecture cannot support directly indicate weaknesses. SAAM is useful for growth and exploratory scenarios and for comparing candidate architectures on evolution cost, but it does not systematically analyze tradeoffs among attributes.

For a change scenario set, a simple indicative measure is

$$\bar{n}_{affected} = \frac{1}{K}\sum_{k=1}^{K} |M_k|$$

where $M_k$ is the set of modules affected by scenario $k$ among $K$ scenarios. This is a rough indicator that assumes scenarios are representative and equally weighted, so weights by likelihood or cost are generally more informative.

#### Cost Benefit Analysis Method (CBAM)

CBAM extends scenario-based evaluation with economic reasoning. It estimates, for each architectural strategy, the expected benefit (improvement in scenario responses valued by stakeholders), the cost, and their ratio, to help choose among strategies under budget constraints.

A common summary form is the return on investment ratio

$$\text{ROI}(s) = \frac{B(s)}{C(s)}$$

where $B(s)$ is the estimated total benefit of strategy $s$ across scenarios and $C(s)$ is its estimated cost. [Inference] Benefit and cost estimates are uncertain and often subjective, so results are more reliable when ranges or sensitivity analysis are used rather than single-point values, and safety-critical requirements are typically treated as constraints rather than optional benefits.

#### Other Scenario-Oriented and Review Methods

| Method or Practice | Focus | Notes |
| --- | --- | --- |
| **Active Reviews for Intermediate Designs (ARID)** | Whether a design is suitable for developers who must use it | Scenario-driven review by the intended users of the design |
| **Software Architecture Review and Assessment (SARA)** and related frameworks | Structured review report templates | Vary by organization |
| **Architecture Review by checklist** | Coverage of standard concerns | Quick but shallow |
| **Design review and walkthrough** | Correctness and completeness of design artifacts | Widely used and lightweight |
| **Hazard-driven review (HAZOP, FMEA, STPA)** | Safety and dependability decisions | Complements ATAM with domain-specific analysis |
| **Threat-model review (for example STRIDE-based)** | Security decisions | Complements quality attribute evaluation |

### Quantitative and Analytical Evaluation

Quantitative methods check whether specific scenarios can be met under stated assumptions.

#### Timing and Performance Analysis

| Technique | Purpose |
| --- | --- |
| **Latency budget analysis** | Decompose end-to-end delay across stages and compare with requirement |
| **Schedulability analysis** | Check that task sets meet deadlines under the scheduling model |
| **Worst-case execution time analysis** | Bound the execution time of critical code |
| **Queueing models** | Estimate waiting time and capacity under load |
| **Network calculus or timing analysis of buses** | Bound communication delay |

End-to-end budget:

$$T_{e2e} = T_{sample} + T_{transport} + T_{process} + T_{queue} + T_{actuate} \le T_{req}$$

For fixed-priority preemptive scheduling, the worst-case response time of task $i$ is found iteratively:

$$R_i^{(k+1)} = C_i + B_i + \sum_{j \in hp(i)} \left\lceil \frac{R_i^{(k)}}{T_j} \right\rceil C_j$$

with schedulability requiring $R_i \le D_i$. For a single processor with rate-monotonic priorities, independent preemptible periodic tasks, and deadlines equal to periods, a sufficient (not necessary) utilization test is

$$U = \sum_{i=1}^{n} \frac{C_i}{T_i} \le n\left(2^{1/n} - 1\right)$$

These results are valid only if execution-time bounds, blocking terms, and the scheduling model reflect real behavior on the target platform, which measurement must confirm.

For a stable queueing system, Little's Law relates average quantities:

$$L = \lambda W$$

It holds in steady state for averages and does not bound worst-case latency, so it is used for capacity reasoning rather than deadline proof.

#### Dependability Analysis

| Technique | Purpose |
| --- | --- |
| **Reliability block diagrams** | Combine component reliabilities by structure |
| **Fault tree analysis (FTA)** | Combine causes leading to a hazard or failure |
| **FMEA and FMECA** | Trace component failure modes to system effects |
| **Markov models** | Model states, repair, and degraded operation |
| **Common cause analysis** | Identify shared causes that defeat redundancy |
| **STPA** | Analyze unsafe control actions in the control structure |

Steady-state availability of a repairable system:

$$A = \frac{MTBF}{MTBF + MTTR}$$

For parallel independent components with availability $A_c$ where at least one must work:

$$A_{sys} = 1 - (1-A_c)^n$$

These results assume independent failures and perfect failover, so common-cause failures, voter reliability, and imperfect switchover typically reduce achieved values. Fault tree quantification depends on credible failure data and on correctly identifying dependent events.

#### Security Analysis

Security evaluation examines trust boundaries, attack surfaces, and resistance to defined threats. Threat modeling (for example, STRIDE-based analysis of data flows), attack trees, and architecture risk analysis identify decisions that expose critical assets. Results feed security scenarios and tactics, and are complemented by penetration testing and configuration audits.

#### Structural and Metrics-Based Analysis

Structural measures are computed from the code or design model. They indicate risk hotspots and trends, and are especially relevant to modifiability, testability, and maintainability.

| Metric | Meaning |
| --- | --- |
| **Afferent coupling $C_a$** | Number of modules that depend on a module |
| **Efferent coupling $C_e$** | Number of modules a module depends on |
| **Instability $I = C_e/(C_a+C_e)$** | Near 0 is stable, near 1 is unstable |
| **Cyclomatic complexity $V(G)=E-N+2P$** | Number of independent paths in the control-flow graph |
| **Cyclic dependency count** | Structural erosion indicator |
| **Co-change (change coupling)** | Files that frequently change together, revealing hidden dependencies |
| **Layer violation count** | Dependencies contradicting the intended layering |
| **Code churn and defect density** | Fragile or poorly understood areas |
| **Design structure matrix (DSM) analysis** | Dependency matrix used to find clusters and cycles |

A further indicator, abstractness versus instability distance, is

$$D = |A + I - 1|$$

where $A$ is the fraction of abstract elements in a module and $I$ is its instability. Values near 0 are considered balanced under this heuristic. Metrics are proxies that depend on how dependencies are counted and can be gamed, so they are best used for trend analysis and for directing attention, alongside qualitative review.

### Simulation-Based and Model-Based Evaluation

| Approach | Description | Suitable For |
| --- | --- | --- |
| **Architecture description language (ADL) models** | Executable or analyzable architectural models (for example AADL or SysML-based) | Timing, dependability, and resource analysis of an architecture |
| **Discrete-event simulation** | Simulates events and queues | Throughput, fleet behavior, scheduling |
| **Robotics simulation (physics-based)** | Simulates robot, sensors, and environment | Closed-loop behavior, perception and planning scenarios |
| **Co-simulation** | Couples models from different domains | Mechanical, electrical, control, and software interaction |
| **Software-in-the-loop and hardware-in-the-loop** | Real software or hardware with simulated plant | Timing and integration on real targets |
| **Digital twin evaluation** | Model synchronized with operational data | Ongoing evaluation and what-if analysis |
| **Monte Carlo simulation** | Random sampling of parameters and faults | Reliability, timing distributions, uncertainty |

Simulation supports scale, safety, and repeatability, but results depend on how well the simulated aspects match those that drive the behavior under evaluation. [Inference] A sim-to-real gap analysis is usually required before relying on simulation for high-consequence claims, and simulation models themselves should be validated against measurements from real hardware.

**Example: Monte Carlo timing estimate (illustrative sketch)**

```python
import random

def sample_e2e_latency_ms():
    sample = random.uniform(10, 14)          # camera exposure and readout
    transport = random.gauss(4, 0.5)         # transfer to compute
    inference = random.lognormvariate(2.9, 0.15)  # NN inference, heavy tail
    plan = random.gauss(8, 1.5)              # grasp planning
    handoff = random.gauss(2, 0.3)           # trajectory handoff
    return sample + transport + inference + plan + handoff

N = 100_000
lat = sorted(sample_e2e_latency_ms() for _ in range(N))
p50 = lat[int(0.50 * N)]
p99 = lat[int(0.99 * N)]
p9999 = lat[int(0.9999 * N)]
print(f"p50={p50:.1f} ms  p99={p99:.1f} ms  p99.99={p9999:.1f} ms")
# Requirement check (illustrative): p99 <= 70 ms
print("p99 meets requirement:", p99 <= 70)
```

This sketch shows how distributional assumptions about each stage propagate to tail latency. The result is only as credible as the assumed distributions, which should come from measurements on target hardware, and independence between stages is an assumption that may not hold (for example, GPU contention correlates inference and planning delays).

### Prototyping and Empirical Evaluation

Prototypes and experiments provide direct evidence for assumptions that analysis cannot settle.

| Practice | Purpose |
| --- | --- |
| **Architectural spike** | Small, time-boxed implementation to test a risky decision (for example, middleware latency under load) |
| **Walking skeleton** | Thin end-to-end implementation of key architectural elements |
| **Benchmark and load testing** | Measure throughput, latency distributions, and resource use on target hardware |
| **Fault-injection testing** | Verify detection, containment, and recovery behavior |
| **Driver-swap or port experiment** | Verify modifiability and portability claims by performing a real change |
| **Soak and endurance testing** | Reveal leaks, drift, and rare events over long runs |
| **Hardware-in-the-loop testing** | Verify timing and interfaces with real controllers |
| **Penetration testing** | Verify resistance to defined attacks |
| **Incident drills or game days** | Test observability and maintainability under simulated incidents |
| **Field pilot** | Validate assumptions in the real environment |

Good empirical evaluation states the measurement point, the load and environment, the statistic (percentiles rather than only means), the observation window, and the number of trials. An observed maximum in a test is evidence, not a proven worst case, so hard real-time and safety claims should also cite an analysis method.

With zero failures in $n$ independent trials, an approximate upper bound on the per-trial failure probability at confidence $1-\alpha$ is

$$p_{upper} \approx \frac{-\ln \alpha}{n}$$

so demonstrating very low failure probabilities purely by testing requires very large trial counts, and analysis and architectural mitigation must complement testing.

### Conformance and Recovery Evaluation

After implementation begins, the question shifts from "is the design suitable" to "does the system still match the design".

| Technique | Description |
| --- | --- |
| **Architecture conformance checking** | Compare dependencies extracted from code or build metadata with the intended architecture rules |
| **Architecture recovery** | Reconstruct the actual structure from code, configuration, and runtime traces when documentation is missing or outdated |
| **Reflexion models** | Map extracted code structure onto a hypothesized architecture and highlight convergences, divergences, and absences |
| **Fitness functions** | Automated checks asserting architectural properties, run continuously in the build pipeline |
| **Runtime conformance monitoring** | Compare observed communication and timing with the documented architecture |
| **Technical debt assessment** | Identify and estimate the cost of structural shortcuts |

**Example: architecture fitness function (illustrative)**

```python
# Fail the build if forbidden layer dependencies or cycles exist
FORBIDDEN = {
    ("planning", "drivers"),
    ("perception", "mission"),
    ("hal", "application"),
}

def find_cycles(graph):
    visited, stack, cycles = set(), [], []
    def dfs(node):
        if node in stack:
            cycles.append(stack[stack.index(node):] + [node])
            return
        if node in visited:
            return
        visited.add(node)
        stack.append(node)
        for nxt in graph.get(node, []):
            dfs(nxt)
        stack.pop()
    for n in graph:
        dfs(n)
    return cycles

def check(graph):
    edges = {(s, d) for s, ds in graph.items() for d in ds}
    violations = sorted(edges & FORBIDDEN)
    cycles = find_cycles(graph)
    if violations or cycles:
        raise SystemExit(f"violations={violations} cycles={cycles}")

# graph would be extracted from imports or build metadata in a real pipeline
check({"planning": ["hal"], "perception": ["hal"], "hal": []})
```

Fitness functions convert architectural intent into repeatable checks, which addresses the erosion that occurs when changes bypass layers, isolation, and interfaces over time.

### Evaluating Learned and Complex Components

Learned components require additional evaluation because their behavior is data-dependent and cannot be fully specified.

| Concern | Evaluation Approach |
| --- | --- |
| Behavior bounds | Evaluate the safety layer and operational design domain enforcement independently of the model |
| Performance | Evaluation on frozen held-out datasets with slice-based analysis across conditions |
| Robustness | Perturbation, noise, and distribution shift testing |
| Timing | Latency distributions on target accelerators under contention and thermal load |
| Integration | Replay of recorded scenes and closed-loop simulation |
| Regression | Comparison with the previous model version on the same evaluation set |
| Observability | Verify logging of model version, inputs, and confidence supports offline reproduction |
| Lifecycle | Review of retraining triggers, validation gates, and rollback |

[Inference] Uncertainty and drift estimators can be unreliable under distribution shift, so evaluation should treat them as aids to investigation and check independent safeguards rather than relying on them as guarantees.

### Selecting Evaluation Methods

Method choice depends on lifecycle stage, risk, available evidence, and cost.

| Situation | Recommended Emphasis |
| --- | --- |
| Choosing between two candidate architectures early | Utility tree, scenario tracing, decision matrix with hard-constraint gates, feasibility spikes |
| High-consequence safety architecture | ATAM-style review plus hazard analysis, FTA/FMEA, fault injection, independent assessment |
| Real-time control platform selection | Timing and schedulability analysis, benchmarks on candidate hardware, jitter measurement |
| Evolvable multi-variant product line | SAAM-style change scenarios, dependency and co-change metrics, driver-swap experiment |
| Fleet software with frequent releases | Fitness functions in CI, lightweight ADR reviews, staged rollout evidence |
| Inherited or undocumented system | Architecture recovery, reflexion models, debt assessment, targeted scenario review |
| Third-party component or supplier selection | Structured questionnaire, scenario-based mini-review, conformance and interface testing |
| Security-critical deployment | Threat modeling, attack trees, penetration testing, configuration audit |
| Budget-constrained improvement planning | CBAM-style analysis with sensitivity ranges |

```mermaid
flowchart TD
    S[Evaluation need] --> Q1{Architecture exists?}
    Q1 -- No --> QAW[Elicit and prioritize scenarios: QAW, utility tree]
    Q1 -- Yes, design stage --> ATAM[Scenario-based review: ATAM or mini-ATAM]
    Q1 -- Yes, implemented --> CONF[Conformance, recovery, and fitness checks]
    ATAM --> HR{High-risk findings?}
    HR -- Yes --> QUANT[Quantitative analysis, prototypes, fault injection]
    HR -- No --> REC[Record non-risks and monitor]
    CONF --> QUANT
    QUANT --> DEC[Update decisions and ADRs]
    QAW --> ATAM
    DEC --> REC
```

### Preparing and Running an Evaluation

#### Inputs

| Input | Description |
| --- | --- |
| **Business goals and drivers** | Mission, cost, schedule, regulatory context |
| **Prioritized scenarios** | Quality attribute scenarios with response measures |
| **Architecture description** | Views (module, runtime, deployment, safety, physical), interfaces, rationale |
| **Constraints** | Technical, regulatory, organizational |
| **Existing evidence** | Prior analyses, test results, incident history, field data |
| **Stakeholder availability** | Architects, developers, safety engineers, operators, maintainers |

An architecture that lacks a documented rationale or an identified set of significant scenarios is hard to evaluate, and the first outcome of an evaluation is often a list of documentation and requirements gaps.

#### Roles

| Role | Responsibility |
| --- | --- |
| **Evaluation leader or facilitator** | Runs the process and keeps discussion focused |
| **Evaluation team** | Analysts with architecture and domain expertise |
| **Architect** | Presents the architecture and rationale |
| **Stakeholders** | Provide scenarios, priorities, and domain knowledge |
| **Independent assessor** | Provides independence where standards or risk require it |

Independence matters. Architects evaluating their own work tend to overlook assumptions, so external or cross-team reviewers improve the quality of findings.

#### Process

1. **Define scope and objectives:** which decisions, attributes, and lifecycle stage.
2. **Gather inputs:** architecture documents, scenarios, constraints, evidence.
3. **Prioritize scenarios:** utility tree or equivalent, rated by importance and difficulty.
4. **Trace scenarios through the architecture:** identify approaches, sensitivity points, and tradeoff points.
5. **Analyze:** apply qualitative reasoning and quantitative models to the highest-risk items.
6. **Gather evidence:** prototypes, measurements, and tests for assumptions that analysis cannot settle.
7. **Classify findings:** risks, non-risks, risk themes.
8. **Report and decide:** present results, agree on mitigations, record decisions.
9. **Follow up:** track mitigations, re-evaluate after major change.

### Interpreting and Reporting Results

Results should be actionable and traceable to scenarios.

| Finding Type | Description | Typical Action |
| --- | --- | --- |
| **Risk** | Decision that may cause an unmet requirement | Mitigate through analysis, prototype, redesign, or explicit acceptance |
| **Non-risk** | Decision judged sound with evidence | Record rationale so it is not re-litigated |
| **Sensitivity point** | Decision to which one measure is highly sensitive | Quantify and monitor |
| **Tradeoff point** | Decision affecting multiple attributes in opposition | Decide with stakeholders; record in an ADR |
| **Risk theme** | Pattern across several risks | Address the systemic cause (process, knowledge, tooling) |
| **Documentation gap** | Missing information required for evaluation | Improve architecture description |
| **Requirement gap** | Missing, ambiguous, or untestable requirement | Refine scenarios |

A risk register tracks findings through resolution.

| ID | Finding | Scenario | Severity | Mitigation | Owner | Evidence Needed | Status |
| --- | --- | --- | --- | --- | --- | --- | --- |
| R-3 | Zero timing margin in stop chain | S-1 | High | Re-derive budget; measure brake response across wear life | Safety lead | Timing measurement, wear test | Open |
| R-5 | Unbounded planner execution time feeding controller | S-2 | High | Bounded buffer plus staleness policy | Controls lead | Fault-injection test | In progress |
| R-8 | Vendor SDK types leak into application layer | S-4 | Medium | Enforce dependency rule in CI | Architect | Fitness function results | Planned |
| N-2 | Planner untrusted with respect to stop function | S-1 | n/a | Retain | Safety lead | Fault-injection results | Verified |

Findings are conditional on the evidence available at the time. A decision classified as a non-risk under one set of assumptions can become a risk when the operating environment, hardware, standard edition, or fleet size changes, so results should carry their assumptions and revisit triggers.

### Evaluating Against Standards and Assurance Cases

Where functional safety or other assurance standards apply, evaluation includes assessing whether the architecture supports the required evidence.

- **Safety case review:** examine the structured argument, claims, and evidence (for example expressed in Goal Structuring Notation) for gaps, unstated assumptions, and weak evidence.
- **Independence arguments:** verify that claimed independence between redundant channels or between safety and non-safety functions is supported by common cause analysis and separation.
- **Diagnostic coverage and fault metrics:** check that claimed coverage figures are supported by analysis and test.
- **Traceability:** confirm links from hazards to safety requirements, architecture elements, verification, and monitoring.
- **Independent assessment:** engage accredited assessors where standards or regulators require it.

Relevant standards depend on product type, market, and jurisdiction (for example IEC 61508, ISO 13849-1, ISO 10218, ISO/TS 15066, ISO 26262, ISO 21448) and their current editions and applicability should be confirmed with a qualified assessor. Architecture evaluation methods support, but do not replace, the assessments those standards require. ISO/IEC/IEEE 42030 addresses architecture evaluation as a general framework, and scope should be confirmed against the current text.

### Worked Example: Evaluating an Autonomous Mobile Robot Architecture

**Example**

**Context (illustrative):** A company designs an AMR platform for shared warehouses. Two candidate architectures are under consideration.

- **Candidate A:** a single high-performance computer runs navigation, perception, and safety logic as separate processes on a real-time Linux configuration, with a safety-rated scanner connected to the main computer.
- **Candidate B:** navigation and perception run on a general-purpose edge computer, while a separate safety-rated controller handles the scanner, speed limits, and safe torque off, with a real-time motor controller for drives.

**Step 1: Prioritize scenarios (utility tree excerpt)**

| ID | Scenario Summary | Attribute | Importance | Difficulty |
| --- | --- | --- | --- | --- |
| S-1 | Person in path at up to 1.5 m/s: stop before contact | Safety | H | H |
| S-2 | Control loop jitter under 50 µs during peak perception load | Performance/determinism | H | H |
| S-3 | Replace camera vendor in 2 person-weeks | Modifiability | M | M |
| S-4 | Continue at reduced speed on localization loss | Availability | H | M |
| S-5 | Remote root cause within 1 hour | Observability | M | H |
| S-6 | Unit cost under target | Cost | M | M |

**Step 2: Trace scenarios and classify findings**

| Scenario | Candidate A Findings | Candidate B Findings |
| --- | --- | --- |
| S-1 | Safety logic shares OS and compute with non-safety software; independence argument is hard; certification effort high. **Risk** | Independent safety domain; independence argument is simpler. **Non-risk**, with stop chain timing to be verified |
| S-2 | Perception load and control share CPU and memory bandwidth; jitter depends on isolation and thermal behavior. **Risk**, sensitivity point: core isolation and memory bandwidth contention | Control on dedicated controller; jitter largely decoupled from perception load. **Non-risk** |
| S-3 | Layered HAL in both candidates | Same. **Non-risk** with driver-swap prototype as evidence |
| S-4 | Redundant estimators on the same computer share a common failure mode. **Risk** | Diverse estimators possible; still share the navigation computer. **Risk** (moderate) |
| S-5 | Single logging domain on one computer | Logging split across two domains needs a common timebase. **Tradeoff point:** synchronization effort versus isolation |
| S-6 | Lower hardware cost | Higher hardware cost (extra controller). **Tradeoff point:** cost versus safety and determinism |

**Step 3: Quantitative checks**

Stop-chain budget for Candidate B (illustrative): detection 30 ms + processing 10 ms + command 5 ms + electromechanical stop 80 ms = 125 ms. The stopping distance at $v = 1.5\ \text{m/s}$ with $t_{react}$ and deceleration $a$:

$$d_{stop} = v \cdot t_{react} + \frac{v^2}{2a}$$

With $t_{react} = 0.045\ \text{s}$ (detection, processing, command) and $a = 1.0\ \text{m/s}^2$:

$$d_{stop} = 1.5 \times 0.045 + \frac{1.5^2}{2 \times 1.0} = 0.0675 + 1.125 \approx 1.19\ \text{m}$$

This shows the deceleration term dominates, so braking performance over wear life is the sensitivity point, not the scan-time budget. Required protective distances and constants for a real design come from applicable standards, not from this illustration.

**Step 4: Evidence plan for the highest-risk items**

| Item | Evidence Activity |
| --- | --- |
| Jitter on Candidate A | Benchmark on target hardware with peak perception load, core isolation, and thermal soak |
| Stop chain timing on Candidate B | Measure full detection-to-halt chain with fault injection on the main computer |
| Braking over wear life | Brake wear and low-traction tests |
| Driver-swap claim | Implement second camera driver behind the interface and run the unchanged regression suite |
| Observability across two domains | Verify time synchronization accuracy and reproduce an incident from recordings |

**Step 5: Result and decision (illustrative)**

The team selects Candidate B. The extra hardware cost is recorded as an accepted tradeoff justified by the safety and determinism scenarios, which are both high importance and high difficulty. Residual risks (braking degradation, shared navigation computer for localization redundancy, time synchronization) are entered in the risk register with owners and evidence plans, decisions are recorded in ADRs with revisit triggers, and fitness functions are added to enforce the layering rule that keeps vendor SDK types out of the application layer.

All values in this example are illustrative and must be derived from the hazard analysis, applicable standards, and operating conditions of the actual product.

### Continuous Architecture Evaluation

Architectures change continuously, and a one-time review decays in value. Continuous evaluation embeds smaller checks into normal development.

| Practice | Description |
| --- | --- |
| **Fitness functions in CI** | Automated checks for layering, cycles, timing budgets, and interface contracts |
| **Performance regression tests** | Track latency percentiles and resource use per commit on representative hardware |
| **ADR review in pull requests** | Significant decisions reviewed with rationale and alternatives |
| **Scheduled architecture reviews** | Periodic scenario-based review, especially before major releases |
| **Post-incident architecture review** | Convert incidents into scenarios and check whether the architecture allowed the failure |
| **Technical debt tracking** | Explicit backlog with estimated cost and scheduled repayment |
| **Runtime monitoring** | Compare observed latency, fault rates, and dependencies with design assumptions |
| **Assumption registry** | Record assumptions behind decisions with triggers that prompt re-evaluation |

```mermaid
flowchart LR
    C[Code change] --> CI[CI: fitness functions and regression tests]
    CI --> ADR[ADR review for significant decisions]
    ADR --> REL[Staged release]
    REL --> MON[Runtime monitoring and field data]
    MON --> INC[Incidents and drift]
    INC --> REV[Scheduled scenario-based review]
    REV --> C
```

### Strengths, Limits, and Bias in Evaluation

| Concern | Description | Mitigation |
| --- | --- | --- |
| **Confirmation bias** | Evaluators seek evidence that supports the architecture | Independent reviewers, explicit search for disconfirming evidence |
| **Authority bias** | Senior opinion overrides evidence | Require evidence classification for each claim |
| **Scenario incompleteness** | Important scenarios never raised | Use general-scenario checklists, hazard and threat analysis, incident history |
| **False precision** | Ordinal ratings or estimates treated as exact | Use ranges and sensitivity analysis on weights |
| **Model idealization** | Analytical assumptions do not match reality | Validate models with measurements on target hardware |
| **Documentation dependence** | Evaluation reflects documented, not actual, architecture | Combine with recovery and conformance analysis |
| **Point-in-time validity** | Results decay as the system changes | Continuous evaluation and revisit triggers |
| **Scope narrowing** | Review covers software but not hardware, physical, or organizational aspects | Include mechanical, electrical, safety, and operational views |
| **Evaluation cost** | Heavy methods are skipped when time is short | Use lightweight variants focused on the highest-risk decisions |

### Common Pitfalls

- Evaluating without prioritized, measurable scenarios, so the review becomes a general discussion.
- Treating evaluation as an approval gate rather than a source of risks and recommendations.
- Relying on a single method, for example qualitative review without any quantitative or empirical check of the riskiest decisions.
- Letting the architects be the only evaluators of their own design.
- Omitting stakeholders such as safety engineers, operators, or maintainers, which hides scenarios.
- Evaluating the documented architecture while the implemented system has drifted.
- Trusting analytical models whose assumptions (independence, steady state, worst-case bounds) were never checked on target hardware.
- Confusing an observed test maximum with a proven worst-case bound for timing or safety claims.
- Treating weighted-score results as objective truth and ignoring sensitivity to weights.
- Treating safety and regulatory constraints as tradeable weighted criteria instead of pass or fail gates.
- Ignoring simulation fidelity limits and the sim-to-real gap.
- Producing findings with no owner, mitigation plan, or follow-up.
- Failing to record non-risks and rationale, so decisions are repeatedly reopened.
- Evaluating once at design time and never again despite hardware, standard, fleet-size, or threat changes.
- Neglecting non-software aspects such as physical layout, wiring, power, and thermal behavior.
- Claiming compliance from an architecture review alone without the assessments required by applicable standards.

### Conclusion

Architecture evaluation methods provide structured ways to judge whether an architecture can satisfy its quality attribute requirements and business goals. Scenario-based methods such as QAW, ATAM, SAAM, ARID, and CBAM elicit and prioritize what matters and expose sensitivity points, tradeoff points, risks, and non-risks with stakeholder involvement. Quantitative methods (timing and schedulability analysis, queueing and reliability models, fault trees, structural metrics, Monte Carlo simulation) check whether critical scenarios are met under stated assumptions. Empirical methods (spikes, benchmarks, fault injection, hardware-in-the-loop, driver-swap experiments, drills, and pilots) validate those assumptions on real hardware and software, and conformance and recovery methods detect drift between intended and actual architecture. In robotics and automation, where architectural errors are costly to reverse and safety, timing, and physical integration dominate, the strongest practice combines these families: use scenario-based review to find the riskiest decisions, quantitative analysis and prototypes to test them, independent reviewers and standards-appropriate assessment where risk demands, and continuous fitness checks and scheduled reviews to keep the findings valid as the system evolves. Findings should be recorded with their assumptions, owners, evidence, and revisit triggers so that architectural decisions remain justified over the life of the system.

**Related Topics**

- Architecture Tradeoff Analysis Method (ATAM) and utility trees
- Quality attribute workshops and scenario elicitation
- Software Architecture Analysis Method (SAAM) and change scenarios
- Cost Benefit Analysis Method (CBAM)
- Architecture description languages and model-based analysis (AADL, SysML)
- Schedulability, worst-case execution time, and timing analysis
- Reliability, fault tree, and STPA analysis for architecture
- Architecture recovery, reflexion models, and conformance checking
- Architecture fitness functions and continuous verification
- Safety cases, Goal Structuring Notation, and independent assessment
- Threat modeling and security architecture review
- Technical debt assessment and architecture erosion management